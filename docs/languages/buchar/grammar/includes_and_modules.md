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

BUCHAR source imports use `import module_name;`. Importable files declare their
module name with `module module_name;`. The standard library lives under
`languages/buchar/stdlib/`, organised by subject (BUCHAR/7-4): `math/` holds
`linalg.bu` and `sparse.bu`, `physics/units/` holds the SI, CGS, and FPS
unit-system modules, and `physics/units/conv/` holds the direct conversion
bridges.

A module is named by its bare filename regardless of where in that tree it
sits, so `import sparse;` resolves `math/sparse.bu`. The search order is the
importing file's own directory, then the library root and every subdirectory
beneath it. Two library files sharing one basename are a source-located
`ambiguous module` error rather than a silent choice.

Unit/module resolution is part of language semantics and compile flow; grammar
only builds `UsesDeclarationASTNode`, `ModuleDeclarationASTNode`,
`InitializationBlockASTNode`, and `FinalizationBlockASTNode`.
