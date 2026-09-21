<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-7 - `with [bindings]:` scope binding

**Commit:** `02b029f0` (2026-07-25)

Introduces the `with` scoped-binding block: `with` opens a fresh block scope; the
binding list is **optional and may hold several `;`-separated bindings**, each an
immutable `name := expr` visible only inside the block (closed by `::`). The
separator is `;` (sequential composition), not `,` — the bindings are ordered and
a later one sees the earlier ones; `,` stays reserved for co-equal/parallel lists.

```buchar
with a := 5; b := a + 1:      # sequential visibility — b sees a
    ...
::
with:                          # zero bindings — a bare nested scope
    ...
::
```

**Key design (approved at scheduling): a `with` binding IS an immutable `let`.**
`name := expr` shares the `:=` token, immutability, and type inference of
`let name := expr`, so each binding is modelled by **reusing `LetValueDeclASTNode`**
rather than a dedicated node. Decl-collection, type inference, `let`-const
propagation, immutability, sequential visibility (forward-ref by source position —
`b := a` sees earlier `a`; `a := b` is an error), and value-decl lowering therefore
all fire through the existing `let` machinery. The only new logic is the grammar
rule, one sem scope rule, and a small Tier-C lowering wrapper — the smallest correct
change. A block binding may shadow an enclosing same-named `var`; the shadow ends at
`::` (t419). A pre-scaffolded `WithASTNode { name, VALUE, BODY }` stub was reshaped
to `WithASTNode { BINDINGS, BODY }` (`BINDINGS` = `SequenceItemASTNode` chain of
`LetValueDeclASTNode`, empty for a bare scope).

**Layers.**
- **Grammar** (`languages/buchar/grammar/modules/buchar_statements.bgsyn`): new
  `'with'` keyword terminal (`TK_WITH`) + `<with_stmt>`/`<with_binding>`/
  `<with_binding_list_opt>` rules, wired into the `<block_stmt>` `predict` list.
  `<with_binding>` reuses the `<let_decl_fork>` `':='` action verbatim.
- **AST** (`buchar_ast.json`): reshaped `WithASTNode`.
- **Semantics** (`buchar_sem.json`): one `with_block_scope` rule in the build-scopes
  pass (mirrors `for_block_scope`) creating a `ScopeKind::Block`. Bindings are
  declared/typed/immutable automatically via the existing `declare_let_value` +
  `let_value_decl_type` rules on the `BINDINGS` children (childScope = the `with`
  scope). A rule in an existing generated pass — no `buchar_control_panel.cpp`
  pass-plan hand-sync needed.
- **Lowering** (`buchar_lower.json` + `impl_buchar_lower_with`): the op walks the
  `BINDINGS` chain through `lowerStmtCallback` (reusing `buchar_lower_value_decl` —
  hoisted slot + init + element-ARC witness), then lowers `BODY`. Registered per
  LA5 (tierCOpcodes declaration, dynamic dispatcher, `emit_lower_package.cpp`
  supplement, lowering JSON). ARC-owning bindings are freed by the existing
  function-level `emit_scope_releases`, like every other local.

**Files changed.** Canonical inputs: `languages/buchar/ast/buchar_ast.json`,
`languages/buchar/grammar/modules/buchar_statements.bgsyn`,
`languages/buchar/sem/buchar_sem.json`,
`languages/buchar/lowering/buchar_lower.json`. Handwritten:
`languages/buchar/lowering/src/lower_ops.cpp` (+ `lower_ops.hpp`) —
`impl_buchar_lower_with`; `languages/buchar/lowering/src/dynamic_lowerer.cpp` —
dispatcher branch; `src/gen/emit_lower_package.cpp` — hardcoded-emitter branch.
Tests: `tests/buchar/sem/t418_with_basic`, `t419_with_multi`, `t420_with_bare_scope`,
`t421_with_escape_error` (expect_error), `t422_with_arc`.

**Generated files regenerated.** `bucle gen init` (opcode registry) then
`bucle gen --language buchar` (ast/sem/lowering/parser/lexer/tools) + `bucle submit
--what all` (59 files). Bootstrap ordering: the new Tier-C opcode had to be declared
in `tierCOpcodes`, `gen init` run, and the dev `bucle` rebuilt before the full `gen`
package validation would accept `buchar_lower_with`.

**Validated.** BUCHAR compile harness fully green incl. the 5 new cases with
dynamic == hardcoded parity; `check_regen_idempotence.py` OK (all 3 langs idempotent
+ dev==stable equivalent); PASCALLI sem + BUBAS compile green (shared
`emit_lower_package.cpp` touched); dev + stable presets build clean. Token-ID error
goldens unaffected (they now embed token names/lexemes, not numeric ids).

**Remaining risk.** ARC bindings are released at **function** granularity, not at
`::` — a `with` in a loop holds its binding slot across iterations (memory-safe, no
leak/double-free; matches `for` element locals today). Block-granularity ARC release
is the same deferred change `for`/`while` locals need. Full view-invalidation
analysis for `with view := …:` remains deferred to BUCHAR-6; the `*_with_view` case
is deferred with it (needs the un-lowered `view[T]` slice expression).
