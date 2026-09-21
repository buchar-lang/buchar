<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# `assoc[K, T]` Type Concept

## Purpose

`assoc[K, T]` is Buchar's strongly typed associative container.

- `K` is the key type.
- `T` is the associated value type.
- Keys are unique.
- `K` follows the same admissibility rules as `set[K]`: it must support the equality/hash semantics required for keyed lookup.
- The concrete storage representation is implementation-defined.

Conceptually:

```buchar
set[K]       # unique keyed values
assoc[K, T]  # unique keys carrying associated values
```

`assoc` is preferred over `map` because `map` should remain available for a future collection transformation such as `x.map(f)`. It is preferred over `association` because it is shorter while retaining the intended meaning.

## Declaration and initialization

```buchar
type Parameter = enum[mass, stiffness, damping];

var parameters: assoc[Parameter, float] = [
    (mass, 1.0),
    (stiffness, 250.0),
    (damping, 0.1)
];
```

The tuple pairs are initializer syntax only. `assoc[K, T]` is not semantically a `list[tuple[K, T]]`.

Duplicate keys are invalid because two values cannot be associated with the same unique key.

## Lookup

Existing subscript syntax is reused:

```buchar
let k: float = parameters[stiffness];
```

`assoc[K, T]` therefore extends the existing collection-subscript model:

```text
array[i]
matrix[i, j]
assoc[key]
```

Lookup should use keyed/hash semantics rather than linear list traversal.

## Iteration and locators

Existing `for ... at ...` syntax generalizes naturally:

```buchar
for value at key in parameters:
    print(key, value);
::
```

`at` denotes the locator identifying a value inside its collection:

```text
array          value at integer-index
matrix         value at i, j
list           value at integer-index
assoc[K, T]    value at key
```

Thus `at` should be understood as binding a collection-specific locator, not specifically an integer index.

Iteration order of `assoc` should be unspecified unless Buchar later defines an ordered associative type.

## Initial operations

A minimal interface can be:

```buchar
a.insert(key, value);
a.remove(key);
a.contains(key);
a[key];
a.len;
a.clear();
```

A useful safety rule is:

```buchar
a[key] = value;       # replace an existing association
a.insert(key, value); # create a new association
```

so assignment does not silently create a missing key.

## `variant`

Heterogeneous values remain explicit:

```buchar
var options: assoc[string, variant];
```

`variant` is only one possible `T`; heterogeneous behavior is not intrinsic to `assoc`.

## Implementation principle

The language contract specifies associative semantics, not a concrete representation.

A typical implementation may use hashing, while specialized key domains such as enums may later permit more efficient lowering, including direct ordinal indexing, without changing the Buchar source-level type.
