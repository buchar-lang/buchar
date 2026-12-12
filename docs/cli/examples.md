<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# `examples` — Copy the installed examples into a writable folder

Copy the example bundles an installation carries into a folder of your own,
and print where they went. The installed copy stays the reference: an example
writes its results beside itself, so it is run from the copy.

Every binary that registers it shares one implementation
(`src/cli/cmd/examples_command.cpp`). A language cut CLI registers it when its
manifest sets `tools.examples` (see [`gen.md`](./gen.md)) and copies its own
language's examples. The fused `bucle` CLI registers it too and takes the
language from `--language`.

---

## Usage

```bash
buchar examples [<folder>] [--only <area>[/<example>]]
buchar examples --list
bucle examples --language <lang> [<folder>] [--only <area>[/<example>]]
bucle examples --language <lang> --list
```

* `<folder>` — where the copy goes; by default `<lang>-examples` in the
  current folder, `buchar-examples` for `buchar`.
* `--only <area>` or `--only <area>/<example>` — copy one area, or one
  example, as `--list` names them. A backslash is accepted in place of the
  slash.
* `--list` — print the installed examples, one `<area>/<example>` per line,
  and copy nothing.
* `--language <lang>` — `bucle` only: the language whose examples to copy.

---

## Where the examples come from

From `examples/<lang>/` beside the running executable, never from an
environment variable or a path given at build time. So the command works the
same for the installer, the zip archive and any install directory. A build
tree carries no examples, and the command says so and exits with status 1.
That holds for `bucle` in a build tree too, because no installation ships
`bucle`.

Each example is a folder `<area>/<example>` and keeps that place in the copy.
The set's own files, such as its `README.md`, come with a full copy.

---

## What it never does

* **It never overwrites an example.** The folder may already exist and hold
  other examples. If any example to be copied is already there, the command
  copies nothing, names each one, and exits with status 1. An example you
  changed, or the results it wrote, are never mixed with a fresh copy. A file
  of the set's own that is already there is left as it is.
* **It never writes into the installation.** A folder inside the installed
  examples is refused.
* **It never leaves a read-only copy.** A file installed read-only is copied
  writable.

---

## Exit status

| Status | Meaning |
| --- | --- |
| 0 | copied, or listed |
| 1 | no examples are installed beside the executable, no example matches `--only`, an example already exists in the folder, the folder is inside the installed examples, or a copy failed |
| 2 | a usage error: an unknown option, a missing value, two folders, or a `--language` that is not a language key |
