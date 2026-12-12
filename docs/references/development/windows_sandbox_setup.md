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

It stages two folders under `out/sandbox/gate/`, writes `gate.wsb`, launches
Sandbox, and waits. A window opens and drives itself. One session tests every
product in turn, in installer-name order (bglab, then BUCHAR), each installed,
used and uninstalled before the next begins. `--product buchar` or `--product bglab`
tests one alone. Expect, eventually, one line per product:

```
[ok] clean-machine lane, buchar: OK: 16 checks over the installed product - ...
[ok] clean-machine lane, bglab: OK: 13 checks over the installed product - ...
OK: 2 checks over the installed buchar, bglab
```

Each gate's own output is in `out/sandbox/gate/out/<product>.gate.log`.

The host lane is separate and opt-in, because it writes `HKCU\Environment` and
a Start-menu group on the real machine:

```powershell
python tests/packaging/check_sandbox_install.py --host-lane --onemkl
```

Installers must exist first. If `out/package/` has none:

```powershell
python src/scripts/windows/packaging/release.py --build dev --trust none
```

## Installing by hand in Sandbox

Use this to click through the installer yourself rather than run the gate.

**Starting Windows Sandbox from the Start menu gives you an empty machine with
no host folders in it.** You can't attach a folder once it is running. There
are two ways to get the installer in.

### Quick route - copy and paste

Clipboard redirection is on by default. In host Explorer, select
`out\package\<product>-<version>-win-x64-setup.exe` and press `Ctrl+C`. Click the
sandbox desktop and press `Ctrl+V`. This suits a one-off try. Nothing comes back
out except by pasting the other way.

### Repeatable route - `check_sandbox_install.py --manual`

A `.wsb` file is a Sandbox configuration, and opening it is what launches
Sandbox with host folders mapped. It must name those folders by absolute path,
so the checker generates it from the worktree you are in and opens it. From the
worktree root:

```powershell
python tests/packaging/check_sandbox_install.py --manual
python tests/packaging/check_sandbox_install.py --manual --offline  # as the gate runs: no network
```

It writes `out\sandbox\manual\manual.wsb`, which you can later double-click in
Explorer to open the same sandbox again. When the window opens, the sandbox
desktop has two folders:

| Sandbox desktop | Host folder | Access |
| --- | --- | --- |
| `package` | `out\package\` | read-only, holding every product's installer, so nothing in the sandbox can alter the build |
| `out` | `out\sandbox\manual\out\` | writable, for bringing logs and screenshots back |

The mapping is live. A rebuilt installer shows up in `package` without
restarting Sandbox.

`--offline` disables the network, which checks that nothing in the product
needs it. Leave it out if you want to download something into the sandbox, such
as VS Code.

Only one Windows Sandbox can run at a time. Close an open one, including one
left over from the gate, before launching another. Both routes refuse to
launch beside one that is already running, and name what they found.

### Inside the sandbox

Every installer is in `package` on the desktop. No administrator is needed for
either product. If SmartScreen blocks an unsigned development build, choose
**More info -> Run anyway**. To keep an installer's log, run it from
PowerShell instead:

```powershell
& "$HOME\Desktop\package\<product>-<version>-win-x64-setup.exe" /LOG="$HOME\Desktop\out\<product>-install.log"
```

A PATH change reaches only processes started after it, so open a **new**
PowerShell window after installing. The installed examples and starters are
reference copies that write their results beside themselves, so copy one before
running it.

#### BUCHAR

1. Double-click `buchar-<version>-win-x64-setup.exe`. The default install
   directory is `%LOCALAPPDATA%\Programs\Buchar`.
   - Tick **Add BUCHAR to my PATH** if you want to run `buchar` from any shell.
     The VS Code task is hidden, because the sandbox has no `code`.
   - **Show BUCHAR icons for .bu, .buex and .bud files** is ticked by default.
     With it, those files show the BUCHAR file icons in Explorer, and
     `buchar.exe` shows its own icon either way.
   - The finish page offers **Open the BUCHAR examples folder**, ticked by
     default. Afterwards, **Start -> BUCHAR** holds *BUCHAR examples* and
     *BUCHAR installation folder* beside the two documentation entries.
2. Follow the getting-started route, which is also the one the gate follows:

   ```powershell
   $prefix = "$env:LOCALAPPDATA\Programs\Buchar"
   & "$prefix\buchar.exe" examples $HOME\Desktop --only physics/05_orbital_period
   cd $HOME\Desktop\physics\05_orbital_period
   & "$prefix\buchar.exe" compile --emit exe --output-dir emit main.bu
   .\emit\main.exe
   ```

3. Open `$prefix\docs\index.html` in Edge to check the rendered documentation.
4. Uninstall from **Settings -> Apps**, or run `$prefix\unins000.exe`. Then
   check that `$prefix` is gone and that the PATH entry, the Start-menu group
   `BUCHAR` and the file types have been removed.

#### bglab

1. Double-click `bglab-<version>-win-x64-setup.exe`. The default install
   directory is `%LOCALAPPDATA%\Programs\BUCLE\bglab`.
   - Tick **Add bglab to my PATH** if you want to run `bglab` from any shell.
   - The finish page offers **Open the bglab starter grammars folder**.
     Afterwards, **Start -> bglab** holds *bglab starter grammars* and *bglab
     installation folder* beside the two documentation entries.
2. Parse a copied starter, as the gate does, and compare the tree with the one
   its `results\` records:

   ```powershell
   $prefix = "$env:LOCALAPPDATA\Programs\BUCLE\bglab"
   Copy-Item "$prefix\examples\bglab\01_arithmetic" $HOME\Desktop -Recurse
   cd $HOME\Desktop\01_arithmetic
   & "$prefix\bglab.exe" parse arithmetic.bg input.txt
   Get-Content results\arithmetic.parse.txt
   ```

3. Open `$prefix\docs\index.html` in Edge to check the rendered documentation.
4. Uninstall from **Settings -> Apps**, or run `$prefix\unins000.exe`. Then
   check that `$prefix` is gone, that no empty `BUCLE` folder is left above it,
   and that the PATH entry and the Start-menu group `bglab` have been removed.

**Closing the Sandbox window discards everything in it.** Anything you want to
keep has to be copied into `Desktop\out` first.

## What to expect, and what to worry about

**The first launch is slow** - several minutes - because Sandbox builds its
dynamic base image. Later launches are much faster. A slow first run is not a
hang.

**BUCHAR: 16 checks in Sandbox, 18 on the host; bglab: 13 in each.** The
BUCHAR difference is the oneMKL direct-solver step: a clean machine has no Intel SDK to stage from, so that
lane correctly reports a skip there.

**The `.wsb` is generated, not tracked**, because it names its mapped folders
by absolute host path and that path is the worktree it was generated in. On a
new machine it is simply regenerated. What is tracked is the two templates
inside `check_sandbox_install.py`, the gate's and `--manual`'s, and the scripts
under `src/scripts/windows/packaging/`: `sandbox_bootstrap.ps1` and one
`<product>_sandbox_gate.ps1` per product.

**The stage is under `out/sandbox/`, not `out/package/`.** A `.wsb` names this
worktree by absolute path, and `check_reproducible_paths.py` scans
`out/package/` for exactly that, so a stage there failed the scan after every
Sandbox run.

**Networking is disabled in the configuration**, deliberately: it also proves
nothing in the product reaches for the network.

## Traps this gate has already stepped in

**There is no Python inside Windows Sandbox.** That is why the assertions are
PowerShell (`buchar_sandbox_gate.ps1`) and only the front end is Python. A
clean-machine gate that first needs a runtime installed is not one.

**Windows Sandbox reports no exit status.** The client process exits when the
window closes, not when the work finishes, so the verdict travels as a file:
the bootstrap writes `out/sandbox/gate/out/result.txt` last, after every
`<product>.gate.log`, with one `<product> exit <code>` line per product. An
absent `result.txt` means the run did not finish, not that it failed, and a
product with no line in it never finished either.

**`Start-Transcript` does not capture a child process's stdout.** The gate runs
as a child `powershell`, so its output went to the sandbox console and
nowhere else - and the first run reported `exit 0` fifteen seconds after boot
with an empty transcript, which is indistinguishable from a gate that never
ran. Each gate's output is now tee'd to its own `<product>.gate.log`.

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

**A stale marker steers the next run**, so the checker rebuilds
`out/sandbox/gate/` before launching rather than clearing it after.

**A second sandbox never runs its bootstrap.** Windows Sandbox allows one
instance per host. A launch beside an open window shows "only one instance"
and nothing else happens, so the checker used to wait its full 1800 s for a
verdict that could not come. It now looks first, through `wsb list` and the
window processes, and fails at once.

**The window's process name depends on the Windows build.** Windows 11 23H2
and earlier draws the window as `WindowsSandboxClient.exe`. The Windows Sandbox
app that replaced it (0.8.107.0 on build 26300) draws it as
`WindowsSandboxRemoteSession.exe` behind `WindowsSandboxServer.exe`, and ships
`wsb.exe`, a command line that lists and stops instances. A `taskkill` of the
old name, whose result nobody read, left the window open after a passing run.
The checker now closes the sandbox with `wsb stop`, falls back to killing
either window process, and waits up to 60 s. A sandbox still running after
that fails the run, because the next run would refuse to start beside it.

**Neither gate opens the documentation in a browser unless the installation is
kept.** Both gates used to open `docs\index.html` and then uninstall, so a tab
that loaded later showed "File not found". The page now opens only with
`-KeepInstall`, the host lane's `--keep`, where it survives.

Relevant records: `docs/references/development/logs/buchar-install-3.md`,
`docs/references/development/install_image_pipeline.md`, and `DG-INSTALL-3-B`
in `docs/decisions/release.md`.
