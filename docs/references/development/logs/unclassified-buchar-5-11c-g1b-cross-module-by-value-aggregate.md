<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-11c G1b — Cross-module by-value aggregate function returns

**Commit:** (pending, 2026-07-13)

Completes the record cross-module story: `record` / `tuple` / static-array by-value
**returns** now cross a module boundary correctly (`def make() -> Point` imported and
called; `def pair() -> tuple[int,int]`; `def triple() -> array[int,3]`). Two root
causes, both fixed:

- **Stub ABI mismatch (the cross-module half).** `predeclare_external_function_stubs`
  (`languages/buchar/lowering/src/lower_ops.cpp`) declared **every** imported function
  as `i64 ()` — a hardcoded signature — so the importer's call site truncated a
  `{i64,i64}` record return to its first field (`3,0`) and dropped parameters. Fix:
  build the stub signature from the materialised `Function` type, mirroring the unit
  definition's ABI (`impl_buchar_lower_def_fn`): FixedString return → sret (void +
  leading destination pointer); every other return by value; FixedString parameter by
  pointer. The importer's `declare`/`call` and the unit's `define` now agree
  (`{ i64, i64 } @make`), so LLVM lowers both to the same platform ABI.
- **Pre-existing in-file `return <record-constructor>` bug (surfaced here).**
  `impl_buchar_lower_return` only read the returned expression's SSA value
  (`C.val[valNode]`); a record **constructor** rvalue exposes its result by **address**
  (`C.addr`), not as a value, so the return fell to `ret_void()` despite a non-void
  struct return type (`func make(): struct Point { … ret.void }` → IR-verify failure).
  This failed **in-file** too — a record *variable* return and a tuple *literal* return
  set `C.val`, which is why those already worked. Fix: when `C.val` is empty, load the
  whole aggregate from `C.addr` into a struct value so it flows through the by-value
  return. Fixes record-constructor returns everywhere.

The G1 aggregate-return gate is removed and the `diagnose_nonscalar_export` message
reverted to generic. **Files changed:** `languages/buchar/lowering/src/lower_ops.cpp`
(stub signature; return-of-address-aggregate), `languages/buchar/sem/src/module_resolution_pass.cpp`
(gate removed, message generalised). **Regenerated:** no (hand-written source).
**Tests:** t329 (record return — replaces the deleted aggregate-return-error case),
t330 (tuple return), t331 (static-array return). **Validated:** full BUCHAR
`run_compile.py` (both modes green incl. new + the previously-gated combos), `run_sem.py`,
dev **and** stable release builds. **Remaining (roadmap G7):** `make().x` — inline
member/subscript access on a call temporary (an aggregate rvalue with no address) —
still fails in-file *and* cross-module; the bind-first idiom (`var q = make(); q.x`)
works. Next: G7, then G3 (dynarray globals), G4 (PASCALLI parity), G5, G6 (blocked on 5-8).
