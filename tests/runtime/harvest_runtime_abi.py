#!/usr/bin/env python3
"""Harvest the runtime ABI that programs actually emit.

BUCLE/RUNTIME-0. Compiles every compile-suite case to LLVM IR and reads the
module symbol tables, producing the ground truth that check_runtime_abi.py
validates the `*_abi.json` descriptions against.

Why -O 0 is mandatory
---------------------
Runtime bodies are materialized `internal` in every module today, so at -O 2
the optimizer is free to rewrite their signatures: dead-argument elimination
and argument promotion drop unused parameters per program and switch the
calling convention to fastcc. Harvesting optimized IR reports one symbol with
several different arities and looks like an ABI defect when it is not. At -O 0
the same corpus yields exactly one signature per symbol.

Usage:
    python tests/runtime/harvest_runtime_abi.py [--out DIR] [--keep-ir]

Writes DIR/inventory.json. Emitted IR goes under local/tmp/ per repository
artifact policy and is removed afterwards unless --keep-ir is given.
"""

import argparse
import collections
import json
import pathlib
import re
import shutil
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
DEFAULT_OUT = ROOT / "local" / "tmp" / "runtime_abi"

# One entry per language: (language key, case glob, source file name).
SUITES = [
    ("buchar", "tests/buchar/cases/compile/*/main.bu", "main.bu"),
    ("pascalli", "tests/pascalli/cases/compile/*/main.pas", "main.pas"),
    ("bubas", "tests/bubas/cases/compile/*/main.bas", "main.bas"),
]

# Symbols belonging to a runtime owner. `write_`/`read_` are the unprefixed
# BUCLE helpers; see bucle_abi.json auditNotes.
OWNER_PREFIX = [
    ("bucle", "bucle_"),
    ("buchar", "buchar_"),
    ("pascalli", "pascal_"),
    ("bubas", "bubas_"),
]
UNPREFIXED_BUCLE = ("write_", "read_")

_HEADER = re.compile(
    r'^(define|declare)\s+(.*?)@"?([A-Za-z_$][\w$.]*)"?\s*\((.*)$')

# LLVM parameter and return attributes that may appear around a type.
_ATTRS = {
    "internal", "private", "linkonce", "linkonce_odr", "weak", "weak_odr",
    "external", "dso_local", "dso_preemptable", "local_unnamed_addr",
    "unnamed_addr", "noalias", "noundef", "nonnull", "signext", "zeroext",
    "inreg", "returned", "readonly", "readnone", "writeonly", "nocapture",
    "nofree", "nosync", "willreturn", "hidden", "protected", "default",
    "fastcc", "coldcc", "tailcc",
}
_ATTR_PREFIX = ("#", "%", "!", "captures", "dereferenceable", "align",
                "range", "initializes", "memory")


def find_compiler() -> pathlib.Path:
    for preset in ("clang-release-dev-win", "clang-release-win"):
        exe = ROOT / "out" / "build" / preset / "bin" / "Release" / "bucle.exe"
        if exe.exists():
            return exe
    sys.exit("no built bucle.exe found; configure and build a release preset first")


def owner_of(name: str):
    for owner, prefix in OWNER_PREFIX:
        if name.startswith(prefix):
            return owner
    if name.startswith(UNPREFIXED_BUCLE):
        return "bucle"
    return None


def _return_type(prefix_tokens: str) -> str:
    keep = [t for t in prefix_tokens.replace("*", " * ").split()
            if t not in _ATTRS and not t.startswith(_ATTR_PREFIX)]
    return keep[-1] if keep else "?"


def _split_args(rest: str):
    depth, cur, parts = 0, "", []
    for ch in rest:
        if ch in "([{":
            depth += 1
        elif ch in ")]}":
            if depth == 0:
                break
            depth -= 1
        if ch == "," and depth == 0:
            parts.append(cur)
            cur = ""
        else:
            cur += ch
    if cur.strip():
        parts.append(cur)
    return [p.strip() for p in parts]


def _arg_type(arg: str) -> str:
    arg = arg.strip()
    if arg == "...":
        return "..."
    keep = []
    for tok in arg.split():
        if tok.startswith(_ATTR_PREFIX):
            break
        if tok in _ATTRS:
            continue
        keep.append(tok)
    return " ".join(keep) if keep else "?"


def parse_module(text: str):
    """Yield (kind, name, signature, is_internal) for each function header."""
    for line in text.splitlines():
        m = _HEADER.match(line)
        if not m:
            continue
        kind, pre, name, rest = m.groups()
        sig = "%s(%s)" % (_return_type(pre),
                          ", ".join(_arg_type(a) for a in _split_args(rest)))
        yield kind, name, sig, ("internal" in pre.split())


def emit_ir(compiler: pathlib.Path, ir_dir: pathlib.Path):
    ok = failed = 0
    for lang, glob, srcname in SUITES:
        for src in sorted(ROOT.glob(glob)):
            case = src.parent.name
            out = ir_dir / lang / case
            cmd = [str(compiler), "compile", "--language", lang, "-O", "0",
                   "--emit", "ll", "--output-dir", str(out), str(src)]
            done = subprocess.run(cmd, cwd=ROOT, capture_output=True, text=True)
            if done.returncode == 0 and (out / "main.ll").exists():
                ok += 1
            else:
                failed += 1  # expected for the error-diagnostic cases
    return ok, failed


def harvest(ir_dir: pathlib.Path):
    sigs = collections.defaultdict(collections.Counter)
    modules = collections.Counter()
    internal = collections.Counter()
    nmod = 0
    for path in ir_dir.rglob("*.ll"):
        nmod += 1
        text = path.read_text(encoding="utf-8", errors="replace")
        for kind, name, sig, is_internal in parse_module(text):
            if kind != "define" or owner_of(name) is None:
                continue
            sigs[name][sig] += 1
            modules[name] += 1
            if is_internal:
                internal[name] += 1
    rows = []
    conflicts = {}
    for name, counter in sigs.items():
        if len(counter) > 1:
            conflicts[name] = dict(counter)
        rows.append({
            "owner": owner_of(name),
            "name": name,
            "sig": counter.most_common(1)[0][0],
            "modules": modules[name],
            "internal_in": internal[name],
        })
    return nmod, sorted(rows, key=lambda r: (r["owner"], r["name"])), conflicts


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", default=str(DEFAULT_OUT))
    ap.add_argument("--keep-ir", action="store_true")
    args = ap.parse_args()

    out_dir = pathlib.Path(args.out)
    if not out_dir.is_absolute():
        out_dir = (ROOT / out_dir).resolve()
    ir_dir = out_dir / "ir"
    if ir_dir.exists():
        shutil.rmtree(ir_dir)
    ir_dir.mkdir(parents=True, exist_ok=True)

    compiler = find_compiler()
    print(f"compiler: {compiler.relative_to(ROOT).as_posix()}")
    ok, failed = emit_ir(compiler, ir_dir)
    print(f"emitted IR for {ok} cases ({failed} did not compile - expected for "
          f"error-diagnostic cases)")

    nmod, rows, conflicts = harvest(ir_dir)
    inventory = out_dir / "inventory.json"
    inventory.write_text(json.dumps(
        {"modules": nmod, "symbols": rows}, indent=1), encoding="utf-8")
    print(f"scanned {nmod} modules; {len(rows)} runtime symbols")

    if conflicts:
        print(f"WARNING: {len(conflicts)} symbols carry more than one signature.")
        print("  At -O 0 this should be empty. A non-empty list is either a real")
        print("  ABI divergence or a sign the corpus was not built with -O 0.")
        for name in sorted(conflicts):
            print(f"    {name}: {conflicts[name]}")

    if not args.keep_ir:
        shutil.rmtree(ir_dir, ignore_errors=True)
    try:
        shown = inventory.relative_to(ROOT).as_posix()
    except ValueError:
        shown = str(inventory)
    print(f"wrote {shown}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
