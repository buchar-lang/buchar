# BUCHAR Known Limitations

Current limitations should be confirmed against `docs/to-do.md` before starting
implementation work.

## Static Arrays

Static dense-array grammar and AST support exists, including nested array
literals and multi-index subscripts. Full semantic validation, initializer shape
checking, storage layout, and lowering remain incomplete.

## Collection Types

Dynamic arrays, views, lists, and sets have type and constructor syntax, but not
complete runtime behavior.

## Symbolic Expressions

Symbolic AST nodes parse, and some declarations are semantically checked. The
full Symbolic VM stage that eliminates symbolic nodes before BIR lowering is not
complete.

## Unit Conversion Surface

Physical dimension checking is active, but unit conversion and rebase behavior
are narrower than the design contract.
