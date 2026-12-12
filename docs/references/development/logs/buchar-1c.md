<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1c - Variadic `print` and `input()` — Python model (commit `d89b48a`)

**Commit:** `5460450b` (2026-06-02)
Extended `print` to accept any number of arguments (space-separated, newline at end)
and added `input()` / `input("prompt")` as an interactive string-input builtin.

**Design:**

`print(a, b, c)` is the Python model: all arguments printed space-separated with a
trailing newline. The existing single-argument `print` path (used by PASCALLI and
BUBAS) is preserved via the presence or absence of the `"PrintNoEol"` key in
`builtinFns`. When `"PrintNoEol"` is present, `emit_std_function(Bk::Print)` loops
all ARGS; otherwise it falls back to single-arg dispatch.

`input()` uses `scanf "%4095[^\n]"` rather than `fgets`/`getline` to avoid the
Windows CRT stdin symbol conflict. The prompt argument (optional) is a BucharString;
its `data` pointer is printed via `printf "%s"` before the read. Dependency order:
`defineBucharInputBodyIfNeeded` runs first so that its `getOrInsertFunction` call for
`buchar_string_from_literal` inserts the declaration before
`defineBucharStringFromLiteralBodyIfNeeded` fills it.

`BuiltinKind::Input` is a new core enum value (no language-specific Tier C op needed).

**Files changed:**

| File | Change |
| --- | --- |
| `include/bucle/compiler/sem/builtin.hpp` | Added `Input` to `BuiltinKind` enum |
| `src/compiler/sem/helpers.cpp` | `builtinKindFromPackage`: added `"Input"` mapping |
| `src/compiler/lowering/ops/lower_ops.cpp` | `emit_std_function`: `Input` handler (0-or-1 arg, optional prompt); `Print` handler extended for variadic loop |
| `languages/buchar/sem/buchar_sem.json` | `"input": "Input"` in builtins; `"Input": "string"` in builtinReturnTypes |
| `languages/buchar/lowering/buchar_lower.json` | `"Input": "buchar_input"`, `"PrintNoEol"` + `"PrintBoolNoEol"` + `"PrintF64NoEol"` + `"PrintStringNoEol"` + `"PrintSep"` + `"PrintNewline"` in `CallASTNode` builtinFns |
| `languages/buchar/lowering/src/buchar_runtime.cpp` | `defineBucharInputBodyIfNeeded` (scanf-based); `defineBucharPrint*NoEolBodyIfNeeded` and `defineBucharPrintSepBodyIfNeeded`; dependency order fix |
| `tests/buchar/sem/t14_print_variadic/` | New test: multi-arg print |
| `tests/buchar/sem/t15_input_noprompt/` | New test: `input()` without prompt |
| `tests/buchar/sem/t16_input_prompt/` | New test: `input("prompt")` |
| Generated stable tree (sem + lowering packages) | Regenerated from JSON |

**Validated:** 15/15 harness cases pass, dynamic == hardcoded.

---
