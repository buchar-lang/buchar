#!/usr/bin/env python3

import argparse
import pathlib
import sys

from sem_common import (
    CASES_ROOT,
    HARDCODED_ONLY_MARKER,
    collect_case_outputs,
    collect_case_outputs_hconly,
    discover_cases,
    dump_mismatch,
    sem_expected_paths,
    write_text_file,
)


def maybe_write(path: pathlib.Path, content: str, write_missing: bool, force: bool):
    if path.exists() and not force:
        print(f"keep  {path} (exists; use --force to overwrite)")
        return
    if (not path.exists()) and (not write_missing) and (not force):
        print(f"skip  {path} (missing; use --write-missing or --force)")
        return
    write_text_file(path, content)
    print(f"wrote {path}")


def update_case_hconly(case_dir: pathlib.Path, write_missing: bool, force: bool) -> bool:
    """Snapshot hardcoded-only case (sem/bir/ll; no stdout)."""
    hard_ok, hard_outputs, hard_errors, _ = collect_case_outputs_hconly(case_dir)
    if not hard_ok:
        print(f"[FAIL] {case_dir} hardcoded compile failed; cannot snapshot.")
        for key, value in hard_errors.items():
            if value:
                print(value.strip())
        return False

    expected = sem_expected_paths(case_dir)
    for tag in ["sem", "bir", "ll"]:
        maybe_write(expected[tag], hard_outputs[tag], write_missing, force)
    return True


def update_case(case_dir: pathlib.Path, write_missing: bool, force: bool) -> bool:
    if (case_dir / HARDCODED_ONLY_MARKER).exists():
        return update_case_hconly(case_dir, write_missing, force)

    dyn_ok, dyn_outputs, dyn_errors, _ = collect_case_outputs(case_dir, "dynamic")
    if not dyn_ok:
        print(f"[FAIL] {case_dir} dynamic compile/run failed; cannot snapshot.")
        for key, value in dyn_errors.items():
            if value:
                print(value.strip())
        return False

    hard_ok, hard_outputs, hard_errors, _ = collect_case_outputs(case_dir, "hardcoded")
    if not hard_ok:
        print(f"[WARN] {case_dir} hardcoded compile/run failed during parity check.")
        for key, value in hard_errors.items():
            if value:
                print(value.strip())
    else:
        for tag in ["sem", "bir", "ll", "stdout"]:
            if dump_mismatch(case_dir, tag, dyn_outputs[tag], hard_outputs[tag]):
                print(f"[WARN] {case_dir} [{tag}] dynamic != hardcoded. Dynamic snapshots will still be written.")

    expected = sem_expected_paths(case_dir)
    for tag, path in expected.items():
        maybe_write(path, dyn_outputs[tag], write_missing, force)
    return True


def main():
    ap = argparse.ArgumentParser(
        description="Update or bootstrap Pascalli semantic golden snapshots."
    )
    ap.add_argument(
        "path",
        nargs="?",
        default=str(CASES_ROOT),
        help="semantic case dir or parent (default: languages/pascalli/tests/sem)",
    )
    ap.add_argument(
        "--write-missing",
        action="store_true",
        help="write snapshots only if missing",
    )
    ap.add_argument(
        "--force",
        action="store_true",
        help="overwrite existing snapshots",
    )
    args = ap.parse_args()

    base = pathlib.Path(args.path).resolve()
    cases = [base] if (base / "main.pas").exists() else sorted(discover_cases(base, None))
    if not cases:
        print("No semantic cases found.")
        return 0

    ok_all = True
    for case_dir in cases:
        ok_all &= update_case(case_dir, args.write_missing, args.force)

    print("DONE" if ok_all else "FAILED")
    sys.exit(0 if ok_all else 1)


if __name__ == "__main__":
    main()
