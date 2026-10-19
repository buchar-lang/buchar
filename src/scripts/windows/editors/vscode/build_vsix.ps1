# =============================================
# File: src\scripts\windows\editors\vscode\build_vsix.ps1
# =============================================
# This file is part of the Buchar and Bucle Project.
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
# BUCLE infrastructure
#
# Package the VS Code editor extensions into out/editors/vscode/.
#
# THE ONE DOCUMENTED COMMAND for turning an extension source tree under
# editors/vscode/ into the .vsix file an installer ships and a user installs:
#
#     powershell -File src/scripts/windows/editors/vscode/build_vsix.ps1
#     powershell -File src/scripts/windows/editors/vscode/build_vsix.ps1 -Extension buchar
#
# Installing what this builds is install_to_vsc.ps1 beside it; the reader's
# page for both is docs/editors/vscode.md.
#
# WHAT IT PUTS WHERE, all of it outside Git:
#
#   out/editors/vscode/buchar-language-bu-<version>.vsix   BUCHAR editing and CLI integration
#   out/editors/vscode/bucle-grammar-bgsyn-<version>.vsix  BGSYN grammar highlighting
#
# The version in each file name is read from that extension's package.json, so
# the name follows the extension rather than being restated here. `out/` and
# `*.vsix` are both ignored by Git; the repository owns the extension sources
# and this script, never a built package.
#
# WHY A SCRIPT RATHER THAN A CMAKE TARGET. Packaging an extension needs Node and
# `@vscode/vsce`, and the compiler build needs neither. Wiring it into CMake
# would put a Node dependency in front of every build for an artifact that
# changes only when an extension changes. BUCHAR/INSTALL-1 calls this at release
# time instead, which is also when DG-INSTALL-1-J requires the packaged
# extension to come from the same commit as buchar.exe.
#
# WHY vsce IS PINNED AND RUN THROUGH npx. Nothing is installed into the
# repository or the machine: npx fetches the pinned version into its own cache
# and runs it. A floating version would let the packager change under a release
# that is supposed to be reproducible.

[CmdletBinding()]
param(
    # Which extension to package. 'all' is both.
    [ValidateSet('all', 'buchar', 'bgsyn')]
    [string] $Extension = 'all',

    # Where the .vsix files land, relative to the repository root unless
    # absolute.
    [string] $OutDir = 'out/editors/vscode',

    # The @vscode/vsce release used to package. Pinned so a release is
    # reproducible; override only to test a newer packager deliberately.
    [string] $VsceVersion = '4.0.0',

    # Editor command used only with -Install. VSCodium consumes the same VSIX.
    [ValidateSet('code', 'codium')]
    [string] $InstallCommand = 'code',

    # After packaging, install into VS Code with `code --install-extension`.
    # Off by default: packaging a file and changing the editor's state are
    # different acts, and only one of them is what a release build wants.
    [switch] $Install
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# The repository root is five levels above this script
# (src/scripts/windows/editors/vscode), never the caller's working directory.
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$repoRoot = (Resolve-Path (Join-Path $scriptDir '..\..\..\..\..')).Path

$sources = @{
    buchar = 'editors/vscode/buchar-language-bu/extension'
    bgsyn  = 'editors/vscode/bucle-grammar-bgsyn/extension'
}

$selected = if ($Extension -eq 'all') { @('buchar', 'bgsyn') } else { @($Extension) }

# npx is the only host tool this needs. Report it by name rather than letting
# the first package call fail with a command-not-found nobody can act on.
$npx = Get-Command npx.cmd -ErrorAction SilentlyContinue
if (-not $npx) {
    $npx = Get-Command npx -ErrorAction SilentlyContinue
}
if (-not $npx) {
    throw "npx was not found on PATH. Node.js is required to package a .vsix; install it from https://nodejs.org and reopen the shell. See docs/editors/vscode.md."
}

if ([System.IO.Path]::IsPathRooted($OutDir)) {
    $outRoot = $OutDir
} else {
    $outRoot = Join-Path $repoRoot $OutDir
}
New-Item -ItemType Directory -Force -Path $outRoot | Out-Null
$outRoot = (Resolve-Path $outRoot).Path

Write-Host "Repository : $repoRoot"
Write-Host "Output     : $outRoot"
Write-Host "Packager   : @vscode/vsce@$VsceVersion (via npx)"
Write-Host ""

$results = @()

foreach ($key in $selected) {
    $sourceDir = Join-Path $repoRoot $sources[$key]
    if (-not (Test-Path $sourceDir)) {
        throw "Extension source tree not found: $sourceDir"
    }

    $manifestPath = Join-Path $sourceDir 'package.json'
    if (-not (Test-Path $manifestPath)) {
        throw "No package.json in $sourceDir; an extension without a manifest cannot be packaged."
    }

    # The manifest owns the identity. Reading it here keeps the file name, and
    # the version inside the package, from drifting apart.
    $manifest = Get-Content -Raw -Path $manifestPath | ConvertFrom-Json
    $vsixName = "$($manifest.name)-$($manifest.version).vsix"
    $vsixPath = Join-Path $outRoot $vsixName

    $replacing = Test-Path $vsixPath
    Write-Host "Packaging $($manifest.name) $($manifest.version) -> $vsixName"
    if ($replacing) {
        Write-Host "  (replacing an existing file of the same version)"
    }

    Push-Location $sourceDir
    try {
        # --allow-missing-repository: these extensions ship with the compiler
        #   and carry no public repository URL of their own.
        # --no-dependencies: neither extension has an npm runtime dependency;
        #   the BUCHAR adapter is one authored JavaScript file and the grammar
        #   extension is declarative, so dependency detection has no result.
        # --no-rewrite-relative-links: vsce rewrites relative README links to
        #   point into the publishing repository, and BUCHAR operator syntax
        #   such as `@d[x](f)` reads to a Markdown parser as exactly such a
        #   link. Without this the packager stops on a link that is not one,
        #   and with it no README text is rewritten at all - which is what a
        #   README shipped beside the compiler wants anyway.
        & $npx.Source --yes "@vscode/vsce@$VsceVersion" package `
            --out $vsixPath `
            --allow-missing-repository `
            --no-dependencies `
            --no-rewrite-relative-links
        $exit = $LASTEXITCODE
    } finally {
        Pop-Location
    }

    if ($exit -ne 0) {
        throw "vsce failed for $($manifest.name) with exit code $exit."
    }
    if (-not (Test-Path $vsixPath)) {
        throw "vsce reported success but $vsixPath is absent."
    }

    $results += [pscustomobject]@{
        Extension = $manifest.name
        Version   = $manifest.version
        File      = $vsixName
        Bytes     = (Get-Item $vsixPath).Length
    }

    if ($Install) {
        $code = Get-Command $InstallCommand -ErrorAction SilentlyContinue
        if (-not $code) {
            Write-Warning "$InstallCommand was not found on PATH; $vsixName was built but not installed."
        } else {
            & $code.Source --install-extension $vsixPath --force
            if ($LASTEXITCODE -ne 0) {
                throw "$InstallCommand --install-extension failed for $vsixName with exit code $LASTEXITCODE."
            }
        }
    }

    Write-Host ""
}

Write-Host "Packaged:"
$results | Format-Table -AutoSize | Out-String | Write-Host
