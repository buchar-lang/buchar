# =============================================
# File: src\scripts\windows\graphics\build_icons.ps1
# =============================================
# This file is part of the Buchar and Bucle Project.
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
# BUCLE infrastructure
#
# Build the BUCHAR icons and web artefacts from the masters in
# graphics/logos/buchar/.
#
# THE ONE DOCUMENTED COMMAND:
#
#     powershell -File src/scripts/windows/graphics/build_icons.ps1
#
# WHAT IT PUTS WHERE, all of it tracked by Git:
#
#   graphics/icons/buchar.ico            the compiler executable's icon
#   graphics/icons/buchar_bu.ico         .bu   source
#   graphics/icons/buchar_buex.ico       .buex saved symbolic expression
#   graphics/icons/buchar_bud.ico        .bud  byte-exact binary data
#   graphics/web/                        extension icon, favicon, logo PNGs, social card
#
# These are derived files, and committing a derived file is deliberate here: an
# icon is a build input for the Windows resource step and for the installer, and
# a build input cannot live in out/, which is untracked and regenerated. The
# script is the recipe, the masters are the source, and a rebuild must reproduce
# the bytes.
#
# The real work is build_icons.py beside this file, because the image work is
# Pillow's. This wrapper exists to find the two host tools and say which one is
# missing, rather than let a Python traceback do it.

[CmdletBinding()]
param(
    # Inkscape rasterises the mono master. Found automatically when installed in
    # the usual place or on PATH; pass it explicitly otherwise.
    [string] $Inkscape = '',

    # Scratch directory for intermediate renders. Defaults under out/, which is
    # ignored by Git.
    [string] $WorkDir = ''
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# The repository root is four levels above this script (src/scripts/windows/graphics).
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$repoRoot = (Resolve-Path (Join-Path $scriptDir '..\..\..\..')).Path

$python = Get-Command python -ErrorAction SilentlyContinue
if (-not $python) {
    throw "python was not found on PATH. See docs/graphics.md for prerequisites."
}
& $python.Source -c "import PIL" 2>$null
if ($LASTEXITCODE -ne 0) {
    throw "Pillow is not installed for $($python.Source). Install it with: python -m pip install Pillow"
}

if (-not $Inkscape) {
    # Resolved in a variable first: under Set-StrictMode, reading .Source from
    # a Get-Command that found nothing is an error rather than a null.
    $onPath = Get-Command inkscape -ErrorAction SilentlyContinue
    # The @() around the pipeline is load-bearing: a Where-Object that yields a
    # single item yields the string itself, and indexing a string returns its
    # first character - which is how this once resolved Inkscape to "C".
    $candidates = @(
        @(
            $(if ($onPath) { $onPath.Source }),
            "$env:ProgramFiles\Inkscape\bin\inkscape.exe",
            "${env:ProgramFiles(x86)}\Inkscape\bin\inkscape.exe"
        ) | Where-Object { $_ -and (Test-Path $_) }
    )
    if ($candidates.Count -eq 0) {
        throw "Inkscape was not found. Install it from https://inkscape.org or pass -Inkscape <path>. See docs/graphics.md."
    }
    $Inkscape = $candidates[0]
}

if (-not $WorkDir) {
    $WorkDir = Join-Path $repoRoot 'out/graphics'
}

Write-Host "Repository : $repoRoot"
Write-Host "Python     : $($python.Source)"
Write-Host "Inkscape   : $Inkscape"
Write-Host "Work dir   : $WorkDir"
Write-Host ""

& $python.Source (Join-Path $scriptDir 'build_icons.py') `
    --repo-root $repoRoot `
    --inkscape $Inkscape `
    --work $WorkDir
if ($LASTEXITCODE -ne 0) {
    throw "build_icons.py failed with exit code $LASTEXITCODE."
}
