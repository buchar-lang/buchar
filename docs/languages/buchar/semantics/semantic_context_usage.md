<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Semantic Context Usage

BUCHAR semantic analysis uses the shared `bucle::sem::Context` side tables.
Rules and hooks populate scope, symbol, type, category, constant, and call facts
that are later consumed by lowering.

## Main Facts

| Fact | Producer |
| --- | --- |
| `owningScope` | `build_scopes` |
| `declaredSymbol`, `resolvedSymbol` | `collect_decls`, `resolve_names` |
| `resolvedCall` | `resolve_builtins` |
| `resolvedType` | `resolve_types` rules and hooks |
| `valueCategory` | `resolve_types` rules and hooks |
| `constValue` | literal and type hooks |

## BUCHAR-Specific Use

BUCHAR hooks encode physical dimensions, grouped declaration typing, tuple
typing/unpacking, static and dynamic array element/rank/extent metadata, list and
set element/key facts, record/member metadata, fixed-string capacities and
constant values, module/source-unit facts, frame-storage checks, unit-system
conversion state, source-unit scale factors, dot specifier facts, and symbolic
declaration checks in the shared semantic context. Lowering reads these facts
rather than reparsing source syntax.
