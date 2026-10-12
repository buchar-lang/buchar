<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-76 - silent wrong values in lowering: `uint64` orderings and reductions, global `variant` stores

Specification for one phase, now closed; its record is `buchar-1-76.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: closed (2026-10-12).** The maintainer resolved both gates: DG-1-76-A
makes all six comparisons between a `uint64` and a signed integer exact, and
DG-1-76-B adds `_u64` linalg kernels. The record is in
`docs/languages/buchar/design_visions_and_plans.md`. Classes K and L. This
phase absorbs the codes `1-74` and `1-77`, which earlier phase logs cite; those
codes are not reissued.

## Why one phase

All three defects print a wrong value with nothing diagnosed, and all three
are fixed in lowering rather than semantics. Parts 1 and 2 are one question -
whether a mixed `uint64`/signed comparison is exact, as DG-1-66-B made `min`
and `max` - asked of two sites; answering it once settles both. Part 3 shares
class L with part 2 and is gate-free, so it lands first.

## Part 1 - a `uint64` ordered against a negative `int` is below it (was `1-76`)

For `z: uint64 = 0` and `neg: int = -1`, `print(z < neg, neg < z)` prints
`true false`, and with `t: uint64 = 2^63`, `t < neg` is `true` while
`min(t, neg)` is `-1`. The orderings convert the signed operand to unsigned,
C's conversion and DG-1-52-A's rule; `min` and `max` choose exactly
(DG-1-66-B), so the two now disagree on one pair. Silent; Dev, `-O 2`.
Reproduction: `local/playground/buchar/1-66/order.bu`. Found by `BUCHAR/1-66`.
Class K: core `impl_emit_binary_op`'s unsigned predicates. Gate: make a mixed
ordering exact - a negative signed operand first, then an unsigned compare, as
core `min`/`max` do - or keep C's conversion and document the disagreement.

## Part 2 - `minimum` and `maximum` of a `uint64` vector compare signed (was `1-77`)

For `v: vector[uint64, 2]` holding `2^63` and `2^62`, `print(minimum(v),
maximum(v))` prints `9223372036854775808 4611686018427387904`, the two
swapped. BUCHAR lowering calls `buchar_linalg_min_i64`/`_max_i64` in
`buchar_linalg_rt.c`, which compare `int64_t`; the result is typed and printed
`uint64`. Silent; Dev, `-O 2`. Reproduction:
`local/playground/buchar/1-66/reduce.bu`. Found by `BUCHAR/1-66`. Class L (the
reduction arm in `languages/buchar/lowering/src/lower_ops.cpp`), plus a new
unsigned kernel or an inline loop. Gate: probable - `_u64` kernels in the
linalg fragment, or the reduction lowered inline as DG-1-66-A did for `min`.
A vector has one element type, so part 1's mixed-sign question does not reach
it; only the kernel's signedness does.

## Part 3 - a global `variant` assigned inside a function stores the wrong value (was `1-74`)

`var g: variant = 0; def f() -> void: g = 1; :: f(); print(g);` prints `0`;
`g = 2.5` in `f` stops with *variant holds '<invalid>', expected '<invalid>'*,
and `let k: int = 1; g = k;` prints a denormal such as `7.0014e-312`. When `g`
held a heap string, `g = 1` in a function also leaks two blocks under
`--heaptrc`. The same assignment at top level, or to a local `variant`, is
correct. Same on Dev and Stable, `-O 0` and `-O 2`. Reproduction:
`local/playground/buchar/1-63/vg_int_only.bu`, `vg_float.bu`, `vg_var.bu`,
`var_reassign_fn.bu`. Found by `BUCHAR/1-63`. Class: probably L - the store
into a global's tagged-union slot from a function frame. Gate: none.

## Order and validation

Part 3 first, gate-free. Parts 1 and 2 wait for their gates, which the
maintainer can answer together. Part 1 enters class K, so the phase owes the
full suite of all three languages, which its package runs once.
