<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-2C - the in-house sparse direct solver

**Commit:** `47224bc6` (2026-09-02)

BUCHAR now owns a production sparse LU. `direct_analyze_into` /
`direct_factor_into` / `direct_solve_into` keep the surface 7-2B2 gave them and
are answered by a simplicial left-looking Gilbert-Peierls factorization with
threshold partial pivoting, selected per analysis through a neutral provider
policy. The dense reference is retained and demoted.

Spec and the four resolved gates: `docs/references/phases/buchar-7-2.md`;
rationale in `docs/languages/buchar/design_visions_and_plans.md`. Design source:
`docs/languages/buchar/buchar_direc_in-house_and_and_external_solver_concept.md`.

## What the phase reversed

The earlier plan for this code forbade a home-made sparse direct solver and made
an external provider the only production path. That rested on one premise - that
the in-tree alternative was the dense reference, `O(n^2)` storage and `O(n^3)`
work - and DG-7-2-C-A removed it. The cost of the old position was visible in its
own text: an open-source BUCHAR would have shipped with no production direct
solver, and the language's most valuable numerical capability would have been
conditional on a vendor download.

## The seam, which is the part that outlives the algorithm

The three `buchar_direct_*` symbols kept their names, their ABI descriptions and
their call sites and became dispatchers over a table of backends inside the
fragment. Lowering emits what it always did and knows nothing about which
implementation answers. **After slice C0 no phase in this campaign edits the
compiler**: 7-2D adds a loader behind the same table, 7-2E and 7-2F add adapters
behind the loader, and none of them regenerates a BUCHAR product or runs a parity
gate for a solver reason. Policy-to-backend resolution is one function, which is
the only thing 7-2D changes there.

An analysis records the backend that built it, so "an analysis created by one
backend is never factored by another" became structural instead of a rule
checked per call. Each resource is staged on the stack and copied into its ARC
object only once every buffer it names exists, so there is no window in which a
live resource holds a half-built factor and no failure path has to unwind one.

## The algorithm

Factor column `k` is `L y = A(:,Q[k])`, and the nonzero pattern of `y` is the
set of nodes reachable in `L`'s graph from that column's nonzeros - so a
depth-first search over already-built columns yields both which positions can
become nonzero and a topological order to process them in. Structural analysis
keeps only what a change of values cannot invalidate: the column order, a
private CSC pattern, and the CSR-entry-to-CSC-entry map that makes
refactorization a value scatter rather than a second conversion. The row
permutation and the realized L/U patterns are value-dependent under pivoting and
belong to the factor - the same fact that stops the factor being sized before it
is built, which is why `bucle_rt_ws_grow` exists.

The DFS is iterative: its depth is a path length in `L`, and a runtime fragment
does not get to decide how much stack the program it was linked into has left.
Visited marks compare against a per-column epoch rather than being cleared, which
with clearing only touched accumulator positions is what keeps a column
proportional to its own arithmetic rather than to `n`.

Ordering is reverse Cuthill-McKee, and deliberately a placeholder: it reduces
profile rather than fill. A real fill-reducing ordering (AMD, or COLAMD for the
unsymmetric case) is the largest remaining quality lever and can be swapped in
without touching anything else, because the ordering is chosen inside structural
analysis and is invisible at the API.

## Two defects found in the new code before they were tested

- **A latent hang.** The capacity-growth loop was
  `while (lnz + n > grown) grown = 2 * grown + n;`. Once that overflows to a
  negative, a negative capacity satisfies its own loop condition and the loop
  spins forever. One step provably suffices - `lnz <= capacity` on entry gives
  `2 * capacity + n >= lnz + n` - so the loop was replaced by one computation
  plus an overflow guard.
- **`3 * n` for the sliced DFS scratch was an unchecked extent multiply**, now
  through `checked_product`.

And one contract defect caught by its own first test: singularity reported the
**factor** column, a position in an ordering the caller has never seen. It now
reports the matrix column, which `t982` pins exactly.

## Where the fragment split went

C0 was planned to split `buchar_direct_rt.c` per backend so the four later
phases could not collide. It was declined on evidence: the fragment boundary
forbids sharing a payload struct across fragments and LA4 admits no header a
language-private struct could live in, so a split would have made each backend's
state opaque to itself and re-exported nine symbols through the ABI to get it
back. The vtable carries the architectural benefit; the split was a
merge-conflict convenience.

The boundary rule earned its place stopping a fragment from restating a CRT
declaration, an ARC layout or an allocation convention of its own. It was not
written with two fragments of one language sharing that language's own private
type in mind, and here its letter blocked something its purpose does not care
about. Raised with the maintainer rather than worked around a second time, and
resolved the same day: **DG-LA4-A** admits one audited language-private fragment
header, `7-2C2` carries the audit extension and the split, and the rationale is
in `docs/visions.md`. The wave constraint this phase wrote was the symptom, not
the fix.

## Files changed

- `languages/buchar/lowering/runtime/buchar_direct_rt.c` - the backend table,
  the three dispatchers, the dense backend behind them unchanged in arithmetic,
  and the native analyze/factor/solve (+816/-140).
- `languages/buchar/sem/src/json_hooks.cpp` - the interned
  `direct_provider_policy` enum beside `dfc_*` and `io_status`, the four
  constants, and analyze's fourth argument with its diagnostic.
- `languages/buchar/lowering/src/lower_ops.cpp` - the policy reaches the kernel;
  both enum arguments fold through the shared predeclared-enumerator path, so
  neither needed a case.
- `languages/buchar/runtime/buchar_abi.json` - `providerPolicy`.
- `languages/buchar/stdlib/sparse.bu` - three provider members appended to
  `numerical_status` (appending keeps every existing `ord()` stable) and their
  category mapping.
- `src/compiler/backend/runtime/fragments/bucle_rt_workspace.h` -
  `bucle_rt_ws_grow`, which reallocates a tracked block, keeps sticky failure and
  the single terminator, and on failure leaves the old block intact for `abort`.
- `src/compiler/backend/runtime/fragments/bucle_rt_status.h` - three neutral
  `BUCLE_RT_STATUS_PROVIDER_*` categories.
- `tests/runtime/runtime_abi_baseline.json` - re-recorded.
- `t904`-`t908` name `dfp_dense_reference`, keeping their exact meaning;
  `t908` gained the policy-type and arity diagnostics.
- `t982`-`t986` are new: native LU with analysis reuse and singularity, the five
  policy outcomes, multiple right-hand sides, native-versus-dense agreement, and
  a 2D Laplacian. All five carry `expect_heap_balance` and each allocates.

## Generated files regenerated

All three languages regenerated with `bucle gen`; regeneration idempotent, 66
indexed BUCHAR files match the stable tree. No submit record changed -
`buchar_rt_abi.h` is a build-tree product CMake rebuilds from the description,
which is what makes a drift between description and definition a compile error.

## Validated

BUCHAR compile parity 964/964 and frontend 2/2; PASCALLI compile 101/101 and
frontend 36/36; BUBAS compile 17/17. Runtime fragment mechanism holds.
`harvest_runtime_abi.py --check-baseline` reported exactly one difference, the
intended `providerPolicy` parameter, and nothing else drifted.

Numerical, verified by running programs from the shell rather than through the
harness alone:

- exact solutions on 3x3, 4x4, n=24 banded and n=144 Laplacian systems;
- native and the dense reference agree to better than 1e-8 at n=24 - a
  left-looking sparse method against a right-looking dense one, so agreement is
  evidence rather than a tautology;
- one structural analysis serving two unrelated value sets on one pattern;
- singularity at the right matrix column; multiple right-hand sides; the five
  policy outcomes.

Failure and ownership:

- `--fault-alloc` swept 1..90 over the native path on an emitted executable with
  exit codes read from the shell: 45 allocations, 45 trapped with a diagnostic,
  45 clean beyond the count, **zero crashes**;
- `--heaptrc` balanced on success and on each recoverable failure path -
  singular, capability-missing, provider-unavailable.

Scale, measured rather than asserted, because a six-minute comparison is not a
suite lane:

| 2D Laplacian | native | dense reference |
| --- | --- | --- |
| n=10,000 (49,600 nnz) | 1.93 s | 6 min 20 s, 800 MB |
| n=40,000 (199,600 nnz) | ~8 s end to end incl. BUCHAR assembly | 12.8 GB, cannot allocate |

The acceptance criterion was chosen because it cannot be gamed: a solver that
silently fills in cannot pass "dense fails, native succeeds, residual small".

## Remaining risk

- **The independent oracle is in-tree.** Native was checked against the dense
  reference, which only reaches small systems, and against exact solutions.
  `7-2E`'s SuperLU lane is the first oracle at production sizes and may retro-fix
  this phase. That ordering was DG-7-2-C-A's deliberate choice, not an oversight.
- **RCM is not a fill-reducing ordering.** Fill on a hard unsymmetric matrix is
  unmeasured; nothing here reports factor nonzero counts, so a fill regression
  would show only as time. A `nnz(L)+nnz(U)` accessor would make it assertable.
- **`dfc_llt`, `dfc_ldlt` and `dfc_qr` have no native implementation.** The
  first two are `7-2C2`; QR is nobody's in this campaign and PARDISO has none
  either, so least squares stays dense and says so.
- **Threshold pivoting is fixed at 1.0**, i.e. exact partial pivoting. The
  tolerance is a named constant and the test that would relax it is written, but
  no case exercises a value below 1.
- `f64` only, 64-bit indices only, no transpose solve - all stated exclusions.
- The ten `bucle_bud_walk_*` `state: "pure"` descriptions keep
  `check_runtime_abi.py` red for a reason unrelated to this phase; filed as
  `BUCLE/ABI-1`.
