<#
SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

.SYNOPSIS
    The development signing identity for OTHER/SIGN-1 stage G3a.

.DESCRIPTION
    G3a proves the signing mechanism before the certificate is bought, because
    the mechanism does not depend on who signs and a certificate now lives 460
    days - one purchased before there is anything to download ages without
    earning reputation, which accrues from downloads.

    This script supplies the stand-in: a self-signed code-signing certificate in
    the current user's own store, and the signing step that uses it. It is a
    test fixture, and nothing in an ordinary build calls it. The phase's
    constraint is that a build must never require a key, so signing is a release
    step layered over a finished image and this script is never a build
    dependency.

    WHAT IT IS NOT. This is not a second signing path. `check_signatures.py`
    asserts the same five things whichever certificate signed the image; only
    the pinned thumbprint and `--trust` differ, and both are arguments with no
    default. When the real certificate arrives, nothing here is used and nothing
    there changes.

    The private key is exportable and lives in the current user's store, which
    is exactly what a real signing key must never be - the real key is generated
    on hardware, is not exportable, and has no backup. That difference is the
    reason this certificate must never sign anything a user receives, and the
    reason the subject names it as development.

.PARAMETER Action
    New     create the development certificate, or report the existing one
    Sign    sign every PE under -Image with it, with an RFC 3161 countersignature
    Remove  delete it from the current user's store

.PARAMETER Image
    The directory whose PEs are signed. Required by Sign.

.PARAMETER NoTimestamp
    Sign without a countersignature. This exists to produce the negative control
    `check_signatures.py` must fail on, and for no other purpose.

.PARAMETER TimestampUrl
    The RFC 3161 timestamping authority. Any public TSA countersigns without
    validating the signing certificate, which is why timestamping is exercised
    fully at G3a rather than deferred to G3b.

.EXAMPLE
    ./tests/runtime/dev_signing_identity.ps1 -Action New
    ./tests/runtime/dev_signing_identity.ps1 -Action Sign -Image local/signing-test/image
    python tests/runtime/check_signatures.py --image local/signing-test/image `
        --trust development --expect-thumbprint <printed above>
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('New', 'Sign', 'Remove')]
    [string] $Action,

    [string] $Image,

    [switch] $NoTimestamp,

    [string] $TimestampUrl = 'http://timestamp.digicert.com'
)

$ErrorActionPreference = 'Stop'

# The subject says what this is in the one place a reader will see it. A file
# signed by it that reached a user would announce the mistake rather than hide
# it.
$Subject = 'CN=BUCHAR Development Signing (NOT FOR RELEASE)'
$Store = 'Cert:\CurrentUser\My'

function Get-DevCertificate {
    Get-ChildItem -Path $Store |
        Where-Object { $_.Subject -eq $Subject } |
        Sort-Object NotAfter -Descending |
        Select-Object -First 1
}

switch ($Action) {

    'New' {
        $existing = Get-DevCertificate
        if ($existing) {
            Write-Host "Already present, expiring $($existing.NotAfter.ToString('yyyy-MM-dd'))."
            Write-Host "Thumbprint: $($existing.Thumbprint)"
            break
        }
        # 460 days mirrors the CA/Browser Forum ceiling from ballot CSC-31, so
        # the development identity expires on the same cadence the real one
        # will and the renewal habit is formed before it matters.
        $cert = New-SelfSignedCertificate `
            -Subject $Subject `
            -Type CodeSigningCert `
            -KeyUsage DigitalSignature `
            -KeyAlgorithm RSA `
            -KeyLength 3072 `
            -CertStoreLocation $Store `
            -NotAfter (Get-Date).AddDays(460)
        Write-Host "Created, expiring $($cert.NotAfter.ToString('yyyy-MM-dd'))."
        Write-Host "Thumbprint: $($cert.Thumbprint)"
        Write-Host ''
        Write-Host 'This certificate chains to no trusted root, so it verifies'
        Write-Host 'only with --trust development. That is the property, not a'
        Write-Host 'limitation to work around.'
    }

    'Sign' {
        if (-not $Image) { throw 'Sign needs -Image' }
        $root = Resolve-Path -LiteralPath $Image
        $cert = Get-DevCertificate
        if (-not $cert) { throw "No development certificate. Run -Action New first." }

        $files = Get-ChildItem -LiteralPath $root -Recurse -File |
            Where-Object { $_.Extension -in '.exe', '.dll' }
        if (-not $files) { throw "No PE under $root" }

        foreach ($file in $files) {
            $arguments = @{
                FilePath    = $file.FullName
                Certificate = $cert
                HashAlgorithm = 'SHA256'
            }
            if (-not $NoTimestamp) { $arguments['TimestampServer'] = $TimestampUrl }
            $result = Set-AuthenticodeSignature @arguments
            Write-Host ("{0,-10} {1}" -f $result.Status, $file.Name)
            if ($result.Status -ne 'Valid' -and $result.Status -ne 'UnknownError') {
                throw "signing failed for $($file.Name): $($result.StatusMessage)"
            }
        }
        Write-Host ''
        Write-Host "Signed $($files.Count) file(s) with $($cert.Thumbprint)."
        if ($NoTimestamp) {
            Write-Host 'Without a countersignature, on purpose. check_signatures.py must fail this.'
        }
    }

    'Remove' {
        $cert = Get-DevCertificate
        if (-not $cert) {
            Write-Host 'Nothing to remove.'
            break
        }
        Remove-Item -Path "$Store\$($cert.Thumbprint)" -Force
        Write-Host "Removed $($cert.Thumbprint)."
    }
}
