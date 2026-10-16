<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Scope

A name declared inside a block lives until the block's closing `::`, and an
inner name may never hide an outer one, so a name means one thing wherever it
is read.

## The program

```buchar
let steps: int = 4;

# A name declared inside a block lives until the block's closing ::.
var position: float = 0.;
for step in range(steps):
    let stride: float = 0.5 * float(step + 1);
    position += stride;
::
print(position);

# A sibling block may use the same names again.
for step in range(2):
    let stride: float = 10.;
    print(step, stride);
::

# with binds names for one block; each sees the ones before it.
with half := position / 2.; quarter := half / 2.:
    print(half, quarter);
::

# A def reads and writes the file's top-level bindings.
var calls: int = 0;
def scaled(x: float) -> float:
    calls += 1;
    return x * float(steps);
::
print(scaled(1.5));
print(scaled(2.));
print(calls);
```

It prints:

```text
5
0 10
1 10
2.5 1.25
6
8
2
```

## How it works

- `let stride` inside the first `for` is a new binding on every pass, and it
  ends at the loop's `::`.
- The second loop is a sibling of the first, not inside it, so it may declare
  `step` and `stride` again.
- `with half := ...; quarter := half / 2.:` binds names for one block only.
  The bindings are immutable, are separated by `;`, and each sees the ones
  before it.
- A `def` reads and writes the bindings at the top level of the file:
  `scaled` reads `steps` and counts its own calls in `calls`.

## What the compiler refuses

A block may not declare a name that a block around it already holds:

```buchar
var total: int = 0;
for value in range(3):
    # An inner declaration may not reuse the name of an outer one.
    var total: int = value;   # error: 'total' would hide the 'total' declared at line 9; an inner declaration may not reuse an outer name
    print(total);
::
```

## Activity

Print `stride` on the line after the first loop, next to `position`, and read
what the compiler says about a name whose block has ended.

## See also

- [`let` and `var`](01_let_and_var.md)
- [References with `ref`](03_ref.md)
- [Diagnostics and error codes](../../user/diagnostics_and_pitfalls.md) - what
  to do when the compiler refuses a program.
