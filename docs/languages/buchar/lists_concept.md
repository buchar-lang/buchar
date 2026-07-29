## Lists in Python-like BUCHAR

`list[T]` is a general-purpose dynamic sequence. It is a **distinct type** from
`array[T]` — not an alias. Both share the same underlying memory model (contiguous
heap allocation, pointer + length + capacity), but they differ in growth semantics,
companion types, and the operations they expose.

### 1. Design decision

**Decision (recorded 2026-06-04):** `list[T]` and `array[T]` are distinct types
with separate runtime implementations and API surfaces.

The division of responsibility:

| Feature | `array[T]` | `list[T]` |
|---|---|---|
| Memory layout | Contiguous, typed | Contiguous, typed |
| Growth model | Fixed `delta` (predictable budget) | Factor-based (2×, Python-like) |
| Non-owning slice | `view[T]` companion | None |
| Primary use | Numerical buffers, SIMD, FFI | General sequences, records, string lists |
| Extra operations | `reserve`, `resize(n, fill)` | `insert(i,x)`, `pop()`, `remove(x)`, `reverse()` |
| Lowering | GEP + load/store with bounds check | Same internals, different API surface |

`array[T]` is the scientific primitive: it exposes memory-control operations
(`delta`, `view`, `reserve`, `resize` with a fill value) because scientific code
needs predictable allocation budgets and non-copying slices.

`list[T]` is the ergonomic general-purpose sequence: it exposes Python-style
manipulation operations (`insert`, `pop`, `remove`, `reverse`) because general
programming code needs flexible sequence editing, not memory control.

### 2. Grammar

Both types use the same generic-type bracket syntax already in the BUCHAR grammar:

```buchar
var numbers: list[int]    = list[int]();
var names:   list[string] = list[string]();
var points:  list[float]  = list[float](100);
```

### 3. Core operations

All operations use method syntax, matching Python's list API:

```buchar
lst.len                   // number of elements
lst.capacity              // allocated capacity
lst.append(x)             // add element at end
lst.insert(i, x)          // insert x before index i
lst.pop()                 // remove and return last element
lst.pop(i)                // remove and return element at index i
lst.remove(x)             // remove first occurrence of x
lst.extend(other)         // append all elements of another list
lst.reverse()             // reverse in place
lst.clear()               // remove all elements
```

Indexing and slicing remain Python-like:

```buchar
lst[i]                    // element access (bounds-checked)
lst[i ..< j]              // slice — returns a new list[T] (not a view)
```

Note: `list[T]` does not have a `view[T]` companion. Slicing produces a new
`list[T]` copy. If a non-copying window into a sequence is needed, use
`array[T]` and `view[T]` instead.

### 4. Runtime representation

The runtime struct mirrors `array[T]` but without the `delta` field:

```c
struct List_T {
    T*    data;
    usize len;
    usize capacity;
};
```

Growth strategy: when `append` or `insert` causes `len == capacity`, the list
doubles its capacity (×2), matching Python's amortised O(1) append.

### 5. Ownership and ARC

`list[T]` owns its heap storage. When a `list[T]` variable goes out of scope,
the storage is released via the ARC destructor registered at construction time.
Elements of reference types (strings, other lists) are ARC-released individually
before the backing buffer is freed.

### 6. Validation

The validator should guarantee:

- Indexing is bounds-checked unless statically proven safe.
- `insert` and `remove` maintain valid list state after reallocation.
- Slicing produces an independent copy; mutations to the slice do not affect
  the source.
- `pop()` on an empty list is a runtime error.
- `remove(x)` on a list that does not contain `x` is a runtime error.
- Normal list operations do not require unchecked or low-level access.

### 7. Relationship to `array[T]`

`list[T]` and `array[T]` are not interchangeable:

- `array[T]` is the right choice for numerical buffers, BLAS-style kernels,
  signal processing, and any code that needs `view[T]` slices or explicit
  memory reservation with a fill value.
- `list[T]` is the right choice for collections of records, strings, or any
  sequence that needs insertion, removal, or reversal.

Conversion between the two is explicit:

```buchar
// Planned (BUCHAR-5):
var a: array[float] = array[float].from_list(lst);
var l: list[float]  = list[float].from_array(a);
```

### 8. Implementation status

`list[T]` is implemented beyond grammar and AST support. Active harness cases
cover typed construction, constructor arguments, indexing, assignment and value
copy, literals, append/insert/remove/pop/extend/reverse/clear behavior, and
primitive, float, string, fixed-string, record, tuple, static-array,
dynamic-array, nested-collection, and ARC-owning elements. Representative cases
must be located by source spelling or case name with
[Live Repository Inventory](../../references/development/live_repository_inventory.md).

The design surface above is intentionally broader than the validated subset.
List slicing is not currently implemented, and any operation without an active
harness case must be checked against semantic/lowering/runtime source before use.
Conversion helpers shown as “Planned” remain proposals.
