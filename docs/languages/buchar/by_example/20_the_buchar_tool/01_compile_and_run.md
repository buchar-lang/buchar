<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Using the buchar tool

The `buchar` tool compiles a program into an executable with `buchar compile`,
compiles and runs it in one step with `buchar run`, and lays out its source
with `buchar fmt`.

## The program

Save this as `main.bu`:

```buchar
# Compound interest, year by year.
let rate: float = 0.05;
var balance: float = 1000.;
for year in range(1, 6):
    balance = balance * (1. + rate);
    print("year", year, round(balance * 100.) / 100.);
::
```

It prints:

```text
year 1 1050
year 2 1102.5
year 3 1157.63
year 4 1215.51
year 5 1276.28
```

## How it works

- `round(balance * 100.) / 100.` rounds the balance to two decimal places
  before printing it.

### Compiling

```powershell
buchar compile --emit exe -O 2 -o build main.bu
```

- `--emit exe` asks for a linked executable. Without `--emit`, `compile`
  writes LLVM IR, which is the default; `bc` and `obj` are the other choices.
- `-O 0` to `-O 3` select the optimization level, and `2` is the default.
- `-o build` puts everything the compiler writes under the folder `build`.
  The executable is named after the source file, so this run writes
  `build/main.exe`, which you then start as any other program.

### Running in one step

```powershell
buchar run main.bu
buchar run main.bu -- alpha "two words"
```

- `run` compiles one program and executes it in memory; it leaves no
  executable behind.
- Arguments after `--` become the program's `argv(1)`, `argv(2)` and so on.
- `run` accepts `-O` as `compile` does.

### Formatting

```powershell
buchar fmt main.bu
buchar fmt --check --print-diff main.bu
buchar fmt --in-place main.bu
```

- `fmt` writes the formatted source to standard output and leaves the file
  alone.
- `--check` writes nothing and exits with a nonzero status when formatting
  would change the file; `--print-diff` shows the change it would make.
- `--in-place` rewrites the file itself.

## Activity

Indent the `print` line by two spaces only and run
`buchar fmt --check --print-diff main.bu`: it shows the line moving back to
four spaces. Then run `buchar fmt --in-place main.bu`, and `--check` is
satisfied.

## See also

- [The buchar command](../../../../cli/buchar.md) - every command and option.
- [Getting started with BUCHAR](../../user/getting_started.md)
- [Performance](../../user/performance.md) - optimization levels and LTO.
- [Reading the command line](../19_outside_world/01_arguments.md)
