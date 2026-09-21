#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Audit the RUNTIME-1 ownership invariant: one runtime state per program.

BUCLE/RUNTIME-1. Builds a representative program per language and reads the
emitted object symbol tables, rejecting:

  - a runtime symbol defined externally by a program or unit object rather than
    by the program's single `program_runtime.obj`;
  - runtime state - a described runtime global, the ARC registry, or an ARC
    type-id cache - defined by a program or unit object at all, local or not;
  - a runtime symbol or piece of runtime state defined externally more than
    once across the program's objects;
  - a program that uses the runtime but emits no runtime object at all.

BUCLE/RUNTIME-14 split the first RUNTIME-1 rule in two. A program module now
carries an inlinable copy of the runtime bodies it calls, whose externally
visible functions are `available_externally` and never emitted - but a cold
local helper such as an out-of-range reporter that the optimizer chose not to
inline is emitted as a private copy. Code carries no state, so a local copy of
a runtime function is correct; a local copy of runtime state would silently
split it between modules, and remains the defect this audit exists for.

Why this exists rather than trusting the suites
-----------------------------------------------
BUBAS has no unit or module system, so a BUBAS program is always one module and
cannot exhibit the duplicate-runtime hazard whatever a slice does to it. Its 18
compile cases stay green either way - which is precisely how the linkage of
`kBubasStringTypeId` came to diverge from BUCHAR's and PASCALLI's unnoticed. The
invariant is therefore asserted structurally here, where a regression is visible,
instead of being inferred from a passing suite.

The same reasoning covers a cache that has moved into a C fragment: it becomes a
file-scope `static`, which is `internal` and correct - see check_type_id_linkage
below for why the assertion inverted rather than lapsed.

The runtime symbol set is read from the `*_abi.json` descriptions rather than
from a name prefix: BUBAS lowers `def fn sq(x)` to `bubas_fn_sq`, so a
prefix-keyed audit would flag every DEF FN in every BASIC program.

Usage:
    python tests/runtime/check_runtime_ownership.py [--keep]

Exit code 0 when every program satisfies the invariant. Objects are emitted
under local/tmp/ per repository artifact policy.
"""

import argparse
import json
import pathlib
import re
import shutil
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]

sys.path.insert(0, str(ROOT / "tests" / "harness"))
import bucle_locator  # noqa: E402  (needs the path above)

OUT_ROOT = ROOT / "local" / "tmp" / "runtime_ownership"
RUNTIME_OBJ = "program_runtime.obj"

DESCRIPTIONS = [
    ROOT / "src" / "compiler" / "backend" / "runtime" / "bucle_abi.json",
    ROOT / "languages" / "buchar" / "runtime" / "buchar_abi.json",
    ROOT / "languages" / "pascalli" / "runtime" / "pascalli_abi.json",
    ROOT / "languages" / "bubas" / "runtime" / "bubas_abi.json",
]

# One program per language. A multi-unit program is chosen wherever the language
# has units, because that is where the hazard lives; BUBAS has no module system,
# which is exactly why its single-module program still has to be checked.
PROGRAMS = [
    ("pascalli", "tests/pascalli/cases/compile/uses_shared_string/main.pas"),
    ("pascalli", "tests/pascalli/cases/compile/uses_transitive/main.pas"),
    ("buchar", "tests/buchar/cases/compile/t326_module_arc_string_array_global/main.bu"),
    ("buchar", "tests/buchar/cases/compile/t317_module_collection_global/main.bu"),
    ("buchar", "tests/buchar/cases/compile/t904_direct_analysis_reuse/main.bu"),
    ("bubas", "tests/bubas/cases/compile/t12_string_var/main.bas"),
]

# `bucle run` never writes an object, so the JIT half of the invariant is proved
# by executing the same programs and comparing against the AOT executable.


def find_compiler() -> pathlib.Path:
    """The executable under test, chosen by bucle_locator.

    Refuses rather than guessing when both release trees are built, so an
    audit never silently reports on a compiler nobody just built.
    """
    return pathlib.Path(bucle_locator.resolve_or_exit(root=ROOT))


def find_llvm_nm() -> str:
    found = shutil.which("llvm-nm") or shutil.which("llvm-nm.exe")
    if found:
        return found
    raise SystemExit("llvm-nm not found on PATH; it reads the object symbol tables")


def runtime_symbols() -> tuple[set, set]:
    """(function symbols, global symbols) named by the ABI descriptions."""
    functions, globals_ = set(), set()
    for path in DESCRIPTIONS:
        doc = json.loads(path.read_text(encoding="utf-8"))
        for fn in doc.get("functions", []):
            functions.add(fn["legacyName"])
        for gv in doc.get("globals", []):
            globals_.add(gv["legacyName"])
    return functions, globals_


_NM_LINE = re.compile(r"^\s*(?:[0-9a-fA-F]+)?\s*([A-Za-z?])\s+(\S+)\s*$")


def defined_symbols(nm: str, obj: pathlib.Path) -> dict:
    """Defined symbol name -> nm type letter; lower case is a local symbol."""
    result = subprocess.run([nm, "--defined-only", str(obj)],
                            capture_output=True, text=True)
    if result.returncode != 0:
        raise SystemExit(f"llvm-nm failed on {obj}: {result.stderr.strip()}")
    names = {}
    for line in result.stdout.splitlines():
        match = _NM_LINE.match(line)
        if match:
            names[match.group(2)] = match.group(1)
    return names


def external(defined: dict) -> set:
    return {name for name, kind in defined.items() if kind.isupper()}


def build(compiler: pathlib.Path, language: str, source: pathlib.Path,
          out_dir: pathlib.Path) -> None:
    if out_dir.exists():
        shutil.rmtree(out_dir)
    out_dir.mkdir(parents=True, exist_ok=True)
    result = subprocess.run(
        [str(compiler), "compile", "--language", language, "--mode", "hardcoded",
         "--emit", "exe", "--output-dir", str(out_dir), str(source)],
        capture_output=True, text=True)
    if result.returncode != 0:
        raise SystemExit(f"failed to build {source}:\n{result.stdout}{result.stderr}")


def check_program(nm: str, language: str, source: pathlib.Path,
                  out_dir: pathlib.Path, fn_syms: set, gv_syms: set) -> list:
    failures = []
    label = f"{language}/{source.parent.name}"
    objects = sorted(out_dir.glob("*.obj"))
    runtime_obj = out_dir / RUNTIME_OBJ
    user_objects = [obj for obj in objects if obj.name != RUNTIME_OBJ]

    if not user_objects:
        failures.append(f"{label}: no program objects were emitted")
        return failures

    defined = {obj: defined_symbols(nm, obj) for obj in objects}
    arc_state = {"bucle_arc_registry", "bucle_arc_count"}
    state_syms = gv_syms | arc_state | {cache for _, _, cache
                                        in CONVERTED_TYPE_ID_CACHES}

    # 1. No user object defines a runtime symbol externally, and none defines
    # runtime state in any form. A local copy of runtime code is the inlinable
    # runtime copy's cold remainder (RUNTIME-14) and carries no state.
    for obj in user_objects:
        leaked = sorted((external(defined[obj]) & fn_syms)
                        | (set(defined[obj]) & state_syms))
        if leaked:
            failures.append(
                f"{label}: {obj.name} defines runtime symbols or state that "
                f"belong to {RUNTIME_OBJ}: {', '.join(leaked)}")

    # 2. A program that references the runtime emits exactly one runtime object.
    used = set()
    for obj in user_objects:
        result = subprocess.run([nm, "--undefined-only", str(obj)],
                                capture_output=True, text=True)
        for line in result.stdout.splitlines():
            name = line.strip().split()[-1] if line.strip() else ""
            if name in fn_syms:
                used.add(name)
    if used and not runtime_obj.exists():
        failures.append(
            f"{label}: calls {len(used)} runtime symbols but emitted no "
            f"{RUNTIME_OBJ}")
    if not used and runtime_obj.exists():
        failures.append(
            f"{label}: emitted {RUNTIME_OBJ} but calls no runtime symbol")

    # 3. Every runtime symbol and every piece of runtime state is defined once.
    # The ARC registry is the state the whole invariant exists to protect, so it
    # is called out by name rather than left to the generic count. Local code
    # copies are private to their object and do not take part in the link, so
    # only external definitions of functions are counted; state is counted in
    # every form, because rule 1 already refuses it outside the runtime object.
    counts = {}
    for obj in objects:
        owned = (external(defined[obj]) & fn_syms) | (set(defined[obj]) & state_syms)
        for name in owned:
            counts.setdefault(name, []).append(obj.name)
    for name, owners in sorted(counts.items()):
        if len(owners) == 1:
            continue
        what = ("ARC registry state" if name in arc_state
                else "one runtime state per program means one definition")
        failures.append(
            f"{label}: {name} is defined {len(owners)} times "
            f"({', '.join(owners)}) - {what}")
    return failures


# A converted runtime's ARC type-id cache, and the program to read it out of.
# Extended as each slice converts one: RUNTIME-3B for BUBAS, RUNTIME-5 for
# BUCHAR's string cache, RUNTIME-6 for the five collection caches, and
# BUCHAR/7-2B2 for the two persistent direct-resource caches.
#
# Each entry needs a program that actually constructs the type, because the
# cache is only emitted where its `<type>_init` is. The BUCHAR string entry is a
# multi-unit program on purpose: units are where a per-module cache would show
# up as two definitions.
CONVERTED_TYPE_ID_CACHES = [
    ("bubas", "tests/bubas/cases/compile/t12_string_var/main.bas",
     "kBubasStringTypeId"),
    ("buchar", "tests/buchar/cases/compile/t326_module_arc_string_array_global/main.bu",
     "kBucharStringTypeId"),
    ("buchar", "tests/buchar/cases/compile/t244_dynarray_basic/main.bu",
     "kBucharDynArrayTypeId"),
    ("buchar", "tests/buchar/cases/compile/t253_list_insert_remove/main.bu",
     "kBucharListTypeId"),
    ("buchar", "tests/buchar/cases/compile/t308_set_string_key/main.bu",
     "kBucharSetTypeId"),
    ("buchar", "tests/buchar/cases/compile/t622_sparsematrix_finalize/main.bu",
     "kBucharSparseArrayTypeId"),
    ("buchar", "tests/buchar/cases/compile/t622_sparsematrix_finalize/main.bu",
     "kBucharSparseMatrixTypeId"),
    ("buchar", "tests/buchar/cases/compile/t904_direct_analysis_reuse/main.bu",
     "kBucharDirectAnalysisTypeId"),
    ("buchar", "tests/buchar/cases/compile/t904_direct_analysis_reuse/main.bu",
     "kBucharDirectFactorTypeId"),
]


def check_type_id_linkage(compiler: pathlib.Path) -> list:
    """A converted ARC type-id cache is internal - one definition per program.

    RUNTIME-1 asserted LinkOnceODR + COMDAT on these, because the IRBuilder
    definers materialized a copy of the cache into every module and the COMDAT
    fold was what collapsed them onto one registry slot. A cache that has moved
    into a C fragment is a file-scope `static`, and RUNTIME-1 had already made
    the runtime module per program, so there is now exactly one definition and
    `internal` is the correct linkage - the shape kPascalStringTypeId reached in
    RUNTIME-3A, kBubasStringTypeId in RUNTIME-3B, kBucharStringTypeId in
    RUNTIME-5, and the five collection caches in RUNTIME-6.

    What the check protects has changed with it. It is no longer about folding
    duplicates; it is that the cache must never acquire external linkage, which
    would give a program with more than one runtime module two of them. BUBAS is
    one module today, so nothing about a passing suite would notice either way -
    which is why this is asserted structurally rather than inferred. BUCHAR has
    units, so the multi-unit program above is the one read.
    """
    failures = []
    for language, relative, cache in CONVERTED_TYPE_ID_CACHES:
        out_dir = OUT_ROOT / f"{language}_linkage_{cache}"
        if out_dir.exists():
            shutil.rmtree(out_dir)
        out_dir.mkdir(parents=True, exist_ok=True)
        source = ROOT / relative
        subprocess.run(
            [str(compiler), "compile", "--language", language,
             "--mode", "hardcoded", "-O", "0", "--emit", "ll",
             "--output-dir", str(out_dir), str(source)],
            capture_output=True, text=True)
        ir_path = out_dir / f"{source.stem}.ll"
        if not ir_path.exists():
            failures.append(f"{language}: could not emit IR for the {cache} "
                            f"linkage check")
            continue
        found = False
        for line in ir_path.read_text(encoding="utf-8").splitlines():
            if line.startswith("@" + cache):
                found = True
                if "internal" not in line:
                    failures.append(f"{language}: {cache} is not internal: "
                                    f"{line.strip()}")
                break
        if not found:
            failures.append(f"{language}: {cache} not found in the emitted IR")
    return failures


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--keep", action="store_true",
                        help="keep the emitted objects for inspection")
    args = parser.parse_args()

    compiler = find_compiler()
    nm = find_llvm_nm()
    fn_syms, gv_syms = runtime_symbols()
    print(f"compiler: {compiler.relative_to(ROOT).as_posix()}")
    print(f"described runtime symbols: {len(fn_syms)} functions, "
          f"{len(gv_syms)} globals")

    failures = []
    for language, relative in PROGRAMS:
        source = ROOT / relative
        out_dir = OUT_ROOT / language / source.parent.name
        build(compiler, language, source, out_dir)
        program_failures = check_program(nm, language, source, out_dir,
                                         fn_syms, gv_syms)
        status = "ok" if not program_failures else "FAIL"
        print(f"[{status}] {language}/{source.parent.name}")
        failures += program_failures

    linkage_failures = check_type_id_linkage(compiler)
    print(f"[{'ok' if not linkage_failures else 'FAIL'}] "
          f"converted ARC type-id cache linkage "
          f"({len(CONVERTED_TYPE_ID_CACHES)} checked)")
    failures += linkage_failures

    if not args.keep and OUT_ROOT.exists():
        shutil.rmtree(OUT_ROOT, ignore_errors=True)

    if failures:
        print()
        for failure in failures:
            print(f"  {failure}")
        print(f"\n{len(failures)} ownership violation(s)")
        return 1
    print("\nruntime ownership invariant holds")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
