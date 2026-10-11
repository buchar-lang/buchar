<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/ABI-4 - the program-target audit reads `opt_pipeline.cpp` and its vocabulary is re-recorded

**Commit:** `eb9a026b` (2026-10-11)

`check_program_target.py` had failed on two counts since `BUCLE/OPT-2`, which
did not run it. Both are closed; the audit exits 0 on Dev in all three build
configurations and on Stable. Found by `BUCLE/OPT-3`.

## Check 3 read a file the constant had left

`OPT-2` moved `kProgramCpuBaseline` from `pipeline.cpp` to `opt_pipeline.cpp`,
so the JIT's middle end can tune for it without linking the LLD driver, and
check 3 reported "found none". `PIPELINE_SOURCE` now names `opt_pipeline.cpp`,
and the docstring, the diagnostics and the baseline's `note` that cited
`pipeline.cpp` follow it. The regular expression already matched the new
`constexpr const char*` declaration unchanged. `kProgramTargetTriple` is still
in `pipeline.cpp`, so the docstring's "target descriptor in pipeline.cpp" is
left alone.

## Every new mnemonic is inside `x86-64-v3`, judged by its encoding

ABI-2's warning holds: an assembler accepts instructions outside the target, so
assembling a mnemonic with `-mcpu=x86-64-v3` proves nothing. The review
therefore reads each mnemonic's bytes in the emitted objects. The EVEX scan
found no `0x62` instruction in any configuration, so every vector mnemonic
below is VEX-encoded, and its VEX form belongs to AVX or AVX2.

The default build added exactly the 15 the queue entry named:

| Mnemonic | Encoding sampled | Extension | Where |
| --- | --- | --- | --- |
| `jno` | `71 rel8` | base x86-64 | `program_runtime.obj` only: `buchar_dynarray_new_shaped`, `buchar_bud_reshape_dynarray`, 356 sites in 273 cases |
| `vcmpeqpd` | `c5 f9 c2 .. 00` | AVX | `main`, 3 cases |
| `vcmpneq_oqsd` | `c5 2b c2 fc 0c` | AVX | unit modules, 23 FDM cases |
| `vcvtdq2pd` | `c5 fe e6` (ymm) | AVX | `main`, 5 solver cases |
| `vmovlhps` | `c5 f8 16` | AVX | `main`, `t1082` |
| `vpackuswb` | `c4 41 39 67` (xmm) | AVX | `main`, 5 solver cases |
| `vpaddb` | `c5 39 fc` (xmm) | AVX | same 5 |
| `vpaddw` | `c4 41 39 fd` (xmm) | AVX | 2 of them |
| `vpmovzxbd` | `c4 42 79 31` (xmm) | AVX | same 5 |
| `vpmovzxbw` | `c4 62 7d 30` (ymm) | AVX2 | same 5 |
| `vpmullw` | `c5 3d d5` (ymm) | AVX2 | same 5 |
| `vpsrlw` | `c4 c1 3d 71 /2` (ymm) | AVX2 | same 5 |
| `vpsubb` | `c4 41 79 f8` (xmm) | AVX | same 5 |
| `vptest` | `c4 e2 79 17` | AVX | `main`, `t1051` |
| `vunpcklps` | `c5 f8 14` | AVX | `main`, `t1222` |

FullLTO added two more, neither emitted by the default or the ThinLTO build:
`btsq` (`4d 0f ab`, BTS r/m64, base x86-64; PASCALLI `set_char`) and
`vpextrd` (`c4 e3 79 16`, AVX's form of SSE4.1 PEXTRD;
`t975_bud_walked_stream`).

**The queue entry's attribution was half right.** Fourteen are vectorizer
output in program and unit modules, as it said. `jno` is not: it sits only in
the runtime module, in the overflow branch of a fragment's shape product.
`seto`, which the old baseline pinned, is no longer emitted in any
configuration; that the one replaced the other is plausible and was not
traced.

## The re-record removes seventeen names as well

`--write-baseline` writes what the three configurations emit now, so the diff
is **+17, -17**, and the vocabulary stays at 270 mnemonics. Removed:
`cmovbel`, `cmovsl`, `roll`, `seto`, `vblendps`, `vbroadcasti128`,
`vmaskmovpd`, `vpacksswb`, `vpbroadcastb`, `vpmaskmovq`, `vpmovsxdq`, `vpslld`,
`vpsrad`, `vpsrldq`, `vpunpckhqdq`, `vroundpd`, `vunpckhpd`. They accumulated
across every phase since ABI-2 recorded the file, not only `OPT-2`, and were
not attributed one by one. None is a lost case: `check_coverage` passed in every pass, so
each case that built before built again, and a name nothing emits any more
only narrows the gate. `vblendps` and `vpsrldq` are two of ABI-2's six
LTO-only additions.

## Files changed

* `tests/runtime/check_program_target.py` - check 3 reads `opt_pipeline.cpp`;
  four citations of `pipeline.cpp kProgramCpuBaseline` corrected.
* `tests/runtime/program_instruction_baseline.json` - re-recorded across the
  default, ThinLTO and FullLTO configurations per DG-RT14-E; `note` cites
  `opt_pipeline.cpp`.
* `docs/todo.md` - ABI-4 removed from the queue, the no-class list and the
  gate-free list. The P1 row and the "`ABI-4` opens P1" note are package
  bookkeeping the maintainer closes at the package's DOCS commit.
* This log.

## Generated files regenerated

`out/generated/` for buchar, pascalli and bubas before the Dev build, per the
stale-tree rule; `out/docs/phase_index.md`. No tracked generated file changes.

## Validated

* Dev and Stable rebuilt from this branch, clean.
* `check_program_target.py` on Dev, before the re-record: check 3 passes;
  check 2 fails on exactly the 15 named mnemonics; every other check passes.
* `--write-baseline` on Dev: 1745 cases per pass, 3648 programs over the three
  passes, exit 0 - no EVEX instruction, 7 import sets within the allowlist,
  39108 functions needing a `.pdata` entry all carrying one, link recipe exact,
  baseline agreement in all three places.
* `--lto thin` on Dev: exit 0, 257 mnemonics all pinned. `--lto full` on Dev:
  exit 0, 260 mnemonics all pinned. Both on 1216 programs.
* Default audit on Stable: exit 0, 1216 programs, 262 mnemonics all pinned,
  every other check passing.
* `validate_agent_docs.py`, `git diff --check`: VALIDATOR_RESULT.
* No language harness run: no compiler source changed, and each audit compiled
  the whole corpus with `check_coverage` passing.

## Remaining risk

* *A union baseline reads one configuration per run.* As ABI-2 recorded, a
  mnemonic only FullLTO emits - `btsq`, `vpextrd` - is pinned but checked only
  by an `--lto full` run, which the package protocol does not schedule.
* *The vocabulary now moves with every optimizer change.* 34 names moved
  between ABI-2 and this phase; a phase that touches the pipeline should run
  this audit before it closes rather than leave it red for the next.
