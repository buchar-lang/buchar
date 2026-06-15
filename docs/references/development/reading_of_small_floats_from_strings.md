# Reading Small Floats from AST Nodes

## The Problem

`ast_kernel.hpp::getField<T>` for arithmetic `T` routes through `getFieldStr`,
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

The recovered value differs from the source constant by ~0.084 %, which is
enough to shift a computed conversion factor well outside acceptable bounds.
For example, the statvolt→volt conversion factor:

```
1 / 3.33564095e-3  =  299.792 V   (correct)
1 / 3.336e-3       =  299.760 V   (wrong — 32 mV off)
```

The structural root cause is in `include/bucle/compiler/frontend/ast/ast_kernel.hpp`
(the `else if constexpr(std::is_arithmetic_v<T>)` branch, currently lines 131–137).
The branch converts via string, so precision is capped by the field's string getter.

## The Fix Pattern

`NumberLiteralASTNode` stores both a `double value` field (binary, full precision)
**and** a `std::string text` field (the original source spelling, verbatim).  When
you need a precise double from a number literal, read `"text"` and convert it
yourself:

```cpp
// Read the original source text to avoid precision loss from std::to_string
// round-trip inside getField<double>.
std::string txt;
if (node->getField("text", txt) && !txt.empty()) {
    try { return std::stod(txt); } catch (...) {}
}
// fallback: accept the rounded value
double v = 1.0;
node->getField("value", v);
return v;
```

Key points:

* `"text"` contains exactly what the programmer wrote: `3.33564095e-3`, `299.792`,
  `6.674e-11`.  `std::stod` recovers all significant digits.
* The `try/catch` fallback handles any edge case where `"text"` is empty or
  unparseable (should not happen in well-formed AST, but is a safe guard).
* Do **not** call `getField("value", double_var)` when precision matters — that
  path goes through the `"%.6f"` round-trip and loses digits.

## Where the Fix Was Applied

`languages/buchar/sem/src/json_hooks.cpp` — `evalRuleFactor`, the
`NumberLiteralASTNode` case.  This function accumulates the scalar factor of a
unit-conversion rule RHS expression tree.  Even a sub-0.1 % error in one factor
propagates to every conversion that uses that rule (including multi-dimensional
compound matches).

The fix was applied as part of BUCHAR-PU-H (commit d7c0c54 area, June 2026) when
diagnosing that `show SI: (1 [statvolt])` printed `299.76 [volt]` instead of
`299.792 [volt]`.

## Other Call Sites to Watch

Any code that reads a numeric literal's scalar value through `getField<double>`
is affected.  Candidates include:

* Any future rule-factor evaluator written for another language on BUCLE.
* Constant-folding passes that extract literal values by field name.
* Semantic constraint checks that compare a literal's magnitude.

Search for `getField("value",` or `getField<double>` in semantic and lowering
code when auditing for precision sensitivity.

## Related References

* [Debugging Pipeline Failures](debugging_pipeline_failures.md) — localize
  which pipeline stage is producing an unexpected numeric result before
  changing code.
* `include/bucle/compiler/frontend/ast/ast_kernel.hpp` — `getField<T>` template,
  arithmetic branch.
* `out/generated/languages/buchar/ast/src/buchar_literals.cpp` — generated
  `NumberLiteralASTNode` field descriptors and string getters (generated; do not
  fix here — fix in the generator or use the `"text"` workaround).
