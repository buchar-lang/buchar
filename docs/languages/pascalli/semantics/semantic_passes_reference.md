<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Semantic Passes Reference

## Sources of Truth

* `languages/pascalli/interface/src/pascalli_control_panel.cpp`
* `languages/pascalli/sem/src/passes.cpp`
* `languages/pascalli/sem/src/module_resolution_pass.cpp`
* `languages/pascalli/sem/pascalli_sem.json`

## Registered Pass Aliases

| Public name | Factory name | Role |
| --- | --- | --- |
| `resolve-uses` | `PascalliModuleResolutionAST` | Resolve `uses` units and inject imported declarations. |
| `build-scopes` | `PascalliBuildScopesAST` | Create and attach AST-owned scopes. |
| `collect-decls` | `PascalliCollectDeclsAST` | Declare symbols into their owning scopes. |
| `resolve-names` | `PascalliResolveNamesAST` | Bind identifier uses to symbols. |
| `resolve-builtins` | `PascalliResolveBuiltinsAST` | Bind builtin calls and builtin value identifiers. |
| `resolve-types` | `PascalliResolveTypesAST` | Resolve types, constants, value categories, calls, and operators. |
| `validate-contracts` | `PascalliValidateContractsAST` | Validate call arguments and assignment compatibility after type resolution. |
| `validate-function-names` | `PascalliValidateFunctionNamesAST` | Refuse a function that takes arguments named without them. |
| `wire-uses` | `PascalliResolveNamesAST` | Compatibility alias. |

## `resolve-uses`

`PascalliModuleResolutionAST` is a handwritten AST pass. It reads the root
`USES` field, resolves each unit relative to `sem.sourceFilePath`, parses the
unit through the Pascalli provider, recursively resolves its `uses` clauses, and
injects exported declarations into unit scopes.

It writes:

* `sem.unitScopes`
* `sem.unitFilePaths`
* `sem.unitInitNames`
* `sem.unitFinalNames`
* `sem.unitInitSet`
* `sem.unitFinalSet`
* external `sem::Symbol` objects for exported procedures, functions, variables,
  constants, and type aliases

Missing units, parse failures, unavailable providers, and circular dependencies
are reported through `sem.errors`.

## `build-scopes`

This generated AST pass seeds builtin types and walks preorder. It creates:

* a `Global` scope for `ProgramDeclarationASTNode`;
* a `Routine` scope for each `ProcedureDeclarationASTNode`;
* a `Routine` scope for each `FunctionDeclarationASTNode`;
* a `Block` scope for each `CompoundStatementASTNode`.

The pass records `sem.owningScope` for nodes so later passes can resolve names
relative to the correct lexical scope.

## `collect-decls`

This generated AST pass declares language symbols:

* procedure declarations as `Procedure`;
* function declarations as `Function`;
* parameter declaration items as `Parameter`;
* variable declaration items as `Variable`;
* const declaration items as `Constant`;
* label declaration blocks as `Label`;
* type alias declaration items as type aliases;
* enum values from `EnumTypeASTNode`.

It writes `declaredSymbol` and `resolvedSymbol` entries for declaration-site
identifiers. Forward procedure and function declarations are marked on the
symbol when the implementation item text is `forward`.

## `resolve-names`

This generated AST pass binds identifier uses. It skips declaration-site roles
and identifiers that were already resolved by declaration collection or builtin
binding. Binding starts from the node's `owningScope` and uses the shared
semantic name canonicalization policy.

The pass intentionally skips roles such as `program_name`, `procedure_name`,
`function_name`, `variable_declaration`, `parameter`, `const_declaration`,
`label_declaration`, `field_name_declaration`, `field_name`, and
`enum_value_declaration`.

## `resolve-builtins`

This generated AST pass binds:

* `ProcedureCallStatementASTNode.CALLEE` through the `builtins` table;
* `FunctionCallASTNode.CALLEE` through the `builtins` table;
* `IdentifierASTNode` values through the `valueBuiltins` table.

It only uses builtin binding when no user symbol has already been resolved.

## `resolve-types`

This generated AST pass walks children before processing each node. It resolves
type specs, expression types, declaration types, constants, calls, and
operators. Important node families include:

* `TypeSpecificationItemASTNode`, array, record, enum, subrange, set, pointer,
  procedure-type, and function-type specs;
* dereference, address-of, nil, `new`, and `dispose`;
* number, string, and boolean literals;
* identifiers, array access, field access, set ranges, and set literals;
* parameter, variable, const, procedure, and function declarations;
* unary and binary operators;
* function calls, procedure calls, and assignment value categories.

The pass calls Pascalli hooks for set declaration typing and binary operator
typing, routine type construction, and forward-declaration handling. It also
checks that non-forward routine definitions match previous forward declarations.

## `validate-contracts`

This generated postorder pass runs after `resolve-types`. It re-establishes
function-call result types where required, compares actual and formal argument
counts before validating individual arguments, and applies PASCALLI assignment
compatibility. Function-name result assignments are checked against the
declared return type here, after every routine signature is available.

## `validate-function-names`

This generated postorder pass runs after `validate-contracts`, which types a
function's name as the function itself where a function value is expected:
a routine argument and the source of an assignment to a routine. Anywhere
else a bare function name is a call of it, so a function that takes
arguments, named alone as a value or a pointer base, is reported as a call
without its arguments. Inside its own body the name is the result variable.

Pascalli has seven JSON semantic passes (`build_scopes`, `collect_decls`,
`resolve_names`, `resolve_builtins`, `resolve_types`, `validate_contracts`,
and `validate_function_names`) plus the handwritten `resolve-uses` bridge
pass. The bridge is not a JSON pass.
