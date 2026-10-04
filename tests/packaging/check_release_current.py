# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Prove that a release, its web export and the site's import describe HEAD (DOCS/WEB-2).

A release run leaves copies of the tree behind - the packages and their record
under `out/package/`, the export under `out/web-export/<version>/`, and the
import in a `buchar-lang` worktree's `imports/<version>/`. None of them updates
itself, and each command that writes one checks only its own step. A copy left
from an earlier commit is therefore indistinguishable from a current one until
someone compares commits by eye, which is how an export from before a new
example reached the site while the installer beside it carried the example.

This compares them instead. It reads files only, and fails when:

* the worktree is dirty now - a check made after the freshness gates of
  `installer_from_scratch.md` step 4, so a gate's leftover diff fails here;
* the release record names another commit, a dirty tree, or another preset,
  or a package it lists is missing or differs from its recorded hash;
* the export names another commit or a dirty tree, does not match its own
  manifest, carries another release record, or holds example bundles that
  differ from `examples/` as the worktree holds them now;
* the import's manifest is not the export's, byte for byte, or the import
  does not match it.

Without `--site` the import is not checked, and the report says `[skip]` for
it rather than passing it.

Run, from the worktree the release was cut in:

    python tests/packaging/check_release_current.py --build stable \\
        --site <buchar-lang-worktree>
"""

from __future__ import annotations

from pathlib import Path
import argparse
import json
import sys

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "src" / "scripts" / "windows" / "packaging"))
sys.path.insert(0, str(ROOT / "tests" / "docs"))
import release  # noqa: E402
import shipped_docs  # noqa: E402

MANIFEST = "manifest.json"
SHOWN_DIFFERENCES = 5


def load(path: Path) -> dict:
    return json.loads(path.read_text(encoding="utf-8"))


def tree_files(root: Path) -> dict[str, Path]:
    return {path.relative_to(root).as_posix(): path
            for path in sorted(root.rglob("*")) if path.is_file()}


def summary(differences: list[str]) -> str:
    shown = "; ".join(differences[:SHOWN_DIFFERENCES])
    more = len(differences) - SHOWN_DIFFERENCES
    return shown + (f"; and {more} more" if more > 0 else "")


def manifest_differences(folder: Path, manifest: dict) -> list[str]:
    """Where `folder` departs from the file list its manifest records."""
    listed = manifest["files"]
    present = {rel: path for rel, path in tree_files(folder).items()
               if rel != MANIFEST}
    differences = [f"missing {rel}" for rel in sorted(set(listed) - set(present))]
    differences += [f"unlisted {rel}" for rel in sorted(set(present) - set(listed))]
    for rel in sorted(set(listed) & set(present)):
        entry, path = listed[rel], present[rel]
        if (path.stat().st_size != entry["size"]
                or release.sha256(path) != entry["sha256"]):
            differences.append(f"changed {rel}")
    return differences


def check_commit(report: release.Report, label: str, commit: str,
                 dirty: bool, head: str) -> None:
    if commit != head:
        report.fail(f"{label} was made from {commit}, not HEAD {head}")
    elif dirty:
        report.fail(f"{label} was made from a dirty worktree at {commit}")
    else:
        report.ok(f"{label} was made from HEAD, clean")


def check_record(report: release.Report, record_path: Path, preset: str,
                 head: str) -> dict | None:
    if not record_path.is_file():
        report.fail(f"{release.shown(record_path)} does not exist; cut the "
                    f"release first")
        return None
    record = load(record_path)
    check_commit(report, "release record", record["commit"],
                 record["worktree_dirty"], head)
    if record["preset"] != preset:
        report.fail(f"release record was cut from {record['preset']}, "
                     f"not {preset}")
    differences = []
    for artefact in record["artefacts"]:
        path = record_path.parent / artefact["file"]
        if not path.is_file():
            differences.append(f"missing {artefact['file']}")
        elif release.sha256(path) != artefact["sha256"]:
            differences.append(f"changed {artefact['file']}")
    if differences:
        report.fail(f"packages differ from the release record: "
                    f"{summary(differences)}")
    else:
        report.ok(f"{len(record['artefacts'])} packages match the release "
                  f"record")
    return record


def check_export(report: release.Report, export: Path, record_path: Path,
                 head: str) -> Path | None:
    manifest_path = export / MANIFEST
    if not manifest_path.is_file():
        report.fail(f"{release.shown(manifest_path)} does not exist; run "
                    f"web_export.py")
        return None
    manifest = load(manifest_path)
    check_commit(report, "web export", manifest["commit"], manifest["dirty"],
                 head)

    differences = manifest_differences(export, manifest)
    if differences:
        report.fail(f"web export departs from its manifest: "
                    f"{summary(differences)}")
    else:
        report.ok(f"web export matches its manifest "
                  f"({len(manifest['files'])} files)")

    exported_record = export / "release" / record_path.name
    if not exported_record.is_file():
        report.fail("web export carries no release record; run web_export.py "
                    "with --release-record")
    elif (record_path.is_file() and release.sha256(exported_record)
          != release.sha256(record_path)):
        report.fail("web export carries another release record than "
                    f"{release.shown(record_path)}")
    else:
        report.ok("web export carries this release record")

    # The examples are copied from the tree, not rendered, so they can be
    # compared directly - the one part of the export a reader checks first.
    source = ROOT / shipped_docs.EXAMPLE_ROOT
    copied = export / shipped_docs.EXAMPLE_ROOT
    absent, stale, changed = [], [], []
    for bundle in shipped_docs.EXAMPLE_BUNDLES:
        here = tree_files(source / bundle)
        there = tree_files(copied / bundle)
        absent += [f"not exported {bundle}/{rel}"
                   for rel in sorted(set(here) - set(there))]
        stale += [f"no longer in the tree {bundle}/{rel}"
                  for rel in sorted(set(there) - set(here))]
        changed += [f"changed {bundle}/{rel}"
                    for rel in sorted(set(here) & set(there))
                    if here[rel].read_bytes() != there[rel].read_bytes()]
    # A file the export lacks is the likeliest reason to run this, so it leads.
    differences = absent + stale + changed
    if differences:
        report.fail(f"exported examples differ from {shipped_docs.EXAMPLE_ROOT}: "
                    f"{summary(differences)}")
    else:
        report.ok(f"exported examples equal {shipped_docs.EXAMPLE_ROOT} "
                  f"({len(shipped_docs.EXAMPLE_BUNDLES)} bundles)")
    return manifest_path


def check_import(report: release.Report, imported: Path,
                 export_manifest: Path) -> None:
    manifest_path = imported / MANIFEST
    if not manifest_path.is_file():
        report.fail(f"{manifest_path} does not exist; import the export first")
        return
    if release.sha256(manifest_path) != release.sha256(export_manifest):
        manifest = load(manifest_path)
        report.fail(f"site import is another export (commit "
                    f"{manifest['commit']}); re-import with --replace")
        return
    report.ok("site import is this export")
    differences = manifest_differences(imported, load(manifest_path))
    if differences:
        report.fail(f"site import departs from its manifest: "
                    f"{summary(differences)}")
    else:
        report.ok("site import matches its manifest")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--build", choices=sorted(release.PRESETS),
                        required=True,
                        help="the release tree the release was cut from")
    parser.add_argument("--export-root", type=Path,
                        default=ROOT / "out" / "web-export",
                        help="where web_export.py wrote <version>/ "
                             "(default out/web-export)")
    parser.add_argument("--site", type=Path,
                        help="the buchar-lang worktree whose imports/<version>/ "
                             "is checked; without it the import is skipped")
    args = parser.parse_args()

    preset = release.PRESETS[args.build]
    build = ROOT / "out" / "build" / f"{preset}-win"
    if not (build / "CPackConfig.cmake").is_file():
        print(f"error: {release.shown(build)} has no CPackConfig.cmake; "
              f"configure and build the {preset} preset first", file=sys.stderr)
        return 2
    config = release.cpack_config(build)
    version = config["CPACK_PACKAGE_VERSION"]
    record_path = (Path(config["CPACK_PACKAGE_DIRECTORY"])
                   / f"{config['CPACK_PACKAGE_FILE_NAME']}-release.json")

    head = release.git("rev-parse", "HEAD")
    print(f"head:    {head}")
    print(f"version: {version}")
    report = release.Report()

    if release.git("status", "--porcelain"):
        report.fail("the worktree is dirty now; a freshness gate left a "
                    "change, or HEAD is not what was released")
    else:
        report.ok("the worktree is clean")

    check_record(report, record_path, preset, head)
    export_manifest = check_export(report, args.export_root.resolve() / version,
                                   record_path, head)
    if args.site is None:
        report.skip("site import not checked; pass --site <buchar-lang-worktree>")
    elif export_manifest is not None:
        check_import(report, args.site.resolve() / "imports" / version,
                     export_manifest)
    else:
        report.skip("site import not checked: there is no export to compare")

    print(f"\n{report.checks} checks, {len(report.failures)} failed, "
          f"{len(report.skips)} skipped")
    return 1 if report.failures else 0


if __name__ == "__main__":
    sys.exit(main())
