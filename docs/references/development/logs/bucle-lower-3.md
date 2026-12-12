<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/LOWER-3 - unary minus on a real is IEEE negation, and the program-target vocabulary is re-recorded

**Commit:** `457438da` (2026-10-14)

Two queue entries closed under one phase at the maintainer's request. They meet
at the audit: the negation fix changes codegen, so the program-target
vocabulary had to be re-recorded after it, and the queued `shlb` drift was
that same re-record. Specification:
[bucle-lower-3.spec.md](bucle-lower-3.spec.md).

## Unary minus subtracts from `-0.0`

Every real `-x` lowered as `0.0 - x`, which gives `+0.0` for `x = +0.0`. IEEE
negation gives `-0.0`, so `-x` and `-1. * x` disagreed, and `1. / -x` printed
`inf`. Reproduced on this branch's base in all three languages, at `-O 0` and
`-O 2`, and in BUCHAR's complex negation, both components.

**The probe held, so no gate.** `Builder::const_f64` emits one instruction per
call and does not intern by value, nothing but the printer and `bir_to_llvm`
reads `immF64`, and `bir_to_llvm` passes it to `llvm::ConstantFP::get`, which
keeps the sign. Neither semantics nor the symbolic VM folds it away: the BIR of
a symbolic `expr flip(x) = -x` carries `const.f64 -0`, and the `-O 2` LLVM shows
`fneg double`. `DG-LOWER-3-A`'s `neg_f64` op was not needed.

The six sites now subtract from `-0.0`, which is exact negation for every `x`,
zero, finite, infinite and NaN alike:

| Site | File |
| --- | --- |
| core real `-` (Tier A, both modes) | `src/compiler/lowering/ops/lower_ops.cpp`, `impl_emit_unary_op` |
| symbolic real `-` | `languages/buchar/lowering/src/lower_ops.cpp`, `lower_symbolic_body_with_subst` |
| symbolic complex `-` | same file, `buchar_symbolic_complex_negate` |
| complex `-` | same file, `impl_buchar_lower_unary_op` |
| PASCALLI unary `-` | `languages/pascalli/lowering/src/bir_lowerer.cpp` |
| BUBAS unary `-` | `languages/bubas/lowering/src/bubas_lower_ops.cpp` |

A sweep for any other `0 - x` real negation, the generator and the dynamic
interpreter included, found none. **No existing golden moved** in any suite,
as the specification predicted: no case printed a negative zero, and no deep
golden negated a real.

## `shlb` is the narrow-integer rule, and is pinned

`shlb` (x3) is `d0 /4`, SHL r/m8 by one, an 8086 instruction. All three are in
`main`, none in the runtime module: the in-memory doubling of a byte-wide slot
for `x *= 2`. That is two top-level `int8`/`uint8` globals in
`t1141_aug_assign_means_its_binary_spelling`, and `s[0] *= 2` in
`t1236_narrow_augmented_assignment_in_bounds`. A narrow integer is stored at
its declared width (DG-1-68-A), so a byte shift of the stored value is the
intended code.

## The re-record: +4, -6

`--write-baseline` over the default, ThinLTO and FullLTO builds writes 268
mnemonics, down from 270. Each addition was traced to its configuration and
read by its bytes. The EVEX scan found no `0x62` instruction in any
configuration.

| Mnemonic | Encoding | Extension | Where |
| --- | --- | --- | --- |
| `shlb` | `d0 25 ..` / `d0 20` | base x86 | default build, `main`, `t1141` (2), `t1236` (1) |
| `vpinsrd` | `c4 c3 51 22 .. 01` | AVX (PINSRD) | ThinLTO only, `main`, `t1285_list_append_plain_element` |
| `vpmovzxdq` | `c4 e2 7d 35` (ymm) | AVX2 | ThinLTO only, same `main` |
| `vblendps` | `c4 e3 7d 0c .. fc` (ymm) | AVX | FullLTO only, `main`, six FDM cases (`t1078`, `t1080`, `t1081`, `t1082`, `t1100`, `t1102`) |

**None of the three LTO additions is this phase's.** `t1285` came with
`BUCHAR/6-13`, after the last re-record, and its only negation is an integer
one. For `vblendps`, the six old lines were put back temporarily and the Dev
build rebuilt. FullLTO of `t1078` and `t1080` still emitted it, so it is
optimizer drift since `BUCLE/ABI-4`, which had removed it. Removed: `vperm2f128`,
`vpermilpd`, `vpermpd`, `vpinsrb`, `vpmovmskb`, `vpsllw`. Nothing emits them
in any configuration now. They were not attributed one by one; a removal only
narrows the gate.

## Files changed

* `src/compiler/lowering/ops/lower_ops.cpp`,
  `languages/buchar/lowering/src/lower_ops.cpp`,
  `languages/pascalli/lowering/src/bir_lowerer.cpp`,
  `languages/bubas/lowering/src/bubas_lower_ops.cpp` - the six sites.
* `tests/buchar/cases/compile/t1294_real_negation_is_ieee_negation/` - real
  `+0`, `-0`, finite and infinity, against `-1. * x` and through `1. / x`; a
  `def`, a symbolic `expr`, and both complex negations; `--deep` goldens, the
  LLVM showing `fneg`.
* `tests/pascalli/cases/compile/real_negation_signed_zero/` and
  `tests/bubas/cases/compile/t123_unary_minus_signed_zero/` - the real cases.
* `tests/runtime/program_instruction_baseline.json` - re-recorded.
* `docs/todo.md` - both entries removed.
* `docs/references/phases/bucle-lower-3.md` moved to
  `logs/bucle-lower-3.spec.md`; this log.

## Generated files regenerated

`out/generated/` for buchar, pascalli and bubas before the first Dev build;
`out/docs/phase_index.md`. No tracked generated file changes: every edited
source is handwritten and compiled into both trees.

## Validated

* Dev and Stable rebuilt, no warnings.
* Probes in `local/playground/<lang>/lower3/`: `inf` before the change and
  `-inf` after it in all three languages, at `-O 0` and `-O 2`.
* Dev, `--strategy parity`: BUCHAR compile 1387/1387, PASCALLI compile
  272/272 and frontend 79/79, BUBAS compile 146/146 and frontend 30/30.
* Stable: the three new cases pass in each language;
  BUCHAR compile `--strategy hardcoded` 1387/1387.
* `check_program_target.py` on Dev: `--write-baseline` exit 0 over 3792
  programs, 7 import sets in the allowlist, 42002 unwind entries; then the
  default audit (259 mnemonics), `--lto thin` (256) and `--lto full` (257),
  each exit 0 on 1264 programs, all pinned. On Stable, the default audit:
  exit 0, 1264 programs, 259 mnemonics, all pinned.
* `validate_agent_docs.py`, `git diff --check`: pass.

## Remaining risk

* *A run-time zero is not distinguished from a folded one.* Each case reads
  its zero from a `var` that LLVM may fold at `-O 2`. IEEE folding gives the
  same answer as execution, and `t1294`'s `negate` body keeps a run-time
  `fneg`, but no case reads a zero the optimizer provably cannot see.
* *The vocabulary keeps drifting under LTO.* Three of the four additions are
  LTO-only, and the package protocol runs only the default audit. `vblendps`
  has now been added, removed and added again.
* *The six removals are unattributed.* Some may be this phase's: a vectorized
  `fneg` can need different shuffles from an `fsub`. A removal cannot hide a
  defect, but the record of why is missing.
