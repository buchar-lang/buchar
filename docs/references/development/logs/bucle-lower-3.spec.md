<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/LOWER-3 - unary minus on a real is IEEE negation

Specification of one open phase. Queue entry: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: specified, not scheduled.** Found by `BUCHAR/BENCHMARK-5`'s probe of
`symbolic_jacobian`, which compared a symbolic Jacobian's IR with a
hand-written one. Gate: none if the probe below holds; see *The fix*.

## The defect

Every lowering of unary minus on a real computes `0.0 - x`. That is not
negation: for `x = +0.0` it gives `+0.0`, where IEEE 754 negation - and C, C++,
Python and LLVM's `fneg` - give `-0.0`. `-x` and `-1. * x` therefore disagree,
and a sign of zero that matters downstream - `1. / -x`, `atan2`, a branch cut
of a complex function - is wrong.

Reproduced on the Dev tree at `b6a71a7a`, `-O 2`, with `x = +0.0` read at run
time:

| Language | `1 / -x` | `1 / (-1 * x)` | IEEE |
| --- | --- | --- | --- |
| BUCHAR | `inf` | `-inf` | `-inf` |
| PASCALLI | `inf` | `-inf` | `-inf` |
| BUBAS | `inf` | `-inf` | `-inf` |

## Where it is

Six sites, each `sub_f64(const_f64(0.0), x)`:

- `src/compiler/lowering/ops/lower_ops.cpp`, `impl_emit_unary_op` - the Tier-A
  op, which `src/compiler/dyn-lower/interpreter.cpp` and the generated engine
  (`src/gen/emit_lower_package.cpp`) both call, so both modes carry it;
- `languages/buchar/lowering/src/lower_ops.cpp`: the complex negation in
  `impl_buchar_lower_unary_op` and in `buchar_symbolic_complex_negate` (both
  components each), and the real `-` in `lower_symbolic_body_with_subst`;
- `languages/pascalli/lowering/src/bir_lowerer.cpp`, the unary `-`;
- `languages/bubas/lowering/src/bubas_lower_ops.cpp`, the unary `-`.

BIR has no negation op, which is why each site subtracts.

## What it costs

Correctness, not time: `fneg` and `fsub` cost the same. It surfaced as the only
difference between `@d`'s Jacobian, whose negations reach LLVM as `fneg`, and
the same Jacobian written by hand, whose `-x * y` became `fsub 0.0, x`. No
golden in any language prints a negative zero or pins `fsub double 0.0`, so the
fix is expected to move no expected output; one that moves is a program that
computed a wrong zero.

## The fix

**Probe first.** That a BIR `const_f64(-0.0)` reaches LLVM as `-0.0`: BIR must
not intern constants by value, since `-0.0 == 0.0`, and no semantic or
symbolic fold may turn `-0.0` into `0.0` on the way. Read the constant path in
`src/compiler/bir/` and the BIR-to-LLVM emitter, and confirm with
`print(1. / -x)` once a site is changed.

**If the probe holds**, each site subtracts from `-0.0` instead of `0.0`:
`-0.0 - x` is exact IEEE negation for every `x` - zero, finite, infinite and
NaN - and LLVM canonicalises `fsub -0.0, x` to `fneg x`. Six one-line changes
and no new op, so no gate: the language contracts do not distinguish the two
zeros anywhere, and every reference language negates this way.

**If it does not**, BIR needs a negation op of its own, `neg_f64`, emitted as
`fneg` - a new BIR op, a decision gate (`DG-LOWER-3-A`) under P3: the builder,
the verifier, the BIR printer and reader, the LLVM emitter, the dynamic
interpreter and the generated emitter, atomically.

## Parity

The core op runs in both modes by construction; the BUCHAR, PASCALLI and BUBAS
sites are each called from that language's dynamic lowerer and generated engine
alike. The parity gate proves it.

## Tests

One case per language, numbers assigned when the phase is scheduled: the
negation of a run-time `+0.0`, `-0.0`, a finite value and an infinity, each
printed and through `1. / x`, against `-1. * x`; in BUCHAR, a complex
`-complex(0., 0.)` too, whose components print the sign. `--deep` on the BUCHAR
case, so its LLVM golden shows `fneg`.

## Validation

Rebuild Dev; the complete compile parity suites of all three languages and the
PASCALLI and BUBAS frontend suites (the change is in shared lowering); every
changed golden reviewed as a corrected zero, never accepted wholesale.
