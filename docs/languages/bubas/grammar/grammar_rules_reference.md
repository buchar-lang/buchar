<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Grammar Rules Reference

This page collects the BUBAS grammar rules from the canonical `.bgsyn` files in BUCLE Grammar Language (BGL), with AST Assembler snippets removed. It also provides a BNF-style EBNF rendering for comparison.

The BNF section is intentionally a readability translation, not a separate source of truth. BGL remains authoritative, and BGL bracket groups keep their EBNF quantifiers: `[ ... ]?`, `[ ... ]*`, and `[ ... ]+`. A bare BGL `[ ... ]` is shown as written; in current BGL it uses the parser configured bracket default.

## Source Files

| File | Purpose |
| --- | --- |
| `languages/bubas/grammar/bubas.bgsyn` | root grammar |
| `languages/bubas/grammar/modules/bubas_statements.bgsyn` | statements rules |
| `languages/bubas/grammar/modules/bubas_arithmetics.bgsyn` | arithmetics rules |
| `languages/bubas/grammar/modules/bubas_strings.bgsyn` | strings rules |

## BGL Rules

The collected BGL below preserves the rule names, alternatives, terminals, placeholders, groups, and quantifiers from the source grammar while removing only comments, includes, and AST Assembler code blocks.

### `languages/bubas/grammar/bubas.bgsyn`

```bgl
<start> = <program> ;
```

### `languages/bubas/grammar/modules/bubas_statements.bgsyn`

```bgl
<program> =
    [nl]*                                        
    <program_line> 
    [ <program_line> 
    ]* 
    ;

<program_line> =
    <line_number> <statement_sequence> 
    nl [nl]*                                     
    ;

<statement_sequence> =
    <statement> 
    [ ':' <statement> 
    ]* 
    ;

<statement> =
    <let_statement>
    ,
    <print_statement>
    ,
    <input_statement>
    ,
    <if_statement>
    ,
    <for_statement>
    ,
    <next_statement>
    ,
    <goto_statement>
    ,
    <gosub_statement>
    ,
    <return_statement>
    ,
    <def_fn_statement>
    ,
    <dim_statement>
    ,
    <stop_statement>
    ;

<line_number> =
    # 
    ;

<let_statement> =
    'let' <identifier> [<subscript_continuation>]? '=' <expression> 
    ;

<print_statement> =
    'print' 
    <print_sequence_opt>
    ;

<print_sequence_opt> =
    <print_sequence> 
    ,
    empty 
    ;

<print_sequence> =
    <print_element> 
    [ <print_element> 
    ]* 
    ;

<print_element> =
    <expression> 
    ,
    ';' 
    ,
    ',' 
    ;

<input_statement> =
    'input' <identifier> 
    ;

<if_statement> =
    'if' <numeric_expression> 
    'then' <statement_sequence> 
    ;

<for_statement> =
    'for' <identifier> 
    '=' <numeric_expression> 
    'to' <numeric_expression> 
    <step_value_controller>
    ;

<step_value_controller> =
    'STEP' <numeric_expression> 
    ,
    empty
    ;

<next_statement> =
    'next' <identifier> 
    ;

<goto_statement> =
    'goto' <line_number> 
    ;

<gosub_statement> =
    'gosub' <line_number> 
    ;

<return_statement> =
    'return' 
    ;

<def_fn_statement> =
    'def' 'fn' <identifier> 
    '(' <parameter_list> ')' 
    '=' <numeric_expression> 
    ;

<parameter_list> =
    <identifier> 
    [ ',' <identifier> 
    ]* 
    ,
    empty 
    ;

<dim_statement> =
    'dim' <identifier> 
    '(' <dim_argument_list> ')' 
    ;

<stop_statement> =
    'stop' 
    ;
```

### `languages/bubas/grammar/modules/bubas_arithmetics.bgsyn`

```bgl
<identifier> =
    $ 
    <type_switch> 
    ;

<number> =
    # 
    ;

<type_switch> =
    '$' 
    ,
    empty 
    ;

<expression>        = <or_expression> ;
<numeric_expression> = <expression> ;
<string_expression>  = <expression> ;

<or_expression> =
    <and_expression>
    [ 'or' 
      <and_expression> 
    ]*
    ;

<and_expression> =
    <not_expression>
    [ 'and' 
      <not_expression> 
    ]*
    ;

<not_expression> =
    'not' <relational_expression> 
    ,
    <relational_expression>
    ;

<relational_expression> =
    <additive_expression>
    [ <relational_operator> <additive_expression> 
    ]?
    ;

<relational_operator> =
    '=' 
    ,
    '<>' 
    ,
    '<' 
    ,
    '<=' 
    ,
    '>' 
    ,
    '>=' 
    ;

<additive_expression> =
    <multiplicative_expression>
    [ <additive_operator> <multiplicative_expression> 
    ]*
    ;

<additive_operator> =
    '+' 
    ,
    '-' 
    ;

<multiplicative_expression> =
    <unary_expression>
    [ <multiplicative_operator> <unary_expression> 
    ]*
    ;

<multiplicative_operator> =
    '*' 
    ,
    '/' 
    ;

<unary_expression> =
    '-' <power_expression> 
    ,
    '+' <power_expression> 
    ,
    <power_expression>
    ;

<power_expression> =
    <primary>
    [ '^' 
      <primary> 
    ]?
    ;

<primary> =
    <number>
    ,
    @ 
    <subscript_or_slice_opt>
    ,
    <numeric_function_call>
    ,
    <string_arg_numeric_function_call>
    ,
    <string_function_call>
    ,
    <fn_call>
    ,
    <identifier> <subscript_or_slice_opt>
    ,
    'PI' 
    ,
    'RND' 
    ,
    '(' <expression> ')' <subscript_or_slice_opt>
    ;

<subscript_or_slice_opt> =
    '(' <string_subscript_content> ')'
    ,
    '[' <string_subscript_content> ']'
    ,
    empty
    ;

<subscript_continuation> =
    '(' 
    <dim_argument_list> ')' 
    ;

<numeric_function_call> =
    <numeric_unary_function> <unary_expression> 
    ;

<string_arg_numeric_function_call> =
    'VAL' <primary> 
    ,
    'CODE' <primary> 
    ;

<numeric_unary_function> =
    'ABS' 
    ,
    'ACS' 
    ,
    'ASN' 
    ,
    'ATN' 
    ,
    'COS' 
    ,
    'EXP' 
    ,
    'INT' 
    ,
    'LN'  
    ,
    'SGN' 
    ,
    'SIN' 
    ,
    'SQR' 
    ,
    'TAN' 
    ;

<fn_call> =
    'fn' <identifier> 
    '(' <fn_argument_list> ')' 
    ;

<fn_argument_list> =
    <expression> 
    [ ',' <expression> 
    ]* 
    ,
    empty 
    ;

<dim_argument_list> =
    <expression> 
    [ ',' <expression> 
    ]* 
    ;
```

### `languages/bubas/grammar/modules/bubas_strings.bgsyn`

```bgl
<string_function_call> =
    'CHR' '$' <primary> 
    ,
    'STR' '$' <primary> 
    ;

<string_subscript_content> =

    'to' 
    <string_to_bound_opt>
    ,

    <expression> <string_after_first_num>
    ;

<string_to_bound_opt> =
    <expression> 
    ,
    empty
    ;

<string_after_first_num> =

    'to' 
    <string_to_bound_opt>
    ,

    ',' 
    <expression> 
    <string_more_array_indices>
    ,

    empty 
    ;

<string_more_array_indices> =
    [ ',' <expression> 
    ]* 
    ;
```

## BNF-Style Translation

Translation conventions:

| BGL | BNF-style rendering | Meaning |
| --- | --- | --- |
| `<rule> = ... ;` | `<rule> ::= ...` | rule definition |
| `,` outside quoted terminals | `|` | alternative |
| whitespace | whitespace | sequence |
| `empty` | `epsilon` | empty production |
| `[ ... ]?` | `[ ... ]?` | optional group |
| `[ ... ]*` | `[ ... ]*` | zero or more |
| `[ ... ]+` | `[ ... ]+` | one or more |

### `languages/bubas/grammar/bubas.bgsyn`

```bnf
<start> ::= <program>
```

### `languages/bubas/grammar/modules/bubas_statements.bgsyn`

```bnf
<program> ::= [nl]*                                        
    <program_line> 
    [ <program_line> 
    ]* 
    
<program_line> ::= <line_number> <statement_sequence> 
    nl [nl]*                                     
    
<statement_sequence> ::= <statement> 
    [ ':' <statement> 
    ]* 
    
<statement> ::= <let_statement>
    | <print_statement>
    | <input_statement>
    | <if_statement>
    | <for_statement>
    | <next_statement>
    | <goto_statement>
    | <gosub_statement>
    | <return_statement>
    | <def_fn_statement>
    | <dim_statement>
    | <stop_statement>
    
<line_number> ::= # 
    
<let_statement> ::= 'let' <identifier> [<subscript_continuation>]? '=' <expression> 
    
<print_statement> ::= 'print' 
    <print_sequence_opt>
    
<print_sequence_opt> ::= <print_sequence> 
    | epsilon 
    
<print_sequence> ::= <print_element> 
    [ <print_element> 
    ]* 
    
<print_element> ::= <expression> 
    | ';' 
    | ',' 
    
<input_statement> ::= 'input' <identifier> 
    
<if_statement> ::= 'if' <numeric_expression> 
    'then' <statement_sequence> 
    
<for_statement> ::= 'for' <identifier> 
    '=' <numeric_expression> 
    'to' <numeric_expression> 
    <step_value_controller>
    
<step_value_controller> ::= 'STEP' <numeric_expression> 
    | epsilon
    
<next_statement> ::= 'next' <identifier> 
    
<goto_statement> ::= 'goto' <line_number> 
    
<gosub_statement> ::= 'gosub' <line_number> 
    
<return_statement> ::= 'return' 
    
<def_fn_statement> ::= 'def' 'fn' <identifier> 
    '(' <parameter_list> ')' 
    '=' <numeric_expression> 
    
<parameter_list> ::= <identifier> 
    [ ',' <identifier> 
    ]* 
    | epsilon 
    
<dim_statement> ::= 'dim' <identifier> 
    '(' <dim_argument_list> ')' 
    
<stop_statement> ::= 'stop'
```

### `languages/bubas/grammar/modules/bubas_arithmetics.bgsyn`

```bnf
<identifier> ::= $ 
    <type_switch> 
    
<number> ::= # 
    
<type_switch> ::= '$' 
    | epsilon 
    
<expression> ::= <or_expression> 
<numeric_expression> ::= <expression> 
<string_expression> ::= <expression> 
<or_expression> ::= <and_expression>
    [ 'or' 
      <and_expression> 
    ]*
    
<and_expression> ::= <not_expression>
    [ 'and' 
      <not_expression> 
    ]*
    
<not_expression> ::= 'not' <relational_expression> 
    | <relational_expression>
    
<relational_expression> ::= <additive_expression>
    [ <relational_operator> <additive_expression> 
    ]?
    
<relational_operator> ::= '=' 
    | '<>' 
    | '<' 
    | '<=' 
    | '>' 
    | '>=' 
    
<additive_expression> ::= <multiplicative_expression>
    [ <additive_operator> <multiplicative_expression> 
    ]*
    
<additive_operator> ::= '+' 
    | '-' 
    
<multiplicative_expression> ::= <unary_expression>
    [ <multiplicative_operator> <unary_expression> 
    ]*
    
<multiplicative_operator> ::= '*' 
    | '/' 
    
<unary_expression> ::= '-' <power_expression> 
    | '+' <power_expression> 
    | <power_expression>
    
<power_expression> ::= <primary>
    [ '^' 
      <primary> 
    ]?
    
<primary> ::= <number>
    | @ 
    <subscript_or_slice_opt>
    | <numeric_function_call>
    | <string_arg_numeric_function_call>
    | <string_function_call>
    | <fn_call>
    | <identifier> <subscript_or_slice_opt>
    | 'PI' 
    | 'RND' 
    | '(' <expression> ')' <subscript_or_slice_opt>
    
<subscript_or_slice_opt> ::= '(' <string_subscript_content> ')'
    | '[' <string_subscript_content> ']'
    | epsilon
    
<subscript_continuation> ::= '(' 
    <dim_argument_list> ')' 
    
<numeric_function_call> ::= <numeric_unary_function> <unary_expression> 
    
<string_arg_numeric_function_call> ::= 'VAL' <primary> 
    | 'CODE' <primary> 
    
<numeric_unary_function> ::= 'ABS' 
    | 'ACS' 
    | 'ASN' 
    | 'ATN' 
    | 'COS' 
    | 'EXP' 
    | 'INT' 
    | 'LN'  
    | 'SGN' 
    | 'SIN' 
    | 'SQR' 
    | 'TAN' 
    
<fn_call> ::= 'fn' <identifier> 
    '(' <fn_argument_list> ')' 
    
<fn_argument_list> ::= <expression> 
    [ ',' <expression> 
    ]* 
    | epsilon 
    
<dim_argument_list> ::= <expression> 
    [ ',' <expression> 
    ]*
```

### `languages/bubas/grammar/modules/bubas_strings.bgsyn`

```bnf
<string_function_call> ::= 'CHR' '$' <primary> 
    | 'STR' '$' <primary> 
    
<string_subscript_content> ::= 'to' 
    <string_to_bound_opt>
    | <expression> <string_after_first_num>
    
<string_to_bound_opt> ::= <expression> 
    | epsilon
    
<string_after_first_num> ::= 'to' 
    <string_to_bound_opt>
    | ',' 
    <expression> 
    <string_more_array_indices>
    | epsilon 
    
<string_more_array_indices> ::= [ ',' <expression> 
    ]*
```

