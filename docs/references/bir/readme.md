<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BIR References

BIR is BUCLE's Internal Representation. It is the shared execution-oriented IR
between AST plus semantic analysis and LLVM IR generation.

BIR is the boundary where control flow, values, memory operations, calls, and
terminators become explicit. Language-specific policy should be resolved before
this stage.

## References

* [`bir_overview.md`](./bir_overview.md)
* [`bir_module_model.md`](./bir_module_model.md)
* [`bir_type_system.md`](./bir_type_system.md)
* [`bir_values_and_instructions.md`](./bir_values_and_instructions.md)
* [`bir_builder_api.md`](./bir_builder_api.md)
* [`bir_function_and_block_model.md`](./bir_function_and_block_model.md)
* [`bir_runtime_helpers.md`](./bir_runtime_helpers.md)
* [`bir_dump_format.md`](./bir_dump_format.md)

## Remaining Detail To Add

The current pages describe the core BIR model as implemented. Future expansion
should add a dedicated verifier reference once `bucle::bir::verify` grows
beyond its current permissive implementation.
