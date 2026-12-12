<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-4 - term sort discipline in the Symbolic VM

**Commit:** `db77f69a` (2026-08-10)

An audit and a refactor, no new surface. The term algebra now decides which
operations a kind admits in one place, and adding a `TermKind` is a compile error
instead of a silent wrong answer.

**The audit contradicted the premise the phase was opened on.** The `TermKind`
declaration claimed *"every arithmetic site below rejects it explicitly."* It does
not. The 186 `TermKind::` references decompose as 126 switch arms, 7 constructor
assignments and 53 comparisons — and **all 53 comparisons are structural pattern
tests encoding no rule** (`is this a Mul so I can read its factors`). The algebra
*handles* `Listing` in eleven places with real, deliberately-commented arms
(`canonicalKey`, `toText`, `renderBare`, `precedenceOf`, `substituteSymbols`,
`simplify`, `togetherImpl`, `degreeOf`, `operationCount`, `matchImpl`, the rewrite
rebuild) and *refuses* it in exactly **four**, two of which `containsListing`
already centralised. The exposure was never in the guards; it was in the 19
switches over a term kind.

**DG-3-Y was decided by measurement, and the cheap option failed on the case the
phase exists for.** Shadowing the header with one extra enumerator and recompiling
the seven units with `-Wswitch` flagged **17 of 19** switches. The two it missed
carry a `default:`, and one is load-bearing: `canonicalKey`'s key builder emitted
`"C" + name + "("` for anything unrecognised, so a new kind would have been keyed
**as a `Call`** — acquiring a stable atom identity and being reordered and
collected by `@simplify` and `Poly` like any opaque atom, which is precisely the
absorbing-kind failure 3-2U exists to signal. The option was then blocked outright:
`/W0` maps to clang's `-w`, and appending `-Wswitch`, `/W3` or
`-Wno-everything -Wswitch` after it produced **zero** warnings — suppression wins
regardless of order. Resolved as (b), the `visitTerm` dispatcher; reasoning in
`design_visions_and_plans.md`.

**Stage 2 — the central predicate.** `Sort` / `sortOf` / `isAlgebraic` /
`containsNonAlgebraic` / `requireAlgebraic` in `symbolic_term.hpp`. The guard takes
a **message** rather than the outline's `(BaseASTNode&, VM&)`, because that unit has
no AST dependency and that boundary is worth keeping — so it centralises what is
checked, not what is said, and both bespoke refusals kept their exact sentences.
All four sort rules are routed. `sortOf` is itself dispatched through `visitTerm`.
`isListing`/`containsListing` stay: they answer a shape question, and only the rule
moved.

**Stage 3 — and the trap inside the chosen option.** All **18** kind switches were
converted across six files, so `visitTerm` is the only switch over `TermKind` in the
VM. The visitor alone does **not** give the property: a kind added to the enum
matches no case, falls to the dispatcher's tail `return R{}`, and yields a silently
default-constructed answer — the exact failure the phase exists to prevent,
reintroduced by the mechanism meant to prevent it. A `Count_` sentinel and a
`static_assert` beside the switch close it. Both halves were verified by shadowing
the header: a bare kind addition fails all 7 translation units at the assertion,
and once routed, every visitor is rejected — 9 errors in `symbolic_term.cpp` alone,
one per visitor there.

**An SG1 defect the audit turned up, added to the phase on request.** A bare
reference to a symbolic `expr` in ordinary value position was entirely unhandled,
and all three failure modes were silent: `print(k)` emitted nothing and exited 0;
`let a := k + 1.; print(a);` printed the garbage pointer `1776824213648`; and
binding then concatenating produced `call ptr @buchar_string_concat(ptr %2,
i64 undef)` and `IR verification failed`. Nothing typed the reference, so what
reached lowering depended on which consumer read it — and under SG1 raw LLVM in
the output is a defect in semantics, never a diagnostic. Only `k()` worked.

The repair splits by arity and invents no new mechanism. **Zero formals** is the
applied form with nothing to apply, so `expandBareSymbolicReference` rewrites the
reference *into* the call and SEX-4, `buchar_infer_symbolic_call_type` and the
lowering substitution keep serving one shape — the two spellings cannot drift.
**One or more formals** is DG-3-W(A) — a reference leaves formals free under their
declared names, so the use site would depend on the callee's spelling and a
mismatch is a silent zero — and is now a positioned diagnostic worded exactly like
the operand-position refusal. The same rule was completed inside symbolic operands,
where a formal-less `expr` had been refused with advice to *"write `k(...)` with 0
argument(s)"*.

The exclusions are where a rewrite like this goes wrong, so they are explicit: not
inside a symbolic operand (`termFromAst` owns that position), not inside a `derive`
(its body is a recipe for `runDerive`, and a call there would need expanding before
its formals are bound), and not in a structural identifier position — which is
decided by **role**, since a callee, field name, argument label, `for` binding and
enum member each carry one and an ordinary value reference carries none.

**No existing golden moved**, because the change is confined to programs that
previously produced silence, garbage or invalid IR. New cases:
`t594_expr_zero_formal_value`, `t595_expr_bare_reference_arity_error`.

**Recorded, not fixed here** (the phase forbids fixing a rule inside the refactor):
`symbolic_integral.cpp` claimed a new `TermKind` "is a compile error rather than a
silent decline" — untrue under `/W0`, and true only as of this phase; and a listing
in an arithmetic position is caught by *dimension inference* with a message naming
neither the listing nor the repair.

**Files changed:** `languages/buchar/sem/include/bucle/langs/buchar/symbolic/symbolic_term.hpp`,
`languages/buchar/sem/src/symbolic_term.cpp`, `symbolic_rewrite.cpp`,
`symbolic_poly.cpp`, `symbolic_pass.cpp`, `symbolic_match.cpp`,
`symbolic_integral.cpp`, plus `docs/references/phases/buchar-3-4.md` (the audit),
`docs/todo.md`, `docs/languages/buchar/design_visions_and_plans.md`.

**Generated files regenerated:** none. No grammar, JSON, template or manifest
input changed, and no new translation unit was added.

**Validated:** BUCHAR compile 574/574 and frontend 2/2, hardcoded, byte-identical
to the pre-change baseline captured before the first edit; PASCALLI 91/91 + 35/35
and BUBAS 15/15 + 15/15 as controls. Parity run for BUCHAR compile and frontend.
The enum-addition probes above were run against a shadowed header in scratch; no
repository file carried the probe.

**Remaining risk:** the specification file is retained rather than deleted, because
3-2U, 3-5 and 1-3 each inherit the Stage 1 classification and the invariant
statement. `termIsIntegralNumeric` was converted although it was a `default:`
predicate rather than a total switch — behaviour is unchanged (`false` for every
unnamed kind) but the diff is wider than the stated scope by that one function.
