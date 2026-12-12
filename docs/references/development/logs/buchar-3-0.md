<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-0 - Generic symbolic node + operator signature table

**Commit:** `b2f3cd07` (2026-07-28)

Replaced the per-operator symbolic frontend with a single generic AST node whose
operator set is described by data. The Symbolic VM is now one compact layer
instead of policy spread across lexer, grammar, AST, semantics and lowering.

**Why now.** The per-operator draft had 14 `Sym*ASTNode` classes, 13 `TOK_AT_*`
terminals and a 267-line grammar module, but **no semantic rules, no lowering
rules and no harness coverage** — so nothing depended on it, and migration would
never be cheaper. Meanwhile the language contract already documented operators
the rigid grammar could not parse (`@d[x, y]`, `@solve`, `|>`), because each one
cost six authoring sites.

**Approved architecture (decision gates, 2026-07-28).**

- **One AST node pair.** `SymbolicASTNode { operation_name, PARAMS, OPERANDS }`
  and `SymbolicParamASTNode { key_name, binder, is_range, VALUE, UPPER, NEXT }`
  replace all 14 `Sym*ASTNode` classes.
- **One grammar form,** self-delimiting with mandatory parentheses:
  `@<name> [ '[' <params> ']' ] '(' <operands> ')'`, where
  `<param> = <name> [ ('=' | ':') <expr> [ '..' <expr> ] ]`. That is the
  existing named-call-argument production plus one alternation and one tail.
- **One terminal.** `'@'`; the 13 `TOK_AT_*` spellings and `TOK_ORDER` are gone.
  Terminals 106 → 93, and `order` is no longer a reserved word.
- **Operator meaning is data.** The signature table in
  `languages/buchar/sem/src/symbolic_ops.cpp` declares each operator's parameter
  slots (positional/named, binder rule, range rule, required, repeatable) and
  operand arity. Adding an operator is a row there plus its VM evaluation — no
  lexer, grammar, AST, or regeneration change.
- **Notation preserved.** `@d[x:2, y:3]`, `@integrate[x = a..b]`,
  `@series[x = p, order = 3]`, `@substitute[x=a, y=b]` all parse under the
  generic form. Mixed partials and `@solve[x, y](e1, e2)` became expressible
  with no grammar work.

**Mandatory parentheses closed a live defect.** `<sym_op>` previously bound
`<primary_expr>`, so `@d[x] a + b` silently parsed as `(@d[x] a) + b` — a wrong
derivative, no diagnostic. The operand list is now a closed primary with no
precedence interaction: `@d[x](f) + b` parses with the symbolic node as `lhs`.

**Two forced deviations from the plan.**

1. `'@'` and BUCHAR's `at` keyword (`for … at …`) both canonicalized to `TK_AT`.
   The generator derives enum names from spelling alone and supplies no
   per-terminal override, so the generic mapping `'@' → "ATSIGN"` was changed in
   the two synced tables (`src/gen/emit_lexer_spec.cpp`,
   `src/compiler/frontend/syntax/terminal_catalog.cpp`). PASCALLI also spells
   `@`, so its `TK_AT` became `TK_ATSIGN` — id 2008 unchanged, zero handwritten
   refs, zero goldens; regenerated and submitted.
2. `@int` cannot be spelled: `$` matches identifiers, and `int` is a type
   keyword. Integration is now **`@integrate`**. Operator names must be BUCHAR
   identifiers; `int`, `unit` and `dim` are the keywords that constrain this.

**Module placement.** The symbolic module lives under `sem/` rather than a new
top-level `languages/buchar/symbolic/` because the generated `buchar_init.cmake`
takes handwritten *sources* from the manifest but its *include-directory* list
is a fixed generic list in the emitter; a new module root would have required
adding a "symbolic" module to every language. Namespace and include path remain
`bucle::langs::buchar::symbolic` / `bucle/langs/buchar/symbolic/`, so the layer
stays cohesive and relocatable. This also matches `visions.md`, which runs the
Symbolic VM stage inside Machine 3.

**Files changed** — grammar `buchar_symbolic.bgsyn` (267 lines → 3 productions);
`buchar_ast.json` (14 nodes → 2); `buchar_sem.json` (`symbolic_op_check` rule);
`manifest.json` (handwrittenBuildFiles + headers); new
`sem/src/symbolic_ops.cpp`, `sem/src/symbolic_validate.cpp` and
`sem/include/bucle/langs/buchar/symbolic/{symbolic_ops,symbolic_validate}.hpp`;
`sem/src/json_hooks.cpp` + `json_hooks.hpp` (`hook_buchar_check_symbolic_op`);
core `src/gen/emit_lexer_spec.cpp`, `src/compiler/frontend/syntax/terminal_catalog.cpp`;
tests t450–t455 (new), t195/t196/t214/t219/t220/t221 (token-id refresh);
`language_contract.md` §7, `language_ai_guide.md`, `todo.md`, `done.md`;
`local/playground/ref_prog.bu`.

**Generated files regenerated** — `bucle gen --language buchar` +
`submit --what all` (59 files); `bucle gen --language pascalli` +
`submit --what all` (74 files, `TK_AT` → `TK_ATSIGN`).

**Validated** — dev + stable presets configure and build clean; BUCHAR harness
436/436 (430 pre-existing + 6 new); PASCALLI sem, PASCALLI frontend, BUBAS
frontend, BUBAS compile all green; token table 106 → 93 with `TK_AT` (`at`
keyword) and `TK_ATSIGN` (`@`) both present; all 12 notations parse with zero
shape errors; diagnostics verified for unknown operator (with did-you-mean),
wrong binder, unaccepted parameter, missing required slot, and operand arity.

**Remaining risk** — the Symbolic VM does not evaluate anything: every
well-formed `@` form is a semantic error ("not eliminated yet", BUCHAR-3-1), by
design and locked in by t455. `|>` is documented as planned-not-implemented.
The signature table is plain C++ data, not a generated package, so it carries no
submit-index record; promoting it to JSON is deferred to 3-2 when the operator
set stabilises.
