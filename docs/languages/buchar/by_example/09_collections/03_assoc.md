<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Associations

An `assoc` maps each key to one value, like a dictionary: it is looked up by
key, and counting how often each word occurs is the classic use.

## The program

```buchar
# An `assoc` keeps one value for each key.
var symbols: assoc[string, int] = [("H", 1), ("He", 2), ("Li", 3)];
print(symbols.len, symbols["He"]);

# `put` inserts or replaces, and answers true only when it inserted.
print(symbols.put("Be", 4));
print(symbols.put("H", 1));
print(symbols.contains("Be"), symbols.contains("B"));

# Counting: look a key up before reading it.
var counts: assoc[string, int];
for word in ["red", "blue", "red", "green", "red", "blue"]:
    if counts.contains(word):
        counts[word] += 1;
    else:
        counts.insert(word, 1);
    ::
::
print("red", counts["red"], "blue", counts["blue"], "green", counts["green"]);

# A loop visits every key once, in no particular order, so this one adds.
var total: int = 0;
for n at word in counts:
    total += n;
::
print("words counted:", total);

counts.remove("green");
print(counts.len);
```

It prints:

```text
3 2
true
false
true false
red 3 blue 2 green 1
words counted: 6
2
```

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

## See also

- [Lists and sets](02_lists_and_sets.md)
- [For loops](../06_flow_of_control/02_for_loops.md) - `at` and `where`.
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - assoc members and
  what stops a program.
