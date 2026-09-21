<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Dynamic vs Hardcoded Semantics

## Sources of Truth

* `languages/pascalli/sem/pascalli_sem.json`
* `languages/pascalli/sem/src/package.cpp`
* `languages/pascalli/sem/src/passes.cpp`
* `languages/pascalli/sem/src/module_resolution_pass.cpp`
* `src/compiler/sem/execution.cpp`
* `src/compiler/sem/interpreter.cpp`
* `tests/harness/test.py`

## Intended Parity

Pascalli must produce the same semantic facts in dynamic and hardcoded modes.
The default language pass plan is the same logical sequence in both modes:

`resolve-uses -> build-scopes -> collect-decls -> resolve-names -> resolve-builtins -> resolve-types`

The dynamic path interprets the semantic package. The hardcoded path runs the
registered generated-style C++ AST passes. Both paths share the same package
tables and the same handwritten hooks.

## AST Bridge Passes

`resolve-uses` is inherently C++ because it performs file I/O, provider parsing,
cycle detection, unit-scope creation, and unit init/final metadata collection.
It must run before interpreted semantic package execution in dynamic mode and
before normal semantic passes in hardcoded mode.

`pascalli_sem.json extensions.bridgePasses` declares this pre-package bridge
and the context fields preserved across the interpreter reset: owned `scopes`
and `symbols` first, then unit scope, path, init, and finalization metadata.

If future Pascalli AST passes populate `sem::Context` before dynamic package
interpretation, their context fields must be saved and restored across the
interpreter's context reset. Owned containers such as `scopes`, `symbols`, and
`types` must be restored before raw-pointer maps or vectors.

## Package Interpreted Facts

Dynamic interpretation must reproduce these hardcoded facts:

* `owningScope`
* `declaredSymbol`
* `resolvedSymbol`
* `resolvedCall`
* `resolvedType`
* `constValue`
* `valueCategory`
* semantic diagnostics

Any new semantic op or hook must be wired so both paths evaluate it the same way.

## Validation

Use the semantic parity harness for semantic changes. The expected standard is
that dynamic and hardcoded semantic outputs match for every relevant Pascalli
case, including generated semantic dumps.

For changes that also affect lowering or execution, semantic parity is necessary
but not sufficient; follow with compile parity validation so BIR, LLVM IR,
object, executable, and runtime behavior remain equivalent.
