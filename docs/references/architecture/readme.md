<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Architecture References

Architecture references describe the compiler pipeline, source-of-truth rules,
generated-output policy, and dynamic/hardcoded parity requirements.

## References

* [`compiler_pipeline_overview.md`](./compiler_pipeline_overview.md)
* [`dynamic_vs_hardcoded_modes.md`](./dynamic_vs_hardcoded_modes.md)
* [`dynamic_and_hardcoded_parser_architecture.md`](./dynamic_and_hardcoded_parser_architecture.md) — dynamic and hardcoded parser algorithms, AST Assembler entry points, and `cut`/`recover`/`predict` error response and dispatch
* [`source_of_truth_map.md`](./source_of_truth_map.md)
* [`generated_outputs_policy.md`](./generated_outputs_policy.md)
* [`language_generation_contract.md`](./language_generation_contract.md)
* [`semantic_and_lowering_wiring.md`](./semantic_and_lowering_wiring.md)
* [`parity_and_validation.md`](./parity_and_validation.md)
* [`fmt_system_reference.md`](./fmt_system_reference.md) — formatter opcode vocabulary, design rules, defaults mechanism, and guide for adding a formatter to a new language
* [`bud_format_reference.md`](./bud_format_reference.md) - the `.bud` portable binary container: header, descriptor tree, record framing, checksums, recovery, and the version-1 type-code vocabulary
