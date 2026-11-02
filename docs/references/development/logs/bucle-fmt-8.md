<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/FMT-8 - `fmt` preserves every program it formats

**Commit:** `d1829d74` (2026-11-02)

Opened as `BUCHAR/1-89`: `buchar fmt` deleted every `case type` arm, because a
node without a print hook prints nothing. Probing for siblings found more
unhooked nodes and a rank that changed a value; a round-trip of the whole corpus
then found the family in all three languages, and the phase was renamed and
widened at the maintainer's choice. Specification:
[bucle-fmt-8.spec.md](bucle-fmt-8.spec.md).

## Outcome

Formatting any parseable source of the repository - 2,846 BUCHAR, PASCALLI and
BUBAS files, tests, examples, stdlib, benchmarks and editor fixtures - now
yields a source that parses to the same AST, and formatting it again changes no
byte. `tests/harness/check_fmt_roundtrip.py` proves it on every run, and
`bucle gen` refuses a formatter that leaves an AST node without a hook.

## Decisions

- **DG-FMT-8-A - the permanent check is an AST round-trip**, not the harness run
  over a formatted corpus copy the maintainer proposed: 609 of 1,815 BUCHAR
  compile goldens carry source locations formatting moves, the harness has no
  alternate cases root, and a golden observes less than the AST. Token kinds and
  PASCALLI/BUBAS identifier case are not compared; no pass reads a token kind.
- **DG-FMT-8-B - equal-rank parentheses are side-aware.** `visit_child_expr`
  takes `side`; `operatorAssociativity` maps an operator to `right` or `none`
  (default left); `parenthesizeEqualPrecedence` is gone. Deviation from the
  gate's wording: it named a list of right-grouping operators, but no grammar
  has one and BUCHAR's comparisons and BUBAS's comparisons and `^` do not chain,
  so the field is a map whose `none` keeps both sides wrapped.
- **Node ranks for kinds without an operator scalar.** `nodePrecedenceOverrides`
  now ranks BUCHAR `is` (25), `as` (75), and `.`, `[]` and calls (90), which
  visit their object on the left, so `(a + b)[0]` keeps its parentheses and
  `a.b.c` stays bare.
- **Case-insensitive operator lookup** in a package whose
  `preserveIdentifierCase` is false: PASCALLI keeps `AND` and `DIV` as written,
  and the table never matched them.
- **Vocabulary additions, each for a defect no existing op could express:**
  `emit_keyword_if_empty_scalar` (BUCHAR `dynarray` versus `vector`/`matrix`,
  BUBAS `PI`), `visit_child_as` (PASCALLI `down to`, recorded only as a step
  value of -1), an optional presence `scalar` on `visit_node_sequence_guarded`
  (BUCHAR's empty `else:` arm, recorded only as `has_else`), an optional
  `variant` on `visit_sequence`, and `appliesTo` on a variant (PASCALLI
  `forward;` and `external;`, recorded as a string node among a routine's
  implementation items). Changing those AST shapes instead would have reached
  PASCALLI semantics and lowering and a core lowering op.

## What changed

- Core: `FmtPackage` (`operatorAssociativity`, variant `applies_to`), loader,
  validator (`validateFmtCoverage` and the new arguments), opcode vocabulary,
  `emit_fmt_package` (side-aware `format_child_expr`,
  `operator_associativity`, the new ops), `bucle gen` reading the AST spec for
  the coverage check, and `comment_map`: a block comment over CRLF lines keeps
  only `\n`, or every pass through a text-mode stream added a `\r`.
- BUCHAR fmt: hooks for `TypeCaseItemASTNode`, `SparseArrayTypeASTNode`,
  `SparseMatrixTypeASTNode`, `SparseMatrixConstructorASTNode`,
  `VariantIsASTNode`, `VariantAsASTNode`; unary minus ranked 80, above `^`, as
  the grammar binds it; comparisons non-chaining; `vector`/`matrix` spelling;
  empty `else:`; `expr {a, b}` targets without `()`.
- PASCALLI fmt: `FixedStringTypeASTNode` hook; `and` at the `*` level, `or` and
  `xor` at the `+` level, `shl`/`shr`/`<<`/`>>` at the `*` level, unary
  operators ranked 80; `down to`; no `()` on a parameterless routine (absorbing
  the queued `PASCALLI/(code to be assigned)` entry); `forward;`/`external;`.
- BUBAS fmt: unary minus ranked 65 (between `*` and `^`), `not` 30;
  comparisons and `^` non-chaining; `PI`.
- Regenerated all three languages and submitted them: of the indexed products,
  only the three formatters changed.
- Tests: `tests/harness/check_fmt_roundtrip.py`; fmt cases
  `tests/buchar/fmt/type_case.bu`, `precedence.bu`, `spellings.bu`,
  `tests/pascalli/fmt/routines.pas`, `tests/bubas/fmt/expressions.bas`. One
  golden line moved: `declarations.bu` prints
  `expr energy(k, x) = 1 / 2 * k * x ^ 2;` for what was
  `((1 / 2) * k) * x ^ 2`, the same AST without left-grouping parentheses.
- Docs: formatter reference (opcode table, R4, R5 rewritten, variants, R8 CRLF
  note, R9, new-language steps), DG-FMT-8-A and -B in `docs/visions.md`, a
  grammar constraint in `engineering_constraints.md`, both tooling references.

## Validation

- Dev built, generated, submitted and rebuilt; Stable built; no warnings.
- `check_fmt_roundtrip.py --build dev` and `--build stable`: BUCHAR 2,200, PASCALLI
  373, BUBAS 142 round-trip, none failed. The 131 skips are 103 expected-error
  cases, 3 Inno Setup scripts sharing the `.pas` extension, and frontend error
  cases. Before the phase: 343 BUCHAR, 62 PASCALLI and 3 BUBAS sources failed.
- A package with one hook renamed: `bucle gen` exits 3 naming the node.
- `run_fmt.py` under `BUCLE_BUILD=dev` and `stable`: BUCHAR 16, PASCALLI 7,
  BUBAS 6, all passing.
- `test.py run all all --strategy parity --build dev`: PASCALLI frontend 80,
  PASCALLI compile 272, BUBAS frontend 30, BUBAS compile 147, BUCHAR frontend
  201, BUCHAR compile 1812, all passing.
- `test.py idempotence --build dev` for each language: idempotent.
- `validate_agent_docs.py`, `check_license_headers.py`, `git diff --check`.

## Remaining risk

- The check trusts the AST dump to show everything later passes read; it omits
  token kinds and source locations, which only diagnostics read.
- `check_fmt_roundtrip.py` is not part of `test.py`; it runs when a formatter,
  its generator or a grammar's expression levels change, as the tooling
  references say.
- Layout the round-trip does not judge is unchanged: PASCALLI breaks every
  argument list over lines (`writeln(` / `'x'` / `)`) and prints an empty one as
  `later(` and a blank line; unary operators print with a space (`- 1.0`).
- BUCHAR binds unary minus more tightly than `^`, so `(-a) ^ 2` now prints as
  `-a ^ 2`, which a reader may take for `-(a ^ 2)`. The formatter follows the
  grammar; whether the grammar should is a language question.
