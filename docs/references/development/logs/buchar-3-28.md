<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-28 - a module's group bindings and its `expr` exports reach an importer, flat or qualified

**Commit:** `c5c737fa` (2026-11-23)

**Kind:** fix

**Features:** buchar:symbolic-syntax.several-outputs-at-once, buchar:modules.import

Two defects in how a module's compile-time expressions reach an importer.

A group binding at the top level of a module,
`expr {cube(x), cube_slope(x)} = value_and_slope(x^3., x);`, was refused with
B0082 ("statements are not allowed at the top level of a module"), so every
importer lost the whole module. The same line in a program printed `8 12`, and
the `derive` beside it was accepted in the module. Reported from a downstream
project as `2026-11-22-pump-probe-module-group-binding-refused` against buchar
0.1.198; reproduced on Dev at `356bab900`.

A call of an imported `expr` through a module alias, `import m as c;
print(c.cube(3.));`, was refused with "exported name 'm.cube' is not
callable", for a plain single-result `expr` too, and so was the same call inside
another `expr`'s body, while the flat `cube(3.)` of a bare import compiled.
Found while probing the first; the maintainer merged it into this phase.

## What changed

Classes M, H and L. Semantics and lowering; the grammar and runtime did not
change. Gate DG-3-28-A was resolved (A) and is recorded in
`docs/languages/buchar/decisions.md`.

**The group binding** (`module_resolution_pass.cpp`). There were two faults,
and the B0082 hid the second.

- `is_module_level_declaration` admitted `ExpressionDeclASTNode` and
  `DeriveDeclASTNode` but not `ExpressionGroupDeclASTNode`. It is admitted now,
  and it joins a single `expr` in the arm that marks a module as needing its
  lifecycle functions, so the two spellings of one declaration set mark the
  module alike.
- `resolve_module` read a module's exports (`extract_decls_from_seq`) before
  the module's symbolic stage ran, and the stage is what turns a group binding
  into one `expr` declaration per target. `SymbolicEliminatePass::runOnRetainedModule`
  now runs before export extraction instead of first inside
  `analyse_retained_module`, so the expanded declarations are exported by the
  existing single-`expr` arm. The stage reads nothing but the module's text and
  the modules it imports, which the depth-first recursion has already retained.
  Export pointers are now taken from the rewritten tree rather than before it
  is rewritten.

**The qualified call.** An exported `expr` is a Variable of Expression type,
and a qualified call is a `MemberExprASTNode` carrying the export's symbol
itself (BUCHAR/3-10), which is also how the Symbolic VM writes one back out.
Every reader of an `expr` call looked for a `CallASTNode` whose callee carries
it.

- `json_hooks.cpp`: `buchar_symbolic_call_target` names the `expr` a call
  targets in either spelling, and `buchar_callee_is_symbolic_expression`,
  `buchar_infer_symbolic_call_type`, the `let`/`var` dimension check
  (`hook_buchar_resolve_symbolic_call`), its initializer-check exemption, and
  body inference of a call inside another `expr` (BUCHAR/3-19) read it. The
  typing of an `expr` call - arity (B0056), inference, B0109 - moved unchanged
  out of `hook_buchar_validate_typed_call` into `buchar_type_symbolic_call`,
  which the alias member arm of `hook_buchar_resolve_member_expr_type` now calls
  with the name as written, `c.cube`.
- `lower_ops.cpp`: the same target helper, used by the in-body expansion arm of
  `lower_symbolic_body_with_subst`; and `impl_buchar_lower_member_expr` expands
  a qualified `expr` call through the existing `lower_symbolic_call`.
- DG-3-28-A: expanding a body needs the runtime names of the math builtins it
  may call, which reached lowering only as the call step's arguments. The
  `MemberExprASTNode` step in `buchar_lower.json` now carries `builtinFns` and
  `pureFns` for the nineteen math builtins, equal to the call step's entries;
  `dynamic_lowerer.cpp` reads them and the BUCHAR supplement of
  `src/gen/emit_lower_package.cpp` emits them. Agreement 8 of
  `tests/runtime/check_vocabulary_agreement.py` holds the two tables equal to
  each other and to the keys `buchar_symbolic_builtin_call` reads; it was
  negative-tested on a renamed name, a missing key and a key added to the
  C++ selection alone. Both parameters default to empty
  in `lower_ops.hpp`, so an engine generated before the step carried them still
  builds the generator that regenerates it.

Left as it was: a deferred operator operand evaluated by the post-package
symbolic stage builds its scope tree with no imports, so a module alias does
not resolve there. `@d` inside an `expr` body that calls another `expr` is
refused with B0109 in either spelling, which is the measured boundary of that
path; no qualified case was found that the flat spelling passes.

## Coverage

- `t1482_module_group_binding_export`: the report's reduction, a module with a
  `derive` and a group binding whose two outputs the program calls. On Stable
  it stops with B0082.
- `t1483_module_group_binding_uses`: the recipe is imported from a second
  module; the module reads its own outputs in a `let` and in a `def`, one of
  them private (`_sq_slope`); a second group's targets carry two formals.
- `t1484_module_group_binding_error`: a group in a module naming three targets
  for a two-output recipe reports B0078 once, positioned in the module's text,
  where B0082 stood before. The program names none of the module's outputs:
  after a failing pass hardcoded mode reports follow-on errors that dynamic
  mode does not, as it does for any module error on Stable
  (`BUCLE/PASS-ABORT-PARITY`, deferred).
- `t1485_alias_qualified_expr_call`: qualified calls in ordinary code, in a
  `let` initializer, inside another `expr`'s body, through a body calling `sin`
  and `sqrt`, of a module's group-binding outputs, and as operands of `@text`
  and `@d`. Its output is the flat-import program's, line for line, in both
  modes.
- `t1486_alias_qualified_expr_call_errors`: B0056 and B0109 at a qualified
  call, naming it `s.cube`.

## Files changed

- `languages/buchar/sem/src/module_resolution_pass.cpp`,
  `languages/buchar/sem/src/json_hooks.cpp`
- `languages/buchar/lowering/src/lower_ops.cpp`,
  `languages/buchar/lowering/include/bucle/langs/buchar/lowering/lower_ops.hpp`,
  `languages/buchar/lowering/src/dynamic_lowerer.cpp`,
  `languages/buchar/lowering/buchar_lower.json`; submitted
  `languages/buchar/lowering/src/lowering_engine.cpp` and `package.cpp`
- `src/gen/emit_lower_package.cpp`
- `tests/runtime/check_vocabulary_agreement.py`; its rows in
  `python_tooling_reference.md` and `python_tooling_at_situations.md`
- `tests/buchar/cases/compile/t1482_module_group_binding_export/` to
  `t1486_alias_qualified_expr_call_errors/`
- `docs/languages/buchar/authoring/buchar_features.json`; regenerated
  `docs/languages/buchar/overview/implementation_status.md`
- `docs/languages/buchar/decisions.md` (DG-3-28-A)

## Validated

- Regenerated all three languages, built Dev, regenerated BUCHAR with the new
  emitter, rebuilt Dev, submitted (2 written, 64 unchanged) and built Stable;
  no warnings.
- Generator idempotence: BUCHAR, PASCALLI and BUBAS, Dev and Stable, all
  passed.
- BUCHAR compile suite, complete, `--strategy parity`: Stable 1922 passed, 0
  failed; Dev 1921 passed, 1 failed - `t947_binstream_refuses_damaged`, "only
  one compilation mode timed out", which passed three times out of three run
  alone and passed in the Stable run.
- The module, alias, import, `derive` and new cases, `--deep`, Dev: 191 passed.
- Frontend suites, `parity`, Dev: BUCHAR 210, PASCALLI 93, BUBAS 33, all passed.
- PASCALLI and BUBAS compile suites, `parity`, Dev: 379 and 152 passed.
- `tests/runtime/check_vocabulary_agreement.py`: all eight agreements hold.
- The report's reproduction prints `8 12` under `bucle run` and from
  `--emit exe` at `-O 0` and `-O 2`, in both modes.
