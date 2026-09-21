<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# `bucle submit` - Promote indexed generated artifacts

`bucle submit` promotes development artifacts from
`out/generated/languages/<lang>/` into the stable language tree under
`languages/<lang>/`.

The command copies only files listed by the schema-versioned
`generated_files.json` emitted by `bucle gen`. It never recursively scans or
deletes language directories.

See [Language Generation and Submit Contract](../references/architecture/language_generation_contract.md)
for the complete schema-v2 ownership and factory-reset contract.

## Usage

```text
bucle submit --language <lang> [--what <artifact>|all] [--clean]
```

## Options

* `-l, --language <name>` - language id such as `pascalli`, `bubas`, or
  `buchar`.
* `-m, --manifest <path>` - manifest override. The default is
  `languages/<lang>/manifest.json`.
* `-w, --what <all|artifact>` - submit every indexed artifact or one named
  artifact. The default is `all`.
* `--clean` - after copying, remove obsolete selected-artifact files listed by
  the previous submitted lock but absent from the current generated index.
* `-h, --help` - show help.

## Preflight Contract

Before copying or deleting any stable-tree file, submit:

1. requires supported `generated_files.json` schema version `1`;
2. requires the lock language to match `--language`;
3. validates every indexed record;
4. requires sources below `out/generated/languages/<lang>/`;
5. requires destinations below `languages/<lang>/`;
6. rejects missing sources, duplicate sources, and duplicate destinations;
7. rejects destinations declared by schema-v2
   `manifest.ownership.handwritten` or legacy
   `manifest.integration.handwrittenSources`.

Malformed inventories fail before stable-tree mutation.

## Submitted Lock

After a successful promotion, submit persists the merged promoted inventory:

```text
languages/<lang>/.bucle/generated_files.lock.json
```

A targeted submit replaces only records for the selected artifact. Records for
previously promoted unselected artifacts remain in the stable lock.

`--clean` uses only this previous stable lock. It removes obsolete indexed
files, never subtrees and never unindexed handwritten files.

## Examples

```text
bucle submit --language pascalli --what sem
bucle submit --language bubas --what lowering
bucle submit --language buchar --what parser
bucle submit --language pascalli --what lexer --clean
```

The factory-reset command is:

```text
bucle submit --language <lang> --what all
```

PASCALLI, BUBAS, and BUCHAR support this workflow. Schema-v2 ordinary
generation omits protected interface wrappers and submits only indexed
generated artifacts.

## Exit Codes

* `0` - success
* `2` - usage or manifest error
* `3` - missing or malformed generated/submitted lock
* `4` - protected handwritten collision
* `5` - copy, cleanup, or submitted-lock persistence failure
