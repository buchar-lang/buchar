<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/2-5 - unit and dimension names resolve per system

**Commit:** `26cfed77` (2026-10-13)

Importing `physics.units.conv.grav_fps_si_conv`, directly or through another
module, made `kilogram`, `mass`, `force` and every other shared name inside
`using SI:` GravFPS's: `mass` was a slug, `quantity[kilogram]` was refused as a
scaled type, and `print` named an SI force `pound_force`. A compound `in` unit
was neither converted nor checked. Each name now means what its system
declares, and a compound `in` unit converts and is checked like a simple one.

## The mechanism

`basedim`, `dim` and `unit` registered into four core `sem::Context` maps keyed
by the bare name (`dimVectors`, `dimScales`, `dimCanonicalUnit`,
`dimDeclaredNames`). Module resolution replays every imported module's
declarations into them, so the last declaration of a name won for the whole
program. The bridge's `rule slug = 14.5939029372 * SI.kilogram;` read the
bare `kilogram` too - GravFPS's unit - so its factor came out near one and an
SI-to-GravFPS rebase did not convert mass. `hook_buchar_apply_source_unit`
read the declared type's vector and scale by the type's name; a compound type
such as `force * time` names no declaration, so the hook returned before both
the dimension check and the conversion.

## The fix (DG-2-5-A, option B)

- **Core:** `sem::Context::dimNamespaces` maps a system to a `DimNamespace` of
  `DimNameEntry` (vector, scale, display unit); the "" entry holds names no
  system's bases cover. It replaces the four maps; `dimDeclaredNames` was
  written and never read. `Context::findDimension(name, vec)` serves sites
  that hold a type: the vector picks the system whose `force` it is. The P2
  save/restore in `interpreter.cpp` and the bridge transfer in `execution.cpp`
  carry the one field; `buchar_sem.json`'s `preserveContextFields` follows.
- **Ownership:** a `dim` or `unit` goes into each system whose bases cover its
  vector, preferring the enclosing `using` system, then the systems declared in
  its own file. A `basedim`'s bases go into its own system only, so CGS's base
  `gram` and SI's `unit gram` coexist and the old `dimScales.erase` workaround
  is gone.
- **Lookup:** `buchar_lookup_dim_name` walks tiers - the enclosing `using`
  block's system, the systems whose `basedim` is in the node's file, then all -
  with the system-free table in each. The first tier declaring the name
  answers if its systems agree on vector and scale, and reports the systems
  otherwise. `buchar_lookup_system_dim_name` serves a rule's `SYS.name`.
  Every semantic site and the `.mag[U]`/`.view[U]` lowering go through these;
  core `print` lowering and `.unit`/`.dim`/`@text` labels use `findDimension`.
- **Compound `in`:** the check reads `t->dimVec` and `t->scale` from the type.

## Decisions taken without a gate

- **The same-file tier.** Not in the gate's text, but required by it: with SI
  imported first, `cgs_units`'s `dim mass = gram` would otherwise be ambiguous
  between CGS's base and SI's unit. A file's own systems answer first.
- **One diagnostic per name.** A dimension tree is typed once per node, and each
  node re-evaluated its names, so `quantity[foo * meter]` reported `unknown
  dimension or prefix 'foo'` three times. The name's diagnostic is now reported
  once at its location; the new conflict diagnostic shares the path.
- **No cascade on a refused binding.** `var d: length` outside `using` with SI
  and CGS imported is DG-1-50-A's own example. It is refused by the location
  rule, which now drops the name conflict raised under that binding's type;
  `t1193` keeps its single diagnostic. A `def` signature or record field, which
  DG-1-50-A admits outside `using`, reports the conflict.
- **Ownership by vector, not by file.** Inline cases declare two systems and
  then the `dim`s of both (`t155`: `basedim SI`, `basedim CGS`, then
  `dim mass = kilogram`), so a declaration's system cannot be its file's.

## Files changed

- **Core:** `include/bucle/compiler/sem/context.hpp`,
  `src/compiler/sem/context.cpp`, `src/compiler/sem/interpreter.cpp`,
  `src/compiler/sem/execution.cpp`, `src/compiler/lowering/ops/lower_ops.cpp`.
- **Semantics:** `languages/buchar/sem/src/json_hooks.cpp`,
  `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp`,
  `languages/buchar/sem/src/symbolic_pass.cpp` (comment),
  `languages/buchar/sem/buchar_sem.json`, and the submitted
  `languages/buchar/sem/src/package.cpp`.
- **Lowering:** `languages/buchar/lowering/src/lower_ops.cpp` (`.mag`/`.view`).
- **Tests:** new `tests/buchar/cases/compile/`
  `t1272_unit_names_resolve_in_their_using_system`,
  `t1273_compound_in_unit_converts`, `t1276_si_to_grav_fps_rebase` (stdout
  goldens), `t1274_compound_in_unit_dimension_mismatch` and
  `t1275_unit_name_ambiguous_outside_using` (`expect_error`).
- **Documentation:** DG-2-5-A in
  `docs/languages/buchar/design_visions_and_plans.md`; a lookup rule in
  `docs/languages/buchar/implementation_constraints.md`; the scoping rule and
  refusal in `docs/languages/buchar/reference/units_and_dimensions.md`;
  `current_limits.md` loses *Physical units*; `docs/todo.md` loses the entry
  and the gate row and gains the unowned *Case banners read `compile$1`*; the
  commit lines of `buchar-2-3.md` and `buchar-2-4.md` (by the sync tool); this
  log.

## Validated

- All three languages regenerated before the first Dev build; BUCHAR
  regenerated again after the `buchar_sem.json` change and submitted, which
  changed `languages/buchar/sem/src/package.cpp` alone. Dev and Stable built
  with no warning.
- Dev, `--strategy parity`: BUCHAR compile 1369/1369, frontend 201/201;
  PASCALLI compile 271/271, frontend 79/79; BUBAS compile 145/145, frontend
  30/30. Core changed, so all three languages ran.
- The first BUCHAR run failed `t1193` with the conflict cascade the location
  rule now drops; its golden is unchanged.
- The five new goldens were written by `test.py update` under parity.
- Stable, `--strategy parity`: `t1272`-`t1276`, `t1193`, `t1161`, `t1162` and
  `t155` pass.
- `test.py idempotence --language buchar --build dev`: OK.
- `check_examples.py --build dev --filter buchar`: 46/46, no result file
  changed.
- `render_snippet_docs.py --check`, `validate_agent_docs.py`, `git diff
  --check`: clean. The validator first reported the `pending` commit lines of
  `buchar-2-3.md` and `buchar-2-4.md`, now committed below this branch;
  `sync_log_metadata.py` wrote their hashes and nothing else.

## Remaining risk

- The tiered alias search names a compound type within the node's own system
  first. Where two systems share every base (CGS and Gaussian CGS) and name one
  vector differently, a compound type can carry another name than before; no
  case covers both systems at once.
- The same-file tier keys on the lexer's `fileId`. A file with id 0 matches
  every other id-0 declaration, which only a synthesized declaration would be.
