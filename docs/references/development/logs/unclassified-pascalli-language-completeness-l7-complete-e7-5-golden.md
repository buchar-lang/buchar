<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L7 complete: E7-5 (golden tests for set types)

Six files changed; no generated files regenerated (sem not submitted — passes.cpp is hand-written).

**`src/compiler/sem/validator.cpp`** — added `"resolve_set_type_spec"`, `"resolve_set_literal_type"`, `"resolve_set_element_range_type"` to the `kActions` whitelist. Without this, dynamic mode rejected all three new opcodes with "Unsupported semantic opcode".

**`src/compiler/sem/helpers.cpp`** — `applyBinaryOperatorTyping`: added `"lhs"` / `"rhs"` passthrough convention for `resultType`. When the table says `resultType: "lhs"`, the result node's resolved type is set to the LHS operand type object directly (not via `ensureBuiltinType`). Required because `Set` is a structured type (`ensureBuiltinType("set")` → error type).

**`languages/pascalli/sem/pascalli_sem.json`** — three `binaryOperatorTyping` rows for `(set, set) → set` (`+`, `*`, `-`) changed from `"resultType": "set"` to `"resultType": "lhs"` so the actual structured Set type propagates through the dynamic sem path.

**`tests/pascalli/sem/set_membership_basic/`** — golden bootstrapped: `set of 1..8` (W=1), literal `[1,3,5,7]`, membership tests `3 in s` (1) and `2 in s` (0).

**`tests/pascalli/sem/set_operations/`** — golden bootstrapped: `set of 1..16` (W=1), union `+` / intersection `*` / difference `-`, six membership checks.

**`tests/pascalli/sem/set_char/`** — golden bootstrapped: `set of char` (alias `0..255`, W=4), range literal `[97..122]`, three membership checks.

`run_sem.py` → OK (all tests pass). L7 is now complete.

---
