<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Semantic infrastructure (commit ad6385a)

* Added shared `bucle::sem` core (context, types, symbol, scope, value, builtin headers).
* Added `bucle_sem` CMake target wired into passes/lowering.
* Extended AST pass API with `ASTPassContext`.
* PassManager owns and exposes semantic context per language run.
* Semantic context threaded into `ASTLoweringOptions` and compile pipeline.
* Added shared semantic printer for `bucle::sem::Context`; `--print-sem` now available on `bucle compile` and `pascalli compile`.
* Added Pascalli semantic passes: scope construction, declaration collection, name resolution, builtin resolution, basic type resolution.
* Finalized generator-oriented semantic pass contract and instruction vocabulary.
