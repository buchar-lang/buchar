<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME-7K - the elementwise map family

**Commit:** `aa2057c5` (2026-08-23)

`DG-RT-K` resolved to option (a) and implemented: fifteen `<fn>_into(v, ref d)`
builtins over sixteen kernels, and the measurement the gate said nobody had
taken. The ABI baseline moves 277 to 293; no symbol was removed and none changed
signature.

**The family is a rule, not a list.** Unary, real to real, and already a
`bucle_math_*` leaf 7-I made owned. That admits `sqrt abs floor ceil sin cos tan
asin acos atan exp ln log10 expm1 log1p` and excludes exactly five of the
eighteen leaves - `pow`, `fmin` and `fmax` are binary, `round` and `trunc` land
in an int and have no real destination. The gate estimated "roughly thirteen";
the rule says fifteen, and the two the estimate dropped (`floor`, `ceil`) have
no principle separating them from `abs`. A later slice extends the family by
satisfying the rule rather than by arguing taste.

**The measurement splits the family in two, and the gate expected one answer.**
Interleaved, three passes each, same machine and session:

| Member | Working set | Kernel | Language loop | Ratio |
| --- | --- | --- | --- | --- |
| `sqrt_into` | 40000 (in cache) | 0.19 s | 1.34 s | 7.0x |
| `sqrt_into` | 4000000 (out of cache) | 0.57 s | 1.24 s | 2.2x |
| `exp_into` | 40000 (in cache) | 13.4 s | 13.7 s | within noise |

The gap is not the loop overhead option (d) assumed. Each body calls a
`bucle_rt_*` door rather than the `bucle_math_*` symbol - "share the door", the
mechanism `bucle_math_rt.c`'s header states and `pascal_sqrt` already uses - and
a door is `always_inline`, so `sqrt` becomes an instruction inside the loop and
then vectorizes at the fragment's `x86-64-v3` target: the emitted bitcode is
`llvm.sqrt.v4f64` over `<4 x double>`. The language's own
`for i in range(n): d[i] = sqrt(v[i]);` cannot reach that at any optimization
level, because since RUNTIME-1 the scalar builtin's leaf lives in
`program_runtime.obj` and is a call across an object boundary. `exp_into` is the
honest half of option (d)'s objection and it stands.

**Sixteen kernels for fifteen builtins.** `buchar_linalg_abs_i64` is the one
departure from the gate's "`f64` only", which is argued from transcendentals and
does not reach magnitude: the scalar `abs` returns `arg0`, so declining an int
vector would make `abs_into` the one member whose whole-vector form is narrower
than its per-element form.

**Structurally the family is `copy_into`; what it adds is an element rule.**
A rank-1 vector or `view` source, a `ref` rank-1 destination, the length taken
from the source and required of the destination by lowering (DG-RT-H), a stride
per buffer (7-F), and no `restrict`, `sqrt_into(v, ref v)` being a legal call.
The element rule is why the family is typed in the semantic hook rather than
left to the generic compatibility check: `sqrt` halves the destination's
dimension, `abs`/`floor`/`ceil` preserve it, and the eleven transcendentals
require it absent on both sides - BUCHAR-DIM6 applied per vector.

**One membership authority, two single-purpose tables.** `isMapIntoBuiltin` in
`include/bucle/compiler/sem/builtin.hpp`, with the enumerators contiguous so it
can be. The semantic hook indexes its own table for the diagnostic spelling and
the three dimension classes; lowering indexes its own for the kernel stem. The
two are not copies and neither can silently disagree about who is a member.

**Files changed.** `include/bucle/compiler/sem/builtin.hpp`,
`src/compiler/sem/helpers.cpp`, `src/compiler/sem/ops/sem_ops.cpp`,
`languages/buchar/lowering/runtime/buchar_linalg_rt.c`,
`languages/buchar/lowering/src/buchar_runtime.cpp`,
`languages/buchar/lowering/src/lower_ops.cpp`,
`languages/buchar/runtime/buchar_abi.json`,
`languages/buchar/sem/buchar_sem.json`,
`languages/buchar/sem/src/json_hooks.cpp`,
`tests/runtime/runtime_abi_baseline.json`, six new cases t846-t851, and the
documentation set. Regenerated and submitted: `languages/buchar/sem/src/package.cpp`.

**Validated.** BUCHAR compile parity 832/832, PASCALLI compile parity deep
101/101, BUBAS compile parity 17/17, BUCHAR frontend parity 2/2, runtime ABI
audit (295 described symbols against the 293-symbol baseline), fragment audit,
ownership audit, regeneration idempotence including Dev/Stable equivalence, and
clean Dev and Stable builds. No failures.

**Remaining risk.** Two findings recorded in `docs/todo.md` and not fixed here.
`floor` and `ceil` are algebraic and would vectorize to `vroundpd`, and do not,
because 7-I's `-fno-builtin-floor` / `-fno-builtin-ceil` keeps the emitted CRT
surface readable - a genuine tension in which the audit currently wins, and not
a tradeoff to reverse inside a slice that did not establish it. And the scalar
`floor(q)` / `ceil(q)` drop a dimension silently while `floor_into` and
`ceil_into` preserve it, so the two forms now disagree for a dimensioned
operand; changing a scalar type rule under a runtime phase was declined. The
transcendental members remain unmeasured against any caller, having none in the
corpus - they cost one macro line each and buy the loop, which is what the
measurement says and no more.
