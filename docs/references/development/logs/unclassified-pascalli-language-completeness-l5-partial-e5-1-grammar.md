<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L5 partial: E5-1 (grammar + AST node)

`languages/pascalli/grammar/modules/pascalli_types.bgsyn`: new `<subrange_type_spec>`
rule — `<number> '..' <number>` action pops two `NumberASTNode`s and constructs
`SubrangeTypeASTNode(LOW, HIGH)`. Wired as a new alternative in `<type_specification>`
after `<enum_type_spec>`. Starts with `<number>`, unambiguous from all other alternatives.

`languages/pascalli/ast/pascalli_ast.json`: `SubrangeTypeASTNode` (LOW child, HIGH child)
added to the `pascalli_types` batch.

`gen` + `submit` run: AST, parser, lexer (and sem/lowering/init) artifacts regenerated
and submitted to `languages/pascalli/`.

Validated: build clean (100/100, `pascalli.exe` + `bucle.exe` link); parse smoke test
confirms `type Digits = 0..9;` → `SubrangeTypeASTNode(low=0, high=9)` and
`array [0..4] of integer` → `ArrayTypeSpecificationASTNode` (array bounds unaffected);
`run_sem.py` → OK (54 tests).

---
