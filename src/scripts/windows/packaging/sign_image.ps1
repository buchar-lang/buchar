# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
#
# OTHER/SIGN-1 G3 - sign every PE in a staged install image.
#
# WHERE THIS SITS IN THE RELEASE. Inno Setup's `SignTool` directive signs the
# installer and the uninstaller it generates - it does not sign the files the
# installer carries. Those are signed by this script, and since
# BUCHAR/INSTALL-4 (DG-INSTALL-4-D) it is CPack that calls it: through
# `cpack_sign_payload.cmake`, a CPACK_PRE_BUILD_SCRIPTS hook, on each
# generator's staging directory after staging and before compression.
#
# **Signing the installed image before `cpack` does not sign the payload.**
# That was this header's original instruction, and it was wrong in a way only
# the packaged files could show: CPack re-runs the install rules from the
# build tree into its own staging directory, so the image signed here never
# reached the archive or the installer, and the result was an installer whose
# own signature was valid over an unsigned `buchar.exe` - DG-SIGN-1-C's
# rejected option C2. The release sequence is now one driver:
#
#     python src/scripts/windows/packaging/release.py --build stable \
#         --trust development --subject "BUCHAR Development"
#
# Run by hand, this script still signs an image directory for inspection; it
# is simply not how a package gets its signatures.
#
# A BUILD MUST NEVER REQUIRE A KEY. This is a release step layered over a
# finished image, never a compile-time dependency; with no thumbprint given it
# refuses loudly and changes nothing, and every other check still passes on
# the unsigned image. No key, PIN or password appears here, in the repository,
# or in a log: the certificate is named by thumbprint, which is public, and
# the private key stays non-exportable in the signer's own store.
#
# THE PE SET IS SIX, NOT THREE. `OTHER/SIGN-1` was written when the shipped
# set was `buchar.exe`, the installer and the uninstaller. The image has since
# gained the two provider adapters and `libsuperlu.dll` - all of them built by
# this project, all of them executable code a user runs. They are signed too.

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string] $Image,

    # Public value, so it may appear in a shell history or a CI log without
    # being a secret. The private key it names never leaves the store.
    [string] $Thumbprint = $env:BUCHAR_SIGN_THUMBPRINT,

    # RFC 3161, not the legacy Authenticode protocol: without it a signature
    # stops validating when the certificate expires, which is a defect only a
    # long-lived artefact exposes - and a supported compiler is exactly that.
    [string] $TimestampUrl = 'http://timestamp.digicert.com',

    [string] $SignTool = $env:BUCHAR_SIGNTOOL
)

$ErrorActionPreference = 'Stop'

function Find-SignTool([string] $Named) {
    if ($Named) {
        if (Test-Path -LiteralPath $Named) { return $Named }
        throw "BUCHAR_SIGNTOOL names $Named, which does not exist."
    }
    $roots = @(
        "${env:ProgramFiles(x86)}\Windows Kits\10\bin",
        "$env:ProgramFiles\Windows Kits\10\bin"
    )
    foreach ($root in $roots) {
        if (-not (Test-Path -LiteralPath $root)) { continue }
        $found = @(Get-ChildItem -LiteralPath $root -Recurse -Filter 'signtool.exe' `
                       -ErrorAction SilentlyContinue |
                   Where-Object { $_.FullName -match '\\x64\\' } |
                   Sort-Object FullName)
        if ($found.Count -gt 0) { return $found[-1].FullName }
    }
    throw @'
signtool.exe was not found.

Install the Windows SDK component "Windows SDK Signing Tools for Desktop
Apps" - the signing tools alone, not the whole SDK - or point
BUCHAR_SIGNTOOL at a signtool.exe you already have.
'@
}

if (-not $Thumbprint) {
    Write-Host @'
error: no signing certificate named.

Set BUCHAR_SIGN_THUMBPRINT, or pass -Thumbprint. For a development identity:

    powershell -File src/scripts/windows/packaging/new_dev_certificate.ps1

Nothing was signed and nothing was changed. An unsigned image is a valid
build; it is only not a release.
'@
    exit 2
}

if (-not (Test-Path -LiteralPath $Image)) {
    Write-Host "error: no image at $Image"
    exit 2
}

$certificate = @(Get-ChildItem Cert:\CurrentUser\My, Cert:\LocalMachine\My `
                     -ErrorAction SilentlyContinue |
                 Where-Object { $_.Thumbprint -eq $Thumbprint })
if ($certificate.Count -eq 0) {
    Write-Host "error: no certificate with thumbprint $Thumbprint in this user's store."
    exit 2
}

$tool = Find-SignTool $SignTool
$targets = @(Get-ChildItem -LiteralPath $Image -Recurse -File |
             Where-Object { $_.Extension -in '.exe', '.dll' })

Write-Host "image      : $Image"
Write-Host "signtool   : $tool"
Write-Host "certificate: $($certificate[0].Subject)"
Write-Host "thumbprint : $Thumbprint"
Write-Host "timestamp  : $TimestampUrl"
Write-Host "files      : $($targets.Count)"
Write-Host ''

$failed = 0
foreach ($target in $targets) {
    # /fd and /td are both sha256: the file digest and the timestamp digest
    # are separate choices, and leaving the second at its default gives a
    # SHA-1 timestamp over a SHA-256 signature.
    $output = & $tool sign `
        /sha1 $Thumbprint `
        /fd sha256 `
        /tr $TimestampUrl `
        /td sha256 `
        $target.FullName 2>&1
    if ($LASTEXITCODE -ne 0) {
        $failed++
        Write-Host "[FAIL] $($target.Name): $($output -join ' ')"
    } else {
        Write-Host "[ok] $($target.Name)"
    }
}

Write-Host ''
if ($failed -gt 0) {
    Write-Host "FAIL: $failed of $($targets.Count) files were not signed"
    exit 1
}
Write-Host "OK: $($targets.Count) files signed and RFC 3161 timestamped"
Write-Host ''
Write-Host 'The installer is not signed by this step - Inno Setup signs it and'
Write-Host 'its uninstaller when cpack runs. release.py verifies what shipped:'
Write-Host 'the extracted archive, the installer, and the payload it compiled.'
exit 0
