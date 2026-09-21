<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L4 complete: E4-4 (tests)

Six golden test cases bootstrapped under `tests/pascalli/sem/`:

- `enum_basic/` — `type Dir = (North,East,South,West)`; assigns `d := North` and
  `d := South`; prints `ord(d)`. Exercises enum type declaration, constant value
  loading via `constValue[sym->declNode]` fallback, and `ord` passthrough. Prints `0`, `2`.
- `enum_compare/` — `type Color = (Red,Green,Blue)`; equality and inequality comparisons
  on enum values driving `if`/`else` branches. Exercises `icmp_i64` on ordinal constants.
  Prints `1`, `0`, `1`.
- `enum_pred_succ/` — `ord(succ(North))` → 1 (East); `ord(pred(West))` → 2 (South).
  Exercises `add_i64(+1)` / `sub_i64(-1)` via `Bk::Succ` / `Bk::Pred`, composed with
  `ord` identity passthrough. Prints `1`, `2`.
- `enum_arith/` — `ord(South) + ord(East)` — ordinal arithmetic on free enum constants
  (no variable, constants used directly in expression). Exercises the `"ordinal"` ×
  `"ordinal"` operator entry producing `"integer"` result. Prints `3`.
- `char_chr_ord/` — `c := chr(65); writeln(c); writeln(ord(c))`. Exercises `Bk::Chr`
  identity lowering, `write_char_i64` (trunc i64→i32 + `printf("%c")`), and `ord`
  passthrough for char. Prints `A`, `65`.
- `subint_ops/` — `byte` variable with `< 100` comparison via `"ordinal"` matcher;
  `word` variable with literal assignment. Prints `10`, `1`, `255`.

Validated: `run_sem.py` → OK (54 tests, up from 48).

**L4 — Enumeration types + ordinal integer subtypes + char is fully complete.**
All five phases (E4-0 through E4-4) shipped: type system infrastructure
(`TypeKind::Enum/Char/Byte/Shortint/Word/Longword`, `"ordinal"` wildcard matcher,
constant use-site fallback fix); grammar + AST (`<enum_type_spec>`, 6 new keyword
type specifiers); semantic passes (`declare_enum_values` / `resolve_enum_type_spec`,
`BuiltinKind::Chr`, `"ordinal"` operator table); lowering (`write_char_i64` runtime,
`chr` identity, `writeFns` dispatch); and test coverage.

Note: range checking for sub-integer types (byte overflow etc.) is L5.
Note: char literals (`'A'`) deferred; use `chr(n)` for char values.
Note: enum `writeln(d)` prints ordinal via kind-fallback to `write_i64`.

---
