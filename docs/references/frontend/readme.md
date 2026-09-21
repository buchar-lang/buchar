<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Frontend References

Frontend references cover grammar-driven parsing, lexer support, AST generation,
and AST construction through the AST Engine.

The frontend stage produces the source-oriented AST consumed by semantic passes.
It should not encode BIR or LLVM backend policy.

## Existing References

* [`ast_engine_overview.md`](./ast_engine_overview.md)
* [`ast_generation_contract.md`](./ast_generation_contract.md)
* [`ast_computer_api.md`](./ast_computer_api.md)
* [`ast_assembler_instruction_set.md`](./ast_assembler_instruction_set.md)
* [`ast_node_factory_api.md`](./ast_node_factory_api.md)
* [`lexer_engine_api.md`](./lexer_engine_api.md)
* [`lexer_engine_config.md`](./lexer_engine_config.md)
* [`token_printing_api.md`](./token_printing_api.md)
* [`bucle_grammar.md`](./bucle_grammar.md)
