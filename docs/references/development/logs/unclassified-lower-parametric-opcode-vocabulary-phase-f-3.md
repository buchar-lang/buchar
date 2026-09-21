<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Lower parametric opcode vocabulary — Phase F-3

Replaced all 21 Pascalli C++ lowering escape hooks with 19 shared parametric
opcodes. Field names and runtime function names are injected from JSON args;
no language-specific strings are hardcoded in the opcode handlers.
I/O runtime function names are passed as a `writeFns` type→name map, making
it trivial to switch to OS DLL-backed I/O without C++ changes.

New file: `include/bucle/lower/interpreter.hpp` — declares `LoweringInterpreter`.
New file: `src/lower/interpreter.cpp` — implements all 19 opcodes in `bucle::lower`:
* `emit_number_const`, `load_symbol_value` (declarative)
* `emit_unary_op`, `emit_binary_op`, `emit_call`, `lower_assign`,
  `lower_sequence_stmts`, `lower_call_stmt`, `alloca_decl_idents`,
  `lower_if`, `lower_while`, `lower_repeat`, `lower_for`, `lower_loop_ctrl`,
  `lower_case`, `emit_goto`, `lower_label_entry` (algorithmic)
* `lower_program`, `lower_routine_decl` (composite)
Added `interpreter.cpp` to `bucle_lower` in `CMakeLists.txt`.

Updated `src/lower/validator.cpp`: all 19 new opcodes added to allowed sets.

Updated `languages/pascalli/lowering/pascalli_lower.json`:
all 21 `hook` fields replaced by parametric `steps`; hooks table emptied.

Updated `languages/pascalli/lowering/src/dynamic_lowerer.cpp`:
reduced to a 30-line Pascalli adapter that instantiates `LoweringInterpreter`
and registers it for "pascalli" via `registerDynamicLowerer`.

Cleaned up:
* `lower_hooks.cpp` — empty placeholder (all 21 implementations deleted)
* `lower_hook_registry.hpp` — empty placeholder; `register_pascalli_lowering_hooks()`
  call and include removed from `pascalli_control_panel.cpp`

Regenerated `pascalli_lower.json` package via `bucle gen lower --language pascalli`
and promoted via `bucle submit --what lowering --clean=false`.

Validated: zero-warning release build; `run_sem.py` → OK (23 tests, all modes).

---
