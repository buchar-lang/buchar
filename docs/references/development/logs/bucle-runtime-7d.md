<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME-7D - the non-finite contract

**Commit:** `ea866fe0` (2026-08-22)

Pins the non-finite contract and fixes the three defects that violated it. The
headline one is a compound: **every solver in the family could return
`ns_success` on an answer that was never a number.**

**How the compound worked.** A solver clears its solution vector, forms a
residual from it, and tests that residual's norm against a tolerance. Given a
caller's vector left non-finite by an earlier solve - the ordinary case when
workspace is reused, which is exactly what 7-2A made the family do - `_clear`
left it NaN, because clearing was spelled `scale_into(0., d, ref d)` and
`0 * NaN` is NaN. The residual then went all-NaN, and `norm` of an all-NaN
vector answered **0.0**. So `0.0 < tolerance` held on the first iteration and
the solver reported success. Both halves are measured directly; the composition
of them is what the two together produce.

**`norm` was wrong in two ways, not the one the phase recorded.** Measured
before the fix:

| input | answered | should be |
| --- | --- | --- |
| all NaN | `0` | `nan` |
| NaN mixed with finite | `nan` | `nan` |
| two infinities | `-nan(ind)` | `inf` |
| one infinity | `inf` | `inf` |

The all-NaN case is the recorded defect: every comparison against a NaN is
false, so the running maximum never fired, `scale` stayed 0, and the "nothing
but zeros" arm answered. The two-infinity case was **not** recorded and is
independent: the second infinity took the `else` arm, where `Inf/Inf` is NaN and
poisoned the running sum. Both need a whole vector of one kind to show, which is
why the mixed cases stayed right and the defects survived.

**`fill_into` and `copy_into` are new builtins.** Clearing and copying stop
being spelled as arithmetic. `fill_into` fixes a correctness defect - a multiply
by zero cannot clear a NaN or an infinity - while `copy_into` fixes only cost,
`1 * x` being exactly `x` for every `x` including NaN and `-0.0`, but a multiply
per element on what is a move. `fill_into` is the only kernel in the family that
reads neither element type nor length from an operand: it has no source, so both
come from the destination, and it is correspondingly the only one with no extent
comparison to make.

**The classifiers are arithmetic, and that is measured rather than assumed.** A
fragment has no door to `<math.h>`, so the tests are `v != v` for NaN and, for
non-zero `x`, `x * 0.5 == x` for an infinity. Both survive `-O2` at the
fragment's own flags, which do not include `-ffinite-math-only`. Each returns
the observed value rather than a synthesized one, so a NaN keeps its payload and
no infinity constant - and therefore no new header - is required.

**Adding a builtin is eight sites, and the eighth fails silently.** The two
description tables and the enum are not enough: `helpers.cpp` (string to enum),
`sem_ops.cpp` (enum to string), the language sem hook, and lowering all need it,
which is seven. The eighth is the fragment's symbol vector in
`buchar_runtime.cpp`, and omitting it builds clean, links clean, and fails only
when a program calls the builtin, as a JIT `Symbols not found`. That is how it
was found here, and it is now recorded as a standing constraint in `todo.md`.

**Files changed** - `languages/buchar/lowering/runtime/buchar_linalg_rt.c` (the
`norm` contract and the four new kernels),
`languages/buchar/runtime/buchar_abi.json`,
`languages/buchar/lowering/src/buchar_runtime.cpp`,
`include/bucle/compiler/sem/builtin.hpp`, `src/compiler/sem/helpers.cpp`,
`src/compiler/sem/ops/sem_ops.cpp`, `languages/buchar/sem/buchar_sem.json`,
`languages/buchar/sem/src/json_hooks.cpp`,
`languages/buchar/lowering/src/lower_ops.cpp`,
`languages/buchar/stdlib/sparse.bu`, and
`tests/runtime/runtime_abi_baseline.json`, plus
`docs/references/phases/bucle-runtime.md` and `docs/todo.md`.

**Generated files regenerated** - `bucle gen --language buchar` followed by
`bucle submit --language buchar --what all`, 66 files promoted, of which
`languages/buchar/sem/src/package.cpp` is the one that changed - the two new
builtin names and their return types. The ABI headers are build artifacts. The
baseline is re-recorded and the diff is exactly four added entries, 244 symbols
to 248.

**Validated** - both release presets built. BUCHAR compile parity 787/787,
PASCALLI 99/99, BUBAS 15/15, all 0 failures and no golden churn - the new
builtins are identifiers rather than lexer terminals, so no `id=NNNN` in an
error golden shifted. Runtime ABI audit OK, 250 described against the
re-recorded 248-symbol baseline; `--check-runtime-fragments` 21/21 under JIT;
runtime ownership invariant holds; fragment CRT-surface audit holds;
regeneration idempotence OK for all three languages and Dev/Stable equivalence
holds; `validate_agent_docs.py` OK; `git diff --check` clean. End to end: a CG
solve handed a solution vector of NaNs now clears it and returns the exact
answer, where the composition above would previously have reported success
without touching it.

**Cases t807-t812**, covering this slice and 7-C's, the block from `t806` having
been assigned after both landed. `t807` pins the whole `norm` table including
the ordering cases a NaN and an infinity make together; `t808` covers both new
builtins, including that a move preserves a NaN rather than manufacturing or
destroying one, and that `fill_into` takes its length from the destination even
after a resize; `t809` is the compound solver failure, from a poisoned vector
through to the exact answer, on two solvers; `t810` extends 7-B's extent trap to
`copy_into`; `t811` and `t813` are the semantic diagnostics. `t812` is 7-C's
alloca hoist,
and its teeth were checked rather than assumed - reverting the hoist and
rebuilding makes it produce no output at all, against a golden of two numbers.

**The pair's diagnostics name the mistake rather than the requirement.**
`fill_into` and `copy_into` are easy to reach into the wrong half of - the first
broadcasts one number, the second copies a vector - and the first version of
each diagnostic only restated what the builtin required, leaving the reader to
deduce that a vector first argument meant they wanted the other one. Both now
say so: passing a vector to `fill_into` points at `copy_into`, and passing a
scalar to `copy_into` points back. This came from the maintainer reading `t811`
and finding the program plausible and the message unhelpful, which it was.

**A defect found while writing them, outside this slice.** BUCHAR lowers `!=` on
reals to `fcmp one` - *ordered* not-equal - so `nan != nan` is false, and
`nan == nan` is false as well. The two cannot both be false if `!=` is the
negation of `==`, so this is an internal inconsistency rather than only a
departure from IEEE 754, and with no NaN-testing builtin either it leaves a
BUCHAR program no idiomatic way to detect a NaN. It is recorded as a constraint
on `7-J`, which owns the arithmetic and floating-point contract, and not fixed
here: changing a comparison operator's meaning language-wide is not this slice's
to decide. The cases work within the semantics as they are, asserting through a
pair of ordered comparisons - a value neither `< 1.` nor `>= 1.` is unordered
against 1., which for a real is exactly the NaN case.

**Remaining risk** - `_copy_into` in `sparse.bu` is now a thin
alias for the builtin and was kept only to avoid churning 34 call sites; it
should go when something else touches them. The contract is stated for `norm`,
`fill_into` and `copy_into`, which are the kernels that violated it - `dot`,
`matvec` and the sparse kernels propagate non-finiteness through plain
arithmetic and were checked to need nothing, but they have no case of their own.
Nothing in the contract addresses signalling NaNs or the FP environment; that is
7-J's, along with the `fcmp one` defect above.
