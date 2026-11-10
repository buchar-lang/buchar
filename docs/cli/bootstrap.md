<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# `bucle bootstrap` — Create a language's handwritten starting files

Generate the one-time scaffold a new language starts from, and copy it into the
language's tree under `languages/<lang>/`. These are the files a language author
then owns and edits by hand: semantic hook headers, a language lowering
context, and similar starting points. They are not regenerated afterwards.

`bootstrap` is the counterpart of [`gen`](./gen.md) and [`submit`](./submit.md)
for files that are written once. Ordinary generated products are listed in
`generated_files.json` and promoted by `submit`. Bootstrap files are listed in
a separate inventory and are never promoted by `submit`.

---

## Usage

```bash
bucle bootstrap --language <lang> [--dry-run] [--force] [--verbose]
```

| Option | Meaning |
| --- | --- |
| `-l`, `--language <lang>` | The language whose manifest names the scaffold. |
| `--dry-run` | Report the files that would be copied into the language tree, and copy nothing. |
| `--force` | Overwrite files that already exist. Without it, an existing file is skipped. |
| `--verbose` | Print each file operation, including each skip. |

---

## What it does

1. Reads the `bootstrap` and `scaffold` blocks of `languages/<lang>/manifest.json`.
   Unless both are `enabled`, it reports that the scaffold is disabled and
   stops.
2. Generates the scaffold under `out/generated/languages/<lang>/bootstrap/`,
   with its inventory in `bootstrap/bootstrap_files.json`.
3. Copies each inventoried file into `languages/<lang>/`, skipping any file that
   already exists unless `--force` is given, and reports how many it copied and
   skipped.

Because existing files are skipped, running it again on an established
language changes nothing. Use `--dry-run` first on any tree that already has
handwritten files.

---

## Related

* [`gen`](./gen.md) — regenerate the derived products; `bootstrap` is listed there
  under one-time files
* [How to add a new language](../howto/add_a_new_language.md)
* `tests/harness/python/check_gr3_bootstrap.py` dry-runs `bootstrap` for every
  language
