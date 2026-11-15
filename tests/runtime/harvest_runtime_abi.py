#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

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

The committed baseline
----------------------
`--write-baseline` records the harvested ABI - owner, symbol, signature, and
nothing corpus-dependent - into tests/runtime/runtime_abi_baseline.json, and
`--check-baseline` compares a fresh harvest against it. That is what turns the
audit from a consistency check into a regression detector: a change to the
emitted runtime ABI arrives as a reviewable diff the way a golden does, instead
of being visible only to whoever happens to re-run the harvest. Module and
linkage counts are deliberately left out of the baseline, because a new test
case would otherwise churn the file without the ABI having changed.

What a runtime symbol is not
----------------------------
A prefix is not ownership. `bubas_` is BUBAS's runtime prefix AND the prefix
BUBAS lowers a user `DEF FN` under (`bubas_fn_<NAME>`), and a C fragment's own
`static` helper carries its fragment's prefix while having no ABI at all. So
the owner prefix decides only WHO a name would belong to; the descriptions'
`emittedNamePatterns` decide whether it belongs to anyone. Both are applied
here, in the producer, because the baseline is written here: an exclusion
honoured only by check_runtime_abi.py still lets a test case's user function
into the committed ABI, where the next case that adds a `DEF FN` churns a
release artifact. BUCLE/ABI-2 found eight such names queued to enter it.

Linkage cannot substitute for this. 83 of 544 harvested symbols are `internal`
in every module that defines them, and they include genuine runtime such as
`buchar_arc_elem_retain`, so filtering on linkage would remove the ABI and keep
the accidents.

Usage:
    python tests/runtime/harvest_runtime_abi.py [--out DIR] [--keep-ir]
    python tests/runtime/harvest_runtime_abi.py --check-baseline
    python tests/runtime/harvest_runtime_abi.py --write-baseline

Writes DIR/inventory.json. Emitted IR goes under local/tmp/ per repository
artifact policy and is removed afterwards unless --keep-ir is given, together
with whatever a `compile_cwd` case wrote into its compiler directory.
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

sys.path.insert(0, str(ROOT / "tests" / "harness"))
import bucle_locator  # noqa: E402  (needs the path above)
# BUCLE/ABI-3: the harness's own marker, imported rather than restated, so one
# file in a case directory decides where that case is compiled from for both.
from bucle_harness.languages.buchar import (COMPILE_CWD_MARKER,  # noqa: E402
                                            languages_dir_args)

DEFAULT_OUT = ROOT / "local" / "tmp" / "runtime_abi"
BASELINE = ROOT / "tests" / "runtime" / "runtime_abi_baseline.json"

# One entry per language: (language key, case glob, source file name).
SUITES = [
    ("buchar", "tests/buchar/cases/compile/*/main.bu", "main.bu"),
    ("pascalli", "tests/pascalli/cases/compile/*/main.pas", "main.pas"),
    ("bubas", "tests/bubas/cases/compile/*/main.bas", "main.bas"),
]

# The runtime ABI descriptions, owned here beside SUITES for the same reason:
# both are facts the audit scripts share, and check_program_target.py already
# imports SUITES rather than restating it, so an entry added here reaches every
# audit without a second edit. check_runtime_abi.py imports this list.
DESCRIPTIONS = [
    ROOT / "src" / "compiler" / "backend" / "runtime" / "bucle_abi.json",
    ROOT / "languages" / "buchar" / "runtime" / "buchar_abi.json",
    ROOT / "languages" / "pascalli" / "runtime" / "pascalli_abi.json",
    ROOT / "languages" / "bubas" / "runtime" / "bubas_abi.json",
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
# The one unprefixed name a language owns. write_cstr matches UNPREFIXED_BUCLE
# but PASCALLI is its only emitter and its only definer, and it takes a
# PascalString handle rather than a C string; see pascalli_abi.json auditNotes.
# The bucle_rt_v1_ rename removes the exception by construction.
UNPREFIXED_OWNED = {"write_cstr": "pascalli"}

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
    # BUCLE/RUNTIME-7 (7-C): the attributes clang puts on a memory-returned
    # struct's hidden result pointer. Without them the harvested signature
    # carried `ptr dead_on_unwind writable sret(...)` where the description can
    # only say `ptr`, so a `status` return could never be described at all.
    "dead_on_unwind", "writable",
    # BUCLE/ARC-UPGRADE-1: the program allocator's `free` and `realloc` name the
    # block they release `allocptr`, so the optimizer still knows them for what
    # malloc's family is once their calls no longer read `free` and `realloc`.
    # An optimization fact like `noalias`, not a part of the calling convention.
    "allocptr",
}
# `sret(T)` is dropped rather than normalised: T is the result struct, and the
# same kernel harvests as `sret(%struct.bucle_rt_status)` from a module that
# kept the fragment's named type and as `sret({ i32, i64 })` from one where the
# linker unified it with lowering's anonymous literal. That is one ABI under two
# spellings, and counting it as two was the "symbol carries more than one
# signature" warning this slice first produced.
_ATTR_PREFIX = ("#", "%", "!", "captures", "dereferenceable", "align",
                "range", "initializes", "memory", "sret")


def find_compiler() -> pathlib.Path:
    """The executable under test, chosen by bucle_locator.

    Refuses rather than guessing when both release trees are built, so an
    audit never silently reports on a compiler nobody just built.
    """
    return pathlib.Path(bucle_locator.resolve_or_exit(root=ROOT))


def excluded_names():
    """The compiled `emittedNamePatterns` of every description.

    A name matching one of these is emitted, carries a runtime owner's prefix,
    and is NOT part of that owner's ABI - BUBAS's `bubas_fn_<NAME>` for a user
    `DEF FN`, or a fragment's own file-local helper. Reading them here rather
    than only in check_runtime_abi.py is the point: the harvest is what WRITES
    the baseline, so an exclusion honoured only by the consumer still lets a
    test case's user function into the committed ABI. That is the defect
    BUCLE/ABI-2 found, and it is the same class as the `read_sparse` this phase
    was opened for - which BUCHAR/1-42 removed at its own source by giving user
    declarations `__bucle.src.<len>.<name>`.
    """
    patterns = []
    for path in DESCRIPTIONS:
        if not path.exists():
            continue
        doc = json.loads(path.read_text(encoding="utf-8"))
        for pattern in doc.get("emittedNamePatterns", []):
            patterns.append(re.compile(pattern))
    return patterns


def owner_of(name: str):
    if name in UNPREFIXED_OWNED:
        return UNPREFIXED_OWNED[name]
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


def compile_cwd(src: pathlib.Path, cwd_dir: pathlib.Path, lang: str):
    """The directory a case is compiled from: ROOT, unless it is marked.

    BUCLE/ABI-3. `@save`, `@snapshot` and `@log` resolve a relative `file=`
    against the compiler's working directory, so a case naming a bare
    `force.buex` - `ai175_snapshot_save_load` - wrote it into the repository
    root on every harvest. The harness's `compile_cwd` marker already names
    such a case, and the harvest honours the same marker rather than moving
    every case: `t485_load_fixture` reads a committed fixture through a
    repository-relative path, and a scratch directory would turn it into one
    more silent "did not compile" in the corpus this audit reads.
    check_program_target.py compiles the same corpus and imports this.
    A moved case also loses `<cwd>/languages`, the stdlib root, so a command
    compiled from here adds `languages_dir_args(cwd != ROOT)` (BUCHAR/1-98).
    """
    if not (src.parent / COMPILE_CWD_MARKER).exists():
        return ROOT
    directory = cwd_dir / lang / src.parent.name
    directory.mkdir(parents=True, exist_ok=True)
    return directory


def emit_ir(compiler: pathlib.Path, ir_dir: pathlib.Path,
            cwd_dir: pathlib.Path):
    ok = failed = 0
    for lang, glob, srcname in SUITES:
        for src in sorted(ROOT.glob(glob)):
            case = src.parent.name
            out = ir_dir / lang / case
            cwd = compile_cwd(src, cwd_dir, lang)
            cmd = [str(compiler), "compile", "--language", lang, "-O", "0",
                   "--emit", "ll", "--output-dir", str(out),
                   *languages_dir_args(cwd != ROOT), str(src)]
            done = subprocess.run(cmd, cwd=cwd,
                                  capture_output=True, text=True)
            if done.returncode == 0 and (out / "main.ll").exists():
                ok += 1
            else:
                failed += 1  # expected for the error-diagnostic cases
    return ok, failed


def harvest(ir_dir: pathlib.Path):
    sigs = collections.defaultdict(collections.Counter)
    modules = collections.Counter()
    internal = collections.Counter()
    excluded = collections.Counter()
    exclusions = excluded_names()
    nmod = 0
    for path in ir_dir.rglob("*.ll"):
        nmod += 1
        text = path.read_text(encoding="utf-8", errors="replace")
        for kind, name, sig, is_internal in parse_module(text):
            if kind != "define" or owner_of(name) is None:
                continue
            if any(pattern.match(name) for pattern in exclusions):
                excluded[name] += 1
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
    return (nmod, sorted(rows, key=lambda r: (r["owner"], r["name"])),
            conflicts, excluded)


def baseline_rows(rows):
    """The ABI alone: owner, symbol, signature. No corpus-dependent counts."""
    return [{"owner": r["owner"], "name": r["name"], "sig": r["sig"]}
            for r in rows]


def compare_baseline(rows) -> int:
    """Report the harvested ABI against the committed baseline."""
    if not BASELINE.exists():
        print(f"ERROR: no baseline at {BASELINE.relative_to(ROOT).as_posix()}")
        print("  run: python tests/runtime/harvest_runtime_abi.py --write-baseline")
        return 2
    want = {r["name"]: r for r in
            json.loads(BASELINE.read_text(encoding="utf-8"))["symbols"]}
    have = {r["name"]: r for r in baseline_rows(rows)}

    added = sorted(set(have) - set(want))
    removed = sorted(set(want) - set(have))
    changed = sorted(n for n in set(want) & set(have)
                     if want[n]["sig"] != have[n]["sig"])
    if not (added or removed or changed):
        print(f"OK: the emitted runtime ABI matches the baseline "
              f"({len(want)} symbols)")
        return 0

    print("\nFAIL: the emitted runtime ABI differs from the baseline\n")
    for name in added:
        print(f"  + {have[name]['owner']}: {name} {have[name]['sig']}")
    for name in removed:
        print(f"  - {want[name]['owner']}: {name} {want[name]['sig']}")
    for name in changed:
        print(f"  ~ {have[name]['owner']}: {name}")
        print(f"        baseline: {want[name]['sig']}")
        print(f"        emitted:  {have[name]['sig']}")
    print("\nIf the change is intended, review it and re-record with")
    print("  python tests/runtime/harvest_runtime_abi.py --write-baseline")
    return 1


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", default=str(DEFAULT_OUT))
    ap.add_argument("--keep-ir", action="store_true")
    ap.add_argument("--write-baseline", action="store_true",
                    help="record the harvested ABI as the committed baseline")
    ap.add_argument("--check-baseline", action="store_true",
                    help="compare the harvested ABI against the committed baseline")
    args = ap.parse_args()

    out_dir = pathlib.Path(args.out)
    if not out_dir.is_absolute():
        out_dir = (ROOT / out_dir).resolve()
    ir_dir = out_dir / "ir"
    cwd_dir = out_dir / "cwd"
    for scratch in (ir_dir, cwd_dir):
        if scratch.exists():
            shutil.rmtree(scratch)
    ir_dir.mkdir(parents=True, exist_ok=True)

    compiler = find_compiler()
    print(f"compiler: {compiler.relative_to(ROOT).as_posix()}")
    ok, failed = emit_ir(compiler, ir_dir, cwd_dir)
    print(f"emitted IR for {ok} cases ({failed} did not compile - expected for "
          f"error-diagnostic cases)")

    nmod, rows, conflicts, excluded = harvest(ir_dir)
    inventory = out_dir / "inventory.json"
    # newline="\n" on both writers: the repository is .gitattributes eol=lf, and
    # write_text on Windows would translate every line ending, turning a
    # re-recorded baseline into a whole-file diff nobody can review.
    inventory.write_text(json.dumps(
        {"modules": nmod, "symbols": rows}, indent=1),
        encoding="utf-8", newline="\n")
    print(f"scanned {nmod} modules; {len(rows)} runtime symbols")

    # Printed rather than dropped silently: an exclusion keeps a symbol out of
    # the committed ABI, so it has to be as visible as what it removes.
    if excluded:
        print(f"excluded {len(excluded)} emitted names carrying a runtime "
              f"prefix that no owner's ABI claims (emittedNamePatterns):")
        for name in sorted(excluded):
            print(f"    {name} (in {excluded[name]} modules)")

    if conflicts:
        print(f"WARNING: {len(conflicts)} symbols carry more than one signature.")
        print("  At -O 0 this should be empty. A non-empty list is either a real")
        print("  ABI divergence or a sign the corpus was not built with -O 0.")
        for name in sorted(conflicts):
            print(f"    {name}: {conflicts[name]}")

    if not args.keep_ir:
        shutil.rmtree(ir_dir, ignore_errors=True)
        shutil.rmtree(cwd_dir, ignore_errors=True)
    try:
        shown = inventory.relative_to(ROOT).as_posix()
    except ValueError:
        shown = str(inventory)
    print(f"wrote {shown}")

    if args.write_baseline:
        BASELINE.write_text(json.dumps({
            "note": "Baseline runtime ABI emitted by the compile corpus at -O 0. "
                    "Regenerate with harvest_runtime_abi.py --write-baseline; a "
                    "diff here is a change to the runtime ABI.",
            "symbols": baseline_rows(rows),
        }, indent=1) + "\n", encoding="utf-8", newline="\n")
        print(f"wrote {BASELINE.relative_to(ROOT).as_posix()} "
              f"({len(rows)} symbols)")
    if args.check_baseline:
        return compare_baseline(rows)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
