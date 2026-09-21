<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/BENCHMARK-LINSOLVE1 - linear solve speed benchmark

**Commit:** `961bc8f3` (2026-09-04)

A new top-level `benchmarks/` tree, and its first study:
`benchmarks/buchar/linear_solve/`, a measured comparison of every solver
BUCHAR can bring to `A x = b` - the fourteen iterative methods in
`stdlib/sparse.bu`, the two incomplete factorisations, the native direct
solver in all three factor families, and each external provider pack that
has been built.

No compiler source was touched and no BUCHAR product regenerated for its own
sake. The phase is a benchmark suite, a driver, and the CMake configuration
that finally builds the second provider.

Named for the operation rather than the storage, at the maintainer's
instruction. The operators are sparse throughout, but `sparse` describes how a
matrix is held and not what the study measures; the first name said the wrong
one of the two.

## Two facts about BUCHAR decided the whole architecture

**BUCHAR has no clock.** `buchar_sem.json` carries 114 builtins and not one of
them reads a monotonic time, so a BUCHAR program cannot time itself. Every
measurement is therefore the wall time of a whole process, and everything below
follows from that.

**Provider choice is not spellable in BUCHAR.** `json_hooks.cpp` says so
outright: the policy set is `dfp_native`, `dfp_dense_reference`, `dfp_auto`,
`dfp_external_required`, and "a `dfp_required_superlu` would put a vendor name
in the language". Which pack answers is deployment configuration, read from
`BUCHAR_DIRECT_PROVIDER` or the executable-relative index. **One program
therefore cannot compare two providers.** Comparing SuperLU against oneMKL is
the same executable run twice under different environments, which is a property
of the design rather than a limitation of the benchmark.

## Decision gate - how time is measured

Three options went to the maintainer.

- **A. External wall-clock only.** Time whole processes, recover per-phase
  figures by differencing paired programs. No compiler change, fragile
  subtraction.
- **B. Add a `monotonic()` builtin.** True per-phase timing in-process, at the
  cost of a new builtin - seven sites, three of them core - plus a runtime
  fragment's five hand-sync sites, regeneration and submit. A language phase in
  its own right, and one that makes any program using it permanently
  non-golden-able.
- **C. External timing over a pinned work quantum.** **Approved**, with the
  suite shaped as one parameterised program per problem family driven over
  stdin, and all four backends in scope.

B was not folded into a benchmarks folder and remains the clean upgrade if
per-phase resolution is ever wanted.

## The approved subtraction was insufficient, and measurement is what showed it

C as approved subtracted a setup-only lane from each measurement. That was
implemented first, and it is **wrong in a way reasoning had not exposed**: a
setup lane never loads a provider, so it cannot subtract one. oneMKL's first
figures read **66 ms per call against a true marginal cost of 2.4 ms**, the
difference being several hundred megabytes of Intel runtime mapped inside the
timed region.

Each lane is now timed at `repeats` and again at `2 * repeats`, and the
difference divided by `repeats` is reported. Process start, operator assembly,
provider load and symbolic analysis are identical in the two runs and cancel
exactly - **without the driver needing to know what the fixed cost consists
of**, which is the property the baseline lane could not have. This is the same
external-timing lane with a strictly better estimator and an unchanged work
quantum, so it stays inside the approved option rather than departing from it.

The general lesson is the one worth keeping: a baseline subtracts only the
overhead the baseline itself has, and a slope subtracts all of it.

## What the pinned work quantum required in practice

**The tolerance is `1.0e-300`, not zero.** `_valid_solver_input` rejects a
non-positive tolerance as `ns_invalid_input`, so "never converge" cannot be
spelled as zero.

**A pinned iterative lane must end at `ns_iteration_limit`.** Ending in success
means it stopped early and did not perform the work the timing is divided by,
so the driver marks it `short` rather than tabulating it. Not hypothetical:
`pgmres` and `fgmres` converge and exit early at n=100, and do not at n=900.

**A GMRES "iteration" is an outer restart cycle**, not an inner Arnoldi step.
`linsolve_gmres` treats `max_iterations` as the number of restart cycles, each
running up to `restart` inner steps, so those lanes are perhaps thirty times a
CG iteration by construction and are comparable with each other rather than
with lanes 1-4. Documented rather than silently normalised, because the
normalisation would be a guess about what a caller meant.

## The oneMKL connector was not actually built before this phase

`7-2F` delivered the adapter and its recipe, but `BUCHAR_ONEMKL_ROOT` was unset
in both trees, so no oneMKL pack existed. Configuring it against the installed
oneAPI MKL 2026.1 and rebuilding produced one on the first attempt with no
change to the adapter, the recipe, or the loader - which is the outcome `7-2F`
predicted and the first independent test of it.

Staging is a separate step and had to be, because the adapter imports Intel's
`mkl_rt` dispatcher and the loader resolves a provider's dependencies from the
provider's own directory alone. The driver stages on demand behind `--onemkl`
and reuses the result; the pack is several hundred megabytes, which is why it
is opt-in rather than automatic.

## Findings

**The native direct solver scales markedly worse than both providers.** LU
factor-and-solve on the Laplacian, n=1600 to n=6400 - four times the unknowns:

| backend | n=1600 | n=6400 | growth |
| --- | --- | --- | --- |
| native | 11.0 ms | 132.4 ms | 12.0x |
| SuperLU | 5.8 ms | 26.4 ms | 4.5x |
| oneMKL | 14.1 ms | 54.8 ms | 3.9x |

This independently reproduces and quantifies what `7-2C2` recorded as the
largest remaining quality lever: the absence of a fill-reducing ordering, AMD or
COLAMD, in `buchar_direct_structure_rt.c`. Native **Cholesky**, which needs no
pivoting, stays competitive with SuperLU's LU at n=6400 - 25.0 ms against
26.4 ms - which is what makes ordering rather than kernel speed the reading the
evidence supports. At n=1600 the native LU still looks competitive; the gap is
only visible once size is varied, which is the argument for a sweep over a
single measurement.

oneMKL trails SuperLU at both sizes here. That is a **single-threaded**
comparison of a library built for parallel execution: the provider ABI pins
`thread_count` to 1.

**SuperLU offers LU only**, and reports `ns_provider_capability_missing` for
the Cholesky families. The capability negotiation working, not a failure, and
the benchmark shows those lanes as `unavailable` with no figure rather than a
number nothing produced.

**`int()` of a `bool` emits invalid IR.** `int(some_bool)` produces
`call i64 @buchar_cast_to_i64(i1 %x)` against a `ptr` signature and fails IR
verification. Avoided in the benchmark with a branch, and **queued rather than
fixed** - a benchmark phase is not where a codegen defect gets repaired.
Reproducer:

```buchar
let flag: bool = true;
let value: int = int(flag);   # IR verification failed
```

**A `direct_analysis` cannot cross a module boundary**, diagnosed as "exported
function has a parameter or return type that cannot yet cross a module
boundary". The iterative lanes are therefore shared through `bench.bu` while the
direct lanes are duplicated in the two problem files. Not worked around and not
filed: it may well be deliberate for a resource handle.

## Shape of the suite

`bench.bu` holds the iterative and preconditioner lanes; `laplacian2d.bu` is the
symmetric positive-definite operator and `convdiff2d.bu` the nonsymmetric one,
each carrying its own direct lanes. Each reads `k`, `solver_id`, `repeats`,
`iterations`, `restart` from stdin and prints `n`, `stored`, `status`,
`residual`, so **one compiled executable serves an entire sweep** and the driver
never regenerates source.

`convdiff2d.bu` declines the lanes that require symmetry rather than running
them. They would return a number, and that number would be meaningless in a
speed table; an inadmissible lane is not a slow lane.

Correctness is a separate, untimed `--mode quality` lane. A timing run is never
what decides whether a solver is right.

## Validated

- `check_onemkl_provider.py`: every lane passed, 67 conformance checks.
- `check_direct_providers.py --build dev`: all provider lanes passed.
- `test.py run buchar compile --strategy parity --build dev`: 978 passed, 0
  failed. PASCALLI compile 101, BUBAS frontend 15, BUBAS compile 17, all 0
  failed - the expected baselines after regenerating all three languages.
- Full sweep at n=1600 across three backends: 50 measurements, 0 failures.
  Direct lanes at n=6400: 18 measurements, 0 failures.
- Cold oneMKL staging verified from an empty scratch tree.

## Remaining risk

Every figure is single-threaded, because the ABI pins one thread; oneMKL is
measured well outside its design point and its trailing SuperLU here is not a
general claim about the two libraries. The suite measures time only - not
memory, not fill, not iterations-to-tolerance - and each exclusion is stated in
its README so the scope cannot be misread. No figure is a portable claim about
any machine other than the one that produced it.

The two-point slope assumes the per-repeat cost is constant, which holds for
every lane here because each repeat restarts from a cleared solution. A future
lane whose repeats are not independent would silently violate that, and nothing
currently checks it.
