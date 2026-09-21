<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-17B - Full foreach header grammar/AST + `..<` removal

**Commit:** `6dc4ce79` (2026-07-17)

Extended the BUCHAR `for` header to the full Decided complete syntax surface and
removed the exploratory Swift-style `..<` range operator. Grammar + AST only:
the new `ref` / `at` / `where` clauses parse into `ForASTNode` and are
**parse-and-ignore** for now — their semantics land in later phases (`where`
5-17C, `ref` 5-11D, `at` 5-11E).

- `<for_stmt>` now parses
  `for [ref] <elem> [at <idx-list>] in <iterable> [where <expr>]:` via optional
  `<for_ref_opt>` / `<for_at_opt>` / `<for_where_opt>` subrules. `at` and `where`
  are reserved keywords (no corpus collisions); `ref` reuses the existing keyword
  token. Index names are marked `role = "for_name"` so name resolution treats them
  as inert (5-11E will declare them).
- `ForASTNode` gained `MUTABILITY` (string scalar, `"borrow"`/`"ref"`), `INDICES`
  (index-name `SequenceItemASTNode` chain), and `WHERE` (predicate child).
- Removed the `..<` operator: dropped its `<expr_tail>` alternative and the
  `RangeExprASTNode` AST node; integer ranges use `range(...)` only. Dropped the
  `RangeExprASTNode` branch from BUCHAR `buchar_is_range_iterable` (sem) and the
  now-dead branch/comment from core `impl_lower_for_range`. Regeneration removed
  the `TK_DOT_DOT_LT` token, the `RangeExprASTNode` class, its parser rule, and
  its visitor entry.
- Converted `t26_for_range` (`1 ..< 6` → `range(1, 6)`, identical output).
  Regenerated 6 parser-error goldens whose text embeds raw token IDs, shifted by
  one from the token-table change (`id=2071`→`2070`, `id=2054`→`2053`).

**Generated files regenerated:** yes — `bucle gen --language buchar` +
`bucle submit --language buchar --what all` (59 files: lexer, parser, AST, sem,
lowering, tools).

**Validated:** dev release preset build; full BUCHAR compile parity harness
(`python tests/buchar/harness/run_compile.py`) — 336/336 OK (dynamic==hardcoded);
new-header parse shape confirmed via `buchar parse` AST dump (borrow/ref
mutability, INDICES sequence, WHERE predicate, `range(...)` call); stable release
preset reconfigure+build to confirm the submitted canonical tree is consistent.

**Remaining risk:** ref/at/where have no semantics yet (parse-and-ignore) — a
program that uses them compiles with the clauses effectively dropped (`at i`
leaves `i` undeclared) until 5-17C/D/E. Language-description docs
(`docs/languages/buchar/*concept.md`, `overview/language_ai_guide.md`) still show
`..<` and need a separate documentation pass.
