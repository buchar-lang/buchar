<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Shared BIR / LLVM path and output runtime (commit a5efc36)

* Added working `alloca`, `load`, `store` support in BIR and LLVM lowering.
* Added BIR constants for floating-point and C-string values.
* Typed output runtime shims: integer, real, boolean, string, newline.
* Output runtime moved to dedicated layer: `include/bucle/runtime/llvm_runtime.hpp`, `src/runtime/llvm_runtime.cpp`.
