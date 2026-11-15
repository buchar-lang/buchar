# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Install each product, use it, uninstall it, and prove nothing is left (S6).

`BUCHAR/INSTALL-3` S6. `tests/packaging/check_install_image.py` audits the
*image* - the directory `cmake --install` stages. This audits the *product*:
the installer CPack's Inno Setup generator builds from that image, driven the
way a reader would drive it.

Two lanes, one body of assertions. The assertions themselves are in
`src/scripts/windows/packaging/buchar_sandbox_gate.ps1`, which is PowerShell because
the Sandbox image has no Python and a clean-machine gate that first needs a
runtime installed is not one.

**The Sandbox lane** is the gate the campaign owes, and the only one that can
answer the question S6 exists for: a machine with no Visual C++
redistributable, no LLVM and no BUCHAR. It maps two folders onto the sandbox
desktop - inputs read-only, one writable folder for the verdict - runs the
bootstrap at logon, and waits for `result.txt`. Windows Sandbox reports no
exit status of its own, so the verdict travels as a file the bootstrap writes
last. Only one sandbox runs per host, so the lane fails at once when one is
already open, and after the run it closes the sandbox and fails if the window
is still there.

**The host lane** (`--host-lane`) runs the same script against a throwaway
prefix under `local/tmp/`. It proves less, because the machine is not clean -
but it runs where Sandbox is not installed, and an installer nobody has ever
run is not a deliverable. It writes `HKCU\\Environment`, the file types under
`HKCU\\Software\\Classes` and a Start-menu group during the run and removes
all three again, which is why it is opt-in rather than the default.

**When Windows Sandbox is absent this reports a visible skip, not a pass and
not a failure.** A lane that cannot run is a skip; that is the repository's
verdict contract and this is exactly the case it is for. The feature is
`Containers-DisposableClientVM` and enabling it needs an administrator, which
is not something a test may do.

**Every product in one boot (OTHER/OUT-LAYOUT-1).** By default both installers
go into one sandbox and the bootstrap runs each product's gate in turn -
install, check, uninstall, then the next - so the slow first boot is paid once,
and a product's uninstall is shown to leave nothing that disturbs the other. A
gate is `<product>_sandbox_gate.ps1`. The host lane runs them in the same order.

**The bglab installer (CLI/BUCLE-LAB-5)** has a gate of its own,
`bglab_sandbox_gate.ps1`: install, the layout and nothing of BUCHAR's, the PATH
entry, a copied starter parsed to its recorded tree, every notice `bglab
licence` names, the documentation, the Start-menu group with its
getting-started link, the `.bg` contributions of the VS Code package, and an
uninstall that leaves nothing - the BUCLE folder above the installation
included.

**`--manual` opens a sandbox for a person instead of a gate.** It maps
`out/package/` read-only, which holds every product's installer, and a
writable outbox, runs nothing at logon, and leaves the network on unless
`--offline` is given. Everything either route writes is under `out/sandbox/`:
`gate/` for the lanes, `manual/` for a person.

Run:

    python tests/packaging/check_sandbox_install.py
    python tests/packaging/check_sandbox_install.py --host-lane
    ... --product bglab   one product only
    ... --product buchar --installer out/package/buchar-$v-win-x64-setup.exe
    ... --keep     leave the sandbox open, or the host installs in place
    ... --manual [--offline]   a sandbox to click through by hand
"""

from pathlib import Path
import argparse
import csv
import json
import os
import shutil
import subprocess
import sys
import time


ROOT = Path(__file__).resolve().parents[2]
PACKAGING = ROOT / "src" / "scripts" / "windows" / "packaging"
PRODUCTS = ("buchar", "bglab")
# Each product's gate; the bootstrap derives the same name from the installer's.
GATES = {product: PACKAGING / f"{product}_sandbox_gate.ps1"
         for product in PRODUCTS}
# The host lane's prefix under PROBE, shaped as each installer's default, and
# the tasks it selects.
HOST_PREFIX = {"buchar": ("Buchar",), "bglab": ("BUCLE", "bglab")}
HOST_TASKS = {"buchar": "addtopath,fileassoc", "bglab": "addtopath"}
BOOTSTRAP = PACKAGING / "sandbox_bootstrap.ps1"

# Everything this checker creates lives under one root, so a failed run is one
# directory to look at and one to remove. Not under out/package/: that folder
# holds packages, and a .wsb names this worktree by absolute path, which
# check_reproducible_paths.py rightly refuses there.
STAGE = ROOT / "out" / "sandbox"
GATE_STAGE = STAGE / "gate"
MANUAL_STAGE = STAGE / "manual"
PROBE = ROOT / "local" / "tmp" / "installer_probe"

# How long to wait for the sandbox to write its verdict. A wall clock rather
# than a number of polls: a poll budget is a time limit that silently shrinks
# as the machine gets faster, and this one has to cover an installer, a
# compile, a link and an uninstall on a cold virtual disk.
SANDBOX_TIMEOUT_SECONDS = 1800

# How long a closed sandbox may take to disappear from `wsb list` and the
# process table before it is reported as left open.
SANDBOX_CLOSE_SECONDS = 60

# Windows Sandbox has shipped in two shapes. The in-box feature of Windows 11
# 23H2 and earlier draws its window as WindowsSandboxClient.exe. The app that
# replaced it (0.8.107.0 on the development host, build 26300) draws it as
# WindowsSandboxRemoteSession.exe behind WindowsSandboxServer.exe, and
# System32\WindowsSandbox.exe only hands the .wsb over. Killing the first
# shape's names closes nothing in the second, which is how a passing run left
# its window open. Either window process means a sandbox is running.
SANDBOX_WINDOW_PROCESSES = ("WindowsSandboxRemoteSession.exe",
                            "WindowsSandboxClient.exe")
# Every process ending one may take, when `wsb stop` cannot.
SANDBOX_KILL_PROCESSES = SANDBOX_WINDOW_PROCESSES + ("WindowsSandbox.exe",)

WSB_TEMPLATE = """\
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->
<!-- Generated by tests/packaging/check_sandbox_install.py - do not edit.

     BUCHAR/INSTALL-3 S6. This file is generated rather than tracked because
     a .wsb names its mapped folders by ABSOLUTE host path, and the host path
     is the worktree it was generated in. What is tracked is this template and
     the two PowerShell scripts it points at. -->
<Configuration>
  <!-- Off, so that the run also answers a question nobody asked in words:
       nothing in the product reaches for the network. An installer that
       needed one would fail here rather than on a reader's air-gapped
       machine. -->
  <Networking>Disable</Networking>
  <!-- The clipboard and the printer are attack surface this run has no use
       for, and vGPU is off because the sandbox renders no graphics here. -->
  <ClipboardRedirection>Disable</ClipboardRedirection>
  <PrinterRedirection>Disable</PrinterRedirection>
  <vGPU>Disable</vGPU>
  <MemoryInMB>4096</MemoryInMB>
  <MappedFolders>
    <MappedFolder>
      <HostFolder>{inbox}</HostFolder>
      <SandboxFolder>C:\\Users\\WDAGUtilityAccount\\Desktop\\in</SandboxFolder>
      <ReadOnly>true</ReadOnly>
    </MappedFolder>
    <MappedFolder>
      <HostFolder>{outbox}</HostFolder>
      <SandboxFolder>C:\\Users\\WDAGUtilityAccount\\Desktop\\out</SandboxFolder>
      <ReadOnly>false</ReadOnly>
    </MappedFolder>
  </MappedFolders>
  <LogonCommand>
    <Command>powershell -NoProfile -ExecutionPolicy Bypass -File C:\\Users\\WDAGUtilityAccount\\Desktop\\in\\sandbox_bootstrap.ps1</Command>
  </LogonCommand>
</Configuration>
"""

MANUAL_WSB_TEMPLATE = """\
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->
<!-- Generated by tests/packaging/check_sandbox_install.py, its manual route -
     do not edit. No double hyphen may appear in an XML comment, so the flag
     is not spelt here. A sandbox for a person: every product's installer read-only in
     `package`, a writable `out` for logs and screenshots, nothing at logon.
     The mapping is live, so a rebuilt installer appears without a restart. -->
<Configuration>
{networking}  <MemoryInMB>4096</MemoryInMB>
  <MappedFolders>
    <MappedFolder>
      <HostFolder>{package}</HostFolder>
      <SandboxFolder>C:\\Users\\WDAGUtilityAccount\\Desktop\\package</SandboxFolder>
      <ReadOnly>true</ReadOnly>
    </MappedFolder>
    <MappedFolder>
      <HostFolder>{outbox}</HostFolder>
      <SandboxFolder>C:\\Users\\WDAGUtilityAccount\\Desktop\\out</SandboxFolder>
      <ReadOnly>false</ReadOnly>
    </MappedFolder>
  </MappedFolders>
</Configuration>
"""


def read_powershell_text(path: Path) -> str:
    """One of PowerShell's text files, whatever it decided to encode it as.

    Sniffed rather than assumed, because the two files this reads disagree:
    `Start-Transcript` writes UTF-8 with a BOM, and `Tee-Object` on Windows
    PowerShell 5.1 writes **UTF-16LE** and has no `-Encoding` parameter to say
    otherwise. Reading the second as UTF-8 does not fail - it yields text with
    a NUL between every character, which still `splitlines()` and still
    compares unequal to everything, so it fails later as "the gate printed no
    verdict" while the log on screen plainly shows one.
    """
    raw = path.read_bytes()
    if raw[:2] in (b"\xff\xfe", b"\xfe\xff"):
        return raw.decode("utf-16", errors="replace")
    if raw[:3] == b"\xef\xbb\xbf":
        return raw.decode("utf-8-sig", errors="replace")
    return raw.decode("utf-8", errors="replace")


def console_safe(text: str) -> str:
    """`text` with anything this console cannot encode replaced.

    A Windows console is a legacy code page - cp1250 on the development host -
    and `Start-Transcript` opens its file with a BOM. Printing the log
    verbatim therefore died on `﻿` before it printed a single line of
    the run, which is a checker losing the evidence it exists to deliver.
    """
    encoding = sys.stdout.encoding or "utf-8"
    return text.encode(encoding, "replace").decode(encoding, "replace")


class Report:
    def __init__(self) -> None:
        self.checks = 0
        self.failures: list[str] = []
        self.skips: list[str] = []

    def ok(self, message: str) -> None:
        self.checks += 1
        print(f"[ok] {message}")

    def fail(self, message: str) -> None:
        self.checks += 1
        self.failures.append(message)
        print(f"[FAIL] {message}")

    def skip(self, message: str) -> None:
        self.skips.append(message)
        print(f"[skip] {message}")


def version_key(installer: Path, product: str) -> tuple[int, ...]:
    """`<product>-<a>.<b>.<c>-win-x64-setup.exe` as `(a, b, c)`.

    Compared as numbers, because the patch is the release number
    (DG-INSTALL-9-A) and as text `0.1.99` sorts after `0.1.100`. A name that
    does not parse sorts first, so it is never taken for the newest.
    """
    middle = installer.name[len(product) + 1:].split("-", 1)[0]
    try:
        return tuple(int(field) for field in middle.split("."))
    except ValueError:
        return ()


def default_installer(product: str) -> Path | None:
    """The installer of the highest version under out/package/."""
    found = sorted((ROOT / "out" / "package").glob(f"{product}-*-setup.exe"),
                   key=lambda path: version_key(path, product))
    return found[-1] if found else None


def sandbox_executable() -> Path | None:
    """Windows Sandbox, or None when the optional feature is not enabled.

    Looked for by file rather than through `Get-WindowsOptionalFeature`, which
    needs an elevated session to answer - and a test that asks for elevation
    to decide whether it can run is worse than one that reports a skip.
    """
    root = Path(os.environ.get("SystemRoot", r"C:\Windows"))
    for name in ("WindowsSandbox.exe", "WindowsSandboxClient.exe"):
        candidate = root / "System32" / name
        if candidate.is_file():
            return candidate
    return None


# --- One sandbox at a time --------------------------------------------------
#
# Windows Sandbox runs one instance per host. A second launch shows "only one
# instance" inside the window and never runs the bootstrap, so a checker that
# does not look first waits its whole timeout for a verdict that cannot come.


def wsb_environments() -> list[str] | None:
    """The ids `wsb list` reports, or None where there is no `wsb`.

    `wsb` is the app's own command line, and the only interface that names a
    running sandbox rather than a process that may belong to one. The in-box
    feature has no such tool, so None sends the caller to the process table.
    """
    wsb = shutil.which("wsb")
    if wsb is None:
        return None
    done = subprocess.run([wsb, "list", "--raw"], capture_output=True)
    if done.returncode != 0:
        return None
    try:
        listing = json.loads(done.stdout.decode("utf-8", errors="replace"))
    except ValueError:
        return None
    ids = []
    for environment in listing.get("WindowsSandboxEnvironments", []):
        if isinstance(environment, dict):
            # The key's case is the tool's business, not this checker's.
            environment = next((value for key, value in environment.items()
                                if key.lower() == "id"), environment)
        ids.append(str(environment))
    return ids


def sandbox_processes() -> list[str]:
    """The window processes of a running sandbox, as `<name> (pid <n>)`."""
    done = subprocess.run(["tasklist", "/FO", "CSV", "/NH"],
                          capture_output=True)
    text = done.stdout.decode(sys.stdout.encoding or "utf-8",
                              errors="replace")
    wanted = {name.lower() for name in SANDBOX_WINDOW_PROCESSES}
    return [f"{row[0]} (pid {row[1]})"
            for row in csv.reader(text.splitlines())
            if len(row) > 1 and row[0].lower() in wanted]


def running_sandbox() -> list[str]:
    """Each piece of evidence that a sandbox is running; empty when none."""
    evidence = [f"wsb lists {sandbox_id}"
                for sandbox_id in wsb_environments() or []]
    return evidence + sandbox_processes()


def close_sandbox() -> list[str]:
    """End every running sandbox. Returns what is still running afterwards.

    The sandbox has no shutdown channel inside the gate, so it is closed from
    here. It is a disposable VM: closing it discards everything inside, which
    is the whole point. `wsb stop` first, because it stops the VM rather than
    the window that shows it; the process kill is for the in-box feature,
    which has no `wsb`, and for a stop that did not take.
    """
    for sandbox_id in wsb_environments() or []:
        subprocess.run([shutil.which("wsb") or "wsb", "stop", "--id",
                        sandbox_id], capture_output=True)
    if sandbox_processes():
        for name in SANDBOX_KILL_PROCESSES:
            subprocess.run(["taskkill", "/IM", name, "/F"],
                           capture_output=True)

    # Watched rather than trusted: neither command's exit status says whether
    # the window went away, and a window left open refuses the next run.
    deadline = time.monotonic() + SANDBOX_CLOSE_SECONDS
    while True:
        left = running_sandbox()
        if not left or time.monotonic() >= deadline:
            return left
        time.sleep(1.0)


# --- The host lane ----------------------------------------------------------


def run_gate(gate: Path, gate_arguments: list[str]) -> int:
    command = [
        "powershell", "-NoProfile", "-ExecutionPolicy", "Bypass",
        "-File", str(gate),
    ] + gate_arguments
    done = subprocess.run(command, cwd=str(ROOT))
    return done.returncode


def host_lane(report: Report, installer: Path, keep: bool,
              onemkl: bool, product: str) -> None:
    # Cleared first, and deliberately: a previous --keep run's prefix would
    # make the gate refuse before it started, and this root is scratch that
    # only this checker writes. The gate's own refusal protects the REAL
    # install location, which is a different thing and is never this.
    #
    # One root per product, so a second product's run never removes the first
    # one's --keep install, whose uninstaller is the only clean way back out of
    # the registry and PATH entries it made.
    probe = PROBE / product
    if probe.exists():
        shutil.rmtree(probe, ignore_errors=True)
    probe.mkdir(parents=True, exist_ok=True)

    prefix = probe.joinpath(*HOST_PREFIX[product])
    print(f"host lane: installing to {prefix}")
    if product == "buchar":
        print("           this writes HKCU\\Environment, the .bu/.buex/.bud file")
        print("           types and a Start-menu group, and asserts that the")
        print("           uninstall removes all three.")
    else:
        print("           this writes HKCU\\Environment and a Start-menu group,")
        print("           and asserts that the uninstall removes both.")
    print()

    arguments = [
        "-Installer", str(installer),
        "-Prefix", str(prefix),
        "-WorkDir", str(probe / "work"),
        "-LogDir", str(probe / "logs"),
        "-Tasks", HOST_TASKS[product],
    ]
    if keep:
        arguments.append("-KeepInstall")
    if onemkl and product == "buchar":
        # Several hundred megabytes of the developer's own Intel runtime are
        # copied into the probe prefix and removed again with it. Opt-in for
        # that reason, and because on a machine with no oneMKL the step is
        # hidden and the lane would assert nothing.
        arguments.append("-StageOneMkl")

    code = run_gate(GATES[product], arguments)
    if code == 0:
        report.ok(f"host lane: the {product} installer installs, works, "
                  f"uninstalls and leaves no residue")
    elif code == 2:
        report.fail("host lane: the gate could not start; see its output above")
    else:
        report.fail("host lane: the gate reported failing checks; see its "
                    "output above")


# --- The Sandbox lane -------------------------------------------------------


def stage_sandbox(installers: dict[str, Path]) -> tuple[Path, Path, Path]:
    """Lay out the two mapped folders and write the .wsb. Returns their paths."""
    inbox = GATE_STAGE / "in"
    outbox = GATE_STAGE / "out"
    if GATE_STAGE.exists():
        shutil.rmtree(GATE_STAGE, ignore_errors=True)
    inbox.mkdir(parents=True, exist_ok=True)
    outbox.mkdir(parents=True, exist_ok=True)

    for gate in GATES.values():
        shutil.copy2(gate, inbox / gate.name)
    shutil.copy2(BOOTSTRAP, inbox / BOOTSTRAP.name)
    for installer in installers.values():
        shutil.copy2(installer, inbox / installer.name)

    configuration = GATE_STAGE / "gate.wsb"
    configuration.write_text(
        WSB_TEMPLATE.format(inbox=inbox, outbox=outbox),
        encoding="utf-8", newline="\r\n")
    return configuration, inbox, outbox


def read_results(result: Path) -> dict[str, str]:
    """`result.txt` as {product: "exit <code>"}; `bootstrap` names a failure of
    the bootstrap itself."""
    results = {}
    for line in read_powershell_text(result).splitlines():
        name, _, rest = line.strip().partition(" ")
        if name:
            results[name] = rest
    return results


def sandbox_lane(report: Report, installers: dict[str, Path],
                 keep: bool) -> None:
    sandbox = sandbox_executable()
    if sandbox is None:
        report.skip(
            "Windows Sandbox is not installed on this host, so the "
            "clean-machine lane did not run. Enable the "
            "'Containers-DisposableClientVM' optional feature - which needs "
            "an administrator, and is therefore not something this checker "
            "may do - and run it again. --host-lane exercises the same "
            "assertions here meanwhile.")
        return

    # Before staging as well as before launching: the stage is rebuilt below,
    # and the open sandbox has that very outbox mapped.
    already = running_sandbox()
    if already:
        report.fail(
            f"a Windows Sandbox is already running ({'; '.join(already)}), "
            f"and only one may run at a time, so this lane did not start. "
            f"Close its window and run again.")
        return

    configuration, _inbox, outbox = stage_sandbox(installers)
    # The stage is rebuilt above, so no marker of an earlier run survives: a
    # stale result.txt would be indistinguishable from this run's, and it would
    # be read as a verdict about the installers now under test.
    result = outbox / "result.txt"
    transcript = outbox / "transcript.txt"

    print(f"sandbox:   {configuration}")
    print(f"products:  {', '.join(installers)}, in turn")
    print("waiting for the run to report; the sandbox window is the run.")
    subprocess.Popen([str(sandbox), str(configuration)])

    deadline = time.monotonic() + SANDBOX_TIMEOUT_SECONDS
    while time.monotonic() < deadline:
        if result.is_file():
            break
        time.sleep(2.0)

    if not result.is_file():
        if transcript.is_file():
            print()
            print(console_safe(read_powershell_text(transcript)))
        report.fail(
            f"the sandbox wrote no verdict within "
            f"{SANDBOX_TIMEOUT_SECONDS}s. The bootstrap writes result.txt "
            f"last, so an absent one means the run did not finish rather "
            f"than that it failed.")
    else:
        results = read_results(result)
        if "bootstrap" in results:
            report.fail(f"clean-machine lane: the bootstrap itself reported "
                        f"'{results['bootstrap']}'; the transcript is at "
                        f"{transcript}")
        for product in installers:
            judge_sandbox_product(report, product, results.get(product),
                                  outbox / f"{product}.gate.log")

    if keep:
        print("sandbox:   left open (--keep); close it before the next run, "
              "which refuses to start beside it")
        return
    left = close_sandbox()
    if left:
        report.fail(
            f"the sandbox is still open {SANDBOX_CLOSE_SECONDS}s after this "
            f"checker closed it ({'; '.join(left)}). The next run will refuse "
            f"to start until its window is closed by hand.")
    else:
        print("sandbox:   closed")


def judge_sandbox_product(report: Report, product: str, text: str | None,
                          gate_log: Path) -> None:
    """One product's verdict: its `result.txt` line and its own gate log."""
    # The gate's own output, not the bootstrap's transcript: a transcript
    # records what reached the bootstrap's host, and the gate is a child
    # process whose stdout never does.
    printed = read_powershell_text(gate_log) if gate_log.is_file() else ""
    if printed.strip():
        print()
        print(console_safe(printed))
    if text is None:
        report.fail(f"clean-machine lane: result.txt has no line for {product}, "
                    f"so its gate never finished")
        return
    # An exit code is not a verdict on its own, and this is not caution after
    # the fact: the first run of this lane reported `exit 0` with no gate
    # output at all, fifteen seconds after the sandbox booted. That is what a
    # silent no-op looks like, and it is what a real pass looks like too, so
    # the code is believed only when the log it came with carries the line the
    # gate prints when it finishes.
    verdict = next((line for line in printed.splitlines()
                    if line.startswith(("OK: ", "FAIL: "))), None)
    if text == "exit 0" and verdict is None:
        report.fail(
            f"clean-machine lane, {product}: the sandbox reported 'exit 0' but "
            f"its log carries no 'OK:' or 'FAIL:' line, so the gate did not "
            f"reach its own report. An exit code with no output is not a pass. "
            f"The log is above and at {gate_log}")
    elif text == "exit 0":
        report.ok(f"clean-machine lane, {product}: {verdict.strip()} - the "
                  f"installer installs, works, uninstalls and leaves no residue "
                  f"in Windows Sandbox")
    else:
        report.fail(f"clean-machine lane, {product}: the gate reported "
                    f"'{text}'; its log is above and at {gate_log}")


# --- The manual route -------------------------------------------------------


def manual_sandbox(offline: bool) -> int:
    """Write `out/sandbox/manual/manual.wsb` and open it for a person."""
    sandbox = sandbox_executable()
    package = ROOT / "out" / "package"
    if not any(package.glob("*-setup.exe")):
        print(f"error: {package} holds no installer; {NO_INSTALLER}",
              file=sys.stderr)
        return 2
    outbox = MANUAL_STAGE / "out"
    outbox.mkdir(parents=True, exist_ok=True)
    configuration = MANUAL_STAGE / "manual.wsb"
    networking = "  <Networking>Disable</Networking>\n" if offline else ""
    configuration.write_text(
        MANUAL_WSB_TEMPLATE.format(networking=networking, package=package,
                                   outbox=outbox),
        encoding="utf-8", newline="\r\n")
    print(f"sandbox:   {configuration}")
    print(f"package:   {package} (read-only, every product's installer)")
    print(f"out:       {outbox} (writable; closing the window discards the rest)")
    print(f"network:   {'off' if offline else 'on'}")
    if sandbox is None:
        print("error: Windows Sandbox is not installed on this host; enable "
              "'Containers-DisposableClientVM' and open the .wsb above",
              file=sys.stderr)
        return 2
    already = running_sandbox()
    if already:
        print(f"error: a Windows Sandbox is already running "
              f"({'; '.join(already)}); close its window first, since only "
              f"one may run at a time", file=sys.stderr)
        return 2
    subprocess.Popen([str(sandbox), str(configuration)])
    return 0


# --- Driver -----------------------------------------------------------------


NO_INSTALLER = ("cut a release first:\n"
                "    python src/scripts/windows/packaging/release.py "
                "--build dev --trust none")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--installer", type=Path,
                        help="the setup executable to test, with one "
                             "--product; defaults to the highest-version "
                             "out/package/<product>-*-setup.exe")
    parser.add_argument("--product", choices=PRODUCTS + ("all",),
                        default="all",
                        help="which product's installer and gate (default "
                             "all: every product, in one sandbox)")
    parser.add_argument("--manual", action="store_true",
                        help="open a sandbox to click through by hand, with "
                             "out/package/ mapped read-only, instead of "
                             "running a gate")
    parser.add_argument("--offline", action="store_true",
                        help="--manual only: disable the sandbox's network, "
                             "as the gate does")
    parser.add_argument("--host-lane", action="store_true",
                        help="also run the assertions on this host, against a "
                             "throwaway prefix under local/tmp/")
    parser.add_argument("--no-sandbox", action="store_true",
                        help="skip the Windows Sandbox lane entirely")
    parser.add_argument("--onemkl", action="store_true",
                        help="host lane only: also exercise the optional "
                             "direct-solver step against this machine's own "
                             "oneMKL installation")
    parser.add_argument("--keep", action="store_true",
                        help="leave the sandbox window open, and the host "
                             "lane's installation in place")
    args = parser.parse_args()

    if args.manual:
        return manual_sandbox(args.offline)
    if args.offline:
        parser.error("--offline applies to --manual; the gate is always "
                     "offline")
    products = PRODUCTS if args.product == "all" else (args.product,)
    if args.installer and len(products) > 1:
        parser.error("--installer names one product's installer; pass "
                     "--product buchar or --product bglab with it")

    installers = {}
    for product in products:
        installer = (args.installer.resolve() if args.installer
                     else default_installer(product))
        if installer is None or not installer.is_file():
            print(f"error: no {product} installer; {NO_INSTALLER}",
                  file=sys.stderr)
            return 2
        installers[product] = installer

    if not all(gate.is_file() for gate in GATES.values()) \
            or not BOOTSTRAP.is_file():
        print(f"error: the gate scripts are missing under {PACKAGING}",
              file=sys.stderr)
        return 2

    for installer in installers.values():
        print(f"installer: {installer} "
              f"({installer.stat().st_size / (1 << 20):,.1f} MiB)")
    print()

    report = Report()
    if args.no_sandbox:
        report.skip("the Windows Sandbox lane: --no-sandbox was given")
    else:
        sandbox_lane(report, installers, args.keep)
    if args.host_lane:
        for product, installer in installers.items():
            print()
            host_lane(report, installer, args.keep, args.onemkl, product)

    print()
    for message in report.skips:
        print(f"SKIP: {message}")
    if report.failures:
        print(f"\nFAIL: {len(report.failures)} of {report.checks} checks")
        for message in report.failures:
            print("  - " + message)
        return 1
    if report.checks == 0:
        # Neither lane ran. Reported as a skip rather than as a pass: "nothing
        # failed" and "the product was tested" are different statements, and
        # a release must not be able to read the first as the second.
        print("SKIP: no lane ran, so nothing about the installer was tested")
        return 0
    print(f"OK: {report.checks} checks over the installed "
          f"{', '.join(installers)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
