<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Generated semantic workflow — Phases 1–7 (commits 6166dc3, 02211ba, 7560c13)

* Defined the shared typed semantic package model (`bucle::sem::SemanticPackage`).
* Added reusable semantic contract validator layer (dependency ordering, traversal modes, opcode support, table references, hook declarations).
* Added shared semantic helper families for scope lookup/ownership, symbol declaration/lookup, builtin binding, type/category writes, constant writes, and operator typing.
* Refactored semantic interpreter onto model + validator + helpers; pass selection resolved before interpretation.
* Added semantic C++ emitter in `src/core/cppgen/`; generates native semantic package builder, generated pass classes, generated pass registration.
* Added `bucle gen sem --language <lang>` command.
* Added separate `BUCLE_LANG_<LANG>_SEM_SOURCE=Dev|Stable` source selection in CMake.
* Pascalli built and validated with generated semantic sources in SEM Dev mode; semantic dump, BIR, LLVM IR, and executable output all matched.
* Added semantic compile harness: `run_sem.py`, `update_golden_sem.py`, `sem_common.py`.
