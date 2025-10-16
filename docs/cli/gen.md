# `buchardk gen` — Generate lexer/parser code from a language manifest

Generate C++ sources for a language’s **lexer** and **parser** based on `languages/<lang>/manifest.json` and its grammar. Supports printing the compiled grammar, dumping the parser IR, and selectively generating components.

---

## Usage

```bash
# Legacy subcommand form is supported:
buchardk gen [lexer|parser] --language <lang> [options]

# Or without the legacy subcommand (use ON/OFF switches):
buchardk gen --language <lang> [--lexer ON|OFF] [--parser ON|OFF] [options]
```

### Most common

```bash
# Generate both lexer and parser for a language described by its manifest
buchardk gen --language buchar

# Generate only the lexer
buchardk gen lexer --language buchar
# (equivalent)
buchardk gen --language buchar --lexer ON --parser OFF

# Generate only the parser
buchardk gen parser --language buchar
# (equivalent)
buchardk gen --language buchar --lexer OFF --parser ON

# Print compiled grammar and IR, but don’t emit code
buchardk gen --language buchar --print --dump-ir --dump-only
```

---

## Options

### Selection

* `--language <name>`
  Language folder under `languages/<name>`. **Required.**
  (If omitted, the first unmatched positional argument is used as the language name.)

* `-L, --languages-dir <dir>`
  Root directory containing language folders. Use this if your tree isn’t at the default location.

* `lexer|parser` (legacy subcommand)
  If present **as the first argument**, narrows generation to just that component.

* `--lexer <ON|OFF>`, `--parser <ON|OFF>`
  Override the manifest’s `generator.enabled` flags from the CLI.

### Printing & diagnostics

* `--print`
  Print the **compiled syntax rules** (the grammar rule graph).

* `--printcode`
  When printing grammar, include inline assembler snippets attached to grammar nodes.

* `--dump-ir`
  Dump the parser **IR** built from the compiled grammar (before codegen).

* `--dump-only`
  Dump IR and **exit** without emitting any sources.

* `--verbosity <0..2>`
  Verbosity for grammar compilation and codegen steps. Default: `0`.

---

## What it reads from `manifest.json`

The command expects (keys shown with typical defaults):

```jsonc
{
  "grammar": {
    "main": "languages/<lang>/grammar/whatever.syn",
    "includePaths": ["languages/<lang>/grammar/modules"]
  },
  "generator": {
    "outRoot": "out/generated/languages/<lang>",   // default if absent
    "clean": false,                                // optional global cleanup
    "enabled": { "lexer": true, "parser": true },

    "lexer": {
      "clean": false,
      "ns":   "buchar::langs::<Lang>::lexer",
      "func": "makeCodeLexerSpec",
      "header_guard": "BUCHAR_LANG_LEXER_HPP",
      "enum_prefix": "TK_",
      "ids_base": 1000,
      "emit_banner": true,
      "identifiersCaseSensitive": true,
      "out": {
        "cpp": "${outRoot}/lexer/src/lexspec.cpp",
        "hpp": "${outRoot}/lexer/include/buchar/langs/<lang>/lexer/tokens.hpp",
        "ini": "" // optional
      },
      // Optional presets influencing the generated LexerSpec body:
      "spec": {
        "identifiersCaseSensitive": true,
        "skipCommentsToWhitespace": true,
        "handleDirectives": false,
        "includePaths": ["languages/<lang>/includes"],
        "delimiters": [
          // id may be a number or a token symbol string like "TK_STRING"
          { "id":"TK_STRING", "name":"String", "open":"\"", "close":"\"", "allowEscapes":true },
          { "id":"TK_BLOCKTEXT","name":"Block","open":"/*","close":"*/","isComment":true,"allowNesting":true }
        ]
      }
    },

    "parser": {
      "ns": "buchar::generated",
      "class": "",                  // if empty: derived from grammar file stem (PascalCase + "Parser")
      "token_prefix": "TOK_",
      "deterministic": true,
      "clean": false,
      "dump": {
        "ir": false,
        "by_source": true,
        "show_code": false,
        "snippet_max": 80,
        "only": false
      },
      "scaffold": {
        "out_hpp": "${outRoot}/parser/include/buchar/langs/<lang>/parser/GeneratedParser.hpp",
        "out_cpp": "${outRoot}/parser/src/GeneratedParser.cpp",
        "out_tokens_hpp": "${outRoot}/lexer/include/buchar/langs/<lang>/lexer/tokens.hpp"
      },
      "rules": {
        "out_dir": "${outRoot}/parser/src",
        "rules_subdir": "rules",
        "header": "GeneratedParser.hpp",
        "common_header": "GeneratedParser_common.hpp",
        "split": "per-source",      // or "single"
        "emit_banner": true,
        "clean": false
      }
    }
  }
}
```

> Placeholders:
>
> * `${outRoot}` is expanded using `generator.outRoot` (or the default).
> * `<lang>` inside configured paths is replaced by the value of `--language`.

---

## What it does

1. **Resolve and load manifest**
   Honors `--languages-dir` if provided.

2. **Compile the grammar**
   Loads `grammar.main`, adds `grammar.includePaths`, builds a `TerminalCatalog`, and compiles the grammar.

   * Prints the **rule graph** when `--print` is on (optionally including code with `--printcode`).

3. **(Optional) Dump IR**
   Builds the parser IR and dumps it when `--dump-ir` is set (and exits immediately with `--dump-only`).

4. **Emit lexer (if enabled / selected)**

   * Optional cleanup of `${outRoot}/lexer` when `generator.clean` or `generator.lexer.clean` is `true`.
   * Generates:

     * `tokens.hpp` (token enum in the configured namespace and header guard)
     * `lexspec.cpp` (factory function, honoring **spec presets** from the manifest)
     * optional `.ini` export if `generator.lexer.out.ini` is set
   * The manifest’s `lexer.spec` allows setting identifier case sensitivity, comment/whitespace handling, include paths, and **delimiters** (with numeric or **symbolic** IDs like `"TK_STRING"`).

5. **Emit parser (if enabled / selected)**

   * Computes the class name from the grammar file (if not specified).
   * Emits the **scaffold**:

     * `GeneratedParser.hpp` / `.cpp`
     * `out_tokens_hpp` include path wired to the lexer’s `tokens.hpp`
   * Emits **per-rule** sources into `rules_subdir` under `rules.out_dir` (or a **single** TU if `"split":"single"`).
   * Optional cleanup of just the **rules directory** (safe: headers and main TU are preserved).

6. **Report outputs**
   Paths of generated files are printed for convenience.

---

## Examples

**Generate everything with defaults (both lexer and parser):**

```bash
buchardk gen --language buchar
```

**Print grammar + IR, don’t emit code:**

```bash
buchardk gen --language buchar --print --dump-ir --dump-only
```

**Generate only lexer, cleaning its output directory first (via manifest):**

```jsonc
// languages/buchar/manifest.json (snippet)
"generator": {
  "clean": true,
  "enabled": { "lexer": true, "parser": false }
}
```

```bash
buchardk gen --language buchar
```

**Generate only parser from CLI (ignore manifest enabled flags):**

```bash
buchardk gen --language buchar --lexer OFF --parser ON
```

**Use a non-standard languages root:**

```bash
buchardk gen --language buchar -L D:/my-tree/languages
```

**Emit parser into a single translation unit (manifest):**

```jsonc
"generator": {
  "parser": {
    "rules": { "split": "single" }
  }
}
```

---

## Exit codes

* `0` — success
* `1` — grammar failed to parse / internal start-rule error
* `2` — CLI / manifest load error
* `3` — emission or filesystem error (creating directories, writing files, etc.)

---

## Notes & tips

* **Cleaning**:

  * Lexer cleanup removes `${outRoot}/lexer` entirely when enabled.
  * Parser cleanup removes only the **rules subdirectory**, preserving the scaffold (`GeneratedParser.hpp/.cpp`).

* **Token IDs**:
  The generator emits `tokens.hpp` and uses those enums in `lexspec.cpp`. In delimiter presets you may use either numeric IDs or symbolic IDs (e.g., `"TK_STRING"`).

* **Placeholders**:
  `${outRoot}` and `<lang>` are expanded wherever supported (see manifest table above).

* **Verbosity** helps when diagnosing include-path issues in grammar compilation.
