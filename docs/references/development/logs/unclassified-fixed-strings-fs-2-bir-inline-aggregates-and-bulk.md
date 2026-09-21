<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Fixed strings FS-2 — BIR inline aggregates and bulk memory operations

**Commit:** (pending)

**Summary:**

Added the generic BIR and LLVM substrate required for address-oriented inline
fixed strings. BUCHAR syntax arrived in FS-3; fixed-string expression lowering
remains scoped to FS-4.

**Changes:**

- Added the canonical `{ i32 length, [capacity + 1 x i8] data }` BIR type helper.
- Added recursive BIR address-only, trivial-copy, and drop traits, including a
  generic managed-leaf marker whose ownership requirements propagate through
  arrays and structs.
- Added `GEPArray` for addressing elements inside embedded array fields.
- Added generic `MemCopy`, `MemMove`, and `MemSet` instructions with builder,
  printer, verifier, and LLVM intrinsic lowering support.

**Generated files regenerated:** No — FS-2 changes handwritten generic BIR and
backend infrastructure only.

**Validated:**

- `cmake --build --preset "build-clang-cl-release-(buchar/dev)"` — passed.
- Full BUCHAR compile harness — passed in dynamic and hardcoded modes.
- Full PASCALLI semantic harness — passed in dynamic and hardcoded modes.
- Full BUBAS compile harness — passed in dynamic and hardcoded modes.
- `git diff --check` — passed.

**Remaining follow-up:**

- FS-3 supplied the BUCHAR syntax and semantic contract.
- FS-4 maps semantic fixed strings to this BIR representation and provides the
  first source-language execution coverage for the new instructions.

---
