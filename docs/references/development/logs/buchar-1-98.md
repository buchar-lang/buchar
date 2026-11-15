<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-98 - the BUCHAR compile harness's JIT lane: lost stdout and root litter

**Commit:** `c72379e5` (2026-11-15)

**Kind:** fix

**Features:** none

Two defects of `run buchar compile --execution jit` that the exe lane hides and
`diagnose` never reaches. Reproduced at `e83fbe201` on Stable: t1143, t1222 and t1232 failed every time, and one run left nine files
in the worktree root - `decay.html`, `decay.pdf`, `decay.svg`, `decay_log.svg`,
`decay_states.bud`, `metal_samples.csv`, `powers_table.csv`,
`run_settings.bud`, `sine_and_cosine.svg`.

## What changed

- **Lost stdout.** `bucle run` repeats what the compile printed ahead of the
  program's own output, on the same streams `--emit exe` uses: a `@log` or
  `@dimcheck` line on stdout, a `BUCHAR warning:` on stderr. `_run_mode` cut one
  leading stdout line for every line of the whole emitted log, so a case with a
  warning lost one real output line per warning. It now cuts only the
  compile's stdout, less its `wrote ` chrome. The three cases pass unchanged;
  no golden moved.
- **Root litter.** The JIT compiles and runs in one process from the
  compiler's directory, ROOT, so a program that writes a bare name writes it
  there; the exe lane runs `main.exe` in its own output directory and hides
  it. The ten running `rbe_17_*`/`rbe_18_*` cases now carry the existing
  `compile_cwd` marker (BUCLE/HARN-13), which moves both. They keep their bare
  names because they are rendered for readers. `rbe_17_ignored_status_bad` never
  runs and stays unmarked.
- **The marker had a hidden cost.** The last module root the compiler searches
  is `<cwd>/languages`, and a build tree stages no stdlib beside its
  executable, so ROOT is what lets every case import one. A moved case lost it:
  six of the ten stopped compiling with `module not found: io.text.format` /
  `io.plot`. None of the four previously marked cases imports the stdlib, which
  is why the cost had not shown. The adapter's new `languages_dir_args(moved)`
  passes `--languages-dir <repo>/languages` for a moved case only, which the
  deep collector already passes on every compile. An unmoved case is left
  alone, because a `module not found` golden prints the search list.
- **Corpus audits.** `harvest_runtime_abi.py` and `check_program_target.py`
  honour the marker, so they too would have read the six cases as "did not
  compile". Both now add `languages_dir_args` beside `compile_cwd()`.
- **Constraint.** *A corpus-wide audit must leave no artifact in the
  repository root* in `engineering_constraints.md` now names the run-time
  writer under the JIT as well as the compile-time one.

## Coverage

`test_jit_output_loses_only_the_compile_stdout_it_repeats` in the adapter
selftest drives `_run_mode` with a mocked compile that logs on stdout and warns
on stderr. It fails on the old rule, where the first output line is lost, and
passes on the new one.

## Validation

- Stable and Dev rebuilt (the Stable tree predated `BUCHAR/1-96`, which made
  seven range and short-circuit cases fail for that reason alone), with every
  language regenerated between them; no warnings, and no tracked file changed.
- `run buchar compile --strategy parity`: exe lane 1893 passed on Dev and on
  Stable; JIT lane 1882 passed and 11 exe-only skipped on Dev and on Stable.
  The baseline JIT run, on the stale Stable before the fix, failed the three
  named cases plus the seven the stale tree explains.
- After every run the root listing and `git status --ignored` matched the
  state before it.
- Adapter selftest: 8 passed.
- `check_program_target.py --language buchar` over the marked cases: 10 built.
  `harvest_runtime_abi.py --check-baseline`: the emitted ABI matches the
  baseline (616 symbols).

## Residue

`diagnose` still runs no JIT lane, so a defect visible only under
`--execution jit` stays unseen until someone runs that lane by hand. A new case
whose program writes a bare name must carry `compile_cwd`; nothing flags one
that does not.
