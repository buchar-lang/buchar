# `buchar lex` – Lexer driver

Lex source files using one of three lexer specs: **syntax**, **generated**, or **INI‑defined**.

## Usage

```batch
buchar lex [options] [FILE]
```

`FILE` may be positional or passed via `--in`.

## Options

* `-l, --lexer <value>` – which spec to use:

  * `syntax` *(default)* – built‑in syntax lexer (from `makeSyntaxSpec()`).
  * `generated` – bundled default generated lexer (`makeGeneratedLexerSpec()`), replaceable by future codegen.
  * `ini:<path>` – load a user lexer spec from INI (see **INI schema** link below).
* `-i, --in <file>` – input file to lex.
* `-I, --include <dir>` *(repeatable)* – add include search paths for the engine.
* `--export-ini <file>` – export the **effective** lexer spec to INI (normalized).
* `-h, --help`, `--version` – standard help/version.

## Behavior

* Builds selected `LexerSpec`, constructs `LexerEngine`, applies `-I` paths.
* Iterates tokens until EOF; for each token prints location, kind, numeric id, spec name (`TerminalDef.name`/`DelimiterDef.name`), and an escaped lexeme.
* Printing is performed by `buchar::lex::print_token(...)` with a cached `TokenNameIndex`.

## Exit codes

* `0` success
* `1` input file error
* `2` INI read/write or spec conversion error
* `3` (reserved) lexing error if engine surfaces hard failures

## Examples

```bash
# Built-in syntax lexer on a grammar file
buchar lex grammar/buchar.syn

# Add include search paths
buchar lex -I syntax/includes -I shared/includes grammar/buchar.syn

# Use the bundled generated lexer (placeholder today)
buchar lex --lexer generated examples/code.prg

# Load a custom INI lexer spec and also export the effective spec
buchar lex --lexer ini:my_spec.ini --export-ini out/effective.ini input.txt
```

## Implementation notes

* Spec selection lives in the `lex` subcommand:

  * `syntax` → `buchar::syntax::makeSyntaxSpec()`.
  * `generated` → `buchar::generated::makeGeneratedLexerSpec()` (replace later with codegen output).
  * `ini:<path>` → `readLexerSpecsIni(...)` → `dtoToLexerSpec(...)`.
* Pretty printing is centralized in the lexer module: `token_kind_name`, `token_id_name`, `print_token`.

## See also

* [`../references/ini_api.md`](../references/ini_api.md) – INI module & lexer-specs schema.
