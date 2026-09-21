<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# LexerEngine API Reference

This page documents the **public surface** of the Buchar lexer. It focuses on stable types and methods you should consume from other modules (syntax, parser, tools).

> Namespace: `buchar::lex`

---

## Core types

### `enum class TokenKind`

`Terminal, Identifier, Keyword, Number, String, BlockText, Directive, EndOfFile, Error`

### `using TokenId = unsigned` (project‑defined)

Built‑in IDs (reserved):

* `T_INVALID` — sentinel used internally (not a real token)
* `T_EOF`
* `T_NEWLINE` (if exposed by your build; typically not emitted)
* `T_ERROR`
* `T_IDENTIFIER`
* `T_NUMBER`
* `T_STRING`
* `T_BLOCKTEXT`
* `T_DIRECTIVE`

### `struct SourceLocation`

```cpp
struct SourceLocation {
  unsigned fileId;  // numeric ID of the current source
  unsigned line;    // 1-based
  unsigned column;  // 1-based; points to the first char of the token
};
```

### `struct Token`

```cpp
struct Token {
  TokenId id;            // numeric ID (built-in or user-defined)
  TokenKind kind;        // classification
  std::string lexeme;    // payload for identifiers, numbers, strings, blocks; empty for punctuators
  SourceLocation loc;    // file/line/column of the token start
};
```

---

## `class LexerEngine`

### Construction & input setup

```cpp
explicit LexerEngine(LexerSpec spec);

bool setFileName(const std::string& filename);
// Pushes a file as the current input. Returns false if the file cannot be opened.

void setString(const std::string& virtualName, std::string text);
// Pushes an in-memory buffer as a virtual file named `virtualName`.

void addIncludePath(std::string path);
// Appends a directory to the include search list used by #include.

void resetSpec(LexerSpec spec);
// Replaces the current configuration and rebuilds internal tables.
```

### Scanning

```cpp
void nextSymbol();
// Advances to the next token according to the pipeline: trivia → directives →
// delimited tokens → terminals → identifiers/keywords → numbers → fallback.
// Guarantees to emit exactly one token or EOF.

const Token& current() const;  // returns the current token
const Token& peek();           // one-token lookahead (buffered)

bool eof() const;              // convenience: current().kind == TokenKind::EndOfFile
```

### Compatibility getters (optional)

```cpp
unsigned int getSymbol() const;    // returns current().id
std::string  getSymbolStr() const; // returns current().lexeme
unsigned int currentLine() const;  // returns current().loc.line
unsigned int currentColumn() const;// returns current().loc.column
unsigned int currentFileName() const; // returns numeric file ID
std::string  currentLineStr() const;  // returns full current source line
```

---

## Behavioral notes (important)

* **Trivia**: whitespace and configured comments are skipped and never emitted as tokens when `skipCommentsToWhitespace=true`.
* **Delimited tokens**: strings and block‑text are **tokens**; they are not skipped.
* **Longest‑match**: terminals are matched longest‑first; ensure all ambiguous operators are present (e.g., both `==` and `=`).
* **Keywords**: textual terminals flagged as keywords are recognized during identifier scanning using a keyword map. Case behavior follows `LexerSpec::identifiersCaseSensitive` and per‑terminal `caseSensitive`.
* **Directives**: `#include` is handled in the lexer. On success the included file is pushed and **no token is emitted**; internally a sentinel (`T_INVALID`) is set so `nextSymbol()` loops and continues from the new file. On failure an `Error` token is emitted with details.
* **Include resolution**: search order is current file’s directory, then `includePaths` in order. Active‑stack cycles are detected (using canonical paths) and reported.
* **EOF semantics**: exhausted sources are popped during trivia skipping; when the stack is empty, a single `T_EOF` token terminates the stream.

---

## Error reporting

Errors are represented as tokens with `kind = TokenKind::Error`. The `lexeme` contains a human‑readable message. Common cases include:

* Unterminated string or block delimiter
* Unknown/malformed directive (`#include` without a filename)
* Include not found (lists tried paths)
* Include cycle detected (shows path)
* Unexpected character (shows the offending char)

After emitting an error, the lexer advances so scanning can continue unless at global EOF.

---

## Thread-safety & reentrancy

`LexerEngine` instances are not thread‑safe. Use separate instances per thread. Methods are reentrant only with respect to the instance; do not call `nextSymbol()` concurrently on the same object.

---

## Minimal usage pattern

```cpp
buchar::lex::LexerSpec spec = buildMySpec();
buchar::lex::LexerEngine L(spec);
L.addIncludePath("./include");
L.setFileName("main.bch");

for (;;) {
  L.nextSymbol();
  const auto& t = L.current();
  if (t.kind == buchar::lex::TokenKind::EndOfFile) break;
  // consume token ...
}
```
