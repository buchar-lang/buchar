<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Dynamic vs Hardcoded Semantics

BUCHAR must keep dynamic and hardcoded semantic behavior identical.

## Hardcoded Semantics

The hardcoded path uses generated C++ in `languages/buchar/sem/src/passes.cpp`.
This is the path used by the BUCHAR cut CLI and normal stable compilation.

## Dynamic Semantics

The dynamic path uses `languages/buchar/sem/src/package.cpp`, which contains the
generated package structure and raw JSON consumed by the semantic interpreter.

## Parity Contract

Changes to `buchar_sem.json` or semantic hooks require:

```text
bucle gen --language buchar
bucle submit --language buchar --what sem
```

Then run compile parity validation through `tests/harness/test.py`.
Never leave a semantic rule present in only one path.
