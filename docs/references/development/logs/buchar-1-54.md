<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-54 - an imported value keeps its `let` or `var`

**Commit:** `30d993f5` (2026-10-11)

Module injection created every imported symbol without its declaration's
mutability, so every import read as immutable. An importer's `n = 5` on a
module's `var` was refused, while `data.append(30)` on one was accepted (`t630`,
`t631`) and so was `s.items.append(3)` on a module's `let`: DG-1-53-A's
receiver rule skipped imports to keep those two cases. A module's `var` is now
writable from the importer in every form and its `let` in none, in the plain
and the qualified spelling alike.

## Decision

DG-1-54-A, resolved as recommended: an imported symbol carries its
declaration's mutability (option A). Making every import read-only (B) and
carrying it for methods only (C) were rejected. The reasoning is in
`docs/languages/buchar/design_visions_and_plans.md`.

## The mechanism, and what carrying it exposed

`inject_symbol` now sets `isMutable` from the declaration node - a
`VarValueDeclASTNode`, or a `GroupedValueDeclASTNode` whose `mutability` is
`true` - and the receiver rule's `isExternal` exception is gone. That was the
whole fix for the unqualified spelling: every gate already read `isMutable`.

The qualified spelling had never been judged by semantics. `alias.name` is
stamped with the export it selects (BUCHAR/3-10), but the storage-root walk
stepped past that node to the alias, a namespace token with no symbol, so it
answered nothing: `s.count = 5` was refused only by core lowering's fallback
(an SG1 defect), and `s.items.append(3)` by nothing. The walk now stops at a
node stamped with an imported export.

Once a module's `var` was writable through an alias, three lowering sites
proved to read the stamped symbol of a qualified *element* `alias.xs[i]` as the
whole export: assignment and augmented assignment stored the element at the
collection's type over its handle (a segfault on the next read), and a `ref`
argument passed the export's slot, so `bump(ref a.arr[2])` changed `arr[0]`.
Each now treats that node as the symbol-less element target `xs[i]` is. The
`ref` refusal for a reallocating container's element read the alias's type
and missed `ref a.lst[0]`; it reads the export's.

## What changed

- `languages/buchar/sem/src/module_resolution_pass.cpp` -
  `is_mutable_value_decl`; `inject_symbol` sets `isMutable` from it.
- `languages/buchar/sem/src/json_hooks.cpp` - the receiver rule drops its
  import exception; `buchar_assignment_storage_root` takes the context and
  stops at a stamped export; `throughAccess` counts a folded `[]` on the root;
  `hook_buchar_resolve_ref_expr` takes a qualified element's container type
  from the export.
- `languages/buchar/lowering/src/lower_ops.cpp` -
  `buchar_is_qualified_element_target`, used by `impl_buchar_lower_assign`
  (which stores such a target through `impl_assign_value_at` at its element
  address and type, since core's path re-reads the symbol),
  `impl_buchar_lower_aug_assign` and `impl_buchar_lower_ref_expr`.

No JSON, grammar or generator input changed, so both modes take every change
from the same hooks and lowering functions.

## Files changed

- the three sources above;
- `tests/buchar/cases/compile/t1237_import_var_writes/` - new, positive,
  heap-balanced: every write form on a module's `var` - scalar, `string`,
  `list`, `set`, `dynarray`, static array, record field, grouped `var`, `ref`
  argument, `for ref` - plainly and through an alias of the same module;
- `tests/buchar/cases/compile/t1238_import_let_write_error/` - new,
  expected-error: the same forms on a module's `let`, both spellings, fifteen
  source-located refusals, and `ref` into a qualified `list` element;
- `tests/buchar/cases/compile/ai282_imported_let_and_var/` - new guide snippet,
  compile-error;
- `docs/languages/buchar/authoring/buchar_ai_guide_master.md` and the rendered
  `overview/buchar_ai_guide.md` - the snippet under *Module and exported
  declaration*;
- `docs/languages/buchar/language_contract.md` - §9 states the rule;
- `docs/languages/buchar/design_visions_and_plans.md` - DG-1-54-A;
- `docs/languages/buchar/implementation_constraints.md` - a qualified element
  node carries the export's symbol;
- `docs/todo.md` - `1-54` removed with its gate row and class memberships;
  `1-70` recorded.

## Generated files regenerated

- `bucle gen` for `buchar`, `pascalli` and `bubas` before the first Dev build
  (`out/generated/`, untracked). No submitted product changed, so no
  `bucle submit`.
- `render_snippet_docs.py`: the guide.
- `generate_phase_index.py`: `out/docs/phase_index.md`.

## Validated

- Dev and Stable built clean; products regenerated for all three languages
  before the first Dev build.
- `test.py run buchar compile --strategy parity`: 1328/1328 on Dev (before
  `ai282` existed; `ai282` then passed parity in its golden update) and
  1329/1329 on Stable.
- `test.py run buchar frontend --strategy parity`: 201/201 on Dev and on
  Stable.
- `t630`, `t631`, `t74_module_globals` and `t1189` pass unchanged.
- The `1-53` reproductions in `local/playground/buchar/1-53/probes/modlet/`
  and the `1-54` probes in `local/playground/buchar/1-54/` - every write form
  on scalar, `string`, `list`, `set`, `assoc`, `dynarray`, static-array and
  record exports, plainly, aliased, and inside a `def` - give hand-computed
  output and balance under `--heaptrc` at `-O 0` and `-O 2`.
- The 94 tracked `.bu` files outside `tests/` compiled to BIR with the
  pre-change Stable and with Dev: the same 93 succeed on both; the one failure,
  `editors/buchar/fixtures/lexical.bu`, is a lexer fixture and fails
  identically.
- `render_snippet_docs.py --check`, `validate_agent_docs.py`, `git diff
  --check`: clean.
- PASCALLI and BUBAS suites were not run: every changed source is under
  `languages/buchar/`, and no core, generator or shared input changed.

## Remaining risk

- **Intentional behaviour change.** A program that called a mutating method on
  an imported `let` - unqualified or through an alias - is now refused. None
  of the 93 tracked example, benchmark and standard-library files did.
- **An importer can now reassign a module's public `var`.** The leading
  underscore is the only way a module keeps state private; encapsulated public
  state would be a new contract rule (DG-1-54-A leaves it open).
- **Other readers of a qualified element's symbol.** The three write sites are
  fixed and covered; a read site that takes the stamped symbol of
  `alias.xs[i]` for the export would misbehave the same way. None was found -
  the reads in `t1237` are correct - but the sites were not audited
  exhaustively. The constraint is recorded in `implementation_constraints.md`.
- `1-70`: `ref r.items[0]` into a record field's `list` or `dynarray` element
  is accepted, the same refusal missed by the same OBJECT-type read. Found here,
  pre-existing, same on Stable; out of scope.
- The `1-54` lines in the wave/package plan of `docs/todo.md` are maintainer
  planning and were left as they are.
