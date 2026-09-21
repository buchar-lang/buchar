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
#   1. It looks in out/vsix/ first, where build_vsix.ps1 writes. The batch
#      files looked only inside the extension directory, which is where a .vsix
#      used to be committed and no longer is.
#   2. -Build packages a missing .vsix instead of failing, so a fresh clone
#      reaches a working editor in one command.
#   3. The source-tree copy is the last resort and says so. It writes straight
#      into %USERPROFILE%\.vscode\extensions, which bypasses VS Code's own
#      extension registry: the editor may ignore the folder, a marketplace copy
#      of the same extension collides with it, and nothing removes it but hand.
#      -NoSourceCopy refuses that path outright.

[CmdletBinding()]
param(
    # Which extension to install. 'all' is both.
    [ValidateSet('all', 'buchar', 'bgsyn')]
    [string] $Extension = 'all',

    # Where to look for packaged .vsix files, relative to the repository root
    # unless absolute. This is build_vsix.ps1's output directory.
    [string] $VsixDir = 'out/vsix',

    # VSCodium uses the same package format but its own command and source-copy
    # directory.
    [ValidateSet('vscode', 'vscodium')]
    [string] $Editor = 'vscode',

    # Optional isolated extension directory, useful for clean-profile checks.
    [string] $ExtensionsDir,

    # Optional isolated editor state directory. Pair it with -ExtensionsDir to
    # keep validation out of the normal VS Code or VSCodium profile.
    [string] $UserDataDir,

    # Package a missing .vsix with build_vsix.ps1 instead of falling back.
    [switch] $Build,

    # Never copy the source tree into the VS Code extensions directory; fail
    # instead, naming the build command.
    [switch] $NoSourceCopy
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

# `code` is how an extension is installed properly. Its absence is only fatal
# when there is no fallback left, so it is looked up once and judged per
# extension below.
$editorCommand = if ($Editor -eq 'vscodium') { 'codium' } else { 'code' }
$code = Get-Command $editorCommand -ErrorAction SilentlyContinue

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

    if ($vsixPath -and $code) {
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

    # Nothing to install properly. Everything below is the last resort.
    if ($NoSourceCopy) {
        throw "No $vsixName in $vsixRoot and -NoSourceCopy was given. Build it first: powershell -File src/scripts/windows/editors/vscode/build_vsix.ps1 -Extension $key"
    }
    if (-not $code) {
        Write-Warning "$editorCommand was not found on PATH, so $Editor cannot install a package itself."
    } else {
        Write-Warning "No $vsixName in $vsixRoot. Run build_vsix.ps1 (or pass -Build) for a proper install."
    }

    $extensionHome = if ($Editor -eq 'vscodium') { '.vscode-oss' } else { '.vscode' }
    if ($ExtensionsDir) {
        $target = Join-Path $ExtensionsDir "$($manifest.name)-$($manifest.version)"
    } else {
        $target = Join-Path $env:USERPROFILE "$extensionHome\extensions\$($manifest.name)-$($manifest.version)"
    }
    Write-Warning "Falling back to a source copy: $target"
    Write-Warning "VS Code's extension registry does not know about a folder copied this way; remove it by hand when you no longer want it."

    New-Item -ItemType Directory -Force -Path $target | Out-Null
    Copy-Item -Path (Join-Path $sourceDir '*') -Destination $target -Recurse -Force

    $results += [pscustomobject]@{
        Extension = $manifest.name
        Version   = $manifest.version
        Method    = 'source copy'
        Where     = $target
    }
    Write-Host ""
}

Write-Host "Installed:"
$results | Format-Table -AutoSize | Out-String | Write-Host
Write-Host "Restart $Editor, or run the 'Developer: Reload Window' command, for a newly installed extension to take effect."
