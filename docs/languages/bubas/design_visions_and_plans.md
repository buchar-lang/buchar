<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Design Rationale

This document owns the reasons behind settled BUBAS design decisions. The
implemented surface is described by the language and semantic references;
open work belongs in `docs/todo.md`, and completed work belongs in phase logs.

## Semantic safety filter

BUBAS uses one handwritten semantic pass named `bubas_semantic_filter`. Its
first stage collects program lines, array contracts, and `DEF FN` signatures;
its second stage walks expressions and statements postorder to validate uses
and populate resolved types. The small type domain is `number`, `string`,
`void`, and `error`, with BASIC boolean results remaining numeric.

One pass fits BUBAS because scalar variables are implicit and suffix-typed.
Forcing them through the generic declaration and scope pipeline used by
PASCALLI and BUCHAR would add declaration machinery without improving BUBAS's
language contract. Splitting the expression grammar by type was also rejected:
it would duplicate grammar while leaving forward functions, arity, arrays, and
line targets unsolved.

The same factory runs in both compilation modes. Hardcoded compilation names
it in the default AST pass plan; dynamic compilation names it as a pre-package
bridge and preserves its type facts across package interpretation. The public
type name `number` is owned by the BUBAS pass because the generic builtin type
map deliberately contains only shared spellings.
