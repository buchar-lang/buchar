# BUCLE / BUCHAR / PASCALLI To-Do

This file tracks planned, ongoing, and finished work in the repository at a coarse engineering level.

## Planned

* Thread identifier case-sensitivity policy from language manifests into shared semantic helpers, so Pascalli can later switch from case-sensitive to ISO-Pascal-compatible case-insensitive identifier handling without semantic-pass rewrites.
* Implement semantic dump / inspection tools for `bucle::sem`, then expose them in CLI commands.
* Extend Pascalli lowering beyond the current scalar subset:
  * real arithmetic
  * fuller boolean semantics
  * richer string semantics
  * general procedure/function calls
  * more complete control-flow lowering
* Design a clearer long-term runtime ABI naming and ownership strategy.
* Implement console input later (`read` / `readln`), but not before the output/runtime boundary is stable enough.
* Decide whether the runtime should remain LLVM-materialized or later be externalized into a separately built runtime library.

## Ongoing

* Refactoring the Pascalli lowering pipeline from syntax-driven lowering to semantic-aware lowering.
* Preparing BUCLE semantic and lowering infrastructure so work done for PASCALLI remains reusable for BUCHAR.
* Keeping the shared backend generic while moving language/runtime policy into cleaner semantic and runtime layers.

## Finished

### Semantic infrastructure

* Added shared `bucle::sem` core and threaded it through AST pass execution.
* Added Pascalli semantic passes for:
  * scope construction
  * declaration collection
  * name resolution
  * builtin resolution
  * basic type resolution

### Semantic-aware lowering

* Lowering now consumes semantic context instead of relying only on raw syntax.
* Added semantic-aware Pascalli lowering for:
  * identifiers
  * assignments
  * variable-backed storage slots
  * typed `write/writeln`

### Shared BIR / LLVM path

* Added working support for:
  * `alloca`
  * `load`
  * `store`
* Added BIR constants for floating-point and C-string values.

### Output runtime cleanup

* Typed output is now available for:
  * integer
  * real
  * boolean
  * string
  * newline
* Output runtime implementation was moved out of shared `BIR -> LLVM` lowering into a dedicated runtime layer:
  * `include/bucle/runtime/llvm_runtime.hpp`
  * `src/runtime/llvm_runtime.cpp`

## Notes

Current policy:

* PASCALLI remains the active proving ground.
* BUCLE architecture changes should keep the door open for BUCHAR.
* Final fixes must remain in canonical sources, not only in generated outputs.
