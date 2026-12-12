<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/LIBM-FOLD - libm calls merge again, and fold with the program's own library

**Commit:** `8800aadb` (2026-11-05)

Since `BUCLE/RUNTIME-15-LIBM` the transcendental doors of `bucle_rt_platform.h`
call the program's own `bucle_libm_*` entry points instead of the CRT. LLVM
knows the CRT's `sin` and treats it as pure, and folds it on a constant. It
knows nothing about `bucle_libm_sin`. So `t583_libm_purity_cse`, which spells
`sin(x)` and `cos(x)` three times each, compiled to six calls, and
`pow(16, 1.5)` stayed a call. The non-deep harness does not compare LLVM IR, so
24 BUCHAR compile cases had stale `expected.ll` goldens and nothing reported
it.

The old fold could not simply be restored. LLVM folds a libm call on constants
only for the names it recognises, and computes it with the library of the
machine running the compiler, which is the fold *Engineering Constraints*
forbids: a transcendental value the compiler folds comes from
`bucle::runtime::libm`, never from `std::`. The old goldens' 64 for
`pow(16, 1.5)` and t583's constant were ucrtbase's values, not the program's.
The maintainer chose the replacement: an LLVM pass of the backend's own rather
than a fold in each language's lowering; entry points kept out of line so the
pass can see them; no fold on a host without AVX2 and FMA; and all seventeen
functions folded, every result included.

## Merging: the entry points are `const`

LLVM cannot infer purity from the bodies: LLVM libc reads the rounding mode
through a `static volatile float` (`FPUtil/rounding_mode.h`), and a volatile
access defeats every inference. So the 17 entry-point declarations in
`bucle_rt_platform.h` are now `BUCLE_RT_LIBM`, which is
`extern __attribute__((const))`. Clang copies the claim onto every call site
in the calling fragments as `nounwind willreturn memory(none)`, and the call
sites keep it once those bodies are inlined.

The claim holds under the program's floating-point environment.
`bucle_libm_config.h` compiles LLVM libc with no errno and no exception flags,
so nothing is written. The one thing read is the rounding mode: the default
round-to-nearest, under which every fragment and generated body is compiled
and which no door changes. LLVM makes the same assumption of the CRT's `sin`.

## Keeping the calls: the entry points are `noinline`

A wrapper small enough to inline - `exp`, `expm1`, `sinh`, `cosh` - vanished
into its caller before a constant reached it, leaving calls to LLVM libc's
internal functions, which carry neither the claim nor a name a fold could
recognise. `t916_complex_elementary` computed `exp(1)` and `expm1(1)` twice
each for that reason. `bucle_libm_rt.cpp` now marks all 17 definitions
`BUCLE_LIBM_ENTRY`, which is `__attribute__((noinline))`. The other 13 were
already out of line, so the cost is one call per `exp`, `expm1`, `sinh` and
`cosh` that is not folded.

## Folding: `LibmFoldPass`

`src/compiler/backend/llvm/libm_fold.cpp` replaces a call whose callee is one of
the 17 names, whose type is exactly `double(double)` or
`double(double, double)`, and whose arguments are all double constants with the
value `bucle::runtime::libm` computes. That library is the fragment's own
sources compiled into the compiler with the same flags and target, so the
folded constant is the value the program would compute, bit for bit, a NaN
included. Removing the call is safe because the function's value is all a call
produces. A worklist of `WeakVH` lets one folded call feed the next in the same
run. On a host without AVX2 and FMA the pass folds nothing, because
`bucle::runtime::libm` is v3 code; the call stays, so the value is still the
program's.

`opt_pipeline.cpp` registers it at the peephole extension point of every
pipeline it builds - emission, JIT and LTO pre-link - above `-O 0`. That point
follows each InstCombine of the function simplification pipeline, inside the
inliner's walk, so a constant that reaches a call only through inlining
(`trig(0.7)`) is there, and the InstCombine after it carries the folded value
on. `bucle_llvmopt` now links `bucle_libm`.

## Files changed

- `src/compiler/backend/runtime/fragments/bucle_rt_platform.h`: `BUCLE_RT_LIBM`
  on the 17 declarations, and the comment explaining it.
- `src/compiler/backend/runtime/fragments/bucle_libm_rt.cpp`:
  `BUCLE_LIBM_ENTRY` on the 17 definitions, and the comment explaining it.
- `include/bucle/compiler/backend/llvm/libm_fold.hpp`,
  `src/compiler/backend/llvm/libm_fold.cpp`: new.
- `src/compiler/backend/llvm/opt_pipeline.cpp`: `registerLibmFold`.
- `CMakeLists.txt`: `libm_fold.cpp` in `bucle_llvmopt`, which links
  `bucle_libm`.
- New compile cases `t1382_libm_fold_equals_run` (BUCHAR) and
  `t127_libm_fold_equals_run` (BUBAS); see *Validated*. PASCALLI has no
  transcendental function, so it has no such case.
- `t583_libm_purity_cse` reads its argument from stdin (new `stdin.txt`): on a
  literal every call now folds, and a golden with no call left shows no merge.
  Its `expected.sem.txt` and `expected.bir` move by that `input()` call alone.
- `expected.ll` of 27 BUCHAR compile cases (`t583`, `t746`, `t764`, `t916`,
  `t929`, `t931`, `t932`, `t933`, `t956`, `t957`, `t1171`, `t1172`, `t1185`,
  `t1264`, `t1279`, `t1280`, `t1281`, `t1283`, `t1286`, `t1294`, `t1297`,
  `t1298`, `t1323` and `t1327`, which had drifted since RUNTIME-15-LIBM, and
  `t585`, `t925` and `t951`, which had not) and of 32 BUBAS compile cases: every
  golden that names a `bucle_libm_*` symbol.
- `docs/references/development/engineering_constraints.md`: the fold pass, the
  two attributes a new entry point takes, and the host guard.
- `docs/todo.md`.

## Generated files regenerated

- `bucle gen` for all three languages with the Stable compiler before the first
  Dev build, because both binaries predated the `PASCALLI/FOR-BOUND` merge.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- **The defect, before any change:** on freshly built trees, `test.py run buchar
  compile --strategy hardcoded --deep --build dev` failed 24 cases, each on
  `expected.ll` alone.
- **Each step was audited before any golden was written**, per function,
  against the previous step's output, with attribute-group, metadata and
  string-constant numbers normalised:
  - *`const`:* in 19 of the 24 the only change was renumbered `puts` strings.
    In the other five it was a CRT name replaced by its `bucle_libm_*`
    counterpart, a host fold replaced by one call (`t583`, `t1171`, `t1172`),
    or `sinh` and `cosh` inlined from the fragment where they had been LLVM
    intrinsics. t583's six calls became two.
  - *`noinline`:* exactly the 27 BUCHAR and 32 BUBAS goldens that name libm
    moved, on `expected.ll` alone, and PASCALLI did not. In all 59 the entry
    points' attribute group gained `noinline`. In `t916` alone a body changed:
    `exp`, `sinh` and `cosh` became calls where LLVM libc's internals had been
    inlined.
  - *The pass:* the same 59 cases. 55 were identical to the `noinline` step
    function for function. In the other four, `main` lost exactly its
    constant-argument libm calls: `t1171` prints 64, `t1172` 8, `t583`
    `0x3FE7893CDE8D5E8B` (before it took its input from stdin), and `t916`
    folds every call in `main`. After the stdin change t583's `main` calls
    `bucle_libm_sin` and `bucle_libm_cos` once each.
  - Every stdout golden passed throughout.
- **The inputs of the new cases were found by search, not chosen.** For each
  function, random inputs were evaluated with ucrtbase 10.0.26100 through
  `ctypes` and with the program's library at run time. Each case input is one
  where the two disagree, so a fold made with the host's library prints
  `DIFFERS`. Every function has such an input; `ln` and `log10` needed 20,000
  samples, the others turned one up among short decimals, `expm1(1.)` among
  them. `t1382` also folds `ln(-1)`, `ln(0)` and `pow(0, -1)`.
- **The new cases' `expected.ll`:** `main` has no `bucle_libm_*` call on a
  constant, and one call per check on the value it read.
- **Builds:** Dev and Stable after the change, warning-free.
- **Complete `--strategy parity --deep --build dev`:**
  - BUCHAR compile 1814, frontend 203;
  - BUBAS compile 150, frontend 32;
  - PASCALLI compile 315, frontend 85;
  - `t938_bud_refuses_damaged` timed out once under concurrent load and
    passed alone.
- **`--strategy parity --deep --build stable`:** BUCHAR compile 1814; BUBAS
  compile 150.
- **Runtime audits:** `check_runtime_fragments.py`,
  `check_runtime_ownership.py`, `check_vocabulary_agreement.py` and
  `check_runtime_abi.py` passed.
- **Other execution paths:** `t1382` and `t127` under the JIT at `-O 0` to
  `-O 3`: 20 of 20 and 9 of 9 `same`. `t1382` as an exe with `--lto` (thin)
  and with `--cpu native`: 20 of 20.

## Remaining risk

- **Full LTO fails on any program that uses libm, and not because of this
  phase.** `--emit exe -O 2 --lto=full` stops with `LLVM ERROR: Associative
  COMDAT symbol '..._ZN13bucle_libm_rt...' does not exist`. It still fails with
  the `const` and `noinline` macros emptied and the pass unregistered, so it
  predates this phase. `-O 0 --lto=full` builds, and so does a program without
  libm. Reported for a `todo.md` entry.
- **The host guard is untested.** No machine without AVX2 and FMA was
  available; the language-level fold sites that call `bucle::runtime::libm`
  have no guard at all.
- **Only a call the pass sees folds.** LTO's link-time half runs inside lld's
  pipeline, not this one, so a call whose arguments become constant only once
  modules are linked stays a call. Its value is still the program's.
- **NaN payloads are not compared.** The cases test that a NaN folds to a NaN;
  BUCHAR has no bit cast to compare payloads, which `APFloat(double)` keeps.
