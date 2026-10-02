<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/basic/01_hello.md","example":"examples/buchar/basic/01_hello"} -->
# Hello world

The smallest complete BUCHAR program prints one line. It is worth a page because
of what it leaves out: there is no entry-point function to write, no module
declaration and no import.

## What it demonstrates

- The shape of a BUCHAR file: a sequence of top-level declarations and
  statements, run in the order they are written.
- `print`.
- `#` starting a comment and `;` ending a statement.

## The program

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu
```

It prints:

<!-- example-console {"file":"results/main.console.txt"} -->

The trailing `# Output:` comment in `main.bu` is the same line. Every example
ends with one, so a program can be read without being run.
