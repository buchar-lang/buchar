<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli lowering — Phase 3: control flow (commit c0b9aac)

* Implemented `if`/`else`, `while`, `repeat`/`until`, `for`/`to`/`downto`, `break`/`continue`, `case`/`otherwise`.
* Added `LoopContext` struct and `loopStack` to Context; `break` → loop exit, `continue` → loop header/step.
* Added `blockCounter` + `freshLabel()` to Context for unique block names.
* Fixed two iterator-invalidation bugs caused by `std::vector::push_back` reallocating under active raw pointers:
  * `Function::blocks` changed from `std::vector<BasicBlock>` to `std::deque<BasicBlock>` (`function.hpp`).
  * `Module::funcs` changed from `std::vector<Function>` to `std::deque<Function>` (`module.hpp`).
* Added 5 new sem harness test cases: `if_else_basic`, `while_countdown`, `repeat_until_basic`, `for_to_basic`, `case_basic`.
