<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# `bucle lex` – Lexer driver

Lex one or more source files using one of three modes: **syntax**, **dynamic**, or **hardcoded**.
It can also pretty-print the *effective* `LexerSpec` (summary, terminals, delimiters).

## Usage

```bash
bucle lex --mode {syntax|dynamic|hardcoded} [options] <files>...
```

## Options

* `--mode <value>` — choose the lexer mode (default: `syntax`)

  * `syntax` — use the built-in **syntax** lexer (`bucle::syntax::makeSyntaxSpec()`).
  * `dynamic` — compile the supplied `.bg` grammar, export terminals to a `LexerSpec`, then **apply manifest presets** (flags, include paths, delimiters).
  * `hardcoded` — use the generated, hardcoded lexer for the selected language via its registered provider.

* `--language <lang>` — language name (required for `--mode=hardcoded`; optional but recommended for `--mode=dynamic` to load manifest presets).

* `--syntax <file.bg>` — grammar file for `--mode=dynamic` (required in that mode).

* `-I, --include <dir>` — extra include directories (repeatable).

  * In `syntax`/`hardcoded`, they’re added to the engine’s search path.
  * In `dynamic`, they’re used while compiling the grammar **and** appended to the resulting `LexerSpec.includePaths`.

* `-L, --languages-dir <dir>` — root directory that contains language folders (each with a `manifest.json`). This decouples manifest lookup from the current working directory.

* `--print-specs` — print the effective `LexerSpec` (summary, terminals, delimiters) before lexing.

* `--reference-output` — print output in the form expected by the regression test harness.

* `--verbosity <0|1|2>` — verbosity for dynamic grammar compilation (default: `0`).

* `-h, --help` — show help.

## Behavior

* Builds a `LexerSpec` according to the chosen mode:

  * **syntax**
    Uses `bucle::syntax::makeSyntaxSpec()` directly. Any `-I` paths are appended to the engine.

  * **dynamic**

    1. Parses the `.bg` grammar with `SyntaxParser`, collecting terminals into a `TerminalCatalog`.
    2. Exports terminals into a `LexerSpec`.
    3. If `--language` is provided, loads that language’s `manifest.json` (searched under `--languages-dir` and other fallbacks) and applies **lexer spec presets** (see below).
    4. Appends any `-I` include paths after manifest ones.

  * **hardcoded**
    Calls the generated provider for the selected language via its registered factory.
    Appends any `-I` include paths.

* Constructs `LexerEngine`, pushes all `includePaths`, then tokenizes each input file until EOF.

* Each token is printed via `bucle::lex::print_token(...)` using a cached `TokenNameIndex` for human-readable names.

* With `--print-specs`, prints a tabled view of the spec (summary, terminals, delimiters) using the helpers in `bucle::lex::print` (`print_lexer_spec_all`).

## Manifest-driven code-lexer presets

When present, the **code lexer** presets come from the language’s `manifest.json` under:
`generator.lexer.spec`. This block is applied in both **dynamic** (at runtime) and **hardcoded** (baked into generated code) modes so their behavior matches.

### Example (as used by `buchar`)

```json
"spec": {
  "identifiersCaseSensitive": true,
  "skipCommentsToWhitespace": true,
  "handleDirectives": true,
  "includePaths": ["."],
  "delimiters": [
    { "id": "TK_STRING",     "name": "TK_STRING",       "open": "\"",  "close": "\"",  "allowEscapes": true,  "includeDelims": false, "singleLine": true },
    { "id": "TK_STRING",     "name": "TK_STRING",       "open": "'",   "close": "'",   "allowEscapes": true,  "includeDelims": false, "singleLine": true },
    { "id": "TK_BLOCKTEXT",  "name": "TK_BLOCKCOMMENT", "open": "/*",  "close": "*/",  "isComment": true,     "allowNesting": true  },
    { "id": "TK_BLOCKTEXT",  "name": "TK_LINECOMMENT",  "open": "//",  "close": "\\n", "isComment": true,     "includeDelims": false }
  ]
}
```

### Field reference

A key the object leaves out keeps the lexer engine's default, which the
entries below state.

* **`identifiersCaseSensitive`** *(bool, default `true`)*
  Affects **identifiers only** (not terminals/keywords).
  `true`: `Foo` ≠ `foo`.  `false`: `Foo` == `foo`.

* **`skipCommentsToWhitespace`** *(bool, default `true`)*
  If `true`, tokens produced by delimiters marked `isComment` are **skipped** as whitespace seams (line/column still advance). If `false`, comment bodies are emitted as `TK_BLOCKTEXT`.

* **`handleDirectives`** *(bool, default `true`)*
  Enables lexer-level directives (e.g., `#include`). Search order:

  1. `spec.includePaths` (from manifest and dynamic driver), then
  2. any `-I` paths from the CLI (appended last).

* **`includePaths`** *([string,...])*
  Initial include search roots for directive handling. CLI `-I` paths are appended **after** these.

* **`delimiters`** *([object,...])*
  Adds `DelimiterDef` entries. Each object supports:

  * `id` *(number or string)* — token id to emit. Prefer built-ins for portability:
    `TK_STRING`, `TK_CHARLIT`, `TK_BLOCKTEXT`, `TK_IDENTIFIER`, `TK_NUMBER`, `TK_EOF`, `TK_INVALID`.
    Any other name is refused, in every mode.
    Multiple delimiters may share the same `id` (e.g., `'...'` and `"..."` → `TK_STRING`).
  * `name` *(string)* — display/debug name for tables/prints.
  * `open`, `close` *(string)* — literal opener/closer. Use `"\\n"` to mean newline for line comments.
  * `isComment` *(bool, default `false`)* — marks this delimiter as a **comment**; dropped when `skipCommentsToWhitespace=true`.
  * `allowNesting` *(bool, default `false`)* — allow nested block delimiters (ignored for line comments).
  * `includeDelims` *(bool, default `false`)* — if `false`, token lexeme excludes the delimiters (handy for strings).
  * `allowEscapes` *(bool, default `false`)* — enable backslash escapes inside the delimited body (e.g., `\"`, `\\n`).
  * `singleLine` *(bool, default `false`)* — a line end before `close` is an error at the opener ("string literal is not closed on its line"), so a missing quote is reported where it is missing rather than at the next quote below.

**Ordering tip:** For ambiguous starters (e.g., `/` vs `/*`), list the **longer** opener first.

### How presets are applied per mode

* **Dynamic:** Grammar → `TerminalCatalog` → `LexerSpec.terminals`, then manifest **overlays** the flags, `includePaths`, and `delimiters`. CLI `-I` paths are appended last.
* **Hardcoded:** The generator reads the same manifest and emits a factory with the same flags/paths/delimiters so tokenization matches dynamic mode.

Both modes read the block through one function, `lexer_presets_from_spec`, so a
key cannot mean one thing to the generator and another to the dynamic driver.
The generator also refuses a `generator.lexer.identifiersCaseSensitive` that
disagrees with the one in `spec`.

## Exit codes

* `0` — success
* `1` — missing inputs or an input file could not be opened
* `2` — usage/option errors (e.g., unknown mode, missing required options, unknown language)
* `3` — dynamic grammar compilation failed

## Examples

```bash
# Built-in SYNTAX lexer on a syntax file
bucle lex --mode syntax \
  -I languages/buchar/grammar/modules \
  languages/buchar/grammar/buchar.bg

# Dynamic lexer from grammar, applying manifest presets for 'buchar'
bucle lex --mode dynamic --language buchar \
  --syntax languages/buchar/grammar/buchar.bg \
  -L /path/to/languages-root \
  -I languages/buchar/grammar/modules \
  examples/arith/buchar_pass.002.buchar

# Hardcoded (generated) lexer for 'buchar'
bucle lex --mode hardcoded --language buchar \
  -I include \
  examples/arith/buchar_pass.002.buchar

# Inspect the effective specs before lexing
bucle lex --mode dynamic --language buchar \
  --syntax languages/buchar/grammar/buchar.bg \
  --print-specs \
  examples/arith/buchar_pass.002.buchar
```

## Implementation notes

* Mode selection & orchestration live in `src/tools/bucle/commands/lex_command.cpp`.
* Dynamic mode builds terminals via `TerminalCatalog` and `SyntaxParser`, then applies manifest-driven presets before lexing.
* Hardcoded mode uses the generated provider’s `make_lexer_spec()` (per language).
* Spec printing uses helpers in `src/compiler/frontend/lexer/lexer_specs_print.*`.
