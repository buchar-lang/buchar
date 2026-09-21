<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Transpile `gen sem` to compiled-in pass bodies — Phase F-4.A

Redesigned `emit_passes_source` in `src/core/cppgen/emit_sem_passes.cpp` to
generate transpiled C++ pass bodies instead of calling `executeSemanticPassOrder`.

The generated `passes.cpp` no longer includes `<bucle/sem/interpreter.hpp>` or
calls the interpreter. Each `PascalliXxxAST::run()` body drives its own
preorder/postorder tree walk and dispatches directly to `helpers::` functions.

New emitter helpers added to `emit_sem_passes.cpp`:

- `emit_scope_expr`, `emit_node_expr`, `emit_fact_check` — JSON operand → C++ expression
- `emit_predicate_expr`, `emit_match_cond` — match JSON → C++ boolean condition
- `emit_symbol_kind`, `emit_scope_kind`, `literal_bool` — enum/literal helpers
- `emit_step_body` — transpiles all 18 semantic opcodes to inline C++ calls
- `emit_helper_block` — generates shared walking utilities in the output file
- `emit_pass_process_fn` — generates a `*_process` function per pass (rules → if/steps)
- `emit_pass_walk_fn` — generates a `*_walk` function per pass (preorder/postorder)
- `emit_pass_class` — generates the `ASTPass` subclass (calls walk, prepares context)
`emit_passes_source` restructured to call these in sequence.

Generated `passes.cpp` structure (transpiled, no interpreter):

- Shared utilities block: `nmatch`, `cfield`, `own_scope`, `seq_items`,
  `extract_ident`, `extract_str`, `ident_role_eq`, `collect_children`,
  `resolved_type`
- For each pass: `{lang}_{pass}_process` + `{lang}_{pass}_walk` + `XxxAST` class
- `register_{lang}_semantic_passes()` unchanged in signature

`package.cpp` is kept; `passes.cpp` uses `get_{lang}_semantic_package()` for
tables and name-policy data (operator typing, builtins, case sensitivity).
The `--dynamic` interpreter path is unaffected.

CMakeLists.txt: changed the SEM `package.cpp` include condition from
`if(Dev)` to `if(EXISTS ...)` (mirroring the existing LOWER pattern), so
`package.cpp` is compiled unconditionally when present in the sem root.

Validated: zero-warning release build; `run_sem.py` → OK (23 tests).
Confirmed: generated `passes.cpp` contains 0 calls to `executeSemanticPassOrder`
and 28 occurrences of `nmatch` (the transpiled node-type dispatch).
