<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/LEXER-1 - one reading of a lexer specification

Specification for one phase. **Status: landed 2026-11-01**; the record is
[bucle-lexer-1.md](bucle-lexer-1.md), the gates' records are in `docs/visions.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

The phase merges two queued defects, each found by a `bulab` phase, and the
divergences of the same kind found while measuring the first.

## Measured before planning (2026-11-01, at `2cd25e31`)

A manifest's `generator.lexer.spec`, after a grammar's `#lexer` lines are
merged into it (`apply_lexer_directives`), is mapped three times:

| Reader | Where | Serves |
| --- | --- | --- |
| `lexer_presets_from_spec` | `src/compiler/frontend/parser/lexer_presets.cpp` | dynamic `parse`, `compile`, and `bulab` |
| `run_lex`'s own copy | `src/cli/cmd/lex_engine.cpp` | dynamic `lex` |
| `gen_command`'s copy | `src/tools/bucle/commands/gen_command.cpp` | the generated (hardcoded) lexer |

They disagree on what an absent or unknown value means:

- **`handleDirectives`**: absent means `true` in the first two and `false` in
  `gen`, which also defaults it to `false` when the manifest has no `spec` at
  all (`GenOptions::spec_handleDirectives`). A manifest that omits it lexes
  `#name` directives in dynamic mode only.
- **A delimiter's `includeDelims`**: absent means `false` in the dynamic readers
  (`DelimiterDef`) and `true` in `gen` (`GenOptions::DelimiterEmit`).
  BUCHAR's and PASCALLI's block-comment delimiters omit it, so the two shipped
  lexers already differ there; it is invisible only because
  `skipCommentsToWhitespace` drops comments. `docs/cli/lex.md` documents `true`.
- **A delimiter `id` naming no builtin token**: the dynamic readers skip the
  delimiter without a word; `gen` emits the name verbatim into C++. A `#lexer`
  line refuses it.
- **The builtin token names**: `lex_engine.cpp` keeps its own table
  (`map_builtin_token`), a copy of `builtin_token_id_from_name` - the
  duplication `BUCHAR/1-38` was caused by.
- **`generator.lexer.identifiersCaseSensitive`**, outside `spec`: `gen` alone
  reads it, as the fallback when `spec` omits the key.

Every shipped manifest states `handleDirectives` and both case keys with equal
values, so no shipped language observes the first and last differences.

Separately, `bulab --tree html` maps the lexer's line and column onto the
file's raw bytes (`offset_of`, `src/tools/bulab/lab/source_text.cpp`). The
lexer drops a UTF-8 byte-order mark before it counts line 1's columns, so behind
a BOM every line-1 token of the source pane starts three bytes early, and a
click highlights the wrong text. Lines after the first are right.

## Decisions (approved 2026-11-01)

- **A. One mapping.** `lexer_presets_from_spec` is the only reader of the JSON
  shape; `lex` and `gen` call it. `gen` spells a delimiter's token back through
  the builtin-name table, so a shipped `lexspec.cpp` keeps `TK_STRING`.
- **B. An absent key means the engine's default** - `LexerSpec`'s and
  `DelimiterDef`'s: `handleDirectives` `true`, `includeDelims` `false`. One
  rule, and no second table of defaults to drift.
- **C. An unknown delimiter token is refused** in every reader, as a `#lexer`
  line already is; the mapping gains an error channel.
- **D. The spec's `identifiersCaseSensitive` is the authority.** `gen` refuses a
  top-level `generator.lexer.identifiersCaseSensitive` that differs from it.

## Work

1. `token_names`: the builtin names as one table, read both ways.
2. `lexer_presets_from_spec` returns success and an error; every caller reports
   it. `lex_engine.cpp` drops its mapping and its token table.
3. `gen_command.cpp` maps through it; `GenOptions`' defaults equal the engine's.
4. `bulab`: `SourceText::text` holds the bytes the lexer read, without the mark.
5. Regenerate all three languages, submit, rebuild.
6. Documentation: `docs/cli/lex.md` (`includeDelims` default), the standing
   constraint in `engineering_constraints.md`, and the gates in `docs/visions.md`.

## Acceptance

- The generated `lexspec.cpp` of each language changes only where B moves a
  default (`includeDelims` of a block comment); nothing else is regenerated.
- A `bulab` case with a BOM source and an HTML tree whose line-1 spans start
  after the mark.
- The six language suites pass parity on Dev; the `bulab` cases pass;
  idempotence holds for the three languages.
