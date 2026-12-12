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
* a record's `<name>-SHA256SUMS.txt` is not its hashes by base name, or two
  files of the flat GitHub release would share a name (DG-IP-5-B);
* a winget manifest beside BUCHAR's record names another installer, or an
  `InstallerUrl` other than `web_export.py`'s rule composes (DG-IP-5-C);
* the record does not list one download per editor, or a download differs
  from `editors/` as the worktree holds it now, or the export's copy differs
  from the record's (DG-WEB-7-A);
* the export is not manifest format 2, names another commit or a dirty tree,
  does not match its own manifest, carries another release record in
  `buchar/release/`, or holds example bundles that differ from `examples/` as
  the worktree holds them now;
* a benchmark record was made from a dirty tree, predates a change to its
  benchmark's sources, or is not what its `content/` was drawn from, or the
  export's benchmark figures differ from that content (DG-WEB-3-C);
* the import's manifest is not the export's, byte for byte, or the import
  does not match it;
* bglab's release record (CLI/BUCLE-LAB-5) names another commit, a dirty tree
  or another preset, a package it lists is missing or changed, the export's
  `bglab/release/` carries another record, or the export's starters differ
  from `examples/bglab/` (DG-BUCLE-LAB-5-B), or its `.bg` extension download
  is missing or differs from `editors/` as the worktree holds it now
  (DG-BGLAB-1-C).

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
sys.path.insert(0, str(ROOT / "benchmarks"))
import editor_packages  # noqa: E402
import generate_content  # noqa: E402
import release  # noqa: E402
import shipped_docs  # noqa: E402
import web_export  # noqa: E402
import winget_manifest  # noqa: E402

MANIFEST = "manifest.json"
EXPORT_FORMAT = 2  # web_export.py's FORMAT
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
                 head: str, label: str = "release record") -> dict | None:
    if not record_path.is_file():
        report.fail(f"{release.shown(record_path)} does not exist; cut the "
                    f"release first")
        return None
    record = load(record_path)
    check_commit(report, label, record["commit"],
                 record["worktree_dirty"], head)
    if record["preset"] != preset:
        report.fail(f"{label} was cut from {record['preset']}, "
                     f"not {preset}")
    differences = []
    for artefact in record["artefacts"]:
        path = record_path.parent / artefact["file"]
        if not path.is_file():
            differences.append(f"missing {artefact['file']}")
        elif release.sha256(path) != artefact["sha256"]:
            differences.append(f"changed {artefact['file']}")
    if differences:
        report.fail(f"packages differ from the {label}: "
                    f"{summary(differences)}")
    else:
        report.ok(f"{len(record['artefacts'])} packages match the {label}")
    return record


def sums_path(record_path: Path) -> Path:
    return record_path.with_name(
        record_path.name.removesuffix("-release.json") + "-SHA256SUMS.txt")


def check_checksums(report: release.Report, record: dict, record_path: Path,
                    label: str = "release record") -> None:
    """DG-IP-5-B: the checksum file states the record's hashes by base name,
    so a release downloaded into one folder passes `sha256sum -c`."""
    sums = sums_path(record_path)
    if not sums.is_file():
        report.fail(f"{release.shown(sums)} is missing beside the {label}")
    elif sums.read_bytes() != release.checksums(
            record["artefacts"]).encode("utf-8"):
        report.fail(f"{release.shown(sums)} is not the {label}'s hashes by "
                    f"base name; cut the release again")
    else:
        report.ok(f"{sums.name} names the {label}'s "
                  f"{len(record['artefacts'])} files by base name")


def check_flat_release(report: release.Report,
                       records: list[tuple[Path, dict]]) -> None:
    """DG-IP-5-B: every file a GitHub release carries has a name of its own.

    The release is flat and carries both products: each record, its checksum
    file and every artefact it lists, by base name. Two files with one name
    could not both be uploaded, and one checksum line would accuse the other.
    """
    names: dict[str, list[str]] = {}
    for record_path, record in records:
        assets = [record_path.name, sums_path(record_path).name]
        assets += [Path(artefact["file"]).name
                   for artefact in record["artefacts"]]
        for name in assets:
            names.setdefault(name, []).append(record["product"])
    clashes = [f"{name} ({', '.join(products)})"
               for name, products in sorted(names.items())
               if len(products) > 1]
    if clashes:
        report.fail(f"release assets share a name, so the release cannot be "
                    f"flat: {summary(clashes)}")
    else:
        report.ok(f"{len(names)} release assets, each with a name of its own")


def check_installer_url(report: release.Report, record: dict,
                        record_path: Path) -> None:
    """DG-IP-5-C: a winget manifest beside the record names the installer at
    the URL the export's rule composes, and the installer this record hashed.

    The site composes its download links by that rule and checks the
    installer's against the exported manifest, so a manifest written with
    another `--installer-url` would fail the site's build; this fails first.
    """
    installer = next((artefact for artefact in record["artefacts"]
                      if artefact["kind"] == "installer"), None)
    manifests = sorted(record_path.parent.glob(
        f"winget*/manifests/*/*/*/{record['version']}/"
        f"{winget_manifest.PACKAGE_IDENTIFIER}.installer.yaml"))
    if installer is None or not manifests:
        report.skip("winget manifest not checked: none beside the release "
                    "record (release.py writes one with --installer-url)")
        return
    expected = web_export.download_url(record["version"], installer["file"])
    differences = []
    for manifest in manifests:
        fields = {}
        for line in manifest.read_text(encoding="utf-8").splitlines():
            key, _, value = line.strip().lstrip("- ").partition(": ")
            if key in ("InstallerUrl", "InstallerSha256"):
                fields[key] = value.strip("'").replace("''", "'")
        shown = manifest.relative_to(record_path.parent).parts[0]
        if fields.get("InstallerUrl") != expected:
            differences.append(f"{shown} names {fields.get('InstallerUrl')}")
        if fields.get("InstallerSha256", "").lower() != installer["sha256"]:
            differences.append(f"{shown} hashes another installer")
    if differences:
        report.fail(f"winget manifest is not this release's at "
                    f"{expected}: {summary(differences)}")
    else:
        report.ok(f"winget manifest names the installer at the export's URL "
                  f"rule, {expected}")


def check_export(report: release.Report, export: Path, record_path: Path,
                 head: str) -> Path | None:
    manifest_path = export / MANIFEST
    if not manifest_path.is_file():
        report.fail(f"{release.shown(manifest_path)} does not exist; run "
                    f"web_export.py")
        return None
    manifest = load(manifest_path)
    if manifest.get("format") != EXPORT_FORMAT:
        report.fail(f"web export is manifest format {manifest.get('format')}, "
                    f"not {EXPORT_FORMAT}; run web_export.py again")
        return None
    check_commit(report, "web export", manifest["commit"], manifest["dirty"],
                 head)

    differences = manifest_differences(export, manifest)
    if differences:
        report.fail(f"web export departs from its manifest: "
                    f"{summary(differences)}")
    else:
        report.ok(f"web export matches its manifest "
                  f"({len(manifest['files'])} files)")

    exported_record = export / "buchar" / "release" / record_path.name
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
    copied = export / "buchar" / shipped_docs.EXAMPLE_ROOT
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


def check_bglab_export(report: release.Report, export: Path,
                       record_path: Path) -> None:
    """DG-BUCLE-LAB-5-B: the export's bglab/ subtree is this release's.

    Its pages are rendered and covered by the manifest; its starters are
    copied and compared with the tree as the BUCHAR examples are, and its
    release/ must carry this release's bglab record.
    """
    exported_record = export / "bglab" / "release" / record_path.name
    if not exported_record.is_file():
        report.fail("web export carries no bglab release record; run "
                    "web_export.py with bglab's --release-record")
    elif (record_path.is_file() and release.sha256(exported_record)
          != release.sha256(record_path)):
        report.fail("web export carries another bglab release record than "
                    f"{release.shown(record_path)}")
    else:
        report.ok("web export carries this bglab release record")

    source = ROOT / shipped_docs.BGLAB_STARTER_ROOT
    copied = export / "bglab" / shipped_docs.BGLAB_STARTER_ROOT
    differences = []
    for starter in shipped_docs.BGLAB_STARTERS:
        here = tree_files(source / starter)
        there = tree_files(copied / starter)
        differences += [f"not exported {starter}/{rel}"
                        for rel in sorted(set(here) - set(there))]
        differences += [f"no longer in the tree {starter}/{rel}"
                        for rel in sorted(set(there) - set(here))]
        differences += [f"changed {starter}/{rel}"
                        for rel in sorted(set(here) & set(there))
                        if here[rel].read_bytes() != there[rel].read_bytes()]
    if differences:
        report.fail(f"exported starters differ from "
                    f"{shipped_docs.BGLAB_STARTER_ROOT}: {summary(differences)}")
    elif not (export / "bglab" / "docs" / "index.html").is_file():
        report.fail("web export carries no bglab/docs/index.html; run "
                    "web_export.py again")
    else:
        report.ok(f"exported starters equal {shipped_docs.BGLAB_STARTER_ROOT} "
                  f"({len(shipped_docs.BGLAB_STARTERS)} starters), beside the "
                  f"bglab pages")


def check_editors(report: release.Report, record: dict, record_path: Path,
                  export: Path | None, product: str = "buchar") -> None:
    """DG-WEB-7-A: one download per editor, each what `editors/` holds now.

    The record's hashes prove a download is the one the release built; they
    say nothing about whether it was built from this tree. Two of its inputs -
    the `.vsix` and the Pulsar package - are release-step products nothing
    rebuilds on its own, so each download is opened and compared with
    `editors/` instead.
    """
    listed = [artefact for artefact in record["artefacts"]
              if artefact["kind"] == editor_packages.KIND]
    names = sorted(artefact["editor"] for artefact in listed)
    expected = sorted(editor_packages.expected_editors(product))
    if names != expected:
        report.fail(f"release record lists editor downloads for "
                    f"{', '.join(names) or 'no editor'}, not "
                    f"{', '.join(expected)}; cut the release again")
        return
    differences = []
    for artefact in listed:
        path = record_path.parent / artefact["file"]
        if path.is_file():
            differences += editor_packages.differences(
                path, record["version"], artefact["editor"], product)
    if differences:
        report.fail(f"{product} editor downloads differ from editors/: "
                    f"{summary(differences)}")
    else:
        report.ok(f"{len(listed)} {product} editor downloads equal editors/")

    if export is None:
        return
    exported = []
    for artefact in listed:
        copy = export / product / "release" / artefact["file"]
        if not copy.is_file():
            exported.append(f"missing {product}/release/{artefact['file']}")
        elif release.sha256(copy) != artefact["sha256"]:
            exported.append(f"changed {product}/release/{artefact['file']}")
    if exported:
        report.fail(f"web export's {product} editor downloads are not the "
                    f"record's: {summary(exported)}")
    else:
        report.ok(f"web export carries the {product} record's editor "
                  f"downloads")


def benchmark_sources_changed(folder: Path, commit: str) -> list[str]:
    """Commits since `commit` that changed what a benchmark's record measured.

    Its sources are its folder - less the record, the content drawn from it and
    the README, none of which a run reads - and the set's shared driver. A
    commit `git` cannot place below HEAD counts as a change: the record then
    describes no commit this tree holds.
    """
    try:
        release.git("merge-base", "--is-ancestor", commit, "HEAD")
    except RuntimeError:
        return [f"{commit[:8]} is not an ancestor of HEAD"]
    rel = folder.relative_to(ROOT).as_posix()
    log = release.git(
        "log", "--format=%h", f"{commit}..HEAD", "--", rel,
        f":(exclude){rel}/results", f":(exclude){rel}/content",
        f":(exclude){rel}/README.md",
        (folder.parent / "driver.py").relative_to(ROOT).as_posix())
    return log.split()


def check_benchmarks(report: release.Report, export: Path | None) -> None:
    """DG-WEB-3-C: every record clean and current, its content drawn from it,
    and the export's figures the content's.

    A benchmark's figures are one machine's timings, so unlike an example's
    results they cannot be regenerated here and compared. What can be proven
    is that the record was made on a clean tree from the sources HEAD holds,
    that `content/` is what that record draws, and that the export carries
    that content - the release routine re-records, and this proves it did.
    """
    stale, current = [], 0
    for folder in generate_content.benchmark_folders():
        name = folder.relative_to(ROOT / "benchmarks").as_posix()
        try:
            record = generate_content.load_record(folder)
            expected = generate_content.expected(folder)
        except generate_content.ContentError as error:
            stale.append(str(error))
            continue
        provenance = record["provenance"]
        if provenance["dirty"]:
            stale.append(f"{name}'s record was made from a dirty worktree "
                         f"at {provenance['commit'][:8]}; record it again")
            continue
        changed = benchmark_sources_changed(folder, provenance["commit"])
        if changed:
            stale.append(f"{name}'s record predates its sources "
                         f"({', '.join(changed[:3])}); record it again")
            continue
        content = generate_content.differences(folder, expected)
        if content:
            stale.append(f"{content[0]}; run benchmarks/generate_content.py")
            continue
        current += 1
    if stale:
        report.fail(f"benchmark records are not current: {summary(stale)}")
    else:
        report.ok(f"{current} benchmark records are clean, current, and drawn "
                  f"into their content")

    if export is None:
        return
    # The export carries the figures its pages show, which the render copied
    # from content/; each must still be that content, byte for byte.
    exported = export / "buchar" / "docs" / shipped_docs.BENCHMARK_PAGES
    differences, compared = [], 0
    for copied in sorted(exported.rglob("*.svg")) if exported.is_dir() else []:
        set_name, name, file = copied.relative_to(exported).parts
        source = (ROOT / shipped_docs.BENCHMARK_ROOT / set_name / name
                  / "content" / file)
        compared += 1
        if not source.is_file():
            differences.append(f"no longer in the tree {set_name}/{name}/{file}")
        elif source.read_bytes() != copied.read_bytes():
            differences.append(f"changed {set_name}/{name}/{file}")
    if differences:
        report.fail(f"exported benchmark figures differ from their content: "
                    f"{summary(differences)}")
    else:
        report.ok(f"exported benchmark figures equal their content "
                  f"({compared} figures)")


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
    bglab_record_path = (Path(config["CPACK_PACKAGE_DIRECTORY"])
                         / f"{release.package_name('bglab', config)}"
                           f"-release.json")

    head = release.git("rev-parse", "HEAD")
    print(f"head:    {head}")
    print(f"version: {version}")
    report = release.Report()

    if release.git("status", "--porcelain"):
        report.fail("the worktree is dirty now; a freshness gate left a "
                    "change, or HEAD is not what was released")
    else:
        report.ok("the worktree is clean")

    record = check_record(report, record_path, preset, head)
    if record is not None:
        check_checksums(report, record, record_path)
        check_installer_url(report, record, record_path)
    export = args.export_root.resolve() / version
    export_manifest = check_export(report, export, record_path, head)
    if record is not None:
        check_editors(report, record, record_path,
                      export if export_manifest is not None else None)
    bglab_record = check_record(report, bglab_record_path, preset, head,
                                "bglab release record")
    if bglab_record is not None:
        check_checksums(report, bglab_record, bglab_record_path,
                        "bglab release record")
        # DG-BGLAB-1-C: bglab's .vsix, checked as BUCHAR's downloads are.
        check_editors(report, bglab_record, bglab_record_path,
                      export if export_manifest is not None else None,
                      "bglab")
    if record is not None and bglab_record is not None:
        check_flat_release(report, [(record_path, record),
                                    (bglab_record_path, bglab_record)])
    if export_manifest is not None:
        check_bglab_export(report, export, bglab_record_path)
    check_benchmarks(report, export if export_manifest is not None else None)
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
