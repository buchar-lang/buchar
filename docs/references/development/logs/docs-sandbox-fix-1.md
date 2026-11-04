<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/SANDBOX-FIX-1 - the Sandbox lane opens, closes and reports reliably

**Commit:** `980fa4cf` (2026-11-04)

A run of `tests/packaging/check_sandbox_install.py` on 2026-11-03 found four
faults. A sandbox left open made the next launch fail inside the window, and
the checker waited its full 1800 s. A passing run left its window open. Both
gates opened the documentation in a browser and then uninstalled it. The bglab
gate checked neither its `.vsix` nor its *Getting started* link. No gate and no
class.

## What changed

- **One sandbox at a time.** Before staging, the Sandbox lane looks for a
  running sandbox and fails at once if it finds one, naming the evidence. It
  looks before staging because the open sandbox maps the outbox that staging
  rebuilds. `--manual` runs the same check and exits 2. Two sources count as
  evidence: the ids `wsb list --raw` reports, and the window processes.
- **This Windows build's process names.** Build 26300 runs Windows Sandbox as
  an app, version 0.8.107.0. It draws the window as
  `WindowsSandboxRemoteSession.exe` behind `WindowsSandboxServer.exe`, and
  `System32\WindowsSandbox.exe` only hands the `.wsb` over. The old
  `taskkill /IM WindowsSandboxClient.exe` therefore closed nothing, and its
  result was discarded. The app also ships `wsb.exe`, which lists and stops
  instances by id. The checker now closes the sandbox with `wsb stop --id`,
  kills either window process for the in-box feature or a stop that did not
  take, and watches for up to 60 s. A sandbox still running after that is a
  `[FAIL]`, because the next run would refuse to start beside it. `--keep` says
  that the window was left open.
- **The documentation opens only where it survives.** Both gates now open
  `docs\index.html` only with `-KeepInstall`, the host lane's `--keep`. Before,
  the uninstall step removed the page while the browser was still starting.
- **The bglab gate catches up with BUCHAR's.** The layout check requires
  `docs\bglab\user\getting_started.html`, and the Start-menu check requires
  *Getting started with bglab*. A new step 6b reads `extension/package.json`
  out of the installed `.vsix` and asserts three things: a language claims
  `.bg`, a grammar is contributed for it, and `bglab.showParseTree` is
  contributed. That is what the guide promises. bglab now has 13 checks in each
  lane, up from 12.
- `docs/references/development/windows_sandbox_setup.md` gives the new counts
  and has three new entries under *Traps*.

## Validated

- `check_sandbox_install.py` (Sandbox lane, both products in one boot): BUCHAR
  16 checks OK, bglab 13 checks OK, `sandbox:   closed`, and `wsb list` empty
  afterwards.
- With that sandbox open, a second `--product bglab` run failed in 1.1 s, and
  `--manual --offline` exited 2. Both named the `wsb` id and
  `WindowsSandboxRemoteSession.exe`.
- `check_sandbox_install.py --product bglab --no-sandbox --host-lane`: 13
  checks OK, and no browser opened.
- Both gates parse with the PowerShell parser.

## Not measured

The in-box feature of Windows 11 23H2 and earlier, which has no `wsb`, was not
available. Its route rests on the process name the code always used.
