<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/INSTR-BASELINE-1 - the program-target instruction baseline admits the libm vocabulary

**Commit:** `19fabcd5` (2026-11-08)

`tests/runtime/check_program_target.py` failed its pinned-vocabulary check in
the default build, under `--lto thin` and under `--lto full`. Every other check
passed. `BUCLE/OPT-6` had last recorded `program_instruction_baseline.json`, and
`BUCLE/RUNTIME-15-LIBM` then compiled LLVM libc at x86-64-v3 into every program
that calls a transcendental. The audit is not part of the harness run, so
nothing reported the failure.

No compiler or checker source changed. Each new mnemonic was attributed to the
object, function and case that emits it before the file was re-recorded.

## The new mnemonics

27 mnemonics: 25 in the default build, plus `vpsrlvq` under thin LTO and
`vpsllvd` under full LTO. Every one of them is in x86-64-v3:

| Mnemonics | Extension |
| --- | --- |
| `vfmadd132sd`, `vfmadd213sd/pd`, `vfmadd231sd/pd`, `vfmsub213sd/pd`, `vfmsub231sd`, `vfnmadd213sd`, `vfnmadd231sd` | FMA3 |
| `lzcntl`, `lzcntq` | LZCNT |
| `tzcntq` | BMI1 |
| `vaddss`, `vsubss`, `vucomiss`, `vcvtsi2ss`, `vcmpneqsd` | AVX |
| `vpsllvd`, `vpsrlvq` | AVX2 |
| `shldq`, `shrdq`, `cmovgl`, `cmovpl`, `setp`, `setnp`, `subw` | base x86-64 |

The previous file already held BMI1, BMI2 and MOVBE forms (`andn`, `bzhi`,
`mulx`, `sarx`, `shlx`, `movbe`), so v3-only codegen was pinned before this
phase.

## Where they come from

The attribution wrapped the checker's own `scan_object` and ran its `main()`, so
the corpus, flags and LTO relink were exactly the checker's. Every occurrence
was mapped to a demangled function.

- **The libm fragment.** In all three modes, nearly all occurrences sit in the
  fragment's entry points (`bucle_libm_sin`, `_cos`, `_tan`, `_exp`, `_expm1`,
  `_log`, `_log2`, `_log10`, `_log1p`, `_pow`, `_hypot`, `_asin`, `_acos`,
  `_atan`, `_atan2`) or in LLVM libc functions inlined into them. All FMA,
  LZCNT, BMI1, scalar single-precision AVX, `shld`/`shrd`, `cmovgl`, `cmovpl`,
  `subw` and `setp` occurrences come from libm. So does `vpsllvd` under full LTO
  (`expm1`).
- **Ordinary codegen, three sites:**
  - `fdm_step_system` in the BUCHAR `pde.fdm` stdlib module: `setnp` and
    `vcmpneqsd`, in 27 FDM cases. `BUCHAR/7-22` (2026-10-31, after OPT-6) added
    floating `== 0.` and `!= 0.` tests to it. An unordered-aware `fcmp` lowers
    to `vcmpneqsd` when it feeds a select, and to `setnp` when it feeds a flag.
  - `main` of `pascalli/subrange_checked_stores_balanced`
    (`PASCALLI/ARRAY-BOUNDS`): one `shldq $0x3f` after a `mulxq`. This is the
    128-bit halving SCEV emits for a loop's closed-form sum.
  - `main` of `pascalli/char_literal_where_expected_balanced`
    (`PASCALLI/CHAR-LITERAL`), under thin LTO only: six `vpsrlvq`. They
    vectorise a `for` loop counting `c in letters` over a `set of char`. The
    loop broadcasts the bitmap's high qword, gives each lane its own shift, and
    masks and sums the bits. Only thin LTO sees the loop's constant bounds and
    the set together.

## Files changed

- `tests/runtime/program_instruction_baseline.json`: re-recorded with
  `--write-baseline` (default, thin and full, as a union). It goes from 278 to
  305 mnemonics: the 27 above were added and none removed. The diff is 27 added
  lines.
- `docs/todo.md`: the entry removed. The `### BUCLE infrastructure` heading
  stays, with the line "No scheduled section for now."

## Generated files regenerated

- `bucle gen` for all three languages with the Stable `bucle.exe`, before the
  first Dev build.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- Stable and Dev builds: passed, warning-free.
- Dev, `check_program_target.py` before the re-record: failed in each of the
  three modes, on the vocabulary check alone.
- Dev, `check_program_target.py --write-baseline`: 4701 programs over three
  passes, and all five checks passed.
- Dev, after the re-record, each mode on its own (1567 programs; 759 cases are
  error-diagnostic or skipped):
  - default: passed, with 290 mnemonics, all pinned;
  - `--lto thin`: passed, with 289;
  - `--lto full`: passed, with 297.

  Each mode reports the pinned mnemonics that only the other modes emit, as
  designed.
- `python tests/docs/validate_agent_docs.py`: one error, which predates this
  phase. `pascalli-lower-fix-1.md` still reads pending although `6a4cd54be`
  carries it, and `sync_log_metadata.py` repairs it. It was left for the
  maintainer.

## Remaining risk

- The audit is still not part of any harness run, so the next codegen shift
  will go unnoticed in the same way until someone runs it.
- The vocabulary is a union over the three modes. A mnemonic that one mode
  stops emitting stays pinned for that mode while another mode still emits it.
  This is the checker's design (DG-RT14-E), not a change made here.
