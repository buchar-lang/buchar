<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-27 - `simplify` is linear, not exponential, in the depth of nested quotients

**Commit:** `a42d60c7` (2026-11-11)

**Kind:** fix

`simplify` no longer redoes a nesting level's work once for every level above
it. A chain of twenty one-unknown symbolic blocks in `@solve` now takes 0.30 s
instead of 24 s, and a chain of forty takes 0.42 s. Every result is
byte-identical to what it was. No gate was needed, because the fix does not
depend on whether `simplify` is idempotent.

## Why it was exponential

`simplifyAdd` simplifies each summand, then gives a collected summand's
already simplified `rest` to `simplifyMul`, which simplifies it again.
`simplifyMul` does the same with a collected base and `simplifyPow`. So each
level ran the level below it twice. Measured on the Dev build before the
change: 16 blocks took 2.2 s and 18 took 7.3 s, about 1.8 times more per block.

## What changed

All in `languages/buchar/sem/src/symbolic_term.cpp`, around the public
`simplify`:

- **A memo for one outermost call.** It maps an input node to its result, and
  each entry keeps its input alive so a freed address cannot be reused by a
  different term. `simplify` reads only its immutable argument and no mutable
  state, so a second request for the same node gets exactly what the first
  computed. Leaves are not memoised, because simplifying one costs less than a
  lookup.
- **Structural sharing.** A result that matches its input in every field is
  returned as the input, by pointer, the way `substituteSymbols` and the
  rewriters already return a subtree nothing changed. Doubles are compared
  bit for bit, so `-0.` and `0.` stay distinct. The second pass asks about
  pieces of a result, and sharing makes those pieces nodes the first pass saw as
  inputs, so the memo answers them. Equal structure means an equal term, so
  sharing changes no result.

The old visitor body is now `simplifyNode`. Nothing else changed: the rules,
their order, and every caller.

## Why not skip the second pass

Skipping it returns the same term only if `simplify` is idempotent, which
nothing proves, and the phase entry made a moved golden a gate. A memo leaves
the second pass in place and makes it a lookup.

## Cases

- `t1426_simplify_nested_quotient_depth`: a chain of thirty one-unknown blocks
  with symbolic coefficients, printing its `@length`. It runs in about 1.5 s
  through the harness. With the old cost it would overrun the JIT lane's 30 s
  limit, which covers compilation.

## Validation

All three languages were regenerated before the first Dev build. Dev and
Stable built without warnings. On Dev under `--strategy parity`: BUCHAR compile
1857 passed, 0 failed, with no golden moved; then `t1426` passed on Dev and,
with `t1424` and `t1425`, on Stable. The 35 `@solve` cases passed with
`--deep`; 4 of them carry deep goldens. `test.py idempotence --language buchar`
matched all 66 indexed files. `check_examples.py --filter symbolic` passed all
8 examples.

Before Stable was rebuilt, its binary still held the old `simplify`. All 185
compile cases that use a symbolic operator were run through it and through Dev
with `bucle run`: stdout, stderr and exit code were byte-identical for every
case. Together they took 66.6 s before and 63.5 s after, so the memo costs
nothing on ordinary work. `t1425` went from 4.0 s to 0.96 s. Each timing was
one wall-clock run.

## Remaining risk

- **`sameStructure` lists every field of `Term`.** A field added to `Term`
  but not to it would let two different terms share a result. Its comment says
  so.
- **The memo lasts for one outermost call.** Each `@solve` answer is a
  separate call that simplifies the earlier answers again in linear time, so a
  chain of n blocks costs about n squared. That is fine up to `@solve`'s limit
  of 64 operands.
- **If `simplify` is not idempotent on some input,** the second pass misses
  the memo there and costs what it did before. The result is still exact.
