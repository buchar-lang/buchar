<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Lists and sets

A `list` is an ordered sequence that grows and shrinks as the program runs,
and a `set` holds each distinct value once.

## The program

```buchar
# A `list` grows and shrinks while the program runs, and keeps its order.
var queue: list[string] = ["mesh", "solve"];
queue.append("plot");
queue.insert(0, "read");
print(queue.len, queue[0], queue[3]);

let last: string = queue.pop();
print("popped", last, "- left", queue.len);

var more: list[string] = ["save"];
queue.extend(more);
queue.reverse();
for step at i in queue:
    print(i, step);
::

# A `set` holds each value once; adding a value it holds changes nothing.
var seen: set[int] = [];
for n in [3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5]:
    seen.add(n);
::
print("distinct digits:", seen.len);
print(seen.contains(4), seen.contains(7));

seen.remove(4);
print(seen.contains(4), seen.len);
```

It prints:

```text
4 read plot
popped plot - left 3
0 save
1 solve
2 mesh
3 read
distinct digits: 7
true false
false 6
```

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

## See also

- [Arrays, dynamic arrays and views](01_arrays_and_views.md)
- [Associations](03_assoc.md)
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - list and set members.
