<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS/5b - Number/string type switch refactor — complete

**Commit:** `08de7f01` (2026-05-22)

**What was built:**

Grammar and AST refactor that separates `$` from identifier tokens, introduces an explicit
type switch in the parser, and extends the string expression grammar to support the ZX
Spectrum slice/subscript operator. No new BIR lowering (deferred to BIR-6).

Key design decisions:

- `$` is now a standalone lexer token (`TK_DOLLAR`), auto-derived from grammar quoted literal
  `'$'`. Allows spaces between identifier and type suffix (`A $` = string variable).
- `<type_switch>` grammar rule: `'$'` → `StringTypeASTNode`, `empty` → `NumericTypeASTNode`.
  Every `<identifier>` unconditionally consumes a type switch and wires the TYPE child.
- `CHR '$'` / `STR '$'` — string-returning built-in functions (take number, return string).
- `VAL` / `CODE` — new numeric-returning built-in functions that take a string argument.
  `StringArgNumericFunctionASTNode` added to `bubas_arithmetics` batch.
- `StringSliceASTNode` added to `bubas_strings` batch with `STRING`, `FROM`, `TO_BOUND`
  children (each optional). Supports ZX Spectrum forms: `(n TO m)`, `(TO m)`, `(n TO)`,
  `(TO)`, `(n)`, `(n, m, ...)`.
- `IBubasVisitor::visitor_api.hpp` corrected from empty stub to full typed pure-virtual
  interface (31 node types). This was a latent defect — `override` in `DefaultBubasVisitor`
  had no base to override, silently making typed dispatch unreachable.
- Grammar machine constraint: only RA/RB/RC (3 registers). Multi-object actions in the
  slice sub-rules had to be split into two sequential action blocks to avoid a 4th register.
- `'TO'` keyword: must use lowercase `'to'` (matching existing `FOR ... TO ...` grammar)
  to avoid a `TK_TO` enum collision in the lexer generator.

**Files changed (canonical):**
- `languages/bubas/ast/bubas_ast.json` — TYPE child on IdentifierASTNode; 4 new nodes
- `languages/bubas/grammar/modules/bubas_arithmetics.bgsyn` — type_switch, identifier, VAL/CODE, <numeric_primary>
- `languages/bubas/grammar/modules/bubas_strings.bgsyn` — CHR/STR split, string_atom/primary/factor, slice sub-rules
- `languages/bubas/lowering/include/.../visitor_api.hpp` — full typed pure-virtual interface
- `languages/bubas/lowering/include/.../default_visitor.hpp` — 4 new no-op overrides
- `languages/bubas/lowering/include/.../bir_lowerer.hpp` — bubas_strings.hpp include; 4 new stubs
- `languages/bubas/lowering/src/bir_lowerer.cpp` — TYPE-child dispatch in visit(Identifier); 4 stub impls

**Generated files regenerated:** yes — AST, lexer, parser, init, tools
(submit: `ast`, `lexer`, `parser`, `init`, `tools`; `lowering` has no generated output)

**Validated:**
- `bucle gen --language bubas` clean
- `cmake --build out\build\clang-release-win -- -j 1` — 29 targets, all clean
- `run_parse.py` — 10/10 OK (goldens refreshed: all IdentifierASTNode gain TYPE child;
  CHR/STR names drop `$`)
- `run_compile.py` — t01–t06/t10 OK; t07/t08 pre-existing SKIP (no golden); t09 absent
  from compile (BIR-6 needed for string lowering)

**Remaining risk:**
- String lowering stubs (`StringSliceASTNode`, `StringArgNumericFunctionASTNode`) are
  no-ops emitting placeholder values; real lowering wired in BIR-6.
- `visit(IdentifierASTNode)` correctly reads TYPE child for `isString` flag, but the
  string variable load path (i8* vs f64) is still f64 — correct until BIR-6.
- `t09_string_ops.bas` remains absent from compile golden (intentional until BIR-6).

---
