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
`languages/buchar/stdlib/` and currently includes `si_units.bu`, `si_prefixes.bu`,
CGS/FPS unit-system modules, and direct conversion bridge modules.

Unit/module resolution is part of language semantics and compile flow; grammar
only builds `UsesDeclarationASTNode`, `ModuleDeclarationASTNode`,
`InitializationBlockASTNode`, and `FinalizationBlockASTNode`.
