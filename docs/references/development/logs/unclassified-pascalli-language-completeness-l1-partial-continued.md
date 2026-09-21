<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L1 (partial, continued)

**L1-e — Standard scalar builtins: abs, sqr, trunc, round, sqrt, pred, succ, ord**

New semantic infrastructure:

- `builtin.hpp`: 8 new `BuiltinKind` values (`Abs`, `Sqr`, `Trunc`, `Round`,
  `Sqrt`, `Pred`, `Succ`, `Ord`).
- `helpers.cpp` (`builtinKindFromPackage`): 8 new name→kind mappings.
- `sem_ops.hpp` / `sem_ops.cpp`: `impl_sem_set_type_from_builtin_call_table`
  gains an `argumentsField` parameter; handles `"arg0"` sentinel value by
  copying the resolved type of the first argument (used by `abs`, `sqr`,
  `pred`, `succ` whose return type equals their argument type).
- `interpreter.cpp`, `emit_sem_passes.cpp`: dispatch updated to pass
  `argumentsField`.
- `pascalli_sem.json`: 8 new entries in `builtins` table; `builtinReturnTypes`
  extended (`"arg0"` for passthrough, fixed types for `Trunc`/`Round`/
  `Sqrt`/`Ord`); `set_type_from_builtin_call_table` step added to
  `function_call_type` (overrides the callee-return-type lookup for builtins).
- Sem passes regenerated and submitted.

New lowering:

- `lower_ops.cpp` (`impl_emit_call`): checks `resolvedCall.builtin` before the
  user-function `symToFn` lookup; dispatches to `emit_std_function` which:
  - `abs` (integer): select-based `pascal_abs_i64(i64): i64`
  - `abs` (real): inline `fneg`+`select` in `pascal_abs_f64`
  - `sqr`: inline `mul_i64` / `mul_f64` — no runtime call
  - `trunc`: C library `trunc(f64)→f64` + `fptosi` in `pascal_trunc`
  - `round`: C library `round(f64)→f64` + `fptosi` in `pascal_round`
  - `sqrt`: C library `sqrt(f64)→f64` in `pascal_sqrt`
  - `pred`: inline `sub_i64(x, 1)` — no runtime call
  - `succ`: inline `add_i64(x, 1)` — no runtime call
  - `ord(boolean)`: `zext i1→i64` in `pascal_ord_bool`
  - `ord(integer)`: identity (value passed through unchanged)
- `llvm_runtime.cpp`: 6 new `defineXxx` functions wired into
  `materializeBuiltinRuntime`. C math library (`sqrt`, `trunc`, `round`)
  declared as external symbols (same pattern as `scanf`) to avoid
  LLVM-version-dependent intrinsic API.
- `bir_lowerer.cpp`: stable reference not updated (active paths use
  `lower_ops.cpp` via `lowering_engine.cpp`).
- `chr` deferred (requires char type).

New test: `tests/pascalli/sem/std_functions` (13 assertions covering all 8
  builtins including overloaded cases and sign handling for `trunc`).

Validated: zero-warning build; `run_sem.py` → OK (38 tests, up from 37).

---

**L1-g — Type alias section (`type Name = BaseType;`)**

Grammar (`pascalli_types.bgsyn`): `<type_alias_item>` and `<type_alias_declaration>`
rules using `TypeAliasDeclarationItemASTNode` / `TypeAliasDeclarationBlockASTNode`.
Added `'type'` as a bare-identifier alternative in `<type_specification>` so alias
names can be used as variable types. `<type_alias_declaration>` wired into
`<declaration>` in `pascalli_declarations.bgsyn`.

AST (`pascalli_ast.json`): two new nodes (`TypeAliasDeclarationItemASTNode` with
IDENT+TYPE children, `TypeAliasDeclarationBlockASTNode` with ALIASES child).

Semantic:

- New `impl_sem_declare_type_alias` opcode: reads alias name from IDENT child,
  base type name from TYPE child's `tname` field; resolves base type via
  `ensureBuiltinType`; also handles alias-of-alias via `lookupSymbol` fallback;
  declares a `SymbolKind::TypeName` symbol in the enclosing scope using the
  existing `helpers::declareSymbol`.
- `impl_sem_set_type_from_scalar_field` extended: after builtin lookup, if the
  resolved type has kind Error, falls back to `lookupSymbol` in the enclosing
  scope and uses the `TypeName` symbol's `declaredType`.
- `"type_name_declaration"` added to `declarationRoles` so alias IDENT nodes
  are not rebound by `resolve_names`.
- `declare_type_alias` rule added to `collect_decls` pass in `pascalli_sem.json`.

`TK_TYPE` keyword added to lexer. Lexer, parser, AST, sem passes regenerated
and submitted. New test: `type_alias` — `MyInt`, `MyReal`, `Count = MyInt` (alias
of an alias), arithmetic across aliased types.

Validated: zero-warning build; `run_sem.py` → OK (40 tests, up from 39).

---

**L1-f — String standard operations: Length, Concat, Copy, Pos**

4 new `BuiltinKind` values (`Length`, `Concat`, `Copy`, `Pos`); mapped in
`helpers.cpp`, `sem_ops.cpp` switch, `pascalli_sem.json` builtins and
`builtinReturnTypes` tables. Sem passes regenerated and submitted.

`emit_std_function` (`lower_ops.cpp`): multi-argument dispatch via
`collect_sequence_items`; `call_v` used for 2- and 3-argument calls.
4 new runtime functions in `llvm_runtime.cpp`:

- `pascal_strlen(i8*) → i64`: delegates to C `strlen`.
- `pascal_concat(i8*, i8*) → i8*`: `strcpy` + `strcat` into a 2 KB static buffer.
- `pascal_copy(i8*, i64, i64) → i8*`: `strncpy(buf, s+(from-1), count)` with
  explicit null-terminator into a 2 KB static buffer.
- `pascal_pos(needle, haystack: i8*) → i64`: `strstr` + pointer arithmetic;
  returns 1-based position or 0. Uses explicit basic-block ordering for
  found/not-found branches.
`Delete` and `Insert` deferred (require mutable string representation).

New test: `tests/pascalli/sem/string_functions` (6 assertions).

Validated: zero-warning build; `run_sem.py` → OK (39 tests, up from 38).

---

**L1-d — Short-circuit `and` / `or` for boolean operands**

Boolean `and`/`or` previously emitted eager `and_i64`/`or_i64` even on i1
values. Now generate conditional control flow using the alloca+branch pattern
so the VALUE is determined without unconditionally relying on the RHS in LLVM
optimization:

- `lower_ops.cpp` (`impl_emit_binary_op`): when result type is `Boolean`, save
  `preBB = C.B.BB` before calling `createBlock` (which moves the builder);
  emit `alloca i1`, pre-store the short-circuit default (false for AND, true
  for OR); `positionAtEnd(preBB)` + `cond_br` to branch; emit RHS store in the
  conditional block; load at merge. Integer `and`/`or` unchanged (`and_i64` /
  `or_i64`). Fix applied to both `and` and `or`.
- `bir_lowerer.cpp`: stable-reference path updated identically.
- Root cause of initial IR-verifier failure (`entry` has no terminator):
  `Builder::createBlock` sets `C.B.BB = &new_block`; `cond_br` was being
  emitted into the last-created `merge` block instead of the entry block.
  Fixed by saving and restoring `preBB` around `createBlock` calls.
- New test: `tests/pascalli/sem/boolean_and_or` — all boolean AND/OR
  combinations (eager, chained, mixed), integer bitwise AND/OR unchanged
  (`6 and 3 = 2`, `6 or 1 = 7`).

Validated: zero-warning build; `run_sem.py` → OK (37 tests, up from 36).

---
