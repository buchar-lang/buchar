# `bucle submit` - Promote generated frontend artifacts into `languages/<lang>`

Submit (promote) development artifacts from `out/generated/languages/<lang>/...` into the canonical language tree under `languages/<lang>/...`.

The command is manifest-driven. It reads the language's `submit` block and copies whichever named artifacts are declared there, such as:

* `ast`
* `sem`
* `lexer`
* `parser`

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

* `--backup[=true|false]`
  Back up destination subtrees before overwrite.

* `--clean[=true|false]`
  Remove selected destination artifact subtrees before copying.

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
    "ast":    { "from": "ast",    "to": "ast"    },
    "sem":    { "from": "sem",    "to": "sem"    },
    "lexer":  { "from": "lexer",  "to": "lexer"  },
    "parser": { "from": "parser", "to": "parser" }
  },
  "backup": false,
  "clean": true
}
```

### Field reference

* `sourceRoot`
  Base folder containing generated artifacts.

* `destRoot`
  Base folder of the canonical language tree.

* `artifacts`
  Mapping from artifact name to `{from,to}` relative subpaths.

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

# Submit AST to a custom destination for inspection
bucle submit --language pascalli --what ast --to local/tmp/pascalli_submit_check
```

## Notes

* The command no longer assumes only `lexer` and `parser`.
* Artifact names come from `submit.artifacts` in the manifest.
* This makes `submit` usable for phased AST and later SEM promotion workflows.
