<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Lowering References

Lowering references describe the AST -> BIR stage.

This stage receives the AST and `bucle::sem::Context`, then emits a
`bir::Module`. It is language-aware at the AST boundary, but should lower into
shared BIR concepts rather than backend-specific LLVM policy.

## References

* [`ast_to_bir_lowering_overview.md`](./ast_to_bir_lowering_overview.md)
* [`lowering_package_reference.md`](./lowering_package_reference.md)
* [`lowering_instruction_vocabulary.md`](./lowering_instruction_vocabulary.md)
* [`lowering_interpreter.md`](./lowering_interpreter.md)
* [`lowering_hooks_reference.md`](./lowering_hooks_reference.md)
* [`lowering_cpp_generation.md`](./lowering_cpp_generation.md)
* [`lowering_dynamic_hardcoded_parity.md`](./lowering_dynamic_hardcoded_parity.md)
