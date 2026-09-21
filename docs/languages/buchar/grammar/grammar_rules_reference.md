<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Grammar Rules Reference

Current collection type rules include static `array[T, ...]`, owning
`dynarray[T, extent, ...]`, `view[T]`, `list[T]`, and `set[T]`. Expression
rules provide list/set constructors and array/list/set literal surfaces;
`dynarray` allocation is driven by typed declarations rather than a call
constructor. Fixed-string capacities are parsed as restricted constant integer
expressions by the `fixed_string_capacity_*` rule family.

Statement/declaration dispatch uses `predict`/`predict!`, committed declaration
branches use `cut`, and statement lists install `recover(';', '::')` panic-mode
boundaries. See the canonical `.bgsyn` modules for the exact FIRST-set and AST
assembler instructions.

## Complete Rule Inventory

This inventory is synchronized with the current grammar modules. It is an index,
not a replacement for the rule bodies.

| Module | Rules |
| --- | --- |
| `buchar.bgsyn` | `<program_body>`, `<start>` |
| `buchar_declarations.bgsyn` | `<ident>`, `<grouped_names_after_first_comma>`, `<tuple_decl_targets>`, `<grouped_values>`, `<uses_decl>`, `<module_decl>`, `<initialization_block>`, `<finalization_block>`, `<prefix_decl>`, `<using_decl>`, `<rule_item>`, `<rules_decl>`, `<base_name_list>`, `<basedim_decl>`, `<dim_decl>`, `<unit_decl>`, `<formal_type_opt>`, `<formal_list>`, `<let_decl_fork>`, `<let_sym_result_type_opt>`, `<let_decl_tail>`, `<let_decl>`, `<var_decl_fork>`, `<source_unit_opt>`, `<var_type_init_opt>`, `<tuple_decl_value_tail>`, `<var_decl_tuple_tail>`, `<var_decl>`, `<def_param_list>`, `<def_param_list_or_empty>`, `<block_body>`, `<def_return_type_opt>`, `<def_decl>`, `<field_default_opt>`, `<field_decl>`, `<field_decl_list>`, `<type_decl_body>`, `<type_decl>`, `<top_decl>` |
| `buchar_dimensions.bgsyn` | `<dim_atom>`, `<dim_mul_op>`, `<dim_rat_atom>`, `<dim_rat_unary>`, `<dim_rat_add_op>`, `<dim_rat_term>`, `<dim_rat_expr>`, `<dim_pow_neg_rhs>`, `<dim_pow_rhs>`, `<dim_power>`, `<dim_expr>` |
| `buchar_expressions.bgsyn` | `<first_name_or_value_tail>`, `<rest_name_or_value_tail>`, `<arg_list_body>`, `<member_call_opt>`, `<member_access_tail>`, `<ctor_call_opt>`, `<expr_sequence>`, `<array_literal_rest>`, `<postfix_suffix>`, `<postfix_expr>`, `<after_ident_primary>`, `<primary_expr>`, `<tuple_or_paren_tail>`, `<unary_expr>`, `<power_expr>`, `<mul_op>`, `<term_expr>`, `<add_op>`, `<additive_expr>`, `<and_expr>`, `<or_expr>`, `<cmp_op>`, `<expr_tail>`, `<expr>` |
| `buchar_statements.bgsyn` | `<return_stmt>`, `<return_stmt_tail>`, `<return_tail>`, `<if_stmt>`, `<while_stmt>`, `<for_stmt>`, `<ident_led_fork>`, `<ident_led_stmt>`, `<postfix_stmt_tail>`, `<postfix_stmt>`, `<rebase_stmt>`, `<show_stmt>`, `<case_selector_list>`, `<body_opt>`, `<case_item>`, `<case_list>`, `<else_body_opt>`, `<else_opt>`, `<match_stmt>`, `<block_stmt>`, `<simple_stmt>`, `<stmt>`, `<stmt_list>`, `<stmt_seq>`, `<stmt_seq_body>`, `<after_simple>`, `<after_simple_semi>`, `<block_tail>` |
| `buchar_symbolic.bgsyn` | `<sym_diff_op>`, `<sym_simplify_op>`, `<sym_expand_op>`, `<sym_factor_op>`, `<sym_canonical_op>`, `<sym_text_op>`, `<sym_latex_op>`, `<sym_units_op>`, `<sym_dimension_op>`, `<sym_int_op>`, `<sym_bindings_list>`, `<sym_substitute_op>`, `<sym_series_op>`, `<sym_eval_op>`, `<sym_op>` |
| `buchar_types.bgsyn` | `<fixed_string_capacity_primary>`, `<fixed_string_capacity_unary>`, `<fixed_string_capacity_mul_op>`, `<fixed_string_capacity_term>`, `<fixed_string_capacity_add_op>`, `<fixed_string_capacity_expr>`, `<string_capacity_opt>`, `<quantity_size_opt>`, `<array_size_opt>`, `<dynarray_size_opt>`, `<type_expr>`, `<def_type_spec_rhs>` |

This page is a compact index of the rule groups. Use `rg "^<[^>]+>"`
under `languages/buchar/grammar` for the exact current list.

| Module | Main Rule Groups |
| --- | --- |
| `buchar.bgsyn` | `<program_body>`, `<start>` |
| `buchar_declarations.bgsyn` | identifiers, grouped declarations, tuple declarations, uses, dimension declarations, function declarations, top-level dispatch |
| `buchar_types.bgsyn` | primitive, tuple, quantity, dynamic array, static array, view, list, set, and expression types |
| `buchar_expressions.bgsyn` | argument lists, expression sequences, postfixes, primary expressions, tuple/grouped forms, precedence layers |
| `buchar_statements.bgsyn` | return, if, while, for, postfix-led statements, rebase, match, statement lists |
| `buchar_dimensions.bgsyn` | dimension atom, power, multiplication, division |
| `buchar_symbolic.bgsyn` | symbolic operator forms and binding lists |

## Development Contract

When a grammar rule constructs a new AST node or field shape, update:

* `languages/buchar/ast/buchar_ast.json`;
* affected semantic rules or hooks in `languages/buchar/sem/`;
* affected lowering hooks in `languages/buchar/lowering/buchar_lower.json`;
* dynamic and hardcoded validation tests.

Then run generation and submit. Do not leave final parser behavior implemented
only in generated files.
