<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-71 - declaration-name rules: reserved constants and no masking

Specification for one phase, now closed; its record is `buchar-1-71.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: closed (2026-10-12).** The maintainer resolved the gate as
DG-1-71-A: no-masking spans one frame - a `def` body with its parameters, or
the top-level code - and a symbolic range index or `expr` formal is a
declaration for the reserved-name rule only. The record is in
`docs/languages/buchar/design_visions_and_plans.md`. Class H: the rules live in
`validate_reserved_names_walk` and its neighbours in
`languages/buchar/sem/src/json_hooks.cpp`. This phase absorbs the code `1-72`,
which earlier phase logs cite; that code is not reissued.

## Why one phase

Both defects are a declaring site the name rules miss, and both rules must
enumerate the same set of declaring sites: a parameter, a symbolic binder, a
`let`/`var`, a `for` element or index, a `with` body, a `case type` binder.
One gate answers which of those sites are declarations, and one walk then
applies both rules to each.

## Part 1 - a parameter or a symbolic binder may be named `e`, `pi` or `I` (was `1-71`)

`def f(e: int) -> int: return e + 1; ::` compiles and prints `2` for `f(1)`,
and `print(@sum[e = 1..3](e));` prints `6`, although a `let`, `var`, `for`
element or index, and `case type` binder of a reserved constant's name is
refused (*'e' is a reserved builtin constant and cannot be redeclared*). Inside
either body `e` no longer means Euler's number. Same on Dev and Stable.
Reproduction: `local/playground/buchar/1-71/param_e.bu`, `sym_e.bu`. Found by
`BUCHAR/1-61`. Parameters need no gate.

## Part 2 - an inner declaration hides an outer local (was `1-72`)

`var x: int = 1; if x > 0: var x: int = 2; print(x); ::` inside a `def`
compiles and prints `2`; a `for x` over a local `x`, and a `var x` in a `with`
body, are accepted the same way. The maintainer's rule is that BUCHAR has no
masking of names, which the language contract does not state yet. Same on Dev
and Stable. Reproduction: `local/playground/buchar/1-72/var_shadow.bu`,
`for_shadow_local.bu`, `with_shadow.bu`. Found by `BUCHAR/1-61`.

## Part 3 - name resolution binds a record field name and an argument label

`resolve_names`' rule `bind_identifier_uses` in
`languages/buchar/sem/buchar_sem.json` resolves every `IdentifierASTNode` except
those whose `role` marks a declaration or a structural name (`let_name`,
`var_name`, `def_name`, `param_name`, `for_name`, `tuple_target_decl`,
`module_path`). The grammar already marks a record field's name `field_name`
(`buchar_declarations.bgsyn`, `<field_decl>`) and a record constructor label
`arg_name` (`buchar_expressions.bgsyn`, the two `*_name_or_value_tail` rules),
and `hook_buchar_check_unknown_identifier` already skips both. The rule does
not, so `d: int` in a record and the `d` of `R(d = 1)` bind to any variable
`d` in scope. `resolve_builtins`' `bind_value_builtin_identifier` carries the
same exclusion list, so a field named `e` binds to Euler's number.

`BUCHAR/1-70` repaired the two consumers that misread these bindings, not the
binding itself:

- `check_forward_refs_walk` skips the NAME of a `FieldDeclASTNode` and an
  `ArgItemASTNode`. Without that, a global `d` declared after the record was
  reported as *use of 'd' before its declaration*.
- `hook_buchar_resolve_record_construct` erases a matched label's
  `resolvedSymbol` and `resolvedType`. Without that, lowering read the label as
  a load of `d`, before the global had storage.

The field name's binding survives. Any later reader of `resolvedSymbol` -
this phase's no-masking walk among them, an unused-variable warning, or editor
rename and references - would take `d: int` for a use of the global `d`.

**Root fix.** Add `field_name` and `arg_name` to the `none` list of both rules,
then regenerate, rebuild and submit (`bucle gen` / `bucle submit --language
buchar --what all`), so that neither identifier is ever bound. Then remove the
two `BUCHAR/1-70` workarounds, which become dead code. `t1252` (a field and a
label sharing a later global's name) covers the result. Decide in this phase's
gate whether a field named `e`, `pi` or `I` is legal, because that is the
reserved-name rule's reach again: a field is a member name, not a declaration
in any scope, so the likely answer is yes.

## Gate

Probable, one question in two halves: whether a symbolic binder is a
declaration the reserved-name rule covers, and which scopes the no-masking
rule spans - block, loop, `with`, `case type`, a parameter against a body
local, a local against a global. The answer goes to the language contract,
which states neither rule's reach today.

## Order and validation

Part 1's parameter half is gate-free and may land first. Part 2 moves goldens
of existing cases that reuse a name, so the phase is its package's wide
member and must not share a package with another one.
