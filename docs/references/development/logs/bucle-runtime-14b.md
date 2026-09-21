<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME-14B - --lto on the language cut CLIs

**Commit:** `7ceb653b` (2026-09-15)

`BUCLE/RUNTIME-14` added `--lto[=thin|full]` to `bucle compile` and `bucle run`
only. The cut CLIs already reached every piece of the LTO machinery through the
shared `run_compile` and `run_program` engines: pre-link bitcode, the LLD LTO
link, the JIT whole-program merge, and the rejections. They never set
`LtoMode`, so they could not request it. This phase adds the option to
`buchar`, `pascalli`, and `bubas` on both commands, with the fused CLI's
spelling, help text, bare-`--lto` default of `thin`, and `Unknown --lto`
diagnostic. The engine's rules are unchanged and apply as before: `--emit exe`
only, and never with the diagnostic regimes, which the cut CLIs do not expose.
The default inlinable runtime copies reached the cut CLIs already and needed no
change.

**Files changed**

- `languages/buchar/tools/buchar/commands/compile_command.cpp`, `run_command.cpp`
- `languages/pascalli/tools/pascalli/commands/compile_command.cpp`, `run_command.cpp`
- `languages/bubas/tools/bubas/commands/compile_command.cpp`, `run_command.cpp`
- `docs/cli/run.md`, `docs/cli/compile.md`, `docs/cli/pascalli.md`,
  `docs/cli/bubas.md`

**Generated files regenerated**

- BUCHAR, PASCALLI, and BUBAS Dev products before the first Dev build. No
  canonical language input changed.
- `docs/references/development/phase_index.md`.

**Validated**

- Dev and Stable LLVM-MinGW release builds, no warnings.
- On each tree, for each cut CLI, on a multi-module program (BUCHAR
  `t1054_module_single_segment_beside_source`, PASCALLI `uses_transitive`) or a
  single-file one (BUBAS `t04_for_next`): `compile --emit exe` and `run` under
  no flag, `--lto`, `--lto=thin`, and `--lto=full` match the case's expected
  stdout. `--lto` objects are bitcode and default objects are machine code.
  `--lto` with `--emit ll` and `--lto=bogus` on both commands exit 2 with the
  engine's and the parser's diagnostics. `--help` on both commands lists
  `--lto`. 51 of 51 checks on Dev and 51 of 51 on Stable.
- `tests/docs/validate_agent_docs.py` and `git diff --check`.

**Remaining risk**

- No harness lane runs a cut CLI's `compile` or `run`. The harness drives
  `bucle`, so this phase's coverage is the by-hand check above. The engine path
  behind it is the one `BUCLE/RUNTIME-14` validated corpus-wide.
- The six command files keep their `--lto` parsing duplicated, as they already
  duplicate every other option. Adding a mode means editing eight sites, the
two `bucle` commands included.
