<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Known Limitations

Current limitations should be confirmed against `docs/todo.md` before starting
implementation work.

## Static Arrays

Static dense-array grammar, AST, semantic checks, storage, literals,
multi-index subscripts, assignment targets, and dimension/length inspection have
current harness coverage. Slicing, views, and broader array-library behavior
remain incomplete.

## Collection Types

Owning dynamic arrays, lists, and sets have active semantic, lowering, runtime,
copy, mutation, aggregate/ARC, and diagnostic coverage. Dynamic arrays support
multiple ranks, resize, runtime extents, rank compatibility checks, and current
module-global paths. Lists cover literals and supported primitive/composite
elements. Sets cover add/remove/contains/rehash and supported primitive or
composite keys.

General slicing and non-owning view behavior remain incomplete. Collection API
surface beyond the active harness cases must not be assumed implemented. Sets
of sets are rejected.

## Fixed Strings and Aggregates

Fixed strings have current local, aggregate, collection, module-global,
parameter, return, copy, mutation, operation, capacity-boundary, and runtime
overflow coverage. Remaining claims about representation or ABI extensions
must be checked against current `docs/todo.md`; aggregate/global support is no
longer a general limitation.

Record, tuple, static-array, dynamic-array, list, set, and string combinations
have broad value-copy and ARC coverage, including selected cross-module globals,
parameters, signatures, and returns. This does not imply every nested composite
or future `Vector`/`Matrix` form is implemented.

## Symbolic Expressions

Symbolic operators run at compile time: they are eliminated before ordinary
semantic checking and rendered back to source-shaped code before lowering, so no
symbolic node reaches BIR. The supported operator surface is what active cases
cover, and an operator declines what it cannot decide with a positioned
compile-time diagnostic; the user-visible limits are in
`docs/languages/buchar/user/current_limits.md`.

## Unit Conversion Surface

Physical dimension checking is active. Unit declarations, selected stdlib unit
systems, direct conversion bridges, `using`, `rebase`, `show`, `in` source-unit
initializers, and dot specifiers have current coverage. The broader design
contract for physical-unit ergonomics remains larger than the implemented
surface.
