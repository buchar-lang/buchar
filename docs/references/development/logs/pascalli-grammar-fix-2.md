<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/GRAMMAR-FIX-2 - a record's last field needs a semicolon

**Commit:** `ea6a0c19` (2026-11-09)

`record v: integer end` failed `Expected ';', got 'end'` in
`field_declaration_item`, in Dev and Stable alike, because each field item
owned its `;`. Pascal separates fields with `;` and allows one before `end`
without requiring it. The field list is now `field { ';' field } [ ';' ] 'end'`.

| Record | Before | Now |
| --- | --- | --- |
| `record v: integer end` | refused | one field |
| `record x: integer; y: integer end` | refused | two fields |
| `record x: integer; y: integer; end` | two fields | two fields, the same tree |
| `record inner: record a: integer end; b: integer end` | refused | nested record |
| `record x: integer y: integer end` | `Expected ';', got 'y'` | `Expected one of { ';', 'end' }, got 'y'` |
| `record x: integer;; y: integer end` | `Expected 'end', got ';'` | `Expected one of { <identifier>, 'end' }, got ';'` |

## How

- **The field no longer reads its `;`.** `<field_declaration_item>` ends at its
  type.
- **No `[ ]` loop.** The parser keeps one token in view and never takes a
  token back, so a loop `[ ';' <field> ]` commits to a field on `; end` and
  fails. A loop with an `empty` continuation, as the compound statement uses,
  would accept `;;`, which Pascal's field list does not. Three small rules
  form a right-recursive tail instead: after a field comes `;` or `end`
  (`<record_first_field_close>`, `<record_next_field_close>`), after a `;`
  comes `end` or the next field (`<record_field_list_rest>`). Each starts with
  `predict!`, so a token that can begin neither branch is reported at once
  with both expected spellings. Each field adds two rule levels, far below
  the parser's depth limit for any written record.
- **The trees did not move.** A snippet after a terminal sees that terminal;
  one after a rule sees the token that follows it. The `;` is therefore read
  through the one-terminal rule `<record_field_separator>`, and a field is
  wrapped in its `SequenceItemASTNode` after it, so each sequence item keeps
  the token it carried when the field owned its `;`. Every existing record
  AST and semantic golden is unchanged. A last field closed by `end` without
  a `;` wraps at `end` and carries `TOK_END`, as a last field did before.

## Files changed

- `languages/pascalli/grammar/modules/pascalli_types.bg`:
  `<field_declaration_item>` without `;`; `<record_type_spec>` over the new
  `<record_field_separator>`, `<record_first_field_close>`,
  `<record_field_list_rest>` and `<record_next_field_close>`.
- `languages/pascalli/parser/`: regenerated and submitted. Besides the record
  rules in `pascalli_types.cpp` and three declarations in
  `pascalli_parser.hpp`, every rule file changed only by rule index, which the
  four new rules shift; checked by comparing the changed lines with digits
  masked.
- `docs/languages/pascalli/grammar/grammar_rules_reference.md`: the record
  rules in its BGL and BNF sections.
- `tests/pascalli/cases/compile/record_last_field_without_semicolon`: new case
  covering every accepted row and an inline variable record.
- `tests/pascalli/cases/frontend/smoke/record_last_field_without_semicolon`:
  new case recording the tree of a one-field and a two-field record without
  the last `;`.
- `tests/pascalli/cases/frontend/errors/record_fields_missing_separator`,
  `tests/pascalli/cases/frontend/errors/record_fields_double_semicolon`: new
  cases for the two refused rows.
- `tests/pascalli/cases/compile/forward_pointer_linked_structures_balanced/expected.ll`:
  re-recorded at the maintainer's request. `PASCALLI/LOWER-FIX-8` recorded it
  before `BUCLE/RUNTIME-16` reached integration, so it lacked RUNTIME-16's
  foreign-block check. With numbers masked, every changed line is that check:
  `pool_foreign_block`, the header-stamp load and compare with its branch
  weights, `free` and `realloc` no longer `willreturn`, and the renumbered
  format strings. Its stdout, sem and BIR goldens are unchanged.
- `docs/todo.md`: the entry removed.

The `pascalli_ai_guide.md` record snippet, `ai024_record`, writes the last
`;` and still compiles; the guide was not regenerated, as its sources did not
change.

## Generated files regenerated

- `bucle gen` for all three languages before the first Dev build; again for
  PASCALLI after the separator rule.
- `bucle submit --language pascalli --what all`: only the parser files above
  changed.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- Reproduced on the baseline Stable compiler first: `record v: integer end`
  failed as the entry says. The two refused rows' former diagnostics were
  taken from the baseline grammar in dynamic mode.
- The accepted and refused rows by hand with `bucle run`, hardcoded and
  dynamic, and with the `pascalli` cut CLI on Dev and Stable: the same output
  and the same diagnostics.
- Dev and Stable builds: passed, warning-free.
- `--strategy parity` PASCALLI frontend on Dev and Stable: 90 passed, no
  failure. `record_declaration_extended` failed once against the first form
  of the rules, whose sequence items carried `TOK_SEMI`; that is what the
  separator rule fixes.
- `--strategy parity --deep` PASCALLI compile on Dev and Stable: first 365
  passed and 1 failed, `forward_pointer_linked_structures_balanced`, on
  `expected.ll` only, a baseline failure independent of the grammar. After its
  golden was re-recorded: 366 passed, no failure, on both.
- `test.py idempotence --language pascalli --build dev`: passed, 76 indexed
  files match the stable tree.
- `python tests/docs/render_snippet_docs.py --check`,
  `python tests/docs/validate_agent_docs.py` and `git diff --check`: OK.

## Remaining risk

- **An empty record, `record end`, is still refused**, as it was before.
  Pascal accepts it; this entry did not ask for it.
- **BUBAS and BUCHAR suites were not run**: their grammars, generated products
  and the shared parser are untouched.
