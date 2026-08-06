# BUCHAR Builtin Procedures and Functions

BUCHAR builtin names are declared in `languages/buchar/sem/buchar_sem.json` and
lowered through the builtin function map in `languages/buchar/lowering/buchar_lower.json`.

## Current Builtin Names

* `print`
* `input`
* `int`
* `float`
* `str`
* `bool`
* `len`
* `sqrt`
* `sin`
* `cos`
* `tan`
* `asin`
* `acos`
* `atan`
* `exp`
* `ln`
* `log10`
* `expm1`
* `log1p`
* `abs`
* `min`
* `max`
* `round`
* `floor`
* `ceil`
* `trunc`

The semantic package maps these source names to builtin IDs and return-type
rules. Lowering maps those IDs to runtime helper or C math function names.

Collection operations such as dynamic-array resize, list mutation, set
add/remove/contains, and record/collection member access use typed member-call
resolution rather than this global builtin-name table. Their implemented status
is defined by the semantic/lowering sources and active collection harness cases.
