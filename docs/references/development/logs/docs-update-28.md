<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-28 - a reference page for every Python script

**Commit:** `ccb29b69` (2026-10-01)

The repository has accumulated Python tooling across the harness, the
documentation pipeline, the runtime audits, the providers, packaging and the
build. Each script was documented, if at all, only by the phase that introduced
it, so knowing what to run after a given change meant reading phase logs. The
maintainer asked for one tabulated reference: location, purpose, commands and
switches, when to run, and whether running it is mandatory, recommended or
optional.

## What was built

`docs/references/development/python_tooling_reference.md`, linked from the
development `readme.md`. It has three parts:

- **Shared conventions.** The compiler-selection order of `bucle_locator.py`
  and the three ways a script treats `--build`. A script that passes `--build`
  to the locator outranks `BUCLE`. One that only sets `BUCLE_BUILD` is outranked
  by it. One with no switch needs `BUCLE_BUILD` whenever both trees are built.
  This part also lists every script that rewrites tracked files.
- **A situation index.** Each kind of change is mapped to the scripts it
  calls for, with the obligation that situation carries.
- **The catalogue.** The tables group the scripts by area. `tests/harness/test.py`
  has its own switch tables because a table cell cannot hold them, and the
  legacy shims and library modules are listed separately.

A fourth obligation level, **Automatic**, was added to the three the request
named. Without it, scripts that CMake or the agent hook run would have had to
be called either mandatory or optional, and both labels misdescribe them.

Every row was taken from the script's own argument parser and the documents
that cite it. Five read-only surveys gathered the rows, and the harness's
switch defaults were checked against `cli.py` and `scheduler.py` by hand.

## Findings not acted on

This phase writes documentation only, so the defects the survey found are
recorded here, not fixed.

- **All three formatter harnesses fail on the current tree.** On Stable,
  2026-10-01, `tests/buchar/fmt/run_fmt.py` passed 0 of 8, BUBAS 0 of 4 and
  PASCALLI 0 of 3. Every formatter source carries the licence banner that
  `OTHER/LICENCE-4` added, and no golden does. `MSVSC/TASKS-1` recorded the
  BUCHAR half. No `docs/todo.md` entry owns it.
- **`tests/bubas/harness/run_compile.py --write-golden` cannot work.** It
  forwards through `tests/harness/python/test.py`, which passes neither
  `--force` nor `--write-missing` on to `test.py update`. `test.py update`
  then refuses with exit code 2.
- **`tests/bubas/harness/update_golden.py` looks up `tests/bubas/cases/smoke/`**,
  a directory that does not exist. It still works only because the basename
  of the path is all that reaches `--case`.
- **`bucle_harness/legacy.py` has two functions with no caller**:
  `run_language_suite` and `run_diagnostics`.
- **`docs/editors/vscode.md` says `build_icons.py` produces each extension's
  `icon.png`.** It does not. Those are hand copies, which
  `check_buchar_syntax.py` compares with `graphics/web/`.
- **The git-refwrite hook is narrower than the policy.** It blocks only the
  Bash tool. Within Bash, `git add` and creating a branch without a flag pass
  it, though `AGENTS.md` reserves both for the maintainer. Agent safety
  configuration is not changed without an explicit request, so this is
  reported only.
- **Three docstrings describe callers that no longer exist.**
  `generate_phase_index.py` says the validator runs `--check`, but the
  validator imports the module instead. `shipped_docs.py` says configure runs
  `--list`, but `install_set.py` imports the module instead.
  `check_clean_machine.py` says libc++ and libunwind are not packaged, which
  predates the `-static` link.
- **The `.bud` fixture copies inside compile cases are unchecked.**
  `generate_bud_fixtures.py --check` compares only its own directory.
- **`common_entry_points.md` and `docs/languages/pascalli/overview/pipeline_overview.md`
  still list legacy shims** as entry points.

## Files changed

- `docs/references/development/python_tooling_reference.md` - new.
- `docs/references/development/readme.md` - one index entry.
- `docs/references/development/logs/docs-update-28.md` - this log.
- `docs/todo.md` - the phase entry was added at the start and removed at
  close, so the file is unchanged on balance.

## Generated files regenerated

`out/docs/phase_index.md`, which is untracked. No canonical language input
changed, so nothing was generated or submitted, and no build was required.

## Validated

| Check | Result |
| --- | --- |
| `python tests/docs/validate_agent_docs.py` | OK |
| `python tests/docs/check_license_headers.py` | OK, new files included (it reads untracked files too) |
| `git diff --check` | clean |
| Volatile-count pattern from `validation_commands.md` over the new page | no match |
| Host-path search over the new page | no match |
| Every `git ls-files '*.py'` path named on the page | all covered |
| `tests/<lang>/fmt/run_fmt.py`, Stable, for all three languages | run only to confirm the finding above; all three fail |

No compiler build and no language harness run. Nothing outside `docs/` was
touched.

## Remaining risk

- **The page is a snapshot of the scripts' interfaces.** A script that gains a
  switch will not update the page. The opening paragraph gives the
  `git ls-files` command that shows which scripts the page should cover, but
  nothing checks the switches.
- **Obligations are a reading of the documents, not a rule they state.** Where
  a document says "run it after" without saying "must", the page says
  *Recommended*. The maintainer may rank some of those higher.
- **Rows were gathered by delegated surveys.** The harness's switch defaults
  were checked against the source. The formatter finding was reproduced by a
  run, and the two BUBAS shim findings by reading the forwarding code. Most
  other rows were not individually re-read.

Deviation from specification: none. The phase had no specification file.
