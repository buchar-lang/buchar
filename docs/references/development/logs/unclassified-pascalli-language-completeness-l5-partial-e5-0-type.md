<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L5 partial: E5-0 (type system infrastructure)

`TypeKind::Subrange` added to `include/bucle/compiler/sem/type.hpp` after `Longword`.
Three subrange-specific fields added to `struct Type`: `subrangeBase`, `subrangeLow`,
`subrangeHigh`.

`include/bucle/compiler/sem/helpers.hpp`: declared `createSubrangeType`,
`getSubrangeBase`, `getSubrangeLow`, `getSubrangeHigh`.

`src/compiler/sem/helpers.cpp`: four helper implementations added;
`type_matches_name` `"ordinal"` wildcard extended to include `TypeKind::Subrange`,
so all existing ordinal operator table entries cover subrange types automatically.

`src/compiler/sem/printer.cpp`: `Subrange` case added to `type_kind_name`.

Validated: build clean; `run_sem.py` → OK (54 tests).

---
