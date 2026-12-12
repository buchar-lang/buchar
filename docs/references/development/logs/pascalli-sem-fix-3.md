<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/SEM-FIX-3 - an unknown or duplicate identifier is reported

**Commit:** `cc452ba3` (2026-11-07)

Semantics now reports, with a located diagnostic, a name no declaration reaches
and a name declared twice in one scope. Before, an unknown name bound to
nothing: `n := zz` read 0, `zz[1] := 4`, `zz.x := 4`, `zz^ := 4` and
`zz := 4` lowered to nothing, `for zz := 1 to 2` ran nothing, and a call of an
unknown routine failed in lowering as `internal: call to 'zz' has no resolved
subprogram symbol`. A second declaration reused the first one's symbol through
core `declareSymbol`, and Pascal names are case-insensitive, so `var r: R`
beside `type R` made `r` the type, and `var k` beside `const K` and `var foo`
beside `procedure Foo` failed in lowering as `assignment to immutable binding`.

## Semantics

Two PASCALLI hooks run on every `IdentifierASTNode` in `validate_contracts`,
after names, builtins and types are resolved.

- `hook_pascalli_check_unknown_identifier` reports `unknown identifier 'zz'`
  for an identifier that carries no symbol, no call binding and no non-error
  type. Declaration roles and names no scope holds - a program, unit or used
  unit, and a record field - are excluded by role. So are `goto_label` and
  `label_entry_point`: the language guide shows `goto skip; ... skip: ...` with
  no `label` declaration, and this phase kept that accepted form.
- `hook_pascalli_check_redeclaration` reports `duplicate identifier 'r': the
  type 'R' is already declared in this scope at line N` for a declaring
  identifier bound to a symbol another node declared. Every declaration role is
  covered - variable, parameter, constant, enumerator, type, label and routine -
  in either order, since a type alias's name is bound by `resolve_names` and the
  others are recorded where they are declared. A predeclared name such as
  `ProcOk` or `TProcStatus` has no declaring node and shares the program's
  scope, so declaring it is reported as `... is predeclared`.
- A routine heading followed by its one definition declares the routine once.
  A heading is an interface heading, which has no implementation, or a
  `forward` one; `external` counts as a definition. Each routine declaration
  owns a routine scope, created in source order, so the hook finds the
  declarations bound to a symbol in the order written and accepts only heading
  then definition of the same kind. Two definitions, two headings, or a
  definition before its heading are duplicates.

## A procedural type's parameters

`function(x: integer): integer` declared `x` in the enclosing scope, because
`declare_parameters` keys a parameter to its item's owning scope and a
procedural type owned none. A variable of the same name then silently became
that parameter symbol, and the duplicate check would have refused it. Two
`build_scopes` rules give `ProcedureTypeSpecASTNode` and
`FunctionTypeSpecASTNode` a `Type` scope of their own; `build_routine_type`
reads parameter types by node, so the routine types are unchanged. The defect
was observable: a global `s: string` beside `procedure(s: string)` leaked 2
blocks under `--heaptrc` on the unchanged compiler, and in
`Apply(fn: function(value: real): real; value: real)` the outer `value` reused
the inner type's parameter symbol.

## Files changed

- `languages/pascalli/sem/pascalli_sem.json`: the two scope rules and the
  `validate_identifier` rule.
- `languages/pascalli/sem/src/json_hooks.cpp` and
  `languages/pascalli/sem/include/bucle/langs/pascalli/sem/json_hooks.hpp`: the
  two hooks and their registration.
- Submitted `languages/pascalli/sem/src/passes.cpp` and `package.cpp`.
- New PASCALLI compile cases `unknown_identifier_error` (value, subscript,
  field and pointer base, assignment target, loop variable, function and
  procedure callee), `duplicate_identifier_error` (a variable colliding with a
  type, a constant, an enumerator, a routine and a predeclared constant, a type
  after a variable, a local after a parameter, a second definition after a
  forward pair) and `procedural_type_parameter_scope_balanced`.
- `expected.sem.txt` of 16 PASCALLI compile cases that use a procedural type:
  see *Validated*.
- `docs/todo.md`.

## Generated files regenerated

- `bucle gen` for all three languages before the first Dev build;
  `bucle submit --language pascalli --what all`, which moved only
  `sem/src/passes.cpp` and `sem/src/package.cpp`.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- Every defect named by the entry reproduced on the unchanged Dev compiler,
  hardcoded and dynamic, and each now fails in semantics with the diagnostic
  above, identically in both modes.
- Dev and Stable builds: passed, warning-free.
- The full PASCALLI compile suite first failed on `goto_forward` and
  `goto_loop`, undeclared labels, which led to the label exclusion. The
  `--deep` run then failed on exactly the 16 cases that name a procedural type,
  each on `expected.sem.txt` alone. Their BIR and LLVM were compared to the
  goldens in both modes and are unchanged; with node, scope, symbol and type
  numbers normalised, the sem delta is one `kind=Type` scope per procedural
  type, plus `function_value_argument`'s second `value` symbol. Only those 16
  sem goldens were written, from identical hardcoded and dynamic output.
- `--strategy parity --deep` on Dev and on Stable: PASCALLI compile 331
  passed, PASCALLI frontend 86 passed. `test.py idempotence --language
  pascalli`: OK on both trees.
- `test.py diagnose --build dev`: all six suites and regeneration idempotence
  passed.
- `check_examples.py --build dev --filter pascalli`: 5 examples compiled and
  ran.
- `procedural_type_parameter_scope_balanced` by hand under the JIT, hardcoded
  and dynamic, at `-O 0` and `-O 2`, under `--heaptrc`: balanced; on the
  unchanged Stable compiler it leaks 2 blocks.

## Remaining risk

- **A label needs no declaration.** Standard Pascal requires `label L;` before
  `goto L`; PASCALLI accepts the undeclared form its guide shows, and this phase
  kept it. A declared label used under a misspelling is therefore not reported.
- **A predeclared name cannot be shadowed.** Pascal would let a program declare
  its own `ProcOk`; here the predeclared names share the program's scope, so
  the declaration is refused rather than silently bound to the predeclared
  symbol. Shadowing would need those names in an outer scope.
- **A routine of the other kind after a forward heading cascades.**
  `procedure C; forward;` then `function C: integer; begin C := 1 end` reports
  the duplicate together with the existing `forward declaration ... does not
  match` and a type mismatch at `C := 1`.
- **A function named as a function-value argument is called** - `Apply(Half,
  10)` fails BIR verification. Found while writing the positive case, which
  passes a function variable instead. Recorded in `todo.md`
  (`PASCALLI/CODE-UNASSIGNED-D`).
