<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# References with `ref`

`ref[T]` declares a second name for storage that already exists - a variable,
one element of an array, or one field of a record - so a write through the
alias changes the original.

## The program

```buchar
# `ref[T]` declares a second name for storage that already exists.
var total: int = 5;
var hook: ref[int] = ref total;
hook *= 2;
print(total);

# An alias can name one element of an array ...
var counts: array[int, 3] = [0, 0, 0];
var middle: ref[int] = ref counts[1];
middle += 5;
middle *= 2;
print(counts[0], counts[1], counts[2]);

# ... or one field of a record.
type point = record:
    x: float = 0.;
    y: float = 0.;
::
var p: point = point();
var height: ref[float] = ref p.y;
height = 2.5;
print(p.x, p.y);

# Reading an alias reads the storage it names.
print(middle + hook);
```

It prints:

```text
10
0 10 0
0 2.5
20
```

## How it works

- `var hook: ref[int] = ref total;` makes `hook` another name for `total`.
  The `ref` before `total` takes the alias, and `hook *= 2` doubles `total`.
- `ref counts[1]` aliases one element of an array: `+=` and `*=` through
  `middle` change `counts[1]` and leave the other elements alone.
- `ref p.y` aliases one field of a record, so `height = 2.5` sets `p.y`.
- Reading an alias reads the storage it names: `middle + hook` is
  `counts[1] + total`.
- An alias is declared and given its target in one statement, and it names
  mutable storage: a `var`, never a `let`.

## Activity

Add `var first: ref[int] = ref counts[0];`, assign `first = 7;`, and print the
three elements of `counts` again.

## See also

- [Scope](02_scope.md)
- [Parameters: ref and own](../07_functions/02_ref_and_own.md) - `ref` on a
  parameter, written at the call too.
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - references and views.
