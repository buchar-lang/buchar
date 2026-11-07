<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/OPT-7 - an internalized fragment definition keeps its COMDAT

**Commit:** `00433d1a` (2026-11-07)

`--lto=full` failed to link any program that calls libm above `-O 0`:
`LLVM ERROR: Associative COMDAT symbol '_ZN13bucle_libm_rt…' does not exist`.
`-O 0`, ThinLTO, and a non-LTO build were unaffected, and so was a program
without libm. The defect dates from `BUCLE/RUNTIME-15-LIBM`, the first fragment
written in C++.

## The gate

None. The repair is confined to the fragment linker's internalization in
`src/compiler/backend/runtime/runtime_fragment.cpp`.

## The cause

Clang gives a C++ inline function or inline variable `linkonce_odr` linkage and
a COMDAT keyed on its own name. `bucle_libm_rt`'s units are linked with
`llvm-link --internalize`, which handles COMDATs, but its entry translation unit
keeps twelve such definitions (`quick_mul`, `quick_add`, `LOG_TABLE`, …) in the
fragment bitcode. `internalizeUnrequested` then set each to `internal` and left
its COMDAT on. No C fragment has a COMDAT, so the gap was invisible until a C++
fragment existed.

A local symbol that names a program-wide group is a contradiction, and full LTO
is where it surfaces. Above `-O 0` both the program module's inlinable runtime
copy and `program_runtime` carry the same internal definition in the same
COMDAT. The full-LTO IR mover renames the second colliding local, and the COFF
writer then emits a section associative to a key symbol that no longer exists.
ThinLTO keeps the modules apart, and at `-O 0` there is no inlinable copy.

## The change

`internalizeDefinitions` restates the COMDAT rule of LLVM's `InternalizePass`:
an internalized definition leaves its COMDAT, and a member of a COMDAT that
keeps an externally visible member is not internalized at all. Both hand
internalization sites use it: `internalizeUnrequested` and
`releaseRuntimeFragmentLinkageExemption`. The mixed-COMDAT branch is a guard; no
current fragment has a COMDAT with more than one member.

Twenty-nine LLVM goldens (one BUBAS, twenty-eight BUCHAR) held the libm
definitions. The deep run failed on exactly the predicted set - every
`expected.ll` declaring a `bucle_libm_rt` COMDAT - and on the `ll` observation
alone. Their diffs were audited mechanically: 253 `$… = comdat any` lines and
their blank separators removed, and the `comdat` token dropped from the 253
matching definitions. Nothing else moved; no stdout, semantic or BIR golden
changed.

## Validation

- Dev regenerated with the current generator, rebuilt warning-free; generator
  idempotence for all three languages.
- A BUCHAR program calling every libm entry point gives identical output at
  `-O 0`, at `-O 1`, `-O 2` and `-O 3` with `--lto=full`, with `--lto=thin`, and
  through `bucle run -O 2 --lto=full`. The unfixed Stable compiler fails it at
  `-O 2 --lto=full`.
- `test.py run bubas compile --case t127_libm_fold_equals_run --lto=full`
  fails on the unfixed Stable tree and passes on Dev. The harness `--lto` lane
  runs at the default `-O 2`, so it is the regression coverage; no case was
  added.
- All six suites under full parity, the compile suites with `--deep`:
  PASCALLI 86 + 328, BUBAS 32 + 150, BUCHAR 203 + 1818. Every case passed
  except the 29 above, which pass again with `--deep` after their update.
- `check_runtime_fragments.py`, `check_runtime_ownership.py`,
  `check_runtime_abi.py` and `harvest_runtime_abi.py --check-baseline` pass.
- `check_program_target.py --lto full` now builds all 1554 programs the
  non-LTO audit builds, and passes its CPU-baseline, import-table and unwind
  checks. Its pinned-vocabulary check fails, under `--lto full`, `--lto thin`
  and no LTO alike, with the same x86-64-v3 mnemonics (FMA, `lzcnt`, `tzcnt`,
  `shld`/`shrd`, scalar AVX). The unfixed Stable tree fails it identically under
  `--lto thin`. `program_instruction_baseline.json` was last recorded by
  `BUCLE/OPT-6`, before `BUCLE/RUNTIME-15-LIBM` brought in the x86-64-v3 libm
  code, so the drift predates this phase. It was not re-recorded here;
  `BUCLE/INSTR-BASELINE-1` owns it.
