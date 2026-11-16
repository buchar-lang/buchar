<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Tooling recall sheets - index

Short command sequences per process: PowerShell, Git and Python, each with a
one-line comment. The descriptive authority is
[Python Tooling by Situation](../python_tooling_at_situations.md), and for
sheet 11 [Building the installer from scratch](../installer_from_scratch.md),
and for sheets 12-13 the editor pages under `docs/editors/`; if a sheet
disagrees with them, they (and the contracts they cite) win. Every
Git command that writes refs or history is the maintainer's
([Git Pipeline](../git_pipeline.md)); an agent runs none of them.

Marks: `[M]` mandatory, `[R]` recommended, `[O]` optional, `[M if ...]` conditional.

Placeholders: a comment line `# <placeholder>: a | b | c` directly above a
command lists the values its placeholder takes there; pick one and replace the
whole `<...>`, angle brackets included.

| # | Sheet | Process | Who / where |
| --- | --- | --- | --- |
| 1 | [tooling_01_phase_start.md](tooling_01_phase_start.md) | fresh branch, phase start | maintainer creates branch; agent in its worktree |
| 2 | [tooling_02_phase_close.md](tooling_02_phase_close.md) | agent finished the phase | agent; then maintainer seals |
| 3 | [tooling_03_integration_merge.md](tooling_03_integration_merge.md) | merge phase into integration, promote | maintainer, integration worktree |
| 4 | [tooling_04_image_examples.md](tooling_04_image_examples.md) | examples -> installer image | phase worktree, then release worktree |
| 5 | [tooling_05_image_docs.md](tooling_05_image_docs.md) | documentation -> installer image | phase worktree, then release worktree |
| 6 | [tooling_06_web_examples.md](tooling_06_web_examples.md) | examples -> web export | phase worktree, then release worktree |
| 7 | [tooling_07_web_cross_language_benchmarks.md](tooling_07_web_cross_language_benchmarks.md) | cross-language benchmarks -> web export | reference machine, clean tree |
| 8 | [tooling_08_web_buchar_benchmarks.md](tooling_08_web_buchar_benchmarks.md) | linear_solve benchmark -> web export | reference machine, clean tree |
| 9 | [tooling_09_web_technology.md](tooling_09_web_technology.md) | `docs/technology/` -> web export | phase worktree, then release worktree |
| 10 | [tooling_10_web_other.md](tooling_10_web_other.md) | other pages, artwork, licences, release section -> web export | phase worktree, then release worktree |
| 11 | [tooling_11_installer_build.md](tooling_11_installer_build.md) | build the installer from scratch, export, site import, Sandbox test (the whole release; 4-10's and 12-13's publication halves are parts of it) | maintainer, clean release worktree |
| 12 | [tooling_12_image_editor_tools.md](tooling_12_image_editor_tools.md) | editor extensions and plug-ins: build, check -> installer image | phase worktree, then release worktree |
| 13 | [tooling_13_web_editor_tools.md](tooling_13_web_editor_tools.md) | editor extensions and plug-ins -> web export downloads | phase worktree, then release worktree |
| 14 | `tooling_14_code_signing.md`, **internal**: in `buchar-internal/docs/signing/`, not in this repository | the signing toolchain, the certificate on the token, the signed configure and cut; sheet 11 says where each part falls | maintainer, with the token |

Worktree placeholders - resolve each with `git worktree list`, never assume a
path:

| Placeholder | Worktree |
| --- | --- |
| `<canonical>` | the canonical checkout, on `main` |
| `<agent-worktree>` | the agent's phase worktree (Claude's or Codex's) |
| `<integration>` | the integration worktree, on `integration`; also the release worktree |

Every Python command runs from the root of the worktree named at the top of
its block (`Set-Location ...`).

Common placeholders: `<phase>` = `<agent>/<PART>/<CODE>`, `<lang>` =
`buchar|pascalli|bubas`, `<suite>` = `frontend|compile`, `<machine>` = the
benchmark record name already in `results/` (today `ultra5-238v`), `<buchar-lang>` = the site worktree.

`$v` = the release version, `<major>.<minor>.<release>`: major and minor are
hand-set in `project()`, the patch is the release number, so it moves on the
first commit of a new day (DG-INSTALL-9-A). Never type it; take it from the
configured tree after the configure the sheet runs (DG-INSTALL-9-B):

```powershell
$v = python src/scripts/windows/packaging/release.py --build stable --print-version  # e.g. 0.1.194
```
