<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Includes and Modules

The grammar root is `languages/buchar/grammar/buchar.bgsyn`. It includes rule
modules from `languages/buchar/grammar/modules/`.

## Grammar Modules

| Module | Responsibility |
| --- | --- |
| `buchar_declarations.bgsyn` | top-level declarations, functions, grouped and tuple declarations |
| `buchar_dimensions.bgsyn` | physical-dimension expression grammar |
| `buchar_expressions.bgsyn` | value expressions, calls, postfixes, tuples, literals, constructors |
| `buchar_statements.bgsyn` | executable statements and statement lists |
| `buchar_symbolic.bgsyn` | `@...` symbolic operators |
| `buchar_types.bgsyn` | type syntax |

## Source Modules

BUCHAR source imports use `import a.b.name;`, optionally `import a.b.name as
alias;`. Importable files declare their module path with `module a.b.name;`.
The standard library lives under `languages/buchar/stdlib/`, organised by
subject (BUCHAR/7-4): `math/` holds `linalg.bu` and `sparse.bu`,
`physics/units/` holds the SI, CGS, and FPS unit-system modules, and
`physics/units/conv/` holds the direct conversion bridges.

A module is named by its path (BUCHAR/3-12): each dotted segment is a
directory and the last is the file, so `import math.sparse;` loads
`math/sparse.bu`. The path is joined, not searched for - first under the
importing file's own directory, then under each module search root in order
(BUCLE/MODPATH-1: `-I`/`--module-path`, `BUCLE_MODULE_PATH`, then
`buchar/stdlib/` beneath `--languages-dir`, the compiler's installation, and the
working directory's `languages/`) - so a relative path present under two of
them is decided by that order. `module not found` lists every directory tried.
The order is specified in `docs/cli/compile.md` under *Module search roots*. A single-segment import such
as `import mid;` names `mid.bu` beside the importing file.

A module's declared path must equal the path it is imported by. The modules of
one program must also have distinct file names: `a.x` and `b.x` are distinct
modules, but both are `x.bu`, and importing both is a source-located error.

Grammar builds the path as a `PATH` chain of `SequenceItemASTNode` over
`IdentifierASTNode` on both `UsesDeclarationASTNode` and
`ModuleDeclarationASTNode`; each segment carries the `module_path` role, so name
resolution never binds it. `module_path_text`
(`languages/buchar/sem/include/bucle/langs/buchar/sem/module_path.hpp`) joins
the chain and is the one definition of a module's spelling.

Unit/module resolution is part of language semantics and compile flow; grammar
only builds `UsesDeclarationASTNode`, `ModuleDeclarationASTNode`,
`InitializationBlockASTNode`, and `FinalizationBlockASTNode`.
