<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Fixed strings FS-7 — Function ABI (+ print(fixed) dispatch fix)

**Commit:** (pending)

**Summary:**

Completed the fixed-string function ABI: the default immutable-borrow parameter
mode (assignment/mutation now rejected in semantics), the fixed-string return ABI
(sret-style hidden caller-provided destination), and callsite ARC/literal→fixed
argument conversion. Also fixed a `print(<fixed string>)` dispatch gap surfaced by
`local/playground/buchar/experimento_mortale/main10.bu`. All shared-path changes,
so dynamic == hardcoded by construction.

**Changes:**

- **print(fixed) dispatch (FS-5 lineage):** added `buchar_print_fixed_string_noeol`
  (a `%s` print of the inline payload, which is maintained NUL-terminated) +
  `PrintFixedNoEol` lower-JSON key; the core variadic print dispatch
  (`src/compiler/lowering/ops/lower_ops.cpp`) now classifies `FixedString` and
  prints through its borrowed address (Tier B — name from the language contract).
  Previously a fixed string fell through to the `i64` printer and failed LLVM IR
  verification.
- **FS-7a — borrow-param immutability:** `hook_buchar_check_subscript_assignment_target`
  (`languages/buchar/sem/src/json_hooks.cpp`) now also rejects assignment to a
  default (`ParamMode::Value`) `FixedString` parameter with a positioned diagnostic
  (SG1). Default params are mutable in general (value copies); the gate is on the
  borrow mode, so a future `inout` (`ParamMode::Var`) is allowed. In-place mutation
  via `insert`/`delete` was already rejected (FS-5 immutable-target path).
- **FS-7b — fixed-string return ABI (sret):** `impl_buchar_lower_def_fn` now emits a
  `void` BIR signature with a hidden leading destination pointer for a `FixedString`
  return; `impl_buchar_lower_return` constructs the value into that destination via
  the shared `impl_initialize_fixed_string` (reusing literal / ARC→fixed / fixed→fixed
  checked conversion and the one runtime-overflow path) then returns void. Core
  `impl_emit_call` allocates the destination at the callsite, passes it as the
  leading argument, and exposes that address as the (address-only) call result.
- **Callsite argument conversion:** `collect_call_args` (core) now converts a
  non-fixed argument (literal/ARC) passed where the parameter is a fixed string into
  a fixed temporary (via `impl_initialize_fixed_string`) and borrows its address;
  fixed→fixed arguments still pass the borrowed address directly. Conversion fn names
  come from `builtinFns` (`FixedFromArc`/`FixedInitLiteral`/`FixedCopy`) — Tier B.
- **FS-7/REC — self-recursive / forward fixed-string-returning calls:** `resolve_types`
  is one postorder pass, so a function body (and any call in it) is typed before the
  function's own `Function` `declaredType` is assembled — a self-recursive/forward call
  resolved its return type to `error` (harmless `i64` default for scalar returns, but
  it skipped the sret ABI for fixed returns and miscompiled). Added a follow-up
  postorder pass `fixup_recursive_call_types` (new hook `hook_buchar_fixup_call_return_type`,
  `requires: [resolve_types]`) that, once every function `declaredType` is ready,
  repairs only call nodes whose type is missing/`error` by setting it to the callee's
  return type. The hardcoded pass plan in the hand-maintained
  `languages/buchar/interface/src/buchar_control_panel.cpp` was updated to include the
  new pass (the dynamic interpreter reads the full `passes` array from `buchar_sem.json`
  automatically; the control-panel plan must mirror it by hand or the pass runs only in
  dynamic mode — a parity defect).

**Generated files regenerated:** Yes — `buchar_lower.json` gained the `PrintFixedNoEol`,
`FixedFromArc`, `FixedInitLiteral`, and `FixedCopy` keys; the BUCHAR lowering package
was regenerated and submitted to the stable tree. Core/runtime/sem-hook changes are
handwritten and compiled directly (no regeneration).

**Validated:**

- Release dev and stable presets configured and built.
- `main10.bu` runs identically in both modes (`5 / alpha / 5 / alpha`).
- New cases t226 (print fixed local/param/empty), t227 (return: borrowed param,
  nested call, literal arg, ARC→fixed conversion, control-flow), t228 (assign-to-
  borrow-param compile error), t229 (runtime overflow on return) — all dynamic ==
  hardcoded.
- Full BUCHAR compile harness, PASCALLI `run_sem.py`, and BUBAS compile harness pass.
- `check_regen_idempotence.py` OK (two cycles + dev/stable equivalence for all
  indexed languages); FS-7 cases verified via the stable `bucle.exe`.

**Validated (recursion):** t227 covers a self-recursive fixed-string-returning
function; the new `fixup_recursive_call_types` pass makes the recursive call take
the sret path in both modes and both presets (dev + stable).

**Remaining follow-up:**

- `inout`/`copy` parameter modes remain BUCHAR-5 / 5-12.
