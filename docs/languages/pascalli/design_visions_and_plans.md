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

## Writing a shared heap string

Assignment shares a heap string's payload by retaining it, so `Insert` and
`Delete` first make the target's payload its own: a payload another variable
still holds is copied, and the copy is written and stored back into the target,
which may be a `var` parameter's referent. The other variable keeps its value,
as an AnsiString's does. The rule is BUCLE's `bucle_string_arc_unique`, shared
with BUCHAR, which records the decision as DG-1-57-A in its design document.
Keeping the write visible through every alias was rejected: it made assignment
mean something other than a value copy whenever a mutator followed it.

## Shift counts and `shr`

`shr` stays logical: it shifts in zeros, so `-8 shr 1` is
9223372036854775804, as Pascal's `shr` is. PASCALLI says so with
`logicalShiftRight` in its lowering contract; core otherwise shifts a signed
value arithmetically, as BUCHAR does. The count rule is BUCLE's and the same in
every language: a count of 64 or more gives 0, and a negative count is a
compile error when it is a literal or a `const` and a runtime error otherwise.
Before it, a count outside 0..63 reached LLVM as poison and printed whatever the
processor left. The decision is DG-1-60-F in `docs/visions.md`.
