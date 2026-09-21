<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-6 - The symbolic expression is untyped: one inference site, one check site

**Commit:** `dd49834f` (2026-07-31)

A symbolic declaration is an AST tree of symbols, not a typed value. It now
carries no annotation on either side, its dimension is inferred from the body
under the actual argument dimensions, and that dimension is checked in exactly
one place — the `var`/`let` slot it initialises.

```buchar
let L0: meter  = 5.;
let dl(l)      = l - L0;     # no ': meter', no 'l: meter'
var dln: meter = dl(L);      # 0.2 [meter] — the one place a dimension is checked
```

## Why the annotation went

The declaration-time dimension check was guarded by `!anySymbolic` — it ran
**only when every formal was typed**. So the result annotation had checking value
in exactly one configuration, and that configuration is the one that most
violates the tree contract; everywhere else it was decoration the call site
re-derived anyway. t191 already proved the init-site check sufficient. The
annotation was also a category error: `let sq(x) = x*x` is meter² for a meter and
second² for a second, so a result annotation asserts a fact about one
instantiation at the site of a definition that has many — sound only when the
formals are pinned, which is what the `!anySymbolic` guard encoded. Result
annotation and typed formals were one coupled sub-feature; both went (DG-1-F).

## What was actually broken, measured before the fix

| Consumer position | Before |
|---|---|
| `let w: joule = work(d)` | OK |
| `w = work(d)`; `let w: joule = work(d) * 2.` | OK |
| `let r: float = f(v)` | **rejected** — `cannot initialize 'float' from 'expr_var'` |
| `print(work(d))`; `if work(d) > lim` | **crash** — `IR verification failed` |
| `return work(d)` in a `def` | **silently wrong** — `alloca`+`load`, no store, exit 0 |

Two corrections to the 2026-07-31 record: the annotated path `let r: float = f(v)`
did **not** work (the SEX-3 bridge was `PhysicalQuantity`-only, so a `float`
symbolic declaration had no legal binding position at all), and the defect was
**not** crash-only — the `return` position returned uninitialised stack.

**Root cause.** `hook_buchar_validate_typed_call` stamped
`resolvedType[call] = SymbolicExpr`; the concrete type was computed only by
`hook_buchar_resolve_symbolic_call`, matched on the value-declaration node alone.
The SEX-3 provisional `SymbolicExpr → PhysicalQuantity` rule in
`buchar_types_compatible` promised a follow-up that ran at one position and was
unchecked at every other. `buchar_infer_symbolic_call_type` was already
position-independent by design — it was simply called from the wrong place.

## Stages

- **Grammar rejects both annotations.** `<let_sym_result_type_opt>` deleted;
  `<formal_type_opt>` reduced to its empty branch so `<formal_list>`'s stack
  discipline and register timing are untouched. `RESULT_TYPE` and
  `FormalParamASTNode::TYPE` stay vestigial, so the AST package and
  `module_resolution_pass.cpp` were not touched. Parser regenerated and submitted.
- **Single inference site.** Annotation fast path deleted;
  `inferSymbolicBodyType` extended to dimensionless arithmetic, answering `float`
  because the f64 expansion is what lowering emits (answering `int` would
  recreate the disagreement the phase removes); promotion moved into
  `hook_buchar_validate_typed_call`. Order-safe — forward calls are already
  rejected by the use-before-declaration check.
- **Single check site.** SEX-3 rule removed; the init-slot comparison keeps its
  specialised "evaluates to" wording, which matters more now that the user writes
  no dimension at all; the generic initializer check stands down for a symbolic
  call so the error is not reported twice. An uninferable call earns a positioned
  diagnostic — silent when an argument is itself symbolic, since the enclosing
  declaration will be inferred at its own call sites.

## Two pre-existing quantity-comparison defects, found because 1-6 needed that position

Neither involves a symbolic expression; both were reachable from `if a > b` with
two `meter` values, and both are fixed here because the comparison-operand test
could not otherwise exist.

- **Lowering.** `fpCmp` in the generic binary op classified only `TypeKind::Real`
  as floating, so every quantity comparison took the integer branch and emitted
  `icmp` over two doubles — IR verification failed. A `PhysicalQuantity` is an
  f64 magnitude; this is a representation question, not language policy, so the
  fix belongs in the generic op (t521).
- **Semantics.** The quantity comparison branch claimed the bool result type was
  "already set by `apply_binary_operator_typing`". It was not — the
  binary-operator table carries no row for a `PhysicalQuantity` operand, so
  `print(a > b)` dispatched the `i1` through the `i64` printer. `if a > b` hid it
  by consuming the value as a branch condition.

## Files changed

- `languages/buchar/grammar/modules/buchar_declarations.bgsyn`
- `languages/buchar/sem/src/json_hooks.cpp` (six functions)
- `src/compiler/lowering/ops/lower_ops.cpp` (`fpCmp`)
- `docs/languages/buchar/language_contract.md`, `overview/language_ai_guide.md`
- 16 migrated test directories; t516–t521 added

## Generated files regenerated

`bucle gen --language buchar` + `bucle submit --language buchar --what all` — 59
promoted, of which the parser package (6 files) actually changed. No AST JSON
change.

## Validated

Both release presets reconfigured and rebuilt. BUCHAR harness 502/502 in both
modes against the **dev** binary and again against the **stable** binary
(`BUCLE=` override) — an intermediate green run was discarded after the dev build
proved stale, since only dynamic mode reads the grammar at runtime. PASCALLI sem,
BUBAS frontend, BUBAS compile, and `validate_agent_docs.py` all green. Only two
goldens moved (t460/t461, pure column shifts from the shortened source line); all
other stdout goldens are byte-identical, which is the evidence that removing the
annotation changed no computed result. The two contract examples added to the AI
guide were compiled and run.

## Remaining risk

`t518`'s diagnostic fires when body inference returns null with all arguments
concrete. The silence condition (any argument still symbolic) is what keeps
nested symbolic bodies quiet; a body that is uninferable for a reason not yet
enumerated would now be refused rather than reaching lowering — the intended
direction, but it converts a class of previously-accepted-then-crashing programs
into compile errors. 1-7 (cross-function capture) is untouched and still silently
corrupts.
