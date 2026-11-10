<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Implementation Status

Generated from `docs/languages/bubas/authoring/bubas_features.json`
by `python tests/docs/render_snippet_docs.py`; do not edit it. Every status
cites the test cases that prove it, and the renderer refuses a status its
cases do not prove. Whether a case passes is the harness's to say; this page
says which cases carry each claim. The rules are in the
[Feature Catalogue Contract](../../../references/development/feature_catalogue_contract.md).

## How the language is built

| Layer | Canonical input |
| --- | --- |
| Grammar | `languages/bubas/grammar/bubas.bg` |
| AST | `languages/bubas/ast/bubas_ast.json` |
| Semantics | `languages/bubas/sem/bubas_sem.json` |
| Lowering | `languages/bubas/lowering/bubas_lower.json` |
| Formatter | `languages/bubas/fmt/bubas_fmt.json` |

* **Command line.** `bucle --language bubas` in both modes, and the `bubas` cut CLI, hardcoded only.
* **Harness suites.** frontend, compile; each runs every case in both modes and compares them.
* **Deep goldens.** present: some cases also pin their semantic, BIR and LLVM IR dumps.

## What it supports

| Status | Meaning |
| --- | --- |
| supported | compiles in both modes and runs as its goldens say |
| partial | works, within the limit linked below |
| syntax only | parsed and checked, with no runtime meaning yet |
| refused | deliberately rejected, with a located diagnostic |

### Control flow

| Feature | Status | Evidence |
| --- | --- | --- |
| [If-then](language_ai_guide.md#if-then) | supported | [`ai001_if_then`](../../../../tests/bubas/cases/compile/ai001_if_then) (compile-pass) |
| [For-next](language_ai_guide.md#for-next) | supported | [`ai002_for_next`](../../../../tests/bubas/cases/compile/ai002_for_next) (compile-pass) |
| [For-next with step](language_ai_guide.md#for-next-with-step) | supported | [`ai003_for_next_with_step`](../../../../tests/bubas/cases/compile/ai003_for_next_with_step) (compile-pass) |
| [Goto](language_ai_guide.md#goto) | supported | [`ai004_goto`](../../../../tests/bubas/cases/compile/ai004_goto) (compile-pass) |
| [Gosub-return](language_ai_guide.md#gosub-return) | supported | [`ai005_gosub_return`](../../../../tests/bubas/cases/compile/ai005_gosub_return) (compile-pass) |
| [Stop](language_ai_guide.md#stop) | supported | [`ai006_stop`](../../../../tests/bubas/cases/compile/ai006_stop) (compile-pass) |

### Procedures

| Feature | Status | Evidence |
| --- | --- | --- |
| [DEF FN with parameters](language_ai_guide.md#def-fn-with-parameters) | supported | [`ai007_def_fn_with_parameters`](../../../../tests/bubas/cases/compile/ai007_def_fn_with_parameters) (compile-pass) |
| [DEF FN without parameters](language_ai_guide.md#def-fn-without-parameters) | supported | [`ai008_def_fn_without_parameters`](../../../../tests/bubas/cases/compile/ai008_def_fn_without_parameters) (compile-pass) |

### Data types

| Feature | Status | Evidence |
| --- | --- | --- |
| [Numeric variable](language_ai_guide.md#numeric-variable) | supported | [`ai009_numeric_variable`](../../../../tests/bubas/cases/compile/ai009_numeric_variable) (compile-pass) |
| [String variable](language_ai_guide.md#string-variable) | supported | [`ai010_string_variable`](../../../../tests/bubas/cases/compile/ai010_string_variable) (compile-pass) |
| [One-dimensional numeric array](language_ai_guide.md#one-dimensional-numeric-array) | supported | [`ai011_one_dimensional_numeric_array`](../../../../tests/bubas/cases/compile/ai011_one_dimensional_numeric_array) (compile-pass) |
| [Multidimensional numeric array](language_ai_guide.md#multidimensional-numeric-array) | supported | [`ai012_multidimensional_numeric_array`](../../../../tests/bubas/cases/compile/ai012_multidimensional_numeric_array) (compile-pass) |
| [String array](language_ai_guide.md#string-array--parser-only) | syntax only | [`ai013_string_array_parser_only`](../../../../tests/bubas/cases/frontend/guide/ai013_string_array_parser_only) (frontend-pass) |
| [String slice](language_ai_guide.md#string-slice--parser-only) | syntax only | [`ai014_string_slice_parser_only`](../../../../tests/bubas/cases/frontend/guide/ai014_string_slice_parser_only) (frontend-pass) |
| [String-array element followed by slice](language_ai_guide.md#string-array-element-followed-by-slice--parser-only) | syntax only | [`ai015_string_array_element_followed_by_slice_parser_only`](../../../../tests/bubas/cases/frontend/guide/ai015_string_array_element_followed_by_slice_parser_only) (frontend-pass) |

### Operators

| Feature | Status | Evidence |
| --- | --- | --- |
| [Arithmetic and precedence](language_ai_guide.md#arithmetic-and-precedence) | supported | [`ai016_arithmetic_and_precedence`](../../../../tests/bubas/cases/compile/ai016_arithmetic_and_precedence) (compile-pass) |
| [Comparison](language_ai_guide.md#comparison) | supported | [`ai017_comparison`](../../../../tests/bubas/cases/compile/ai017_comparison) (compile-pass) |
| [Boolean](language_ai_guide.md#boolean) | supported | [`ai018_boolean`](../../../../tests/bubas/cases/compile/ai018_boolean) (compile-pass) |
| [String concatenation](language_ai_guide.md#string-concatenation) | supported | [`ai019_string_concatenation`](../../../../tests/bubas/cases/compile/ai019_string_concatenation) (compile-pass) |

### Built-ins

| Feature | Status | Evidence |
| --- | --- | --- |
| [Print values and separators](language_ai_guide.md#print-values-and-separators) | supported | [`ai020_print_values_and_separators`](../../../../tests/bubas/cases/compile/ai020_print_values_and_separators) (compile-pass) |
| [Input](language_ai_guide.md#input) | supported | [`ai021_input`](../../../../tests/bubas/cases/compile/ai021_input) (compile-pass) |
| [Numeric functions](language_ai_guide.md#numeric-functions) | supported | [`ai022_numeric_functions`](../../../../tests/bubas/cases/compile/ai022_numeric_functions) (compile-pass) |
| [Clocks](language_ai_guide.md#clocks) | supported | [`ai023_clocks`](../../../../tests/bubas/cases/compile/ai023_clocks) (compile-pass) |
| [Running another program](language_ai_guide.md#running-another-program) | supported | [`ai028_running_another_program`](../../../../tests/bubas/cases/compile/ai028_running_another_program) (compile-pass), [`ai029_shell_arguments`](../../../../tests/bubas/cases/compile/ai029_shell_arguments) (compile-pass) |
| [Command-line arguments](language_ai_guide.md#command-line-arguments) | supported | [`ai024_command_line_arguments`](../../../../tests/bubas/cases/compile/ai024_command_line_arguments) (compile-pass) |
| [String-producing functions](language_ai_guide.md#string-producing-functions) | supported | [`ai025_string_producing_functions`](../../../../tests/bubas/cases/compile/ai025_string_producing_functions) (compile-pass) |
| [String-consuming numeric functions](language_ai_guide.md#string-consuming-numeric-functions) | supported | [`ai026_string_consuming_numeric_functions`](../../../../tests/bubas/cases/compile/ai026_string_consuming_numeric_functions) (compile-pass) |

### Complete executable program

| Feature | Status | Evidence |
| --- | --- | --- |
| [Complete executable program](language_ai_guide.md#complete-executable-program) | supported | [`ai027_complete_executable_program`](../../../../tests/bubas/cases/compile/ai027_complete_executable_program) (compile-pass) |

## What it does not do

| Feature | Status | Stated in |
| --- | --- | --- |
| String array | syntax only | [overview/language_ai_guide.md#string-array--parser-only](language_ai_guide.md#string-array--parser-only) |
| String slice | syntax only | [overview/language_ai_guide.md#string-slice--parser-only](language_ai_guide.md#string-slice--parser-only) |
| String-array element followed by slice | syntax only | [overview/language_ai_guide.md#string-array-element-followed-by-slice--parser-only](language_ai_guide.md#string-array-element-followed-by-slice--parser-only) |
