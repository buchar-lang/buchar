<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# SEP-1 — Validator Decoupling (commit pending)

**Goal:** Remove 29 BUBAS/BASIC opcodes from the core validator allowlists and
transfer ownership to the BUBAS lowering package via a registration API.

**What was built:**

- `include/bucle/compiler/dyn-lower/validator.hpp`: Added `registerLanguageOpcodes`
  declaration and `<unordered_set>` include.
- `src/compiler/dyn-lower/validator.cpp`: Added `LangOpcodeSet` struct, global
  `LangOpcodeMap` registry (lazy-init pointer + mutex, matching the `execution.cpp`
  pattern), and `registerLanguageOpcodes` implementation. Shrunk `kExprOpcodes`
  (removed 14 BUBAS entries) and `kStmtOpcodes` (removed 15 BUBAS/BASIC entries)
  to language-agnostic ops only. Updated `validate_instruction` to check the
  language-registered set as fallback when an op is absent from the core set.
- `languages/bubas/lowering/src/dynamic_lowerer.cpp`: Added
  `#include <bucle/compiler/dyn-lower/validator.hpp>` and extended
  `BubasLoweringRegistrar()` to call `registerLanguageOpcodes("bubas", …)` with
  all 29 BUBAS/BASIC expr and stmt opcodes.

**Documentation updated:**

- `docs/references/architecture/source_of_truth_map.md`: Lowering opcode behaviour
  row updated to describe the split (core set vs. language-registered set).
- `docs/languages/bubas/lowering/lowering_overview.md`: Added "Opcode Registration"
  section documenting the `registerLanguageOpcodes` call.

**Parity impact:** None. The validator runs only on the JSON-loaded path; neither
pipeline execution path is affected. Both PASCALLI and BUBAS harnesses pass.

**Validated:**

- Release build clean (`cmake --build out/build/clang-release-win -- -j 1`)
- `python tests/harness/python/run_sem.py` → OK (all PASCALLI parity cases)
- `python tests/bubas/harness/run_compile.py` → OK (all 18 BUBAS compile cases)
- `bubas.exe compile t01/t09/t17` spot-check → correct output

---
