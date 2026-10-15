<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-85 - diagnostics name types as BUCHAR writes them

**Commit:** `c4761946` (2026-10-15)

`BUCHAR/1-82` gave `print` and the missing-`ref` messages BUCHAR's spelling
through `buchar_type_spelling`, and `BUCHAR/1-84` gave it to `type mismatch`
when both core keys were equal. Every other BUCHAR message still named a type by
`Type::name`, the core's key: `'dynarray<int>[2,2,2]'`, `'list<int>'`,
`'ref<float>'`, `'function'`. No program can write those. Every message in
`json_hooks.cpp` that quotes a type now uses the speller. The work was class H,
with no gate.

## What changed

- **Every type in a BUCHAR diagnostic goes through the speller.** There are 84
  type references in `languages/buchar/sem/src/json_hooks.cpp`, across the
  operator, linear-algebra, view, slice, sparse, conversion, initializer,
  member, `swap`, variant, return, builtin-argument and call-argument messages.
  Each was rewritten from `T->name` to `buchar_type_spelling(T)`. Where a site
  wrote `(T ? T->name : "?")`, the call stands alone, because the speller
  already answers `?` for a null type. A site whose fallback was `<unknown>`
  keeps it.
- **`buchar_linalg_what` spells the operand too.** It serves most
  linear-algebra refusals. Its comment now records that a rank-1 `dynarray` is
  named `vector[...]`.
- **`type mismatch` always spells.** The equal-keys condition from 1-84 is
  gone, because spelling both sides is now the rule rather than the
  tie-breaker.
- **The speller's own comment** says every message in the file uses it.

`Type::name` remains the key everywhere else. That covers lookups, comparisons,
and the construction of `dynarray<...>`, `ref<...>`, `list<...>`, `set<...>`
and `assoc<...>` keys. Symbol names were never type names, and a resource
handle's name is both its source spelling and its member-table key. The
integer-width warning on standard error names only integer types, whose key is
their spelling, and was left alone.

## What the speller produces

`vector[float, 3]`, `matrix[int, 2, 2]` and `dynarray[int, 2, 2, 2]` follow
rank. The other kinds come out as `array[int, 2, 2]`, `view[float, 4]`,
`list[int]`, `set[int]`, `assoc[int, string]`, `sparsearray[float, 2, 2]`,
`sparsematrix[float, 3, 3]` (the default `csr` storage is not written),
`ref[int]`, `tuple[int, int]`, and `def(float) -> float`. That last one replaces
the key `function`, which named no signature at all (`t1175`).

## Coverage

No case was added, because the phase changes wording only. Many of the routed
messages are reached by no case. Among them are the variant-inspection, record-
and enum-comparison, `range`-bound, `where`-condition and most builtin-argument
messages. For a scalar, record or enum type the speller returns the key
unchanged, so those messages read as before. Twenty-seven goldens moved, and in
each only the spelling of its types changed:

`ai094`, `t1067`, `t1137`, `t1146`, `t1147`, `t1175`, `t1261`, `t1324`,
`t1328`, `t323`, `t345`, `t400`, `t401`, `t446`, `t447`, `t626`, `t645`,
`t646`, `t648`, `t650`, `t678`, `t734`, `t735`, `t762`, `t824`, `t836`,
`t934`.

Twenty-six are the ones a search for core-key spellings found beforehand. The
twenty-seventh, `t1175`, was the function key `function`, which that search
could not match. Every update ran through `test.py update --force`, so each
passed dynamic/hardcoded parity before its golden was written.

## Split off

`t1324` still reads `argument 1 type mismatch: 'list<int>' cannot be passed as
'variant'`. That message is written by the core op in
`src/compiler/sem/ops/sem_ops.cpp`. Core has no seam through which a language
spells a type, and LA1 keeps BUCHAR's spelling out of core.
`registerDiagnosticKeyCode`, from `BUCLE/DIAG-CODE-1`, maps a key to a code, not
to wording. Two options exist: a language-registered speller that core messages
consult, or BUCHAR reporting such arguments before the core check. Choosing
between them is an architecture decision, so it is queued as
`BUCLE/TYPE-SPELL-1` with its gate open.

## Files changed

- **Language:** `languages/buchar/sem/src/json_hooks.cpp`.
- **Tests:** the 27 goldens above.
- **Documentation:** `docs/languages/buchar/implementation_constraints.md`
  gains the standing rule that a diagnostic names a type through the speller;
  `docs/todo.md` loses this phase and gains `BUCLE/TYPE-SPELL-1`; this log.
  `sync_log_metadata.py` filled in `buchar-1-84.md`'s commit (`58722fda`),
  which the validator reported as stale.

## Generated files regenerated

`bucle gen` ran for all three languages before the first Dev build. No
canonical JSON changed, so nothing was submitted.

## Validated

- Dev and Stable built with no warnings.
- Dev, `--strategy parity`: BUCHAR compile 1488/1488, BUCHAR frontend 201/201.
- Stable, `--strategy parity`, BUCHAR compile: 1488/1488.
- `test.py idempotence --language buchar --build dev`: 66 indexed files match
  the Stable tree.
- `render_snippet_docs.py --check`, `validate_agent_docs.py` and
  `git diff --check`: clean.

PASCALLI and BUBAS were not run, because nothing outside `languages/buchar/`
changed.

## Remaining risk

- `t1324`'s core message keeps the key (above).
- A rank-1 `dynarray[int, 3]` is named `vector[int, 3]`. That is the same type,
  but it is not always the word the program wrote. `BUCHAR/1-41` once removed a
  bare "vector" for this reason; the spelling now carries the element and
  extent, which a bare role word did not.
- A compound quantity has no source spelling, so it keeps its key inside the
  spelling: `vector[quantity[kilogram*meter^2*second^-2], 2]` (`t648`).
- A new message that writes `->name` for a type still compiles. The rule lives
  in `implementation_constraints.md`, and nothing enforces it. The routed
  messages that no case reaches are covered only by the mechanical rewrite.
- Lowering's `internal:` message about a subscripted field in
  `languages/buchar/lowering/src/lower_ops.cpp` (class L) still uses the key.
  It reports a compiler defect, not a program error.
