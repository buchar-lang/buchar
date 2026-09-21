<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli lowering — Phase 2: statement-level lowering architecture (commit 2fd4c80)

* Added `Context::currentFn` to track the BIR function currently being built.
* Added `BirLowererVisitor::lowerStatement` — null/terminator guard + `accept(*this)` dispatch.
* Added `BirLowererVisitor::lowerExprTree` — `collectPostOrder` + visit each node (unchanged post-order for expressions).
* `CompoundStatementASTNode::visit` is now the sequential statement driver: iterates STATEMENTS via `forEachSequenceItem`, calls `lowerStatement` per item.
* `AssignmentStatementASTNode::visit` and `ProcedureCallStatementASTNode::visit` call `lowerExprTree` on sub-expressions before emitting.
* `ProgramDeclarationASTNode::visit` body walk replaced with `lowerStatement(mainNode)`.
