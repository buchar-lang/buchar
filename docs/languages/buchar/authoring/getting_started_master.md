<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../user/getting_started.md"} -->
# Getting started with BUCHAR

BUCHAR is a statically typed numerical language with compile-time dimensional
analysis and symbolic source generation. The installed `buchar` executable is
the normal command-line entry point.

## Find the installed files

The Windows installer puts BUCHAR in `%LOCALAPPDATA%\Programs\Buchar` unless
you chose another folder during setup. A zip archive installs wherever you
extract it. Either way, everything sits beside `buchar.exe`:

| Folder | Contents |
| --- | --- |
| `languages\buchar\stdlib` | the standard library; keep it beside the compiler |
| `docs` | this documentation |
| `examples\buchar` | complete example programs, one folder each |

`%LOCALAPPDATA%` is inside a hidden folder, so the installer adds two Start-menu
entries in the **BUCHAR** group: **BUCHAR examples** and **BUCHAR installation
folder**.

Verify the compiler by asking a command for help:

```powershell
buchar run --help
```

## Your first program

Save this as `hello.bu`:

<!-- snippet {"source":"tests/buchar/cases/compile/guide_getting_started/main.bu","outcome":"compile-pass"} -->

Run it directly:

```powershell
buchar run hello.bu
```

Or build a native executable under an explicit output directory:

```powershell
buchar compile --emit exe -O 2 -o build hello.bu
./build/hello.exe
```

See the [BUCHAR CLI reference](../../../cli/buchar.md) for every cut-compiler
command and option.

## Run an example

Copy the examples before you run them. An example writes its results beside
itself, and the installed copy is the reference you can return to:

```powershell
buchar examples "$HOME\Documents\BUCHAR examples"
cd "$HOME\Documents\BUCHAR examples\physics\05_orbital_period"
buchar run main.bu
```

`buchar examples` finds the examples beside `buchar` itself, wherever you
installed it, and prints where it copied them. Without a folder they go to
`buchar-examples` in the current folder. `buchar examples --list` names them,
and `buchar examples --only physics/05_orbital_period` copies one. It never
overwrites an example you already have. Each example folder holds a
`main.bu`, and the `results` folder beside it shows the output it produced
when it was published.

## Use the standard library

BUCHAR modules use dotted import names. For example, the installed
`physics.units.si_units` module is found below the BUCHAR standard-library
root. Exact import and declaration syntax is in the
[language guide](../overview/buchar_ai_guide.md#modules).

The compiler searches the importing file's directory and the installed
standard library automatically. For your own module root, set
`BUCLE_MODULE_PATH`. On Windows, separate several roots with `;`:

```powershell
$env:BUCLE_MODULE_PATH = "C:\models\lib;C:\shared\buchar"
buchar run model.bu
```

## Choose the next page

- [Language guide](../overview/buchar_ai_guide.md) - syntax and compact
  examples.
- [Units and dimensions](../reference/units_and_dimensions.md) - systems,
  prefixes, bridges, and dimension rules.
- [Builtin lookup](../reference/builtins.md) - signatures and failure rules.
- [Diagnostics and error codes](diagnostics_and_pitfalls.md) - common refusals and
  their repairs.
- Examples - the `examples\buchar` folder beside the compiler holds complete
  programs grouped by the question they answer; see
  [Run an example](#run-an-example).
- [Performance](performance.md) - choosing optimization and measuring a model.
- [Coming from Python, MATLAB, or Fortran](coming_from_python_matlab_fortran.md)
  - the five differences that most often surprise experienced numerical users.

## VS Code

The BUCHAR VS Code extension supplies `.bu` language registration, syntax
highlighting, snippets, and language configuration. Follow the
installer's optional VS Code component, which registers the extension
through VS Code's own registry.
