<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-26 - reconcile fixed-signature value builtins

**Commit:** `4358e528` (2026-09-05)

BUCHAR now checks the concrete value-builtin contract in semantics before
lowering. The sixteen real-math builtins accept `int` by the ordinary widening
rule and reject inadmissible runtime values with located diagnostics. `min` and
`max` require exactly two numeric arguments and implement the approved
DG-1-26-A symmetric join: `(int, int)` returns exact `int`, while either mixed
order and `(float, float)` return `float`. Symbolic placeholders remain owned by
the symbolic pass and do not enter this runtime-value check.

Lowering widens integer operands at fixed `f64` helper boundaries, selects new
signed `i64` helpers for the integer `min`/`max` arm, zero-extends `bool` for
`int(bool)`, and dispatches `str(bool)` to a lowercase boolean string helper.
The runtime ABI and harvested baseline describe all three new helper symbols.

**Files changed:** BUCHAR semantic JSON, semantic hook declaration and
implementation; lowering JSON, shared value-builtin lowering, runtime fragment
registration, scalar/string runtime fragments and BUCHAR ABI description; the
BUCHAR AI guide and design decision record; runtime ABI baseline; and the new
compile cases `t1009_value_builtin_signatures` and `t1010_value_builtin_errors`,
covering every affected builtin, both mixed argument orders,
integer exactness above 2^53, boolean conversions, invalid types, and every
`min`/`max` arity shape. The completed phase specification was removed and the
open queue was updated.

**Generated files regenerated:** all 66 indexed BUCHAR products were regenerated
and submitted through the idempotence workflow. Four tracked Stable products
changed: semantic `passes.cpp` and `package.cpp`, plus lowering
`lowering_engine.cpp` and `package.cpp`. The runtime ABI baseline was reharvested
from 794 compiled modules, and `phase_index.md` was regenerated after closeout.

**Validated:** Dev and Stable LLVM-MinGW release configurations and builds pass.
Focused deep parity passes for the executable and diagnostic cases; a
representative symbolic-expression regression case passes too. Full BUCHAR
compile parity passes in hardcoded and dynamic modes: 982 cases, 0 failures.
BUCHAR generation is idempotent and all 66 indexed Dev products match Stable.
The runtime ABI audit reports 492 described symbols agreeing with 794 harvested
modules, and the runtime-fragment/JIT audit passes all 60 fragment externals.
The documentation validator and `git diff --check` pass after phase-index
regeneration. The first exactness fixture used the literal 9007199254740993,
which the existing literal path rounded before the builtin; constructing it as
9007199254740992 + 1 fixed the fixture and parity passed. The initial full
parity run exposed 16 symbolic cases incorrectly admitted to the concrete-value
validator (966 passed, 16 failed); excluding `SymbolicExpr` restored them and
the complete rerun passed. One runtime-fragment audit invocation failed because
the checker does not accept `--build`; rerunning with `BUCLE_BUILD=dev` passed.

**Remaining risk:** no known phase-specific runtime or parity risk remains.
Direct integer literals above the binary64 exactness boundary still follow the
pre-existing literal parser behavior; the integer `min`/`max` arm itself is
validated with exact `i64` values constructed arithmetically.
