<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Token Printing API Reference

## Headers

* `#include <buchar/lexer/token_names.hpp>` — name lookup cache
* `#include <buchar/lexer/token_print.hpp>` — kind naming & pretty printer

**Namespaces**
All symbols are under `namespace buchar::lex`.

---

## `TokenNameIndex`

**Purpose:** O(1) mapping from `TokenId` → spec‑defined `name` (terminals & delimiters).

```cpp
class TokenNameIndex {
public:
  explicit TokenNameIndex(const LexerSpec& spec);
  std::string_view get(TokenId id, TokenKind kind) const noexcept; // empty if unknown
};
```

### Notes

* Builds an internal `unordered_map<TokenId, string_view>` over `spec.terminals` and `spec.delimiters`.
* Lifetime: the `LexerSpec` instance must outlive the `TokenNameIndex` (string\_view ownership).
* EOF: `get(..., TokenKind::EndOfFile)` is handled in `token_id_name` (see below) rather than here.

---

## `token_kind_name`

**Header:** `token_print.hpp`

```cpp
std::string_view token_kind_name(TokenKind kind) noexcept;
```

Returns stable literals such as `"Terminal"`, `"Identifier"`, `"Number"`, `"EOF"`, etc.

---

## `token_id_name`

**Header:** `token_print.hpp`

```cpp
std::string_view token_id_name(const TokenNameIndex& names,
                               TokenId id,
                               TokenKind kind) noexcept;
```

* EOF returns `"TK_EOF"`.
* Otherwise returns the spec name or an empty view if unknown.

---

## `print_token`

**Header:** `token_print.hpp`

```cpp
void print_token(const Token& t,
                 const TokenNameIndex& names,
                 std::ostream& os = std::cout);
```

### Output format

```txt
<file>:<line>:<col>  <Kind>  id=<numeric> (SPEC_NAME)  lexeme="escaped text"
```

* `Kind` is from `token_kind_name`.
* `SPEC_NAME` comes from `token_id_name`. If empty, the `(SPEC_NAME)` part is omitted.
* Lexeme is shown if non‑empty. Special characters are escaped: `\\`, `\"`, `\n`, `\r`, `\t`.

**Complexity**
Amortized O(1) per token (single cache lookup + simple printing).

---

## Minimal example

```cpp
LexerSpec spec = /* makeSyntaxSpec() or similar */;
TokenNameIndex names(spec);
LexerEngine eng(spec); eng.setFileName("input.txt");
for(;;){
  eng.nextSymbol();
  const auto& t = eng.current();
  print_token(t, names);
  if (t.kind == TokenKind::EndOfFile) break;
}
```

---

## Common errors

* **Link error for `print_token`:** make sure `src/compiler/frontend/lexer/token_print.cpp` is compiled into the lexer target.
* **Empty names:** verify `TerminalDef.name` / `DelimiterDef.name` and that token IDs match those produced by the engine.
* **Dangling references:** do not destroy the `LexerSpec` while a `TokenNameIndex` referencing it is still in use.

---

## Related docs

* How‑to: [`../../howto/token_naming_and_printing.md`](../../howto/token_naming_and_printing.md)
* CLI: [`../../cli/lex.md`](../../cli/lex.md)
* INI schema: [`../development/ini_api.md`](../development/ini_api.md)
