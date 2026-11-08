<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Semantic Rules Reference

## Sources of Truth

* `languages/pascalli/sem/pascalli_sem.json`
* `languages/pascalli/sem/src/package.cpp`
* `languages/pascalli/sem/src/passes.cpp`
* `src/compiler/sem/ops/sem_ops.cpp`

## Package Tables

### Builtin Types

The semantic package seeds:

`error`, `void`, `integer`, `real`, `boolean`, `string`, `char`, `byte`,
`shortint`, `word`, `longword`.

### Builtins

Procedure/function builtin names are mapped through the `builtins` table:

`write`, `writeln`, `read`, `readln`, `abs`, `sqr`, `trunc`, `round`, `sqrt`,
`pred`, `succ`, `ord`, `chr`, `length`, `concat`, `copy`, `pos`, `insert`,
`delete`.

`inputln` is a value builtin and maps through `valueBuiltins`.

### Builtin Return Types

Return typing is table-driven:

| Builtin | Result rule |
| --- | --- |
| `InputLn` | `string` |
| `Abs`, `Sqr`, `Pred`, `Succ` | argument 0 type |
| `Trunc`, `Round`, `Ord`, `Length`, `Pos` | `integer` |
| `Sqrt` | `real` |
| `Chr` | `char` |
| `Concat`, `Copy` | `string` |

### Declaration Roles

Declaration and special identifier roles include:

`program_name`, `procedure_name`, `function_name`, `variable_declaration`,
`parameter`, `const_declaration`, `label_declaration`, `type_name_declaration`,
`field_name_declaration`, `field_name`, `enum_value_declaration`.

These roles prevent declaration identifiers from being treated as ordinary name
uses.

## Operator Typing

Unary typing covers numeric sign operators and `not` over booleans and integers.

Binary typing covers:

* integer arithmetic and integer division/modulo;
* real arithmetic;
* mixed numeric arithmetic where the result is `real`;
* integer shifts and bitwise `and`/`or`/`xor`;
* boolean `and`/`or`/`xor`;
* numeric, boolean, string, pointer, and ordinal comparisons;
* ordinal arithmetic and `div`/`mod`;
* set-specific operations through the Pascalli binary operator hook.

Set-specific binary behavior is not fully table-only. It is implemented in
`json_hooks.cpp` and then falls back to the common binary operator table.

## Rule Groups

### Scope Rules

`build_scopes` creates global, routine, and block scopes and writes
`owningScope`.

### Declaration Rules

`collect_decls` declares procedures, functions, parameters, variables,
constants, labels, type aliases, and enum values. It records declaration-site
symbols and identifies forward routines.

### Binding Rules

`resolve_names` binds ordinary identifier uses. `resolve_builtins` then binds
builtin procedure calls, builtin function calls, and value builtins when no user
symbol takes precedence.

### Type Rules

`resolve_types` resolves:

* scalar type names and type aliases;
* arrays, records, enums, subranges, sets, pointers, procedure types, and
  function types;
* field access, array access, dereference, address-of, nil, `new`, and
  `dispose`;
* literals and constant values;
* declaration type propagation;
* routine signatures and forward declaration equivalence;
* function and procedure call result types;
* assignment LHS mutability.

`validate_contracts` then checks function and procedure argument contracts and
PASCALLI assignment compatibility after all routine signatures and expression
types have been established. `validate_function_names` last refuses a function
that takes arguments named without them, wherever no function value is
expected.

## Editing Rule

For normal semantic additions, edit `pascalli_sem.json`, regenerate, and verify
that `package.cpp` and `passes.cpp` reflect the package. Use hooks only for
behavior that needs procedural logic or cannot be expressed by available semantic
ops.
