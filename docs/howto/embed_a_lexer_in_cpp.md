<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# How to Embed `LexerEngine` in a C++ Program

This guide shows a minimal integration of the Buchar lexer into a C++17 application and highlights common options and pitfalls.

> Namespace: `buchar::lex`

---

## 1) Add headers and create a spec

```cpp
#include "source/core/lexer/lexer_engine.hpp"
#include "source/core/lexer/lexer_config.hpp"

using namespace buchar::lex;

static LexerSpec makeSpec() {
  LexerSpec specs;
  specs.identifiersCaseSensitive = true;
  specs.skipCommentsToWhitespace = true;
  specs.handleDirectives = true; // enable #include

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

  // Strings
  specs.delimiters.push_back({"\"", "\"", "TK_STRING", TK_STRING, /*nest*/false, /*esc*/true});
  specs.delimiters.push_back({'\'',  '\'',  "TK_STRING", TK_STRING, false, true});

  // Block comment /* ... */ (not nested)
  specs.delimiters.push_back({"/*", "*/", "TK_BLOCKCOMMENT", TK_INVALID, /*nest*/true, /*esc*/false, /*incl*/false, /*isComment*/true});

  // Line comment // ... \n
  specs.delimiters.push_back({"//", "\n", "TK_LINECOMMENT", TK_INVALID, false, false, false, true});

  // Includes
  specs.includePaths = {"."};
  return specs;
}
```

---

## 2) Initialize the engine and a source

```cpp
int main() {
  LexerEngine L(makeSpec());
  L.addIncludePath("./include");

  // Option A: tokenize a file
  if (!L.setFileName("main.bch")) {
    std::cerr << "Cannot open file\n"; return 1;
  }

  // Option B: tokenize a string buffer
  // L.setString("<demo>", "model X { text = \"hello\"; }\n");

  // Consume tokens
  for (;;) {
    L.nextSymbol();
    const Token& t = L.current();
    if (t.kind == TokenKind::EndOfFile) break;

    std::cout << t.loc.line << ':' << t.loc.column
              << "  id=" << t.id << " kind=" << (int)t.kind
              << " lexeme=\"" << t.lexeme << "\"\n";

    if (t.kind == TokenKind::Error) {
      // handle/record error and continue
    }
  }
}
```

---

## 3) Parsing tips

* Call `nextSymbol()` exactly once per token consumed; `current()` returns the token.
* Use `peek()` for 1-token lookahead. If you need more, add buffering in your parser.
* Switch on `TokenId` for grammar decisions. Keywords arrive pre‑classified (no need to re‑check identifier text).
* Use `currentLineStr()` and `loc` to build caret diagnostics.

---

## 4) Handling `#include`

* The lexer handles `#include` at token boundaries.
* On success: the included file is pushed and **no token** is emitted; scanning immediately continues from the new file.
* On failure: an `Error` token is emitted with a precise message (cycle or not found with tried paths).
* Add search directories via `addIncludePath()`.

---

## 5) Common pitfalls

* Defining `<…>` as a delimiter will preempt the `<` terminal. Only enable if you really want angle‑bracket blocks.
* If you set `identifiersCaseSensitive=false`, remember to also control per‑keyword `caseSensitive` where needed.
* `/* … */` with `allowNesting=false` closes at the first `*/`. Inner `/*` contents are **not** treated as comments.
* Leading‑dot numbers (e.g., `.5`) are not recognized in the base FSM; extend it if your syntax needs them.

---

## 6) Tiny CMake example

```cmake
add_executable(demo main.cpp)
target_compile_features(demo PUBLIC cxx_std_17)
# If your headers live under ${PROJECT_SOURCE_DIR}
target_include_directories(demo PUBLIC ${PROJECT_SOURCE_DIR})
```

---

## 7) Troubleshooting

* **Duplicate tokens around `#include`:** ensure `nextSymbol()` uses a loop and that successful includes set a sentinel (no token produced) so the loop rescan starts from the new file.
* **`//` not closing:** the line‑comment delimiter must use `close="\n"`; the lexer special‑cases logical newline as a closer.
* **Unexpected char at EOF:** verify your `skipHorizontalSpace()` pops exhausted sources; `EOF` should be emitted cleanly.
