<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS/4 - Code generation, wiring, and build system — complete

**Commit:** `240e86a2` (2026-05-20)
**What was built:**

- `bucle gen --language bubas` run successfully; produced all lexer, parser, AST, init,
  and tools artifacts.
- Two grammar fixes discovered during gen: `SETA separator ';'` (assembler `;` collision →
  changed to `'semicolon'`/`'comma'`); `'FN'` vs `'fn'` enum collision → unified to `'fn'`.
- `bucle submit` run for all six available artifacts (ast, lexer, parser, init, init-scaffold,
  tools); lowering skipped (not yet generated).
- Canonical stub files written: `lowering/src/context.cpp`, `bir_lowerer.cpp`,
  `lowering_engine.cpp`, `lowering_engine.hpp`, `sem/src/passes.cpp`, `sem/include/.../passes.hpp`.
- `default_visitor.hpp` populated with no-op overrides for all 22 BUBAS AST node types.
- `CMakeLists.txt`: `bubas` added to `BUCLE_ENABLED_LANGS`; `bubas_init.cmake` included;
  `bucle_add_cut_cli("bubas")` added.
- `BUCLE_ENABLED_LANGS` cache updated via `-D` flag (cache CACHE variables require explicit
  override on first add).

**Validated:** release build clean; `run_sem.py` harness OK (no PASCALLI regressions);
`bubas lex/parse/compile --help` operational.

---
