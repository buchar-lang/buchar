<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Includes and Modules

Pascalli has two distinct module concepts:

* grammar modules included by the root `.bgsyn` file
* Pascalli language units parsed and compiled through the `uses` mechanism

## Grammar Includes

Source file:

* `languages/pascalli/grammar/pascalli.bgsyn`

The root grammar includes:

```text
modules/pascalli_arithmetics.bgsyn
modules/pascalli_conditionals.bgsyn
modules/pascalli_constants.bgsyn
modules/pascalli_declarations.bgsyn
modules/pascalli_labels.bgsyn
modules/pascalli_loops.bgsyn
modules/pascalli_parameters.bgsyn
modules/pascalli_procedures.bgsyn
modules/pascalli_statements.bgsyn
modules/pascalli_types.bgsyn
modules/pascalli_values.bgsyn
modules/pascalli_variables.bgsyn
```

The include path is declared in `languages/pascalli/manifest.json`:

```text
languages/pascalli/grammar/modules
```

## Program and Unit Start Forms

The root start rule accepts either:

```text
program ... .
unit ... .
```

Program AST root:

* `ProgramDeclarationASTNode`

Unit AST root:

* `UnitDeclarationASTNode`

## Language Units

Language unit behavior is implemented outside the grammar by semantic and
compile orchestration code.

Canonical sources:

* `languages/pascalli/sem/src/module_resolution_pass.cpp`
* `languages/pascalli/interface/src/pascalli_control_panel.cpp`
* `src/cli/cmd/compile_engine.cpp`
* `docs/references/llvm/unit_module_linkage.md`

`ModuleResolutionPass` resolves `uses` clauses, discovers sibling unit files,
detects cycles, parses units through the Pascalli provider, and injects
interface declarations into `sem::Context`.

## Dynamic and Hardcoded Note

Current Pascalli unit parity depends on a dynamic bridge pass plus hardcoded
unit compilation for unit files. Unit files require C++ file-I/O behavior and
are compiled through the hardcoded provider path even when the outer program is
compiled in dynamic mode.
