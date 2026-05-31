# `bucle submit` - Promote generated frontend artifacts into `languages/<lang>`

Submit (promote) development artifacts from `out/generated/languages/<lang>/...` into the canonical language tree under `languages/<lang>/...`.

The command is manifest-driven. It reads the language's `submit` block and copies whichever named artifacts are declared there, such as:

* `ast`
* `sem`
* `lowering`
* `lexer`
* `parser`
* `init` — submit-safe init wiring (control panel, provider adapter, CMake)
* `init-scaffold` — bootstrap-only stubs for new languages (sem hooks, lowering header stubs)
* `tools` — CLI tool layer (lex, parse, compile commands)

## Usage

```bash
bucle submit [options]
```

## Options

* `-l, --language <name>`
  Language id such as `pascalli` or `buchar`.
  If omitted, it is read from `manifest.json`.

* `-m, --manifest <path>`
  Path to the language manifest.
  Default: `languages/<lang>/manifest.json`.

* `--from <dir>`
  Override the source root for generated artifacts.

* `--to <dir>`
  Override the destination root for promoted artifacts.

* `-w, --what <all|artifact>`
  Which artifact to submit.
  `all` submits every artifact declared in `submit.artifacts`.
  A specific artifact name such as `ast`, `sem`, `lexer`, or `parser` submits only that artifact.

* `--backup`
  Back up destination subtrees before overwrite. Passing `--backup=false` disables even
  if the manifest sets `backup: true`.

* `--clean`
  Remove selected destination artifact subtrees before copying. Passing `--clean=false`
  disables. **Never combine `--clean` with `--what all`** — canonical source files that
  are not generated (lowering hooks, interface headers, grammar, manifest) are silently
  destroyed by the clean step and can only be recovered via `git restore`.

* `-h, --help`
  Show help.

## Behavior

1. Load `manifest.json`.
2. Resolve:
   * `submit.sourceRoot`
   * `submit.destRoot`
   * `submit.artifacts`
3. Build a copy plan for either:
   * every declared artifact when `--what all`
   * one declared artifact when `--what <name>`
4. Optionally back up existing destination subtrees.
5. Optionally clean selected destination subtrees.
6. Copy the selected artifact trees into the stable language tree.

## Manifest-driven configuration

Example:

```json
"submit": {
  "sourceRoot": "out/generated/languages/${language}",
  "destRoot": "languages/${language}",
  "artifacts": {
    "ast":           { "from": "ast",          "to": "ast"      },
    "sem":           { "from": "sem",          "to": "sem"      },
    "lowering":      { "from": "lowering",     "to": "lowering" },
    "lexer":         { "from": "lexer",        "to": "lexer"    },
    "parser":        { "from": "parser",       "to": "parser"   },
    "init":          { "from": "init",         "to": "."        },
    "init-scaffold": { "from": "init/scaffold","to": "."        },
    "tools":         { "from": "tools",        "to": "tools"    }
  },
  "backup": false,
  "clean": false
}
```

### Field reference

* `sourceRoot`
  Base folder containing generated artifacts.

* `destRoot`
  Base folder of the canonical language tree.

* `artifacts`
  Mapping from artifact name to `{from,to}` relative subpaths.
  Standard artifact names: `ast`, `sem`, `lowering`, `lexer`, `parser`, `init`,
  `init-scaffold` (bootstrap-only stubs, new languages only), `tools`.

* `backup`
  Default backup policy.

* `clean`
  Default clean policy.

## Exit codes

* `0` - success
* `2` - usage or manifest/config error
* `3` - source artifact directory does not exist
* `4` - backup failed
* `5` - copy failed

## Examples

```bash
# Submit every declared artifact
bucle submit --language pascalli

# Submit only generated AST
bucle submit --language pascalli --what ast

# Submit only generated semantic sources
bucle submit --language pascalli --what sem

# Submit only parser
bucle submit --language buchar --what parser

# Submit init wiring — subject to collision checks on handwritten files;
# use --what cmake for just the cmake fragment (always safe for established languages)
bucle submit --language pascalli --what cmake

# Submit bootstrap-only scaffold stubs (new languages only; never for existing ones)
bucle submit --language pascalli --what init-scaffold

# Submit CLI tool layer (lex, parse, compile commands — always safe)
bucle submit --language pascalli --what tools

# Submit AST to a custom destination for inspection
bucle submit --language pascalli --what ast --to local/tmp/pascalli_submit_check
```

## Notes

* Artifact names are defined by `submit.artifacts` in the manifest. The set is not fixed
  by the tool; any artifact declared there can be submitted with `--what <name>`.
* The `init` artifact uses `"to": "."` because generated init sources go into the root
  of `languages/<lang>/` (not a subdirectory).
* The `init-scaffold` artifact contains bootstrap-only stub files (sem hooks headers,
  lowering infrastructure headers). Submit it only when initialising a brand-new language
  tree. For existing languages that already have real implementations, submitting
  `init-scaffold` would overwrite them with empty stubs.
* The `tools` artifact maps `"from": "tools"` to `"to": "tools"`, placing generated
  CLI commands under `languages/<lang>/tools/`. All tool files are pure boilerplate;
  submitting is always safe.
* Do not run submit scripts that pass `--clean` without reviewing which files they will
  erase. Use `bucle submit --what <artifact>` (without `--clean`) as the safe default.
