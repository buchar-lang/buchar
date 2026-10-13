<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/BENCHMARK-6 - matmul and lu

Specification of a closed phase. Log: `buchar-benchmark-6.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

The entry below is the campaign specification's, as it stood when the phase
was scheduled; the campaign's shared rules and the benchmarks still to come
remain in `docs/references/phases/buchar-benchmark.md`. The maintainer resolved
both gates as recommended, as `DG-BENCHMARK-6-A` and `-6-B` in
`docs/languages/buchar/design_visions_and_plans.md`. The probe's question -
why the loop's ranking against C++ inverts between `n = 300` and `n = 1000` -
is answered in the log and in `benchmarks/cross_language/matmul/README.md`.

## `matmul` and `lu` - loops against the runtime's product

**Measures** two kernels over `matrix[float, n, n]`: the product `C = A B` as
a hand-written triple loop against C++'s, and against BUCHAR's own `a * b` -
whether a BUCHAR programmer should write the loop at all - and an LU
factorisation without pivoting as a second access pattern, row updates
shrinking with `k`.

**Two benchmarks, not one.** The driver reads one `seconds` per program, and
BUCHAR has no dense factorisation to set beside the loop - the `direct_*`
builtins take a `sparsematrix` and keep their factors opaque - so a program
timing the product then the LU could not give the operator lane a comparable
figure. The phase delivers `benchmarks/cross_language/matmul/` and
`benchmarks/cross_language/lu/`, each with its record and its page; they share
the fill below and the NumPy reference library.

**The fill.** `fill(n, seed)[i, j] = float((7 i + 3 j + seed) % 10 + 1)`, the
values 1 to 10, no zero. `A = fill(n, 1)`, `B = fill(n, 4)`. Every product is
an integer below 2^53, so every lane's `C` is exact, NumPy's included. The
runtime's product skips the row update for a zero `a[i, p]`; a fill with zeros
handed the operator lane work the loops do not skip.

**The checksum.** `sum over i, j of M[i, j] * float((i + 2 j) % 5 + 1)`, in
index order, by a plain loop in every program and the reference, outside the
timed bracket, printed with `int`. For `matmul` it is an exact integer below
2^53 at `n = 1000`.

**`matmul`.** A trial is one call that allocates `C` and fills it, in `i-k-j`
order: `for i: for p: let aip: float = a[i, p]; for j: c[i, j] += aip * b[p, j]`.

| Lane | Source | Form |
| --- | --- | --- |
| BUCHAR | `matmul.bu` | the loop over `matrix[float, n, n]`, `var c: matrix[float, n, n]` declared in the call |
| BUCHAR (operator) | `matmul_operator.bu` | `return a * b;` - drawn as a BUCHAR variant |
| C++ | `matmul.cpp` | the loop over a flat `std::vector<double>`, allocated in the call |
| Python | `matmul.py` | the loop over lists of lists |
| NumPy (reference) | `matmul_reference.py` | `a @ b` |

**`lu`.** The matrix is `fill(n, 2)` with each diagonal entry replaced by the
sum of its row's absolute values plus 1, strictly diagonally dominant, so no
pivoting is needed. A trial copies it and factors the copy in place, right
looking: `for k: for i > k: a[i, k] = a[i, k] / a[k, k]; let l: float =
a[i, k]; for j > k: a[i, j] = a[i, j] - l * a[k, j]`. The checksum is over the
factored matrix, printed as `int(x * 10^6)`.

| Lane | Source | Form |
| --- | --- | --- |
| BUCHAR | `lu.bu` | the loop over `matrix[float, n, n]` |
| C++ | `lu.cpp` | the loop over a flat `std::vector<double>` |
| Python | `lu.py` | the loop over lists of lists |
| NumPy (reference) | `lu_reference.py` | `for k: a[k+1:, k] /= a[k, k]; a[k+1:, k+1:] -= numpy.outer(a[k+1:, k], a[k, k+1:])` |

**Check.** Exact, in both benchmarks. Each element of the factored matrix goes
through the same updates in the same `k` order whatever the loop order, so the
loops and NumPy's rank-1 updates give the same bits; if a lane's last bits
differ after all, its README says why and the check becomes relative 1e-12.

**Sizes.** `n` of 100, 300 and 1000 for both; the pure-Python lanes stop at
300.

**Probe, answered.**

- `a * b` on `matrix[float]` is `buchar_linalg_matmul_f64`, a C fragment
  (`languages/buchar/lowering/runtime/buchar_linalg_rt.c`) built `-O2
  -ffp-contract=off -fwrapv -march=x86-64-v3`: a zero-fill, then the same
  `i-k-j` loop over `restrict` operands, nothing fused. Its result is
  allocated per call by `buchar_linalg_alloc_result`, which is why every loop
  lane allocates `C` in the call too; there is no `matmul_into`.
- The BUCHAR loop compiles with every access hoisted (6-3) and vectorizes (116
  `<4 x double>` operations); its `let aip: float` is a keyword type, clear of
  the `6-10` defect.
- With the zero-free fill, smallest of three, two rounds: at `n = 300` C++
  4.7-5.2 ms, the BUCHAR loop 7.3-7.5 ms, the operator 6.0-6.8 ms; at
  `n = 1000` C++ 0.60-0.65 s, the BUCHAR loop 0.51-0.53 s, the operator
  0.48-0.66 s; NumPy 0.95 ms and 18 ms. The loop's ranking against C++
  inverts between the two sizes; the phase explains it from the IR before it
  publishes a ratio.
- NumPy's rank-1-update LU is bit-identical to the loop LU at `n = 50` and
  `n = 120`, and `a @ b` equal to the loop product, on the probe's data.

**Gates.**

- **The LU reference (`DG-BENCHMARK-6-A`).** (a) NumPy's rank-1 updates, as
  above - the library already required, tuned as its users write it, and
  bit-identical, so the check stays exact; (b) `scipy.linalg.lu_factor` - a
  second third-party library, and a pivoting LAPACK factorisation whose
  factors differ from the lanes' and could be compared only through a
  solve; (c) no reference row, the C++ lane as oracle (`DG-BENCHMARK-3-A`).
  Recommended: (a). The probe removed the reason the original entry had to
  ask for SciPy.
- **Two benchmarks in one phase (`DG-BENCHMARK-6-B`).** (a) `matmul` and `lu`
  as two directories in this phase, as above; (b) two phases; (c) one
  benchmark timing the product only, the LU dropped. Recommended: (a); they
  were specified together and share the fill and the reference library.
