<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI Design Rationale

This document owns the reasons behind settled PASCALLI design decisions. The
implemented surface is described by the language and semantic references;
open work belongs in `docs/todo.md`, and completed work belongs in phase logs.

## Function-result validation

Pascal spells a function return as an assignment to the function's own name.
That syntax is language policy rather than a generic assignment form, so its
return-type check remains in PASCALLI semantics. Validation runs after routine
signatures and expression types exist, reads the function's declared result
type directly, and reports incompatibility before lowering. Reordering the
generic resolver around one language's result syntax was rejected because it
would widen a local semantic contract into shared traversal behavior.

## Default heap strings

A zero-initialized PASCALLI heap-string slot denotes the empty string. Runtime
operations therefore accept a null payload wherever they accept a readable or
copyable string and preserve value behavior without allocating merely to
represent emptiness. Eagerly allocating empty values for every scalar, record,
array, and unit-global leaf was rejected because it would require recursive
initialization and teardown machinery while giving the source language no
observable benefit.
