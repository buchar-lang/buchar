<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Buchar LexerEngine – Concepts & Design Notes

This document explains the core concepts behind the **LexerEngine**, why it’s structured the way it is, and the principles you should rely on when extending or embedding it.

---

## What the lexer is (and isn’t)

**Is:** a *spec‑driven* tokenizer for the Buchar language family. It converts a stream of characters (from files or strings) into a stream of **tokens** with stable locations, while handling includes and skipping trivia.

**Is not:** a parser, macro expander, or evaluator. It does not enforce grammar (beyond identifying keywords), does not evaluate directives (other than `#include`; a registered directive is captured for its owner, not evaluated), and does not resolve semantics.

---

## Responsibility boundaries

* **LexerEngine**: turns characters into tokens, tracks file/line/column, enforces longest‑match for terminals, classifies identifiers vs keywords, returns strings/block‑text as tokens, and implements `#include` with cycle detection.
* **SourceStack**: provides a unified view over files/strings, reads line‑by‑line, exposes a logical `\n`, and maintains per‑file location metadata.
* **Config (LexerSpec)**: defines terminals (operators & keywords), delimiters (strings, comments, blocks), include search paths, and lexical flags.

---

## Data model (abridged)

* **Token**: `{ id, kind, lexeme, loc }` where `loc = { fileId, line, column }` (all 1‑based).
* **TokenKind**: `Terminal, Identifier, Keyword, Number, String, BlockText, Directive, EndOfFile, Error`.
* **Built‑in TokenId**: `T_EOF, T_IDENTIFIER, T_NUMBER, T_STRING, T_BLOCKTEXT, T_DIRECTIVE, T_ERROR, T_INVALID` (plus your custom terminal IDs).

### Invariants

* Every call to `nextSymbol()` either emits exactly one token or `EOF`.
* `skipTrivia()` removes **whitespace and comments**; strings/block‑text are real tokens.
* Operators/keywords obey **longest‑match** at the current cursor.

---

## Tokenization pipeline (control flow)

1. **Skip trivia:** consume spaces, tabs, newlines, and any configured comments. Popping of exhausted sources happens here.
2. **Directives:** recognize and process `#include` at token boundaries.

   * On success: push the new source and **do not** emit a token (a sentinel forces a rescan from the new file).
   * On failure: emit an `Error` token with a precise reason (not found + tried paths, or cycle detected).
   * A directive whose name the lexer's owner registered with `captureDirective` is not a token either: its whole line is kept, as written, in `capturedDirectives()` for the owner, and the scan continues. The grammar parser registers `lexer`, so a grammar's `#lexer` lines never reach its rules. Any other `#<name>` is a `Directive` token.
3. **Delimited tokens:** scan strings (`'…'`, `"…"`) and block‑text (`{…}`, `<…>`, `/*…*/`, etc.).
4. **Terminals:** match operators/punctuators **longest‑first**.
5. **Identifiers / Keywords:** scan identifier; reclassify as keyword if present in the keyword table (following the case rule).
6. **Numbers:** minimal decimal/float with optional exponent.
7. **Fallback:** emit `Error` for unknown characters and advance.

This loop is deterministic and non‑recursive; it prevents duplicate tokens and hard‑to‑reproduce states.

---

## Terminals & keywords

* **Terminals**: textual symbols like `===`, `==`, `=`, `>=`, `>`, `<>`, braces, commas, etc. Sorted by length desc; the first match wins.
* **Keywords**: textual terminals flagged with `isKeyword=true`. They are recognized in the identifier path using a prebuilt keyword map; case sensitivity is controlled by `LexerSpec::identifiersCaseSensitive` and per‑terminal `caseSensitive`.

**Tip:** keep all ambiguous operators in the terminal set (e.g., both `==` and `=`), and let longest‑match guarantee correctness.

---

## Delimiters: strings, comments, blocks

* **Strings**: usually `"…"` and `'…'`. Options: `allowEscapes`, `includeDelims`, `singleLine` (a line end before the closer is an error at the opener, not a newline in the literal).
* **Block text**: arbitrary open/close pairs (e.g., `{…}`, `<…>`, `/*…*/`). Options: `allowNesting`, `includeDelims`.
* **Comments**: configured as delimiters with `isComment=true`. They are consumed by trivia logic and **do not** produce tokens when `skipCommentsToWhitespace=true`.
* **Line comments**: set `open="//"`, `close="\n"`. The lexer treats the end‑of‑line as a logical closer; it doesn’t need to exist in the actual line buffer.

**Precedence:** When a delimiter opener is at the cursor, it takes precedence over terminals at that position. Be mindful if you define `<…>` blocks—they will preempt the `<` terminal at the same location.

---

## Includes & cycle detection

* Directive syntax: `#include "file"` or `#include <file>`.
* Search order: current file’s directory → `includePaths` (in order).
* On success: the included file is **pushed** onto the `SourceStack`; the lexer immediately continues from it.
* On failure: an `Error` token is emitted with a message that either:

  * lists all tried paths (not found), or
  * reports **cycle detected** and the offending path.
* **Cycle detection:** the candidate path is canonicalized and compared against all **currently open** sources from `SourceStack::filenames()`; a match terminates the attempt immediately with a cycle error. Duplicate includes are allowed when not on the active stack.

---

## SourceStack model

* Maintains a stack of **contexts** (files or in‑memory strings).
* Buffers input **line‑by‑line** and exposes a **logical `\n`** at end of each line.
* Provides current filename/id/line/column and the full current line string for diagnostics.
* Pops contexts when they hit true EOF; trivia handling collapses finished sources so `EOF` is emitted cleanly.

---

## Error handling

* Errors are reported by **emitting a token** with `kind=Error` and a descriptive `lexeme`.
* Common cases:

  * Unknown/unterminated delimiter (`"…`, `/*…`)
  * Unknown directive or malformed `#include`
  * Include not found (with tried paths)
  * Include cycle detected
  * Unexpected character
* After an error token, the lexer advances so scanning can continue unless at global EOF.

---

## Performance & scalability

* **Terminals/keywords**: currently a sorted vector; longest‑match is a linear scan at each position. For large sets, migrate to a **trie** for O(length) matching.
* **Allocations**: identifiers/strings/block‑text allocate `lexeme` strings. If needed, move to **slice‑based** lexemes (pointer+length into a ring buffer) to reduce allocations.
* **Numbers**: a simple FSM; for richer numerics (digit separators), add a lightweight **mark/restore** in `SourceStack`.

---

## Extensibility hooks

* **Directives**: current implementation supports `#include`, and captures any directive the owner registered (`#lexer` in grammars). The same pattern can be extended (e.g., `#needs`) either as a real directive or by emitting `Directive` tokens for the parser.
* **Policies**: optional knobs (include‑once, max include depth, include stack traces) can be added without breaking the API.
* **Unicode**: upgrade identifier classes to Unicode (XID\_Start/Continue) and string escapes as future work.

---

## Parser‑facing guarantees

* Stable token stream: `nextSymbol()` produces exactly one token or `EOF`.
* Keywords are pre‑classified; the parser can switch on `TokenId` directly.
* Locations are precise (file/line/column) and `currentLineStr()` is suitable for caret diagnostics.
* `peek()` gives one token lookahead; add buffering in the parser if you need more.

---

## Testing guidance

* Write golden tests: (input text, spec) → sequence of `(file,line,col,kind,id,lexeme)`.
* Cover edge cases: `//` at end of file, nested `/*…*/`, `#include` after a comment, failed include with paths, include cycles, EOF after whitespace.

---

## Known limitations (as shipped)

* Terminal/keyword matching is linear in the number of terminals.
* Identifiers are ASCII: a letter or `_`, then letters, digits or `_`.
* No zero‑copy lexeme slices yet.
