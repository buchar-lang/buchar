<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L3 partial: P3-1 (grammar + AST nodes)

Six new AST node types added to `languages/pascalli/ast/pascalli_ast.json`:

- `PointerTypeASTNode` (ELEMENT_TYPE) — `pascalli_types` batch
- `DereferenceASTNode` (POINTER, role scalar) — `pascalli_values` batch
- `AddressOfASTNode` (VARIABLE) — `pascalli_values` batch
- `NilLiteralASTNode` — `pascalli_values` batch
- `NewStmtASTNode` (POINTER_VAR) — `pascalli_statements` batch
- `DisposeStmtASTNode` (POINTER_VAR) — `pascalli_statements` batch

Grammar changes across three modules:

`pascalli_types.bgsyn` — `'^' <type_specification>` inline rule added as the first
alternative in `<type_specification>`; recursive so `^^T` (pointer-to-pointer) works.

`pascalli_arithmetics.bgsyn` — `'^'` postfix dereference added in
`<after_ident_operand_forking>` (before `empty`); `'@' <identifier>` address-of and
`'nil'` literal added as leading alternatives in `<operand>`. `nil`, `@` are now
reserved keywords in the generated lexer.

`pascalli_statements.bgsyn` — `'^' ':=' <rvalue>` deref-assignment LHS added in
`<after_ident_statement_forking>`; `<new_statement>` and `<dispose_statement>` rules
added at the end of the file; both wired as alternatives in `<statement>`. `new` and
`dispose` are now reserved keywords.

Regenerated and submitted: lexer, parser, AST (all batches). `cmake --build` clean.
Parse smoke tests confirm correct AST shape for `var p: ^integer`, `new(p)`, `p^ := 42`,
`x := p^`, `dispose(p)`, `x := @x`, `p := nil`, `p = nil`.

Validated: `run_sem.py` → OK (44 tests, no regressions).

---
