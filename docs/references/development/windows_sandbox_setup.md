<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Enabling Windows Sandbox and running the clean-machine gate

**Written for a future agent session on a replacement machine.** Windows
Sandbox is what `BUCHAR/INSTALL-3` S6's first lane needs; without it that lane
reports a visible skip and the release has never been tested on a machine with
nothing installed.

Recorded 2026-09-29, after enabling it on the machine being decommissioned.

## What it is for

`tests/packaging/check_sandbox_install.py` has two lanes over one body of
assertions. The **host lane** installs to a throwaway prefix and proves the
installer works; it cannot prove the product needs nothing the machine does
not have, because the host has everything. The **Sandbox lane** is the only
one that can, and on the old machine it passed: 14 checks on a fresh image
with no Visual C++ redistributable, no LLVM, no Python and no BUCHAR.

## Step 1 - check the machine can run it

All of these must hold. Run as an ordinary user; none of it needs elevation.

```powershell
$p  = Get-CimInstance Win32_Processor | Select-Object -First 1
$cs = Get-CimInstance Win32_ComputerSystem
$os = Get-CimInstance Win32_OperatingSystem
'Edition      : ' + $os.Caption + ' build ' + $os.BuildNumber
'VT-x in UEFI : ' + $p.VirtualizationFirmwareEnabled
'SLAT         : ' + $p.SecondLevelAddressTranslationExtensions
'VMMonitor    : ' + $p.VMMonitorModeExtensions
'Hypervisor   : ' + $cs.HypervisorPresent
'RAM (GB)     : ' + [math]::Round($cs.TotalPhysicalMemory/1GB,1)
'Cores        : ' + $p.NumberOfCores
'C: free (GB) : ' + [math]::Round((New-Object System.IO.DriveInfo('C')).AvailableFreeSpace/1GB,1)
```

| Requirement | Needed | Old machine reported |
| --- | --- | --- |
| Edition | Pro or Enterprise, build >= 18305 | Windows 10 Pro, 19045 |
| VT-x enabled in firmware | `True` | `True` |
| SLAT | `True` | `True` |
| `VMMonitorModeExtensions` | `True` | `True` |
| RAM | 4 GB minimum | 15.9 GB |
| Cores | 2 minimum | 4 (8 logical) |
| Free space on `C:` | 1 GB minimum | see below |

**`HypervisorPresent: False` is not a problem before you start.** It only
means no hypervisor is running yet, which is what step 2 changes. What matters
is `VirtualizationFirmwareEnabled` - if that is `False`, enable virtualisation
in the UEFI firmware first, because no amount of Windows configuration will
substitute for it.

**Do not skip the disk row.** The old machine had **0.3 GB free on `C:`** when
this was first attempted, which blocks Sandbox outright and is below the point
where Windows itself behaves. The Sandbox base image is built from the host's
own OS files rather than copied, which is why the documented floor is only
1 GB - but budget several, plus the RAM the session takes.

**Do not query the feature with `Get-WindowsOptionalFeature` to decide whether
to proceed.** It needs an elevated session and fails with a COM exception
otherwise. Test for the file instead, which is what the checker does:

```powershell
Test-Path "$env:SystemRoot\System32\WindowsSandbox.exe"
```

## Step 2 - enable it

In an **administrator** PowerShell:

```powershell
Enable-WindowsOptionalFeature -Online -FeatureName Containers-DisposableClientVM -All
```

It will ask to restart. Restart.

Two costs worth knowing. This turns on the Windows hypervisor, which puts
Windows in a root partition and costs a few percent on host workloads - which
matters on a machine that builds LLVM. It can also conflict with older
VirtualBox or VMware installations. Both are reversible:

```powershell
Disable-WindowsOptionalFeature -Online -FeatureName Containers-DisposableClientVM
```

## Step 3 - verify

```powershell
'Sandbox binary : ' + (Test-Path "$env:SystemRoot\System32\WindowsSandbox.exe")
'Hypervisor     : ' + (Get-CimInstance Win32_ComputerSystem).HypervisorPresent
```

Both must now be `True`.

## Step 4 - run the gate

```powershell
python tests/packaging/check_sandbox_install.py
```

It stages two folders under `out/package/sandbox/`, writes a `.wsb`, launches
Sandbox, and waits. A window opens and drives itself. Expect, eventually:

```
[ok] clean-machine lane: OK: 16 checks over the installed product - the
     installer installs, compiles, runs, uninstalls and leaves no residue in
     Windows Sandbox
```

The host lane is separate and opt-in, because it writes `HKCU\Environment` and
a Start-menu group on the real machine:

```powershell
python tests/packaging/check_sandbox_install.py --host-lane --onemkl
```

An installer must exist first. If `out/package/` has none:

```powershell
cmake --build --preset build-llvm-mingw-release-dev
cd out/build/llvm-mingw-release-dev-win; cpack -G INNOSETUP
```

## Installing by hand in Sandbox

Use this to click through the installer yourself rather than run the gate.

**Starting Windows Sandbox from the Start menu gives you an empty machine with
no host folders in it.** You can't attach a folder once it is running. There
are two ways to get the installer in.

### Quick route - copy and paste

Clipboard redirection is on by default. In host Explorer, select
`out\package\buchar-<version>-win-x64-setup.exe` and press `Ctrl+C`. Click the
sandbox desktop and press `Ctrl+V`. This suits a one-off try. Nothing comes back
out except by pasting the other way.

### Repeatable route - a `.wsb` with a mapped folder

A `.wsb` file is a Sandbox configuration. **Opening the `.wsb` (by
double-clicking it or with `Start-Process`) is what launches Sandbox with the
folders mapped.** It must name host folders by absolute path, so generate it
from the worktree you are in. From the worktree root, in an ordinary
PowerShell:

```powershell
$root   = (Resolve-Path .).Path
$pkg    = Join-Path $root 'out\package'
$stage  = Join-Path $root 'local\sandbox'
$outbox = Join-Path $stage 'out'
New-Item -ItemType Directory -Force -Path $outbox | Out-Null
@"
<Configuration>
  <MemoryInMB>4096</MemoryInMB>
  <MappedFolders>
    <MappedFolder>
      <HostFolder>$pkg</HostFolder>
      <SandboxFolder>C:\Users\WDAGUtilityAccount\Desktop\package</SandboxFolder>
      <ReadOnly>true</ReadOnly>
    </MappedFolder>
    <MappedFolder>
      <HostFolder>$outbox</HostFolder>
      <SandboxFolder>C:\Users\WDAGUtilityAccount\Desktop\out</SandboxFolder>
      <ReadOnly>false</ReadOnly>
    </MappedFolder>
  </MappedFolders>
</Configuration>
"@ | Set-Content -Encoding UTF8 (Join-Path $stage 'buchar_manual.wsb')
Start-Process (Join-Path $stage 'buchar_manual.wsb')
```

The `.wsb` is under `local/`, which Git ignores. Once it exists, you can
double-click `local\sandbox\buchar_manual.wsb` in Explorer.

When the window opens, the sandbox desktop has two folders:

| Sandbox desktop | Host folder | Access |
| --- | --- | --- |
| `package` | `out\package\` | read-only, so nothing in the sandbox can alter the build |
| `out` | `local\sandbox\out\` | writable, for bringing logs and screenshots back |

The mapping is live. A rebuild of the installer on the host shows up in
`package` without restarting Sandbox.

To match the gate's offline conditions, add
`<Networking>Disable</Networking>` inside `<Configuration>`. That checks that
nothing in the product needs the network. Leave it out if you want to download
something into the sandbox, such as VS Code.

Only one Windows Sandbox can run at a time. Close an open one, including one
left over from the gate, before launching another.

### Inside the sandbox

1. Open `package` on the desktop and double-click
   `buchar-<version>-win-x64-setup.exe`. No administrator is needed. The
   default install directory is `%LOCALAPPDATA%\Programs\Buchar`.
   - If SmartScreen blocks an unsigned development build, choose
     **More info -> Run anyway**.
   - Tick **Add BUCHAR to my PATH** if you want to run `buchar` from any shell.
     The VS Code task is hidden, because the sandbox has no `code`.
   - **Show BUCHAR icons for .bu, .buex and .bud files** is ticked by default.
     With it, those files show the BUCHAR file icons in Explorer, and
     `buchar.exe` shows its own icon either way.
   - To keep the installer log, run it from PowerShell instead:
     `& "$HOME\Desktop\package\buchar-<version>-win-x64-setup.exe" /LOG="$HOME\Desktop\out\install.log"`
   - The finish page offers **Open the BUCHAR examples folder**, ticked by
     default. Afterwards, **Start -> BUCHAR** holds *BUCHAR examples* and
     *BUCHAR installation folder* beside the two documentation entries.
2. Open a **new** PowerShell window. A PATH change reaches only processes
   started after it. Then follow the getting-started route, which is also the
   one the gate follows. The installed examples are the reference copy, and an
   example writes its results beside itself, so copy one before compiling it:

   ```powershell
   $prefix = "$env:LOCALAPPDATA\Programs\Buchar"
   Copy-Item "$prefix\examples\buchar\physics\05_orbital_period" $HOME\Desktop -Recurse
   cd $HOME\Desktop\05_orbital_period
   & "$prefix\buchar.exe" compile --emit exe --output-dir emit main.bu
   .\emit\main.exe
   ```

3. Open `$prefix\docs\index.html` in Edge to check the rendered documentation.
4. Uninstall from **Settings -> Apps**, or run `$prefix\unins000.exe`. Then
   check that `$prefix` is gone and that the PATH entry and the Start-menu
   group `BUCHAR` have been removed.

**Closing the Sandbox window discards everything in it.** Anything you want to
keep has to be copied into `Desktop\out` first.

## What to expect, and what to worry about

**The first launch is slow** - several minutes - because Sandbox builds its
dynamic base image. Later launches are much faster. A slow first run is not a
hang.

**16 checks in Sandbox, 18 on the host.** The difference is the oneMKL
direct-solver step: a clean machine has no Intel SDK to stage from, so that
lane correctly reports a skip there.

**The `.wsb` is generated, not tracked**, because it names its mapped folders
by absolute host path and that path is the worktree it was generated in. On a
new machine it is simply regenerated. What is tracked is the template inside
`check_sandbox_install.py` and the two scripts under
`src/scripts/windows/packaging/`.

**Networking is disabled in the configuration**, deliberately: it also proves
nothing in the product reaches for the network.

## Traps this gate has already stepped in

**There is no Python inside Windows Sandbox.** That is why the assertions are
PowerShell (`sandbox_gate.ps1`) and only the front end is Python. A
clean-machine gate that first needs a runtime installed is not one.

**Windows Sandbox reports no exit status.** The client process exits when the
window closes, not when the work finishes, so the verdict travels as a file:
the bootstrap writes `out/package/sandbox/out/result.txt` last, after
`gate.log`. An absent `result.txt` means the run did not finish, not that it
failed.

**`Start-Transcript` does not capture a child process's stdout.** The gate runs
as a child `powershell`, so its output went to the sandbox console and
nowhere else - and the first run reported `exit 0` fifteen seconds after boot
with an empty transcript, which is indistinguishable from a gate that never
ran. The gate's output is now tee'd to its own `gate.log`.

**`Tee-Object` on Windows PowerShell 5.1 writes UTF-16LE** and takes no
`-Encoding`. Decoding it as UTF-8 does not raise - it yields text with a NUL
between every character, which still `splitlines()` and still compares unequal
to everything, so it fails much later as *no verdict in the log* while the log
plainly shows one. The reader sniffs the BOM.

**An exit code is not a verdict.** Because of the two above, `exit 0` is
accepted only when the log it came with carries the gate's own `OK:` or
`FAIL:` line. If you change the reporting path, keep that property: a silent
no-op and a clean run are the same observation unless something distinguishes
them.

**A stale marker steers the next run**, so the checker clears `result.txt`,
`gate.log` and `transcript.txt` before launching rather than after.

Relevant records: `docs/references/development/logs/buchar-install-3.md`,
`docs/references/development/install_image_pipeline.md`, and `DG-INSTALL-3-B`
in `docs/visions.md`.
