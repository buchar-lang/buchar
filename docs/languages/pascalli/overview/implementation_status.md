<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI Implementation Status

Generated from `docs/languages/pascalli/authoring/pascalli_features.json`
by `python tests/docs/render_snippet_docs.py`; do not edit it. Every status
cites the test cases that prove it, and the renderer refuses a status its
cases do not prove. Whether a case passes is the harness's to say; this page
says which cases carry each claim. The rules are in the
[Feature Catalogue Contract](../../../references/development/feature_catalogue_contract.md).

## How the language is built

| Layer | Canonical input |
| --- | --- |
| Grammar | `languages/pascalli/grammar/pascalli.bg` |
| AST | `languages/pascalli/ast/pascalli_ast.json` |
| Semantics | `languages/pascalli/sem/pascalli_sem.json` |
| Lowering | `languages/pascalli/lowering/pascalli_lower.json` |
| Formatter | `languages/pascalli/fmt/pascalli_fmt.json` |

* **Command line.** `bucle --language pascalli` in both modes, and the `pascalli` cut CLI, hardcoded only.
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
| [If-then](pascalli_ai_guide.md#if-then) | supported | [`ai001_if_then`](../../../../tests/pascalli/cases/compile/ai001_if_then) (compile-pass) |
| [If-then-else](pascalli_ai_guide.md#if-then-else) | supported | [`ai002_if_then_else`](../../../../tests/pascalli/cases/compile/ai002_if_then_else) (compile-pass) |
| [While loop](pascalli_ai_guide.md#while-loop) | supported | [`ai003_while_loop`](../../../../tests/pascalli/cases/compile/ai003_while_loop) (compile-pass) |
| [Repeat-until](pascalli_ai_guide.md#repeat-until) | supported | [`ai004_repeat_until`](../../../../tests/pascalli/cases/compile/ai004_repeat_until) (compile-pass) |
| [For-to and for-down-to](pascalli_ai_guide.md#for-to-and-for-down-to) | supported | [`ai005_for_to_and_for_down_to`](../../../../tests/pascalli/cases/compile/ai005_for_to_and_for_down_to) (compile-pass) |
| [Break and continue](pascalli_ai_guide.md#break-and-continue) | supported | [`ai006_break_and_continue`](../../../../tests/pascalli/cases/compile/ai006_break_and_continue) (compile-pass) |
| [Case](pascalli_ai_guide.md#case) | supported | [`ai007_case`](../../../../tests/pascalli/cases/compile/ai007_case) (compile-pass) |
| [Goto and label entry](pascalli_ai_guide.md#goto-and-label-entry) | supported | [`ai008_goto_and_label_entry`](../../../../tests/pascalli/cases/compile/ai008_goto_and_label_entry) (compile-pass) |

### Procedures

| Feature | Status | Evidence |
| --- | --- | --- |
| [Procedure](pascalli_ai_guide.md#procedure) | supported | [`ai009_procedure`](../../../../tests/pascalli/cases/compile/ai009_procedure) (compile-pass) |
| [Function and result assignment](pascalli_ai_guide.md#function-and-result-assignment) | supported | [`ai010_function_and_result_assignment`](../../../../tests/pascalli/cases/compile/ai010_function_and_result_assignment) (compile-pass) |
| [Parameter modes](pascalli_ai_guide.md#parameter-modes) | supported | [`ai011_parameter_modes`](../../../../tests/pascalli/cases/compile/ai011_parameter_modes) (compile-pass) |
| [Forward declaration](pascalli_ai_guide.md#forward-declaration) | supported | [`ai012_forward_declaration`](../../../../tests/pascalli/cases/compile/ai012_forward_declaration) (compile-pass) |
| [Procedure value](pascalli_ai_guide.md#procedure-value) | supported | [`ai013_procedure_value`](../../../../tests/pascalli/cases/compile/ai013_procedure_value) (compile-pass) |
| [Function value](pascalli_ai_guide.md#function-value) | supported | [`ai014_function_value`](../../../../tests/pascalli/cases/compile/ai014_function_value) (compile-pass) |
| [External declaration](pascalli_ai_guide.md#external-declaration--syntax-surface) | syntax only | [`ai015_external_declaration_syntax_surface`](../../../../tests/pascalli/cases/frontend/guide/ai015_external_declaration_syntax_surface) (frontend-pass) |

### Data types

| Feature | Status | Evidence |
| --- | --- | --- |
| [Scalars](pascalli_ai_guide.md#scalars) | supported | [`ai016_scalars`](../../../../tests/pascalli/cases/compile/ai016_scalars) (compile-pass) |
| [Fixed-capacity strings](pascalli_ai_guide.md#fixed-capacity-strings) | supported | [`ai017_fixed_capacity_strings`](../../../../tests/pascalli/cases/compile/ai017_fixed_capacity_strings) (compile-pass) |
| [Constants and aliases](pascalli_ai_guide.md#constants-and-aliases) | supported | [`ai018_constants_and_aliases`](../../../../tests/pascalli/cases/compile/ai018_constants_and_aliases) (compile-pass) |
| [Label declaration](pascalli_ai_guide.md#label-declaration) | supported | [`ai019_label_declaration`](../../../../tests/pascalli/cases/compile/ai019_label_declaration) (compile-pass) |
| [Enumeration](pascalli_ai_guide.md#enumeration) | supported | [`ai020_enumeration`](../../../../tests/pascalli/cases/compile/ai020_enumeration) (compile-pass) |
| [Subrange](pascalli_ai_guide.md#subrange) | supported | [`ai021_subrange`](../../../../tests/pascalli/cases/compile/ai021_subrange) (compile-pass), [`ai058_subrange_value_out_of_range`](../../../../tests/pascalli/cases/compile/ai058_subrange_value_out_of_range) (runtime-error) |
| [Arrays](pascalli_ai_guide.md#arrays) | supported | [`ai022_arrays`](../../../../tests/pascalli/cases/compile/ai022_arrays) (compile-pass), [`ai057_array_index_constant_error`](../../../../tests/pascalli/cases/compile/ai057_array_index_constant_error) (compile-error), [`ai056_array_index_out_of_range`](../../../../tests/pascalli/cases/compile/ai056_array_index_out_of_range) (runtime-error) |
| [Array alias and nested array](pascalli_ai_guide.md#array-alias-and-nested-array) | supported | [`ai023_array_alias_and_nested_array`](../../../../tests/pascalli/cases/compile/ai023_array_alias_and_nested_array) (compile-pass) |
| [Record](pascalli_ai_guide.md#record) | supported | [`ai024_record`](../../../../tests/pascalli/cases/compile/ai024_record) (compile-pass) |
| [Pointer, nil, allocation, and dereference](pascalli_ai_guide.md#pointer-nil-allocation-and-dereference) | supported | [`ai025_pointer_nil_allocation_and_dereference`](../../../../tests/pascalli/cases/compile/ai025_pointer_nil_allocation_and_dereference) (compile-pass) |
| [Set](pascalli_ai_guide.md#set) | supported | [`ai026_set`](../../../../tests/pascalli/cases/compile/ai026_set) (compile-pass) |

### Operators

| Feature | Status | Evidence |
| --- | --- | --- |
| [Arithmetic](pascalli_ai_guide.md#arithmetic) | supported | [`ai027_arithmetic`](../../../../tests/pascalli/cases/compile/ai027_arithmetic) (compile-pass), [`ai028_arithmetic_division_by_zero`](../../../../tests/pascalli/cases/compile/ai028_arithmetic_division_by_zero) (compile-error), [`ai029_arithmetic_runtime_zero_divisor`](../../../../tests/pascalli/cases/compile/ai029_arithmetic_runtime_zero_divisor) (runtime-error) |
| [Unary](pascalli_ai_guide.md#unary) | supported | [`ai030_unary`](../../../../tests/pascalli/cases/compile/ai030_unary) (compile-pass) |
| [Comparison](pascalli_ai_guide.md#comparison) | supported | [`ai031_comparison`](../../../../tests/pascalli/cases/compile/ai031_comparison) (compile-pass) |
| [Boolean, bitwise, and shifts](pascalli_ai_guide.md#boolean-bitwise-and-shifts) | supported | [`ai032_boolean_bitwise_and_shifts`](../../../../tests/pascalli/cases/compile/ai032_boolean_bitwise_and_shifts) (compile-pass), [`ai051_shift_count_and_sign`](../../../../tests/pascalli/cases/compile/ai051_shift_count_and_sign) (compile-pass), [`ai052_shift_negative_count`](../../../../tests/pascalli/cases/compile/ai052_shift_negative_count) (compile-error), [`ai053_shift_runtime_negative_count`](../../../../tests/pascalli/cases/compile/ai053_shift_runtime_negative_count) (runtime-error), [`boolean_and_or_short_circuit`](../../../../tests/pascalli/cases/compile/boolean_and_or_short_circuit) (compile-pass) |
| [Set operations and membership](pascalli_ai_guide.md#set-operations-and-membership) | supported | [`ai033_set_operations_and_membership`](../../../../tests/pascalli/cases/compile/ai033_set_operations_and_membership) (compile-pass) |
| [Address, dereference, index, and member access](pascalli_ai_guide.md#address-dereference-index-and-member-access) | supported | [`ai034_address_dereference_index_and_member_access`](../../../../tests/pascalli/cases/compile/ai034_address_dereference_index_and_member_access) (compile-pass) |

### Built-ins

| Feature | Status | Evidence |
| --- | --- | --- |
| [Output](pascalli_ai_guide.md#output) | supported | [`ai035_output`](../../../../tests/pascalli/cases/compile/ai035_output) (compile-pass) |
| [Input](pascalli_ai_guide.md#input) | supported | [`ai036_input`](../../../../tests/pascalli/cases/compile/ai036_input) (compile-pass) |
| [Numeric and ordinal functions](pascalli_ai_guide.md#numeric-and-ordinal-functions) | supported | [`ai037_numeric_and_ordinal_functions`](../../../../tests/pascalli/cases/compile/ai037_numeric_and_ordinal_functions) (compile-pass) |
| [String queries and construction](pascalli_ai_guide.md#string-queries-and-construction) | supported | [`ai038_string_queries_and_construction`](../../../../tests/pascalli/cases/compile/ai038_string_queries_and_construction) (compile-pass), [`ai054_string_plus_type_error`](../../../../tests/pascalli/cases/compile/ai054_string_plus_type_error) (compile-error), [`ai055_string_index_out_of_range`](../../../../tests/pascalli/cases/compile/ai055_string_index_out_of_range) (runtime-error) |
| [String mutation](pascalli_ai_guide.md#string-mutation) | supported | [`ai039_string_mutation`](../../../../tests/pascalli/cases/compile/ai039_string_mutation) (compile-pass) |
| [Clocks](pascalli_ai_guide.md#clocks) | supported | [`ai040_clocks`](../../../../tests/pascalli/cases/compile/ai040_clocks) (compile-pass), [`ai041_clocks`](../../../../tests/pascalli/cases/compile/ai041_clocks) (compile-pass), [`ai042_clocks`](../../../../tests/pascalli/cases/compile/ai042_clocks) (compile-pass) |
| [Running another program](pascalli_ai_guide.md#running-another-program) | supported | [`ai049_running_another_program`](../../../../tests/pascalli/cases/compile/ai049_running_another_program) (compile-pass), [`ai050_a_child_that_never_ran`](../../../../tests/pascalli/cases/compile/ai050_a_child_that_never_ran) (compile-pass) |
| [Command-line arguments](pascalli_ai_guide.md#command-line-arguments) | supported | [`ai043_command_line_arguments`](../../../../tests/pascalli/cases/compile/ai043_command_line_arguments) (compile-pass), [`ai044_command_line_arguments`](../../../../tests/pascalli/cases/compile/ai044_command_line_arguments) (compile-pass), [`ai045_command_line_arguments`](../../../../tests/pascalli/cases/compile/ai045_command_line_arguments) (compile-error) |

### Modules

| Feature | Status | Evidence |
| --- | --- | --- |
| [Program import](pascalli_ai_guide.md#program-import) | supported | [`ai046_program_import`](../../../../tests/pascalli/cases/frontend/guide/ai046_program_import) (frontend-pass), [`uses_basic`](../../../../tests/pascalli/cases/compile/uses_basic) (compile-pass) |
| [Unit, exports, and lifecycle](pascalli_ai_guide.md#unit-exports-and-lifecycle) | supported | [`ai047_unit_exports_and_lifecycle`](../../../../tests/pascalli/cases/frontend/guide/ai047_unit_exports_and_lifecycle) (frontend-pass), [`uses_lifecycle_output`](../../../../tests/pascalli/cases/compile/uses_lifecycle_output) (compile-pass) |

### Complete executable program

| Feature | Status | Evidence |
| --- | --- | --- |
| [Complete executable program](pascalli_ai_guide.md#complete-executable-program) | supported | [`ai048_complete_executable_program`](../../../../tests/pascalli/cases/compile/ai048_complete_executable_program) (compile-pass) |

## What it does not do

| Feature | Status | Stated in |
| --- | --- | --- |
| External declaration | syntax only | [overview/pascalli_ai_guide.md#external-declaration--syntax-surface](pascalli_ai_guide.md#external-declaration--syntax-surface) |
| Nested procedures and static links | planned | phase `PASCALLI/L8` |
