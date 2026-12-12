<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-7 - The `derive` argument contract: transparency, and `@log` instead of a rule

**Commit:** `15788a0f` (2026-08-10)

States what a `derive` may assume about the expression it is handed. The phase set
out to add checks, implemented them, and **withdrew them on review** together with
the 3-3 rule they extended. What it delivers is the contract written down, and
verification moved from a rule the compiler imposes to a signal the programmer asks
for.

## What was built, and why it was reversed

C4 extended `checkTargetFormals` from group bindings to single ones, and C2 added an
occurrence obligation on a recipe's variable formal. Both worked, both were
parity-green, and both were wrong for the domain.

They criminalised correct physics. `@d[wrt = q](0.5*m*v^2.)` is `0` because that
*is* the derivative; `expr f(a) = 5.;` is a constant function. Both are what a
general recipe does when applied to a special case that does not depend on the
variable, which is ordinary numerical modelling. Worse, the trap the rule existed
for — a bare placeholder symbol passed where the model expression belonged — is
*structurally identical* to the legitimate case: both give a constant term with dead
formals. No predicate separates them, so the language must reject neither.

The rule is therefore withdrawn in both directions and for every binding form,
including the group bindings 3-3 shipped it for. `checkTargetFormals` is deleted.

## `@log` is what replaces it

`@log` exists for exactly this, and the harness already asserts its output through
`expected.compile_log.txt`. Each situation the rule used to reject is now a case
study whose log line is a golden:

```buchar
@log("slope(t) = " + @text(slope(t)));   # slope(t) = k2 * t
```

A vanished term, an ignored formal, or a captured symbol is visible at the moment
it is produced rather than as a puzzling run-time number — and the programmer, not
the compiler, decides whether it was intended.

## One check survives, for a different reason

t591's `k` is still rejected — by the ordinary unknown-identifier check, because
`k` is declared nowhere in the program. The distinction is now explicit in the
suite: a **declared** symbol captured into a derived expression compiles (t600); an
**undeclared** one does not (t591).

## The gate rationale was wrong on a point of fact

DG-3-AA(b) rejected "warn rather than error" because "a warning is not a check in a
`/W0` build". That conflates two layers: `/W0` comes from `BUCLE_SILENCE_WARNINGS`
and governs clang-cl compiling the BUCHAR compiler's own C++, not whether the
BUCHAR compiler can warn a BUCHAR programmer. The option was discarded on a premise
that does not hold, which is how an error-valued rule came to be implemented.

Warnings remain unavailable regardless: `SemDiagnostic` carries no severity and
every entry in `sem.errors` is fatal at four sites, so BUCHAR has no non-fatal
diagnostic channel. Adding one is BUCLE core work plus a harness channel for a case
that compiles yet emits text. Recorded, not attempted here.

## Files changed

- `languages/buchar/sem/src/symbolic_pass.cpp` — `checkTargetFormals` and both call
  sites removed; a comment block records the withdrawal and its reasoning in place.
- `docs/languages/buchar/language_contract.md` — transparency stated; the agreement
  rule replaced by guidance plus the `@log` verification practice.
- `docs/languages/buchar/design_visions_and_plans.md` — DG-3-AA(b) revised.
- `tests/buchar/cases/compile/` — t596-t600 added; t590 and t591 renamed and
  reframed (`t590_derive_placeholder_argument`,
  `t591_derive_undeclared_argument_error`), their `_error` names no longer matching
  their behaviour.
- `docs/done.md`, `docs/todo.md`.

## Generated files regenerated

- `docs/references/development/phase_index.md`. No `bucle gen` product affected:
  handwritten semantic source only.

## Validated

- `cmake --build --preset "build-clang-cl-release-(buchar/dev)"` — clean.
- `python tests/harness/test.py run buchar compile --strategy parity --jobs auto`
  — **581 passed, 0 failed**, both modes.
- `python tests/harness/test.py run buchar frontend --strategy parity` — 2 passed.
- Every golden written through `test.py update`, so each is parity-gated.

## Remaining risk

The suite is now *weaker* than before this phase on the placeholder mistake: t590
asserts that it compiles and prints 0, where it used to be an error. That is the
intended trade, but it means a genuine placeholder slip now reaches run time, and
the only thing standing between a programmer and a silent zero is whether they
wrote an `@log`. Restoring the rule as a **warning** is the open follow-up, and it
is blocked on the missing severity channel above.

`@log` cannot be written inside a `derive` body — it is `StatementOnly` and a body
admits only `expr` bindings — so a recipe's intermediate steps are observable only
through its outputs at the binding site. Not exercised as a limitation by any case.
