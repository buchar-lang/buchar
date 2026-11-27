<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-29 - an `expr` listing assigned to a variable converts as it does initialising one

**Commit:** `f35ce056` (2026-11-27)

**Kind:** fix

**Features:** buchar:symbolic-syntax.materialising-a-listing-into-a-collection

`expr pair(a) = {a, 2. * a};` initialised `var v: vector[float, 2] =
pair(1.5);`, but `v = pair(2.5);` was refused with B0109 and B0002, and the
B0002 said "cannot initialize" for an assignment. Reported from a downstream
project as `2026-11-25-pump-probe-expr-listing-assignment-refused` against
buchar 0.1.200; reproduced on 0.1.202 (`a0406cd0b6`) and on Dev at
`a2fcbdcdf`.

A second defect came up while probing it, and the maintainer folded it into
this phase. A declaration did not type-check an `expr` call at all, so
`expr twice(a) = 2. * a; var n: int = twice(1.6);` compiled and printed `3`,
while the matching assignment was refused.

## What changed

Class H; `symbolic_pass.cpp` is in no class. Semantics only. The grammar, the
canonical JSON, lowering, the runtime and the generated products did not
change.

**The conversion** (`symbolic_pass.cpp`). A listing takes a runtime shape only
at `symbolic-eliminate`, which reads the TYPE syntax of the declaration it
stands in (DG-3-R). An assignment has no TYPE beside it, so the listing
reached `resolve_types` as an `expr_var`, which has no type rule.

- The VM's scope tree records the `let`, `var` or grouped declaration that
  binds each value name (`DeclScope::valueDecls`).
- `assignmentListingTarget` gives an assignment whose TARGET is a bare name
  the target that name's declared TYPE gives an initialiser, and the walk
  threads it into the VALUE alone. So an `expr` call, a bare `{...}`, and a
  call with a computed argument (hoisted once before the assignment) take a
  `vector`, `array`, `dynarray`, `list` or `tuple` shape, with the same
  diagnostics: B0005 for a wrong count, B0108 for a ragged or mixed-depth
  listing.

**The diagnostics** (`json_hooks.cpp`).

- `buchar_report_assignment_mismatch` reports B0002 as `cannot assign 'T' to
  'U'` for `=`, `op=`, a `ref` rebind, and an unpacking assignment.
  Declarations, returns and arguments keep `cannot initialize`.
- An assignment whose value is an uninferable `expr` call now stands down
  after B0109, as a declaration does, instead of adding `cannot assign
  'expr_var' to ...`.
- A `let`/`var` declaration exempts an `expr` call from the generic check only
  where something else reports it: an uninferable call (B0109), or a quantity
  filling a quantity (B0025, `hook_buchar_resolve_symbolic_call`). Every other
  inferred type is checked, so `var n: int = twice(1.6);` is refused with
  B0002. A grouped declaration already checked these calls.

Left as it was, and measured:

- An element, field or module-qualified target (`m[0] = pair(1.);`,
  `r.f = pair(1.);`) and a target declared by `:=` take no shape, so they keep
  B0109. The stage cannot see a container's element type, and an inferred
  declaration writes no type.
- B0109's wording for a listing body ("an operation with no compile-time type
  rule") is unchanged.
- Element mismatches inside a literal still say "initialize", in a
  declaration and in an assignment alike, for example a tuple literal's
  component in `p, q = 1.5, 2;`. The literal validators are shared by both.

## Coverage

- `t1497_expr_listing_assignment`: the report's reduction, then assignments
  to `vector`, `list`, `tuple` and `array` targets, a bare `{...}`, a local
  assigned in one branch of a `def`, a module variable assigned inside a
  `def`, one name of a grouped declaration, and a computed argument evaluated
  once.
- `t1498_expr_listing_assignment_errors`: B0005 for three elements assigned
  to an extent of two; B0109 alone for a scalar target; B0002 `cannot assign
  'float' to 'int'`, and the declaration's `cannot initialize 'int' from
  'float'`, for `twice(1.6)`.
- B0002's assignment wording moved eight goldens, every one on an assignment
  line and on nothing else: `t1138`, `t1142`, `t1161`, `t1221` (whose source
  comment quotes the message), `t1301`, `t1328`, `t345`, `t758`.
- The guide's *Materialising a listing into a collection* snippet gains an
  assignment line (`ai206`, `ai207`). `t1497` joins the catalogue entry's
  evidence.

## Files changed

- `languages/buchar/sem/src/symbolic_pass.cpp`,
  `languages/buchar/sem/src/json_hooks.cpp`
- `tests/buchar/cases/compile/t1497_expr_listing_assignment/`,
  `tests/buchar/cases/compile/t1498_expr_listing_assignment_errors/`
- the eight goldens above, and `t1221_real_literal_integer_slot_errors/main.bu`
- `tests/buchar/cases/frontend/guide/ai206_materialising_a_listing_into_a_collection/main.bu`,
  `tests/buchar/cases/compile/ai207_materialising_a_listing_into_a_collection/main.bu`
- `docs/languages/buchar/authoring/buchar_features.json`; regenerated
  `docs/languages/buchar/overview/buchar_ai_guide.md` and
  `docs/languages/buchar/overview/implementation_status.md`

## Validated

- Regenerated all three languages, built Dev and Stable; no warnings.
- BUCHAR compile suite, complete, `--strategy parity`, Dev: 1938 passed, 0
  failed. The run before the goldens moved failed exactly the eight predicted
  cases, each on the wording alone.
- Listing, `expr`, symbolic and assignment cases, `--deep`, Dev: 220 passed.
- Frontend suites, `parity`, Dev: BUCHAR 210, PASCALLI 93, BUBAS 33, all
  passed.
- The new and moved cases on Stable, `parity`: 5 passed.
- The report's reproduction prints `1.5 3` and `2.5 5` under `bucle run` on
  Dev and Stable, and from `--emit exe` at `-O 0` and `-O 2`.
- `render_snippet_docs.py --check` and `validate_agent_docs.py` pass.
