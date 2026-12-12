<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-6 - DG-3-AB resolved and the phase re-specified from measurement (part 1 of 3)

**Commit:** `c3036867` (2026-08-10)

Documentation only; no compiler source is touched. Stage A (cross-module `expr`)
and Stage B (cross-module `derive`) remain open in `docs/todo.md`.

The gate was framed as how to carry a *dimension* across a module boundary.
Measurement showed it is not that question. `inferSymbolicBodyType` is a
four-shape recursion consuming exactly three `sem::Context` maps —
`resolvedSymbol`, `resolvedType`, and `constValue` via `tryExtractRational`. For a
retained module AST all three are empty, and the gap is total rather than
partial: a body of pure literals with no identifiers at all
(`expr k(x) = 3.14159 * 2.;`) fails identically. What an importer must supply is
ordinary leaf resolution; dimensions fall out of the operand types once it is
there.

That rejected option (c) on contract grounds rather than mechanical ones — since
1-6 an `expr` states no dimension, so there is no single dimensional result to
materialise — and option (a) on coverage, since lowering reads the same three maps
and would have needed a second structural implementation. Resolved as **(b)**,
analyse-at-export, guarded to run exactly once per retained module AST:
`resolve_types` mutates what it analyses, so a module imported twice in one
compilation would double-apply unit conversion (`5000 [gram]` to `5e+06 [gram]`).
The 19-case re-run hazard does not apply — a retained AST is a first run over a
disjoint node set — but the read-only discipline weakens from *never mutate* to
*mutate exactly once, before any importer reads*.

Two corrections to the inherited account of the defect. "Three of the four links
are closed" is semantic-side only: lowering carries three further breaks, the
first still of the silent-no-op class, because `lower_symbolic_call` locates the
declaration by reverse-scanning `resolvedSymbol` and never received the direct
`sym->declNode` case 3-3 added on the semantic side — `declNode` stays null and
the bare early return emits no value at all. And the call-site diagnostic reports
a missing *dimension* for a body that has none, firing on programs containing no
units; reporting an unanalysed body as an uninferable operator is what made this
phase's failure unreadable. Both are folded into Stage A.

Also recorded: the phase is staged on the 3-7 dependency, and Stage A's parity
obligation is P1/P2-critical — `resolve-uses` runs in a separate `PassManager`
with its own Context, and the existing field transfer in `execution.cpp` carries
`retainedModuleAsts` and `constValue` but neither map Stage A populates.

## Files changed

- `docs/languages/buchar/design_visions_and_plans.md` (DG-3-AB and its option
  analysis), `docs/references/phases/buchar-3-6.md`, `docs/todo.md`.

## Generated files regenerated

- `docs/references/development/phase_index.md` (its staleness against `25fd06a5`
  predated this work).

## Validated

`python tests/docs/validate_agent_docs.py` — OK. `git diff --check` — clean. No
build or harness run: no compiler source changed.

## Remaining risk

The gate's mechanism is unbuilt, so option (b) is validated as a reading of the
code, not as running behavior. Stage A's sharpest exposure is the nested
sub-pipeline running `resolve-types` over a body whose `@` nodes stand
unrewritten — the exclusion of `symbolic-eliminate` is required by the `derive`
design, and if `resolve-types` cannot tolerate it, that conflict is a new gate
rather than a fix.
