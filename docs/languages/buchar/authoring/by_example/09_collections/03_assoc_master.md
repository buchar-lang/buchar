<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/09_collections/03_assoc.md"} -->
# Associations

An `assoc` maps each key to one value, like a dictionary: it is looked up by
key, and counting how often each word occurs is the classic use.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_09_assoc/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_09_assoc/main.bu"} -->

## How it works

- `assoc[string, int]` maps `string` keys to `int` values. A bracket literal
  of `(key, value)` pairs fills it.
- `symbols["He"]` reads the value stored under a key.
- `.put(key, value)` inserts a new key or replaces the value of an existing
  one, and returns `true` only when it inserted: `"Be"` is new, `"H"` is not.
- `.contains(key)` answers whether the key is present.
- `.insert(key, value)` adds a key that is not yet there, and
  `counts[word] += 1` changes the value of one that is. The program asks
  `.contains` first, because reading or assigning `counts[word]` needs the key
  to exist, and `.insert` needs it not to.
- `for n at word in counts:` binds each value to `n` and its key to `word`.
  The order of the visit is unspecified, so the loop only adds the values up.
- `.remove(key)` deletes a key and its value.

## Activity

Count the letters of `"mississippi"` in an `assoc[char, int]`, the same way
the program counts words, and print the counts for `'s'`, `'i'`, `'p'` and
`'m'`.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_09_assoc_activity/main.bu"} -->

## See also

- [Lists and sets](02_lists_and_sets.md)
- [For loops](../06_flow_of_control/02_for_loops.md) - `at` and `where`.
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - assoc members and
  what stops a program.
