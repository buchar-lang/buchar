<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../user/getting_started.md"} -->
# Getting started with BUCHAR

BUCHAR is a statically typed numerical language with compile-time dimensional
analysis and symbolic source generation. The installed `buchar` executable is
the normal command-line entry point.

## Find the installed files

An installation places the compiler beside its `languages/` directory. The
BUCHAR standard library is below `languages/buchar/stdlib`; keep that relative
layout intact. The documentation and examples may be installed beside those
directories by the distribution package.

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

## Use the standard library

BUCHAR modules use dotted import names. For example, the installed
`physics.units.si_units` module is found below the BUCHAR standard-library
root. Exact import and declaration syntax is in the
[language guide](../overview/language_ai_guide.md#modules-and-imports).

The compiler searches the importing file's directory and the installed
standard library automatically. For your own module root, set
`BUCLE_MODULE_PATH`. On Windows, separate several roots with `;`:

```powershell
$env:BUCLE_MODULE_PATH = "C:\models\lib;C:\shared\buchar"
buchar run model.bu
```

The shared compiler also accepts repeatable roots explicitly:

```powershell
bucle compile --language buchar -I C:\models\lib --emit exe -o build model.bu
```

## Choose the next page

- [Language guide](../overview/language_ai_guide.md) - syntax and compact
  examples.
- [Units and dimensions](../reference/units_and_dimensions.md) - systems,
  prefixes, bridges, and dimension rules.
- [Builtin lookup](../reference/builtins.md) - signatures and failure rules.
- [Diagnostics and pitfalls](diagnostics_and_pitfalls.md) - common refusals and
  their repairs.
- [Examples](../../../../examples/buchar/README.md) - complete programs grouped
  by the question they answer.
- [Performance](performance.md) - choosing optimization and measuring a model.
- [Coming from Python, MATLAB, or Fortran](coming_from_python_matlab_fortran.md)
  - the five differences that most often surprise experienced numerical users.

## VS Code

The BUCHAR VS Code extension supplies `.bu` language registration, syntax
highlighting, snippets, and language configuration. Follow the
[VS Code setup](../../../editors/vscode.md) for the extension location and
installation command.
