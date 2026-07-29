## Dynamic arrays in Python-like BUCHAR

Dynamic arrays in BUCHAR should be first-class, typed, heap-allocated containers with contiguous storage, explicit length, and hidden capacity. They provide Python-like usability while lowering to efficient LLVM pointer arithmetic.

### Current implementation

The implemented spelling is `dynarray[T, extent, ...]`; bare `array[T]` is
rejected for dynamic storage. Active tests cover one-, two-, and three-rank
dynamic arrays, literal initialization, indexing and assignment, value copying,
ARC-owning elements, resize and shrink cleanup, rank/type diagnostics,
module-global storage, and runtime integer extent expressions. Locate current
coverage by source spelling and case name with
[Live Repository Inventory](../../references/development/live_repository_inventory.md);
do not use copied test-number ranges.

The `array[T]`, `array2[T]`, `ndarray[T, N]`, slicing, and non-owning `view[T]`
forms discussed below are design history or future surface unless separately
confirmed by current grammar and harness cases.

### 1. Grammar suggestions

The core type syntax should be:

```buchar
array[T]
view[T]
array2[T]
ndarray[T, N]
```

Typical declarations:

```buchar
var a: array[float64] = array[float64]();
var b: array[int32] = array[int32](1000);
var v: view[float64] = a[10 ..< 20];
```

Core operations should use method syntax:

```buchar
a.len
a.delta
a.capacity
a.append(x)
a.extend(values)
a.resize(n)
a.resize(n, fill=0.0)
a.reserve(n)
a.clear()
```

Indexing and slicing should remain Python-like:

```buchar
a[i]
a[i:j]
a[i ..< j]
```

For records stored in arrays:

```buchar
particles[i].x
particles[i].velocity
```

The safe indexing form is always:

```buchar
a[i]
```

Unchecked access, if introduced later, must be introduced through a separate
language decision. It is not part of the current BUCHAR grammar:

```buchar
# placeholder only; no current unchecked-access grammar
unchecked_set(a, i, value);
```

### 2. Semantic passes

The compiler should lower dynamic arrays through several semantic stages:

1. **Type resolution**
   Resolve `array[T]`, `view[T]`, `record`, `ndarray[T,N]`, and element types.

2. **Ownership and lifetime analysis**
   Distinguish owning arrays from non-owning views. Arrays own heap storage; views only reference existing storage.

3. **Bounds analysis**
   Prove safe index ranges where possible, especially in loops such as:

   ```buchar
   for i in 0 ..< a.len:
       a[i] = ...
   .
   ```

Here `..<` operator is adopted from Swift due to its convenience. It corresponds to the Python form

   ```buchar
    for i in range(0, a.len):
        a[i] = 0.0;
    .
   ```

4. **Mutation analysis**
   Check which arrays may be resized, appended to, or passed mutably.

5. **View invalidation analysis**
   Reject resizing or reallocation of an array while live views into it exist.

6. **Lowering to runtime representation**
   Lower:

   ```buchar
   array[T]
   ```

   to an internal structure equivalent to:

   ```c
   struct Array_T {
       T* data;
       usize len;
       usize delta;      # when .add(x) hits the capacity, capacity is increased by delta
       usize capacity;
   };
   ```

7. **LLVM lowering**
   Lower indexing and record field access to `getelementptr`, `load`, and `store`, with bounds checks removed when statically proven safe.

### 3. Validation

The validator should guarantee:

* Indexing is bounds-checked unless proven safe.
* `append`, `extend`, and `resize` preserve valid array state.
* New elements created by `resize` are initialized.
* `reserve` changes capacity but not length.
* Slices and views carry their own length metadata.
* Views cannot outlive the array storage they reference.
* Arrays cannot be reallocated while live views exist.
* Record field access is type-checked and lowered using fixed field offsets.
* Normal numerical code does not require raw pointers or unchecked indexing.
* Raw pointers, foreign buffers, manual allocation, unchecked indexing, pointer
  casts, and low-level interop need a separate language decision before grammar
  or lowering support is added.

The intended result is a safe source-level model with Python-like syntax and Pascal/C-like memory efficiency. Normal BUCHAR array operations should compile to direct LLVM memory access while preserving bounds safety, lifetime consistency, and type correctness.
