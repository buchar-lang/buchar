<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Fixed strings FS-1 — Generic semantic model

**Commit:** (pending)

**Summary:**

Added the reusable BUCLE semantic substrate for inline fixed-capacity strings.
The frontend spelling arrived in FS-3; lowering remains deferred to FS-4.

**Changes:**

- Added generic `TypeKind::FixedString`, a 32-bit payload-capacity field, and the
  locked maximum capacity `2^32 - 2` to `sem::Type`.
- Added capacity validation and canonical type interning as `string[N]`.
- Added generic string-like detection and exact structural type equivalence.
- Added recursive `isAddressOnly`, `isTriviallyCopyable`, and `needsDrop`
  traits for fixed strings and containing arrays, records, and tuples.
- Extended semantic printing with the `FixedString` kind and capacity.
- Kept capacity on the owned semantic type; no `sem::Context` side table or
  dynamic-interpreter reset/bridge transfer change is required.

**Generated files regenerated:** No — FS-1 changes only handwritten generic
semantic infrastructure.

**Validated:**

- `cmake --build --preset "build-clang-cl-release-(buchar/dev)"` — passed.
- `python tests/buchar/harness/run_compile.py` — full harness passed in dynamic
  and hardcoded modes.
- `python tests/harness/python/run_sem.py` — full semantic harness passed.
- `git diff --check` — passed.

**Remaining follow-up:**

- FS-2 supplied inline BIR aggregates and bulk-memory operations.
- FS-3 exposed `string[N]` syntax and positioned capacity diagnostics using
  FS-1's shared numeric validator.

---
