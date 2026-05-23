# Source Mode Reference

BUCLE can build language frontend pieces from either generated development
outputs or stable language-tree sources. This is controlled by CMake source
mode variables.

Canonical files:

* `CMakeLists.txt`
* `CMakePresets.json`
* `languages/*/manifest.json`
* `out/generated/languages/*/`
* `languages/*/`

Related references:

* [Generated Outputs Policy](../architecture/generated_outputs_policy.md)
* [Provider Registry Reference](provider_registry_reference.md)
* [Language Manifest Reference](language_manifest_reference.md)

## Enabled Languages

`BUCLE_ENABLED_LANGS` is the semicolon-separated set of languages included in a
configured build.

Example preset value:

```text
buchar;pascalli;bubas
```

CMake iterates this list and builds the enabled language frontend targets and
provider adapter objects that exist for those languages.

## Main Source Mode

The main per-language source mode variable is:

```text
BUCLE_LANG_<LANG>_SOURCE
```

Supported values:

| Mode | Meaning |
| --- | --- |
| `Dev` | Use generated parser and lexer outputs under `out/generated/languages/<lang>/`. |
| `Stable` | Use stable parser and lexer sources under `languages/<lang>/`. |
| `Off` | Do not build the hardcoded frontend for that language. |

The mode name controls parser and lexer source selection. It does not mean the
whole language is dynamic or hardcoded at runtime.

## Split Source Modes

Some language families also have split source-mode variables:

| Variable | Purpose |
| --- | --- |
| `BUCLE_LANG_<LANG>_AST_SOURCE` | Selects generated or stable AST sources. |
| `BUCLE_LANG_<LANG>_SEM_SOURCE` | Selects generated or stable semantic C++ sources. |
| `BUCLE_LANG_<LANG>_LOWER_SOURCE` | Selects generated or stable lowering C++ sources where the language integration uses this split. |

When omitted, split modes usually follow the main source mode or fall back to a
stable default depending on the CMake fragment.

## Development Preset

The normal development preset is:

```text
clang-cl-debug (buchar/dev)
```

Its build preset is:

```text
build-clang-cl-debug-(buchar/dev)
```

This preset enables the known language set and selects `Dev` language source
modes. Parser, lexer, and generated language pieces come from
`out/generated/languages/<lang>/` where configured.

## Stable Preset

The stable validation preset is:

```text
clang-cl-release (buchar/stable)
```

Its build preset is:

```text
build-clang-cl-release-(buchar/stable)
```

This preset selects `Stable` language source modes. Parser, lexer, AST,
semantic, and lowering sources should come from stable language trees where the
language supports those sections.

## Runtime Pipeline Modes Are Separate

Source mode and compile mode are different concepts:

| Concept | Controlled By | Meaning |
| --- | --- | --- |
| Source mode | CMake variables | Which C++ files are compiled into the binary. |
| Compile mode | CLI option on `bucle compile` | Whether semantic/lowering execution uses dynamic packages or hardcoded C++ registrations. |

The fused `bucle` CLI may expose both dynamic and hardcoded compile modes. Cut
CLIs such as `pascalli` and `buchar` are hardcoded language-specific entry
points and must not expose `--mode dynamic`.

## Generated Versus Stable Trees

| Tree | Role |
| --- | --- |
| `out/generated/languages/<lang>/` | Development-side generated output. Useful for Dev builds and inspection. Not canonical final source. |
| `languages/<lang>/` | Stable language tree. Contains canonical language files plus submitted generated artifacts. |

A fix proven in `out/generated/` is not complete until the generator or source
input is fixed, outputs are regenerated, and stable artifacts are submitted
when appropriate.

## CMake Integration Shape

Language frontend setup creates a `bucle_lang_<lang>` static library from the
selected frontend sources. Provider adapter object targets are linked into:

* `bucle`
* the matching cut CLI when that CLI is built

The provider adapter must be linked into an executable for static provider
registration to execute.
