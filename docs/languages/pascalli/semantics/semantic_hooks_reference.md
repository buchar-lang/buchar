<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Semantic Hooks Reference

## Sources of Truth

* `languages/pascalli/sem/src/json_hooks.cpp`
* `languages/pascalli/sem/include/bucle/langs/pascalli/sem/json_hooks.hpp`
* `languages/pascalli/sem/src/passes.cpp`
* `languages/pascalli/sem/pascalli_sem.json`

Pascalli hooks are handwritten extensions to the generated semantic pass body.
They are registered as semantic-state hooks for language key `pascalli`.

## Registered Hooks

| Hook | Used by | Purpose |
| --- | --- | --- |
| `hook_resolve_set_type_for_decl` | parameter and variable declaration typing | Resolve set type specs when declaration propagation needs their concrete type. |
| `hook_resolve_unary_operator_type` | unary operator typing | Resolve supported operators and diagnose an unsupported operand type. |
| `hook_resolve_binary_operator_type` | binary operator typing | Handle set-specific operations, fall back to normal typing, and diagnose an unsupported operand pair. |
| `hook_validate_assignment` | post-resolution contract validation | Apply PASCALLI assignment conversions, function-result typing, and fixed-string capacity checks; type a function's name assigned to a routine as the function; refuse a function variable or parameter that takes arguments named alone. |
| `hook_validate_fixed_string_call` | call validation | Check the arguments of `Read`, `ReadLn`, `Write`, `WriteLn`, `Ord`, `Succ`, `Pred`, `Chr`, `Abs`, `Sqr`, `Trunc`, `Round`, `Sqrt`, `ParamStr` and the string built-ins, and fixed-string literal capacities of a routine's arguments. |
| `hook_forward_decl_mark` | procedure/function declaration collection | Mark `forward` declarations and preserve the declaration used for later consistency checks. |
| `hook_procedure_decl_type` | procedure declaration type resolution | Build and attach the semantic procedure type. |
| `hook_function_decl_type` | function declaration type resolution | Build and attach the semantic function type and return type. |
| `hook_pascalli_char_literal_arguments` | function call typing; call validation | Type a one-character literal `char` where a char value parameter or `Ord`, `Succ` or `Pred` takes it, and a function's bare name as the function where a function value parameter takes it. |
| `hook_pascalli_set_range_bounds` | set range typing | Type one-character bounds `char`; require two ordinal bounds of one type. |
| `hook_pascalli_set_literal_elements` | set constructor typing | Type one-character elements `char`; require every element to be an ordinal of the first element's type. |
| `hook_pascalli_validate_case_labels` | case statement validation | Require an ordinal selector and labels of its type. |
| `hook_pascalli_validate_for_bounds` | `for` statement validation | Require an ordinal control variable and bounds of its type. |
| `hook_pascalli_check_function_name_arguments` | function name validation | Refuse a function that takes arguments named alone as a value or a pointer base, outside its own body and where no function value is expected. |

## `hook_resolve_set_type_for_decl`

This hook resolves declaration child types when the declared type is a
`SetTypeSpecASTNode` or set-like type spec. It handles element types from:

* already resolved child types;
* builtin scalar type names;
* ordinal-compatible element types such as char, boolean, byte, enum, and
  subrange types.

The hook creates an interned set type with a low/high ordinal range and then
updates the declaration identifiers' symbols with the resolved type.

## `hook_resolve_binary_operator_type`

This hook handles set operators that need more than a simple builtin operator
table row. It recognizes set participation for operations such as membership and
set arithmetic/intersection-style operators, resolves the resulting type, and
uses the generic binary operator typing implementation when the operation is not
set-specific. A failed lookup produces a source-located diagnostic instead of
leaving an error-typed expression for lowering. The unary hook applies the same
rule to prefix operators.

A one-character literal compared with a `char`, or tested with `in`, is typed
`char` first. `in` requires an element of the set's base, and `+`, `-` and `*`
two sets of one base. `+`, `-`, `*`, `/`, `div`, `mod` and the bitwise
operators refuse a `char` or an enumeration operand, and a comparison refuses
one beside a `real`, which the ordinal typing rows would otherwise admit. The
unary hook refuses a sign or `not` of either for the same reason.

## `hook_validate_assignment`

This hook resolves a function-name target to its declared return type, handles
named routine values, and accepts PASCALLI's structural, string-family,
integer-family, integer-to-real, and nil-to-pointer assignments. Other pairs
receive a source-located type-mismatch diagnostic. Fixed-string literal capacity
validation remains part of this hook. A one-character literal assigned to a
`char` is typed `char`, and a set assigns only to a set of a compatible base.
A function variable or parameter assigned where no function value is expected
is a call of it, so one whose type takes arguments is refused with the
argument-count diagnostic. A field or an element of a function type is not
called, so assigning it to a non-function is a type mismatch.

## Package Note

The JSON rules are canonical for hook dispatch. Hook implementations and their
registrations in `json_hooks.cpp` are canonical for handwritten behavior. Check
both sources when changing a hook; generated `passes.cpp` and `package.cpp` must
be regenerated from the JSON contract.

## When to Add a Hook

Add a hook only when declarative semantic ops are insufficient. A new hook should
include all of these updates:

* a declaration in `json_hooks.hpp`;
* an implementation and registrar entry in `json_hooks.cpp`;
* a generated or handwritten pass call site;
* dynamic/hardcoded parity verification for the semantic behavior that uses it.
