#!/usr/bin/env python3
"""GR-0 baseline characterization for the indexed submit command.

This harness records the pre-GR-1/GR-2 behavior. It proves that real language
`submit --what all` runs reject handwritten collisions, then uses disposable
fixture paths to reproduce submit protections that are still missing.

The known-defect checks intentionally pass when the current unsafe behavior is
observed. Flip those expectations when GR-2 hardens submit preflight.
"""

import hashlib
import json
import pathlib
import shutil
import subprocess
import sys

HERE = pathlib.Path(__file__).resolve()
sys.path.insert(0, str(HERE.parent))

from harness_common import ROOT, find_bucle


BUCLE = find_bucle()
LANGUAGES = ("pascalli", "bubas", "buchar")
FIXTURE_LANG = "__gr0_submit_fixture"
FIXTURE_GEN_ROOT = ROOT / "out" / "generated" / "languages" / FIXTURE_LANG
FIXTURE_TMP_ROOT = ROOT / "local" / "tmp" / "gr0_submit_baseline"
FIXTURE_MANIFEST = FIXTURE_TMP_ROOT / "manifest.json"


def run(args: list[str]) -> tuple[int, str, str]:
    completed = subprocess.run(
        args,
        cwd=ROOT,
        capture_output=True,
        text=True,
    )
    return completed.returncode, completed.stdout, completed.stderr


def repo_rel(path: pathlib.Path) -> str:
    return path.resolve().relative_to(ROOT.resolve()).as_posix()


def checked_rmtree(path: pathlib.Path) -> None:
    resolved = path.resolve()
    root = ROOT.resolve()
    if resolved == root or root not in resolved.parents:
        raise RuntimeError(f"refusing to remove path outside workspace: {resolved}")
    if path.exists():
        shutil.rmtree(path)


def reset_fixture() -> None:
    checked_rmtree(FIXTURE_GEN_ROOT)
    checked_rmtree(FIXTURE_TMP_ROOT)
    FIXTURE_GEN_ROOT.mkdir(parents=True)
    FIXTURE_TMP_ROOT.mkdir(parents=True)
    FIXTURE_MANIFEST.write_text(
        json.dumps(
            {
                "language": FIXTURE_LANG,
                "integration": {
                    "handwrittenSources": ["protected.cpp"],
                    "generatedSources": [],
                },
            },
            indent=2,
        )
        + "\n",
        encoding="utf-8",
    )


def write_index(entries: list[dict[str, str]]) -> None:
    (FIXTURE_GEN_ROOT / "generated_files.json").write_text(
        json.dumps({"language": FIXTURE_LANG, "generated": entries}, indent=2)
        + "\n",
        encoding="utf-8",
    )


def submit_fixture() -> tuple[int, str, str]:
    return run(
        [
            BUCLE,
            "submit",
            "--language",
            FIXTURE_LANG,
            "--manifest",
            repo_rel(FIXTURE_MANIFEST),
            "--what",
            "all",
        ]
    )


def hash_file(path: pathlib.Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def handwritten_hashes(lang: str) -> dict[str, str]:
    manifest = json.loads(
        (ROOT / "languages" / lang / "manifest.json").read_text(encoding="utf-8")
    )
    result: dict[str, str] = {}
    for rel in manifest.get("integration", {}).get("handwrittenSources", []):
        path = ROOT / "languages" / lang / rel
        result[rel] = hash_file(path)
    return result


def check_real_submit_all_rejected() -> bool:
    ok = True
    print("--- Real language submit --what all collision guard ---")
    for lang in LANGUAGES:
        before = handwritten_hashes(lang)
        rc, _out, err = run([BUCLE, "submit", "--language", lang, "--what", "all"])
        after = handwritten_hashes(lang)
        if rc == 0:
            print(f"  [FAIL] {lang}: submit unexpectedly succeeded")
            ok = False
        elif before != after:
            print(f"  [FAIL] {lang}: handwritten file content changed")
            ok = False
        elif "declared handwritten" not in err:
            print(f"  [FAIL] {lang}: rejected for an unexpected reason")
            print(err.rstrip())
            ok = False
        else:
            print(f"  [OK]   {lang}: rejected before handwritten overwrite")
    return ok


def check_fixture_collision_guard() -> bool:
    reset_fixture()
    source = FIXTURE_TMP_ROOT / "collision-source.cpp"
    source.write_text("generated\n", encoding="utf-8")
    write_index(
        [
            {
                "artifact": "fixture",
                "src": repo_rel(source),
                "dst": f"languages/{FIXTURE_LANG}/protected.cpp",
            }
        ]
    )
    rc, _out, err = submit_fixture()
    ok = rc != 0 and "declared handwritten" in err
    print(
        "  [OK]   handwritten collision rejected"
        if ok
        else "  [FAIL] handwritten collision was not rejected"
    )
    return ok


def check_duplicate_destination_known_defect() -> bool:
    reset_fixture()
    first = FIXTURE_TMP_ROOT / "duplicate-first.cpp"
    second = FIXTURE_TMP_ROOT / "duplicate-second.cpp"
    destination = FIXTURE_TMP_ROOT / "duplicate.out"
    first.write_text("first\n", encoding="utf-8")
    second.write_text("second\n", encoding="utf-8")
    write_index(
        [
            {"artifact": "fixture", "src": repo_rel(first), "dst": repo_rel(destination)},
            {"artifact": "fixture", "src": repo_rel(second), "dst": repo_rel(destination)},
        ]
    )
    rc, _out, _err = submit_fixture()
    reproduced = rc == 0 and destination.read_text(encoding="utf-8") == "second\n"
    print(
        "  [XFAIL] duplicate destination accepted; final copy wins"
        if reproduced
        else "  [FAIL] expected duplicate-destination baseline was not reproduced"
    )
    return reproduced


def check_missing_source_known_defect() -> bool:
    reset_fixture()
    missing = FIXTURE_TMP_ROOT / "does-not-exist.cpp"
    destination = FIXTURE_TMP_ROOT / "missing-source.out"
    write_index(
        [
            {
                "artifact": "fixture",
                "src": repo_rel(missing),
                "dst": repo_rel(destination),
            }
        ]
    )
    rc, _out, err = submit_fixture()
    reproduced = rc == 0 and "source not found, skipping" in err and not destination.exists()
    print(
        "  [XFAIL] missing indexed source skipped with success status"
        if reproduced
        else "  [FAIL] expected missing-source baseline was not reproduced"
    )
    return reproduced


def check_path_escape_known_defect() -> bool:
    reset_fixture()
    source = FIXTURE_TMP_ROOT / "escape-source.cpp"
    destination = FIXTURE_TMP_ROOT / "escaped-destination.out"
    source.write_text("escaped\n", encoding="utf-8")
    write_index(
        [
            {
                "artifact": "fixture",
                "src": repo_rel(source),
                "dst": repo_rel(destination),
            }
        ]
    )
    rc, _out, _err = submit_fixture()
    reproduced = rc == 0 and destination.read_text(encoding="utf-8") == "escaped\n"
    print(
        "  [XFAIL] destination outside languages/<lang> accepted"
        if reproduced
        else "  [FAIL] expected path-containment baseline was not reproduced"
    )
    return reproduced


def main() -> int:
    ok = check_real_submit_all_rejected()
    print("\n--- Disposable fixture submit baseline ---")
    try:
        ok = check_fixture_collision_guard() and ok
        ok = check_duplicate_destination_known_defect() and ok
        ok = check_missing_source_known_defect() and ok
        ok = check_path_escape_known_defect() and ok
    finally:
        checked_rmtree(FIXTURE_GEN_ROOT)
        checked_rmtree(FIXTURE_TMP_ROOT)

    print()
    if ok:
        print("OK (GR-0 baseline captured; XFAIL items remain for GR-2)")
        return 0
    print("FAIL")
    return 1


if __name__ == "__main__":
    sys.exit(main())
