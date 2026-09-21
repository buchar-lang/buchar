<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli lowering — Phase 1: BIR / LLVM infrastructure (commit 2fd4c80)

* Added `Op::Arg` instruction opcode for function-parameter access inside a callee body.
* Added `Builder` helpers: `br`, `cond_br`, `ret_void`, `ret_val`, `call_v`, `typeFnV`, `arg`, `add_f64`, `sub_f64`, `mul_f64`, `fdiv_f64`, `fcmp_f64`.
* Wired `Op::Icmp`, `Op::Fcmp`, `Op::Br`, `Op::CondBr`, `Op::Arg` in `bir_to_llvm.cpp`.
* Added dedicated print cases for `Op::Arg`, `Op::Br`, `Op::CondBr` in `printer.cpp`.
* Fixed `comparison_assignment_boolean` and `integer_relations_boolean_output` goldens.
