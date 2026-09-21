<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BIR Dump Format

This document describes the textual BIR format printed by `bucle::bir::print`.

The format is used by `bucle compile --print-bir`, `bucle compile --emit bir`,
and semantic parity goldens.

## Source Files

* `include/bucle/compiler/bir/printer.hpp`
* `src/compiler/bir/printer.cpp`
* `src/cli/cmd/compile_engine.cpp`
* `tests/pascalli/cases/compile/*/expected.bir`

## Module Format

```text
module <module-name> {
  func <function-name>(): <return-type> {
    <block-name>:
      <instruction>
  }
}
```

If the function type is missing or not a function type, the printer omits the
return type in the function header.

## Function Stubs

Declaration-only functions print as empty functions:

```text
func write_newline(): void {
}
```

These are used for runtime and external declarations.

## Instruction Format

Result-producing instructions start with a value ID:

```text
%1 = const.i64 42
```

Void instructions omit the assignment:

```text
store.i64(%1, %2)
ret.void
```

## Common Printed Forms

| Instruction | Example |
|---|---|
| integer constant | `%1 = const.i64 42` |
| floating constant | `%1 = const.f64 3.5` |
| string constant | `%1 = const.cstr "Hello"` |
| argument | `%1 = arg 0` |
| arithmetic | `%3 = add.i64 %1, %2` |
| comparison | `%3 = icmp.slt.i1 %1, %2` |
| alloca | `%1 = alloca.ptr()` |
| counted alloca | `%2 = alloca.ptr(%1)` |
| load | `%3 = load.i64(%2)` |
| store | `store.i64(%2, %3)` |
| direct call | `%4 = call i64 @f(%1, %2)` |
| void call | `call void @write_i64(%1)` |
| branch | `br label_name` |
| conditional branch | `condbr %1, then_block, else_block` |
| return value | `ret.i32 %1` |
| return void | `ret.void` |

## Type Suffixes

Typed instructions often print a suffix:

```text
add.i64
load.f64
store.ptr
ret.i32
```

Pointer types print as `ptr` without element type.

Function types print as:

```text
fn(<args>) -> <ret>
```

## Current Printer Notes

The printer is intentionally simple and does not fully specialize every newer
opcode. Some opcodes can fall back to a generic printed form.

Known current examples:

* `FnAddr` may appear through the generic `op.<type>()` fallback.
* `CallIndirect` may appear through generic output with a function type suffix.
* real division currently appears as `sdiv.f64` because the builder emits
  `Op::SDiv` with an `f64` result type for `fdiv_f64`.

These are dump-format facts, not intended semantic distinctions.
