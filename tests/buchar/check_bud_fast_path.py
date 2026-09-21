#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Audit which `.bud` transfer strategy the compiler selects for a value.

BUCHAR/1-18F. `1-18E`'s roadmap asked for a performance case protecting the
dense fast path, and never got one. This is that obligation discharged by a
DETERMINISTIC instrument rather than by a timing threshold.

Why not a timing case
---------------------
The failure this exists to catch is silent and gradual: a change routes a dense
`array[float, n]` through the per-element walk, every byte comes out identical,
every golden still passes, and a checkpoint that took a second takes a minute.
A timing assertion would catch it, and would also fail on a loaded machine, in a
parallel harness run, and in whatever container someone runs this in next year.

The selection itself is not a timing property. `buchar_bud_is_bulk` decides it at
COMPILE time, and the decision is visible in the emitted IR as which entry point
the call names: `bucle_bud_save` moves a contiguous run in one transfer, while
`bucle_bud_save_walk` calls a per-type `__bud_witness_<T>` that visits every
element. Reading the IR asserts exactly what the roadmap wanted to protect, with
no clock in it at all.

The measurement that motivates it belongs in the phase record, where a number
measured once on one machine is evidence rather than a gate.

Usage:
    python tests/buchar/check_bud_fast_path.py [--build dev|stable] [--keep]

`BUCLE_BUILD` selects the tree when `--build` is absent and `BUCLE=<path>` names
an executable outright, as every standalone checker in this repository does.
Exit code 0 when every program selects the strategy its type calls for. IR is
emitted under local/tmp/ per repository artifact policy.
"""

import argparse
import pathlib
import re
import shutil
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]

sys.path.insert(0, str(ROOT / "tests" / "harness"))
import bucle_locator  # noqa: E402  (needs the path above)

OUT_ROOT = ROOT / "local" / "tmp" / "bud_fast_path"

BULK_SAVE = "bucle_bud_save"
BULK_LOAD = "bucle_bud_load"
WALK_SAVE = "bucle_bud_save_walk"
WALK_LOAD = "bucle_bud_load_walk"
WITNESS = re.compile(r"__bud_witness_")

# Each program saves and reloads one value, and its type alone decides the
# strategy. The dense entries are the ones with something to lose; the walked
# entries are the control, because an assertion that only ever sees one answer
# proves nothing about the test.
#
# `array[char, n]` is deliberately absent, though it is the one shape where the
# two widths disagree: `char` is not a BUCHAR type at all. The exclusion lives in
# the selector for a scalar no BUCHAR program can spell, which is why 1-18F
# derives that selector from the format's own width table instead of restating
# it - there is nothing this checker could compile to catch it drifting.
CASES = [
    ("dense_static_array", "bulk", """
var v: array[float, 64];
let w := savebin("out/test/fastpath_a.bud", v);
print(w == io_success);
var back: array[float, 64];
print(loadbin("out/test/fastpath_a.bud", ref back) == io_success);
"""),

    ("dense_heap_array", "bulk", """
var v: dynarray[float, 64];
let w := savebin("out/test/fastpath_b.bud", v);
print(w == io_success);
var back: dynarray[float, 64];
print(loadbin("out/test/fastpath_b.bud", ref back) == io_success);
"""),

    ("dense_narrow_elements", "bulk", """
var v: array[uint8, 16];
let w := savebin("out/test/fastpath_c.bud", v);
print(w == io_success);
var back: array[uint8, 16];
print(loadbin("out/test/fastpath_c.bud", ref back) == io_success);
"""),

    ("walked_record", "walk", """
type point = record:
    name: string;
    x: float;
::
var p: point = point(name="origin", x=0.);
let w := savebin("out/test/fastpath_d.bud", p);
print(w == io_success);
var back: point;
print(loadbin("out/test/fastpath_d.bud", ref back) == io_success);
"""),

    ("walked_collection", "walk", """
var v: list[string] = list[string]("one", "two");
let w := savebin("out/test/fastpath_e.bud", v);
print(w == io_success);
var back: list[string];
print(loadbin("out/test/fastpath_e.bud", ref back) == io_success);
"""),

    # A dense element type inside a heap collection is still walked, because the
    # collection is the root: the fast path is a property of the whole value's
    # storage, not of its element.
    ("walked_list_of_scalars", "walk", """
var v: list[float] = list[float](1., 2., 3.);
let w := savebin("out/test/fastpath_f.bud", v);
print(w == io_success);
var back: list[float];
print(loadbin("out/test/fastpath_f.bud", ref back) == io_success);
"""),
]


def emit_ir(compiler: pathlib.Path, name: str, source_text: str,
            out_dir: pathlib.Path) -> str:
    out_dir.mkdir(parents=True, exist_ok=True)
    source = out_dir / f"{name}.bu"
    source.write_text(source_text.lstrip(), encoding="utf-8")
    result = subprocess.run(
        [str(compiler), "compile", "--language", "buchar", "--mode", "hardcoded",
         "--emit", "ll", "--output-dir", str(out_dir), str(source)],
        capture_output=True, text=True)
    if result.returncode != 0:
        raise SystemExit(f"failed to compile {name}:\n"
                         f"{result.stdout}{result.stderr}")
    emitted = out_dir / f"{name}.ll"
    if not emitted.is_file():
        raise SystemExit(f"{name}: no IR at {emitted}")
    return emitted.read_text(encoding="utf-8")


def calls(ir: str, symbol: str) -> bool:
    """Is `symbol` called by this module, rather than merely declared?"""
    return re.search(r"call[^\n]*@%s\(" % re.escape(symbol), ir) is not None


def check(name: str, expected: str, ir: str) -> list:
    bulk = calls(ir, BULK_SAVE) or calls(ir, BULK_LOAD)
    walk = calls(ir, WALK_SAVE) or calls(ir, WALK_LOAD)
    witness = WITNESS.search(ir) is not None
    problems = []

    if expected == "bulk":
        if not bulk:
            problems.append(f"{name}: expected the bulk transfer and found no "
                            f"call to {BULK_SAVE}/{BULK_LOAD}")
        if walk:
            problems.append(f"{name}: a dense value reached the walked entry "
                            f"point - the dense fast path has been lost")
        if witness:
            problems.append(f"{name}: a dense value emitted a __bud_witness_, "
                            f"so its elements are visited one at a time")
    else:
        if not walk:
            problems.append(f"{name}: expected the walked transfer and found no "
                            f"call to {WALK_SAVE}/{WALK_LOAD}")
        if not witness:
            problems.append(f"{name}: a walked value emitted no __bud_witness_")
        if bulk:
            problems.append(f"{name}: a walked value also reached the bulk "
                            f"entry point")
    return problems


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--build", choices=["dev", "stable"],
                        help="release tree to test; BUCLE_BUILD when absent")
    parser.add_argument("--keep", action="store_true",
                        help="keep the emitted IR for inspection")
    args = parser.parse_args()

    compiler = pathlib.Path(
        bucle_locator.resolve_or_exit(root=ROOT, build=args.build))
    print(f"bucle: {compiler}")

    if OUT_ROOT.exists():
        shutil.rmtree(OUT_ROOT)

    problems = []
    for name, expected, source_text in CASES:
        ir = emit_ir(compiler, name, source_text, OUT_ROOT / name)
        found = check(name, expected, ir)
        print(f"[{'FAIL' if found else 'ok  '}] {name:24} {expected}")
        problems.extend(found)

    if not args.keep and OUT_ROOT.exists():
        shutil.rmtree(OUT_ROOT)

    if problems:
        print()
        for problem in problems:
            print(f"  {problem}")
        print(f"\n{len(problems)} selection defect(s)")
        return 1
    print(f"\nevery value selects its strategy ({len(CASES)} checked)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
