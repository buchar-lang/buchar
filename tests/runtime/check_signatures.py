#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Refuse a release image carrying a PE that is not signed as expected.

OTHER/SIGN-1, stage G3a. `DG-INSTALL-1-G` chose an Authenticode-signed image
and `DG-SIGN-1-C` put every shipped PE in scope - `buchar.exe`, `bu_help.exe`,
the installer, and the uninstaller the installer generates. This file is what
asserts that, because the phase's own constraint is that signing be verified
rather than intended: verify the artefact, not the intent, which is the
discipline `check_license_notices.py` already applies to notices.

WHAT IS ASSERTED, PER FILE

  1. A signature is present, and the file's hash matches it. An edited binary
     fails here rather than later.
  2. The signer's certificate thumbprint equals `--expect-thumbprint`. This is
     what "signed by an unexpected subject" means in the phase's negative
     controls; a subject name is a string anyone may put in a certificate,
     while a thumbprint identifies one.
  3. `--expect-subject`, when given, appears in the signer's subject. It is a
     readability check over (2) rather than a second identity check: it puts
     the publisher's name in the failure message.
  4. An RFC 3161 countersignature is present. Without one a signature stops
     validating when the certificate expires, and after CA/Browser Forum
     ballot CSC-31 a code-signing certificate lives at most 460 days, so a
     supported build is exactly the artefact that exposes the defect.
  5. The chain satisfies `--trust`, below.

THE IDENTITY IS AN INPUT, NEVER A MODE

G3a signs with a self-signed certificate because the mechanism does not depend
on who signs, and G2's purchase waits for an installer worth signing. The risk
in that is a "self-signed mode" that relaxes what is asserted - fallback
behaviour, which the change-discipline rules forbid, and which rots in the one
way that matters: passing quietly on the day the real certificate is
misconfigured, which is the day this file exists for.

So there is one code path. Assertions 1 to 4 do not know which certificate they
are looking at. What changes between G3a and G3b is which thumbprint is pinned.

The one property a self-signed certificate cannot have is a chain to a publicly
trusted root, so that property is a required argument rather than an inferred
one:

    --trust public       the chain must validate as Windows validates it
    --trust development  an untrusted chain is accepted, and nothing weaker

`--trust` has no default. Omitting it is an error, so the failure mode of
forgetting is a refusal rather than a quieter check - which is the whole of the
difference between configuration and fallback. A release pins a real root and
passes `--trust public`; nothing about this file changes when it does.

WHAT IT RUNS ON

A directory, enumerated for PEs. The installed image does not exist yet -
`BUCLE/HELP-1` and `BUCHAR/INSTALL-2` and `-3` are open - so this runs against
a build tree's `bin/Release` today and against the staged image later, with no
change. `check_license_notices.py` and `check_reproducible_paths.py` take the
same shape for the same reason.

WHY POWERSHELL AND NOT SIGNTOOL

`Get-AuthenticodeSignature` ships with Windows. `signtool.exe` ships with the
Windows SDK, which is not a dependency of this build - the toolchain is
llvm-mingw against a private sysroot - and adding one to a verification step
would make the check harder to run than the thing it checks. The cmdlet reports
status, signer certificate, and timestamper certificate, which is exactly the
five assertions above.

USAGE

    python tests/runtime/check_signatures.py --build dev \\
        --trust development --expect-thumbprint <sha1>

    python tests/runtime/check_signatures.py --image out/install \\
        --trust public --expect-thumbprint <sha1> \\
        --expect-subject "Pavel Mokry"

`--build` picks a tree, as every harness command does, and scans its
`bin/Release`. `--image` names a directory instead, for a staged image. Without
either, the standard resolution applies: BUCLE=<path>, then BUCLE_BUILD, then
the only tree that is built.
"""

import argparse
import json
import os
import pathlib
import subprocess
import sys
import tempfile

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1] / "harness"))

import bucle_locator  # noqa: E402


# What a release is cut from. A PE is identified by extension rather than by
# reading its header: the set is ours and small, and a file this misses is a
# file no installer ships.
PE_SUFFIXES = (".exe", ".dll")

# Get-AuthenticodeSignature's Status, as the cmdlet spells it. Only the values
# this file reasons about are named; anything else is reported verbatim and
# fails, because an unrecognised status is not evidence of a good signature.
STATUS_VALID = "Valid"
STATUS_NOT_SIGNED = "NotSigned"
STATUS_HASH_MISMATCH = "HashMismatch"

# A chain that did not validate. Windows reports an untrusted root two ways
# depending on version and on why it failed, and `--trust development` accepts
# both - a self-signed certificate produces one or the other.
STATUS_UNTRUSTED = ("UnknownError", "NotTrusted")

# What a status means, in words this file owns.
#
# `StatusMessage` is localised: on a Czech install it arrives in Czech. That is
# useful to the maintainer and useless in a log read by anyone else, and a
# status this file reasons about deserves a description that does not depend on
# which Windows produced it. So the ASCII status enumeration and an English
# sentence are always reported, and the OS message is appended when it is
# readable.
STATUS_MEANING = {
    "UnknownError": "the chain did not validate, usually an untrusted root",
    "NotTrusted": "the chain ends in a root this machine does not trust",
    "NotSigned": "no signature",
    "HashMismatch": "the file changed after it was signed",
    "UnknownIdentity": "the signer could not be identified",
}

# The replacement character. It appears when something upstream decoded the
# message with the wrong code page, and a message carrying it says less than the
# status does.
LOST = "�"


def explain(record):
    """The status, this file's own words for it, and the OS message if usable."""
    status = record["status"]
    parts = [status]
    said = STATUS_MEANING.get(status)
    if said:
        parts.append("- %s" % said)
    message = (record["message"] or "").strip()
    if message and LOST not in message:
        parts.append("(%s)" % message)
    return " ".join(parts)

# The PowerShell that does the reading. Both ends go through files rather than
# through the console, and each avoids a separate defect.
#
# The list arrives in a file because `-Command` folds trailing arguments into
# the command string instead of populating `$args`, and because an image's worth
# of paths would reach the command-length limit anyway.
#
# The JSON leaves in a file because `StatusMessage` is localised - it arrives in
# whatever language Windows is installed in - and a redirected stdout is decoded
# with the console code page, which mangles anything outside it. Setting
# `[Console]::OutputEncoding` inside the script does not repair that: the
# redirection is established before the script runs. Writing UTF-8 to a file and
# reading it back as UTF-8 is the only part of this that cannot be mis-decoded,
# and an unreadable failure message is not a failure message.
#
# `-AsArray` is deliberately not used - it is PowerShell 7's, and Windows
# PowerShell 5.1 is what a clean machine has.
PROBE = r"""
$ErrorActionPreference = 'Stop'
$out = @()
foreach ($path in [System.IO.File]::ReadAllLines('{LIST}')) {
  if (-not $path) { continue }
  $sig = Get-AuthenticodeSignature -LiteralPath $path
  $out += [pscustomobject]@{
    path       = $path
    status     = $sig.Status.ToString()
    message    = $sig.StatusMessage
    subject    = if ($sig.SignerCertificate) { $sig.SignerCertificate.Subject } else { $null }
    thumbprint = if ($sig.SignerCertificate) { $sig.SignerCertificate.Thumbprint } else { $null }
    notAfter   = if ($sig.SignerCertificate) { $sig.SignerCertificate.NotAfter.ToString('o') } else { $null }
    stamper    = if ($sig.TimeStamperCertificate) { $sig.TimeStamperCertificate.Subject } else { $null }
  }
}
$json = $out | ConvertTo-Json -Depth 3 -Compress
[System.IO.File]::WriteAllText('{OUT}', $json, (New-Object System.Text.UTF8Encoding $false))
"""


def powershell():
    """Windows PowerShell, else PowerShell 7. Neither is assumed present."""
    for exe in ("powershell.exe", "pwsh"):
        try:
            subprocess.run([exe, "-NoProfile", "-Command", "$null"],
                           capture_output=True, check=True)
        except (OSError, subprocess.CalledProcessError):
            continue
        return exe
    return None


def scratch(suffix):
    """A temporary path with nothing holding it open.

    `mkstemp` hands back a descriptor as well as a name, and on Windows an
    unclosed one makes the file undeletable and the deletion failure masks
    whatever the run was actually reporting.
    """
    handle, name = tempfile.mkstemp(suffix=suffix)
    os.close(handle)
    return pathlib.Path(name)


def probe(shell, paths):
    """Read every file's signature in one PowerShell start-up, not one each."""
    listing = scratch(".txt")
    answer = scratch(".json")
    try:
        listing.write_text(os.linesep.join(str(p) for p in paths),
                           encoding="utf-8")
        script = (PROBE
                  .replace("{LIST}", str(listing).replace("'", "''"))
                  .replace("{OUT}", str(answer).replace("'", "''")))
        done = subprocess.run(
            [shell, "-NoProfile", "-NonInteractive", "-Command", script],
            capture_output=True, text=True,
            encoding="utf-8", errors="replace")
        if done.returncode != 0:
            raise RuntimeError(done.stderr.strip() or "powershell failed")
        text = answer.read_text(encoding="utf-8").strip()
    finally:
        listing.unlink(missing_ok=True)
        answer.unlink(missing_ok=True)

    if not text:
        raise RuntimeError("powershell produced no output")
    records = json.loads(text)
    # ConvertTo-Json emits a bare object, not a list, for a single file.
    if isinstance(records, dict):
        records = [records]
    return {pathlib.Path(r["path"]): r for r in records}


def portable_executables(root):
    """Every PE under the image, in the order they are reported."""
    return [p for p in sorted(root.rglob("*"))
            if p.is_file() and p.suffix.lower() in PE_SUFFIXES]


def faults(record, expect_thumbprint, expect_subject, trust):
    """Every way one file fails, so one run reports all of them."""
    found = []
    status = record["status"]

    if status == STATUS_NOT_SIGNED:
        return ["carries no signature"]
    if status == STATUS_HASH_MISMATCH:
        return ["the file has been modified since it was signed"]

    if trust == "public":
        if status != STATUS_VALID:
            found.append("the chain does not validate: %s" % explain(record))
    elif status not in (STATUS_VALID,) + STATUS_UNTRUSTED:
        found.append("unexpected signature status: %s" % explain(record))

    thumbprint = (record["thumbprint"] or "").upper()
    if thumbprint != expect_thumbprint:
        found.append("signed by an unexpected certificate:\n"
                     "        expected %s\n"
                     "        found    %s"
                     % (expect_thumbprint, thumbprint or "(none)"))

    subject = record["subject"] or ""
    if expect_subject and expect_subject.lower() not in subject.lower():
        found.append("the subject does not name %r:\n        found %s"
                     % (expect_subject, subject or "(none)"))

    if not record["stamper"]:
        found.append("carries no RFC 3161 countersignature, so the signature "
                     "stops validating when the certificate expires")

    return found


def main():
    # A localised status message can carry characters the console cannot encode,
    # and a check that raises while reporting a failure has lost the failure.
    for stream in (sys.stdout, sys.stderr):
        if hasattr(stream, "reconfigure"):
            stream.reconfigure(errors="replace")

    parser = argparse.ArgumentParser(
        description="refuse a release image carrying an unexpectedly signed PE")
    source = parser.add_mutually_exclusive_group()
    source.add_argument("--build", choices=bucle_locator.PRESETS,
                        help="scan this preset tree's bin/Release")
    source.add_argument("--image", type=pathlib.Path,
                        help="scan this directory instead, for a staged image")
    parser.add_argument("--trust", choices=("public", "development"),
                        required=True,
                        help="'public' demands a chain Windows validates; "
                             "'development' accepts an untrusted root and "
                             "nothing weaker. There is no default on purpose")
    parser.add_argument("--expect-thumbprint", required=True,
                        help="the SHA-1 thumbprint of the signing certificate")
    parser.add_argument("--expect-subject",
                        help="a substring the signer's subject must contain, "
                             "so a failure names the publisher")
    args = parser.parse_args()

    if args.image is not None:
        image = args.image
    else:
        executable = pathlib.Path(bucle_locator.resolve_or_exit(args.build))
        image = executable.parent

    if not image.is_dir():
        print("error: not a directory: %s" % image, file=sys.stderr)
        return 2

    shell = powershell()
    if shell is None:
        print("error: no PowerShell found; Get-AuthenticodeSignature is how "
              "this check reads a signature", file=sys.stderr)
        return 2

    files = portable_executables(image)
    if not files:
        print("error: %s holds no PE to check" % image, file=sys.stderr)
        return 2

    expect_thumbprint = args.expect_thumbprint.replace(" ", "").upper()

    print("image:      %s" % image)
    print("trust:      %s" % args.trust)
    print("expecting:  %s" % expect_thumbprint)
    if args.expect_subject:
        print("subject:    contains %r" % args.expect_subject)
    print()

    try:
        records = probe(shell, files)
    except (RuntimeError, json.JSONDecodeError) as exc:
        print("error: could not read signatures: %s" % exc, file=sys.stderr)
        return 2

    failed = 0
    for path in files:
        record = records.get(path)
        if record is None:
            failed += 1
            print("FAIL  %s" % path.relative_to(image))
            print("      no signature record came back for this file")
            print()
            continue
        found = faults(record, expect_thumbprint, args.expect_subject,
                       args.trust)
        if not found:
            continue
        failed += 1
        print("FAIL  %s" % path.relative_to(image))
        for fault in found:
            print("      %s" % fault)
        print()

    print("%d PE checked, %d failing." % (len(files), failed))
    if failed:
        print()
        print("Every shipped PE carries one publisher's signature and an RFC")
        print("3161 countersignature: DG-SIGN-1-C put all of them in scope, so")
        print("a user who inspects any file sees one publisher and reputation")
        print("accrues across all of them. Signing is a release step layered")
        print("over a finished image, so this is fixed in the packaging step")
        print("rather than in a build file - no ordinary build owns a key.")
        return 1

    print("Every PE is signed, timestamped, and signed by the expected "
          "certificate.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
