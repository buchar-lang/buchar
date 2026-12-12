<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-88 - a `string` record field can be indexed

**Commit:** `c10e40db` (2026-10-21)

A string reached through a member now reads one byte as `char`, exactly as a
variable does: with `type Entry = record: word: string = ""; ::`,
`a.word[0]` prints `a` instead of being refused with `error[B0067]: field
'word' of type 'string' is not indexable`. The read is value-only, takes one
integer index, and traps outside the stored length with the bare `s[i]`'s
message; a write through it is refused with the bare spelling's B0051. No gate
was needed.

## Cause and blast radius

`hook_buchar_resolve_member_expr_type` types a folded `obj.member[i]` through
`buchar_subscript_elem_type`, whose kinds all have an addressable element. A
string byte has none, so neither string kind is in it, and the bare path's
String arm in `hook_buchar_resolve_subscript_type` had no counterpart on either
member reach. Lowering had no string arm on either reach either, because
semantics had never let one through. Measured on the Dev build, hardcoded,
before the fix:

| Reach | `string` | `string[N]` |
| --- | --- | --- |
| variable, `w[0]` | reads | reads |
| record field, `a.word[0]` | B0067 "not indexable" | B0067 "not indexable" |
| field of a field, of an `array`/`dynarray`/`list` element, of a call result | B0067 | B0067 |
| qualified export, `m.s[0]` | "exported name is not indexable" | the same |
| field write, `a.word[0] = 'x'` | B0067, not B0051 | B0067, not B0051 |

The entry named only the `string` record field; `string[N]` and the
qualified-export reach carried the same defect in the same hook and are fixed
with it. `for c in a.word` and `a.word.len` already worked.

## What changed

Class H (semantics) with its lowering half.

- `languages/buchar/sem/src/json_hooks.cpp`: `buchar_member_string_byte_read`
  types a string-kinded member subscript as an RValue `char` after
  `buchar_check_bracket_indices(s, 1)`, and both member reaches - record field
  and qualified export - call it beside their `sparsematrix` arm. The B0051
  refusal moved into `buchar_reject_string_byte_assignment`, shared by the bare
  target and a new string arm on the member target, which
  `buchar_member_container_type` already resolves for both reaches.
- `languages/buchar/lowering/src/lower_ops.cpp`: the 1-37 byte view is split
  so a string value in hand can be viewed without lowering a node
  (`buchar_string_value_byte_view`), and `buchar_string_value_byte_read` is the
  one checked `buchar_string_index` read. The record-field arm reads the
  field's value as the plain field path would publish it; the bare arm reads a
  qualified export from the slot `impl_buchar_lower_resolved_subscript` primed,
  because that node is its own object and lowering it as an operand would
  re-enter the subscript. The bare variable's emitted BIR is unchanged.

No canonical JSON, generator input or runtime symbol changed.

## Cases

All three passed parity before their goldens were written.

- `t1352_string_member_byte_read` (heap-balanced): both string kinds through a
  named record's field, a field of a field, an `array`, `dynarray` and `list`
  element, a call result and a parameter, a narrow-integer index, and a
  qualified module export, beside the variable reach.
- `t1353_string_member_byte_errors`: B0051 for a write through a field of each
  kind and through an export; B0067 for a non-integer index and a wrong index
  count on both reaches.
- `t1354_string_field_index_out_of_range_trap`: the bare path's runtime trap,
  through a field.

## Documentation

- `docs/todo.md`: the entry removed, with the empty *Extent defects* heading
  above it, which `BUCHAR/1-87` had removed and the `DOCS/AIEVAL-1` merge
  restored. A new entry records 18 stale `expected.ll` goldens this phase
  found.

## Validation

Stable built, Dev regenerated for all three languages and built before the
first Dev build; both warning-free after the change. BUCHAR compile: 1776
passed, 0 failed under `--strategy parity` on Dev, and 1776 passed, 0 failed
hardcoded on Stable. BUCHAR frontend parity: 201 passed. `--deep` hardcoded on
Dev fails 18 cases on their `.ll` golden only, with the same 18 and the same
observations on the binary built before this phase, so none is this phase's;
no semantic or BIR golden moved, which covers the bare `s[i]` lowering this
phase restructured. No existing golden moved. No canonical JSON or generator
input changed, so nothing was submitted.

`tests/ai_eval/tasks/word_count/reference/main.bu` still carries the local copy
this defect forced, with a comment calling the field read unindexable; it is
`DOCS/AIEVAL-1`'s validated reference and was left unchanged.
