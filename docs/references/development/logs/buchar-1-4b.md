<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-4B - Follow-up: Point the module-structure caret at the offending statement

**Commit:** `dbbefd3c` (2026-07-30)

Diagnostics used a default SourceLocation{}, rendering at 1:1 on the module line instead of the statement being rejected. Now 3:1 on print("hi");, one positioned error per offending statement, column tracks indentation.

earliest_location() takes the min position over the subtree via the generic BaseASTNode::traverse visitor: a CallASTNode's own token is its '(', so anchoring on the item node pointed mid-line.

Positioning is root-file only. SemDiagnostic has no path field and the engine indexes the primary input's lines by loc.line, so an imported module's numbers would render a line from the wrong file. New positioned parameter: true from run(), false from resolve_module(). t315/t316-t333 goldens byte-unchanged.

**Validated** — dev + stable clean; BUCHAR 487/487, only t506's golden moved; PASCALLI sem, BUBAS frontend + compile, validate_agent_docs.py green.
