#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""GR-0/GR-2 regression checks for the indexed submit command.

This harness proves that schema-v2 full submission preserves handwritten files,
then uses disposable fixture paths to verify strict indexed-submit preflight
and previous-lock-only cleanup.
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
FACTORY_RESET_LANGUAGES = set(LANGUAGES)
FIXTURE_LANG = "__gr0_submit_fixture"
FIXTURE_GEN_ROOT = ROOT / "out" / "generated" / "languages" / FIXTURE_LANG
FIXTURE_STABLE_ROOT = ROOT / "languages" / FIXTURE_LANG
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
    checked_rmtree(FIXTURE_STABLE_ROOT)
    checked_rmtree(FIXTURE_TMP_ROOT)
    FIXTURE_GEN_ROOT.mkdir(parents=True)
    FIXTURE_STABLE_ROOT.mkdir(parents=True)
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
        json.dumps(
            {"schemaVersion": 1, "language": FIXTURE_LANG, "generated": entries},
            indent=2,
        )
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
    integration = manifest.get("integration", {})
    ownership = manifest.get("ownership", {}).get("handwritten", {})
    declared = integration.get("handwrittenSources", [])
    if manifest.get("schemaVersion") == 2:
        declared = (
            ownership.get("sources", [])
            + ownership.get("headers", [])
            + ownership.get("resources", [])
        )
    result: dict[str, str] = {}
    for rel in declared:
        path = ROOT / "languages" / lang / rel
        result[rel] = hash_file(path)
    return result


def check_real_submit_all_guarded() -> bool:
    ok = True
    print("--- Real language submit --what all collision guard ---")
    for lang in LANGUAGES:
        before = handwritten_hashes(lang)
        rc, _out, err = run([BUCLE, "submit", "--language", lang, "--what", "all"])
        after = handwritten_hashes(lang)
        if lang in FACTORY_RESET_LANGUAGES and rc == 0 and before == after:
            print(f"  [OK]   {lang}: schema-v2 factory reset preserved handwritten files")
        elif lang in FACTORY_RESET_LANGUAGES:
            print(f"  [FAIL] {lang}: schema-v2 factory reset failed")
            print(err.rstrip())
            ok = False
        elif rc == 0:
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
    source = FIXTURE_GEN_ROOT / "collision-source.cpp"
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


def check_duplicate_destination_rejected() -> bool:
    reset_fixture()
    first = FIXTURE_GEN_ROOT / "duplicate-first.cpp"
    second = FIXTURE_GEN_ROOT / "duplicate-second.cpp"
    destination = FIXTURE_STABLE_ROOT / "duplicate.out"
    first.write_text("first\n", encoding="utf-8")
    second.write_text("second\n", encoding="utf-8")
    write_index(
        [
            {"artifact": "fixture", "src": repo_rel(first), "dst": repo_rel(destination)},
            {"artifact": "fixture", "src": repo_rel(second), "dst": repo_rel(destination)},
        ]
    )
    rc, _out, err = submit_fixture()
    reproduced = rc != 0 and "duplicate indexed destination" in err and not destination.exists()
    print(
        "  [OK]   duplicate destination rejected before copy"
        if reproduced
        else "  [FAIL] duplicate destination was not rejected before copy"
    )
    return reproduced


def check_missing_source_rejected() -> bool:
    reset_fixture()
    missing = FIXTURE_GEN_ROOT / "does-not-exist.cpp"
    destination = FIXTURE_STABLE_ROOT / "missing-source.out"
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
    reproduced = rc != 0 and "indexed source is missing" in err and not destination.exists()
    print(
        "  [OK]   missing indexed source rejected before copy"
        if reproduced
        else "  [FAIL] missing indexed source was not rejected before copy"
    )
    return reproduced


def check_destination_escape_rejected() -> bool:
    reset_fixture()
    source = FIXTURE_GEN_ROOT / "escape-source.cpp"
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
    rc, _out, err = submit_fixture()
    reproduced = rc != 0 and "indexed destination escapes" in err and not destination.exists()
    print(
        "  [OK]   destination outside languages/<lang> rejected"
        if reproduced
        else "  [FAIL] destination escape was not rejected"
    )
    return reproduced


def check_source_escape_rejected() -> bool:
    reset_fixture()
    source = FIXTURE_TMP_ROOT / "escaped-source.cpp"
    destination = FIXTURE_STABLE_ROOT / "escaped-source.out"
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
    rc, _out, err = submit_fixture()
    reproduced = rc != 0 and "indexed source escapes" in err and not destination.exists()
    print(
        "  [OK]   source outside out/generated/languages/<lang> rejected"
        if reproduced
        else "  [FAIL] source escape was not rejected"
    )
    return reproduced


def check_unsupported_schema_rejected() -> bool:
    reset_fixture()
    source = FIXTURE_GEN_ROOT / "schema-source.cpp"
    destination = FIXTURE_STABLE_ROOT / "schema-source.out"
    source.write_text("schema\n", encoding="utf-8")
    (FIXTURE_GEN_ROOT / "generated_files.json").write_text(
        json.dumps(
            {
                "schemaVersion": 999,
                "language": FIXTURE_LANG,
                "generated": [
                    {
                        "artifact": "fixture",
                        "src": repo_rel(source),
                        "dst": repo_rel(destination),
                    }
                ],
            },
            indent=2,
        )
        + "\n",
        encoding="utf-8",
    )
    rc, _out, err = submit_fixture()
    reproduced = rc != 0 and "supported schemaVersion 1" in err and not destination.exists()
    print(
        "  [OK]   unsupported lock schema rejected"
        if reproduced
        else "  [FAIL] unsupported lock schema was not rejected"
    )
    return reproduced


def check_previous_lock_only_cleanup() -> bool:
    reset_fixture()
    old_source = FIXTURE_GEN_ROOT / "old.cpp"
    old_destination = FIXTURE_STABLE_ROOT / "old.cpp"
    old_source.write_text("old\n", encoding="utf-8")
    write_index(
        [
            {
                "artifact": "fixture",
                "src": repo_rel(old_source),
                "dst": repo_rel(old_destination),
            }
        ]
    )
    first_rc, _out, _err = submit_fixture()

    new_source = FIXTURE_GEN_ROOT / "new.cpp"
    new_destination = FIXTURE_STABLE_ROOT / "new.cpp"
    new_source.write_text("new\n", encoding="utf-8")
    write_index(
        [
            {
                "artifact": "fixture",
                "src": repo_rel(new_source),
                "dst": repo_rel(new_destination),
            }
        ]
    )
    second_rc, _out, _err = run(
        [
            BUCLE,
            "submit",
            "--language",
            FIXTURE_LANG,
            "--manifest",
            repo_rel(FIXTURE_MANIFEST),
            "--clean",
        ]
    )
    lock = FIXTURE_STABLE_ROOT / ".bucle" / "generated_files.lock.json"
    promoted = json.loads(lock.read_text(encoding="utf-8")) if lock.exists() else {}
    generated = promoted.get("generated", [])
    reproduced = (
        first_rc == 0
        and second_rc == 0
        and not old_destination.exists()
        and new_destination.read_text(encoding="utf-8") == "new\n"
        and len(generated) == 1
        and generated[0].get("dst") == repo_rel(new_destination)
    )
    print(
        "  [OK]   --clean --what all removed only obsolete previous-lock destination"
        if reproduced
        else "  [FAIL] previous-lock-only cleanup did not behave as expected"
    )
    return reproduced


def main() -> int:
    ok = check_real_submit_all_guarded()
    print("\n--- Disposable fixture submit baseline ---")
    try:
        ok = check_fixture_collision_guard() and ok
        ok = check_duplicate_destination_rejected() and ok
        ok = check_missing_source_rejected() and ok
        ok = check_destination_escape_rejected() and ok
        ok = check_source_escape_rejected() and ok
        ok = check_unsupported_schema_rejected() and ok
        ok = check_previous_lock_only_cleanup() and ok
    finally:
        checked_rmtree(FIXTURE_GEN_ROOT)
        checked_rmtree(FIXTURE_STABLE_ROOT)
        checked_rmtree(FIXTURE_TMP_ROOT)

    print()
    if ok:
        print("OK (GR-2 indexed-submit protections active)")
        return 0
    print("FAIL")
    return 1


if __name__ == "__main__":
    sys.exit(main())
