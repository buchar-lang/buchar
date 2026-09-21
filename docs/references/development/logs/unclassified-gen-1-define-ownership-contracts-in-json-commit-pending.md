<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# GEN-1 — Define ownership contracts in JSON (commit pending)

**Scope:** Added `"integration"` blocks to the three canonical `manifest.json` files,
`"extensions"` blocks to all three `*_sem.json` files, and `"extensions"` +
`"tierCOpcodes"` blocks to all three `*_lower.json` files. Added
`validate_integration_contract()` to `gen_command.cpp`; called at the start of every
`bucle gen` run before any generation work.

**What was built:**

- `languages/pascalli/manifest.json` — `integration.handwrittenSources` (19 files) +
  `generatedSources` (8 files)
- `languages/bubas/manifest.json` — `integration.handwrittenSources` (19 files) +
  `generatedSources` (4 files)
- `languages/buchar/manifest.json` — `integration.handwrittenSources` (14 files) +
  `generatedSources` (8 files)
- `languages/pascalli/sem/pascalli_sem.json` — `extensions` (hookHeader, hookRegistrar)
- `languages/bubas/sem/bubas_sem.json` — `extensions` (hookHeader, hookRegistrar)
- `languages/buchar/sem/buchar_sem.json` — `extensions` (hookHeader, hookRegistrar)
- `languages/pascalli/lowering/pascalli_lower.json` — `extensions` (runtimeRegistrar) +
  `tierCOpcodes: []` (PASCALLI uses only Tier A/B ops)
- `languages/bubas/lowering/bubas_lower.json` — `extensions` (contextType, opcodeHeader,
  opcodeRegistrar, runtimeRegistrar) + `tierCOpcodes` (29 entries)
- `languages/buchar/lowering/buchar_lower.json` — `extensions` (contextType, opcodeHeader,
  opcodeRegistrar, runtimeRegistrar) + `tierCOpcodes` (6 stmt entries)
- `src/tools/bucle/commands/gen_command.cpp` — `validate_integration_contract()`;
  checks overlap between handwritten/generated lists; checks every handwritten file
  exists on disk; called before any generation step
- `docs/references/architecture/source_of_truth_map.md` — new "Integration Contract
  Fields" section documenting all three contract blocks and their validation rules

**Validated:**

- Release build clean
- `bucle gen --language pascalli/bubas/buchar` (all outputs disabled): pass
- Injection test: adding a non-existent file to `handwrittenSources` produces
  `GEN: integration contract error [...]: declared handwritten file does not exist: ...`
  and exits 2; restoration passes cleanly
- `python tests/harness/python/run_sem.py`: OK (PASCALLI parity, no regressions)

**Remaining risk / deferred to later GEN phases:**

- GEN-1 validation is graceful-absent: if `integration` block is missing, gen proceeds
  without error; GEN-4 will make absence fatal
- `hookHeader`/`opcodeHeader` existence is not yet cross-validated against
  `handwrittenSources`; deferred to GEN-4
- `hookRegistrar`, `opcodeRegistrar`, `runtimeRegistrar` name existence is not
  validated (these functions are created in GEN-5/6/7)
- The overlap check and existence check do not yet cover cmake/init files emitted by
  `emit_init_wiring.cpp`; GEN-2/GEN-3 will extend the index

---
