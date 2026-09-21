<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# GEN-4 — Harden emitters: errors instead of silent stubs (commit pending)

**Scope:** Replace `// Unhandled` silent no-ops with fatal generator errors; add
Tier C site-2 contract check; add regeneration-idempotence harness.

**What was built:**

- `src/gen/emit_sem_passes.cpp` — added `<iostream>` and `<cstdlib>`; replaced the
  silent `// Unhandled sem opcode: X` comment with `std::cerr` diagnostic + `std::exit(2)`
- `src/gen/emit_lower_package.cpp` — same include additions; replaced `// Unhandled
  lowering opcode: X` with fatal error including language name; added
  `validate_tier_c_contract()`: checks that when `tierCOpcodes` is non-empty and
  `extensions.opcodeHeader` is declared, the header file actually exists on disk
  (site 2); called at the start of `emit_lower_from_package()` before any file I/O
- `tests/harness/python/check_regen_idempotence.py` — new harness: for each of
  {pascalli, bubas, buchar}, runs `bucle gen lower` + `bucle submit --what lowering`,
  checks `git diff --name-only` is clean; repeats for a second cycle; exits 0 only
  when all six checks pass

**Validated:**

- Release build clean
- `bucle gen sem --language pascalli` → exits 2 with `GEN: unhandled sem opcode
  'resolve_set_type_spec'` (expected; GEN-5 trigger)
- `bucle gen lower --language bubas` and `--language buchar` → pass clean
- `python tests/harness/python/check_regen_idempotence.py` → 6/6 OK (two cycles,
  three languages)
- `run_sem.py`, BUBAS compile harness, BUCHAR compile harness: OK

**Remaining risk / deferred to GEN-5:**

- Tier C site 1 check (every tierCOpcodes entry appears in a nodeHook) not yet
  implemented; the unhandled-op hardening catches site 4 implicitly
- Sites 3 (dynamic registry) cannot be checked until the registry wrappers contain
  real calls (GEN-5/6/7)
- PASCALLI `bucle gen --language pascalli` (full gen) now exits 2 at the sem stage;
  only `bucle gen lower --language pascalli` is safe until GEN-5

---
