<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Semantic References

Semantic references describe how AST-keyed meaning is produced before BIR
lowering begins.

The semantic stage consumes AST and produces `bucle::sem::Context`. Lowering
reads that context; it should not re-derive facts that belong to semantic
analysis.

## References

* [`semantic_pipeline_overview.md`](./semantic_pipeline_overview.md)
* [`semantic_context_reference.md`](./semantic_context_reference.md)
* [`semantic_package_reference.md`](./semantic_package_reference.md)
* [`semantic_instruction_vocabulary.md`](./semantic_instruction_vocabulary.md)
* [`semantic_pass_interpreter.md`](./semantic_pass_interpreter.md)
* [`semantic_cpp_generation.md`](./semantic_cpp_generation.md)
* [`semantic_hooks_reference.md`](./semantic_hooks_reference.md)
* [`semantic_dynamic_hardcoded_parity.md`](./semantic_dynamic_hardcoded_parity.md)
