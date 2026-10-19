# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Cut one BUCHAR release from a finished build (BUCHAR/INSTALL-4 S7).

The release sequence is six steps with an ordering that has already been got
wrong once, so it is one command rather than a comment describing one:

    stage    cmake --install <build> --prefix <image>
    audit    tests/packaging/check_install_image.py --image <image>
    package  cpack, which signs each payload in its own staging directory
             (cpack_sign_payload.cmake, DG-INSTALL-4-D) and Inno Setup signs
             the installer and its uninstaller
    verify   tests/packaging/check_signatures.py over the files that ship -
             the extracted archive and the installer's staged payload - and
             the installer itself
    editors  one download per editor adapter, from the image's editors/
             (editor_packages.py, DG-WEB-7-A)
    record   <name>-SHA256SUMS.txt and <name>-release.json, listing the
             archive, the installer and every editor download
    channel  the winget manifest, when --installer-url is given

**The verify step checks what shipped, not what was staged.** CPack packages
its own re-install of the build tree, not `<image>`, and `OTHER/SIGN-1B`'s
sequence signed `<image>` and produced a signed installer over an unsigned
`buchar.exe`. Its gate passed, because it was pointed at `<image>`. Here the
signature check reads the archive's own contents and the directory ISCC
compiled from.

**The record says which tree the release came from (DG-INSTALL-4-C).** Both
release presets install to the same default prefix, so an image does not say
which one staged it, and a release cut from the wrong tree would not announce
itself. `--build` is therefore mandatory, like the harness's, and the release
record carries the preset, the commit, whether the worktree was clean, and the
trust level the signatures were checked at. A Dev release is allowed and is
labelled; nothing here decides that Stable is the only honest source.

**Publishable is a computed fact, never a flag (DG-SIGN-1-F).** The record is
publishable only when the signatures verified at `--trust release`, every step
passed, and the commit was clean. A development-signed release is a complete,
checked artefact set that says of itself, in the record and in the winget
directory's name, that it must not be published.

What this does not check: the uninstaller Inno generates exists only after an
install, so its signature is checked over an installed copy - the host lane of
`tests/packaging/check_sandbox_install.py --keep`, then `check_signatures.py`
over the prefix it leaves - and the record says so.

Run:

    python src/scripts/windows/packaging/release.py --build stable \\
        --trust development --subject "BUCHAR Development"
    python src/scripts/windows/packaging/release.py --build stable --trust none
"""

from __future__ import annotations

from pathlib import Path
import argparse
import hashlib
import json
import re
import shutil
import subprocess
import sys
import time
import zipfile

sys.path.insert(0, str(Path(__file__).resolve().parent))
import editor_packages  # noqa: E402
import winget_manifest  # noqa: E402


ROOT = Path(__file__).resolve().parents[4]
PRESETS = {
    "dev": "llvm-mingw-release-dev",
    "stable": "llvm-mingw-release-stable",
}


class Report:
    def __init__(self) -> None:
        self.checks = 0
        self.failures: list[str] = []
        self.skips: list[str] = []

    def ok(self, message: str) -> None:
        self.checks += 1
        print(f"[ok]   {message}")

    def fail(self, message: str) -> None:
        self.checks += 1
        self.failures.append(message)
        print(f"[FAIL] {message}")

    def skip(self, message: str) -> None:
        self.checks += 1
        self.skips.append(message)
        print(f"[skip] {message}")


def shown(path: Path) -> str:
    try:
        return str(path.relative_to(ROOT))
    except ValueError:
        return str(path)


def cpack_config(build: Path) -> dict[str, str]:
    """The `set(NAME "value")` lines of CPackConfig.cmake, as written."""
    config: dict[str, str] = {}
    text = (build / "CPackConfig.cmake").read_text(encoding="utf-8")
    for match in re.finditer(r'^set\((CPACK_\w+) "(.*)"\)$', text, re.M):
        config[match.group(1)] = match.group(2)
    return config


def git(*args: str) -> str:
    done = subprocess.run(["git", *args], cwd=ROOT, capture_output=True,
                          text=True, encoding="utf-8")
    if done.returncode != 0:
        raise RuntimeError(f"git {' '.join(args)}: {done.stderr.strip()}")
    return done.stdout.strip()


def snapshot_name(version: str, label: str) -> str:
    """`<version>-<yyyy>-<mm>-<dd>-<label>`, a kept copy beside `<version>/`.

    The unlabelled `<version>/` stays the default and the only name the
    checkers and the site import read (DG-INSTALL-4-C, DG-WEB-1-J). A snapshot
    is one the maintainer chose to keep, so it is named, never defaulted.
    """
    if not re.fullmatch(r"[A-Za-z0-9][A-Za-z0-9._-]*", label):
        raise ValueError(f"--label {label!r}: use letters, digits, '.', '_' "
                         f"and '-', starting with a letter or digit")
    return f"{version}-{time.strftime('%Y-%m-%d')}-{label}"


def run(report: Report, label: str, command: list[str],
        cwd: Path = ROOT) -> bool:
    print(f"\n--- {label}: {' '.join(command)}", flush=True)
    done = subprocess.run(command, cwd=cwd)
    if done.returncode != 0:
        report.fail(f"{label}: exit {done.returncode}")
        return False
    report.ok(label)
    return True


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1 << 20), b""):
            digest.update(block)
    return digest.hexdigest()


def verify(report: Report, label: str, trust: str, subject: str | None,
           thumbprint: str, manifest: Path, image: Path,
           installer: Path | None = None) -> None:
    command = [sys.executable,
               str(ROOT / "tests/packaging/check_signatures.py"),
               "--image", str(image), "--trust", trust,
               "--thumbprint", thumbprint,
               "--manifest", str(manifest)]
    if installer is not None:
        command += ["--installer", str(installer)]
    if subject:
        command += ["--subject", subject]
    run(report, label, command)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--build", choices=sorted(PRESETS), required=True,
                        help="which release tree to cut from; recorded")
    parser.add_argument("--trust", choices=("release", "development", "none"),
                        required=True,
                        help="the signature trust level to verify at; "
                             "'none' for a build configured without "
                             "BUCHAR_SIGN_THUMBPRINT")
    parser.add_argument("--subject",
                        help="text every signer's subject must contain")
    parser.add_argument("--prefix", type=Path,
                        help="where to stage the image "
                             "(default out/install/<version>)")
    parser.add_argument("--label",
                        help="stage a kept snapshot at out/install/"
                             "<version>-<yyyy>-<mm>-<dd>-<label> instead")
    parser.add_argument("--replace-image", action="store_true",
                        help="remove an existing image at --prefix first; "
                             "refused outside out/ and local/")
    parser.add_argument("--installer-url",
                        help="the https:// URL the installer will be published "
                             "at; writes the winget manifest")
    parser.add_argument("--allow-unpublishable", action="store_true",
                        help="write the winget manifest even when the record "
                             "is not publishable, under winget-unpublishable/")
    args = parser.parse_args()

    preset = PRESETS[args.build]
    build = ROOT / "out" / "build" / f"{preset}-win"
    if not (build / "CPackConfig.cmake").is_file():
        print(f"error: {shown(build)} has no CPackConfig.cmake; configure "
              f"and build the {preset} preset first", file=sys.stderr)
        return 2
    config = cpack_config(build)
    version = config["CPACK_PACKAGE_VERSION"]
    name = config["CPACK_PACKAGE_FILE_NAME"]
    package_dir = Path(config["CPACK_PACKAGE_DIRECTORY"])
    signed = bool(config.get("CPACK_BUCHAR_SIGN_THUMBPRINT"))

    if signed and args.trust == "none":
        print(f"error: {preset} is configured to sign "
              f"(BUCHAR_SIGN_THUMBPRINT={config['CPACK_BUCHAR_SIGN_THUMBPRINT']});"
              f" name the trust level to verify at", file=sys.stderr)
        return 2
    if not signed and args.trust != "none":
        print(f"error: {preset} is configured without BUCHAR_SIGN_THUMBPRINT, "
              f"so nothing it packages is signed; reconfigure with one, or "
              f"pass --trust none for an unsigned release", file=sys.stderr)
        return 2

    if args.label and args.prefix:
        print("error: --label names the folder under out/install/; it cannot "
              "be combined with --prefix", file=sys.stderr)
        return 2
    folder = version
    if args.label:
        try:
            folder = snapshot_name(version, args.label)
        except ValueError as error:
            print(f"error: {error}", file=sys.stderr)
            return 2
    image = (args.prefix or ROOT / "out" / "install" / folder).resolve()
    if image.exists() and any(image.iterdir()):
        inside = any(root in image.parents
                     for root in (ROOT / "out", ROOT / "local"))
        if not args.replace_image:
            print(f"error: {shown(image)} already holds an image, and "
                  f"`cmake --install` would leave its stale files in place; "
                  f"pass --replace-image or choose another --prefix",
                  file=sys.stderr)
            return 2
        if not inside:
            print(f"error: --replace-image removes directories under out/ or "
                  f"local/ only, not {image}", file=sys.stderr)
            return 2
        shutil.rmtree(image)

    commit = git("rev-parse", "HEAD")
    dirty = bool(git("status", "--porcelain"))
    started = time.time()

    print(f"build:    {preset} ({shown(build)})")
    print(f"version:  {version}")
    print(f"commit:   {commit}{' (worktree dirty)' if dirty else ''}")
    print(f"trust:    {args.trust}")
    print(f"image:    {shown(image)}")
    print(f"packages: {shown(package_dir)}")

    report = Report()
    cmake = shutil.which("cmake") or "cmake"
    cpack = str(Path(cmake).with_name("cpack.exe")) \
        if Path(cmake).with_name("cpack.exe").is_file() else "cpack"

    if not run(report, "stage", [cmake, "--install", str(build),
                                 "--prefix", str(image)]):
        return 1
    if not run(report, "audit", [
            sys.executable, str(ROOT / "tests/packaging/check_install_image.py"),
            "--image", str(image)]):
        return 1
    if not run(report, "package", [cpack, "--config",
                                   str(build / "CPackConfig.cmake")],
               cwd=build):
        return 1

    archive = package_dir / f"{name}.zip"
    installer = package_dir / f"{name}-setup.exe"
    for artefact in (archive, installer):
        if not artefact.is_file() or artefact.stat().st_mtime < started:
            report.fail(f"package: {shown(artefact)} was not produced by "
                        f"this run")
    if report.failures:
        return 1

    signature_records: list[str] = []
    if signed:
        extracted = package_dir / "_verify" / name
        if extracted.exists():
            shutil.rmtree(extracted)
        with zipfile.ZipFile(archive) as bundle:
            bundle.extractall(extracted.parent)
        inno_payload = (package_dir / "_CPack_Packages" / "win64"
                        / "INNOSETUP" / f"{name}-setup")
        zip_record = package_dir / f"{name}-signatures-zip.json"
        setup_record = package_dir / f"{name}-signatures-setup.json"
        thumbprint = config["CPACK_BUCHAR_SIGN_THUMBPRINT"]
        verify(report, "verify archive payload", args.trust, args.subject,
               thumbprint, zip_record, extracted)
        verify(report, "verify installer and its payload", args.trust,
               args.subject, thumbprint, setup_record, inno_payload,
               installer)
        signature_records = [zip_record.name, setup_record.name]
    else:
        report.skip("verify: the build is unsigned by configuration "
                    "(--trust none), so there is no signature to check - "
                    "and nothing produced here is publishable")

    # DG-WEB-7-A: the editor downloads sit with the record, so the one place
    # the website may take download data from lists them. They are made from
    # the image, which is what the installer ships, and compared with
    # editors/, because the .vsix and the Pulsar package are release inputs
    # that nothing rebuilds on its own.
    editor_dir = package_dir / editor_packages.FOLDER
    print(f"\n--- editors: {shown(image / 'editors')} -> {shown(editor_dir)}",
          flush=True)
    if editor_dir.exists():
        if not any(root in editor_dir.parents
                   for root in (ROOT / "out", ROOT / "local")):
            report.fail(f"editors: {shown(editor_dir)} exists outside out/ "
                        f"and local/, and is not removed here")
            return 1
        shutil.rmtree(editor_dir)
    try:
        editors = editor_packages.build(image / "editors", editor_dir, version)
    except editor_packages.PackageError as error:
        report.fail(f"editors: {error}")
        return 1
    stale = [difference for editor, path in editors
             for difference in editor_packages.differences(path, version,
                                                           editor)]
    if stale:
        report.fail(f"editors: {len(stale)} difference(s) from editors/, so a "
                    f"release input is stale; rebuild it "
                    f"(installer_from_scratch.md step 5): "
                    f"{'; '.join(stale[:5])}")
    else:
        report.ok(f"editors: {len(editors)} downloads, equal to editors/")

    artefacts = [
        {"kind": kind, "file": path.name, "bytes": path.stat().st_size,
         "sha256": sha256(path)}
        for kind, path in (("archive", archive), ("installer", installer))
    ]
    artefacts += [
        {"kind": editor_packages.KIND, "editor": editor,
         "file": f"{editor_packages.FOLDER}/{path.name}",
         "bytes": path.stat().st_size, "sha256": sha256(path)}
        for editor, path in editors
    ]
    unpublishable: list[str] = []
    if args.trust != "release":
        unpublishable.append(f"signatures checked at trust '{args.trust}', "
                             f"not 'release'")
    if dirty:
        unpublishable.append("the worktree was dirty, so the commit does not "
                             "identify the source")
    if report.failures:
        unpublishable.append(f"{len(report.failures)} step(s) failed")

    sums = package_dir / f"{name}-SHA256SUMS.txt"
    sums.write_text("".join(f"{a['sha256']}  {a['file']}\n"
                            for a in artefacts),
                    encoding="utf-8", newline="\n")
    record_path = package_dir / f"{name}-release.json"
    record = {
        "product": config.get("CPACK_PACKAGE_NAME", "buchar"),
        "version": version,
        "commit": commit,
        "worktree_dirty": dirty,
        "build": args.build,
        "preset": preset,
        "trust": args.trust,
        "expected_subject": args.subject,
        "publishable": not unpublishable,
        "unpublishable_because": unpublishable,
        "innosetup_app_id": config.get("CPACK_INNOSETUP_DEFINE_BucharAppId", ""),
        "artefacts": artefacts,
        "signature_records": signature_records,
        "not_checked_here": [
            "the generated uninstaller, which exists only after an install: "
            "check_signatures.py over the prefix check_sandbox_install.py "
            "--host-lane --keep leaves",
        ],
    }
    record_path.write_text(json.dumps(record, indent=2) + "\n",
                           encoding="utf-8", newline="\n")
    report.ok(f"record: {shown(sums)}, {shown(record_path)}")

    if args.installer_url and not record["publishable"]             and not args.allow_unpublishable:
        report.skip("winget manifest: refused, because the record is not "
                    "publishable and a manifest carries no trust level; "
                    "--allow-unpublishable writes one under "
                    "winget-unpublishable/")
    elif args.installer_url:
        try:
            target = winget_manifest.write(
                record_path, args.installer_url,
                allow_unpublishable=args.allow_unpublishable)
        except winget_manifest.RefusedError as error:
            report.fail(f"winget manifest: {error}")
        else:
            report.ok(f"winget manifest: {shown(target)}")
            client = shutil.which("winget")
            if client is None:
                report.skip("winget validate: no winget client on this host")
            else:
                run(report, "winget validate",
                    [client, "validate", "--manifest", str(target)])
    else:
        report.skip("winget manifest: no --installer-url, so no manifest; "
                    "the download location is not known to this repository")

    print()
    for artefact in artefacts:
        print(f"{artefact['sha256']}  {artefact['file']}")
    print()
    verdict = "publishable" if record["publishable"] else \
        "NOT publishable: " + "; ".join(unpublishable)
    print(f"{report.checks} checks, {len(report.failures)} failed, "
          f"{len(report.skips)} skipped - {verdict}")
    return 1 if report.failures else 0


if __name__ == "__main__":
    sys.exit(main())
