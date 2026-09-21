<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Reading Small Floats from AST Nodes

## Status

**Resolved at the infrastructure level (June 2026).** `getField<double>` and
`setField<double>` in `ast_kernel.hpp` now bypass the string round-trip entirely
and operate directly on the stored `double` via `getterAny` / `setterAny`.
The historical problem description and workaround are retained below for context.

## The Problem (historical)

`ast_kernel.hpp::getField<T>` for arithmetic `T` routed through `getFieldStr`,
which calls the node's string getter.  For `NumberLiteralASTNode`, the `"value"`
field's generated string getter is:

```cpp
out = std::to_string(static_cast<NumberLiteralASTNode*>(obj)->value);
```

`std::to_string(double)` uses `"%.6f"` formatting — six decimal places, not six
significant digits.  For small values the loss of precision is severe:

```
std::to_string(3.33564095e-3)  →  "0.003336"   (4 significant digits)
std::stold("0.003336")         →  3.336e-3
```

The recovered value differed from the source constant by ~0.084 %, which was
enough to shift a computed conversion factor outside acceptable bounds.
For example, the statvolt→volt conversion factor:

```
1 / 3.33564095e-3  =  299.792 V   (correct)
1 / 3.336e-3       =  299.760 V   (wrong — 32 mV off)
```

## The Infrastructure Fix

`include/bucle/compiler/frontend/ast/ast_kernel.hpp` — in both `getField<T>`
and `setField<T>`, the `is_arithmetic_v<T>` branch now checks `T == double` and
`f.role == FieldRole::Scalar` first.  When both hold, it uses `f.getterAny` /
`f.setterAny` to read or write the `double` value directly — no string
conversion, no precision loss.  The string path is retained as the fallback for
other arithmetic types (integral, non-double floating-point).

After this fix, `getField("value", double_var)` returns the exact IEEE 754 value
stored in the AST node for any `double` scalar field, across all languages.

## Workaround (now redundant)

Before the infrastructure fix, the workaround was to read the `"text"` field
(the original source spelling) and convert it with `std::stod`:

```cpp
std::string txt;
if (node->getField("text", txt) && !txt.empty()) {
    try { return std::stod(txt); } catch (...) {}
}
double v = 1.0;
node->getField("value", v);
return v;
```

This pattern is still present in `evalRuleFactor` in
`languages/buchar/sem/src/json_hooks.cpp` (BUCHAR-PU-H, June 2026) and is now
redundant but harmless.

## Where the Issue Was First Diagnosed

`languages/buchar/sem/src/json_hooks.cpp` — `evalRuleFactor`, the
`NumberLiteralASTNode` case.  The function accumulates the scalar factor of a
unit-conversion rule RHS expression tree.  Even a sub-0.1 % error in one factor
propagates to every conversion that uses that rule (including multi-dimensional
compound matches).

Diagnosed during BUCHAR-PU-H (June 2026) when `show SI: (1 [statvolt])` printed
`299.76 [volt]` instead of the correct `299.792 [volt]`.

## String API

The string getter (`getterStr`) in generated double field descriptors was also
fixed at the generator level (`src/gen/templates/ast/field_descriptor_double.tpl`)
to use `std::to_chars` instead of `std::to_string`.  Both the typed path
(`getField<double>`) and the string path (`getFieldStr`) now produce
full-precision, round-trip-accurate results for all double fields across all
languages.

## Related References

* [Debugging Pipeline Failures](debugging_pipeline_failures.md) — localize
  which pipeline stage is producing an unexpected numeric result before
  changing code.
* `include/bucle/compiler/frontend/ast/ast_kernel.hpp` — `getField<T>` /
  `setField<T>` templates, `is_same_v<T, double>` + `FieldRole::Scalar` branch.
