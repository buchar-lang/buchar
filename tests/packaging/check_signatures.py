# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Every shipped PE is signed, timestamped, and signed by whom we expected.

`OTHER/SIGN-1` G3. `DG-INSTALL-1-G` chose G2 - Authenticode over every shipped
PE with an RFC 3161 countersignature - and this is the check that makes the
claim verifiable rather than intended, the same discipline
`check_license_notices.py` applies to notices.

**Two trust levels, declared rather than inferred (DG-SIGN-1-F).** A release is
signed by a publicly trusted certificate; a development build is signed by a
self-signed one so that the whole signing path can be built and proved before
an identity is bought. Both levels assert that a file is signed, is unmodified
since it was signed, carries an RFC 3161 countersignature, and was signed by
the expected certificate. Only `release` additionally requires the chain to
terminate in a trusted root.

**The certificate is pinned by thumbprint; the subject is for the reader.** A
subject is a string anyone may put in a certificate, while a thumbprint
identifies one, so `--thumbprint` is the identity assertion and `--subject`
puts the publisher's name in the failure message. `release.py` passes the
thumbprint the build signed with. Both assertions came from `OTHER/SIGN-1`'s
own checker, which this one replaced.

The level is an argument, `release` is the default, and it is recorded in the
manifest this writes - so a development-signed artefact cannot be published as
a release one by forgetting a flag. A missing flag fails; it never passes
quietly.

**Why this reads the PE itself rather than asking Windows.** Two reasons, and
the second is the load-bearing one.

* A self-signed certificate makes `signtool verify` fail outright with
  `0x800B0109` - a chain terminating in an untrusted root - before it reports
  anything else. Everything a development build wants to assert would be
  unreachable behind that one failure, and the alternative is putting the
  development certificate in the machine's trusted root store, which makes the
  check green about a property that holds on exactly one machine.
* **Neither `signtool verify` nor `Get-AuthenticodeSignature` reliably
  distinguishes an RFC 3161 countersignature from the legacy Authenticode
  one**, and that distinction is the whole of what `DG-INSTALL-1-G` asked for.
  A legacy countersignature stops validating when the signing certificate
  expires, which is the defect only a long-lived artefact exposes. The two are
  different ASN.1 attributes with different OIDs, and a byte search for the
  OID in the PKCS#7 blob answers it exactly.

`signtool` is therefore used for one thing only - the trusted-chain question in
release mode - and when it is absent that check is a visible skip rather than
a pass.

Run:

    python tests/packaging/check_signatures.py --image out/install/$v-buchar \\
        --installer out/package/buchar-$v-win-x64-setup.exe \\
        --trust development --subject "Pavel Mokry"
"""

from pathlib import Path
import argparse
import base64
import json
import os
import struct
import subprocess
import sys


ROOT = Path(__file__).resolve().parents[2]

def oid(dotted: str) -> bytes:
    """An OID's DER encoding, derived rather than written out by hand.

    Hand-encoding these is how this check was wrong on its first run: it
    looked for PKCS#9 `id-aa-timeStampToken` and reported a correctly
    timestamped binary as carrying no timestamp at all. Deriving the bytes
    removes the transcription error; naming the right OID is still a
    judgement, and the constants below record which and why.
    """
    parts = [int(part) for part in dotted.split(".")]
    body = [parts[0] * 40 + parts[1]]
    for arc in parts[2:]:
        if arc < 128:
            body.append(arc)
            continue
        chunk: list[int] = []
        while arc:
            chunk.insert(0, arc & 0x7F)
            arc >>= 7
        for index in range(len(chunk) - 1):
            chunk[index] |= 0x80
        body.extend(chunk)
    return bytes([0x06, len(body)] + body)


# **The RFC 3161 countersignature Authenticode actually uses is Microsoft's**,
# `szOID_RFC3161_counterSign` = 1.3.6.1.4.1.311.3.3.1, and that is what
# `signtool /tr` writes as an unsigned attribute of the signer info. The
# PKCS#9 `id-aa-timeStampToken` below is the form the RFC itself describes and
# some signers emit; both are accepted, neither is assumed.
#
# Measured, not read: `ISCC.exe` from Inno Setup 7.1.0 is timestamped and
# carries 1.3.6.1.4.1.311.3.3.1 and no PKCS#9 attribute at all, so a check
# looking only for the latter called a correctly signed binary untimestamped.
OID_RFC3161_MS = oid("1.3.6.1.4.1.311.3.3.1")
OID_RFC3161_PKCS9 = oid("1.2.840.113549.1.9.16.2.14")

# The timestamp token's own content type. Present inside either attribute's
# value, so it corroborates the two above rather than replacing them.
OID_TSTINFO = oid("1.2.840.113549.1.9.16.1.4")

# The legacy Authenticode countersignature, PKCS#9 counterSignature. Detected
# so that "timestamped the old way" is reported as what it is rather than as
# "not timestamped", which would send a reader looking for the wrong defect.
OID_LEGACY_COUNTERSIG = oid("1.2.840.113549.1.9.6")

PE_SUFFIXES = (".exe", ".dll")


class Report:
    def __init__(self) -> None:
        self.checks = 0
        self.failures: list[str] = []
        self.skips: list[str] = []

    def ok(self, message: str) -> None:
        self.checks += 1
        print(f"[ok] {message}")

    def fail(self, message: str) -> None:
        self.checks += 1
        self.failures.append(message)
        print(f"[FAIL] {message}")

    def skip(self, message: str) -> None:
        self.skips.append(message)
        print(f"[skip] {message}")


# --- Reading the signature out of the PE -----------------------------------


def certificate_blob(path: Path) -> bytes | None:
    """The PKCS#7 blob in this PE's certificate table, or None if unsigned.

    The security data directory is the one entry whose `VirtualAddress` is a
    FILE OFFSET rather than a relative virtual address - a documented
    exception, and the one thing an implementation of this reliably gets
    wrong, because every other directory is an RVA and needs a section walk.
    """
    raw = path.read_bytes()
    if len(raw) < 0x40 or raw[:2] != b"MZ":
        return None
    pe_offset = struct.unpack_from("<I", raw, 0x3C)[0]
    if pe_offset + 24 > len(raw) or raw[pe_offset:pe_offset + 4] != b"PE\0\0":
        return None

    optional_header = pe_offset + 24
    magic = struct.unpack_from("<H", raw, optional_header)[0]
    if magic == 0x10B:          # PE32
        directories = optional_header + 96
    elif magic == 0x20B:        # PE32+
        directories = optional_header + 112
    else:
        return None

    security = directories + 4 * 8      # IMAGE_DIRECTORY_ENTRY_SECURITY
    if security + 8 > len(raw):
        return None
    offset, size = struct.unpack_from("<II", raw, security)
    if offset == 0 or size == 0 or offset + size > len(raw):
        return None

    # WIN_CERTIFICATE: dwLength(4) wRevision(2) wCertificateType(2), then the
    # certificate itself. The header is skipped rather than parsed; what
    # follows is the PKCS#7 the OID search runs over.
    return raw[offset + 8:offset + size]


def signature_facts(path: Path) -> dict:
    blob = certificate_blob(path)
    if blob is None:
        return {"signed": False, "rfc3161": False, "legacy": False,
                "form": None}
    microsoft = OID_RFC3161_MS in blob
    pkcs9 = OID_RFC3161_PKCS9 in blob
    return {
        "signed": True,
        "rfc3161": microsoft or pkcs9,
        # Which of the two attributes carried it, for a reader diagnosing a
        # signer that emits neither.
        "form": ("szOID_RFC3161_counterSign" if microsoft
                 else "id-aa-timeStampToken" if pkcs9 else None),
        "tstinfo": OID_TSTINFO in blob,
        "legacy": OID_LEGACY_COUNTERSIG in blob,
        "bytes": len(blob),
    }


# --- Asking Windows who signed it ------------------------------------------


def signer_subjects(paths: list[Path]) -> dict[str, dict]:
    """Subject and status per file, from `Get-AuthenticodeSignature`.

    Used for the subject alone. Its `Status` is reported when it is useful but
    never relied on: for a development build it says `NotTrusted` or
    `UnknownError` by design, and that is the expected state rather than a
    defect.
    """
    if not paths:
        return {}
    listing = "', '".join(str(p) for p in paths)
    # Windows PowerShell 5.1 writes a pipe in the console's code page, which
    # turns a subject's `ý` into `y` before Python sees it - measured on the
    # first real certificate (`S=Liberecký kraj`, `OTHER/SIGN-2`). The text
    # fields therefore cross the pipe as Base64 of their UTF-8 bytes, which is
    # ASCII in every code page. Setting [Console]::OutputEncoding instead was
    # tried and rejected: it changes the code page of the console the whole
    # terminal shares, and later output from other programs came out garbled.
    # The path is encoded too, because it is the key a row is found by.
    utf8 = "[Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes([string]{}))"
    script = (
        "$ErrorActionPreference='SilentlyContinue';"
        f"@('{listing}') | ForEach-Object {{"
        " $s = Get-AuthenticodeSignature -LiteralPath $_;"
        " [pscustomobject]@{"
        f"  Path={utf8.format('$_')};"
        "  Status=[string]$s.Status;"
        f"  Subject={utf8.format('$s.SignerCertificate.Subject')};"
        "  Thumbprint=[string]$s.SignerCertificate.Thumbprint"
        " } } | ConvertTo-Json -Compress"
    )
    # No `-AsArray`: that parameter arrived in PowerShell 6 and this runs on
    # Windows PowerShell 5.1, where it is a parameter-binding error and the
    # whole call yields nothing - which showed up as every subject being
    # empty rather than as a failure. So a single file comes back as one
    # object and several as a list, and both are handled here.
    done = subprocess.run(
        ["powershell", "-NoProfile", "-NonInteractive", "-Command", script],
        capture_output=True)
    text = done.stdout.decode("utf-8", errors="replace").strip()
    if not text:
        return {}
    try:
        rows = json.loads(text)
    except json.JSONDecodeError:
        return {}
    if isinstance(rows, dict):
        rows = [rows]
    for row in rows:
        for field in ("Path", "Subject"):
            row[field] = base64.b64decode(row[field]).decode("utf-8")
    return {row["Path"]: row for row in rows}


def find_signtool() -> Path | None:
    """signtool.exe, or None. Named by BUCHAR_SIGNTOOL, else the SDK layout."""
    override = os.environ.get("BUCHAR_SIGNTOOL")
    if override:
        candidate = Path(override)
        return candidate if candidate.is_file() else None
    for base in (Path(r"C:\Program Files (x86)\Windows Kits\10\bin"),
                 Path(r"C:\Program Files\Windows Kits\10\bin")):
        if not base.is_dir():
            continue
        found = sorted(base.glob("*/x64/signtool.exe"))
        if found:
            return found[-1]
    return None


# --- The checks -------------------------------------------------------------


def shipped_pes(image: Path | None, installer: Path | None) -> list[Path]:
    found: list[Path] = []
    if image is not None:
        found += sorted(p for p in image.rglob("*")
                        if p.is_file() and p.suffix.lower() in PE_SUFFIXES)
    if installer is not None:
        found.append(installer)
    return found


def check_one(report: Report, path: Path, label: str, facts: dict,
              signed_by: dict | None, subject: str | None,
              thumbprint: str | None) -> bool:
    if not facts["signed"]:
        report.fail(f"{label}: carries no Authenticode signature at all")
        return False

    # The PE's own bytes say a signature is present; only Windows recomputes
    # the hash it covers. `HashMismatch` is the one status that means the file
    # changed after signing, and it is a defect at every trust level - unlike
    # `NotTrusted`, which a development build reports by design.
    if signed_by is None:
        report.skip(f"{label}: integrity not asserted - "
                    f"Get-AuthenticodeSignature returned nothing for it")
    elif signed_by.get("Status") == "HashMismatch":
        report.fail(f"{label}: modified after it was signed - the "
                    f"signature no longer matches the file's contents")
        return False

    if facts["rfc3161"]:
        report.ok(f"{label}: signed, with an RFC 3161 countersignature "
                  f"({facts['form']})")
    elif facts["legacy"]:
        report.fail(
            f"{label}: signed and timestamped, but with the LEGACY "
            f"Authenticode countersignature rather than RFC 3161. A legacy "
            f"countersignature stops validating when the signing certificate "
            f"expires; sign with 'signtool /tr <url> /td sha256'")
        return False
    else:
        report.fail(f"{label}: signed but carries no timestamp of any kind, "
                    f"so the signature dies with the certificate")
        return False

    if thumbprint is not None:
        actual = (signed_by or {}).get("Thumbprint", "").upper()
        if actual != thumbprint:
            report.fail(f"{label}: signed by certificate {actual or '(none)'}, "
                        f"expected {thumbprint}")
            return False
        report.ok(f"{label}: signed by the pinned certificate {thumbprint}")

    if subject is None:
        return True
    actual = (signed_by or {}).get("Subject", "")
    if subject.lower() in actual.lower():
        report.ok(f"{label}: signed by {actual}")
        return True
    report.fail(f"{label}: signed by {actual!r}, expected a subject "
                f"containing {subject!r}")
    return False


def check_chain(report: Report, paths: list[Path], trust: str) -> None:
    if trust != "release":
        report.skip(
            f"trusted chain: not required at trust level '{trust}'. A "
            f"development build is signed by a self-signed certificate on "
            f"purpose, so an untrusted root is the expected state and not a "
            f"defect - but it is also why this artefact must not be published")
        return

    signtool = find_signtool()
    if signtool is None:
        report.skip(
            "trusted chain: no signtool.exe. Install the Windows SDK's "
            "'Signing Tools for Desktop Apps', or name one in "
            "BUCHAR_SIGNTOOL. Reported as a skip rather than a pass: a "
            "release must not be able to read a missing tool as a "
            "trusted chain")
        return

    bad: list[str] = []
    for path in paths:
        done = subprocess.run([str(signtool), "verify", "/pa", "/all",
                               str(path)], capture_output=True)
        if done.returncode != 0:
            detail = (done.stdout + done.stderr).decode("utf-8",
                                                        errors="replace")
            lines = [line.strip() for line in detail.splitlines()
                     if line.strip()]
            # signtool leads with `File: <path>` and puts the reason several
            # lines down, so taking the first line reports the path we already
            # printed and never the defect. The error line is what a reader
            # needs; the continuation after it carries half the sentence.
            reason = ""
            for index, line in enumerate(lines):
                if "Error" in line:
                    reason = " ".join(lines[index:index + 2])
                    break
            bad.append(f"{path.name}: {reason or (lines[0] if lines else '')}")
    if bad:
        report.fail("trusted chain: " + str(len(bad)) + " file(s) do not "
                    "verify against a publicly trusted root; first: " + bad[0])
    else:
        report.ok(f"trusted chain: all {len(paths)} files verify with "
                  f"'signtool verify /pa /all'")


def write_manifest(report: Report, manifest: Path, trust: str,
                   paths: list[Path], subject: str | None,
                   thumbprint: str | None) -> None:
    """Record what was asserted, so publication can refuse a development build.

    This is the half of DG-SIGN-1-F that makes the trust level more than a
    command-line convenience: `OTHER/IP-1` and `DOCS/WEB-1` publish what a
    release step produced, and a file saying `development` is one they can
    refuse without having to re-derive why.
    """
    record = {
        "trust": trust,
        "expected_subject": subject,
        "expected_thumbprint": thumbprint,
        "files": sorted(p.name for p in paths),
        "checks": report.checks,
        "failures": len(report.failures),
    }
    manifest.parent.mkdir(parents=True, exist_ok=True)
    manifest.write_text(json.dumps(record, indent=2) + "\n",
                        encoding="utf-8", newline="\n")
    try:
        shown = manifest.relative_to(ROOT)
    except ValueError:
        shown = manifest
    report.ok(f"signature manifest: trust={trust} -> {shown}")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--image", type=Path,
                        help="a staged install image; every PE in it is checked")
    parser.add_argument("--installer", type=Path,
                        help="the setup executable, checked alongside the image")
    parser.add_argument("--trust", choices=("release", "development"),
                        default="release",
                        help="'release' also requires a publicly trusted "
                             "chain; 'development' does not. Default release, "
                             "so a forgotten flag fails rather than passes")
    parser.add_argument("--subject",
                        help="text the signer's subject must contain")
    parser.add_argument("--thumbprint",
                        help="SHA-1 thumbprint the signer's certificate must "
                             "have; release.py passes the one it signed with")
    parser.add_argument("--manifest", type=Path,
                        help="where to record what was asserted")
    args = parser.parse_args()
    thumbprint = (args.thumbprint.replace(" ", "").upper()
                  if args.thumbprint else None)

    image = args.image.resolve() if args.image else None
    installer = args.installer.resolve() if args.installer else None
    if image is None and installer is None:
        print("error: give --image, --installer, or both", file=sys.stderr)
        return 2
    if image is not None and not image.is_dir():
        print(f"error: {image} is not a directory", file=sys.stderr)
        return 2
    if installer is not None and not installer.is_file():
        print(f"error: {installer} is not a file", file=sys.stderr)
        return 2

    paths = shipped_pes(image, installer)
    if not paths:
        print("error: no PE files found to check", file=sys.stderr)
        return 2

    print(f"trust:    {args.trust}")
    print(f"pinned:   {thumbprint or '(no thumbprint given)'}")
    print(f"files:    {len(paths)}")
    print()

    report = Report()
    subjects = signer_subjects(paths)
    for path in paths:
        label = path.name if installer == path else (
            str(path.relative_to(image)) if image and image in path.parents
            else path.name)
        check_one(report, path, label, signature_facts(path),
                  subjects.get(str(path)), args.subject, thumbprint)

    check_chain(report, paths, args.trust)

    manifest = args.manifest or (
        (installer.parent if installer else image.parent)
        / "signatures.json")
    write_manifest(report, manifest, args.trust, paths, args.subject,
                   thumbprint)

    print()
    for message in report.skips:
        print(f"SKIP: {message}")
    if report.failures:
        print(f"\nFAIL: {len(report.failures)} of {report.checks} checks")
        for message in report.failures:
            print("  - " + message)
        return 1
    print(f"OK: {report.checks} checks over {len(paths)} shipped PEs "
          f"at trust level '{args.trust}'")
    return 0


if __name__ == "__main__":
    sys.exit(main())
