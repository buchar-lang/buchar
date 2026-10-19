# =============================================
# File: src\scripts\windows\editors\vscode\install_to_vsc.ps1
# =============================================
# This file is part of the Buchar and Bucle Project.
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
# BUCLE infrastructure
#
# Install the VS Code editor extensions into the local VS Code.
#
# THE ONE DOCUMENTED COMMAND for getting BUCHAR and BGSYN highlighting into the
# editor on this machine:
#
#     powershell -File src/scripts/windows/editors/vscode/install_to_vsc.ps1
#     powershell -File src/scripts/windows/editors/vscode/install_to_vsc.ps1 -Extension buchar -Build
#
# Building the package is build_vsix.ps1 beside it; the reader's page for both
# is docs/editors/vscode.md.
#
# This replaces the two per-extension install_to_vsc.bat files, which have been
# removed. Their logic is here in one place, with three differences worth
# knowing:
#
#   1. It looks in out/editors/vscode/ first, where build_vsix.ps1 writes. The batch
#      files looked only inside the extension directory, which is where a .vsix
#      used to be committed and no longer is.
#   2. -Build packages a missing .vsix instead of failing, so a fresh clone
#      reaches a working editor in one command.
#   3. Installation always goes through the editor's extension registry. A
#      source-tree copy is not an install: the editor cannot inspect, update or
#      remove it, which is unacceptable once the BUCHAR package runs code.

[CmdletBinding()]
param(
    # Which extension to install. 'all' is both.
    [ValidateSet('all', 'buchar', 'bgsyn')]
    [string] $Extension = 'all',

    # Where to look for packaged .vsix files, relative to the repository root
    # unless absolute. This is build_vsix.ps1's output directory.
    [string] $VsixDir = 'out/editors/vscode',

    # VSCodium uses the same package format but its own command.
    [ValidateSet('vscode', 'vscodium')]
    [string] $Editor = 'vscode',

    # Optional isolated extension directory, useful for clean-profile checks.
    [string] $ExtensionsDir,

    # Optional isolated editor state directory. Pair it with -ExtensionsDir to
    # keep validation out of the normal VS Code or VSCodium profile.
    [string] $UserDataDir,

    # Package a missing .vsix with build_vsix.ps1 instead of failing.
    [switch] $Build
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

if ([System.IO.Path]::IsPathRooted($VsixDir)) {
    $vsixRoot = $VsixDir
} else {
    $vsixRoot = Join-Path $repoRoot $VsixDir
}

# `code`/`codium` is the only supported installation door because it records
# the package in the editor's extension registry.
$editorCommand = if ($Editor -eq 'vscodium') { 'codium' } else { 'code' }
$code = Get-Command $editorCommand -ErrorAction SilentlyContinue
if (-not $code) {
    throw "$editorCommand was not found on PATH. Install $Editor or select the other editor with -Editor."
}

Write-Host "Repository : $repoRoot"
Write-Host "Packages   : $vsixRoot"
Write-Host "Editor     : $Editor ($(if ($code) { $code.Source } else { "$editorCommand not found on PATH" }))"
Write-Host ""

$results = @()

foreach ($key in $selected) {
    $sourceDir = Join-Path $repoRoot $sources[$key]
    $manifestPath = Join-Path $sourceDir 'package.json'
    if (-not (Test-Path $manifestPath)) {
        throw "No package.json in $sourceDir; there is no extension here to install."
    }

    # The manifest owns the identity, exactly as in build_vsix.ps1, so both
    # scripts agree on the file name without either restating a version.
    $manifest = Get-Content -Raw -Path $manifestPath | ConvertFrom-Json
    $vsixName = "$($manifest.name)-$($manifest.version).vsix"
    $vsixPath = Join-Path $vsixRoot $vsixName

    Write-Host "Installing $($manifest.name) $($manifest.version)"

    # Candidate order: the build output, then the extension directory, which is
    # where the batch files looked.
    if (-not (Test-Path $vsixPath)) {
        $legacy = Join-Path $sourceDir $vsixName
        if (Test-Path $legacy) {
            $vsixPath = $legacy
        } elseif ($Build) {
            Write-Host "  no package found; building it"
            & powershell -NoProfile -ExecutionPolicy Bypass `
                -File (Join-Path $scriptDir 'build_vsix.ps1') `
                -Extension $key -OutDir $VsixDir
            if ($LASTEXITCODE -ne 0) {
                throw "build_vsix.ps1 failed for $($manifest.name) with exit code $LASTEXITCODE."
            }
            if (-not (Test-Path $vsixPath)) {
                throw "build_vsix.ps1 reported success but $vsixPath is absent."
            }
        } else {
            $vsixPath = $null
        }
    }

    if ($vsixPath) {
        $installArgs = @('--install-extension', $vsixPath, '--force')
        if ($ExtensionsDir) {
            $installArgs += @('--extensions-dir', $ExtensionsDir)
        }
        if ($UserDataDir) {
            $installArgs += @('--user-data-dir', $UserDataDir)
        }
        & $code.Source @installArgs
        if ($LASTEXITCODE -ne 0) {
            throw "$editorCommand --install-extension failed for $vsixName with exit code $LASTEXITCODE."
        }
        $results += [pscustomobject]@{
            Extension = $manifest.name
            Version   = $manifest.version
            Method    = 'vsix'
            Where     = $vsixPath
        }
        Write-Host ""
        continue
    }

    throw "No $vsixName in $vsixRoot. Build it first or pass -Build: powershell -File src/scripts/windows/editors/vscode/build_vsix.ps1 -Extension $key"
}

Write-Host "Installed:"
$results | Format-Table -AutoSize | Out-String | Write-Host
Write-Host "Restart $Editor, or run the 'Developer: Reload Window' command, for a newly installed extension to take effect."
