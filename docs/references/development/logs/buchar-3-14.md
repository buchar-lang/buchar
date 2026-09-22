<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-14 - an `expr` formal is visible only in its own body

**Commit:** `37e06c73` (2026-09-22)

An `expr` declaration now owns a block scope holding its formals and enclosing
its body. `buchar_sem.json` gains the `build_scopes` rule `expr_decl_scope`,
shaped like `def_function_scope` but of kind `Block`: a body is instantiated at
its references and is not a call frame, and `Routine` scopes drive frame and
`return` analysis. The declared name is still declared in the enclosing scope,
because a node's own rules see its parent's scope.

**Cause.** `ExpressionDeclASTNode` opened no scope, so
`hook_buchar_declare_formal_param` declared each formal in the file scope as an
immutable `Parameter`. `helpers::declareSymbol` returns the existing symbol on a
name collision, so a later `var zz` never got a symbol of its own. It shared the
formal's immutable one, and `ref zz` was refused with the fallback wording
"(declared with 'let')". With the leak gone that wording is reachable only from a
real `let`; by-value `def` parameters and `for` iterators already accepted `ref`.

**DG-3-14-A = A**, strict lexical scope. Six cases relied on the leak: they used
a name inside a body, or in an operand that reaches semantic analysis, that
resolved only because another `expr` had a formal of that spelling. Implicit
free symbols in symbolic contexts (B) and a shadowable file-wide formal
namespace (C) were rejected. The rationale is in
`docs/languages/buchar/design_visions_and_plans.md` under DG-3-14-A. The rule
itself is stated in `language_contract.md` next to the `expr` declaration.

## Files changed

- `languages/buchar/sem/buchar_sem.json` - `expr_decl_scope` rule.
- `languages/buchar/sem/src/passes.cpp`, `package.cpp` - submitted products.
- `tests/buchar/cases/compile/t1105_expr_formal_scope/` (new) - the reported
  `ref`, a value declared before the `expr`, two declarations sharing a formal
  name, and a formal as a free symbol of its own body.
- `tests/buchar/cases/compile/t1106_expr_formal_not_visible/` (new,
  expected-error) - a formal of one `expr` is not a name in another.
- Rewritten because they relied on the leak, each keeping its original output
  or intended diagnostic:
  - `t531_symbolic_replace_no_ac_match`, `t556_jacobian_listing_operand`,
    `t568_solve_listing_system` - the body now declares the names it uses as
    formals, and its references pass them. The stdout goldens are unchanged.
  - `t471_symbolic_text_units_still_symbolic` - the symbolic operand now sits
    inside an `expr` body, where `x` is a formal. That is the only place such an
    operand can be written now. The golden moved line and column only.
  - `guide_ai_138` - `rejected_2` now uses `2. + 2.` ("'float' is not a physical
    quantity"). The case's non-snippet `using SI:` block gains
    `unknown identifier 'x'`.
  - `guide_ai_146_rejected_3` - `pair(1., 2.)`, so `B` is the only unresolved
    name.
- `docs/languages/buchar/overview/language_ai_guide.md` - re-rendered; the two
  snippet lines above.
- `docs/languages/buchar/language_contract.md`,
  `docs/languages/buchar/design_visions_and_plans.md` - rule and DG-3-14-A.
- `docs/todo.md` - 3-14 removed.

## Generated files regenerated

All three languages were regenerated before the first Dev build. BUCHAR was
submitted (`bucle submit --language buchar --what all`); only `sem/src/passes.cpp`
and `sem/src/package.cpp` changed. The snippet documentation was re-rendered.
New and changed goldens were written by the harness under parity and normalized
from CRLF to LF.

## Validated

- Dev: BUCHAR compile `--strategy parity` 1179/1179; BUCHAR frontend parity
  190/190.
- Stable: BUCHAR compile `--strategy hardcoded` 1179/1179.
- `check_examples.py` 52/52 on Dev and on Stable.
- `test.py idempotence --language buchar --build dev`: 66 indexed files match.
- `validate_agent_docs.py` OK; `git diff --check` clean.

## Remaining risk

- The frontend-only snippet `guide_ai_138_positive` still shows
  `@text[mode=units](force(x))` with a free `x` and claims `[newton]`. It could
  not compile before this phase either: `SI` is undeclared there, and a symbolic
  operand is refused by `mode=units`. It is a pre-existing guide inaccuracy and
  was left unchanged.
- The "still symbolic" `mode=units` diagnostic is now reachable only from an
  unapplied `expr` body. Applying that body reports instead that `@text` cannot
  appear inside a symbolic expression.
- A free name in an operand that reaches semantic analysis must now be declared.
  `@text(x + x)` folds in the VM and is unaffected, but `@text[mode=units]` and a
  bare statement `@replace(...)` whose result keeps free atoms report
  `unknown identifier`.
- PASCALLI and BUBAS were regenerated but not run; the change is confined to
  BUCHAR semantic JSON.
