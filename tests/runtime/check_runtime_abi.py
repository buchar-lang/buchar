#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Audit the runtime ABI descriptions against what programs actually emit.

BUCLE/RUNTIME-0. Reads every `*_abi.json` description and the inventory written
by harvest_runtime_abi.py, and rejects:

  - a described symbol whose harvested signature differs from the description;
  - a described symbol claiming provenance "ir" that no module defines;
  - a runtime symbol emitted by real programs that no description covers.

The third check is why descriptions carry an `emittedNamePatterns` escape: a
language may lower user code to a symbol sharing the runtime prefix. BUBAS
lowers `def fn sq(x)` to `bubas_fn_sq`, so keying the audit on the prefix alone
would flag every DEF FN in every BASIC program. The versioned `*_rt_v1_*`
rename removes the ambiguity by construction; until then the exclusions are
explicit and reviewable.

The inventory defaults to the committed baseline
(tests/runtime/runtime_abi_baseline.json), so a fresh worktree runs this audit
without first spending four minutes on a harvest. Pass --inventory to audit
against a freshly harvested inventory instead; comparing that harvest to the
baseline - which is what catches an unintended ABI change - is
harvest_runtime_abi.py --check-baseline.

Usage:
    python tests/runtime/check_runtime_abi.py [--inventory PATH]

Exit code 0 when the descriptions and the emitted ABI agree.
"""

import argparse
import json
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
DEFAULT_INVENTORY = ROOT / "tests" / "runtime" / "runtime_abi_baseline.json"

sys.path.insert(0, str(ROOT / "tests" / "runtime"))
# The description set, shared rather than restated, the way this script's
# sibling shares SUITES. Importing is safe: the harvest does its work under a
# __main__ guard. Both scripts must read the same descriptions, because the
# harvest applies their emittedNamePatterns when it writes the baseline and
# this script applies them again to whatever inventory it is given.
from harvest_runtime_abi import DESCRIPTIONS  # noqa: E402  (needs the path above)

# Description type vocabulary -> the LLVM spelling the harvest reports.
# LLVM uses opaque pointers, so every pointer flavour erases to `ptr`; the
# description keeps the richer form because the generated C header needs it.
TO_LLVM = {
    "void": "void",
    "i1": "i1", "i8": "i8", "i16": "i16", "i32": "i32", "i64": "i64",
    "u8": "i8", "u16": "i16", "u32": "i32", "u64": "i64",
    "f32": "float", "f64": "double",
    "ptr": "ptr", "cstr": "ptr",
}


def llvm_type(spelled: str) -> str:
    if spelled.startswith(("handle:", "ptr:", "array:", "buf:")):
        return "ptr"
    if spelled not in TO_LLVM:
        raise KeyError(spelled)
    return TO_LLVM[spelled]


def expected_signature(fn: dict) -> str:
    params = [llvm_type(p["type"]) for p in fn.get("params", [])]
    # A `status` return is returned in memory on this target, so the compiled
    # function is void and takes the result slot as a hidden leading pointer.
    # gen_runtime_abi.py performs this same rewrite when it emits the
    # declaration; doing it here too is what keeps the described signature and
    # the harvested one comparable.
    if fn["returns"] == "status":
        return f'void({", ".join(["ptr"] + params)})'
    return f'{llvm_type(fn["returns"])}({", ".join(params)})'


# The constraints runtime_abi.schema.json states, enforced here so the schema is
# binding without adding a jsonschema dependency to the test path.
FN_REQUIRED = ("name", "legacyName", "visibility", "returns", "params", "state", "doc")
GL_REQUIRED = ("name", "legacyName", "type", "linkage", "state", "doc")
VISIBILITY = {"abi", "internal"}
PROVENANCE = {"ir", "source", "external-object"}
STATE = {"none", "crt", "module", "arc-typeid", "arc-registry", "external"}
LINKAGE = {"internal", "external", "linkonce_odr+comdat"}


def check_shape(rel: str, doc: dict, errors: list) -> None:
    for key in ("owner", "abiVersion", "targetPrefix", "functions"):
        if key not in doc:
            errors.append(f"{rel}: missing required key {key!r}")
    prefix = doc.get("targetPrefix", "")
    if prefix and not re.fullmatch(r"[a-z]+_rt_v[0-9]+_", prefix):
        errors.append(f"{rel}: targetPrefix {prefix!r} is not <owner>_rt_v<N>_")
    for fn in doc.get("functions", []):
        who = fn.get("legacyName", fn.get("name", "<unnamed>"))
        for key in FN_REQUIRED:
            if key not in fn:
                errors.append(f"{rel}: {who} missing required key {key!r}")
        if fn.get("visibility") not in VISIBILITY:
            errors.append(f"{rel}: {who} visibility {fn.get('visibility')!r} invalid")
        if fn.get("provenance", "ir") not in PROVENANCE:
            errors.append(f"{rel}: {who} provenance {fn.get('provenance')!r} invalid")
        if fn.get("state") not in STATE:
            errors.append(f"{rel}: {who} state {fn.get('state')!r} invalid")
    for gl in doc.get("globals", []):
        who = gl.get("legacyName", gl.get("name", "<unnamed>"))
        for key in GL_REQUIRED:
            if key not in gl:
                errors.append(f"{rel}: global {who} missing required key {key!r}")
        if gl.get("linkage") not in LINKAGE:
            errors.append(f"{rel}: global {who} linkage {gl.get('linkage')!r} invalid")


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--inventory", default=str(DEFAULT_INVENTORY))
    args = ap.parse_args()

    inv_path = pathlib.Path(args.inventory)
    if not inv_path.exists():
        print(f"ERROR: no inventory at {inv_path}")
        print("  run: python tests/runtime/harvest_runtime_abi.py --write-baseline")
        return 2
    inv = json.loads(inv_path.read_text(encoding="utf-8"))
    emitted = {row["name"]: row for row in inv["symbols"]}

    errors, warnings = [], []
    described, exclusions = {}, []

    for path in DESCRIPTIONS:
        if not path.exists():
            warnings.append(f"{path.relative_to(ROOT).as_posix()} not written yet")
            continue
        try:
            doc = json.loads(path.read_text(encoding="utf-8"))
        except json.JSONDecodeError as exc:
            errors.append(f"{path.name}: invalid JSON: {exc}")
            continue
        rel = path.relative_to(ROOT).as_posix()
        check_shape(rel, doc, errors)
        for pattern in doc.get("emittedNamePatterns", []):
            exclusions.append(re.compile(pattern))
        for fn in doc.get("functions", []):
            legacy = fn["legacyName"]
            if legacy in described:
                errors.append(f"{rel}: {legacy} is described twice")
            described[legacy] = (rel, fn)

            try:
                want = expected_signature(fn)
            except KeyError as exc:
                errors.append(f"{rel}: {legacy} uses unknown type {exc}")
                continue

            row = emitted.get(legacy)
            provenance = fn.get("provenance", "ir")
            if row is None:
                if provenance == "ir":
                    errors.append(
                        f"{rel}: {legacy} claims provenance 'ir' but no module "
                        f"defines it")
                continue
            if row["sig"] != want:
                errors.append(
                    f"{rel}: {legacy} signature mismatch\n"
                    f"        described: {want}\n"
                    f"        emitted:   {row['sig']}")

    for name, row in sorted(emitted.items()):
        if name in described:
            continue
        if any(rx.match(name) for rx in exclusions):
            continue
        errors.append(
            f"{row['owner']}: {name} {row['sig']} is emitted but no "
            f"description covers it")

    for line in warnings:
        print(f"NOTE: {line}")
    if errors:
        print(f"\nFAIL: {len(errors)} runtime ABI problem(s)\n")
        for line in errors:
            print(f"  - {line}")
        return 1
    scope = (f"{inv['modules']} harvested modules" if "modules" in inv
             else f"the {len(emitted)}-symbol baseline")
    print(f"OK: {len(described)} described symbols agree with {scope}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
