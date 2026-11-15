<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# LexerEngine Configuration Reference

> Namespace: `bucle::lex`

This page describes the configuration structures used to build a lexer instance.

---

## `struct TerminalDef`

Defines an operator/punctuator or a textual keyword.

```cpp
struct TerminalDef {
  std::string spelling;     // e.g., "==", "<>", "mod", "div"
  std::string name;         // e.g., "TK_EQ", "TK_NEQ<>", "TK_MOD", "TK_DIV"
  TokenId     id;           // your numeric ID for this terminal
  bool        caseSensitive = true; // affects textual terminals/keywords
  bool        isKeyword     = false; // if true, recognized via identifier path
};
```

### Notes

* Terminals are matched **longest‑first** at the current cursor. Provide all overlapping variants (e.g., `===`, `==`, `=`).
* Keywords are just textual terminals with `isKeyword=true`. They are reclassified from identifiers using a prebuilt keyword map.
* Case behavior is determined by both `TerminalDef::caseSensitive` and `LexerSpec::identifiersCaseSensitive` (for the identifier scanning path).

---

## `struct DelimiterDef`

Defines delimited regions: strings, comments, or block text.

```cpp
struct DelimiterDef {
  std::string open;           // opener, e.g., "\"", "'", "/*", "{"
  std::string close;          // closer, e.g., "\"", "'", "*/", "}"
  std::string name;           // closer, e.g., "TK_TEXT", "TK_LINECOMMENT", "TK_BLOCKCOMMENT"
  TokenId     id = T_STRING;  // token id to emit (T_STRING or T_BLOCKTEXT typical)
  bool        allowNesting  = false;   // enable nested open/close pairs
  bool        allowEscapes  = false;   // treats '\\x' as a single escaped char in strings
  bool        includeDelims = false;   // include open/close in the emitted lexeme
  bool        isComment     = false;   // if true and skipCommentsToWhitespace, it is trivia
  bool        singleLine    = false;   // a line end before the closer is an error at the opener
};
```

### Special cases

* **Line comments**: set `open = "//"`, `close = "\n"`. The lexer recognizes a logical newline at EOL even when not present in the line buffer.
* **Precedence**: If a delimiter opener is at the cursor, it is tried before terminals. Defining `<…>` will preempt `<`.

---

## `struct LexerSpec`

Holds the complete configuration for a lexer instance.

```cpp
struct LexerSpec {
  std::vector<TerminalDef>  terminals;     // operators & keywords
  std::vector<DelimiterDef> delimiters;    // strings/comments/blocks
  std::vector<std::string>  includePaths;  // searched after current file's dir

  bool identifiersCaseSensitive = true;    // identifier scan behavior
  bool skipCommentsToWhitespace = true;    // consume comments as trivia
  bool handleDirectives = true;            // enable #include
};
```

### Include resolution

* Search order: (1) current file’s directory, then (2) `includePaths` in order.
* On success: included file is pushed on the source stack; no token is emitted (rescan begins in the new file).
* On failure: an `Error` token is emitted with a detailed message.
* **Cycle detection**: active‑stack cycles (A→…→A) are detected by comparing the canonical path of the candidate against all open sources. Duplicates later are allowed.

### Keyword table construction

* At `LexerEngine` construction (or `resetSpec`), a keyword map is built from `terminals` where `isKeyword=true`.

#### Terminal ordering

* You can insert terminals in any order. The engine sorts them by `spelling.size()` descending to implement longest‑match.

---

## Examples

### Operators and keywords

```cpp
LexerSpec s;

auto op = [&](const char* s, const char* name, TokenId id){ 
  TerminalDef t; 
  t.spelling=s; t.id=id; t.name=name; t.isKeyword=false; 
  spec.terminals.push_back(t); 
};

// Operators
op("===", "TK_EQEQEQ", 1001);
op("==",  "TK_EQEQ",  1002);
op("=",   "TK_EQ",   1003);
op(">=",  "TK_GTE",  1004);
op(">",   "TK_GT",   1005);
op("<>",  "TK_NE",   1006);
op("<",   "TK_LT",   1007);
op("+",   "TK_PLUS", 1008);
op("-",   "TK_MINUS", 1009);
op("*",   "TK_STAR", 1010);
op("/",   "TK_SLASH", 1011);
op("(",   "TK_LPAREN", 1012);
op(")",   "TK_RPAREN", 1013);
op("{",   "TK_LBRACE", 1014);
op("}",   "TK_RBRACE", 1015);
op(";",   "TK_SEMI", 1016);
op(",",   "TK_COMMA", 1017);
op("?",   "TK_QMARK", 1018);
op(":",   "TK_COLON", 1019);
op("^",   "TK_CARET", 1020);
op(".",   "TK_DOT", 1021);

// Keywords (case-insensitive)
auto kw = [&](std::string s, std::string name, TokenId id){
  TerminalDef t; 
  t.spelling = std::move(s); t.id = id; t.name = std::move(name); t.isKeyword = true; t.caseSensitive = false; 
  spec.terminals.push_back(std::move(t));
};

// Keywords
kw("mod",   "TK_MOD", 2001);
kw("div",   "TK_DIV", 2002);
kw("model", "TK_MODEL", 2003);
kw("end",   "TK_END", 2004);
kw("needs", "TK_NEEDS", 2005);
```

### Strings and comments

```cpp
// Strings
s.delimiters.push_back({"\"", "\"", "TK_STRING", TK_STRING, /*nest*/false, /*esc*/true});
s.delimiters.push_back({'\'',  '\'',  "TK_STRING", TK_STRING, false, true});

// Block comment /* ... */ (not nested)
s.delimiters.push_back({"/*", "*/", "TK_BLOCKCOMMENT", TK_INVALID, /*nest*/true, /*esc*/false, /*incl*/false, /*isComment*/true});

// Line comment // ... \n
s.delimiters.push_back({"//", "\n", "TK_LINECOMMENT", TK_INVALID, false, false, false, true});
```

### Includes

```cpp
s.includePaths = {"./include", "./lib"};
s.handleDirectives = true;
```

### Case behavior for identifiers

```cpp
s.identifiersCaseSensitive = false; // identifiers and keywords are matched case-insensitively
```

---

## Gotchas & tips

* If you enable `<…>` as a delimiter, it **will** take precedence over the `<` terminal at the same position. Only enable when intended.
* To treat words like `mod`/`div` as operators, add them as terminals with `isKeyword=true` and give them IDs in your operator range.
* When `allowNesting=false` for `/*…*/`, an inner `*/` closes the outer comment; remaining chars become normal tokens.
* If you need leading‑dot numbers (e.g., `.5`), extend the number FSM and consider a small mark/restore in the source stack.
