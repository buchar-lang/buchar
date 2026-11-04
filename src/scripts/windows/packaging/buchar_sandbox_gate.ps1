# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
#
# BUCHAR/INSTALL-3 S6 - install, use, uninstall, and prove nothing is left.
#
# This is the gate's whole body. It runs in two places and asserts the same
# things in both:
#
#   * inside Windows Sandbox, where it is the clean-machine run the campaign
#     owes - a machine with no Visual C++ redistributable, no LLVM, no Python
#     and no BUCHAR, which is the only place "the compiler is self-contained"
#     can be tested rather than assumed;
#   * on a development host, driven by check_sandbox_install.py --host-lane,
#     where it exercises the installer against a throwaway prefix. That lane
#     proves less - the machine is not clean - but it is the one that runs
#     before Sandbox is available, and an installer nobody has run is not a
#     deliverable.
#
# It is PowerShell and not Python for one reason: the Sandbox image has no
# Python, and a gate that needs a runtime installed before it can start is not
# a clean-machine gate.
#
# WHAT IT DOES NOT ASSERT, deliberately. Nothing here runs `code
# --install-extension`. On the host that would modify the developer's own VS
# Code, and in Sandbox there is no VS Code to modify; what the VSIX would
# contribute is read out of the package instead, which is the same statement
# without the side effect.

[CmdletBinding()]
param(
    # The installer to test. Defaults to the one CPack last wrote.
    [Parameter(Mandatory = $true)]
    [string] $Installer,

    # Where to install. The host lane passes a throwaway directory; the
    # Sandbox lane lets it default to the per-user location the product
    # actually uses.
    [string] $Prefix = "$env:LOCALAPPDATA\Programs\Buchar",

    # Where the copied example is compiled and run. An example writes beside
    # its output, so the installed copy is a reading copy and this is not it.
    [string] $WorkDir = "$env:TEMP\buchar-s6-work",

    # The Inno Setup task list. Empty means "no optional task at all"; the
    # default registers PATH and the file types, because those two registry
    # round trips are most of what the residue assertion is for.
    [string] $Tasks = "addtopath,fileassoc",

    # Also select the optional direct-solver step, and assert what it staged.
    # Off by default because it only means anything on a machine that has an
    # oneMKL installed - which the Sandbox never does - and because it copies
    # several hundred megabytes of Intel runtime out of it.
    [switch] $StageOneMkl,

    # Leave the installation in place. For diagnosing a failure by hand; it
    # turns the residue assertions into skips, since there is nothing to
    # assert about an installation that was not removed.
    [switch] $KeepInstall,

    [string] $LogDir = "$env:TEMP\buchar-s6-logs"
)

$ErrorActionPreference = 'Stop'

# The example the gate compiles and runs. It imports the standard library, so
# one run covers the compiler, the sysroot the link needs, and the
# <exe dir>\languages lookup the image activates - three components rather
# than one. Its numbers are printed from a closed-form law, so the expected
# strings below are stable across machines.
$ExampleBundle = 'physics'
$ExampleCase = '05_orbital_period'
$ExampleExpect = @('Mercury', 'Venus', 'Earth', 'Mars', 'Jupiter', '365.258')

# The six editor integrations DG-INSTALL-1-J's 2026-09-27 amendment ships.
# Named one by one rather than counted: a component that lost a file would
# still have the right number of the others.
# The files the optional direct-solver step must stage, if it stages anything.
# DG-INSTALL-1-E as amended: the dispatcher, the core, a threading layer, the
# OpenMP runtime from the compiler package, and the baseline CPU kernel. The
# list is the installer's own - providers/onemkl/runtime_files.py generates it
# into the script - and this is a deliberate third reading of it rather than a
# fourth copy of the decision: a gate that imported the same list could not
# catch the generator emitting nothing at all.
$OneMklRequired = @(
    'mkl_rt.3.dll', 'mkl_core.3.dll', 'mkl_intel_thread.3.dll',
    'libiomp5md.dll', 'mkl_def.3.dll'
)

$EditorFiles = @(
    'vim\buchar\syntax\buchar.vim',
    'emacs\buchar-mode.el',
    'ksyntaxhighlighting\buchar.xml',
    'notepadpp\buchar-notepadpp-udl.xml',
    'pulsar\language-buchar\grammars\buchar.json'
)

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
    # HKCU only. The installer writes nowhere else, so reading the process
    # PATH - which carries the machine value too - would answer a different
    # question and pass when the installer had written nothing.
    $key = 'HKCU:\Environment'
    if (-not (Test-Path $key)) { return '' }
    $item = Get-ItemProperty -Path $key -Name 'Path' -ErrorAction SilentlyContinue
    if ($null -eq $item) { return '' }
    return [string] $item.Path
}

function Test-PathEntry([string] $Value, [string] $Entry) {
    # Separators on both sides, so an unrelated directory whose name ends in
    # this one is not mistaken for it.
    $padded = ';' + $Value.ToLowerInvariant() + ';'
    return $padded.Contains(';' + $Entry.ToLowerInvariant() + ';')
}

# BUCHAR/INSTALL-7. The file types the fileassoc task registers: extension,
# ProgID, and the icon resource ID buchar.rc gives it. A third reading of the
# table rather than an import of it, for the reason $OneMklRequired is one.
$FileTypes = @(
    @{ Extension = '.bu';   ProgId = 'BUCHAR.Source';     IconId = 2 },
    @{ Extension = '.buex'; ProgId = 'BUCHAR.Expression'; IconId = 3 },
    @{ Extension = '.bud';  ProgId = 'BUCHAR.Data';       IconId = 4 }
)

function Get-ClassDefault([string] $Name) {
    # HKCU only, for Get-UserPath's reason: HKCR merges in HKLM, and a
    # machine-wide value would answer for an installer that wrote nothing.
    $key = "HKCU:\Software\Classes\$Name"
    if (-not (Test-Path -LiteralPath $key)) { return $null }
    $item = Get-ItemProperty -LiteralPath $key -Name '(default)' -ErrorAction SilentlyContinue
    if ($null -eq $item) { return $null }
    return [string] $item.'(default)'
}

function Invoke-Silently([string] $FilePath, [string[]] $Arguments,
                         [int] $TimeoutSeconds = 900) {
    $process = Start-Process -FilePath $FilePath -ArgumentList $Arguments `
                             -Wait -PassThru -WindowStyle Hidden
    return $process.ExitCode
}

function Wait-ForRemoval([string] $Path, [int] $TimeoutSeconds = 300) {
    # Inno's uninstaller copies itself into %TEMP% and runs the copy, so the
    # process this script started exits long before the uninstall finishes.
    # Waiting on a wall clock rather than on a number of polls: a poll budget
    # is a time limit that silently shrinks as the machine gets faster.
    $deadline = (Get-Date).AddSeconds($TimeoutSeconds)
    while ((Get-Date) -lt $deadline) {
        if (-not (Test-Path -LiteralPath $Path)) { return $true }
        Start-Sleep -Milliseconds 500
    }
    return -not (Test-Path -LiteralPath $Path)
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
    # Refused rather than cleaned. An existing directory here is either a real
    # installation this gate must not delete, or a previous run that failed
    # and whose state is the evidence.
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
# Who owns each extension before Setup runs. On a clean machine nobody does;
# on a development host another program may, and the installer must then
# leave that claim alone in both directions.
$claimsBefore = @{}
foreach ($type in $FileTypes) {
    $claimsBefore[$type.Extension] = Get-ClassDefault $type.Extension
}
$installLog = Join-Path $LogDir 'install.log'

# --- 1. Install -------------------------------------------------------------

$selected = $Tasks
if ($StageOneMkl) {
    # The nested task too: staging the runtime and pointing every compiled
    # program at it are separate opt-ins, and asserting the second is the only
    # way to find out whether the uninstaller clears it.
    if ($selected -ne '') { $selected += ',' }
    $selected += 'onemkl,onemkl\setenv'
}

$arguments = @('/VERYSILENT', '/SUPPRESSMSGBOXES', '/NORESTART', '/NOCANCEL',
               "/DIR=$Prefix", "/LOG=$installLog")
if ($selected -ne '') { $arguments += "/TASKS=`"$selected`"" } else { $arguments += '/TASKS=""' }

$code = Invoke-Silently -FilePath $Installer -Arguments $arguments
if ($code -ne 0) {
    Write-Failure "the installer exited $code (log: $installLog)"
    Write-Host ''
    Write-Host "FAIL: the installation did not complete; nothing after it was tested"
    exit 1
}
Write-Ok "the installer completed with no elevation prompt and exited 0"

# --- 2. The installed layout -----------------------------------------------
#
# DG-INSTALL-1-B, flat: every lookup resolves inside the executable's own
# directory. Asserted by path rather than by running something, so that a
# missing component is named rather than showing up as a compile failure.

$exe = Join-Path $Prefix 'buchar.exe'
$required = @{
    'buchar.exe'                          = $exe
    'the target sysroot'                  = Join-Path $Prefix 'lib\targets'
    'the standard library'                = Join-Path $Prefix 'languages\buchar\stdlib\physics\units\si_units.bu'
    'the rendered documentation index'    = Join-Path $Prefix 'docs\index.html'
    'the licence set'                     = Join-Path $Prefix 'licenses'
}
$missing = @()
foreach ($name in $required.Keys) {
    if (-not (Test-Path -LiteralPath $required[$name])) { $missing += $name }
}
if ($missing.Count -gt 0) {
    Write-Failure ("the installation is missing: " + ($missing -join ', '))
} else {
    Write-Ok "the flat layout is in place: exe, lib\targets, stdlib, docs, licenses"
}

# --- 3. PATH registration ---------------------------------------------------

if ($Tasks -match 'addtopath') {
    $pathAfter = Get-UserPath
    if (Test-PathEntry $pathAfter $Prefix) {
        Write-Ok "HKCU\Environment\Path gained the installation directory"
    } else {
        Write-Failure "the addtopath task was selected but HKCU\Environment\Path does not contain $Prefix"
    }
} else {
    Write-Skipped "PATH registration: the addtopath task was not selected"
}

# --- 4. Compile and run a copied example ------------------------------------
#
# Copied first, because an example writes beside its output and the installed
# set is a reading copy - which is what the getting-started page tells the
# reader to do, so the gate follows the documented route rather than a
# shorter one.

$sourceBundle = Join-Path $Prefix "examples\buchar\$ExampleBundle\$ExampleCase"
if (-not (Test-Path -LiteralPath $sourceBundle)) {
    Write-Skipped "the example run: the examples component is not installed"
} elseif (-not (Test-Path -LiteralPath $exe)) {
    Write-Skipped "the example run: there is no buchar.exe to run it with"
} else {
    New-Item -ItemType Directory -Force -Path $WorkDir | Out-Null
    Copy-Item -LiteralPath $sourceBundle -Destination $WorkDir -Recurse -Force
    $caseDir = Join-Path $WorkDir $ExampleCase
    $emitDir = Join-Path $caseDir 'emit'

    $compile = & $exe compile --emit exe --output-dir $emitDir `
                   (Join-Path $caseDir 'main.bu') 2>&1 | Out-String
    if ($LASTEXITCODE -ne 0) {
        Write-Failure ("compiling the copied example failed " +
                       "(exit $LASTEXITCODE): " + $compile.Trim())
    } else {
        $program = Join-Path $emitDir 'main.exe'
        if (-not (Test-Path -LiteralPath $program)) {
            Write-Failure "--emit exe produced no main.exe in $emitDir"
        } else {
            $output = & $program 2>&1 | Out-String
            if ($LASTEXITCODE -ne 0) {
                Write-Failure ("the emitted program exited $LASTEXITCODE" +
                               ": " + $output.Trim())
            } else {
                $absent = @()
                foreach ($want in $ExampleExpect) {
                    if (-not $output.Contains($want)) { $absent += $want }
                }
                if ($absent.Count -gt 0) {
                    Write-Failure ("the example printed nothing matching: " +
                                   ($absent -join ', '))
                } else {
                    Write-Ok ("the copied example compiled to an executable " +
                              "and printed its expected results")
                }
            }
        }
    }
}

# --- 5. The documentation resolves ------------------------------------------
#
# One page and its stylesheet, which is what S6 asks for. Read out of the
# page's own <link> rather than assumed, so a renamed asset fails here rather
# than in a browser with no styling and no error.

$index = Join-Path $Prefix 'docs\index.html'
if (-not (Test-Path -LiteralPath $index)) {
    Write-Skipped "the documentation: the docs component is not installed"
} else {
    $html = Get-Content -LiteralPath $index -Raw -Encoding UTF8
    $match = [regex]::Match($html, '<link[^>]*rel="stylesheet"[^>]*href="([^"]+)"')
    if (-not $match.Success) {
        Write-Failure "docs\index.html links no stylesheet"
    } else {
        $href = $match.Groups[1].Value -replace '/', '\'
        $css = Join-Path (Join-Path $Prefix 'docs') $href
        $page = Join-Path $Prefix 'docs\languages\buchar\user\getting_started.html'
        if (-not (Test-Path -LiteralPath $css)) {
            Write-Failure "docs\index.html links $href, which the image does not carry"
        } elseif (-not (Test-Path -LiteralPath $page)) {
            Write-Failure "the getting-started page the Start-menu entry opens is not installed"
        } else {
            Write-Ok "the documentation index, the getting-started page and the stylesheet all resolve"
            # Opened for a human only when the installation outlives the
            # gate. Otherwise step 9 uninstalls it while the browser is
            # still starting, and the tab loads "File not found". A failure
            # to launch a browser is not a defect in the image and is not
            # reported as one.
            if ($KeepInstall) {
                try { Start-Process -FilePath $index | Out-Null } catch { }
            }
        }
    }
}

# --- 6. The Start-menu group ------------------------------------------------

#
# Named one by one, with the folder each folder link opens, rather than
# counted: BUCHAR/INSTALL-5 exists because a count of two passed while the
# examples were unreachable from anywhere a user would look. The examples link
# is owed only when its component is installed.

$group = Join-Path ([Environment]::GetFolderPath('Programs')) 'BUCHAR'
if (Test-Path -LiteralPath $group) {
    $owed = [ordered]@{
        'BUCHAR documentation'        = $null
        'Getting started with BUCHAR' = $null
        'BUCHAR installation folder'  = $Prefix
    }
    $examplesDir = Join-Path $Prefix 'examples\buchar'
    if (Test-Path -LiteralPath $examplesDir) { $owed['BUCHAR examples'] = $examplesDir }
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

# --- 6b. The file types -----------------------------------------------------
#
# BUCHAR/INSTALL-7. Each ProgID names its type and points at buchar.exe's own
# icon by resource ID, and each extension is claimed unless something else
# owned it first. That the icon resource exists is the build's business; that
# the path in DefaultIcon is the installed exe is this gate's.

if ($Tasks -match 'fileassoc') {
    $wrong = @()
    foreach ($type in $FileTypes) {
        $ext = $type.Extension
        $progId = $type.ProgId
        if ([string]::IsNullOrEmpty((Get-ClassDefault $progId))) {
            $wrong += "$progId has no type name"
        }
        $icon = Get-ClassDefault "$progId\DefaultIcon"
        $want = '"' + $exe + '",-' + $type.IconId
        if ($icon -ne $want) { $wrong += "$progId\DefaultIcon is '$icon', not '$want'" }
        $claim = Get-ClassDefault $ext
        $before = $claimsBefore[$ext]
        if ([string]::IsNullOrEmpty($before) -or $before -eq $progId) {
            if ($claim -ne $progId) { $wrong += "$ext names '$claim', not $progId" }
        } elseif ($claim -ne $before) {
            $wrong += "$ext belonged to '$before' and Setup replaced it with '$claim'"
        }
    }
    if ($wrong.Count -gt 0) {
        Write-Failure ("the file types: " + ($wrong -join '; '))
    } else {
        Write-Ok "the .bu, .buex and .bud types are registered with buchar.exe's icons"
    }
} else {
    Write-Skipped "file types: the fileassoc task was not selected"
}

# --- 7. The editor integrations ---------------------------------------------
#
# Widened from the VS Code one, which is all S6 originally planned to assert:
# the image has carried six BUCHAR integrations since DG-INSTALL-1-J's
# 2026-09-27 amendment and five of them reach the reader by being copied into
# an editor's own configuration.

$editorsDir = Join-Path $Prefix 'editors'
if (-not (Test-Path -LiteralPath $editorsDir)) {
    Write-Skipped "the editor adapters: the editors component is not installed"
} else {
    $absent = @()
    foreach ($relative in $EditorFiles) {
        if (-not (Test-Path -LiteralPath (Join-Path $editorsDir $relative))) {
            $absent += $relative
        }
    }
    if ($absent.Count -gt 0) {
        Write-Failure ("the editors component is missing: " + ($absent -join ', '))
    } else {
        Write-Ok "all five hand-authored editor adapters are installed"
    }
}

$vsix = @(Get-ChildItem -LiteralPath $editorsDir -Filter '*.vsix' -ErrorAction SilentlyContinue)
if ($vsix.Count -ne 1) {
    Write-Skipped "the VS Code package: no single .vsix in $editorsDir"
} else {
    # Read out of the package rather than driven through `code`. The
    # assertion S6 asks for - that .bu resolves to the BUCHAR grammar and the
    # problem matcher is registered - is a statement about what the package
    # contributes, and the package is where it can be read without installing
    # anything into anybody's editor.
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

            $language = $manifest.contributes.languages | Where-Object { $_.id -eq 'buchar' }
            $grammar = $manifest.contributes.grammars | Where-Object { $_.language -eq 'buchar' }
            $matcher = $manifest.contributes.problemMatchers | Where-Object { $_.name -eq 'buchar' }
            $problems = @()
            if ($null -eq $language -or $language.extensions -notcontains '.bu') {
                $problems += "'.bu' does not resolve to the buchar language"
            }
            if ($null -eq $grammar) { $problems += 'no grammar is contributed for buchar' }
            if ($null -eq $matcher) { $problems += 'the buchar problem matcher is not registered' }
            if ($problems.Count -gt 0) {
                Write-Failure ("$($vsix[0].Name): " + ($problems -join '; '))
            } else {
                Write-Ok ("$($vsix[0].Name) resolves '.bu' to the BUCHAR grammar " +
                          "and registers the problem matcher")
            }
        }
    } finally { $archive.Dispose() }
}

# --- 8. SuperLU stays reachable ---------------------------------------------
#
# S5's only SuperLU obligation is to leave it working: the pack is complete in
# the image and `buchar run` finds it because the running executable is
# buchar.exe and the pack is beside it.

$providerIndex = Join-Path $Prefix 'providers\direct_v1.index'
if (-not (Test-Path -LiteralPath $providerIndex)) {
    Write-Skipped "the SuperLU pack: no providers\direct_v1.index (the component is not installed)"
} else {
    $lines = Get-Content -LiteralPath $providerIndex | Where-Object { $_ -notmatch '^\s*#' -and $_.Trim() -ne '' }
    $named = $lines | Where-Object { $_ -match 'superlu' }
    $library = Join-Path $Prefix 'providers\superlu\buchar_direct_superlu_v1.dll'
    if ($null -eq $named) {
        Write-Failure "direct_v1.index names no SuperLU library, so the shipped pack is not a candidate"
    } elseif (-not (Test-Path -LiteralPath $library)) {
        Write-Failure "direct_v1.index names SuperLU but $library is not installed"
    } else {
        Write-Ok "the SuperLU pack is complete and named in direct_v1.index"
    }
    # Whether the oneMKL adapter may be named is exactly the question
    # DG-INSTALL-1-E answers: an adapter that cannot resolve its imports
    # should not be a candidate, and whoever stages the Intel runtime adds the
    # line. So the index must name it after the optional step has run and must
    # not name it before - which is one assertion with two directions, not two
    # assertions.
    $namesOneMkl = [bool] ($lines | Where-Object { $_ -match 'onemkl' })
    if ($StageOneMkl -and -not $namesOneMkl) {
        Write-Failure "the oneMKL step ran but direct_v1.index does not name the adapter, so nothing can load it"
    } elseif (-not $StageOneMkl -and $namesOneMkl) {
        Write-Failure "direct_v1.index names the oneMKL adapter, but no Intel runtime was staged beside it"
    } elseif ($StageOneMkl) {
        Write-Ok "direct_v1.index names the oneMKL adapter now that a runtime is beside it"
    } else {
        Write-Ok "direct_v1.index does not name the oneMKL adapter, which has no runtime beside it"
    }
}

# --- 8b. The optional direct-solver step ------------------------------------
#
# DG-INSTALL-1-E as amended. The step copies the USER'S OWN Intel runtime; it
# redistributes nothing. What it must get right is the completeness of the
# set, because a missing CPU kernel segfaults on the first factorization
# rather than diagnosing - so "it copied something" is not the assertion.

if (-not $StageOneMkl) {
    Write-Skipped "the oneMKL step: -StageOneMkl was not given"
} else {
    $pack = Join-Path $Prefix 'providers\onemkl'
    $absent = @()
    foreach ($name in $OneMklRequired) {
        if (-not (Test-Path -LiteralPath (Join-Path $pack $name))) { $absent += $name }
    }
    if (-not (Test-Path -LiteralPath (Join-Path $pack 'buchar_direct_onemkl_v1.dll'))) {
        Write-Failure "the oneMKL adapter itself is not installed, so there was nothing to stage a runtime beside"
    } elseif ($absent.Count -gt 0) {
        Write-Failure ("the oneMKL step staged an incomplete set; missing: " +
                       ($absent -join ', '))
    } else {
        $staged = @(Get-ChildItem -LiteralPath $pack -Filter '*.dll')
        Write-Ok ("the oneMKL step staged the whole required set " +
                  "($($staged.Count) DLLs in total)")
    }

    $provider = Get-ItemProperty -Path 'HKCU:\Environment' `
                    -Name 'BUCHAR_DIRECT_PROVIDER' -ErrorAction SilentlyContinue
    $wanted = Join-Path $pack 'buchar_direct_onemkl_v1.dll'
    if ($null -eq $provider) {
        Write-Failure "the onemkl\setenv task was selected but BUCHAR_DIRECT_PROVIDER is not set"
    } elseif ($provider.BUCHAR_DIRECT_PROVIDER -ne $wanted) {
        Write-Failure ("BUCHAR_DIRECT_PROVIDER is '$($provider.BUCHAR_DIRECT_PROVIDER)', " +
                       "expected '$wanted'")
    } else {
        Write-Ok "BUCHAR_DIRECT_PROVIDER names the staged adapter"
    }
}

# --- 9. Uninstall, and the residue ------------------------------------------

if ($KeepInstall) {
    Write-Skipped "uninstall and residue: -KeepInstall was given, so the installation is still in place"
} else {
    $uninstaller = Join-Path $Prefix 'unins000.exe'
    if (-not (Test-Path -LiteralPath $uninstaller)) {
        Write-Failure "no uninstaller at $uninstaller"
    } else {
        $code = Invoke-Silently -FilePath $uninstaller `
                    -Arguments @('/VERYSILENT', '/SUPPRESSMSGBOXES', '/NORESTART')
        if (-not (Wait-ForRemoval $Prefix)) {
            $left = @(Get-ChildItem -LiteralPath $Prefix -Recurse -File -ErrorAction SilentlyContinue)
            Write-Failure ("the uninstaller left $Prefix in place with " +
                           "$($left.Count) file(s); first: " +
                           $(if ($left.Count) { $left[0].FullName } else { '(none)' }))
        } else {
            Write-Ok "the uninstaller removed the installation directory entirely"
        }

        $pathNow = Get-UserPath
        if (Test-PathEntry $pathNow $Prefix) {
            Write-Failure "HKCU\Environment\Path still contains $Prefix after the uninstall"
        } elseif ($pathNow -ne $pathBefore -and $Tasks -notmatch 'addtopath') {
            Write-Failure "HKCU\Environment\Path changed although no PATH task was selected"
        } else {
            Write-Ok "HKCU\Environment\Path no longer names the installation"
        }

        $provider = Get-ItemProperty -Path 'HKCU:\Environment' `
                        -Name 'BUCHAR_DIRECT_PROVIDER' -ErrorAction SilentlyContinue
        if ($null -ne $provider) {
            Write-Failure "BUCHAR_DIRECT_PROVIDER survives the uninstall"
        } else {
            Write-Ok "BUCHAR_DIRECT_PROVIDER is not set"
        }

        if (Test-Path -LiteralPath $group) {
            Write-Failure "the Start-menu group $group survives the uninstall"
        } else {
            Write-Ok "the Start-menu group is gone"
        }

        # Every ProgID gone, and every extension back to whoever owned it
        # before - nobody, on a clean machine.
        $wrong = @()
        foreach ($type in $FileTypes) {
            if (Test-Path -LiteralPath "HKCU:\Software\Classes\$($type.ProgId)") {
                $wrong += "$($type.ProgId) survives"
            }
            $claim = Get-ClassDefault $type.Extension
            $before = $claimsBefore[$type.Extension]
            if ($claim -ne $before) {
                $wrong += "$($type.Extension) names '$claim', not '$before' as before the install"
            }
        }
        if ($wrong.Count -gt 0) {
            Write-Failure ("the file types after the uninstall: " + ($wrong -join '; '))
        } else {
            Write-Ok "the file-type registrations are gone"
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
