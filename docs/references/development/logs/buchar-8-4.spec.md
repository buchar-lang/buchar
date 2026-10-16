<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/8-4 - rule gaps: a duplicate string key, and refusals with no code

Specification for one phase. Authoring rules:
`docs/references/development/work_tracking_contract.md`.

**Status: delivered.** The record is [buchar-8-4.md](buchar-8-4.md); DG-8-4-A
was resolved A1 with `v + [...]` as B0007, DG-8-4-B as B1 with the bracket
literal passed to a vector builtin, both recorded in
`design_visions_and_plans.md`.

Recorded 2026-10-16. Found by `DOCS/WEB-15`: a program written to read
naturally reached each of these, where no regression case had. Reproduced
against the Dev build of that branch.

## 1. A duplicate string key escapes B0006

`[(200, "OK"), (404, "Not Found"), (404, "Gone")]` is refused with B0006, but
`let ports: assoc[string, int] = [("http", 80), ("http", 8080)];` compiles,
and the program stops at run time with "assoc.insert key is already present".
`buchar_assoc_constant_key` (`json_hooks.cpp`) has a string arm, but reads the
key only through `buchar_assoc_const_value`, which a string literal key does
not reach. Make a constant string key - literal or `let` - count, and add a
case. The B0006 page then names string keys beside integer ones.

## 2. Refusals that carry no code

`DG-DIAG-CODE-C` gives one code per rule, and a code is assigned together
with a case that triggers it, so each of these was uncoded only because no
case reached it. Two are the sibling templates `BUCHAR/8-2`'s log foresaw:
the same text is already coded at another site - `has no field` as B0065 in
`t107`, `wrong number of indices` as B0067 in `t1035` and `t1041`. No golden
holds any form below uncoded. Each now has a natural program:

| Program | Message today | Rule it belongs to |
| --- | --- | --- |
| `p.z` on a record with fields `x`, `y` | `record type 'point' has no field 'z'` | B0065, a value has no member of this name |
| `items.size` on a `list[int]` | `list has no member 'size'` | B0065 |
| `grid[1]` on an `array[int, 2, 3]` | `wrong number of indices: expected 2 but got 1` | B0067, which already codes the same check through a record field |
| `var a: array[int, n];` with `let n: int = 0;` | `array dimension must be positive` | B0033; `dynarray dimension must be non-negative` (three sites) likewise |
| `v + [1., 0.]` with `v` a `vector[float, 2]` | `no operator '+' between 'vector[float, 2]' and value` | B0007, an untyped bracket literal - or B0015; see the gate |

Related, and coded but arguably under the wrong rule: `sum([1, 2])`,
`norm([...])` and `dot([...], ...)` report B0057 ("'sum' takes vector
argument(s)") where the cause is B0007's - a bracket literal nothing types.

Each joined form gets a coded case under parity. **The page of the rule it
joins is revised by hand**: its *Why* lists the forms the code also reports,
and the renderer cannot see that a sentence is now incomplete.

## Gates

- **DG-8-4-A - which rule.** (A1) each form joins the rule the table names,
  as `DG-DIAG-CODE-C` prescribes, and the registry gains no code
  (recommended: these are the same mistakes the rules already describe, and
  every page stays one rule); (A2) a new code where the message differs
  enough to need its own page - each then needs a page, so that every code
  keeps one. `v + [...]` is the one contested row: B0007 names the cause, the
  literal, and B0015 the symptom, the operator.
- **DG-8-4-B - how far.** (B1) the forms above, which a natural program
  reaches (recommended: the evidence is in hand, and each needs a case
  anyway); (B2) a sweep of every uncoded semantic site `BUCHAR/8-2`
  catalogued, writing a case for each that a program can reach - complete,
  but a campaign of its own.

## Constraints

- Class H (`json_hooks.cpp`). Not wide: it adds cases and moves only goldens
  whose message gains a code, all of them reaching these sites.
- After `BUCHAR/8-3`, so a code is added to a message already reworded.
- `check_diagnostic_codes.py` must pass; a new code under A2 needs its
  registry entry, a page master, and rule 7's `documented` flag.
