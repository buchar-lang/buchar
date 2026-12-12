<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/PARSER-3 - a refusal at a program's first token names no place

**Commit:** `77bfd9a3` (2026-11-04)

A source whose first token is its end of file, because it is empty or holds
only comments and whitespace, was refused with no file and no position:
`:0:0: error: Unexpected token. Expected <unit_sequence>, got <end of file>.`
It is now refused at the file's 1:1, in both modes, in every language, and in
`bglab`.

## The cause

`LexerEngine::emit` stamps a token with `tokStart_`, the start captured after
trivia. Where nothing has set it, it falls back to the source stack's current
position. Every token-producing path sets `tokStart_` first except the end of
file, which reuses the last token's start. Before the first token there was
none to reuse, and the fallback found the stack already empty: the
exhausted top-level source is popped while whitespace or a comment is skipped,
so the stack held no file, line or column to give.

## The change

`LexerEngine::registerTopUnit`, which both `setFileName` and `setString` call
once the input is pushed, now seeds `tokStart_` with that input's file, unit
and 1:1. The first scanned token overwrites it, so only an end of file with no
token before it reads the seed. A file that cannot be opened never registers a
unit and is reported as before.

The diagnostic printer, given a place, now also prints the first source line
and a caret, as it does for every other refusal.

## Tests

- New PASCALLI frontend error case `comment_only_source`: a `main.pas` that is
  the repository banner and nothing else, refused at `main.pas:1:1` in both
  modes.
- BUBAS `t108_empty_program`, a banner-only `main.bas`, pinned the old `:0:0`
  and was the only golden in `tests/` to do so. Its `expected.error.txt` moved
  to `main.bas:1:1` with the source line and caret, and nothing else changed.

## Not changed

An end of file after a token keeps the start of the last token as its place:
`program` alone is refused at `1:1`, `a a` at `1:3`. The entry called that
correct, and moving it to the true end would move every
`got <end of file>` golden.
