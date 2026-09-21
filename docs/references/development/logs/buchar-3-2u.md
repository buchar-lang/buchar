<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-2U - `TermKind::Undefined`, the absorbing symbolic result

**Commit:** `cb9ca1a7` (2026-08-13)

The Symbolic VM now represents every proved non-finite numeric fold explicitly.
A lone pole, numeric domain failures such as `sqrt(-1)` and `ln(0)`,
floating-point overflow, `0 * (1/0)`, a proved non-finite value minus itself,
and the same value divided by itself all produce the absorbing
`TermKind::Undefined`. Per resolved DG-3-AC, a call whose symbolic argument is
unresolved remains source-shaped because its domain has not been proved.

The total `visitTerm` dispatcher forced every term consumer to state its rule.
Constructors, simplification, polynomial views, rewriting, substitution,
calculus and listing construction preserve absorption. `@text` renders
`undefined`, `@latex` renders `\mathrm{undefined}`, ordinary materialisation
reports a positioned semantic error, and persistence refuses the value because
there is no parseable BUCHAR source spelling. No Undefined node reaches ordinary
AST, BIR, lowering or LLVM.

## Files changed

- `languages/buchar/sem/include/bucle/langs/buchar/symbolic/symbolic_term.hpp`
  and `languages/buchar/sem/src/symbolic_{term,poly,rewrite,match,integral,pass}.cpp`
  — term kind/sort, exhaustive propagation, introduction proofs, rendering and
  AST/persistence boundaries.
- `tests/buchar/cases/compile/t534_symbolic_limit_indeterminate` and
  `t540_symbolic_nonfinite_folds` — existing indeterminate-form expectations.
- New `t637_symbolic_undefined_absorbs`,
  `t638_symbolic_undefined_materialize_error`, and
  `t639_symbolic_undefined_persistence_error` — absorption, inspection,
  materialisation, persistence and parity coverage.
- BUCHAR design/phase records and work tracking — DG-3-AC resolved and 3-2U
  closed; aggregate 3-2 remains open for 3-2Z.

## Generated files regenerated

- Regenerated `docs/references/development/phase_index.md`.
- No language-generated product changed; this phase changes no grammar, JSON,
  lowering or BIR contract.

## Validated

- Release Dev build passed.
- Focused compile parity passed for t533-t536, t540 and t637-t639 in hardcoded
  and dynamic modes, covering direct/removable/error limit paths under the
  broader non-finite boundary.
- Full BUCHAR compile parity passed: **620 passed, 0 failed**.
- The initial visitor-audit build failed as intended after the new enum was
  routed, enumerating every visitor without `onUndefined`; the completed build
  passed. The first full parity run found t534's obsolete `0 / 0` golden
  (**619 passed, 1 failed**); after updating it to `undefined`, the rerun passed.
- The later DG-3-AC broadening first produced the three expected stale-golden
  failures in t533, t540 and t638 (**5 passed, 3 failed**); after refreshing
  those parity-gated goldens, the focused matrix and full suite passed.
- Documentation validation and `git diff --check` passed.

## Remaining risk

- The introduction proof intentionally evaluates only wholly numeric symbolic
  subterms. A symbolic expression that may diverge for some future runtime input
  remains source-shaped because the VM has not proved it non-finite.
- Aggregate phase 3-2 is still open for 3-2Z, the separately recorded completion
  of `@dimcheck` operator coverage. The withdrawn `@dimension` and `@units`
  operators remain out of scope.
