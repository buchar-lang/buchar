<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME-15-LIBM - a program carries its own elementary functions

**Commit:** `dd6afcac` (2026-11-01)

Specification: [bucle-runtime-15-libm.spec.md](bucle-runtime-15-libm.spec.md).
What was built against it, what was measured, and the one acceptance step still
open: the cross-machine run, which needs the second recording machine (see
*Open*).

## Outcome

The seventeen transcendental `bucle_rt_*` doors no longer reach the C runtime.
They call `bucle_libm_rt`, LLVM libc at `llvmorg-22.1.8` vendored under
`third_party/llvm-libc` and compiled as the first C++ runtime fragment, and the
compiler folds constants with the same code built at the same target. A
program's numbers no longer depend on the `ucrtbase.dll` of the machine that
runs it, and `bucle run` and `--emit exe` compute with one implementation.

## Decisions

The specification left three choices open. Each went to the maintainer as a
gate with measurements, and each was approved as recommended.

- **The FMA path.** LLVM libc chooses its FMA or non-FMA algorithm at compile
  time from the target features. Over 2,000,000 inputs the correctly rounded
  functions give identical bits either way, but `atan` differs on 1.0% of
  inputs and `pow` on 0.07%. Chosen: the fragment and the compiler's folding
  copy are both `x86-64-v3`, so a fold and a run take one path. The compiler
  therefore needs an AVX2+FMA host to fold a transcendental constant. Rejected:
  both generic, which is portable but makes `sin` and `tan` 2.4x and `atan` 2x
  slower than the FMA path; and the fragment at v3 with a generic compiler,
  whose folds would differ from run-time values.
- **Several translation units.** `log2`, `log10` and `log1p` exist only as
  `src/math/generic/` sources, and the three define file-scope tables under one
  name, so the vendored code cannot be one translation unit. Chosen:
  `bucle_add_runtime_fragment` gains `UNITS`, each compiled under a
  `LIBC_NAMESPACE` of its own and joined with `llvm-link --internalize`, so no
  name in the bitcode is one the linker invented. That matters because a table
  whose address the code takes is RUNTIME-14 runtime state, owned by
  `program_runtime.obj` and bound by name, and `buildProgramRuntimeModule`
  refuses a `name.N`. Rejected: one namespace plus a core rule treating every
  fragment's local constant as a literal - smaller bitcode (231 KB against
  267 KB), but a change to RUNTIME-14 for every fragment.
- **Complex folds.** The symbolic evaluator folded complex `sin`, `cos`, `tan`,
  `exp`, `ln`, `sqrt`, `sinh`, `cosh`, `tanh`, `abs` and `arg` through
  `std::complex`, which reached the host's libm and, for `tan` and `sqrt`, used
  other formulas than the runtime's. Chosen: fold with `buchar_complex_rt.c`'s
  formulas over the vendored functions, and fold `sinh`, `cosh` and `tanh`,
  which have no runtime counterpart, through `-i sin(iz)`, `cos(iz)` and
  `-i tan(iz)`. Rejected: leaving them unfolded, which would stop the three
  hyperbolic functions compiling at all for a complex argument.

## What was found on the way

- LLVM libc's own status at the pinned tag was confirmed against the vendored
  sources, as `BUCHAR/7-23` asked: `libc/shared/math.h` lacks `pow`, `tan`,
  `log2`, `log10`, `log1p` and `hypot`, and there is no double `sinh` or
  `cosh`.
- Built without `LIBC_COPT_PUBLIC_PACKAGING`, `LLVM_LIBC_FUNCTION` defines only a
  namespaced C++ function and never the C symbol, so the vendored code cannot
  collide with the C runtime's `sin`.
- `LIBC_MATH_NO_ERRNO` and `LIBC_MATH_NO_EXCEPT` are required, not optional:
  without them the bitcode calls the C runtime's `_errno` and the
  floating-point environment. With them, and in overlay mode, the linked
  fragment leaves nothing undefined.
- `-ffreestanding`, which the specification named, breaks mingw-w64's
  `<fenv.h>` (`_SW_INVALID` undeclared), which LLVM libc reads for constants
  only. `-nostdinc++` takes its place: no libc++ header can be found, which is
  the property that matters, and the audit holds the bitcode to no C++ runtime.
- `LIBC_FULL_BUILD`, tried to keep mingw-w64's headers out altogether, still
  pulls in `<stdlib.h>` and leaves the overlay mode LLVM libc's `shared/` API is
  written for, so it was not used.
- The fold sites go beyond the specification's list: the complex arm of the
  numeric evaluator, the polar form in `symbolic_rewrite.cpp` (`std::arg` and
  `std::abs` of a complex value), and `std::cbrt` in `symbolic_poly.cpp`. All
  three now use the vendored code; `cbrt` is compiled into the compiler only,
  because no program computes it at run time.
- No LLVM intrinsic the fragment emits is a transcendental one. It uses `fma`,
  `sqrt`, `roundeven`, `fabs`, `copysign` and integer operations, so LLVM's
  constant folder, which evaluates `llvm.sin` and its kind with host math, has
  nothing of that kind to fold once the runtime is inlined.

## What changed

- `third_party/llvm-libc/`: 158 files, exactly the include closure of the
  functions used, unmodified, with libc's `LICENSE.TXT` and a `README.md`
  recording the tag, the archive and its SHA-256, and how the set was chosen.
- `src/compiler/backend/runtime/fragments/bucle_libm_rt.cpp`: the fragment,
  seventeen `extern "C"` entry points; `sinh` and `cosh` written over `exp` and
  `expm1`. `src/compiler/backend/runtime/libm/bucle_libm_config.h`: the LLVM
  libc configuration, force-included into every unit of both copies.
- `bucle_rt_platform.h`: the seventeen CRT declarations removed and the doors
  calling `bucle_libm_*`; no caller of a door changed.
  `runtime_fragment.cpp` registers the fragment straight after
  `bucle_math_rt`, so it links in the pass that declared it.
- `bucle_abi.json`: a `libm` domain with seventeen `internal` entries, and
  fourteen `bucle_math_*` symbols moved from `implementation: crt` to `bucle`.
  The schema's description of the field is updated, and
  `tests/runtime/runtime_abi_baseline.json` was re-recorded: the seventeen
  additions and nothing else.
- `CMakeLists.txt`: a `.cpp` fragment source builds with `clang++` as C++17
  with `-fno-exceptions -fno-rtti -nostdinc++` beside every C fragment flag;
  `UNITS`, `UNIT_NAMESPACE`, `INCLUDES` and `FORCE_INCLUDE`; and `bucle_libm`,
  the compiler's copy, built from the same sources with the same flags and
  linked through `bucle_runtime`.
- `include/bucle/compiler/backend/runtime/libm.hpp` and
  `src/compiler/backend/runtime/libm/libm.cpp`: `bucle::runtime::libm`, the
  compiler's door to the runtime's functions.
- Fold sites: `symbolic_term.cpp` (real and complex arms, `numericPow`,
  `powReal`), `symbolic_pass.cpp` (`^`), `symbolic_poly.cpp` (`cbrt`),
  `symbolic_rewrite.cpp` (polar form), `json_hooks.cpp` (a unit scale raised to
  a power) and `lower_ops.cpp` (four unit-conversion factors).
- `tests/runtime/check_runtime_fragments.py`: check 2 accepts a fragment
  raised for its FMA path, with `llvm.fma.f64` as the evidence; a new check 12
  holds a C++ fragment to the C fragments' source and bitcode rules and to no
  C++ runtime; the seventeen names leave `ALLOWED_CRT`, so a fragment that
  reached them again fails by name. `check_vocabulary_agreement.py` reads an
  `extern "C" { }` block as file scope.
- Policy and records: LA4 in `AGENTS.md`, `CLAUDE.md` and `GEMINI.md`;
  `engineering_constraints.md`; the tracked-result constraint in
  `docs/languages/buchar/stdlib_module_tree.md`; `PROVENANCE.md`; `COPYRIGHT`;
  `NOTICE`; `NOTICE-COMPILED-PROGRAM.txt`; `docs/legal/compiler-output.md`; and
  the summary `bucle licence` prints. The obligation the notices state is
  unchanged: the vendored code's licence is the runtime's.

## Goldens and results that moved

- `t1008_jit_crt_libm_agreement`: `1.56844` became `-1.48288`. The chaotic
  `sin`/`cos` map now prints LLVM libc's trajectory, and `bucle run` and the
  executable print it at `-O 0` through `-O 3`. The case's comment says why.
- `t1017_cxsym_real_domain_unchanged`: the fold of `sqrt(I)` is
  `0.7071067811865476 + 0.7071067811865475 * I`, the runtime formula's value.
  A run-time `sqrt(complex(0, 1))` from an input the compiler cannot see
  computes exactly that, under the old runtime and the new; the
  `std::complex` fold had disagreed with it.
- Examples: 73 result files across 14 examples - `data/02`, `data/03`,
  `math/01`, `math/04`, `pde/02`, `pde/03`, `pde/05` to `pde/09`,
  `symbolic/01`, `symbolic/04` and `symbolic/06` - re-recorded once by
  `check_examples.py`. Every change is in the last digits of a value or in
  plotted rounding noise, except `pde/06`'s deliberately unstable explicit run,
  which still diverges at step 28 but amplifies the last-bit difference into
  different numbers on the way (`max |u|` 17.7740 became 17.3870). A second
  run changed nothing.
- Generated example pages: `render_snippet_docs.py` regenerated the four that
  quote those results - `pde/03`, `pde/06`, `pde/09` and `symbolic/01` under
  `docs/languages/buchar/examples/` - and nothing else.

## Measurements

- **Fold against run.** At fourteen arguments where the UCRT and LLVM libc
  round differently, one per function, every constant the new compiler folds
  is LLVM libc's value, every constant the old one folded was the UCRT's, and
  the folded value minus the run-time value is 0 for all fourteen.
- **Benchmark.** One function per BUCHAR program, 20,000,000 iterations at
  `-O 2`, best of five, the empty loop's cost subtracted, Intel Core Ultra 5
  238V, the CRT build against the new one:

  | Function | C runtime | LLVM libc | Ratio |
  | --- | --- | --- | --- |
  | `sin` | 19.3 ns | 21.0 ns | 1.09 |
  | `exp` | 4.1 ns | 13.3 ns | 3.24 |
  | `pow` (`t ^ 2.5`) | 31.0 ns | 23.8 ns | 0.77 |

  Every printed result was identical between the two builds. `exp` costs 6.6 ns
  in isolation over the same arguments and 7.6 ns called out of line from the
  program's runtime object, so most of the rest is the cost of inlining it into
  the user's loop. Reported, not fixed, as the specification asks.

## Validation

- `bucle gen` for all three languages before the first Dev build; the Dev and
  Stable presets build, and the fragment bitcode is byte-identical between the
  two trees.
- The six language suites under `--strategy parity --build dev`: BUCHAR compile
  1812, BUCHAR frontend 201, PASCALLI compile 272, PASCALLI frontend 80, BUBAS
  compile 147, BUBAS frontend 30 - all passing after the two goldens above,
  which were the BUCHAR compile suite's only failures. The math and complex
  cases also pass on Stable.
- `check_runtime_fragments.py`, `check_runtime_abi.py`,
  `harvest_runtime_abi.py --check-baseline`, `check_runtime_ownership.py`,
  `check_vocabulary_agreement.py`, `check_license_notices.py`,
  `check_license_headers.py`, `validate_agent_docs.py` (after the example pages
  were regenerated) and `git diff --check` pass.
- `check_reproducible_paths.py` passes for the shipped binaries and the
  fragment bitcode, and fails on one installer staging file under
  `out/package`, written by a packaging run on 2026-10-20 and unrelated to this
  phase.
- `check_examples.py --build dev`: 56 of 56, twice, the second run changing
  nothing.

## Open

- **The cross-machine acceptance.** A kit holds the 46 example executables built
  on the Core Ultra 5 238V (Windows 11 26300, `ucrtbase` 10.0.26100.9711), their
  configs and inputs, the results this machine wrote, and the `t1008`
  executables at four optimization levels, with a runner that executes each
  exactly as `check_examples.py` does and compares every result byte for byte.
  On this machine it reports 452 result files identical and `-1.48288` from
  every probe. It has not yet been run on the i7-10700, and until it has,
  `pde/02`, `pde/07` and `pde/09` are not proved machine-independent.

## Remaining risk

- The compiler needs an AVX2+FMA host to fold a transcendental constant; on an
  older CPU it stops with an illegal instruction at that point. `--cpu native`
  on a CPU without FMA lowers the fragment's `llvm.fma` to the C runtime's
  `fma`, which is exact but slow and an external the CRT allowlist does not
  name.
- `exp` is about three times slower in a tight loop than the C runtime's.
- The specification's `-ffreestanding` was replaced by `-nostdinc++`, and the
  fragment is several translation units rather than one; both are recorded
  above and in LA4.
