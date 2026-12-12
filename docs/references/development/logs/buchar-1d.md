<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1d - `int(string)→int` and `float(string)→float` type cast builtins (commit `f167c9d`)

**Commit:** `9f578f56` (2026-06-03)
Python-consistent explicit type-cast builtins that convert a string value to a numeric
type. Motivated by the `03_what_is_your_name` example program and the Python idiom
`age = int(input("How old are you? "))`.

**Design:**

`int` and `float` are keyword tokens in BUCHAR so they cannot match the `$`
(TK_IDENTIFIER) terminal in `<primary_expr>`. Each was added as an explicit
grammar alternative that creates an `IdentifierASTNode` with the keyword text and
then enters `<after_ident_primary>`, allowing `int(expr)` and `float(expr)` to parse
as `CallASTNode` — identical to any other user-facing builtin call.

Two new `BuiltinKind` enum values (`CastInt`, `CastFloat`) follow the same pattern
as the existing `Print` and `Input` entries — generic enough to be usable by any
language, placed in core rather than as Tier C language-specific ops.

**Files changed:**

| File | Change |
| --- | --- |
| `include/bucle/compiler/sem/builtin.hpp` | Added `CastInt`, `CastFloat` to `BuiltinKind` enum |
| `src/compiler/sem/helpers.cpp` | `builtinKindFromPackage`: added `"CastInt"` and `"CastFloat"` string mappings |
| `src/compiler/sem/printer.cpp` | `builtin_kind_name`: added `CastInt`/`CastFloat` switch cases |
| `src/compiler/lowering/ops/lower_ops.cpp` | `emit_std_function`: added `case Bk::CastInt` (→ `strtoll`) and `case Bk::CastFloat` (→ `strtod`) |
| `languages/buchar/grammar/modules/buchar_expressions.bgsyn` | Added `'int'` and `'float'` as callable primary expressions |
| `languages/buchar/sem/buchar_sem.json` | `"int": "CastInt"`, `"float": "CastFloat"` in builtins; return types `int` / `float` |
| `languages/buchar/lowering/buchar_lower.json` | `"CastInt": "buchar_cast_to_i64"`, `"CastFloat": "buchar_cast_to_f64"` in `CallASTNode` builtinFns |
| `languages/buchar/lowering/src/buchar_runtime.cpp` | `defineBucharCastToI64BodyIfNeeded` (strtoll), `defineBucharCastToF64BodyIfNeeded` (strtod); registered in `materializeBucharRuntime` |
| `examples/buchar/03_what_is_your_name/main.bu` | Updated: `val(input(...))` → `int(input(...))`/`float(input(...))` |
| `tests/buchar/sem/t24_cast_builtins/` | New test: `var age := int(input()); var fraction := float(input())` |
| Generated stable tree (55 files) | Regenerated from grammar + JSON |

**Validated:** 24/24 harness cases pass, dynamic == hardcoded.

---
