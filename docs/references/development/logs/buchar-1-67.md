<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-67 - integer `^` is the repeated product, wrapped like `*`

**Commit:** `c42e1a23` (2026-10-11)

Before this phase, `int ^ int` was lowered as `bucle_math_pow(double, double)`
followed by an `fptosi`. The result was exact only up to 2^53, so `3^39`
printed `4052555153018976256`, eleven short. From 2^63 upwards the conversion
was LLVM poison: above `-O 0`, `var t: uint64 = 2^63` printed `1993867460608`
and `var f: float = 2^63` printed `6.95201e-310`. The integer power is now
computed in integers. Found by `BUCHAR/1-60`.

## Decision

**DG-1-67-A**, resolved by the maintainer as option A with sub-option A1. The
reasoning is recorded in `docs/languages/buchar/design_visions_and_plans.md`,
under *Integer powers*.

- **A:** `int ^ int` is exact. Past 2^63 it wraps modulo 2^64, as the repeated
  product does, which is the language contract's rule for integer arithmetic.
  The result type is unchanged (the promoting `int` of DG-1-40-A). As a
  consequence, `var f: float = 2^63` holds -2^63, and the real power is
  written `2.^63`.
- **A1:** a negative exponent gives the exact reciprocal truncated toward zero,
  which is what the binary64 path already computed. `0 ^ n` with `n < 0` is a
  compile error when the source states both operands. Otherwise it stops the
  program with `runtime error: '^' raises zero to a negative power`. That is
  the split DG-RT-J makes for a zero divisor. The compile-time half was added
  after the first review, at the maintainer's direction.
- Rejected: B, a runtime error on overflow, because `*` has no overflow check;
  C, a `float` result, because it retypes programs and is still inexact past
  2^53; and A2, a trap on every negative exponent.

## What changed

- **Core lowering:** the `^` arm of `impl_emit_binary_op`
  (`src/compiler/lowering/ops/lower_ops.cpp`) sends an integer base, integer
  exponent and integer result to a new `impl_emit_int_power`, before any
  binary64 path.
  - A proven non-negative exponent, read from `powerExponent` or from the
    folded constant as `impl_shift_count_constant` reads one, is unrolled into
    square and multiply. `n ^ 5` is three `mul`s and no call.
  - Any other exponent calls `bucle_arith_upow` for an unsigned 64-bit exponent
    and `bucle_arith_ipow` otherwise.
  - The result is passed through `reduce_to_type_width`, so a language whose
    `^` result is narrow is also correct.
- **BUCLE arith fragment:** `bucle_arith_rt.c` gains the two kernels.
  `bucle_arith_upow(i64, u64)` is square and multiply in `uint64_t`, where
  overflow wraps rather than being undefined. `bucle_arith_ipow(i64, i64, cstr)`
  handles a negative exponent and the zero-base stop. The kernels are in the
  arith fragment rather than `bucle_math_rt.c`, so that an integer power does
  not link the libm cluster. Both are described in `bucle_abi.json` and listed
  in the fragment's `provides` in `runtime_fragment.cpp`.
- **Core semantics:** `impl_sem_apply_binary_operator_typing`
  (`src/compiler/sem/ops/sem_ops.cpp`) refuses a zero base under a negative
  exponent when both are proven. It uses the same proof (`provenInt`) as the
  zero-divisor and negative-shift checks beside it, and the diagnostic is
  `zero raised to a negative power: the exponent of '^' is -1`. An unsigned
  exponent is never treated as negative. The maintainer approved a class-H
  edit in `json_hooks.cpp` for this, but the two existing provable-value
  refusals live in this core op, which runs in both modes. Only BUCHAR reaches
  it with `^`: neither PASCALLI nor BUBAS types `^` through
  `apply_binary_operator_typing`. So it went here and `json_hooks.cpp` is
  untouched.
- **Unchanged:** a `float` operand on either side, `complex` powers, matrix
  `^` and symbolic `expr` bodies. BUBAS lowers its own `bubas_pow`, and PASCALLI
  has no power operator.

## Files changed

- `src/compiler/lowering/ops/lower_ops.cpp`
- `src/compiler/backend/runtime/fragments/bucle_arith_rt.c`
- `src/compiler/backend/runtime/bucle_abi.json`
- `src/compiler/backend/runtime/runtime_fragment.cpp`
- `src/compiler/sem/ops/sem_ops.cpp`
- `tests/runtime/runtime_abi_baseline.json` - `bucle_arith_ipow` and
  `bucle_arith_upow`, the only rows added
- `tests/buchar/cases/compile/t1232_integer_power_exact_and_wrapping/`,
  `tests/buchar/cases/compile/t1233_integer_power_zero_negative_runtime/`,
  `tests/buchar/cases/compile/t1234_integer_power_zero_negative_errors/` - new
- `docs/languages/buchar/design_visions_and_plans.md` - DG-1-67-A
- `docs/languages/buchar/language_contract.md` - the integer power rule
- `docs/languages/buchar/authoring/buchar_ai_guide_master.md` and the
  regenerated `docs/languages/buchar/overview/buchar_ai_guide.md`
- `docs/todo.md` - the entry, its gate row and its class-K membership removed

## Generated files regenerated

- `out/generated/languages/{buchar,pascalli,bubas}` were regenerated before the
  first Dev build. They are untracked, and no canonical language input changed.
- `buchar_ai_guide.md` was regenerated by `render_snippet_docs.py`.
- `runtime_abi_baseline.json` was regenerated by
  `harvest_runtime_abi.py --write-baseline`, and its diff was checked row by
  row.

## Validated

- Dev, full parity: BUCHAR compile 1323/1323, PASCALLI compile 271/271, BUBAS
  compile 145/145, and BUCHAR, PASCALLI and BUBAS frontend 201/201, 79/79 and
  30/30. After the snippet regions were added, t1232's golden was refreshed with
  `--force` and `t123*` was re-run at parity: 5/5.
- Stable, after a rebuild, compile parity: BUCHAR 1323/1323, PASCALLI
  271/271 and BUBAS 145/145.
- After the compile-time refusal was added, with Dev and Stable rebuilt and
  t1234 added: Dev compile parity BUCHAR 1324/1324, PASCALLI 271/271, BUBAS
  145/145, and BUCHAR frontend 201/201. Stable compile parity BUCHAR
  1324/1324, PASCALLI 271/271, BUBAS 145/145.
- Runtime: `check_runtime_fragments`, `check_runtime_ownership` and
  `check_vocabulary_agreement` are clean. `bucle run --check-runtime-fragments`
  resolves 85/85. The harvest wrote 546 symbols, and `check_runtime_abi`
  reports 550 described symbols in agreement.
- Reproduction (`local/playground/buchar/1-67/`), checked at `-O 0` and `-O 2`
  against an independent Python computation: `3^39` is `4052555153018976267`;
  `2^63` is `-9223372036854775808`; `uint64` `2^63` is `9223372036854775808`;
  `3^40` is `-6289078614652622815`; `3 ^ (2^63 as uint64)` is 1. `0 ^ -2`
  exits with status 1.
- `python tests/docs/validate_agent_docs.py`: OK. The phase index lists
  `1-67` as `pending`. `git diff --check` is clean.

## Remaining risk

- **The compile-time refusal reaches only what the shared proof reaches.** A
  literal, a parenthesised or signed literal, or an immutable binding whose
  initializer folded. `let neg := -2` does not fold, so `zero ^ neg` is a
  runtime stop, and the 1-60 shift check has the same limit (`let k := -1`
  then `1 shl k`). Widening `provenInt` would change all three checks
  together.
- **The semantic folder still declines an overflowing power.** It does not
  fold a wrapped value. Lowering now computes that value, so the folded and
  run-time answers never disagree, but `let k := 2^64` is not a compile-time
  constant.
- **The symbolic VM still evaluates `^` in `double`**
  (`symbolic_pass.cpp`). That is `BUCHAR/1-64`'s subject: exact integer VM
  terms.
- **`print(b ^ k)` with two `uint8` operands warns
  `integer width mismatch (uint8 and uint8)`.** The warning comes from the
  promoting rule, which predates this phase, and t1232's
  `expected.compile_log.txt` records it.
