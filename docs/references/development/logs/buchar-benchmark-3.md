<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/BENCHMARK-3 - spectral-norm, n-body, and a driver oracle lane

**Commit:** `e6f6dac5` (2026-10-10)

The third phase of `benchmarks/cross_language/`. It adds the two benchmarks the
campaign specification recommended first - `spectralnorm`, a floating-point
loop behind a call per element, and `nbody`, record fields through an array of
records - and an oracle lane in the shared driver for a benchmark no library
can check. No compiler source, no canonical language input, no generated
product. The specification sits beside this log as
`buchar-benchmark-3.spec.md`.

## The gate

`DG-BENCHMARK-3-A`, resolved by the maintainer as recommended: `nbody` has no
reference row, so the C++ lane is its oracle. The driver runs it first at every
size, stops unless its energies equal the published ones wherever a size has
them, and checks every other lane against it; it stays a ranked lane. The
reasoning is in `docs/languages/buchar/design_visions_and_plans.md`,
*Cross-language benchmarks*.

`driver.sweep` takes `oracle="C++"` with `reference=None`; naming both or
neither stops the run, as does an oracle lane capped below a size. The three
existing benchmarks are unchanged and pass on it.

## `spectralnorm`

The Benchmarks Game program: the largest singular value of
`A[i][j] = 1 / ((i + j)(i + j + 1) / 2 + i + 1)` by 10 power iterations, with
`eval_a(i, j)` called for every element. Lanes in BUCHAR, C++ and Python; the
reference row holds `A` as a NumPy matrix and is itself checked against the
published answers at `n = 100` and `n = 5500`. Answers as `int(x * 10^15)`,
relative 1e-12; the three lanes agree exactly.

BUCHAR runs 1.34-1.44x C++. **The prediction held: `eval_a` is inlined.** What
the call does cost is small: `6-3`'s header-stability analysis refuses a loop
containing a user call before LLVM inlines it, so the inner loop keeps a bounds
check on `u[j]` and re-reads `u`'s store pointer and stride per element.
Writing the expression into the loop by hand removes all of it and gains about
3%. The gap is two other things, shown by building C++ BUCHAR's way: `-fwrapv`
costs C++ about 15% - BUCHAR's wrapping integer arithmetic leaves `// 2` a
signed division with a sign correction where clang, proving the product
non-negative, shifts once - and `-fwrapv -fno-unroll-loops` together bring C++
to BUCHAR's speed. Wrapping is the language contract. Whether the missing
unrolling is `BUCLE/OPT-2` is not established: `--lto` leaves the figure where
it is.

## `nbody`

The Benchmarks Game program: the Sun and four Jovian planets, symplectic
integration with `dt = 0.01`, energy before and after. A body is a record of
seven `float` fields in `array[body, 5]`, passed by `ref` and updated as
`bodies[i].vx -= ...`. Energies as `int(energy * 10^12)`; the three lanes agree
exactly at every size, and C++ reproduces the published energies at 0, 1000 and
50 000 000 steps.

**The probe passed**: `advance`'s optimised IR has no copy of a record, no ARC
call, no bounds check and no call but `sqrt`, and loads each field once per
pair. BUCHAR runs 1.22-1.28x C++, and all of it is vectorization: clang's SLP
vectorizer packs `(x, y)` and `(vx, vy)` into two-wide operations. C++ built
with `-fno-slp-vectorize` runs at BUCHAR's speed, and BUCHAR built with `--lto`
runs at C++'s with identical energies.

The first BUCHAR lane failed to compile: `e` is a reserved constant, as the
campaign specification warns. The energy accumulator is `total` in all three
lanes.

## `BUCLE/OPT-2` - the middle end runs without a target

`runMiddleEndPipeline` builds `default<O2>` with no `TargetMachine` and LLVM's
default `PipelineTuningOptions`, so the cost model is generic and the SLP
vectorizer does not run. `BUCLE/OPT-1` chose the first deliberately, to keep
`bucle run` and `bucle compile` alike, and recorded it as a risk; this phase
measured it. A check-free `int` sum over a `dynarray`
(`local/playground/buchar/benchmark3/vec_probe.bu`) stays scalar in BUCLE's
`-O 2` output; `opt -passes=loop-vectorize` on that output vectorizes it eight
wide given an x86 triple and not at all without one. On BUCLE's `-O 0` IR of
`nbody`, `default<O2>` produces 0 vector instructions without SLP and 21 or 191
with it, generic and x86 respectively.

Consequences recorded as constraints: the entry is in `docs/todo.md` with its
gate open; `6-8` now says removing the checks alone vectorizes nothing; the
directory README no longer claims neither compiled lane has an optimisation
the other lacks; `heat2d`'s README names `OPT-2` beside `6-8`; and `matmul`
waits for both.

## Files changed

- `benchmarks/cross_language/driver.py` - the oracle lane.
- `benchmarks/cross_language/README.md` - the two benchmarks, the oracle rule,
  and the optimiser difference.
- `benchmarks/cross_language/heat2d/README.md` - `OPT-2` beside `6-8`.
- `benchmarks/cross_language/spectralnorm/` - `spectralnorm.bu`,
  `spectralnorm.cpp`, `spectralnorm.py`, `spectralnorm_reference.py`, `run.py`,
  `README.md`, new.
- `benchmarks/cross_language/nbody/` - `nbody.bu`, `nbody.cpp`, `nbody.py`,
  `run.py`, `README.md`, new.
- `docs/todo.md` - `BUCLE/OPT-2`; the campaign's queue entry under BUCHAR-6
  with the link to its specification; the `6-8` constraint; the BUCHAR-6
  preamble pointing at this log.
- `docs/languages/buchar/design_visions_and_plans.md` - `DG-BENCHMARK-3-A`.
- `docs/references/development/python_tooling_reference.md` - rows for the two
  drivers; the driver row names the oracle lane.
- `docs/references/phases/buchar-benchmark.md` - status, the delivered table,
  the constraints this phase found, and the recommendation; the two delivered
  entries moved out.
- `docs/references/development/logs/buchar-benchmark-3.md` and
  `buchar-benchmark-3.spec.md` - this log and its specification.

## Generated files regenerated

`out/docs/phase_index.md` only. Both release trees were regenerated and rebuilt
at the start of the phase because their binaries predated four merged compiler
phases, `6-6` among them; no tracked product changed.

## Validated

- `spectralnorm/run.py --build dev` at 100, 1000 and 5500 and
  `nbody/run.py --build dev` at 1000, 1 000 000 and 50 000 000: every lane
  agreeing with its oracle, every oracle with the published values, exit 0.
- The same two on `--build stable` at 100 and 1000, and 1000 and 1 000 000:
  agreeing, exit 0.
- `chudnovsky` at 1000 and 10 000 digits, `heat2d` at 100 and 300, and
  `knucleotide` at 100 000 bases on the changed driver, Dev: agreeing, exit 0.
- The oracle path against fake lanes: a value off by 100 parts in 10^12 is
  `WRONG`, one off by half a unit passes, a crash is `FAILED`, a capped size
  is `SKIPPED`, and an oracle that fails, misses a published value, is capped,
  or is named beside a reference stops the run. Both benchmarks' published-value
  checks reject a corrupted energy or answer.
- The two C++ lanes under `-Wall -Wextra`: no warning.
- `python tests/docs/validate_agent_docs.py` and `git diff --check`: clean.

No harness run is owed: no compiler, generator or language input changed.

## Remaining risk

- The figures are one machine's. `nbody`'s ratio moved between 0.85 and 1.44
  across runs at 1000 steps, where a trial is under 0.1 ms; from 1 000 000
  steps up it held at 1.23-1.28.
- The attribution of `spectralnorm`'s gap rests on C++ variants matching
  BUCHAR's time, not on reading BUCHAR's machine code; the unrolling half is
  explicitly unresolved.
- The `vec_probe.bu` reproduction is untracked under `local/playground/`; the
  `OPT-2` entry states it in words as well.
