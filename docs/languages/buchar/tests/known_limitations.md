# BUCHAR Known Limitations

Current limitations should be confirmed against `docs/todo.md` before starting
implementation work.

## Static Arrays

Static dense-array grammar, AST, semantic checks, storage, literals,
multi-index subscripts, assignment targets, and dimension/length inspection have
current harness coverage. Slicing, views, and broader array-library behavior
remain incomplete.

## Collection Types

Dynamic arrays, views, lists, and sets have type and constructor syntax, but not
complete runtime behavior.

## Symbolic Expressions

Symbolic AST nodes parse, and some declarations are semantically checked. The
full Symbolic VM stage that eliminates symbolic nodes before BIR lowering is not
complete.

## Unit Conversion Surface

Physical dimension checking is active. Unit declarations, selected stdlib unit
systems, direct conversion bridges, `using`, `rebase`, `show`, `in` source-unit
initializers, and dot specifiers have current coverage. The broader design
contract for physical-unit ergonomics remains larger than the implemented
surface.
