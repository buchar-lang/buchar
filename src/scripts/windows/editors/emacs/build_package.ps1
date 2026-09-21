# =============================================
# File: src\scripts\windows\editors\emacs\build_package.ps1
# =============================================
# This file is part of the Buchar and Bucle Project.
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
# BUCLE infrastructure
#
# Copy and byte-compile buchar-mode.el under out/editors/.

[CmdletBinding()]
param(
    [string] $OutDir = 'out/editors/emacs/buchar-mode'
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$repoRoot = (Resolve-Path (Join-Path $scriptDir '..\..\..\..\..')).Path
$source = Join-Path $repoRoot 'editors/emacs/buchar-mode.el'
$readme = Join-Path $repoRoot 'editors/emacs/README.md'
$emacs = Get-Command emacs -ErrorAction SilentlyContinue
if (-not $emacs) {
    throw 'emacs was not found on PATH. Install GNU Emacs 27.1 or newer, then reopen the shell.'
}

$outRoot = if ([System.IO.Path]::IsPathRooted($OutDir)) {
    $OutDir
} else {
    Join-Path $repoRoot $OutDir
}
New-Item -ItemType Directory -Force -Path $outRoot | Out-Null
$packageSource = Join-Path $outRoot 'buchar-mode.el'
Copy-Item -LiteralPath $source -Destination $packageSource -Force
Copy-Item -LiteralPath $readme -Destination (Join-Path $outRoot 'README.md') -Force

& $emacs.Source --batch -Q -f batch-byte-compile $packageSource
if ($LASTEXITCODE -ne 0) {
    throw "Emacs byte compilation failed with exit code $LASTEXITCODE."
}
Write-Host "Built GNU Emacs package: $outRoot"
