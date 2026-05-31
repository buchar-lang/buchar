#!/usr/bin/env python3
"""GEN-8 full regeneration-idempotence and Dev/Stable equivalence check.

For each language:
  1. Run 'bucle gen --language <lang>' (full gen, all enabled artifacts).
  2. Submit the safe generated artifacts (avoids handwritten-file collisions).
  3. Snapshot the stable-tree content of all generatedSources files.
  4. Repeat for a second cycle.
  5. Compare snapshots from cycle 1 and cycle 2 — must be byte-identical.
     This proves the generator is deterministic and idempotent regardless of
     git HEAD state (no false positives from pre-commit handwritten changes).
  6. Dev/Stable equivalence: compare out/generated/ files with the submitted
     stable-tree files using the generated_files.json index.  After gen+submit,
     every indexed src must match its dst.

Exits 0 if all checks pass; exits 1 on any failure.

Usage:
    python tests/harness/python/check_regen_idempotence.py

Safe artifacts submitted per language
  (excludes init/init-scaffold — interface files are handwritten):
  PASCALLI: lowering, sem, cmake, ast, lexer, parser, fmt
  BUBAS:    lowering, lower-registry, cmake, ast, lexer, parser, fmt
  BUCHAR:   lowering, lower-registry, cmake, sem, ast, lexer, parser
"""

import json
import pathlib
import subprocess
import sys

HERE = pathlib.Path(__file__).resolve()
sys.path.insert(0, str(HERE.parent))

from harness_common import ROOT, find_bucle

BUCLE = find_bucle()

SAFE_ARTIFACTS: dict[str, list[str]] = {
    "pascalli": ["lowering", "sem", "cmake", "ast", "lexer", "parser", "fmt", "tools"],
    "bubas":    ["lowering", "lower-registry", "cmake", "ast", "lexer", "parser", "fmt", "tools"],
    "buchar":   ["lowering", "lower-registry", "cmake", "sem", "ast", "lexer", "parser", "tools"],
}


def run(cmd: list[str]) -> tuple[int, str, str]:
    r = subprocess.run(cmd, capture_output=True, text=True, cwd=str(ROOT))
    return r.returncode, r.stdout, r.stderr


def load_manifest(lang: str) -> dict:
    path = ROOT / "languages" / lang / "manifest.json"
    return json.loads(path.read_text(encoding="utf-8"))


def generated_sources(lang: str) -> list[str]:
    """Language-relative paths declared in manifest.integration.generatedSources."""
    m = load_manifest(lang)
    return m.get("integration", {}).get("generatedSources", [])


def snapshot_stable(lang: str) -> dict[str, bytes | None]:
    """Read the stable-tree content of every generatedSources file."""
    snap: dict[str, bytes | None] = {}
    for rel in generated_sources(lang):
        p = ROOT / "languages" / lang / rel
        snap[rel] = p.read_bytes() if p.exists() else None
    return snap


def diff_snapshots(s1: dict, s2: dict) -> list[str]:
    """Return paths where the two snapshots differ."""
    changed = []
    for k in sorted(set(s1) | set(s2)):
        if s1.get(k) != s2.get(k):
            changed.append(k)
    return changed


def check_index_matches_stable(lang: str, safe_artifacts: list[str]) -> list[str]:
    """Compare src vs dst for entries in safe_artifacts only.

    Filters out init/init-scaffold entries which contain handwritten interface
    files and bootstrap stubs that are intentionally not submitted.
    After gen + submit, every safe-artifact src must match its dst.
    """
    index_path = (ROOT / "out" / "generated" / "languages" / lang
                  / "generated_files.json")
    if not index_path.exists():
        return [f"generated_files.json missing for {lang}"]

    index = json.loads(index_path.read_text(encoding="utf-8"))
    safe_set = set(safe_artifacts)
    errors: list[str] = []
    for entry in index.get("generated", []):
        if entry.get("artifact") not in safe_set:
            continue  # skip init, init-scaffold, and other non-submitted artifacts
        src = ROOT / entry["src"]
        dst = ROOT / entry["dst"]
        if not src.exists():
            errors.append(f"src missing: {entry['src']}")
            continue
        if not dst.exists():
            errors.append(f"dst not submitted: {entry['dst']}")
            continue
        if src.read_bytes() != dst.read_bytes():
            errors.append(f"Dev != Stable: {entry['dst']}")
    return errors


def gen_all(lang: str) -> tuple[bool, str]:
    rc, out, err = run([BUCLE, "gen", "--language", lang])
    if rc != 0:
        return False, f"bucle gen failed (rc={rc}):\n{err.strip()}"
    return True, ""


def submit_artifact(lang: str, artifact: str) -> tuple[bool, str]:
    rc, out, err = run([BUCLE, "submit", "--language", lang, "--what", artifact])
    if rc not in (0,):
        return False, f"submit --what {artifact} failed (rc={rc}):\n{err.strip()}"
    return True, ""


def main() -> int:
    overall_ok = True
    snapshots: dict[str, dict] = {}

    # ── Two-cycle idempotence check ─────────────────────────────────────────
    for cycle in range(1, 3):
        print(f"\n--- Cycle {cycle} ---")
        for lang, artifacts in SAFE_ARTIFACTS.items():
            print(f"\n  [{lang}]", flush=True)

            ok, msg = gen_all(lang)
            if not ok:
                print(f"    [FAIL] gen: {msg}")
                overall_ok = False
                continue

            submit_ok = True
            for art in artifacts:
                ok, msg = submit_artifact(lang, art)
                if not ok:
                    print(f"    [FAIL] submit --what {art}: {msg}")
                    overall_ok = False
                    submit_ok = False

            if not submit_ok:
                continue

            snap = snapshot_stable(lang)

            if cycle == 1:
                snapshots[lang] = snap
                print(f"    [OK]   gen+submit (cycle 1 snapshot saved,"
                      f" {len(snap)} generated files)")
            else:
                prev = snapshots.get(lang, {})
                changed = diff_snapshots(prev, snap)
                if changed:
                    print(f"    [FAIL] not idempotent — these files changed"
                          f" between cycle 1 and cycle 2:")
                    for f in changed:
                        print(f"      {f}")
                    overall_ok = False
                else:
                    print(f"    [OK]   idempotent (cycle 2 == cycle 1,"
                          f" {len(snap)} files)")

    # ── Dev/Stable equivalence check (after final gen) ─────────────────────
    print(f"\n--- Dev/Stable equivalence (gen output vs stable tree) ---")
    for lang, artifacts in SAFE_ARTIFACTS.items():
        errors = check_index_matches_stable(lang, artifacts)
        if errors:
            print(f"  [FAIL] {lang}:")
            for e in errors:
                print(f"    {e}")
            overall_ok = False
        else:
            index_path = (ROOT / "out" / "generated" / "languages" / lang
                          / "generated_files.json")
            n = len(json.loads(index_path.read_text(encoding="utf-8"))
                    .get("generated", []))
            print(f"  [OK]   {lang} ({n} indexed files match stable tree)")

    print()
    if overall_ok:
        print("OK")
        return 0
    print("FAIL")
    return 1


if __name__ == "__main__":
    sys.exit(main())
