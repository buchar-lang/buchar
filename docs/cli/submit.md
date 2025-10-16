# `buchardk submit` – Promote generated lexer/parser into `languages/<lang>`

Submit (promote) the **development** artifacts from `out/generated/languages/<lang>/...` into the **canonical** tree `languages/<lang>/...`.
Works directly from your language’s `manifest.json` (the `submit` block) with CLI overrides.

## Usage

```bash
buchardk submit [options]
```

## Options

* `-l, --language <name>` — language id (e.g., `buchar`).
  If omitted, it’s read from `manifest.json` (`"language"`).

* `-m, --manifest <path>` — path to `manifest.json`.
  Default: `languages/<lang>/manifest.json` (requires `--language`).

* `--from <dir>` — override source root (where generated artifacts live).
  Default: `manifest.submit.sourceRoot` → else `generator.outRoot` → else `out/generated/languages/<lang>`.

* `--to <dir>` — override destination root (canonical language folder).
  Default: `manifest.submit.destRoot` → else `languages/<lang>`.

* `-w, --what <all|lexer|parser>` — which artifacts to submit (default: `all`).

* `--backup[=true|false]` — back up destination subtrees before overwrite (default: `false`).
  If `true`, backups are created under: `languages/<lang>/.backup/<YYYYMMDD-HHMMSS>/<artifact>/`.

* `--clean[=true|false]` — **erase** destination subfolders before copying (default: `true`).
  Only the selected artifact subfolders (e.g., `lexer/`, `parser/`) are removed, not the whole language tree.

* `-h, --help` — show help.

> Tip: flags support `--backup` (sets `true`) and also explicit forms like `--backup=false`.

## Behavior

1. **Resolve config**

   * Load `manifest.json` (from `--manifest` or `languages/<lang>/manifest.json`).
   * Determine `sourceRoot` and `destRoot`:

     * `sourceRoot` ← `submit.sourceRoot` or `generator.outRoot` or `out/generated/languages/<lang>`.
     * `destRoot`   ← `submit.destRoot` or `languages/<lang>`.
   * Read artifact mapping from `submit.artifacts` (`lexer`, `parser`), defaulting to `{from:"lexer",to:"lexer"}` and `{from:"parser",to:"parser"}`.

2. **Select artifacts**

   * `--what all` ⇒ plan includes both.
   * `--what lexer` / `parser` ⇒ plan includes only that one.

3. **Validate sources**

   * Each planned `src = sourceRoot/<from>` must exist (directory).

4. **Optional backup**

   * If `--backup=true` (or manifest default true), copy each destination subtree (`destRoot/<to>`) into:
     `destRoot/.backup/<timestamp>/<artifact>/` (skipped if subtree doesn’t exist).

5. **Optional clean**

   * If `--clean=true`, **delete** the destination subfolders for the selected artifacts only.

6. **Submit (copy)**

   * Recursively copy from `src` to `dst` with overwrite (atomic per-file; parent dirs auto-created).

7. **Report + exit**

   * Prints actions, then exits with a status code (see below).

## Manifest-driven configuration

Add a minimal `submit` section to your language manifest. It **reuses** existing data (no duplication):

```json
"submit": {
  "sourceRoot": "${generator.outRoot}",
  "destRoot": "languages/${language}",
  "artifacts": {
    "lexer":  { "from": "lexer",  "to": "lexer"  },
    "parser": { "from": "parser", "to": "parser" }
  },
  "backup": false,
  "clean": true
}
```

### Field reference

* **`sourceRoot`** — base folder for generated outputs.
  Usually `${generator.outRoot}` (e.g., `out/generated/languages/buchar`).

* **`destRoot`** — canonical language base (e.g., `languages/${language}`).

* **`artifacts`** — subfolder mapping per artifact:

  * `lexer.from`  → appended to `sourceRoot` to locate generated lexer sources.
  * `lexer.to`    → appended to `destRoot` as copy destination.
  * Same for `parser`.

* **`backup`** *(bool)* — default backup policy (CLI overrides).

* **`clean`** *(bool)* — default clean policy (CLI overrides).

> Variable expansion supports `${language}`, `${generator.outRoot}`, and `${outRoot}` as produced by your generator workflow.

## Exit codes

* `0` — success
* `2` — usage/config error (missing `--language`/manifest, bad `--what`, invalid flag values)
* `3` — source directory for a selected artifact doesn’t exist
* `4` — backup failed
* `5` — copy failed

## Examples

```bash
# Submit both lexer and parser using manifest defaults
buchardk submit --language buchar

# Submit only the parser; keep existing lexer untouched
buchardk submit --language buchar --what parser

# Submit both, make a backup and keep destination files (no clean)
buchardk submit --language buchar --backup --clean=false

# Promote from a custom generated root into a custom destination
buchardk submit \
  --language buchar \
  --from "E:/work/out/generated/languages/buchar" \
  --to   "E:/repo/languages/buchar"

# Submit lexer only, with explicit manifest path
buchardk submit -m languages/buchar/manifest.json --what lexer
```

## Implementation notes

* Command lives in: `src/tools/buchar/commands/submit_command.cpp`
* Base class: `buchar::cli::Subcommand`
* JSON loader: `buchar_json_wrapper.hpp` (nlohmann::json)
* Filesystem: `std::filesystem` for tree copy, backup, and cleanup
* Copy policy: overwrite existing files; only selected subfolders are cleaned (if enabled)
* Backups stored under `.backup/<YYYYMMDD-HHMMSS>/<artifact>/` inside the destination language root
