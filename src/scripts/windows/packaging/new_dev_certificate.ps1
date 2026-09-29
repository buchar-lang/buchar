# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
#
# OTHER/SIGN-1 G3 - a development signing identity, and nothing more.
#
# DG-SIGN-1-A's options are all purchased identities with weeks of lead time.
# This makes a self-signed one so that the whole signing path - the signing
# step, the Inno SignTool directive, the uninstaller, and the verification
# gate - can be built and proved before any of that is bought. The identity it
# produces is deliberately useless for distribution, and says so in its own
# subject.
#
# WHAT THIS IS NOT. A certificate from this script gives no SmartScreen
# benefit and no third-party trust. A signature whose chain does not validate
# is worse for a user than no signature at all: unsigned shows "unknown
# publisher", while a broken chain can produce a stronger warning. An artefact
# signed with it must never be published - which is why
# `check_signatures.py` records `trust: development` in its manifest rather
# than leaving the distinction to whoever remembers.
#
# KEY CUSTODY. The key is generated non-exportable in the current user's own
# store and never leaves it. There is no .pfx, so there is no password, so
# nothing this phase produces can put a credential in the repository, a build
# tree, a script default, or a log - which is what the phase's constraints
# require of the real identity too. Signing names the certificate by
# thumbprint; that is a public value and safe to record.

[CmdletBinding()]
param(
    # Deliberately explicit about what it is. A user who ever sees this name
    # in a dialog is looking at a build that should not have reached them.
    [string] $Subject = 'CN=BUCHAR Development (self-signed, not for distribution)',

    [int] $ValidYears = 3,

    # Replace an existing development certificate with the same subject
    # instead of refusing. Off by default: two certificates with one subject
    # is how the wrong one gets used.
    [switch] $Replace
)

$ErrorActionPreference = 'Stop'

$store = 'Cert:\CurrentUser\My'

# Compared with the quotes stripped from BOTH sides, and that is not defensive
# style. Windows stores a CN containing a comma or a parenthesis in quoted
# form - this subject comes back as CN="BUCHAR Development (self-signed, not
# for distribution)" - so an -eq against the unquoted parameter never matches
# and every run silently issued ANOTHER certificate. Two certificates with one
# subject is how the wrong one gets used, which is the case the block below
# exists to prevent; it was failing open.
function Normalise([string] $Name) { return ($Name -replace '"', '').Trim() }

$wanted = Normalise $Subject
$existing = @(Get-ChildItem $store |
              Where-Object { (Normalise $_.Subject) -eq $wanted })

if ($existing.Count -gt 0 -and -not $Replace) {
    Write-Host "A development certificate with this subject already exists:"
    foreach ($certificate in $existing) {
        Write-Host ("  {0}  expires {1:yyyy-MM-dd}" -f
                    $certificate.Thumbprint, $certificate.NotAfter)
    }
    Write-Host ''
    Write-Host 'Use it, or pass -Replace to issue a new one. Set:'
    Write-Host ('  $env:BUCHAR_SIGN_THUMBPRINT = ''{0}''' -f
                $existing[0].Thumbprint)
    exit 0
}

foreach ($certificate in $existing) {
    Write-Host "removing previous development certificate $($certificate.Thumbprint)"
    Remove-Item -LiteralPath (Join-Path $store $certificate.Thumbprint) -Force
}

# Type CodeSigningCert gives the Code Signing EKU (1.3.6.1.5.5.7.3.3), which
# is what Authenticode requires and what signtool checks before it will use a
# certificate at all. NonExportable is the custody decision above, expressed
# where it cannot be forgotten.
$created = New-SelfSignedCertificate `
    -Type CodeSigningCert `
    -Subject $Subject `
    -CertStoreLocation $store `
    -KeyUsage DigitalSignature `
    -KeyExportPolicy NonExportable `
    -KeyLength 3072 `
    -HashAlgorithm SHA256 `
    -NotAfter (Get-Date).AddYears($ValidYears)

Write-Host ''
Write-Host 'Development signing certificate created.'
Write-Host ("  subject    : {0}" -f $created.Subject)
Write-Host ("  thumbprint : {0}" -f $created.Thumbprint)
Write-Host ("  expires    : {0:yyyy-MM-dd}" -f $created.NotAfter)
Write-Host ''
Write-Host 'Use it for this session:'
Write-Host ('  $env:BUCHAR_SIGN_THUMBPRINT = ''{0}''' -f $created.Thumbprint)
Write-Host ''
Write-Host 'The chain will not validate anywhere, including here. That is the'
Write-Host 'point: it proves the signing path without pretending to be an'
Write-Host 'identity. Never publish an artefact signed with it.'
