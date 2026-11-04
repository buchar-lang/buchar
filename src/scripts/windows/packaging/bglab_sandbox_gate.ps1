# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
#
# CLI/BUCLE-LAB-5 - install bglab, use it, uninstall it, and prove nothing is
# left.
#
# The bglab installer's counterpart of buchar_sandbox_gate.ps1, run the same two ways
# - inside Windows Sandbox by sandbox_bootstrap.ps1, and on a development host
# by check_sandbox_install.py --product bglab --host-lane - and reporting in
# the same form, so the checker reads both verdicts alike. It is a gate of its
# own rather than a switch in BUCHAR's because nearly every BUCHAR assertion -
# a compile, a sysroot, the file types, the editor adapters, the solvers - has
# no bglab counterpart, and a gate full of skips proves less than a short one.
#
# PowerShell for buchar_sandbox_gate.ps1's reason: the Sandbox image has no Python.

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string] $Installer,

    # The per-user location the product uses, DG-BUCLE-LAB-5-A; the host lane
    # passes a throwaway directory instead.
    [string] $Prefix = "$env:LOCALAPPDATA\Programs\BUCLE\bglab",

    # Where the copied starter is parsed. The installed copy is a reading copy.
    [string] $WorkDir = "$env:TEMP\bglab-s6-work",

    # The installer has one task, the PATH entry.
    [string] $Tasks = "addtopath",

    [switch] $KeepInstall,

    [string] $LogDir = "$env:TEMP\bglab-s6-logs"
)

$ErrorActionPreference = 'Stop'

# The starter the gate parses, and the tree its results/ records. The starter
# checker keeps that file equal to what the current bglab draws.
$Starter = 'examples\bglab\01_arithmetic'
$Grammar = 'arithmetic.bg'
$Source = 'input.txt'
$Expected = 'results\arithmetic.parse.txt'

$script:Checks = 0
$script:Failures = New-Object System.Collections.ArrayList
$script:Skips = New-Object System.Collections.ArrayList

function Write-Ok([string] $Message) {
    $script:Checks++
    Write-Host "[ok] $Message"
}

function Write-Failure([string] $Message) {
    $script:Checks++
    [void] $script:Failures.Add($Message)
    Write-Host "[FAIL] $Message"
}

function Write-Skipped([string] $Message) {
    [void] $script:Skips.Add($Message)
    Write-Host "[skip] $Message"
}

function Get-UserPath() {
    # HKCU only, for buchar_sandbox_gate.ps1's reason: the installer writes nowhere
    # else, and the process PATH carries the machine value too.
    $key = 'HKCU:\Environment'
    if (-not (Test-Path $key)) { return '' }
    $item = Get-ItemProperty -Path $key -Name 'Path' -ErrorAction SilentlyContinue
    if ($null -eq $item) { return '' }
    return [string] $item.Path
}

function Test-PathEntry([string] $Value, [string] $Entry) {
    $padded = ';' + $Value.ToLowerInvariant() + ';'
    return $padded.Contains(';' + $Entry.ToLowerInvariant() + ';')
}

function Invoke-Silently([string] $FilePath, [string[]] $Arguments) {
    $process = Start-Process -FilePath $FilePath -ArgumentList $Arguments `
                             -Wait -PassThru -WindowStyle Hidden
    return $process.ExitCode
}

function Wait-ForRemoval([string] $Path, [int] $TimeoutSeconds = 300) {
    # Inno's uninstaller runs a copy of itself from %TEMP%, so the process
    # started here exits before the uninstall finishes.
    $deadline = (Get-Date).AddSeconds($TimeoutSeconds)
    while ((Get-Date) -lt $deadline) {
        if (-not (Test-Path -LiteralPath $Path)) { return $true }
        Start-Sleep -Milliseconds 500
    }
    return -not (Test-Path -LiteralPath $Path)
}

function Invoke-Bglab([string] $Exe, [string[]] $Arguments, [string] $Cwd) {
    # Through .NET rather than `&`, so stdout arrives as UTF-8 text whatever
    # the console's code page: the tree is drawn with box characters.
    $info = New-Object System.Diagnostics.ProcessStartInfo
    $info.FileName = $Exe
    $info.Arguments = ($Arguments | ForEach-Object { "`"$_`"" }) -join ' '
    $info.WorkingDirectory = $Cwd
    $info.UseShellExecute = $false
    $info.RedirectStandardOutput = $true
    $info.RedirectStandardError = $true
    $info.StandardOutputEncoding = [System.Text.Encoding]::UTF8
    $process = [System.Diagnostics.Process]::Start($info)
    $out = $process.StandardOutput.ReadToEnd()
    $err = $process.StandardError.ReadToEnd()
    $process.WaitForExit()
    return @{ Code = $process.ExitCode; Out = $out; Err = $err }
}

# --- 0. Preconditions -------------------------------------------------------

Write-Host "installer: $Installer"
Write-Host "prefix:    $Prefix"
Write-Host "work:      $WorkDir"
Write-Host "tasks:     '$Tasks'"
Write-Host ''

if (-not (Test-Path -LiteralPath $Installer)) {
    Write-Host "error: no installer at $Installer"
    exit 2
}
if (Test-Path -LiteralPath $Prefix) {
    # Refused rather than cleaned, for buchar_sandbox_gate.ps1's reason.
    Write-Host "error: $Prefix already exists. Remove it, or choose another"
    Write-Host "       prefix; this gate does not delete a directory it did"
    Write-Host "       not create."
    exit 2
}

New-Item -ItemType Directory -Force -Path $LogDir | Out-Null
if (Test-Path -LiteralPath $WorkDir) {
    Remove-Item -LiteralPath $WorkDir -Recurse -Force
}

$pathBefore = Get-UserPath
# The BUCLE folder above the installation: Setup creates it on a machine that
# has none, and the uninstaller must not leave it behind empty.
$parent = Split-Path -Parent $Prefix
$parentBefore = Test-Path -LiteralPath $parent
$installLog = Join-Path $LogDir 'install.log'

# --- 1. Install -------------------------------------------------------------

$arguments = @('/VERYSILENT', '/SUPPRESSMSGBOXES', '/NORESTART', '/NOCANCEL',
               "/DIR=$Prefix", "/LOG=$installLog")
if ($Tasks -ne '') { $arguments += "/TASKS=`"$Tasks`"" } else { $arguments += '/TASKS=""' }

$code = Invoke-Silently -FilePath $Installer -Arguments $arguments
if ($code -ne 0) {
    Write-Failure "the installer exited $code (log: $installLog)"
    Write-Host ''
    Write-Host "FAIL: the installation did not complete; nothing after it was tested"
    exit 1
}
Write-Ok "the installer completed with no elevation prompt and exited 0"

# --- 2. The installed layout -----------------------------------------------

$exe = Join-Path $Prefix 'bglab.exe'
$required = [ordered]@{
    'bglab.exe'                        = $exe
    'the rendered documentation index' = Join-Path $Prefix 'docs\index.html'
    'the guide'                        = Join-Path $Prefix 'docs\howto\learn_grammars_with_bglab.html'
    'the getting-started page'         = Join-Path $Prefix 'docs\bglab\user\getting_started.html'
    'the starter grammars'             = Join-Path $Prefix $Starter
    'the licence set'                  = Join-Path $Prefix 'licenses\NOTICE'
}
$missing = @()
foreach ($name in $required.Keys) {
    if (-not (Test-Path -LiteralPath $required[$name])) { $missing += $name }
}
if ($missing.Count -gt 0) {
    Write-Failure ("the installation is missing: " + ($missing -join ', '))
} else {
    Write-Ok "the layout is in place: bglab.exe, docs, examples\bglab, licenses"
}
# The BUCHAR image's parts are not the bglab image's (DG-BUCLE-LAB-2-A as
# amended): a compiler, a sysroot or a standard library here is a packaging
# defect, not a bonus.
$foreign = @('buchar.exe', 'lib', 'languages', 'examples\buchar') |
    Where-Object { Test-Path -LiteralPath (Join-Path $Prefix $_) }
if ($foreign) {
    Write-Failure ("the installation carries BUCHAR's: " + ($foreign -join ', '))
} else {
    Write-Ok "no part of the BUCHAR image is installed"
}

# --- 3. PATH registration ---------------------------------------------------

if ($Tasks -match 'addtopath') {
    if (Test-PathEntry (Get-UserPath) $Prefix) {
        Write-Ok "HKCU\Environment\Path gained the installation directory"
    } else {
        Write-Failure "the addtopath task was selected but HKCU\Environment\Path does not contain $Prefix"
    }
} else {
    Write-Skipped "PATH registration: the addtopath task was not selected"
}

# --- 4. Parse a copied starter ----------------------------------------------

if (Test-Path -LiteralPath $exe) {
    New-Item -ItemType Directory -Force -Path $WorkDir | Out-Null
    $copy = Join-Path $WorkDir (Split-Path -Leaf $Starter)
    Copy-Item -LiteralPath (Join-Path $Prefix $Starter) -Destination $copy -Recurse
    $result = Invoke-Bglab $exe @('parse', $Grammar, $Source) $copy
    $want = (Get-Content -LiteralPath (Join-Path $copy $Expected) -Raw -Encoding UTF8) -replace "`r`n", "`n"
    $got = $result.Out -replace "`r`n", "`n"
    if ($result.Code -ne 0) {
        Write-Failure "'bglab parse $Grammar $Source' exited $($result.Code): $($result.Err.Trim())"
    } elseif ($got.TrimEnd() -ne $want.TrimEnd()) {
        Write-Failure "'bglab parse $Grammar $Source' drew a tree other than $Expected"
    } else {
        Write-Ok "bglab parses a copied starter grammar to the tree its results record"
    }

    $licence = Invoke-Bglab $exe @('licence') $WorkDir
    $absent = @($licence.Out -split "`n" | Where-Object { $_ -match '\[ -- \]' })
    if ($licence.Code -ne 0) {
        Write-Failure "'bglab licence' exited $($licence.Code)"
    } elseif ($absent.Count -gt 0) {
        Write-Failure ("'bglab licence' reports absent notices: " +
                       (($absent | ForEach-Object { $_.Trim() }) -join '; '))
    } else {
        Write-Ok "'bglab licence' finds every notice it names beside the executable"
    }
} else {
    Write-Skipped "the starter and the notices: bglab.exe is not installed"
}

# --- 5. The documentation resolves ------------------------------------------

$index = Join-Path $Prefix 'docs\index.html'
if (Test-Path -LiteralPath $index) {
    $html = Get-Content -LiteralPath $index -Raw -Encoding UTF8
    $match = [regex]::Match($html, '<link[^>]*rel="stylesheet"[^>]*href="([^"]+)"')
    if (-not $match.Success) {
        Write-Failure "docs\index.html links no stylesheet"
    } else {
        $css = Join-Path (Join-Path $Prefix 'docs') ($match.Groups[1].Value -replace '/', '\')
        if (-not (Test-Path -LiteralPath $css)) {
            Write-Failure "docs\index.html links a stylesheet the image does not carry"
        } else {
            Write-Ok "the documentation index and its stylesheet resolve"
            # Opened only when the installation outlives the gate, for
            # buchar_sandbox_gate.ps1's reason: step 7 would uninstall the
            # page before the browser loaded it.
            if ($KeepInstall) {
                try { Start-Process -FilePath $index | Out-Null } catch { }
            }
        }
    }
}

# --- 6. The Start-menu group ------------------------------------------------

$group = Join-Path ([Environment]::GetFolderPath('Programs')) 'bglab'
if (Test-Path -LiteralPath $group) {
    $owed = [ordered]@{
        'bglab documentation'        = $null
        'Getting started with bglab' = $null
        'Learn grammars with bglab'  = $null
        'bglab installation folder'  = $Prefix
    }
    $startersDir = Join-Path $Prefix 'examples\bglab'
    if (Test-Path -LiteralPath $startersDir) { $owed['bglab starter grammars'] = $startersDir }
    $shell = New-Object -ComObject WScript.Shell
    $wrong = @()
    foreach ($name in $owed.Keys) {
        $link = Join-Path $group "$name.lnk"
        if (-not (Test-Path -LiteralPath $link)) { $wrong += "'$name' is missing"; continue }
        $want = $owed[$name]
        if ($null -eq $want) { continue }
        $target = $shell.CreateShortcut($link).TargetPath.TrimEnd('\')
        if ($target -ne $want.TrimEnd('\')) { $wrong += "'$name' opens $target, not $want" }
    }
    if ($wrong.Count -gt 0) {
        Write-Failure ("the Start-menu group: " + ($wrong -join '; '))
    } else {
        Write-Ok ("the Start-menu group carries " + (($owed.Keys | ForEach-Object { "'$_'" }) -join ', '))
    }
} else {
    Write-Failure "no Start-menu group at $group"
}

# --- 6b. The VS Code package ------------------------------------------------
#
# DG-BGLAB-1-C. Read out of the package, as buchar_sandbox_gate.ps1 reads
# BUCHAR's, and for its reason: in Sandbox there is no VS Code to install it
# into, and on the host that would modify the developer's own editor. What the
# guide promises is highlighting for .bg and a live parse tree from bglab, so
# those are what the manifest must contribute.

$editorsDir = Join-Path $Prefix 'editors'
$vsix = @(Get-ChildItem -LiteralPath $editorsDir -Filter '*.vsix' -ErrorAction SilentlyContinue)
if ($vsix.Count -ne 1) {
    Write-Skipped "the VS Code package: no single .vsix in $editorsDir"
} else {
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $archive = [System.IO.Compression.ZipFile]::OpenRead($vsix[0].FullName)
    try {
        $entry = $archive.Entries | Where-Object { $_.FullName -eq 'extension/package.json' }
        if ($null -eq $entry) {
            Write-Failure "$($vsix[0].Name) carries no extension/package.json"
        } else {
            $reader = New-Object System.IO.StreamReader($entry.Open())
            try { $manifest = $reader.ReadToEnd() | ConvertFrom-Json }
            finally { $reader.Dispose() }

            $language = $manifest.contributes.languages | Where-Object { $_.extensions -contains '.bg' }
            $grammar = $null
            if ($null -ne $language) {
                $grammar = $manifest.contributes.grammars | Where-Object { $_.language -eq $language.id }
            }
            $tree = $manifest.contributes.commands | Where-Object { $_.command -eq 'bglab.showParseTree' }
            $problems = @()
            if ($null -eq $language) { $problems += "no language claims '.bg'" }
            elseif ($null -eq $grammar) { $problems += "no grammar is contributed for '$($language.id)'" }
            if ($null -eq $tree) { $problems += 'the bglab.showParseTree command is not contributed' }
            if ($problems.Count -gt 0) {
                Write-Failure ("$($vsix[0].Name): " + ($problems -join '; '))
            } else {
                Write-Ok ("$($vsix[0].Name) gives '.bg' a grammar and contributes " +
                          "the parse-tree command")
            }
        }
    } finally { $archive.Dispose() }
}

# --- 7. Uninstall, and the residue ------------------------------------------

if ($KeepInstall) {
    Write-Skipped "uninstall and residue: -KeepInstall was given, so the installation is still in place"
} else {
    $uninstaller = Join-Path $Prefix 'unins000.exe'
    if (-not (Test-Path -LiteralPath $uninstaller)) {
        Write-Failure "no uninstaller at $uninstaller"
    } else {
        [void] (Invoke-Silently -FilePath $uninstaller `
                    -Arguments @('/VERYSILENT', '/SUPPRESSMSGBOXES', '/NORESTART'))
        if (-not (Wait-ForRemoval $Prefix)) {
            $left = @(Get-ChildItem -LiteralPath $Prefix -Recurse -File -ErrorAction SilentlyContinue)
            Write-Failure ("the uninstaller left $Prefix in place with " +
                           "$($left.Count) file(s); first: " +
                           $(if ($left.Count) { $left[0].FullName } else { '(none)' }))
        } else {
            Write-Ok "the uninstaller removed the installation directory entirely"
        }

        if (-not $parentBefore -and (Test-Path -LiteralPath $parent)) {
            Write-Failure "the uninstaller left $parent, which Setup created"
        } else {
            Write-Ok "no folder Setup created above the installation is left"
        }

        $pathNow = Get-UserPath
        if (Test-PathEntry $pathNow $Prefix) {
            Write-Failure "HKCU\Environment\Path still contains $Prefix after the uninstall"
        } elseif ($pathNow -ne $pathBefore -and $Tasks -notmatch 'addtopath') {
            Write-Failure "HKCU\Environment\Path changed although no PATH task was selected"
        } else {
            Write-Ok "HKCU\Environment\Path no longer names the installation"
        }

        if (Test-Path -LiteralPath $group) {
            Write-Failure "the Start-menu group $group survives the uninstall"
        } else {
            Write-Ok "the Start-menu group is gone"
        }
    }
}

# --- Report -----------------------------------------------------------------

Write-Host ''
foreach ($message in $script:Skips) { Write-Host "SKIP: $message" }
if ($script:Failures.Count -gt 0) {
    Write-Host ''
    Write-Host "FAIL: $($script:Failures.Count) of $($script:Checks) checks"
    foreach ($message in $script:Failures) { Write-Host "  - $message" }
    exit 1
}
Write-Host "OK: $($script:Checks) checks over the installed product"
exit 0
