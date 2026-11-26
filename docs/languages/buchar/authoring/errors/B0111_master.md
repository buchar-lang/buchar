<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0111.md"} -->
# B0111: an argument is named in a call that is not a record construction

BUCHAR has no keyword arguments. Only a record construction takes
arguments by name, and there each name is one of the record's fields.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0111_bad/main.bu","outcome":"compile-error","code":"B0111"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0111_bad/main.bu"} -->

## Why

`drop` binds its arguments by position, so the names in the call cannot
put `20.0` in `height`. Read by position, the call would pass `9.81` as the
height, the wrong value with no error. The compiler refuses each name
instead. The same code reports a name in a builtin call such as
`print("a", end="")`, a method call, and a collection constructor, even
when a variable of that name is declared.

## The repair

Pass the arguments in the order the function declares them. To give a
value by name, make it a field of a record and construct the record:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0111_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
