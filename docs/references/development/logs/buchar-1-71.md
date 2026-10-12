<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-71 - declaration-name rules: reserved constants, no masking, one declaration per scope

**Commit:** `b8f85bb0` (2026-10-12)
**Date:** 2026-10-12

One phase for the two declaration-name rules and the field-name binding that
`BUCHAR/1-70` worked around. It absorbs the code `1-72`, which earlier logs
cite; that code is not reissued. Six further defects of the same family were
found while fixing these and were fixed here, at the maintainer's instruction
to fix rather than queue. The specification is `buchar-1-71.spec.md`.

## Decision

**DG-1-71-A** - asked and resolved by the maintainer. No-masking spans one
frame: a `def` body with its parameters, or the top-level code. A `def`'s
parameters and locals may reuse a top-level name. A symbolic range index and an
`expr` formal are declarations for the reserved-name rule only. The option
analysis is in `docs/languages/buchar/design_visions_and_plans.md`.

The gate was framed from a measurement. A prototype of the widest reach moved
6 of 1346 compile cases, and every one hid a top-level value: a parameter or
local in a `def` (`t475`, `t527`, `t826`, `t1105`), or a top-level `with`
or `using` block (`t419`, `ai166`). No case hid a value of its own `def`.

## What changed

The rules are in `languages/buchar/sem/src/json_hooks.cpp`, in
`validate_reserved_names_walk`, which both modes run.

1. **One table of declarations, not node types.** `buchar_collect_decls` maps
   every declaring node to its symbol from the scopes, and the walk applies the
   rules at each one it meets. A site is covered because it declares a symbol,
   not because it is named. The older per-node checks stay for the sites that
   reach the global builtin symbol instead of their own.
2. **A parameter, `def`, `type`, `expr` or `expr` formal named `e`, `pi` or
   `I` (was `1-71`).** All are refused. `def f(e: int)` printed `2` for
   `f(1)`. `def pi()` reached LLVM as a call passing a function pointer, and
   IR verification failed. `type e = int` made `print(e)` print nothing.
3. **A symbolic range index named like a constant (was `1-71`).**
   `validateSymbolic` now takes the reserved names, read by its caller in
   `symbolic_pass.cpp` from the package's `valueBuiltins` table, and refuses a
   `name = a..b` parameter of one. `@sum[I = 1..2](I)` printed `3`.
4. **No masking (was `1-72`).** `buchar_masked_outer_value` searches the
   enclosing scopes up to the routine scope for a value declared earlier in
   the source. A declaration later in the file is not yet visible, and an
   `expr` formal is exempt. `var x` in an `if`, a `for x`, a `for v at x`, a
   `with x :=`, and a `case type int x` over a local `x` are refused.
5. **The field-name binding (Part 3).** `field_name` and `arg_name` join the
   exclusions of `bind_identifier_uses` and `bind_value_builtin_identifier` in
   `buchar_sem.json`. Neither identifier is bound now, and the two
   `BUCHAR/1-70` workarounds are removed: the forward-reference skip in
   `check_forward_refs_walk`, and the label erasure in
   `hook_buchar_resolve_record_construct`. A field may be named `e`.

Found while fixing these, and fixed:

6. **A second declaration in one scope was silent.** `declareSymbol` returns
   the existing symbol for a name its scope already holds. So
   `var x: int = 1; var x: int = 2;`, a body `var n` over parameter `n`,
   `def f(x: int, x: int)` and `let (a, a) := ...` all compiled. The walk now
   reports an identifier that is bound, before name resolution, to a symbol
   another node declared.
7. **A second `def f` was dropped silently**, and the first body ran.
8. **A `var f` after a `def f` failed BIR verification** (*fn_addr ... must be
   typed as a pointer to a function type*).
9. **A second `type T` was dropped silently.**

Items 7 to 9 are item 6's rule over every symbol kind but a builtin. The rule
also subsumes the `for` loop's element-and-index duplicate check in
`hook_buchar_declare_for_indices`, which is removed. Without that removal the
same index was reported twice.

## Files changed

- `languages/buchar/sem/src/json_hooks.cpp` - items 1 to 9.
- `languages/buchar/sem/buchar_sem.json` - item 5. Its submitted products are
  `languages/buchar/sem/src/package.cpp` and `passes.cpp`.
- `languages/buchar/sem/src/symbolic_pass.cpp`, `symbolic_validate.cpp` and
  `include/bucle/langs/buchar/symbolic/symbolic_validate.hpp` - item 3.
- New cases: `t1255_declaration_name_rules_rejected` (19 diagnostics),
  `t1256_symbolic_binder_reserved_name` and `ai284_names_are_not_masked` are
  compile-error cases. `t1257_declaration_name_rules_accepted` is a
  heap-balanced stdout case of what stays legal.
- Moved cases. `t419_with_multi` renames its outer value, and its golden is
  unchanged. `ai166_text` and `ai164_text` rename the `using`-block
  `expr force` to `force_si`; `ai166`'s golden moves three columns.
  `ai012_with_block_scope_with_bindings` drops its `with` shadow.
  `ai283_reserved_constant_names` gains a parameter region.
  `t356_foreach_index_dup_error` now reports the shared duplicate message.
- `docs/languages/buchar/language_contract.md` - §2 both rules, §10 what a
  symbolic parameter binds.
- `docs/languages/buchar/design_visions_and_plans.md` - DG-1-71-A. The note
  that a parameter named `I` is accepted is corrected.
- `docs/languages/buchar/implementation_constraints.md` - the walk reads
  symbols and must run before name resolution.
- `docs/languages/buchar/authoring/buchar_ai_guide_master.md` and the
  generated `overview/buchar_ai_guide.md` - the reserved-name list, the `with`
  note, and *Names are not masked*.
- `docs/todo.md` - `1-71` removed with its class H membership and gate row.
- `docs/references/phases/buchar-1-71.md` moved to
  `docs/references/development/logs/buchar-1-71.spec.md`, marked closed.
- `docs/references/development/logs/buchar-1-71.md` - this log.

## Generated files regenerated

`bucle gen` for `buchar`, `pascalli` and `bubas` before the first Dev build.
`bucle gen --language buchar` after the JSON change, then
`bucle submit --language buchar --what all`: of 66 promoted records only
`package.cpp` and `passes.cpp` changed. `python tests/docs/render_snippet_docs.py`.
`out/docs/phase_index.md`.

## Validated

- Before the fix, Dev: `1-71/param_e.bu` printed `2`, `sym_e.bu` printed `6`,
  `1-72/var_shadow.bu` printed `2`, `for_shadow_local.bu` printed `1 2`, and
  `with_shadow.bu` printed `3 1`. On Stable, `def_pi.bu` failed IR
  verification, `type_e.bu` printed `1 ` and `dup.bu` printed `2`. On Dev,
  `dup_def.bu` printed `1`, `dup_type.bu` printed `1`, and `def_then_var.bu`
  failed BIR verification.
- After it, every reproduction and probe under
  `local/playground/buchar/1-71/` reports its positioned diagnostic. The
  accepted programs print the expected values.
- Dev and Stable rebuilt without warnings.
- The first parity run after the change: 1343 passed, 3 failed. `ai166` and
  `t419` were the expected moves. `t356` reported its duplicate twice, which
  item 6's consolidation fixed.
- New and moved cases passed their parity-gated golden update.
- Dev, `--strategy parity --jobs auto`: BUCHAR compile 1350 passed, 0 failed;
  BUCHAR frontend 201 passed, 0 failed. PASCALLI and BUBAS were not run. Every
  change is in a BUCHAR hook, BUCHAR JSON or the BUCHAR symbolic VM, and no
  other language links them.
- Stable, after `bucle submit` and a rebuild, `--strategy hardcoded --jobs
  auto`: BUCHAR compile 1350 passed, 0 failed.
- `validate_agent_docs.py` reports one error: `buchar-1-70.md` still reads
  `pending` although `940852d5` carries it. That is already true at `HEAD`, and
  `sync_log_metadata.py` is the maintainer's post-commit step, so this phase
  left it. Nothing else is reported. `git diff --check` is clean.

## Remaining risk

- **A symbolic range index may still hide a local.** `var k = 10;
  @sum[k = 1..3](k)` sums the indices, by DG-1-71-A. A range index never
  becomes a symbol, so its reserved-name check sits in `validateSymbolic`, not
  in the walk. Inside a `derive` recipe that check runs only when the recipe is
  replayed, since the rewrite walk does not evaluate a recipe body.
- **Masking compares source positions.** "Declared before" is line and column
  within one file, and a declaration from another file always counts as
  visible. So a top-level block may not reuse an imported value's name. That
  follows the frame rule, but no imported-name case covers it.
- **A same-scope duplicate is recognised by binding state.** The check holds
  only while `validate_reserved_names` runs before `resolve_names`, as
  `implementation_constraints.md` now states. A declaring hook that records no
  `resolvedSymbol` for its identifier escapes the duplicate check, though not
  the reserved-name or masking checks, which read the scope table.
- **`def`, `type` and value names share one rule across kinds.** A local
  value named like a top-level `def` is not masking, because only values hide
  values. Whether a local may reuse a function's name was not part of the gate.
