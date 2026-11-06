<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/FIELD-INDEX - fields and subscripts chain in either order

**Commit:** `b06fd7e1` (2026-11-06)

`r.name[1] := c`, `writeln(r.tag[1])`, `a[1].x := 4` and `n := a[1].x` were
parse errors: no chain mixed a field and a subscript. The phase specification
assumed lowering already handled either base. It did not for an array field:
probing it on the unchanged Stable compiler showed that an array or a set
inside a record, an array or a pointee took one 8-byte slot. Two decision gates
widened the phase, and three defects found along the way are filed as their
own phases.

## The decisions

DG-FIELD-INDEX-A: the full inline footprint for an `Array` and a `Set` wherever
one is embedded, both kinds together, since one rule decides them.
DG-FIELD-INDEX-B: an aggregate read out of an element, a field or a pointee is
borrowed, and the core access operations record such an address in a
language-neutral lowering-context set instead of core naming PASCALLI's nodes.
The maintainer also folded in `F.x` on a function's name, as `F[i]` already
worked. All three are recorded in the PASCALLI design document.

## Grammar

- `<selector_continuation>` takes `[i]` or `.f` after a field, an element or a
  dereference, so an expression chain mixes them in any order, `p^[i].x`
  included.
- The assembler cannot test a node's kind, so an assignment target uses two
  right-recursive rules, `<lhs_after_subscript>` and `<lhs_after_field>`.
  Whichever is active knows the kind of the last link, and its `empty` arm
  gives that link alone `array_assignment_lhs` or `field_assignment_lhs`. The
  `:=` and its `cut` stay in `<after_ident_statement_forking>` and
  `<after_deref_statement_forking>`, so no existing error golden moved.
- Each link no longer re-sets its base's role. The value was always the one
  the base was created with, and with mixed chains it would have mislabelled a
  field as an element.

## Layout

- `bir_type_inline` answers `Array` and `Set` through `inline_storage_type`,
  which gives an array's element its inline footprint as well. A record field,
  an array element, every copy and zeroing length, a slot and a `new` pointee
  now agree. `ensure_slot` reserves an array of sets at its full size, and
  `impl_lower_array_access` steps by the element's footprint.
- A set element, a set field and a set pointee publish their words' address as
  their value, as a set variable does. Before, a set field failed IR
  verification and an array of sets or `p^` of a set pointer crashed.

## ARC

- Core `impl_source_is_borrowed_lvalue` also consults
  `LoweringContext::borrowedStorage`, which `impl_lower_array_access`,
  `impl_lower_field_access` and `impl_lower_deref` fill. Before, `e := y[2]`
  and `w := r.tags` were moves, and their strings were released by both owners.
- `arcLeavesAllString` listed `TypeKind::Set` as an ARC collection. It is the
  value bitset, so a record holding a set field and a string skipped the string
  copy-in.
- A record result returned by value is zeroed at entry when it holds ARC
  leaves, as ARC-FIX-2 did for the hidden destination. Before, `F := r`
  released stack garbage, and Stable crashed on `x := Make` for a record with a
  string field.
- Assigning a by-value record result to a record releases the target's old
  leaves before it stores the new ones; it was a plain store that leaked them.

## Function-name bases

- `resolve_field_access_type` handles a function base as
  `resolve_array_access_type` does: its result inside its own body, and
  outside it a call bound in `resolvedCall` when the language passes
  `callFunctionBase`. Its located errors are `'MakeN' takes arguments, so a
  field of its result can be selected only inside its own body` and `cannot
  assign to a field of the result of 'Make'`.
- Both operations walk a target's base chain through either kind of link,
  `recordVarField` or `arrayVarField`, so `Make.v[1] := 5` and
  `Pair[1].k := 5` are refused as `Pair[1] := v` already was.
- `impl_lower_field_access` gained a result-slot arm and a called-base arm.
  The by-value record result is copied to a slot and drained with the
  statement. A field base that semantics bound is called.
- The interpreter and the hardcoded emitter pass the new arguments. The
  emitter writes them only when a language sets them, so BUCHAR's and BUBAS's
  generated semantic passes are unchanged.

## Cases

- Compile, heap-balanced: `field_subscript_chain_balanced`,
  `record_inline_aggregate_fields_balanced`, `func_result_field_balanced`.
- Compile, errors: `func_result_field_assignment_error`,
  `func_result_field_with_arguments_error`.
- Frontend: `smoke/field_subscript_chain`, whose AST pins the outermost lvalue
  role of each mixed target.

## Validated

- Before the phase: the Stable build, generation of all three languages with
  it, a Dev build, idempotence (PASCALLI 76, BUCHAR 66, BUBAS 51 files equal to
  the Stable tree), PASCALLI frontend 85/85 and compile 321/321 under parity.
- After: Dev and Stable builds warning-free; `bucle submit --language
  pascalli --what all`; idempotence equal for all three languages; parity of
  all six suites: PASCALLI frontend 86/86 and compile 326/326, BUBAS 32/32 and
  150/150, BUCHAR 203/203 and 1814/1814; the Stable build's hardcoded compile
  suites pass too, 326, 150 and 1814. Each new case was also run by hand at
  `-O 0` and `-O 2` under `--heaptrc`.
- The documentation validator passes with `core.abbrev` pinned to 8 through
  the environment. Unpinned, it reports 511 stale commit lines, because this
  machine's Git abbreviates to 9 characters; no log was rewritten.

## Remaining risk

- A called record base's copy is registered as an owned aggregate temporary
  without consulting the `arcOwnedResults` flag, which the field operation
  does not receive. Only a language whose semantics binds a field base as a
  call reaches it, which is PASCALLI alone.
- Filed: `PASCALLI/SEM-FIX-3` (an undeclared or duplicate identifier is not
  reported), `PASCALLI/ARC-FIX-1` (`new`/`dispose` of an ARC pointee) and
  `PASCALLI/ARC-FIX-2` (a string written into a by-value record parameter
  leaks). The phase's cases keep strings out of a `new` pointee and out of
  value-parameter writes for that reason.
