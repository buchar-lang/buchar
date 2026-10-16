<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/20_the_buchar_tool/01_compile_and_run.md"} -->
# Using the buchar tool

The `buchar` tool compiles a program into an executable with `buchar compile`,
compiles and runs it in one step with `buchar run`, and lays out its source
with `buchar fmt`.

## The program

Save this as `main.bu`:

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_20_compile_and_run/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_20_compile_and_run/main.bu"} -->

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

<!-- activity {"source":"tests/buchar/cases/compile/rbe_20_compile_and_run_activity/main.bu"} -->

## See also

- [The buchar command](../../../../cli/buchar.md) - every command and option.
- [Getting started with BUCHAR](../../user/getting_started.md)
- [Performance](../../user/performance.md) - optimization levels and LTO.
- [Reading the command line](../19_outside_world/01_arguments.md)
