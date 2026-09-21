<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli lowering — Phase 4: procedures and functions (commit c0b9aac)

* Added `Context::resultSlot`, `resultType`, `symToFn` fields.
* `IdentifierASTNode::visit` extended: function symbols with `resultSlot != kNoValue` map to the result slot (for `F := expr`) or load from it (for reading `F`).
* `ProcedureDeclarationASTNode::visit` and `FunctionDeclarationASTNode::visit` create BIR `Function` objects, register in `symToFn`, and call `lowerSubroutineBody`.
* `lowerSubroutineBody`: saves/restores context, creates entry block, allocates param slots via `Op::Arg` + alloca + store, allocates result slot for functions, lowers implementation sequence, emits return terminator.
* `FunctionCallASTNode::visit` emits `call_v` using args already in `C.val` — post-order guarantees children are visited first.
* General `ProcedureCallStatementASTNode` calls (non-builtin) resolved via `symToFn`.
* `forward`/`external` detection: checks if IMPLEMENTATION's first item is a `StringASTNode`.
* Fixed double-eval bug: `FunctionCallASTNode::visit` must NOT call `lowerExprTree(ARGUMENTS)`.
* Added 2 new sem harness test cases: `proc_call_basic`, `func_call_basic`.
