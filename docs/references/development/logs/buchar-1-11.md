<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-11 - rvalue ownership: the sparse move, the operand evaluated once, and a BIR arity check

**Commit:** `0d7a9735` (2026-08-14)

A leak phase that measurement turned into a correctness phase. The specification
described three leaks; two of its three claims no longer held, and the largest
finding was not a leak at all.

**The specification was stale, and re-measuring it first is what made the phase
tractable.** `--heaptrc` against the pre-phase build retired two recorded claims.
A `list[T]` function local no longer leaks in any form — 5-22's block-granular
release closed it, and what that row had actually been measuring was the element
*source*, since `list[string](s)` from a variable is clean while
`list[string]("x")` is not. And the 4-block sparse leak that 5-8b recorded as an
ARC *temporary* reproduces at a bound `var` or `let`, global or local, so it was
never a temporaries problem:

```text
%21 = call ptr @buchar_sparsematrix_finalize(...)   ; +1, owns 4 blocks
%22 = call ptr @buchar_sparsematrix_clone(ptr %21)  ; a second +1
store ptr %22, ptr @a                                ; %21 abandoned
```

Both sparse declaration paths cloned unconditionally, never consulting
`arc_init_is_borrowed` as `string`/`list`/`set` do. The standing comment
justified the clone by observing that an owned rvalue is the only other producer
— the leak stated as its own justification. Both sites now delegate to
`copyin_arc_decl_value`, which gained the two sparse kinds; `%21` is moved. That
removed **every** sparse row, including the operator temporaries 5-8b attributed
to phase 1-11.

**The list-element defect was a wrong answer, not a leak (R2a).** The IR showed
the element expression emitted twice with the first result dead. Both engines
dispatch an expression tree in **post order**, so operands are already lowered
when a constructor or member-call op runs; calling `lowerExprCallback` on them
again re-emitted the whole subtree. `list[int](g())` called `g` **twice**. The
heap blocks were the visible symptom of a silent double evaluation.

Two guards fix it — `lower_operand_once`, and `lower_operand_items_once` because
an index or argument *sequence* node carries no value of its own and testing the
sequence would always miss. The idiom already existed at three sites in the same
file; one of them, the static-array subscript, guarded its object against exactly
this hazard while leaving its indices exposed. Empirical probing, not reading,
found the full extent: list and set constructors, the bracket literal, set
`.add`/`.remove`/`.contains`, subscript indices for static array / dynarray /
list / view / sparse, subscript **assignment targets**, tuple literal elements,
record constructor fields, and member-call arguments including `sparsearray.add`
and `dynarray.resize`. A `while` condition legitimately evaluates once per test
and was verified unaffected — the first probe misread that as a defect.

**A BIR call-arity check closes the 1-10 crash class (R3).** `--verify-bir`
accepted `call i64 @take()` against a one-parameter callee and LLVM emission then
crashed. The check was confirmed to *fire* by temporarily inverting its
comparison, not merely by staying silent. It is scoped to callees defined in the
module: a cross-module import stub does not carry the unit's parameter list — a
PASCALLI `uses`-imported `add(a, b)` appears in BIR declaring **zero** parameters
— and checking those rejected two correct cases.

**R1 ships as mechanism only, deliberately.** DG-1-J resolved the unowned-rvalue
model as a statement-scoped registry, and the maintainer chose the core-context
placement. `stmtArcTemps`, `emit_stmt_arc_temp_releases`, and the statement
boundary in both engines are in and proven behaviour-neutral; BUCHAR's
`lower_item` carries the boundary for expression statements, which never reach
`lowerStatement` — measurement caught that, since the same statement leaked at
top level and was clean inside a loop.

No producer is registered. Two attempts were reverted rather than shipped:
collection-constructor results broke seven cases with hangs and wrong output,
because assignment and nested append take ownership; linear-algebra results
passed every leak probe — including a 100-iteration loop with no accumulation —
and then broke the stdlib solvers with a *numerically wrong* answer. That second
failure is a gap in the resolved model, not a slip. The stdlib writes

```buchar
if norm(b - a * x) < tol:
```

so the temporary is produced while lowering the **condition**, into that block,
while the statement boundary fires when the insertion point is the merge block.
Production and release land in different blocks on paths that need not execute
equally often. A statement boundary is too coarse, and no consume-site audit
repairs that. The residual is phase **1-11R1**.

## Files changed

- `include/bucle/compiler/lowering/context.hpp`: `stmtArcTemps` plus
  `noteArcTemp` / `consumeArcTemp`. Core owns the mechanism only — it emits the
  generic `arc_release`, and every judgement about which values are ARC-owning
  belongs to the language that registers them, so a language registering nothing
  stays byte-identical.
- `include/bucle/compiler/lowering/ops/lower_ops.hpp`,
  `src/compiler/lowering/ops/lower_ops.cpp`: `emit_stmt_arc_temp_releases`,
  which drops rather than emits after a terminator so a `return` path cannot
  produce invalid IR.
- `src/compiler/bir/verifier.cpp`: the call-arity check.
- `src/compiler/dyn-lower/interpreter.cpp`,
  `src/gen/templates/lower/engine_class_frame_begin.tpl`: the statement boundary
  in both engines, described once per engine so the pipelines agree (P6).
- `languages/buchar/lowering/src/lower_ops.cpp`: sparse move through
  `copyin_arc_decl_value` (both declaration paths), the two operand guards and
  their ~18 call sites, and the `lower_item` boundary.
- `docs/languages/buchar/design_visions_and_plans.md`: DG-1-J added, resolved as
  option (a) with the measurement that reversed both earlier claims.
- `docs/references/phases/buchar-1-11.md` (removed — superseded by
  `buchar-1-11r1.md`), `docs/todo.md`.
- Tests: `t669_collection_element_evaluated_once` (new).

## Generated files regenerated

- `bucle gen` + `bucle submit --what all` for **all three** languages (66 buchar,
  76 pascalli, 47 bubas indexed files): the lowering-engine template is shared,
  so every generated engine carries the statement boundary.
- `docs/references/development/phase_index.md`.

## Validated

- Dev **and** Stable release presets build clean.
- BUCHAR compile **650/650 parity**, BUCHAR frontend 2/2.
- PASCALLI compile 99/99, frontend 36/36; BUBAS compile 15/15, frontend 15/15 —
  required, because the verifier, the context and the engine template are shared.
- Regeneration idempotence OK for all three languages.
- `validate_agent_docs.py` OK; `git diff --check` clean.
- Leaks re-measured per program rather than assumed: every sparse and
  linear-algebra row clean, every list/set row halved.
- No failing test is left behind; the two registration attempts that broke cases
  were reverted, not weakened.

## Remaining risk

- **R1 is unfinished and owns the remaining leak surface**: string-literal and
  concat temporaries, constructor temporaries in argument position, and ARC
  element sources. Phase 1-11R1.
- **The R1 mechanism currently has no users.** It is validated as
  behaviour-neutral, but a scaffold with no caller is only justified by the
  successor phase actually landing.
- **A probe suite gave false confidence.** The linear-algebra registration went
  green across every case built by hand and was caught only by the stdlib
  solvers. Any retry needs cases with an ARC result inside a control-flow
  condition *before* the change, not after.
- **Cross-module BIR stubs declare zero parameters.** Discovered by R3 and worked
  around by scoping the check to locally defined callees. The signature gap is
  real and untouched; it also means the arity check cannot cover imported calls.
- **`impl_emit_const_cstr` is core**, so registering string literals BUCHAR-only
  needs a Tier-B parameter there rather than a core edit, which would otherwise
  change PASCALLI and BUBAS output.
- The double-evaluation guards were placed by empirical probe. Operand positions
  no probe exercised may still re-lower; the failure mode is a repeated side
  effect, which is why `t669` asserts counts rather than only values.
