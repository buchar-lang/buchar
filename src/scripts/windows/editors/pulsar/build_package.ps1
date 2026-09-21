# =============================================
# File: src\scripts\windows\editors\pulsar\build_package.ps1
# =============================================
# This file is part of the Buchar and Bucle Project.
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
# BUCLE infrastructure
#
# Assemble the declarative Pulsar package under out/editors/. The TextMate
# grammar is copied from the VS Code package so Pulsar has no divergent grammar.

[CmdletBinding()]
param(
    [string] $OutDir = 'out/editors/pulsar/language-buchar'
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$repoRoot = (Resolve-Path (Join-Path $scriptDir '..\..\..\..\..')).Path
$sourceDir = Join-Path $repoRoot 'editors/pulsar/language-buchar'
$grammar = Join-Path $repoRoot 'editors/vscode/buchar-language-bu/extension/syntaxes/buchar.tmLanguage.json'

$outRoot = if ([System.IO.Path]::IsPathRooted($OutDir)) {
    $OutDir
} else {
    Join-Path $repoRoot $OutDir
}

New-Item -ItemType Directory -Force -Path $outRoot | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $outRoot 'grammars') | Out-Null
Copy-Item -LiteralPath (Join-Path $sourceDir 'package.json') -Destination $outRoot -Force
Copy-Item -LiteralPath (Join-Path $sourceDir 'README.md') -Destination $outRoot -Force
Copy-Item -LiteralPath (Join-Path $sourceDir 'LICENSE') -Destination $outRoot -Force
Copy-Item -LiteralPath $grammar -Destination (Join-Path $outRoot 'grammars/buchar.json') -Force

$manifest = Get-Content -Raw -LiteralPath (Join-Path $outRoot 'package.json') | ConvertFrom-Json
Write-Host "Assembled $($manifest.name) $($manifest.version): $outRoot"
Write-Host "Link from that directory with: pulsar -p link"
