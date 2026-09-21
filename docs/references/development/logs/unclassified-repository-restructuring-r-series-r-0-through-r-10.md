<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Repository restructuring — R-series (R-0 through R-10)

Restructured the directory layout to reflect compiler pipeline layers. Ten phases
executed sequentially; each phase ended with a clean release build and
`run_sem.py` passing.

Decisions locked in:

- Framework pipeline under `src/compiler/` (frontend, sem, bir, dyn-lower,
  lowering, backend).
- Code-gen tooling at `src/gen/`.
- Dynamic lowering interpreter named `dyn-lower`.
- Language-internal structure stays flat (lexer, parser, ast, sem, lowering).
- Test cases consolidated under `tests/<lang>/`; examples extracted to
  top-level `examples/<lang>/`.
- `src/passes/` landed as `src/compiler/sem/passes/` (subdirectory).
- `src/cli/` retained at its current location (no phase assigned).

Public header namespace: all framework headers now live under
`include/bucle/compiler/<layer>/`. Generator string literals updated so
`bucle gen` emits the new paths into generated output.

`CLAUDE.md` repository map updated; `src/core/` removed (empty after R-9).

---
