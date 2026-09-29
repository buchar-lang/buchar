<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/ABI-2 - re-record the two audit baselines, deliberately and once

**Commit:** `cf1cda94` (2026-09-29)

Two release gates failed on a clean checkout, and five phases in a row declined
to re-record because `--write-baseline` would absorb the others' attributions
under one commit. Both are now green on both trees. One was a reporting gate
doing its job; the other was hiding a defect in the tool that writes it, and
re-recording it as it stood would have committed nine names that are not ABI.

## The instruction vocabulary was a review queue, and every entry cleared

The queue entry named eight mnemonics. The audit now reports **fourteen** in
the default build - `divb`, `fldl`, `fstp`, `fstpl`, `fxch`, `movbeq`, `notb`,
`orw`, `rolw`, `sarb`, `shrxl`, `vcvtsi2sdl`, `vpcmpeqb`, `xorw` - and
`--write-baseline` adds six more reachable only under `--lto`: `popcntl`,
`vblendps`, `vcmpltpd`, `vcmpneqpd`, `vpinsrq`, `vpsrldq`. Twenty in all, and
every one is inside `x86-64-v3`.

**The obvious way to check that is wrong, and it fails silently.** Assembling
each mnemonic with `llvm-mc -mcpu=x86-64-v3` accepts all twenty - and the
negative control shows why that proves nothing: the same command also accepts
`vaddpd %zmm0, %zmm1, %zmm2`, `sha256msg1` and `vaesenc`, none of which is in
`v3`. Clang's integrated assembler at `-march=x86-64-v3` accepts `vaesenc` too,
and `llvm-mc -mattr=-avx` still assembles `vaddpd %ymm0`. An assembler encodes
what it is given; it does not gate on the target's feature set. Anyone
re-recording this baseline later should not reach for that check.

What does gate is the **code generator**, and that is the mechanism the whole
audit rests on. Measured: at `-march=x86-64-v3` LLVM emits no `zmm` even under
`-mprefer-vector-width=512`, while `x86-64-v4` emits it from the same source.
So the target string is the enforcement point, and three independent readings
agree it is intact:

1. Check 3 reads `x86-64-v3` from `pipeline.cpp`'s `kProgramCpuBaseline`, the
   sysroot `toolchain.json`, and the pinned baseline, and they agree.
2. The EVEX scan found **zero** `0x62`-prefixed instructions across 1145
   programs in each of the three build configurations. That rules out the whole
   AVX-512 and APX space by encoding rather than by mnemonic text.
3. The three extension-dependent additions encode as VEX or legacy, and each
   belongs to a named member of `v3`: `movbeq` → MOVBE (`48 0f 38 f0`),
   `shrxl` → BMI2 (`c4 e2 7b f7`), `vcvtsi2sdl`/`vpcmpeqb` → AVX/AVX2
   (`c5 fb 2a`, `c5 f1 74`). `popcntl` is POPCNT, already `v2`. The rest are
   base x86-64 integer and x87.

**Attribution, since deliberately absorbing it is what this phase is for.**
Seven - `fldl`, `fstp`, `fstpl`, `fxch`, `movbeq`, `shrxl`, `vpcmpeqb` - were
recorded by `pascalli-sem-fix-1b`. `rolw` is `BUCHAR/1-39`'s, from
`__builtin_bswap16` in `bucle_rt_sock_bind_loopback`. `vcvtsi2sdl` is
`BUCHAR/1-43`'s, BUBAS widening a 32-bit exit code. `notb`, `orw` and `xorw`
are carried by `bucle-repro-1` and `buchar-7-17`, which reproduced them on
Stable and declined; `divb` and `sarb` are first named in `buchar-1-43`'s list.
The six LTO-only mnemonics belong to `BUCLE/RUNTIME-14`'s recording pass, which
last wrote this file against 869 programs; it now covers 1642 cases.

## `read_sparse` was the second answer, and 1-42 had already fixed it

The entry asked whether `read_sparse` was a fourth `read_*` helper belonging in
the description, or an unintended global C name. It was the second, and it was
never a runtime symbol at all: it is the user's own BUCHAR function in
`tests/buchar/cases/compile/t1051_ref_record_equality_and_sparse/main.bu`,
which reached LLVM under its bare source spelling and was then classified
`bucle` by the harvest's `read_` prefix rule.

`BUCHAR/1-42` closed that class five days after the observation was recorded,
by giving every user declaration `__bucle.src.<len>.<name>`. It is an ancestor
of this branch, the case now emits `@__bucle.src.11.read_sparse`, and the name
appears nowhere in a fresh harvest. Nothing was owed here beyond confirming it.

## The same defect was still live, one prefix over

Re-recording the ABI baseline at that point would have committed 44 new
symbols, and **nine of them are not ABI**:

* Eight `bubas_fn_ANSWER`, `_AVG`, `_BUMP`, `_GETINT`, `_GETMESSAGE`,
  `_GETREAL`, `_GETSTRING`, `_SQ` - BUBAS user `DEF FN` functions from test
  cases. `read_sparse`'s exact class, recurring under BUBAS's own correct,
  injective mangling at `bubas_lower_ops.cpp`'s `"bubas_fn_" + fnName`.
* `bucle_net_failed` - a `static` helper inside `bucle_net_rt.c`, called from
  thirteen sites in that one fragment. File-local, so nothing can bind to it
  and it has no ABI to describe.

The repository already stated the rule for the first kind, in capitals:
`bubas_abi.json`'s audit note says *"The audit MUST NOT treat the `bubas_`
prefix as meaning `runtime symbol`"*, and supplies
`emittedNamePatterns: ["^bubas_fn_.*$"]`. **`check_runtime_abi.py` honoured it;
`harvest_runtime_abi.py` did not** - and the harvest is what writes the
baseline. An exclusion honoured only by the consumer still lets a test case's
user function into the committed ABI, where the next BASIC case that declares a
`DEF FN` churns a release artifact.

It was not hypothetical. Three such names - `bubas_fn_avg`, `bubas_fn_cube`,
`bubas_fn_sq`, the very ones that audit note cites - had been sitting in the
committed baseline since `BUCLE/RUNTIME-0`. The fix removes them.

**Linkage cannot substitute for the exclusion**, which is why `bucle_net_failed`
needed a decision rather than a filter. Measured over the fresh inventory: 83 of
544 harvested symbols are `internal` in every module that defines them, and they
include genuine runtime such as `buchar_arc_elem_retain`. An audit keyed on
`internal` would drop the ABI and keep the accidents.

So `bucle_net_failed` is excluded by name in `bucle_abi.json`, with an audit
note saying what it is and why describing it would be worse - a description
would claim an ABI it does not have. That is a second reason a name can carry a
runtime prefix without being runtime, and the schema's description of
`emittedNamePatterns` said only "generated user code", so the schema was
widened to the invariant it actually enforces rather than left to be stretched
silently.

## Files changed

* `tests/runtime/harvest_runtime_abi.py` - reads every description's
  `emittedNamePatterns` and drops matching names before they reach the
  inventory or the baseline; prints what it excluded, because an exclusion keeps
  a symbol out of a committed artifact and has to be as visible as what it
  removes. Now owns `DESCRIPTIONS` beside `SUITES`, so both shared tables have
  one owner and one direction of import. Docstring records what a runtime symbol
  is not, and why linkage does not answer it.
* `tests/runtime/check_runtime_abi.py` - imports `DESCRIPTIONS` rather than
  restating it, the way `check_program_target.py` already imports `SUITES`.
* `src/compiler/backend/runtime/bucle_abi.json` - excludes `bucle_net_failed`;
  audit note states it is a fragment-internal `static`, and records the 83/544
  measurement that rules linkage out as an alternative.
* `docs/references/architecture/runtime_abi.schema.json` -
  `emittedNamePatterns` now documents both kinds it covers, and states that the
  producer applies it too.
* `tests/runtime/runtime_abi_baseline.json` - re-recorded: **+35, -3, ~0**. The
  35 are `buchar_net_*` (17), `bucle_net_*` (11) and `bucle_proc_*` (7), every
  one carrying a description. The 3 removed are the pre-existing `bubas_fn_*`.
  500 symbols to 532.
* `tests/runtime/program_instruction_baseline.json` - re-recorded across the
  default, ThinLTO and FullLTO configurations per DG-RT14-E. 20 mnemonics added.

## Generated files regenerated

None. `gen_runtime_abi.py` reads only `owner` and `functions` from a
description, never `emittedNamePatterns`, `auditNotes` or `stateNotes`, so the
`bucle_abi.json` edit cannot change a generated header; the rebuild relinked on
the timestamp alone. All three language products were regenerated before the
first Dev build of the phase, per the stale-tree rule, and the Dev build was
clean.

## Validated

* `harvest_runtime_abi.py --check-baseline` - **OK, 532 symbols**, on Dev and
  on Stable.
* `check_program_target.py` - **exit 0** on Dev and on Stable: 1145 programs,
  7 import sets all within the allowlist, no EVEX instruction, 239 mnemonics all
  pinned, baseline agreement in all three places, link recipe exact. The 31
  pinned-but-unemitted mnemonics it reports are the LTO-only half of the union
  baseline, which is by design and not a failure.
* `check_runtime_abi.py` - OK against the committed baseline (537 described vs
  532) and against a fresh 1145-module inventory.
* `check_runtime_fragments.py`, `check_runtime_ownership.py`,
  `check_vocabulary_agreement.py`, `check_license_notices.py` - all pass, re-run
  after the rebuild.
* `validate_agent_docs.py` - OK. `git diff --check` - clean.
* No language harness run, and the reason is that the audits are stronger here:
  each compiled the entire corpus on both trees - 1642 cases, 1145 programs -
  and `check_coverage` passed, meaning no case failed to build without carrying
  `expect_error` or `harness.skip`.

## Remaining risk

* *The instruction baseline is a union across three build configurations, and
  only one is read per run.* `--write-baseline` records default + ThinLTO +
  FullLTO; an ordinary run reads one. So a mnemonic that only FullLTO emits is
  pinned but unverified on a default run, and the audit reports 31 such names as
  "no longer emitted" rather than checking them. That is DG-RT14-E's own design,
  but it means the file is looser than any single run proves.
* *The exclusion list is an allowlist for accidents, and it will need feeding.*
  `^bubas_fn_.*$` covers BUBAS's user functions by construction, but
  `bucle_net_failed` is named one symbol at a time. The next C fragment that
  adds a `static` helper carrying its owner's prefix will fail
  `--check-baseline` and need a reviewed line here. That is the intended cost -
  the alternative was filtering on linkage, which this log measures as unsound -
  but it is a recurring one until the `bucle_rt_v1_` rename removes the
  ambiguity by construction.
* *Nothing verifies that an excluded name is genuinely not ABI.* The patterns
  are trusted. A wrong pattern silently removes a real runtime symbol from the
  baseline, and `check_runtime_abi.py` would not catch it, because it applies
  the same exclusions. A cheap assertion - that no excluded name matches a
  described `legacyName` - would close it and is not implemented here.
* *`ai175_snapshot_save_load` writes artifacts to the repository root.* Running
  the corpus audit from the root leaves `energy.buex` and `force.buex` beside
  `CMakeLists.txt`, because that case's `@save`/`@snapshot` name bare relative
  paths while its siblings use `local/tmp/buchar_save_sink/`. It violates the
  artifact-policy rule that every emitted file lives under `local/` or `out/`.
  Not this phase's to fix and not fixed here; the two files were removed. It has
  no owner yet.
