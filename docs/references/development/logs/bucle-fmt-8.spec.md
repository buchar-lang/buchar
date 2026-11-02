<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/FMT-8 - `fmt` preserves every program it formats

Specification of a closed phase. Log: `bucle-fmt-8.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: closed, gates resolved** (DG-FMT-8-A, DG-FMT-8-B in `docs/visions.md`).

## What is asked

Formatting a valid source must yield a source that parses to the same AST, and
formatting that output again must change no byte. Opened as `BUCHAR/1-89`
(`buchar fmt` deleted every `case type` arm) and widened at the maintainer's
choice to the whole family, in all three languages, after a round-trip of the
test corpora found the defects below.

## Defects in scope

| Language | Defect | Effect |
| --- | --- | --- |
| BUCHAR | no hook for `TypeCaseItemASTNode`, `SparseArrayTypeASTNode`, `SparseMatrixTypeASTNode`, `SparseMatrixConstructorASTNode`, `VariantIsASTNode`, `VariantAsASTNode` | construct deleted |
| BUCHAR | unary `-` ranked below `^`, which the grammar binds more loosely | `-(a ^ 2)` became `-a ^ 2` |
| BUCHAR | `.`, `[]` and calls take no part in parenthesization | `(a + b)[0]` became `a + b[0]` |
| BUCHAR | `vector[...]` and `matrix[...]` print as `dynarray[...]` | spelling lost |
| BUCHAR | an empty `else:` arm of `match` is dropped | `has_else` lost |
| BUCHAR | `expr {a, b} = f(...)` group binding | output does not parse |
| PASCALLI | no hook for `FixedStringTypeASTNode` | `string[20]` deleted |
| PASCALLI | `down to` prints as `to` | loop direction lost |
| PASCALLI | `and`, `or` ranked below comparisons, unlike its grammar | parentheses lost |
| PASCALLI | a parameterless procedure gains `()` | output does not parse |
| PASCALLI, BUBAS | equal rank never parenthesized | `1.0 / (-1.0 * pz)` lost its parentheses |
| BUBAS | `LET P = PI` prints `LET P =` | output does not parse |
| BUBAS | unary minus, `AND`, `OR` precedence | parentheses lost |

## Decisions

- **DG-FMT-8-A - the permanent check.** A round-trip tool parses each source,
  formats it, reparses, and compares the AST dumps with token kinds stripped and,
  for the case-insensitive PASCALLI and BUBAS, identifier case folded; it then
  formats the output again and requires identical bytes. It covers every
  parseable source of every suite and writes only under
  `local/tmp/fmt_roundtrip/`, wiped each run. Rejected: running the harness over
  a formatted copy of the corpus, because 609 of 1,815 BUCHAR compile goldens
  carry source locations, the harness has no alternate cases root, and goldens
  observe less than the AST.
- **DG-FMT-8-B - equal-rank parentheses are side-aware.** `visit_child_expr`
  takes an optional `side` (`left` or `right`); a package states which
  operators group right or do not chain at all (`operatorAssociativity`, a map
  rather than the right-grouping list the gate named, because no grammar has a
  right-grouping operator and two have non-chaining ones); an operand of equal
  rank is parenthesized only on the side its operator does not group toward. This replaces
  `parenthesizeEqualPrecedence` in all three languages. `.`, `[]` and calls are
  ranked and visit their object on the left, so `a.b.c` stays bare.
- **Coverage guard.** `bucle gen` fails when an AST node has no print hook.

## Validation

The round-trip tool passes for all three languages on Dev and Stable; the fmt
goldens pass, every moved golden line explained; generation is idempotent; the
complete parity suites pass.
