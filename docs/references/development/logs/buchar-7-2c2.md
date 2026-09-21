<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-2C2 - sparse Cholesky, and the fragment split DG-LA4-A unblocked

**Commit:** `b578ba6b` (2026-09-03)

Added LLT and pivot-free LDLT to the native sparse direct solver behind the
existing `direct_analyze_into` / `direct_factor_into` / `direct_solve_into`
surface, so `dfc_llt` and `dfc_ldlt` stop reporting
`ns_provider_capability_missing` under `dfp_native`. Carried DG-LA4-A's
implementation first, so the Cholesky backend was the split's first consumer
rather than its first casualty: `check_runtime_fragments.py` gained the
language-private-header limits, `languages/buchar/runtime/buchar_rt_shared.h`
arrived, and `buchar_direct_rt.c` became five fragments - the dispatcher and
resources, the shared structural analysis, and one per backend.

No compiler change. 7-2C's staging rule held: the three ABI symbols, their
descriptions, lowering, the generated BUCHAR products and the semantic surface
are untouched, and a whole new factorization arrived as C behind the vtable.

**Why Cholesky is a backend of its own rather than a factor class of the LU.**
It takes no value-dependent pivot, and that single difference moves the whole
factorization from the numeric phase into the structural one: the elimination
tree and the column counts of L follow from the pattern alone, survive every
change of values, and let `direct_factor_into` fill a factor whose exact size
was already known. The LU cannot do that and never will - its fill depends on
its pivots and its pivots depend on its values. Sharing one vtable entry would
have meant three functions each opening with a branch over two algorithms with
no line in common; `supports` is the discriminator the seam already had.

**Files changed**

* `languages/buchar/runtime/buchar_rt_shared.h` - new. The one header BUCHAR's
  own fragments share: the two payload structs, the backend vtable, the factor
  class and provider policy ordinals, and one checked extent product.
* `languages/buchar/lowering/runtime/buchar_direct_rt.c` - reduced to the
  dispatcher, the ARC resources and their destructors, pattern validation, and
  policy-to-backend selection. The vtable is filled at `buchar_direct_init`
  from the backend accessors rather than being a static initializer.
* `languages/buchar/lowering/runtime/buchar_direct_structure_rt.c` - new. The
  shared sparse structural analysis both native backends need and neither owns:
  private CSC pattern, CSR-to-CSC position map, and RCM ordering.
* `languages/buchar/lowering/runtime/buchar_direct_dense_rt.c` - new. 7-2B2's
  dense reference backend, moved unchanged in its arithmetic.
* `languages/buchar/lowering/runtime/buchar_direct_lu_rt.c` - new. 7-2C's
  Gilbert-Peierls LU, moved unchanged apart from calling the shared pattern pass.
* `languages/buchar/lowering/runtime/buchar_direct_chol_rt.c` - new. Elimination
  tree, column counts, symbolic pattern, up-looking LLT and pivot-free LDLT, and
  the symmetric solve.
* `CMakeLists.txt` - `bucle_add_runtime_fragment` gained `PRIVATE_HEADERS`;
  five direct-solver fragments declared and wired into the BUCHAR adapter's
  dependencies.
* `languages/buchar/lowering/src/buchar_runtime.cpp` - four new fragment
  registrations, the dispatcher first because the registry is walked once per
  linker pass.
* `languages/buchar/runtime/buchar_abi.json` - four `internal` descriptions
  (the three vtable accessors and the shared pattern pass) and a rewritten
  `direct` domain note.
* `tests/runtime/check_runtime_fragments.py` - check 6, the DG-LA4-A limits;
  `FRAGMENT_TARGETS` repointed from `buchar_direct_rt` to
  `buchar_direct_dense_rt`.
* `tests/runtime/runtime_abi_baseline.json` - regenerated.
* `tests/buchar/cases/compile/t983_direct_provider_policy/` - rewritten: the
  capability-missing arm moved from `dfc_llt`/`dfc_ldlt`, which native now
  serves, to `dfc_qr`, which nothing in this campaign does.
* `tests/buchar/cases/compile/t995_direct_native_cholesky/`,
  `t996_direct_native_cholesky_refusals/`,
  `t997_direct_native_cholesky_multiple_rhs/`,
  `t998_direct_native_cholesky_dense_agreement/`,
  `t999_direct_native_cholesky_laplacian/` - new, all heap-balance marked.
* `AGENTS.md`, `CLAUDE.md` - the language-private header obeys four enforced
  rules, not three; the fourth is the cross-language one the build also enforces
  by construction.
* `docs/references/phases/buchar-7-2.md`, `docs/todo.md`, `docs/done.md`,
  `docs/references/development/phase_index.md`.

**Generated files regenerated**

* Regenerated BUCHAR, PASCALLI and BUBAS Dev products under
  `out/generated/languages/` before the first Dev build of the phase; untracked,
  diagnostic, and not submitted. Nothing canonical changed, so no `bucle submit`
  record moved.
* `tests/runtime/runtime_abi_baseline.json` via
  `harvest_runtime_abi.py --write-baseline`, twice - see Remaining risk.
* `docs/references/development/phase_index.md`.

**Validated**

* `cmake --build --preset build-llvm-mingw-release-dev` - clean, no warnings.
* BUCHAR compile parity, complete suite, `--jobs auto --build dev` - 970
  passed, 0 failed. The five new cases and the rewritten `t983` pass in both
  modes with heap balance.
* PASCALLI compile parity 101/101, BUBAS compile parity 17/17, BUBAS frontend
  parity 15/15 - all unchanged. Both languages share the
  `bucle_add_runtime_fragment` function this phase extended.
* `test.py idempotence --language buchar --build dev` - idempotent over 13
  files, and 66 indexed files still match the stable tree.
* `tests/runtime/check_runtime_fragments.py` - the whole mechanism holds, the
  five direct fragments included. `buchar_direct_dense_rt` is the raised
  fragment and vectorizes wide; the dispatcher, the pattern pass and the two
  sparse backends take the portable default, because gather/scatter through an
  index array is not a loop a wider vector helps and the audit's own width
  assertion would - correctly - reject the claim.
* Check 6 negative-tested on all four limits: a `buchar_rt_abi.h` include and a
  `<stdio.h>` include, a `malloc` and a `bucle_rt_alloc` declaration and an
  `extern`, a `bucle_rt_workspace` redefinition, and the header included from
  `languages/pascalli/runtime/pascalli_set_rt.c`. Each was named by the audit;
  the tree was restored by hand, not by git.
* `tests/runtime/check_runtime_abi.py` - 10 failures, all of them the
  pre-existing `BUCLE/ABI-1` `state: "pure"` entries on the ten
  `bucle_bud_walk_*` callbacks. Nothing new, and the four added descriptions
  pass.
* `tests/runtime/check_runtime_ownership.py` - invariant holds.
* `--fault-alloc` sweep, 220 consecutive injections over
  `t995_direct_native_cholesky` under `--heaptrc`, run from the shell: no crash,
  no leak, no partially committed destination. Every one of the 220 changed the
  program's output, so the sweep is bounded by the injection count rather than
  by the program.
* Every new case and `t983` run under `--heaptrc` from a shell rather than
  through `subprocess`, per the teardown-crash trap: exit 0, balanced.
* Acceptance, n = 40000 (200 by 200 five-point Laplacian, ~199200 stored
  entries), interleaved, best of three, minus a 2.94 s floor for JIT and matrix
  assembly measured the same way: `dfc_llt` 4.4 s, `dfc_ldlt` 4.8 s, `dfc_lu`
  11.0 s, `dfp_dense_reference` out of memory with a named diagnostic. Exact
  solution recovered and `||A x - b||` below 1e-6 in every native row. Cholesky
  is 2.4x the LU on the same SPD system.
* `python tests/docs/validate_agent_docs.py` and `git diff --check` - passed.

**Remaining risk**

* **The ordering is the dominant remaining cost, and this phase can put a number
  on it.** 4.4 s at n = 40000 is a profile-reduced band factor, not a
  fill-reduced one. RCM bounds a band Cholesky's fill directly, so it serves
  this backend better than it served the LU, and it is still the placeholder
  7-2C called it. AMD or COLAMD in `buchar_direct_structure_rt.c` changes no
  contract and no test - the ordering is chosen inside structural analysis and
  is invisible at the API - and it is the largest quality lever left in the
  native solver. It has no phase.
* **Pivot-free LDLT is not a general symmetric-indefinite solver, by design.** A
  matrix needing a 2x2 block pivot reports `ns_singular` at the column where the
  zero pivot appears; `[[0,1],[1,0]]` is the smallest, and `t996` covers it. The
  dense reference implements block pivoting and stays reachable by name. The
  alternative would make the fill value-dependent and cost the property the
  whole backend is built on.
* **A `static` fragment helper carrying an owner prefix can arrive in the
  harvested runtime ABI, and nothing audits that.**
  `buchar_direct_select_backend` was `static` throughout 7-2C and never
  appeared, because a `static const` vtable let -O2 fold it away; filling the
  table at init stopped that, and the first harvest of this phase listed it as a
  runtime symbol needing a description it should never have had. It was renamed
  to `select_backend`, matching every other fragment-private helper in the
  cluster, and the baseline was re-harvested - which is why the baseline was
  written twice. The `buchar_` prefix marks a symbol with linkage; a future
  prefixed static that happens not to inline will arrive the same way.
* **Column counts are computed by running `ereach` twice rather than by
  `cs_counts`.** The analysis pays one extra `O(|L|)` pass so that the count and
  the numeric fill come from the identical code path and cannot disagree. That
  is the right trade for a pattern analysed once and factored many times, and
  the wrong one for a package that analyses per solve; a supernodal Generation 2
  wanting near-linear analysis will want the skeleton-matrix form instead.
* The numerical quality of this backend is established against the dense
  reference and exact solutions only, exactly as 7-2C's was. `7-2E` remains the
  first independent oracle at production scale and may retro-fix both.
