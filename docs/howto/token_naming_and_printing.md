<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# How‑to: Token Naming & Printing

**Goal:** print meaningful token dumps using spec‑defined names and a fast cache.

## Prereqs

* `TokenNameIndex` from `buchar/lexer/token_names.hpp`
* `print_token()` from `buchar/lexer/token_print.hpp`
* A `LexerSpec` (syntax, generated, or INI‑loaded)

## Quickstart

```cpp
#include <buchar/lexer/lexer_engine.hpp>
#include <buchar/lexer/token_names.hpp>
#include <buchar/lexer/token_print.hpp>

buchar::lex::LexerSpec spec = /* e.g. makeSyntaxSpec() */;
buchar::lex::LexerEngine engine(spec);
buchar::lex::TokenNameIndex names(spec); // build once

engine.setFileName("input.txt");
for(;;){
  engine.nextSymbol();
  const auto& tok = engine.current();
  buchar::lex::print_token(tok, names);   // prints location, kind, id, spec name, lexeme
  if (tok.kind == buchar::lex::TokenKind::EndOfFile) break;
}
```

## What gets printed

```txt
file:line:col  <Kind>  id=<numeric> (SPEC_NAME)  lexeme="escaped text"
```

* `<Kind>` is from `token_kind_name(kind)` (e.g., `Identifier`, `Number`, `EOF`).
* `SPEC_NAME` is `TerminalDef.name`/`DelimiterDef.name` resolved by `TokenNameIndex`.
* Lexeme is shown when non‑empty; quotes and control chars are escaped.

## Using the name cache correctly

* **Lifetime:** Build `TokenNameIndex` from a `LexerSpec` that outlives the cache. The cache stores `string_view`s into the spec.
* **Performance:** Construct once per spec; lookups are O(1).

## Customizing output

* **No lexeme:** Write your own printer using `token_kind_name` + `token_id_name`.
* **Different stream:** `print_token(tok, names, myStream);`
* **Unknown names:** `token_id_name(...)` returns empty view if not found. Provide a fallback like `"UNKNOWN"` if you print manually.

## Examples

### A quiet printer (kind + name only)

```cpp
auto nm = buchar::lex::token_id_name(names, tok.id, tok.kind);
std::cout << buchar::lex::token_kind_name(tok.kind)
          << " (" << (nm.empty()?"UNKNOWN":nm) << ")\n";
```

### Integrating in CLI command

```cpp
buchar::lex::TokenNameIndex names(spec);
while(true){
  engine.nextSymbol();
  const auto& t = engine.current();
  buchar::lex::print_token(t, names);
  if (t.kind == buchar::lex::TokenKind::EndOfFile) break;
}
```

## Troubleshooting

* **Undefined symbol `print_token`:** ensure `src/compiler/frontend/lexer/token_print.cpp` is compiled into the lexer library.
* **Empty names:** check your `TerminalDef.name`/`DelimiterDef.name`; verify IDs match the tokens produced by the engine.
* **EOF handling:** `token_id_name` returns `"TK_EOF"` for `TokenKind::EndOfFile`.

## See also

* Reference: [`../references/frontend/token_printing_api.md`](../references/frontend/token_printing_api.md)
* CLI usage: `docs/cli/lex.md`
