<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-8 - `expr` is a declaration keyword

**Commit:** `96cec19e` (2026-08-01)

`let` declared two unrelated things — an immutable value and a symbolic
expression — and which one it was depended on a `(` several tokens later. Each
declaration keyword now names exactly one kind, and a declaration's first token
says which:

```buchar
let  L0: meter = 5.;        # an immutable value
expr dl(l)     = l - L0;    # a symbolic expression
var  dln: meter = dl(L);    # mutable storage
```

The `expr` and `expression[D]` *type* surfaces went with it. After 1-6 removed
result and formal annotations, nothing in the language could write either one —
they were deleted, not deprecated. `TypeKind::Expression` and
`TypeKind::SymbolicExpr` are untouched: they are how semantics carries a
declaration and its formals, not a surface a program may name.

Also decided at scheduling and done here: the AST node is renamed
`ExpressionDeclASTNode`, and its `RESULT_TYPE` child — vestigial since 1-6 — is
removed.

## The branch moved; the assembler actions did not

`<expr_decl>` is `<def_decl>`'s shape (`'keyword' <ident>` then the parenthesised
list) carrying the three action blocks the rule had inside `<let_decl_fork>`,
unchanged. That is what kept the emitted AST identical apart from the node name,
and it is why no `expected.stdout.txt` moved.

## Two things the plan did not predict

**The old spelling silently changed meaning.** With the symbolic branch gone,
nothing in `<let_decl_fork>` starts with `(`, so `let f(x) = x + 1.;`
soft-failed, was swallowed by SYNERR panic-mode recovery, and came back as the
assignment `x = x + 1.` — a different program, no syntax error, then misleading
semantic errors about `x`. A `cut` after `<ident>` in `<let_decl_tail>` fixes it:
once `let <ident>` is seen the second alternative is the only one left, so
committing costs no language and turns the old spelling into a positioned
failure at the `(`. This is the kind of defect a grammar change hides best —
the suite would have gone green without it, because every test had been
migrated.

**`.buex` is BUCHAR surface syntax, so this was a file-format change.** `@save`
writes a declaration and `@load` parses it back. The writer emitted
`let name(...) = ...`; twelve checked-in fixtures (four of them
`expected.saved/` goldens) held the old spelling and stopped parsing. The writer
now emits `expr`, and every fixture was migrated. The reader needed nothing — it
matches on the AST node, not on text. `kBuexVersion` is where a compatibility
story would go if one is ever wanted; today a `.buex` is written and read by the
same build.

## Token renumbering, as expected

Removing the `'expression'` terminal dropped the table from 86 to 85, and
`TK_EXPR` moved 2034 → 2086 because ids follow first-appearance order in the
grammar and `expr` now debuts in the declarations module. The six goldens
carrying `id=` moved with it.

## Files changed

- `languages/buchar/grammar/modules/buchar_declarations.bgsyn` (new
  `<expr_decl>`, branch removed, `cut` added), `buchar_types.bgsyn` (both type
  productions removed), `buchar_statements.bgsyn` (registration)
- `languages/buchar/ast/buchar_ast.json`, `sem/buchar_sem.json`,
  `lowering/buchar_lower.json`
- Handwritten: `sem/src/json_hooks.cpp`, `sem/include/.../json_hooks.hpp`,
  `sem/src/symbolic_pass.cpp` (the `.buex` writer), `sem/src/module_resolution_pass.cpp`,
  `lowering/src/lower_ops.cpp`, `lowering/include/.../lower_ops.hpp`
- 65 `main.bu`, 12 `.buex` fixtures, 16 error goldens
- `language_contract.md`, `language_ai_guide.md`, `grammar_reference.md`,
  `ast_node_reference.md`, `semantic_hooks_reference.md`

## Generated files regenerated

`bucle gen --language buchar` + `bucle submit --language buchar --what all`,
twice (once after the grammar/JSON work, once after the `cut`) — 59 promoted
each time; ast, lexer, parser and lowering products all changed.

## Validated

Both presets rebuilt after every regeneration. BUCHAR harness 502/502 in both
modes against the dev binary and again against the stable binary; PASCALLI sem,
BUBAS frontend, BUBAS compile, `validate_agent_docs.py` green.

**Acceptance criterion met: not one `expected.stdout.txt` changed.** Every
golden that moved is an error log whose echoed source line shifted one column
(`expr` is one character wider than `let`) or whose `id=` changed. No computed
result changed anywhere, which is what "surface only" had to mean.

## Remaining risk

The hook names still read `hook_buchar_check_let_symbolic_decl` — renaming them
touches the sem JSON's `fn` strings and was left out of scope. `.buex` files
written by any earlier build no longer load, and nothing detects that beyond the
existing "declares no `_buex_version`"/checksum diagnostics; `kBuexVersion` was
not bumped because the format has no compatibility contract yet. 1-7
(cross-function capture) is untouched and still silently corrupts.
