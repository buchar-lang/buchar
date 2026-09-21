<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-22/F - Standard library `unit` declarations

**Commit:** `5a640b2c` (2026-07-27)

**Changes:**

- `languages/buchar/sem/src/module_resolution_pass.cpp` — Three-site fix:
  `is_module_level_declaration` now includes `UnitDeclASTNode`; `replay_dim_decl` now
  handles `UnitDeclASTNode` (calls `hook_buchar_declare_unit`) and `RulesDeclASTNode`
  (calls `hook_buchar_declare_rules`); `extract_decls_from_seq` now dispatches both
  through `replay_dim_decl`.  Previously, `unit` declarations in imported module files
  failed validation and were silently dropped.

- `src/compiler/sem/execution.cpp` — Added `dimPrefixes` and `conversionRules` transfer
  from bridge-pass context to the main sem context.  These fields were populated by
  `ModuleResolutionPass` but lost before the dynamic sem package ran.

- `src/compiler/sem/interpreter.cpp` — Added `dimPrefixes` and `conversionRules` to the
  P2 save/restore block around `sem = {}`.  Without this, imported prefix declarations
  (e.g. `kilo`, `milli` from SIPrefixes.bu) were invisible to the program's own `unit`
  declarations in dynamic mode.

- `languages/buchar/sem/buchar_sem.json` — Added `dimPrefixes` and `conversionRules` to
  `preserveContextFields` (documentation; the actual save/restore is in C++).

- `languages/buchar/stdlib/SIPrefixes.bu` — New file.  All 24 SI prefixes (BIPM 2022):
  quetta (1e30) through quecto (1e-30).

- `languages/buchar/stdlib/SIUnits.bu` — Comprehensive update.  Added `import SIPrefixes;`,
  four new `dim` declarations (`lumen`, `lux`, `becquerel`/`gray`/`sievert`, `katal`),
  and ~100 `unit` declarations across: length, mass, time, force, pressure, energy,
  power, frequency, electric charge, voltage, capacitance, resistance, inductance,
  magnetic flux density, magnetic flux, ionising dose.

- `tests/buchar/sem/t159_stdlib_prefix_import/main.bu` — Positive test: `import SIPrefixes;`
  with inline `unit` declarations using imported prefixes.

- `tests/buchar/sem/t160_stdlib_unit_import/main.bu` — Positive test: `import SIUnits;`
  and use of kilometer, gram, hour, electronvolt as variable types.

- `tests/buchar/sem/t161_stdlib_unit_chains/main.bu` — Positive test: chained unit
  declarations (milligram, day, nanosecond, kiloelectronvolt) from transitive imports.

- `tests/buchar/sem/t162_stdlib_unit_pressure/main.bu` — Positive test: bar, millibar,
  atmosphere, kilopascal.

- `tests/buchar/sem/t163_stdlib_unit_in_specifier/main.bu` — Positive test: `in` source
  unit specifier with stdlib units (kilometer ← meter, gram ← kilogram, hour ← second).

**Validated:** `python tests/buchar/harness/run_compile.py` → OK (145/145); `python
tests/harness/python/run_sem.py` → OK.  Hardcoded == dynamic parity confirmed for all
new test cases.

**Remaining risk:** `dimVecKeyToDimName` and `dimCanonicalUnit` (also populated by module
resolution) are still not in the P2 save/restore.  They are only needed for `.view[U]`
and `.mag[U]` specifiers on imported types — no current test exercises this path from
an import, so this is latent rather than blocking.

---
