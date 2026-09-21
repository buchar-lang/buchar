<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR-0 — Grammar, AST contract, and project wiring (commit pending)

**Goal:** Replace the arithmetic-expression prototype in `languages/buchar/` with the
full BUCHAR grammar and AST defined by the language contract, wire the generator, and
validate that `bucle lex` and `bucle parse` run cleanly on the Section 12 reference
program.

**What was built:**

- `languages/buchar/grammar/buchar.bgsyn`: Top-level `<program_body>` / `<start>`.
  No trailing `.` required; program is a sequence of top-level declarations.
- `languages/buchar/grammar/modules/` (6 new files):
  `buchar_dimensions.bgsyn` — dimension expressions (`*`, `/`, `^`);
  `buchar_types.bgsyn` — all primitive types + `quantity[dim_expr]`;
  `buchar_expressions.bgsyn` — 6-level precedence expression grammar, function calls,
  argument lists;
  `buchar_symbolic.bgsyn` — all 13 `@`-operator forms (`@d`, `@simplify`, `@eval`,
  `@int`, `@substitute`, `@series`, `@text`, `@latex`, `@units`, `@dimension`,
  `@expand`, `@factor`, `@canonical`);
  `buchar_declarations.bgsyn` — `uses`, `basedim`, `dim`, `let`/`var`/`def` with
  correct `$`-capture timing (`<ident>` subrule + `NAME: child` pattern);
  `buchar_statements.bgsyn` — control flow stubs for BUCHAR-1.
- `languages/buchar/ast/buchar_ast.json`: 8 batches, 45 AST nodes:
  `buchar_program`, `buchar_literals`, `buchar_expressions`, `buchar_types`,
  `buchar_dimensions`, `buchar_declarations`, `buchar_symbolic`, `buchar_statements`.
- `languages/buchar/manifest.json`: Added `ast` section (`buchar_ast.json`);
  changed line-comment delimiter from `//` to `#`; added `ast` to submit artifacts.
- Deleted arithmetic prototype: `grammar/modules/arithmetics.bgsyn`,
  `ast/src/buchar_arithmetic.cpp`, `ast/include/.../buchar_arithmetic.hpp`.
- `bucle gen --language buchar` + `bucle submit --language buchar --what all`:
  generated lexer (92 token IDs including `@d`, `@simplify` as single terminals),
  parser (7 rule TUs), AST (8 batch pairs + `accept_hook.hpp` + `visitor_api.hpp`).
- `local/playground/ref_prog.bu`: reference program from contract Section 12.

**Key design decisions documented:**

- `@operator` as single non-keyword terminals via `tryTerminal()` maximal munch.
- `$` resolver timing: action blocks must immediately follow `$` before any further
  terminal is consumed; `<ident>` subrule + `NAME: child` is the correct pattern for
  declaration names that must survive a fork.
- 3-register limit identified; addressed by the BGSYN RD extension (below).

**Also in this commit:**

- `src/compiler/frontend/ast/ast_assembler_compiler.cpp`: Guards for `SETD`,
  `SETNODED`, `POPTOKEND` extended to include `'D'`; LOGREG mask gains `RD=8`.
- `src/gen/emit_parser_rules.cpp`: `reg_name()` gained `Reg::RD` case — the missing
  case silently mapped `Reg::RD → "RA"` in all generated parser rule TUs.
- `languages/*/grammar/modules/*.bgsyn` (17 files across BUCHAR/BUBAS/PASCALLI):
  Converted linked-list append loops from the "head stays on stack" 3-register
  workaround to the explicit 4-register form (`POP RC` / `CREATE RD` /
  `PUSH RC; PUSH RD`). `buchar_expressions.bgsyn` `<arg_list_body>`: DUP removed;
  finalize simplified to single POP (head was already wired to `ARGS`, no tracking needed).
- Regenerated and resubmitted parser rule TUs for BUCHAR, BUBAS, and PASCALLI.

**Validated:**

- Release build clean (all targets).
- `bucle lex local/playground/ref_prog.bu` → all tokens correct; `@d` id=2035,
  `@simplify` id=2037 emitted as single terminals.
- `bucle parse local/playground/ref_prog.bu` → correct full AST: `energy`, `force`,
  `kappa` as `LetSymbolicDeclASTNode`; `SymDiffASTNode(var_name=x, order=2)`;
  `SymSimplifyASTNode`; `VarValueDeclASTNode` with `CallASTNode` values.
- `python tests/harness/python/run_sem.py` → OK (no regressions).

---
