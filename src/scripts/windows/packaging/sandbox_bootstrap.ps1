# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
#
# BUCHAR/INSTALL-3 S6 - what Windows Sandbox runs at logon.
#
# The .wsb the checker generates maps two folders onto the sandbox desktop:
# `in`, read-only, holding this script, the gate and the installer; and `out`,
# writable, which is the only channel back to the host. Windows Sandbox has no
# exit status - the client process exits when the VM window closes, not when
# the work inside finishes - so the verdict travels as a file:
#
#     out\gate.log         everything the gate printed
#     out\transcript.txt   this bootstrap's own session
#     out\result.txt       one line, `exit <code>`, written last
#
# Written last, and by this script rather than by the gate, so that a sandbox
# that died mid-run leaves no result at all rather than a stale success. The
# host waits for that file and reads the code out of it.

$ErrorActionPreference = 'Continue'

$desktop = Join-Path $env:USERPROFILE 'Desktop'
$inbox = Join-Path $desktop 'in'
$outbox = Join-Path $desktop 'out'

New-Item -ItemType Directory -Force -Path $outbox | Out-Null
Start-Transcript -Path (Join-Path $outbox 'transcript.txt') -Force | Out-Null

$code = 2
try {
    $installer = @(Get-ChildItem -LiteralPath $inbox -Filter '*-setup.exe')
    if ($installer.Count -ne 1) {
        Write-Host "error: expected exactly one *-setup.exe in $inbox, found $($installer.Count)"
    } else {
        # Copied onto the sandbox's own disk first. The mapped folder is
        # read-only by design - the host's package directory must not be
        # writable from in here - and Inno's SetupLdr extracts beside itself
        # when it can, so running it from a read-only share is asking for a
        # failure that says nothing about the product.
        $local = Join-Path $env:TEMP $installer[0].Name
        Copy-Item -LiteralPath $installer[0].FullName -Destination $local -Force

        # CLI/BUCLE-LAB-5: the bulab installer has a gate of its own, chosen
        # by the file name CPack gives each product's installer.
        $gate = 'sandbox_gate.ps1'
        if ($installer[0].Name -like 'bulab-*') { $gate = 'bulab_sandbox_gate.ps1' }

        Write-Host "S6 clean-machine gate ($gate)"
        Write-Host "  host      : Windows Sandbox, $([Environment]::OSVersion.VersionString)"
        Write-Host "  installer : $($installer[0].Name)"
        Write-Host ''

        # Tee'd to a file in the outbox, and that is not belt-and-braces.
        # `Start-Transcript` records what reaches THIS session's host; the
        # gate runs in a child process, whose stdout goes straight to the
        # sandbox console and is never transcribed. The first run of this
        # gate returned `exit 0` with an empty transcript after fifteen
        # seconds, which is indistinguishable from a silent no-op - so the
        # gate's own output now travels as its own file.
        #
        # `2>&1` folds the error stream in, Tee-Object writes it to disk and
        # passes it on to the host, so the window still shows the run live.
        & powershell -NoProfile -ExecutionPolicy Bypass `
            -File (Join-Path $inbox $gate) `
            -Installer $local 2>&1 |
            Tee-Object -FilePath (Join-Path $outbox 'gate.log')
        $code = $LASTEXITCODE
    }
} catch {
    Write-Host "error: the bootstrap itself failed: $($_.Exception.Message)"
    $code = 2
} finally {
    Stop-Transcript | Out-Null
    Set-Content -LiteralPath (Join-Path $outbox 'result.txt') `
                -Value "exit $code" -Encoding ASCII
}
