<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Pipeline Overview

BUCHAR follows the normal BUCLE language pipeline:

```text
source
  -> BUCHAR lexer
  -> BUCHAR parser
  -> BUCHAR AST
  -> BUCHAR semantic passes
  -> BUCHAR AST-to-BIR lowering
  -> BIR-to-LLVM
  -> object/executable
```

## Hardcoded Path

The `buchar` cut CLI and hardcoded `bucle compile --language buchar` path use the
submitted stable parser, semantic pass driver, and generated lowering engine
under `languages/buchar/`.

## Dynamic Path

The fused `bucle` CLI can run dynamic parse, semantic, and lowering modes using
the grammar and generated package data. Dynamic mode must remain behaviorally
equivalent to the hardcoded path. The parity harness exercises this contract for
compile tests.

## Generated Artifact Rule

The canonical inputs are the grammar modules, AST JSON, semantic JSON, lowering
JSON, handwritten hooks, handwritten Tier C ops, runtime, and provider files.
Generated files under `out/generated/` are diagnostic or intermediate outputs
until promoted by `bucle submit`.
