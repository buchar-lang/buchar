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
  LexerSpec s;
  s.identifiersCaseSensitive = true;
  s.skipCommentsToWhitespace = true;
  s.handleDirectives = true; // enable #include

  // Operators
  s.terminals.push_back({"===", 1003});
  s.terminals.push_back({"==",  1002});
  s.terminals.push_back({"=",   1001});
  s.terminals.push_back({">=",  1005});
  s.terminals.push_back({">",   1004});
  s.terminals.push_back({"(",   1012});
  s.terminals.push_back({")",   1013});

  // Keywords (case-insensitive example)
  s.terminals.push_back({"model", 2003, /*caseSensitive=*/false, /*isKeyword=*/true});
  s.terminals.push_back({"end",   2004, false, true});

  // Strings and comments
  s.delimiters.push_back({"\"", "\"", T_STRING, /*nest*/false, /*esc*/true});
  s.delimiters.push_back({'\'',  '\'',  T_STRING, false, true});
  s.delimiters.push_back({"/*", "*/", T_BLOCKTEXT, false, false, false, /*isComment*/true});
  s.delimiters.push_back({"//", "\n", T_BLOCKTEXT, false, false, false, true});

  // Includes
  s.includePaths = {"."};
  return s;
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
