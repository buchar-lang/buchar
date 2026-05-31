#!/usr/bin/env python3
"""GEN-4 regeneration-idempotence check.

Verifies that 'bucle gen lower + bucle submit --what lowering' is a no-op
for all three languages across two consecutive cycles.

Cycle 1: generates and submits — should produce no diff if stable matches gen.
Cycle 2: repeats — proves idempotence rather than mere convergence.

Exit 0 if all cycles and all languages are clean; exit 1 on any failure.

Usage:
    python tests/harness/python/check_regen_idempotence.py
"""

import pathlib
import subprocess
import sys

HERE = pathlib.Path(__file__).resolve()
sys.path.insert(0, str(HERE.parent))

from harness_common import ROOT, find_bucle

BUCLE = find_bucle()
LANGUAGES = ["pascalli", "bubas", "buchar"]


def run(cmd: list[str]) -> tuple[int, str, str]:
    r = subprocess.run(cmd, capture_output=True, text=True, cwd=str(ROOT))
    return r.returncode, r.stdout, r.stderr


def git_diff_lowering(lang: str) -> list[str]:
    """Return list of files under languages/<lang>/lowering/ that differ from HEAD."""
    rc, out, err = run(["git", "diff", "--name-only",
                        f"languages/{lang}/lowering/"])
    if rc != 0:
        return [f"<git diff failed rc={rc}: {err.strip()}>"]
    return [ln.strip() for ln in out.strip().splitlines() if ln.strip()]


def gen_lower(lang: str) -> tuple[bool, str]:
    rc, out, err = run([BUCLE, "gen", "lower", "--language", lang])
    if rc != 0:
        return False, f"gen lower failed (rc={rc}):\n{err.strip()}"
    return True, ""


def submit_lowering(lang: str) -> tuple[bool, str]:
    rc, out, err = run([BUCLE, "submit", "--language", lang, "--what", "lowering"])
    if rc != 0:
        return False, f"submit --what lowering failed (rc={rc}):\n{err.strip()}"
    return True, ""


def main() -> int:
    overall_ok = True

    for cycle in range(1, 3):
        print(f"\n--- Cycle {cycle} ---")
        for lang in LANGUAGES:
            ok, msg = gen_lower(lang)
            if not ok:
                print(f"[FAIL] {lang}: {msg}")
                overall_ok = False
                continue

            ok, msg = submit_lowering(lang)
            if not ok:
                print(f"[FAIL] {lang}: {msg}")
                overall_ok = False
                continue

            diffs = git_diff_lowering(lang)
            if diffs:
                print(f"[FAIL] {lang}: not idempotent after cycle {cycle}:")
                for f in diffs:
                    print(f"  {f}")
                overall_ok = False
            else:
                print(f"[OK]   {lang}")

    print()
    if overall_ok:
        print("OK")
        return 0
    print("FAIL")
    return 1


if __name__ == "__main__":
    sys.exit(main())
