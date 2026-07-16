# BUCHAR Semantic Rules Reference

`languages/buchar/sem/buchar_sem.json` is the canonical semantic rule contract.
It declares builtin types, builtin function mappings, operator typing tables,
declaration roles, and eight semantic passes.

## Builtin Types

Current builtin type names include `error`, `void`, `bool`, `tuple`, integer
families, `float`, and `string`.

## Builtins

The builtin table maps BUCHAR names such as `print`, `input`, `int`, `float`,
`str`, `bool`, `len`, `sqrt`, `sin`, `cos`, `tan`, `exp`, `ln`, `log10`,
`abs`, `min`, `max`, `round`, `floor`, `ceil`, and `trunc` to semantic builtin
IDs and return-type rules.

## Operator Typing

Declarative operator typing covers numeric arithmetic, comparisons, boolean
operators, string concatenation, and string equality. Quantity arithmetic is
handled by BUCHAR hooks because the dimension vector logic is language-specific.
Handwritten hooks also cover representation-neutral string operations, record
equality, collection construction/type resolution, member/subscript facts,
aggregate assignment checks, and call/return validation.

## Hook Rules

All behavior that cannot be expressed by generic semantic ops is represented as
a `hook_call` into `json_hooks.cpp`. The hook reference lists registered hooks
and their pass/node responsibilities.

The JSON contract contains eight passes and currently references 63 distinct
handwritten hook names. JSON is canonical for rule ordering and dispatch;
`json_hooks.cpp` is canonical for each hook body.
