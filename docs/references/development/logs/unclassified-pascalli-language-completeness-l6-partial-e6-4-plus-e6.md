<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L6 partial: E6-4 + E6-5b (forward declaration enforcement and golden tests)

`include/bucle/compiler/sem/symbol.hpp` — `bool isForward = false` added to `Symbol`.
Semantically analogous to the existing `isExternal` flag; records that the symbol's
first declaration carried a `forward` implementation.

`languages/pascalli/sem/src/passes.cpp` — three changes:

- **`decl_is_forward` helper (anonymous namespace):** Inspects the `IMPL` field of a
  procedure/function declaration AST node and returns true when the first item's `text`
  is `"forward"`. Used by both `collect_decls` and `resolve_types` passes.

- **`pascalli_collect_decls_process`:** After `impl_sem_declare_symbol` for
  `ProcedureDeclarationASTNode` / `FunctionDeclarationASTNode`, checks `decl_is_forward`
  and sets `sym->isForward = true` for the declared symbol. Since `declareSymbol` returns
  the existing symbol when the name is already in scope, the forward and real definitions
  share one symbol; flagging only happens once (on the forward decl's IDENT node, which
  binds first).

- **`pascalli_resolve_types_process`:** For `ProcedureDeclarationASTNode` /
  `FunctionDeclarationASTNode` that is NOT forward (`!decl_is_forward(node)`) and whose
  symbol has `isForward = true` and a non-null `declaredType` (set by the earlier forward
  decl's `build_routine_type`): saves the forward type before calling
  `impl_sem_build_routine_type`. After the call, compares the new `sym->declaredType`
  with the saved forward type using pointer equality (valid because `ensureRoutineType`
  interns types structurally). Emits a diagnostic if they differ; clears `isForward`.

Two new golden test cases bootstrapped under `tests/pascalli/sem/`:

- `forward_proc_basic` — `Foo` forward-declared, called from `Bar`, real body after;
  expected stdout: `42`
- `forward_func_basic` — `Foo: integer` forward-declared, `Bar` calls through (`Bar := Foo`
  zero-arg idiom), real body after; expected stdout: `42`

Release build clean; `run_sem.py` → OK (72 tests, no regressions).

---
