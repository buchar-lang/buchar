<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Parameters: ref and own

A plain parameter is read-only; `ref` lets a function change the caller's
variable, and `own` gives the function a copy of its own to change.

## The program

```buchar
# `ref` lets a function write the caller's variable. The caller writes
# `ref` at the call too, so a change to its value is never hidden.
def scale_all(ref values: list[float], factor: float) -> void:
    for ref v in values:
        v *= factor;
    ::
::

def exchange(ref a: int, ref b: int) -> void:
    let kept: int = a;
    a = b;
    b = kept;
::

# `own` hands the function a copy of its own, which it may change freely.
def shout(own text: string) -> string:
    text += "!";
    insert(">> ", ref text, 1);
    return text;
::

var readings: list[float] = [1.5, 2., 4.25];
scale_all(ref readings, 2.);
print(readings[0], readings[1], readings[2]);

var x: int = 1;
var y: int = 2;
exchange(ref x, ref y);
print(x, y);

var word: string = "hello";
print(shout(word));
print(word);
```

It prints:

```text
3 4 8.5
2 1
>> hello!
hello
```

## How it works

- `ref values: list[float]` makes `values` another name for the caller's
  list, and `for ref v in values:` makes `v` another name for each of its
  elements in turn, so `v *= factor` changes `readings` itself.
- `ref` is written at the call too, `scale_all(ref readings, 2.)`, so the
  call site shows which arguments may change.
- `exchange(ref x, ref y)` writes both of its arguments: `x` and `y` trade
  their values.
- `own text: string` hands `shout` a copy of the argument. The function
  changes the copy with `+=` and `insert`, and `word` still holds `hello`.
- `insert(">> ", ref text, 1)` puts its first argument before position 1 of
  `text`: the positions `insert` uses count from 1. `insert` changes the string
  it is given, so that argument takes `ref` like any other that may change.

## What the compiler refuses

A parameter with neither `ref` nor `own` cannot be changed, and the program
does not compile:

```buchar
# Without `own` or `ref`, a parameter cannot be changed.
def shout(text: string) -> string:
    text += "!";   # error: assignment to immutable parameter 'text'; a parameter without 'ref' or 'own' is an immutable borrow - declare it 'ref' to change the caller's value or 'own' to work on a local copy
    return text;
::

print(shout("hello"));
```

The message names both ways out: `ref` to change the caller's value, `own` to
work on a copy.

## Activity

Remove both `ref` markers from the call `exchange(ref x, ref y)`, keep them in
the definition, and read what the compiler says about each argument.

## See also

- [Defining functions](01_defining_functions.md)
- [BUCHAR style contract](../../buchar_style_contract.md) - why a mutating
  call writes `ref`.
- [Diagnostics and error codes](../../user/diagnostics_and_pitfalls.md)
