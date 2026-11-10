<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Grammar Rules Reference

This page collects the Pascalli grammar rules from the canonical `.bg` files in BUCLE Grammar Language (BGL), with AST Assembler snippets removed. It also provides a BNF-style EBNF rendering for comparison.

The BNF section is intentionally a readability translation, not a separate source of truth. BGL remains authoritative, and BGL bracket groups keep their EBNF quantifiers: `[ ... ]?`, `[ ... ]*`, and `[ ... ]+`. A bare BGL `[ ... ]` is shown as written; in current BGL it uses the parser configured bracket default.

## Source Files

| File | Purpose |
| --- | --- |
| `languages/pascalli/grammar/pascalli.bg` | root grammar |
| `languages/pascalli/grammar/modules/pascalli_values.bg` | values rules |
| `languages/pascalli/grammar/modules/pascalli_arithmetics.bg` | arithmetics rules |
| `languages/pascalli/grammar/modules/pascalli_statements.bg` | statements rules |
| `languages/pascalli/grammar/modules/pascalli_conditionals.bg` | conditionals rules |
| `languages/pascalli/grammar/modules/pascalli_loops.bg` | loops rules |
| `languages/pascalli/grammar/modules/pascalli_declarations.bg` | declarations rules |
| `languages/pascalli/grammar/modules/pascalli_procedures.bg` | procedures rules |
| `languages/pascalli/grammar/modules/pascalli_parameters.bg` | parameters rules |
| `languages/pascalli/grammar/modules/pascalli_types.bg` | types rules |
| `languages/pascalli/grammar/modules/pascalli_variables.bg` | variables rules |
| `languages/pascalli/grammar/modules/pascalli_constants.bg` | constants rules |
| `languages/pascalli/grammar/modules/pascalli_labels.bg` | labels rules |

## BGL Rules

The collected BGL below preserves the rule names, alternatives, terminals, placeholders, groups, and quantifiers from the source grammar while removing only comments, includes, and AST Assembler code blocks.

### `languages/pascalli/grammar/pascalli.bg`

```bgl
<start> =
    <program_sequence> '.'
    ,
    <unit_sequence> '.'
    ;
```

### `languages/pascalli/grammar/modules/pascalli_values.bg`

```bgl
<identifier> =
    $ 
    ;

<number> =
    # 
    ;

<string> =
    @ 
    ;

<true> =
    'true' 
    ;

<false> =
    'false' 
    ;

<cvalue> =
    <number>
    ,
    <string>
    ,
    <true>
    ,
    <false>
    ;

<lvalue> =
    <identifier>
    ;

<rvalue> =
    <expression>
    ;
```

### `languages/pascalli/grammar/modules/pascalli_arithmetics.bg`

```bgl
<after_ident_operand_forking> =
    '(' 
        <argument_list> 
        ')' 
    ,
    '[' 
        <expression> ']' 
        [ <subscript_continuation> ]                   
    ,
    '.' 
        <identifier> 
        [ <field_access_continuation> ]                
    ,
    '^' 
    ,
    empty 
    ;

<field_access_continuation> =
    '.' 
        <identifier> 
    ;

<subscript_continuation> =
    '[' 
        <expression> ']' 
    ;

<set_element> =
    <expression>
    [ '..' <expression> 
    ]
    ;

<set_element_list> =
    <set_element> 
    [ ',' <set_element>  ]

    ;

<set_literal> =
    '[' 
    [ <set_element_list>  ]
    ']'
    ;

<operand> =

    '@' <identifier> 
    ,

    'nil' 
    ,

    <set_literal>
    ,

    <identifier> <after_ident_operand_forking>
    ,
    <number>
    ,
    <string>
    ,
    <true>
    ,
    <false>
    ,
    '-'  <operand> 
    ,
    '+'  <operand> 
    ,
    'not'  <operand> 
    ,
    '(' <expression> ')' 
    ;

<binary_operands_first_priority> =
    '*'   , 
    '/'   , 
    'div' ,
    'mod' , 
    'and' ,
    'shr' ,
    'shl' ,
    '<<' ,
    '>>' ;

<binary_operands_second_priority> =
    '+'   , 
    '-'   , 
    'or'  ,
    'xor'  ;

<binary_operands_relational> =
    '='    ,
    '<>'   ,
    '<'    ,
    '<='   ,
    '>'    ,
    '>='   ,
    'in'   ;

<factor> =
    <operand>;                                  

<term> =
    <factor> [ <binary_operands_first_priority> <factor>  ];

<simple_expression> =
    <term> [ <binary_operands_second_priority> <term>  ];

<expression> =
    <simple_expression> [ <binary_operands_relational> <simple_expression>  ];
```

### `languages/pascalli/grammar/modules/pascalli_statements.bg`

```bgl
<statement> =
    <compound_statement>
    ,

    <identifier> <after_ident_statement_forking>
    ,
    <goto_statement>
    ,
    <if_statement>
    ,
    <case_statement>
    ,
    <while_statement>
    ,
    <repeat_statement>
    ,
    <loop_control_statement>
    ,
    <for_statement>
    ,
    <new_statement>
    ,
    <dispose_statement>
    ;

<after_ident_statement_forking> =
    ':=' 
    <rvalue>  
    ,
    '(' 
        [ <argument_list>  ]?
        ')' 
    ,
    ":" 
        <statement> 
    ,
    '[' 
    <expression> ']' 
    [ <subscript_continuation> ]               
    ':=' 
    <rvalue> 
    ,
    '.' 
    <identifier> 
    [ <field_access_continuation> ]             
    ':=' 
    <rvalue> 
    ,
    '^' 
    ':=' 
    <rvalue> 
    ,
    empty 
  ;

<compound_statement> =
    'begin' 
    <compound_statement_end_forking>
    ;

<compound_statement_end_forking> =
    'end' 
    ,
    <statement> 
      [ ';' <compound_stmt_continuation> ]
    'end' 
    ;

<compound_stmt_continuation> =
    <statement> 
    ,
    empty 
    ;

<goto_statement> =
    'goto' 
    <identifier> 
    ;

<new_statement> =
    'new' '(' <pointer_variable_reference> ')'
    ;

<dispose_statement> =
    'dispose' '(' <pointer_variable_reference> ')'
    ;

<pointer_variable_reference> =
    <identifier> <after_pointer_variable_name>
    ;

<after_pointer_variable_name> =
    '['
    <expression> ']'
    <lhs_after_subscript>
    ,
    '.'
    <identifier>
    <lhs_after_field>
    ,
    '^'
    <lhs_after_deref>
    ,
    empty
    ;
```

### `languages/pascalli/grammar/modules/pascalli_conditionals.bg`

```bgl
<if_statement> =
    'if'  
    <rvalue> 
    'then' <statement> 
    [ 'else' <statement> 
    ]? 
    ;

<selectors_list> = 
    <cvalue> 
    [ ',' <cvalue>  ]

    ;

<case_statement_item> =
    <selectors_list> ':' <statement> ';' 
    ;

<case_statement> =
    'case'
    <rvalue> 
    'of'
    <case_statement_item> 
    [ <case_statement_item>  ] 
    [ 'otherwise' <statement>  ]?
    'end' 
    ;
```

### `languages/pascalli/grammar/modules/pascalli_loops.bg`

```bgl
<while_statement> =
    'while'  
    <expression> 
    'do' <statement>    
    ;

<repeat_statement> =
    'repeat' 
    <statement> 
    [ ';' <statement>  ] 
    'until' <expression> 
    ;

<loop_control_statement> =

    'break' 
    ,
    'continue' 
    ;

<for_statement> =
    'for' 
    <identifier> 
    ':=' <expression> 
    <step_value_controler>
    <expression> 
    'do' <statement> 
    ;

<step_value_controler> =
    'to' 
    ,
    'down' 'to' 
    ;
```

### `languages/pascalli/grammar/modules/pascalli_declarations.bg`

```bgl
<declaration> =
    <label_declaration>
    ,
    <const_declaration>
    ,
    <type_alias_declaration>
    ,
    <var_declaration>
    ,
    <procedure_declaration>
    ,
    <function_declaration>
    ;

<program_declaration> =
    'program'  
    <identifier> ';' 
    ;

<program_body> =
    <declaration> 
    [ <declaration>  ] 
    <compound_statement> 
    ,
    <compound_statement> 
    ;

<uses_clause> =
    'uses'
    <identifier> 
    [ ',' <identifier>  ]
    ';' 
    ;

<program_sequence> =
    <program_declaration> 
    [ <uses_clause>  ]
    <program_body> 
    ;

<unit_declaration> =
    'unit' 
    <identifier> ';' 
    ;

<interface_proc_header> =
    'procedure' 
    <identifier> <procedure_param_list> 
    ;

<interface_func_header> =
    'function' 
    <identifier> <function_param_list> <type_specification> ';' 
    ;

<interface_declaration> =
    <label_declaration>
    ,
    <const_declaration>
    ,
    <type_alias_declaration>
    ,
    <var_declaration>
    ,
    <interface_proc_header>
    ,
    <interface_func_header>
    ;

<interface_declarations_block> =
    <interface_declaration> 
    [ <interface_declaration>  ] 
    ,
    empty 
    ;

<interface_section> =
    'interface' <interface_declarations_block>
    ;

<implementation_declarations_block> =
    <declaration> 
    [ <declaration>  ] 
    ,
    empty 
    ;

<implementation_section> =
    'implementation' <implementation_declarations_block>
    ;

<initialization_section> =
    'initialization' <compound_statement>
    ;

<finalization_section> =
    'finalization' <compound_statement>
    ;

<unit_sequence> =
    <unit_declaration> 
    [ <uses_clause>  ]
    <interface_section> 
    <implementation_section> 
    [ <initialization_section>  ]
    [ <finalization_section>  ]
    'end' 
    ;
```

### `languages/pascalli/grammar/modules/pascalli_procedures.bg`

```bgl
<procedure_declaration> =
    'procedure'  <identifier> <procedure_param_list> 
    <routine_implementation> 
    ;

<function_declaration> =
    'function'  <identifier> <function_param_list> <type_specification> ';' 
    <routine_implementation> 
    ;

<routine_implementation> =
    'forward' ';' 
    ,
    'external' ';' 
    ,
    empty 
    [ <declaration>  ]  
    <compound_statement>  
    ';'
    ;
```

### `languages/pascalli/grammar/modules/pascalli_parameters.bg`

```bgl
<param_variables_sequence> =
    <identifier> 
    [ ',' <identifier>  ]

    ;

<param_declaration_item> =
    'var' <param_variables_sequence> ':' <type_specification> 
    ,
    'const' <param_variables_sequence> ':' <type_specification> 
    ,
    'out' <param_variables_sequence> ':' <type_specification> 
    ,
    <param_variables_sequence> ':' <type_specification> 
    ;

<param_list> =
    '(' 
    <param_declaration_item> 
    [ ';' <param_declaration_item>  ]
    ')' 
    ;

<procedure_param_list> =
    <param_list>  ';'
    ,
    ';' 
    ;

<function_param_list> =
    <param_list>  ':'
    ,
    ':' 
    ;

<argument_list>  =
    <rvalue> 
    [ ',' <rvalue>  ]

    ;
```

### `languages/pascalli/grammar/modules/pascalli_types.bg`

```bgl
<type_specification> =
    '^' <type_specification> 
    ,
    'integer' 
    ,
    'real' 
    ,
    'string' 
    ,
    'boolean' 
    ,
    'char' 
    ,
    'byte' 
    ,
    'shortint' 
    ,
    'word' 
    ,
    'longword' 
    ,
    'cardinal' 
    ,

    $ 
    ,
    <record_type_spec>
    ,
    <enum_type_spec>
    ,
    <subrange_type_spec>
    ,

    'procedure' 
    [ <param_list>  ] 
    ,

    'function' 
    [ <param_list>  ] ':' <type_specification> 
    ,

    'set' 'of' <type_specification> 
    ,
    'array' '[' <number> '..' <number> ']' 'of' 
    <type_specification> 
    ;

<field_declaration_item> =
    <identifier> ':' 
    <type_specification>
    ;

<record_field_separator> =
    ';'
    ;

<record_type_spec> =
    'record' 
    <field_declaration_item>
    <record_first_field_close>
    ;

<record_first_field_close> =
    <record_field_separator>
    <record_field_list_rest>
    ,
    'end'
    ;

<record_field_list_rest> =
    'end'
    ,
    <field_declaration_item>
    <record_next_field_close>
    ;

<record_next_field_close> =
    <record_field_separator>
    <record_field_list_rest>
    ,
    'end' 
    ;

<enum_type_spec> =
    '(' <identifier> 
    [ ',' <identifier>  ]
    ')' 
    ;

<subrange_type_spec> =
    <number> '..' <number> 
    ;

<type_alias_item> =
    <identifier> '=' 
    <type_specification> ';' 
    ;

<type_alias_declaration> =
    'type' 
    <type_alias_item> 
    [ <type_alias_item>  ]

    ;
```

### `languages/pascalli/grammar/modules/pascalli_variables.bg`

```bgl
<variables_sequence> =
    <identifier> 
    [ ',' <identifier>  ]

    ;

<var_declaration_item> =
    <variables_sequence> ':' <type_specification> ';' 
    ;

<var_declaration> =
    'var' 
    <var_declaration_item> 
    [ <var_declaration_item>  ]

    ;
```

### `languages/pascalli/grammar/modules/pascalli_constants.bg`

```bgl
<const_declaration_item> =
    <identifier> '='  <cvalue> ';' 
    ;

<const_declaration> =
    'const' 
    <const_declaration_item> 
    [ <const_declaration_item>  ]

    ;
```

### `languages/pascalli/grammar/modules/pascalli_labels.bg`

```bgl
<label_declaration> =
    'label' 
    <identifier> 
    [',' <identifier>  ]
    ';' 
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

### `languages/pascalli/grammar/pascalli.bg`

```bnf
<start> ::= <program_sequence> '.'
    | <unit_sequence> '.'
```

### `languages/pascalli/grammar/modules/pascalli_values.bg`

```bnf
<identifier> ::= $ 
    
<number> ::= # 
    
<string> ::= @ 
    
<true> ::= 'true' 
    
<false> ::= 'false' 
    
<cvalue> ::= <number>
    | <string>
    | <true>
    | <false>
    
<lvalue> ::= <identifier>
    
<rvalue> ::= <expression>
```

### `languages/pascalli/grammar/modules/pascalli_arithmetics.bg`

```bnf
<after_ident_operand_forking> ::= '(' 
        <argument_list> 
        ')' 
    | '[' 
        <expression> ']' 
        [ <subscript_continuation> ]                   
    | '.' 
        <identifier> 
        [ <field_access_continuation> ]                
    | '^' 
    | epsilon 
    
<field_access_continuation> ::= '.' 
        <identifier> 
    
<subscript_continuation> ::= '[' 
        <expression> ']' 
    
<set_element> ::= <expression>
    [ '..' <expression> 
    ]
    
<set_element_list> ::= <set_element> 
    [ ',' <set_element>  ]

    
<set_literal> ::= '[' 
    [ <set_element_list>  ]
    ']'
    
<operand> ::= '@' <identifier> 
    | 'nil' 
    | <set_literal>
    | <identifier> <after_ident_operand_forking>
    | <number>
    | <string>
    | <true>
    | <false>
    | '-'  <operand> 
    | '+'  <operand> 
    | 'not'  <operand> 
    | '(' <expression> ')' 
    
<binary_operands_first_priority> ::= '*'   | 
    '/'   | 
    'div' |
    'mod' | 
    'and' |
    'shr' |
    'shl' |
    '<<' |
    '>>' 
<binary_operands_second_priority> ::= '+'   | 
    '-'   | 
    'or'  |
    'xor'  
<binary_operands_relational> ::= '='    |
    '<>'   |
    '<'    |
    '<='   |
    '>'    |
    '>='   |
    'in'   
<factor> ::= <operand>                                  
<term> ::= <factor> [ <binary_operands_first_priority> <factor>  ]
<simple_expression> ::= <term> [ <binary_operands_second_priority> <term>  ]
<expression> ::= <simple_expression> [ <binary_operands_relational> <simple_expression>  ]
```

### `languages/pascalli/grammar/modules/pascalli_statements.bg`

```bnf
<statement> ::= <compound_statement>
    | <identifier> <after_ident_statement_forking>
    | <goto_statement>
    | <if_statement>
    | <case_statement>
    | <while_statement>
    | <repeat_statement>
    | <loop_control_statement>
    | <for_statement>
    | <new_statement>
    | <dispose_statement>
    
<after_ident_statement_forking> ::= ':=' 
    <rvalue>  
    | '(' 
        [ <argument_list>  ]?
        ')' 
    | ":" 
        <statement> 
    | '[' 
    <expression> ']' 
    [ <subscript_continuation> ]               
    ':=' 
    <rvalue> 
    | '.' 
    <identifier> 
    [ <field_access_continuation> ]             
    ':=' 
    <rvalue> 
    | '^' 
    ':=' 
    <rvalue> 
    | epsilon 
  
<compound_statement> ::= 'begin' 
    <compound_statement_end_forking>
    
<compound_statement_end_forking> ::= 'end' 
    | <statement> 
      [ ';' <compound_stmt_continuation> ]
    'end' 
    
<compound_stmt_continuation> ::= <statement> 
    | epsilon 
    
<goto_statement> ::= 'goto' 
    <identifier> 
    
<new_statement> ::= 'new' '(' <pointer_variable_reference> ')'

<dispose_statement> ::= 'dispose' '(' <pointer_variable_reference> ')'

<pointer_variable_reference> ::= <identifier> <after_pointer_variable_name>

<after_pointer_variable_name> ::= '['
    <expression> ']'
    <lhs_after_subscript>
    | '.'
    <identifier>
    <lhs_after_field>
    | '^'
    <lhs_after_deref>
    | epsilon
```

### `languages/pascalli/grammar/modules/pascalli_conditionals.bg`

```bnf
<if_statement> ::= 'if'  
    <rvalue> 
    'then' <statement> 
    [ 'else' <statement> 
    ]? 
    
<selectors_list> ::= <cvalue> 
    [ ',' <cvalue>  ]

    
<case_statement_item> ::= <selectors_list> ':' <statement> ';' 
    
<case_statement> ::= 'case'
    <rvalue> 
    'of'
    <case_statement_item> 
    [ <case_statement_item>  ] 
    [ 'otherwise' <statement>  ]?
    'end'
```

### `languages/pascalli/grammar/modules/pascalli_loops.bg`

```bnf
<while_statement> ::= 'while'  
    <expression> 
    'do' <statement>    
    
<repeat_statement> ::= 'repeat' 
    <statement> 
    [ ';' <statement>  ] 
    'until' <expression> 
    
<loop_control_statement> ::= 'break' 
    | 'continue' 
    
<for_statement> ::= 'for' 
    <identifier> 
    ':=' <expression> 
    <step_value_controler>
    <expression> 
    'do' <statement> 
    
<step_value_controler> ::= 'to' 
    | 'down' 'to'
```

### `languages/pascalli/grammar/modules/pascalli_declarations.bg`

```bnf
<declaration> ::= <label_declaration>
    | <const_declaration>
    | <type_alias_declaration>
    | <var_declaration>
    | <procedure_declaration>
    | <function_declaration>
    
<program_declaration> ::= 'program'  
    <identifier> ';' 
    
<program_body> ::= <declaration> 
    [ <declaration>  ] 
    <compound_statement> 
    | <compound_statement> 
    
<uses_clause> ::= 'uses'
    <identifier> 
    [ ',' <identifier>  ]
    ';' 
    
<program_sequence> ::= <program_declaration> 
    [ <uses_clause>  ]
    <program_body> 
    
<unit_declaration> ::= 'unit' 
    <identifier> ';' 
    
<interface_proc_header> ::= 'procedure' 
    <identifier> <procedure_param_list> 
    
<interface_func_header> ::= 'function' 
    <identifier> <function_param_list> <type_specification> ';' 
    
<interface_declaration> ::= <label_declaration>
    | <const_declaration>
    | <type_alias_declaration>
    | <var_declaration>
    | <interface_proc_header>
    | <interface_func_header>
    
<interface_declarations_block> ::= <interface_declaration> 
    [ <interface_declaration>  ] 
    | epsilon 
    
<interface_section> ::= 'interface' <interface_declarations_block>
    
<implementation_declarations_block> ::= <declaration> 
    [ <declaration>  ] 
    | epsilon 
    
<implementation_section> ::= 'implementation' <implementation_declarations_block>
    
<initialization_section> ::= 'initialization' <compound_statement>
    
<finalization_section> ::= 'finalization' <compound_statement>
    
<unit_sequence> ::= <unit_declaration> 
    [ <uses_clause>  ]
    <interface_section> 
    <implementation_section> 
    [ <initialization_section>  ]
    [ <finalization_section>  ]
    'end'
```

### `languages/pascalli/grammar/modules/pascalli_procedures.bg`

```bnf
<procedure_declaration> ::= 'procedure'  <identifier> <procedure_param_list> 
    <routine_implementation> 
    
<function_declaration> ::= 'function'  <identifier> <function_param_list> <type_specification> ';' 
    <routine_implementation> 
    
<routine_implementation> ::= 'forward' ';' 
    | 'external' ';' 
    | epsilon 
    [ <declaration>  ]  
    <compound_statement>  
    ';'
```

### `languages/pascalli/grammar/modules/pascalli_parameters.bg`

```bnf
<param_variables_sequence> ::= <identifier> 
    [ ',' <identifier>  ]

    
<param_declaration_item> ::= 'var' <param_variables_sequence> ':' <type_specification> 
    | 'const' <param_variables_sequence> ':' <type_specification> 
    | 'out' <param_variables_sequence> ':' <type_specification> 
    | <param_variables_sequence> ':' <type_specification> 
    
<param_list> ::= '(' 
    <param_declaration_item> 
    [ ';' <param_declaration_item>  ]
    ')' 
    
<procedure_param_list> ::= <param_list>  ';'
    | ';' 
    
<function_param_list> ::= <param_list>  ':'
    | ':' 
    
<argument_list> ::= <rvalue> 
    [ ',' <rvalue>  ]
```

### `languages/pascalli/grammar/modules/pascalli_types.bg`

```bnf
<type_specification> ::= '^' <type_specification> 
    | 'integer' 
    | 'real' 
    | 'string' 
    | 'boolean' 
    | 'char' 
    | 'byte' 
    | 'shortint' 
    | 'word' 
    | 'longword' 
    | 'cardinal' 
    | $ 
    | <record_type_spec>
    | <enum_type_spec>
    | <subrange_type_spec>
    | 'procedure' 
    [ <param_list>  ] 
    | 'function' 
    [ <param_list>  ] ':' <type_specification> 
    | 'set' 'of' <type_specification> 
    | 'array' '[' <number> '..' <number> ']' 'of' 
    <type_specification> 
    
<field_declaration_item> ::= <identifier> ':' 
    <type_specification>

<record_field_separator> ::= ';'
    
<record_type_spec> ::= 'record' 
    <field_declaration_item>
    <record_first_field_close>

<record_first_field_close> ::= <record_field_separator>
    <record_field_list_rest>
    | 'end'

<record_field_list_rest> ::= 'end'
    | <field_declaration_item>
    <record_next_field_close>

<record_next_field_close> ::= <record_field_separator>
    <record_field_list_rest>
    | 'end'
    
<enum_type_spec> ::= '(' <identifier> 
    [ ',' <identifier>  ]
    ')' 
    
<subrange_type_spec> ::= <number> '..' <number> 
    
<type_alias_item> ::= <identifier> '=' 
    <type_specification> ';' 
    
<type_alias_declaration> ::= 'type' 
    <type_alias_item> 
    [ <type_alias_item>  ]
```

### `languages/pascalli/grammar/modules/pascalli_variables.bg`

```bnf
<variables_sequence> ::= <identifier> 
    [ ',' <identifier>  ]

    
<var_declaration_item> ::= <variables_sequence> ':' <type_specification> ';' 
    
<var_declaration> ::= 'var' 
    <var_declaration_item> 
    [ <var_declaration_item>  ]
```

### `languages/pascalli/grammar/modules/pascalli_constants.bg`

```bnf
<const_declaration_item> ::= <identifier> '='  <cvalue> ';' 
    
<const_declaration> ::= 'const' 
    <const_declaration_item> 
    [ <const_declaration_item>  ]
```

### `languages/pascalli/grammar/modules/pascalli_labels.bg`

```bnf
<label_declaration> ::= 'label' 
    <identifier> 
    [',' <identifier>  ]
    ';'
```

