<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/09_collections/02_lists_and_sets.md"} -->
# Lists and sets

A `list` is an ordered sequence that grows and shrinks as the program runs,
and a `set` holds each distinct value once.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_09_lists_and_sets/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_09_lists_and_sets/main.bu"} -->

## How it works

- `list[string]` is a list of strings, initialised here from a bracket
  literal.
- `.append(x)` adds `x` at the end, and `.insert(0, x)` puts it at index 0,
  ahead of the rest. `.len` is the number of elements.
- `.pop()` removes the last element and returns it.
- `.extend(more)` appends every element of another list, and `.reverse()`
  reverses the order in place.
- `set[int] = []` starts empty. `.add(n)` puts `n` in the set, and adding a
  value already there leaves it unchanged: eleven digits give seven distinct
  values.
- `.contains(x)` answers whether `x` is in the set, and `.remove(x)` takes it
  out.
- `for n in [3, 1, 4, ...]` loops over a bracket literal directly.

## Activity

Add a `set[char]`, put every character of `"mississippi"` into it with a
loop, and print its `.len`.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_09_lists_and_sets_activity/main.bu"} -->

## See also

- [Arrays, dynamic arrays and views](01_arrays_and_views.md)
- [Associations](03_assoc.md)
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - list and set members.
