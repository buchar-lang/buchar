# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
#
# BUCHAR/INSTALL-3 S6 - what Windows Sandbox runs at logon.
#
# The .wsb the checker generates maps two folders onto the sandbox desktop:
# `in`, read-only, holding this script, every product's gate and one or more
# installers; and `out`, writable, which is the only channel back to the host.
# Windows Sandbox has no exit status - the client process exits when the VM
# window closes, not when the work inside finishes - so the verdict travels as
# a file:
#
#     out\<product>.gate.log   everything that product's gate printed
#     out\transcript.txt       this bootstrap's own session
#     out\result.txt           one line per product, `<product> exit <code>`,
#                              written last
#
# Written last, and by this script rather than by a gate, so that a sandbox
# that died mid-run leaves no result at all rather than a stale success. The
# host waits for that file and reads each code out of it.
#
# OTHER/OUT-LAYOUT-1: one boot tests every installer it is given, in turn. An
# installer is `<product>-<version>-win-x64-setup.exe`, and its gate is
# `<product>_sandbox_gate.ps1`, so a product needs no line here. Each gate
# installs, checks and uninstalls before the next begins, which also shows that
# one product's uninstall leaves nothing that disturbs the other.

$ErrorActionPreference = 'Continue'

$desktop = Join-Path $env:USERPROFILE 'Desktop'
$inbox = Join-Path $desktop 'in'
$outbox = Join-Path $desktop 'out'

New-Item -ItemType Directory -Force -Path $outbox | Out-Null
Start-Transcript -Path (Join-Path $outbox 'transcript.txt') -Force | Out-Null

$results = @()
try {
    $installers = @(Get-ChildItem -LiteralPath $inbox -Filter '*-setup.exe' |
                    Sort-Object Name)
    if ($installers.Count -eq 0) {
        Write-Host "error: no *-setup.exe in $inbox"
        $results += 'bootstrap exit 2'
    }
    foreach ($installer in $installers) {
        $product = ($installer.Name -split '-')[0]
        $gate = Join-Path $inbox "${product}_sandbox_gate.ps1"
        if (-not (Test-Path -LiteralPath $gate)) {
            Write-Host "error: $($installer.Name) has no gate; expected $gate"
            $results += "$product exit 2"
            continue
        }

        # Copied onto the sandbox's own disk first. The mapped folder is
        # read-only by design - the host's package directory must not be
        # writable from in here - and Inno's SetupLdr extracts beside itself
        # when it can, so running it from a read-only share is asking for a
        # failure that says nothing about the product.
        $local = Join-Path $env:TEMP $installer.Name
        Copy-Item -LiteralPath $installer.FullName -Destination $local -Force

        Write-Host "S6 clean-machine gate: $product"
        Write-Host "  host      : Windows Sandbox, $([Environment]::OSVersion.VersionString)"
        Write-Host "  installer : $($installer.Name)"
        Write-Host ''

        # Tee'd to a file in the outbox, and that is not belt-and-braces.
        # `Start-Transcript` records what reaches THIS session's host; the
        # gate runs in a child process, whose stdout goes straight to the
        # sandbox console and is never transcribed. The first run of this
        # gate returned `exit 0` with an empty transcript after fifteen
        # seconds, which is indistinguishable from a silent no-op - so each
        # gate's own output travels as its own file.
        #
        # `2>&1` folds the error stream in, Tee-Object writes it to disk and
        # passes it on to the host, so the window still shows the run live.
        & powershell -NoProfile -ExecutionPolicy Bypass `
            -File $gate `
            -Installer $local 2>&1 |
            Tee-Object -FilePath (Join-Path $outbox "$product.gate.log")
        $results += "$product exit $LASTEXITCODE"
        Write-Host ''
    }
} catch {
    Write-Host "error: the bootstrap itself failed: $($_.Exception.Message)"
    $results += 'bootstrap exit 2'
} finally {
    Stop-Transcript | Out-Null
    Set-Content -LiteralPath (Join-Path $outbox 'result.txt') `
                -Value $results -Encoding ASCII
}
