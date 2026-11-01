<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/LEXER-1 - one reading of a lexer specification

**Commit:** `4ecc105d` (2026-11-01)

Specification: [bucle-lexer-1.spec.md](bucle-lexer-1.spec.md). The phase merged
two queued defects - the lexer-spec readers defaulting `handleDirectives`
differently (found by `CLI/BUCLE-LAB-1`) and `bulab --tree html` shifting line 1
of a source that starts with a byte-order mark (found by `CLI/BUCLE-LAB-3`) -
with the divergences of the same kind measured while planning.

## Outcome

`bucle::parser::lexer_presets_from_spec` is the only reader of a manifest's
`generator.lexer.spec`. `bucle gen`, the dynamic `lex`, `parse` and `compile`,
and `bulab` all map through it, so the generated and the interpreting lexer
cannot give a key two meanings. An absent key keeps the engine's default, a
delimiter naming no builtin token is refused in every reader, and `gen`
refuses a top-level `generator.lexer.identifiersCaseSensitive` that disagrees
with the specification. `bulab`'s source pane drops a leading byte-order mark,
as the lexer does, so line 1's spans start at the first character.

## Decisions

Four gates, each approved as recommended; their records are in
`docs/visions.md`, *A lexer specification means one thing*.

- **DG-BUCLE-LEXER-1-A**: one mapping for every reader, rather than three with
  their defaults aligned by hand.
- **DG-BUCLE-LEXER-1-B**: an absent key means the engine's default
  (`LexerSpec`, `DelimiterDef`): `handleDirectives` `true`, `includeDelims`
  `false`.
- **DG-BUCLE-LEXER-1-C**: an unknown delimiter token is refused, as a `#lexer`
  line already was.
- **DG-BUCLE-LEXER-1-D**: the specification's case rule is the authority; a
  disagreeing top-level key is refused by `gen`.

## What was found on the way

- The queued entry named one difference. Measured, there were four, plus a
  second copy of the builtin token names in `lex_engine.cpp`
  (`map_builtin_token`), the duplication behind `BUCHAR/1-38`:
  `handleDirectives` (`true` dynamic, `false` in `gen`, also when the manifest
  has no `spec`); `includeDelims` (`false` dynamic, `true` in `gen`); an
  unknown delimiter token (skipped silently in dynamic mode, emitted verbatim
  by `gen`); and the top-level case key, read by `gen` alone.
- The `includeDelims` difference was live in two shipped languages: BUCHAR's and
  PASCALLI's block-comment delimiters omit the key, so their generated lexers
  kept a comment's delimiters and the dynamic ones did not. Nothing observed it,
  because both languages skip comments.
- The formatter reads comments with its own scanner (`comment_map.cpp`), which
  ignores `includeDelims`, so `fmt` output is not affected.
- The engine eats `EF BB BF` at column 1 of every line, not only the file's
  first, while the same bytes mid-line are an error. Not this phase's defect;
  queued in `docs/todo.md`.

## What changed

- `token_names.cpp`/`.hpp`: the builtin token names are one table, read both
  ways; `builtin_token_name` is new.
- `lexer_presets.cpp`/`.hpp`: `lexer_presets_from_spec` returns success and an
  error, seeds every absent key from `LexerSpec{}`/`DelimiterDef{}`, and
  refuses an unknown token.
- `parse_engine.cpp`, `compile_engine.cpp`, `bulab`'s `parse_command.cpp`:
  report the error. `lex_engine.cpp`: maps through the function; its own
  mapping and token table are gone.
- `gen_command.cpp`: maps through the function, writes a delimiter's token
  back by name, and refuses a disagreeing top-level case key.
  `emit_lexer_spec.hpp`: `GenOptions`' defaults are the engine's.
- `bulab` `source_text.cpp`: the text drops a leading byte-order mark.
- Regenerated and submitted: `buchar_lexspec.cpp` and `pascalli_lexspec.cpp`,
  each one line - the block comment's `includeDelims=true` became `false`.
  Nothing else moved in the 193 indexed files.
- Tests: `bulab` case `bom_tree_html`.
- Documents: `docs/cli/lex.md` (defaults, `includeDelims` was documented as
  `true`, the refusal, the one mapping); the standing constraint in
  `engineering_constraints.md`; the four gates in `docs/visions.md`.

## Validation

- Stable built, the three languages generated with it, Dev built - both without
  warnings. `test.py idempotence --build dev` for each language: 66, 76 and 51
  indexed files match the Stable tree.
- `run_bulab.py --build dev`: 39 cases, including `bom_tree_html`, which shows
  `t0` as the BOM's first byte before the fix and as `1` after it.
  `check_starters.py --build dev`: 5 starters.
- A probe language under a scratch `outRoot`: with `handleDirectives` and
  `includeDelims` omitted, the generated factory and `lex --print-specs` agree
  on both (`true`; `false` for every delimiter). A delimiter `TK_FOO` is refused
  with one message by `gen` (exit 1), `lex` (3), `parse` (3) and `compile`. A
  top-level `identifiersCaseSensitive: false` over a specification that omits
  the key is refused by `gen`; stated in both, it passes.
- The six language suites under `--strategy parity --build dev`: BUCHAR compile
  1812, BUCHAR frontend 201, PASCALLI compile 272, PASCALLI frontend 80, BUBAS
  compile 147, BUBAS frontend 30 - all passing, no golden changed. The
  per-observation `[SKIP]` lines inside passing cases (a frontend case with no
  dynamic-AST golden, for instance) are those cases' standing state.
- `check_license_headers.py`, `validate_agent_docs.py` and `git diff --check`
  pass.

## Remaining risk

- A third-party manifest that relied on `gen`'s old defaults - directives off,
  delimiters kept - changes behaviour in its generated lexer on regeneration;
  one that names a non-builtin delimiter token is now refused. No shipped
  language is affected.
