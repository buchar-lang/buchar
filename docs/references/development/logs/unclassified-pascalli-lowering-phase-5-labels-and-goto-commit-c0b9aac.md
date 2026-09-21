<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli lowering — Phase 5: labels and goto (commit c0b9aac)

* Added `Context::labelBlocks` (label name → `BasicBlock*`); saved/restored in `lowerSubroutineBody`.
* Added `BirLowererVisitor::getOrCreateLabelBlock` — lazily creates a block in `C.currentFn`, saves/restores `C.B.BB`, returns a stable `std::deque`-backed pointer.
* `LabelEntryPointASTNode::visit`: fall-through branch if current block is unterminated, position at label block, lower attached statement.
* `GotoStatementASTNode::visit`: get-or-create label block, emit unconditional branch if current block is unterminated.
* Fixed forward-goto dead-code scenario: `CompoundStatementASTNode::visit` now bypasses the `lowerStatement` terminator guard specifically for `LabelEntryPointASTNode` via `dynamic_cast`. Regular statements are still skipped as dead code; label blocks are always processed since they may have predecessors from other goto statements.
* Added 2 new sem harness test cases: `goto_forward` (skips dead code), `goto_loop` (backward goto simulating a loop).
