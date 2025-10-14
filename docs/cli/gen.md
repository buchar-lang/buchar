# `buchardk gen lexer` — Generate C++ LexerSpec (and enum) from a grammar

Generate a C++ factory and `enum` for the **CodeParser’s** lexer directly from your grammar.
This command parses the grammar, collects terminal symbols, validates them, and emits a `.cpp` (and optional `.hpp`) that reconstructs a `buchar::lex::LexerSpec`. It can also export the spec as an **INI** for round-trip testing.

---

## Usage

```bat
buchardk gen lexer --grammar <file> [options]
```

Like other `buchardk` subcommands, unknown positionals are treated as the primary input when reasonable.
So this also works (with cxxopts ≥ 3):

```bat
buchardk gen lexer <file> [options]
```

---

## Options

| Option               | Alias |                Value | Default                           | Description                                                                                                                                |
| -------------------- | ----- | -------------------: | :-------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------ |
| `--grammar`          |       |             `<path>` | (required)                        | Path to the main `.syn` grammar file.                                                                                                      |
| `--include`          | `-I`  | `<dir>` (repeatable) |                                   | Add an include search directory for grammar `#include "..."`.                                                                              |
| `--out-cpp`          |       |             `<path>` | `out/generated/lexer/lexspec.cpp` | Output C++ implementation file.                                                                                                            |
| `--out-hpp`          |       |             `<path>` | *(empty)*                         | Also emit a header with include guards. If empty, no header is generated.                                                                  |
| `--export-ini`       |       |             `<path>` | *(empty)*                         | Additionally export the effective LexerSpec to an INI file.                                                                                |
| `--ns`               |       |    `<c++ namespace>` | `buchar::cppgen::lexspec`         | Namespace for the generated factory + enum.                                                                                                |
| `--func`             |       |           `<symbol>` | `makeCodeLexerSpec`               | Factory function name returning `buchar::lex::LexerSpec`.                                                                                  |
| `--header-guard`     |       |            `<MACRO>` | `BUCHAR_CPPGEN_LEXSPEC_HPP`       | Include guard used in the generated header.                                                                                                |
| `--enum-prefix`      |       |             `<text>` | `TK_`                             | Prefix for generated enum constants (e.g., `TK_PLUS`). Also used as the token-name prefix recorded in the terminal catalog during parsing. |
| `--ids-base`         |       |              `<int>` | `1000`                            | First auto-assigned token ID. Explicit IDs in grammar (if any) are respected and validated.                                                |
| `--ident-case`       |       |           `0` or `1` | `1`                               | Sets `identifiersCaseSensitive` in the generated `LexerSpec`.                                                                              |
| `--emit-banner`      |       |           `0` or `1` | `1`                               | Controls the provenance banner comment at the top of the `.cpp`.                                                                           |
| `--validate-only`    |       |               (flag) | `false`                           | Parse + validate only; do not write files.                                                                                                 |
| `--fail-on-warnings` |       |               (flag) | `false`                           | Treat **warnings** as fatal. (See *Validation & Warnings*.)                                                                                |
| `--stdout`           |       |               (flag) | `false`                           | Write generated `.cpp` to **stdout** (header is skipped). Useful for piping to files or quick inspection.                                  |
| `--help`             | `-h`  |                      |                                   | Show help for this subcommand.                                                                                                             |

---

## What it does (step by step)

1. **Parse the grammar** with `SyntaxParser`, which records each `'terminal'` it encounters into a **TerminalCatalog**.

   * *Only terminals* are captured here; delimiters for the CodeParser are independent.
   * Include paths from `-I/--include` are respected for `#include "..."` in grammar files.

2. **Validate** the collected terminals:

   * **Errors**: empty spelling, duplicate explicit IDs.
   * **Emitter pre-check**: potential enum name collisions are surfaced during codegen (see below).
   * **Warnings** (optional rules — see *Validation & Warnings*): suspicious duplicates, Unicode, whitespace, etc.

3. **Build the LexerSpec** deterministically from the catalog:

   * `identifiersCaseSensitive` from `--ident-case` (default `true`).
   * `skipCommentsToWhitespace = true`, `handleDirectives = false`.
   * Token IDs assigned from `--ids-base` unless explicitly set.

4. **Emit code**:

   * `.cpp` (and optional `.hpp`) that defines:

     * `namespace`: `--ns` (default `buchar::cppgen::lexspec`)
     * `factory`: `--func` (default `makeCodeLexerSpec`)
     * `enum` constants with `--enum-prefix` (default `TK_`)
     * header guard: `--header-guard`
   * The output is **deterministic** (stable ordering/formatting) for clean diffs.

5. *(Optional)* **Export INI**: serialize the effective spec to an INI file for round-trip testing.

---

## Output layout

* **Dev/experimental:** write generated artifacts under your working tree, typically:

  * `out/generated/lexer/lexspec.cpp`
  * `out/generated/lexer/lexspec.hpp` (if requested)
* **Shipped (snapshots):** when you decide to vendor generated code, move it under:

  * `src/generated/**` and/or `include/buchar/generated/**`

> This matches the project’s “Generated vs dev outputs” policy.

---

## Enum names & token names

* The **enum** constants use the `--enum-prefix` (default `TK_`), applied to a safe canonical base derived from spelling (`'+'` → `PLUS`, `'->'` → `MINUS_GT`, `'begin'` → `BEGIN`, etc.).
* The **TerminalCatalog** also uses this prefix when recording token display names (so the names you see in the spec align with the enum).

> If two different spellings canonicalize to the same base (e.g., `'+'` and `'plus'` → `PLUS`), codegen will **error** with an enum name collision. See *Troubleshooting*.

---

## Return codes

* `0` — success
* `1` — grammar or file error (parse failure, missing file, bad include)
* `2` — validation error (empty spelling, duplicate explicit IDs, warnings when `--fail-on-warnings`, etc.)
* `3` — codegen or I/O error (unable to write files, enum-name collision during emission, etc.)

---

## Examples

### Basic: generate `.cpp` with defaults

```bash
buchardk gen lexer --grammar syntax/lang.syn \
  --out-cpp out/generated/lexer/lexspec.cpp
```

### Emit header too + customize namespace/function/guard

```bash
buchardk gen lexer --grammar syntax/lang.syn \
  --out-cpp out/generated/lexer/lexspec.cpp \
  --out-hpp out/generated/lexer/lexspec.hpp \
  --ns buchar::cppgen::lexspec \
  --func makeCodeLexerSpec \
  --header-guard BUCHAR_CPPGEN_LEXSPEC_HPP
```

### Change enum prefix and identifiers case behavior

```bash
buchardk gen lexer --grammar syntax/lang.syn \
  --out-cpp out/generated/lexer/lexspec.cpp \
  --enum-prefix TOK_ \
  --ids-base 2000 \
  --ident-case 0
```

### Also export an INI snapshot

```bash
buchardk gen lexer --grammar syntax/lang.syn \
  --out-cpp out/generated/lexer/lexspec.cpp \
  --export-ini out/generated/lexer/lexspec.ini
```

### Print the `.cpp` to stdout (no header)

```bash
buchardk gen lexer syntax/lang.syn --stdout > out/generated/lexer/lexspec.cpp
```

### Validate only (don’t write files)

```bash
buchardk gen lexer --grammar syntax/lang.syn --validate-only
```

---

## Validation & Warnings

The validator currently enforces:

* **Errors**

  * Empty terminal spelling
  * Duplicate explicit Token IDs
* **Emitter errors**

  * **Enum name collisions** (e.g., `'+'` and `'plus'` both map to `PLUS` with the same prefix)

You can optionally enable **warnings** to be promoted to errors with `--fail-on-warnings`. Typical warning ideas you may enable in your build:

* **Case-variant duplicates**: `'print'` vs `'PRINT'`
* **Canonical-base duplicates**: `'+'` vs `'plus'`
* **Leading/trailing whitespace**: `'BEGIN '` or `' END'`
* **Non-ASCII/confusables**: Unicode minus `U+2212` vs `'-'`
* **Non-breaking spaces**: `U+00A0` within tokens
* **Spaced operators**: `' - > '` vs `'->'`

> Depending on your build, some of these may already appear as emitter errors (name collisions). Using warnings helps surface issues earlier, before writing files.

---

## Determinism & diffs

* Terminals are recorded in **first-seen order** during parsing; IDs are assigned in ascending order from `--ids-base`.
* Emitted sources are stable across runs given the same inputs and options, producing **diff-friendly** code and INI.

---

## Grammar expectations (quick refresher)

* **Terminals** are single-quoted: `'+'`, `'begin'`, `'->'`
* **Nonterminals** are angle-bracketed: `<Expr>`
* **Optionals** use `[ ... ]`
* **Alternation** uses `,`
* **Rules** end with `;`
* **Code blocks**: `{ ... }`
* Placeholders seen by the parser: `#` (number), `$` (identifier)
* Grammar may `#include "..."`; use `-I/--include` to add search paths.

*Adjust if your local syntax differs; this reflects the parser’s current tokens.

---

## Troubleshooting

**“Enum name collision … between spellings ‘X’ and ‘Y’”**
Two terminals canonicalize to the same name with your chosen `--enum-prefix`.
→ Rename one spelling, change the naming policy, or pick a different `--enum-prefix`.

**“Duplicate explicit TokenId …”**
Two terminals were given the same explicit ID in grammar.
→ Make IDs unique, or remove one to let the generator assign IDs.

**“Failed to parse grammar …”**
Bad path or syntax.
→ Check `--grammar` and `-I` paths; make sure includes resolve.

**“Cannot open output …”**
Directory missing or permission issue.
→ Create the parent directory, or adjust `--out-*` paths.

**Linking errors (developers building the tool itself):**

* Ensure the command is compiled into the CLI (`make_gen_command()` object is in the `buchar` target).
* Ensure `terminal_catalog.cpp`, `catalog_to_lexerspec.cpp`, and `lexerspec_export.cpp` are part of **`syntax`** (or an extra lib that is linked into all tools using the parser).
* Link the emitter library into `buchar` (e.g., `buchar_cppgen_lexspec`).

---

## Notes

* Generated headers use **include guards** (`#ifndef`/`#define`) as requested; no `#pragma once`.
* The CodeParser’s delimiters are **not** inferred from the grammar; they remain defined independently.
* The generator sets `skipCommentsToWhitespace = true` and `handleDirectives = false` in the emitted spec.

---

## See also

* `buchardk lex` — run the lexer (syntax / generated / ini) over inputs
* INI: `readLexerSpecsIni`, `writeLexerSpecsIni`, DTO adapters
* Token naming utilities & `TokenNameIndex` (printer and caches)

---

*Last updated: this doc matches the current `gen lexer` implementation that wires `SyntaxParser` → `TerminalCatalog` → `LexerSpec` → C++/INI, honors `--enum-prefix` for both enum and token names, and uses deterministic emission.*
