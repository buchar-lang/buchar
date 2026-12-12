<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# CLI/HELP-FIX-1 - every driver answers `--help`; the cut CLIs take `-I`

**Commit:** `996c87b6` (2026-11-14)

**Kind:** fix

**Features:** none

Two defects in the drivers. `bucle --help`, `buchar --help`, `pascalli --help`
and `bubas --help` printed `Unknown command: --help` above the usage and exited
2, although `docs/cli/readme.md` recommends `bucle --help`. And the cut CLIs'
`compile` and `run` had no `-I`/`--module-path`, which DG-7-4-B names the first
module root, so a downstream build needed a `BUCLE_MODULE_PATH` prefix;
`docs/cli/run.md` said `buchar run` accepted it and `docs/cli/buchar.md` said it
did not. No gate.

## What changed

| Piece | Where |
| --- | --- |
| `--help` and `-h` print the usage on standard output and exit 0, as `bglab` does; the usage function takes its stream, so the bare screen and the unknown-command refusal stay on standard error | `src/tools/bucle/cli/main.cpp`, `src/gen/templates/tools/main.tpl` |
| `-I, --module-path` on `compile` and `run`, the fused CLI's option text, filling `module_paths` | `src/gen/templates/tools/compile_command_impl.tpl`, `src/gen/templates/tools/run_command_impl.tpl` |

The bare invocation keeps its banner on standard error and exit 0
(CLI/BANNER-1). Only BUCHAR consults module roots: PASCALLI's `uses` looks
beside the source, and BUBAS imports nothing, so on those two CLIs `-I` is
accepted and inert - exactly as `bucle --language pascalli -I` already was. The
cut CLIs build from the submitted `languages/<lang>/tools/` tree in both
presets, so the change reaches them only after `submit`.

## Coverage

- `tests/harness/check_driver_usage.py` (new) runs `bucle`, `buchar`,
  `pascalli`, `bubas` and `bglab` from one tree: `--help` and `-h` on standard
  output with exit 0 and an empty standard error; the bare screen on standard
  error with exit 0 and an empty standard output; an unknown command refused
  on standard error with exit 2; and each compile driver's `compile --help`
  and `run --help` listing `-I, --module-path`. A driver the tree lacks is a
  visible SKIP.
- `tests/buchar/check_module_path.py` gains a cut-CLI lane: a module found
  through `buchar compile --emit exe -I`, through `buchar run -I`, and through
  `buchar run --module-path`, run from a directory with no standard library.
- Negative control: before the submit, the Stable tree held the fixed `bucle`
  and the old cut CLIs. The new checker failed exactly 12 checks there - the
  three cut CLIs' `--help`, `-h`, `compile --help` and `run --help` - and the
  module-path checker failed exactly the three new lanes on Dev.

No harness case was added: the language harness drives `bucle` with source
files and never a cut CLI or a bare flag, so neither defect is visible to it.

## Files changed

- **Core:** `src/tools/bucle/cli/main.cpp`;
  `src/gen/templates/tools/main.tpl`, `compile_command_impl.tpl`,
  `run_command_impl.tpl`.
- **Language (submitted):** `languages/<lang>/tools/<lang>/cli/main.cpp`,
  `commands/compile_command.cpp` and `commands/run_command.cpp` for BUCHAR,
  PASCALLI and BUBAS.
- **Tests:** `tests/harness/check_driver_usage.py` (new),
  `tests/buchar/check_module_path.py`.
- **Documentation:** `docs/cli/buchar.md`, `docs/cli/run.md`,
  `docs/cli/pascalli.md`, `docs/cli/bubas.md`;
  `docs/authoring/for-ai/AGENTS.md`, which said the command line does not take
  `-I`, and the page that embeds it,
  `docs/languages/buchar/user/using_an_ai_agent.md`;
  `docs/references/development/python_tooling_reference.md`; `docs/todo.md`
  loses this phase and its empty `CLI` heading; this log.

## Generated files regenerated

Both trees predated the current `integration` commit, so Stable was built
first, then `bucle gen` ran for BUCHAR, PASCALLI and BUBAS with the Stable
`bucle`, then Dev was built. `bucle submit --what tools` promoted 12 records
per language; exactly the nine predicted files changed, the rest were
byte-identical. `render_snippet_docs.py` rewrote only
`using_an_ai_agent.md`.

## Validated

- Dev and Stable built with no warnings, before and after the submit.
- `check_driver_usage.py`, Dev and Stable: 28 checks, 0 failures, 0 skips.
- `check_module_path.py`, Dev and Stable: 20 lanes, 0 failures.
- `test.py idempotence --build dev` for BUCHAR, PASCALLI and BUBAS: OK.
- `test.py run buchar compile --strategy parity --filter t1052`: 1 passed.
- `validate_agent_docs.py`, `render_snippet_docs.py --check`,
  `check_license_headers.py`, `check_doc_closure.py`,
  `check_shipped_commands.py`, `git diff --check`: clean.
- `scan_doc_constructs.py` fails on the raw `<grammar>` in
  `docs/howto/learn_grammars_with_bglab.md:662`, which this phase does not
  touch; `DOCS/WEB-17` recorded the same failure.

## Remaining risk

- The full six-suite parity run was not repeated: the change touches only
  argument handling the harness never reaches (`argv[1]` of `--help`/`-h`, and
  options of the cut CLIs, which the harness does not run).
- `-I` on `pascalli` and `bubas` is accepted and has no effect; the pages say
  so. Giving PASCALLI units a search path would be its own phase.
