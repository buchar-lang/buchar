#!/usr/bin/env python3

import pathlib
import sys

from sem_common import (
    CASES_ROOT,
    HARDCODED_ONLY_MARKER,
    collect_case_outputs,
    collect_case_outputs_hconly,
    discover_cases,
    dump_mismatch,
    mismatch_dir,
    read_text_file,
    sem_expected_paths,
    unified_diff,
)


def compare_to_expected(case_dir: pathlib.Path,
                        mode: str,
                        tag: str,
                        expected_path: pathlib.Path,
                        actual: str) -> bool:
    if not expected_path.exists():
        print(f"[SKIP] {case_dir} [{mode}] no {expected_path.name}; run update_golden_sem.py to create it.")
        return True

    expected = read_text_file(expected_path)
    diff = unified_diff(f"{case_dir.name}/{mode}/{tag}", expected, actual)
    if not diff:
        return True

    print(diff)
    return False


def run_case_hconly(case_dir: pathlib.Path) -> bool:
    """Run case in hardcoded mode only; compare sem/bir/ll goldens (skip stdout)."""
    ok_all = True
    expected = sem_expected_paths(case_dir)

    hard_ok, hard_outputs, hard_errors, _ = collect_case_outputs_hconly(case_dir)
    if not hard_ok:
        print(f"[FAIL] {case_dir} [hardcoded] compile failed")
        for key, value in hard_errors.items():
            if value:
                print(value.strip())
        return False

    for tag in ["sem", "bir", "ll"]:
        ok_all &= compare_to_expected(case_dir, "hardcoded", tag, expected[tag], hard_outputs[tag])

    return ok_all


def run_case(case_dir: pathlib.Path) -> bool:
    if (case_dir / HARDCODED_ONLY_MARKER).exists():
        return run_case_hconly(case_dir)

    ok_all = True
    expected = sem_expected_paths(case_dir)

    dyn_ok, dyn_outputs, dyn_errors, _ = collect_case_outputs(case_dir, "dynamic")
    if not dyn_ok:
        print(f"[FAIL] {case_dir} [dynamic] compile/run failed")
        for key, value in dyn_errors.items():
            if value:
                print(value.strip())
        return False

    hard_ok, hard_outputs, hard_errors, _ = collect_case_outputs(case_dir, "hardcoded")
    if not hard_ok:
        print(f"[FAIL] {case_dir} [hardcoded] compile/run failed")
        for key, value in hard_errors.items():
            if value:
                print(value.strip())
        return False

    for tag in ["sem", "bir", "ll", "stdout"]:
        ok_all &= compare_to_expected(case_dir, "dynamic", tag, expected[tag], dyn_outputs[tag])
        ok_all &= compare_to_expected(case_dir, "hardcoded", tag, expected[tag], hard_outputs[tag])
        if dump_mismatch(case_dir, tag, dyn_outputs[tag], hard_outputs[tag]):
            print(f"[FAIL] {case_dir} [{tag}] dynamic != hardcoded")
            ok_all = False

    if ok_all:
        mm = mismatch_dir(case_dir)
        if mm.exists():
            for child in mm.iterdir():
                child.unlink()
            mm.rmdir()

    return ok_all


def main():
    pattern = sys.argv[1] if len(sys.argv) > 1 else None
    if not CASES_ROOT.exists():
        print(f"No semantic cases found at {CASES_ROOT}.", file=sys.stderr)
        sys.exit(0)

    ok_all = True
    for case_dir in sorted(discover_cases(CASES_ROOT, pattern)):
        ok_all &= run_case(case_dir)

    print("OK" if ok_all else "FAIL")
    sys.exit(0 if ok_all else 1)


if __name__ == "__main__":
    main()
