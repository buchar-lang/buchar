<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR `variant` Type — Concept

## 1. Definition

`variant` is a built-in heterogeneous scalar type. It can contain exactly one of:

```text
int
float
complex
string
```

The variable itself always has static type `variant`; only the active payload alternative changes at runtime.

```buchar
var x: variant;

x = 42;
x = 3.14;
x = complex(...);
x = "text";
```

Conceptually:

```text
variant = int | float | complex | string
```

This is a fixed tagged union, not a general dynamic object type.

---

## 2. Motivation

The primary use case is heterogeneous scalar storage:

```buchar
let values: list[variant] = [
    42,
    "done",
    2.71,
    complex(...)
];

for x in values:
    print(x, x.typename);
::
```

`list[variant]` remains statically homogeneous: every element has type `variant`.

This is useful for configuration values, metadata, table-like data, serialization, and interoperability without weakening BUCHAR's numerical type system.

---

## 3. Allowed and rejected payloads

Accepted:

```text
int
float
complex
string
```

Examples:

```buchar
var v: variant = 42;
v = 3.14;
v = complex(...);
v = "hello";
```

Rejected at compile time:

```buchar
v = point(...);          # record
v = [1, 2, 3];          # collection
v = matrix_value;
v = ref x;
v = some_view;
v = distance;            # dimensioned quantity
```

The restriction avoids arbitrary runtime type descriptors, reflection, generic object boxing, and lifetime handling for user-defined structures.

---

## 4. Type inspection and extraction

The inspection and projection operations are:

```buchar
x is T
x as T
```

`is` tests the active alternative without changing the static type of `x`:

```buchar
if x is int:
    print("integer");
::
```

`as` asserts the exact active alternative and exposes its ordinary statically
typed value. It does not convert the payload:

```buchar
if x is int:
    let n: int = x as int;
    print(n + 1);
::
```

A mismatched extraction is a runtime error:

```buchar
var x: variant = "hello";
let n: int = x as int;        # runtime error
```

Implicit extraction is forbidden:

```buchar
var x: variant = 42;
let n: int = x;               # compile-time error
```

Thus the boundary between dynamic discrimination and ordinary BUCHAR typing stays explicit.

---

## 5. Type-based `match`

`variant` should integrate with `match`:

```buchar
match value:
    case type int x:
        print("integer", x);
    case type float x:
        print("real", x);
    case type complex x:
        print("complex", x);
    case type string x:
        print("text", x);
::
```

Inside each arm, the case variable has the matched static type.

Because the alternative set is closed, the compiler can check exhaustiveness.

A partial match may use `else`:

```buchar
match value:
    case type int x:
        print(x);
    case type float x:
        print(x);
    else:
        print("complex or string");
::
```

This should be the preferred control-flow mechanism. `.typename` is mainly diagnostic.

---

## 6. `typename`

```buchar
var x: variant = 3.14;
print(x.typename);             # float
```

Possible values are fixed:

```text
int
float
complex
string
```

No general runtime type-name system is required.

---

## 7. Narrow integer types

BUCHAR also has:

```text
int8 int16 int32 int64
uint8 uint16 uint32 uint64
```

The simplest contract is to keep only one integer alternative, `int`.

Narrow integers are widened when boxed:

```buchar
var n: int8 = 5;
var x: variant = n;
print(x.typename);             # int
```

This keeps the runtime tag set minimal.

---

## 8. Quantities

Dimensioned values should not enter `variant` through implicit erasure:

```buchar
var distance: meter = 5.;
var x: variant = distance;     # error
```

Converting `meter` to an unqualified `float` would bypass BUCHAR's dimensional safety. A dynamic quantity type, if ever needed, should be a separate concept.

---

## 9. Runtime representation

All alternatives are known at compile time, so every `variant` can have one fixed layout:

```cpp
enum class VariantKind {
    Int,
    Float,
    Complex,
    String
};

struct Variant {
    VariantKind kind;
    union {
        int64_t i;
        double f;
        Complex c;
        String s;
    } payload;
};
```

The ABI is a 24-byte, 8-byte-aligned `{ i64 tag, [2 x i64] payload }` aggregate.
Tags are `INT=0`, `FLOAT=1`, `COMPLEX=2`, and `STRING=3`; the all-zero state is
the deterministic `int(0)` default.

Only `string` requires managed lifetime handling. No generic type descriptor or arbitrary heap boxing is necessary.

Assignment is therefore simple:

1. release the previous string payload if active;
2. set the new tag;
3. store the new payload.

---

## 10. Operators

`variant` should not initially forward ordinary operators dynamically:

```buchar
var a: variant = 5;
var b: variant = 2.5;

a + b;                        # error
a * b;                        # error
```

Use `as` or `match` before computation.

This prevents creation of a second dynamic arithmetic system with its own promotion and dispatch rules.

---

## 11. Collections

Primary supported use:

```text
list[variant]
```

Also reasonable:

```text
array[variant, N]
```

Initially reject `variant` as an element type of algebraic numerical containers:

```text
vector[variant, N]
matrix[variant, N, M]
sparsematrix[variant, N, M]
```

These containers rely on homogeneous numerical semantics and optimized storage.

---

## 12. Printing and equality

`print(variant)` can dispatch directly over the four fixed alternatives.

Direct variant equality uses strict active-type equality:

```text
variant(int, 42) == variant(int, 42)
variant(int, 42) != variant(float, 42.0)
```

This avoids hidden coercion rules inside `variant`.

`variant` remains invalid as a `set` key because no compatible variant hash is
defined.

---

## 13. Recommended initial contract

> `variant` is a built-in, statically defined heterogeneous scalar type whose runtime value contains exactly one of `int`, `float`, `complex`, or `string`. Assignment may change the active alternative. Unsupported payload types are rejected at compile time, and extraction back to an ordinary type is explicit.

Core syntax:

```buchar
var x: variant;

x = 42;
x = 3.14;
x = complex(...);
x = "text";

x is int
x as int
x.typename
```

Type discrimination:

```buchar
match x:
    case type int value:
        ...
    case type float value:
        ...
    case type complex value:
        ...
    case type string value:
        ...
::
```

Initially exclude:

```text
records and user-defined payloads
collections as payloads
ref/view payloads
dimensioned quantities
implicit variant -> T
dynamic member forwarding
dynamic subscripting
dynamic arithmetic
variant-valued vector/matrix/sparsematrix
```

---

## 14. Assessment

The restricted design fits BUCHAR well.

It provides heterogeneous scalar values while preserving a closed compile-time type universe. The compiler still knows every legal payload type, can reject unsupported assignments before LLVM emission, can use one fixed storage layout, and can check `match` exhaustiveness.

The only dynamic property is the active tag:

```text
INT | FLOAT | COMPLEX | STRING
```

Therefore `variant` should be treated as a **statically defined tagged scalar union**, not as a general dynamic type system.
