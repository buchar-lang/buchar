<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# B4 — Newline-significant lexer mode and BGSYN `nl` keyword — complete

**What was built:**

- `LexerSpec::emitNewline` flag (default `false`). When `true`, `'\n'` is no longer
  consumed as whitespace; it is emitted as `TK_NEWLINE` / `TokenKind::NewLine`.
- `LexerEngine::nextSymbol()`: two `skipHorizontalSpace()` call sites replaced with
  inline space/tab-only loops guarded by `spec_.emitNewline`; a `TK_NEWLINE` emission
  check inserted immediately after the first skip, before any other scanning step.
- `lexer_specs_print.cpp`: `emitNewline` row added to the summary table.
- `syntax_specs.hpp` / `syntax_specs.cpp`: `TK_NEWLINE_KW` enum value; `"nl"` terminal
  registered in the BGSYN meta-lexer spec.
- `syntax_parser.cpp`: `isFactorStart()`, `FactorNode()` `else if` branch (creates a
  real `TK_NEWLINE` terminal node, not epsilon), both `joinExpected()` error call sites,
  and `prettyExpectedToken()` all updated for `TK_NEWLINE_KW`.
- `code_parser.hpp` / `code_parser.cpp`: `SpecPresets::emitNewline` propagated to
  `LexerSpec` in `buildSpecFromCatalog()`; `TK_NEWLINE` case added to `describeExpected()`.

**Validated:** clean release build (76/76 targets); `run_sem.py` harness: OK.
PASCALLI is unaffected — `emitNewline` defaults to `false`; `nl` is only active when
used in a grammar file.

---
