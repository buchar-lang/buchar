<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L4 partial: E4-0 (type system + BIR infrastructure)

Six new `TypeKind` values added to `include/bucle/compiler/sem/type.hpp`:
`Enum`, `Char`, `Byte`, `Shortint`, `Word`, `Longword`.
`Type::enumValues` field added (valid iff `kind == TypeKind::Enum`).

`src/compiler/sem/helpers.cpp`:

- `builtin_type_kind()`: 6 new name→kind entries; `"cardinal"` maps to `TypeKind::Longword`.
- `type_matches_name()`: new `"ordinal"` wildcard — matches all 7 ordinal TypeKinds
  (Integer, Byte, Shortint, Word, Longword, Char, Enum). Enables a single set of
  operator table entries to cover all ordinal comparisons and arithmetic.
- Three enum helpers implemented: `createEnumType`, `getEnumOrdinal`, `getEnumValueCount`.

`src/compiler/sem/printer.cpp`: 6 new `TypeKind` cases.

`src/compiler/lowering/ops/lower_ops.cpp`:

- `bir_type()`: 6 new cases (`Enum`/`Char`/`Byte`/`Shortint`/`Word`/`Longword` → `typeI64()`).
- `impl_load_symbol_value` fix: when `constValue[&useNode]` is not found for a
  `SymbolKind::Constant` symbol, fall back to `constValue[sym->declNode]`. This was a
  latent bug that silently dropped constant assignments (`x := Answer` was a no-op).
  The fix enables enum value lowering and also corrects existing `const` declarations.
- `impl_lower_call_stmt` fix: when the `writeFns` table lookup finds no match by
  type name and `ty->kind == TypeKind::Enum`, fall back to `"write_i64"` — user-defined
  enum type names are not pre-listable in the JSON table.

Bug revealed by E4-0: `const_and_var_resolution` golden was capturing the broken behavior
(stdout `0` instead of `42`). Golden updated to the correct output after the fix.

Validated: `cmake --build` clean, `run_sem.py` → OK (48 tests).

---
