# BUCHAR AST Node Reference

The exact field list is in `languages/buchar/ast/buchar_ast.json`.

## Program and Lists

* `ProgramASTNode`
* `UsesDeclarationASTNode`
* `ModuleDeclarationASTNode`
* `InitializationBlockASTNode`
* `FinalizationBlockASTNode`
* `SequenceItemASTNode`

## Literals

* `NumberLiteralASTNode`
* `StringLiteralASTNode`
* `BoolLiteralASTNode`
* `IdentifierASTNode`

## Expressions

* `UnaryOpASTNode`
* `BinaryOpASTNode`
* `CallASTNode`
* `ArgItemASTNode`
* `TupleLiteralASTNode`
* `TupleUnpackASTNode`
* `MemberExprASTNode`
* `SubscriptASTNode`
* `ArrayLiteralASTNode`
* `ArrayConstructorASTNode`
* `ListConstructorASTNode`
* `SetConstructorASTNode`

## Types

* `PrimitiveTypeASTNode`
* `FixedStringTypeASTNode`
* `QuantityTypeASTNode`
* `QuantityArrayTypeASTNode`
* `ExpressionTypeASTNode`
* `TupleTypeASTNode`
* `DefTypeSpecASTNode`
* `ArrayTypeASTNode`
* `DynArrayTypeASTNode`
* `StaticArrayTypeASTNode`
* `ViewTypeASTNode`
* `ListTypeASTNode`
* `SetTypeASTNode`

## Dimensions and Units

* `DimNameASTNode`
* `DimBinaryOpASTNode`
* `DimUnaryOpASTNode`
* `DimPowerASTNode`
* `PrefixDeclASTNode`
* `DimNumberASTNode`
* `UsingDeclASTNode`
* `RebaseDeclASTNode`
* `ShowDeclASTNode`
* `RulesDeclASTNode`
* `ConversionRuleASTNode`

## Declarations

* `LetValueDeclASTNode`
* `LetSymbolicDeclASTNode`
* `VarValueDeclASTNode`
* `GroupedValueDeclASTNode`
* `DefFunctionDeclASTNode`
* `FormalParamASTNode`
* `DefParamASTNode`
* `BasedimDeclASTNode`
* `BaseNameItemASTNode`
* `DimDeclASTNode`
* `UnitDeclASTNode`

## Record and Type Nodes

* `TypeDeclASTNode`
* `RecordTypeBodyASTNode`
* `FieldDeclASTNode`

## Symbolic Nodes

`SymDiffASTNode`, `SymSimplifyASTNode`, `SymExpandASTNode`,
`SymFactorASTNode`, `SymCanonicalASTNode`, `SymIntegrateASTNode`,
`SymSubstituteASTNode`, `SymSeriesASTNode`, `SymTextASTNode`,
`SymLatexASTNode`, `SymUnitsASTNode`, `SymDimensionASTNode`,
`SymEvalASTNode`, and `SymBindingItemASTNode`.

## Statements

`AssignmentASTNode`, `IfASTNode`, `WhileASTNode`, `ForASTNode`,
`WithASTNode`, `ReturnASTNode`, `StmtItemASTNode`, `RangeExprASTNode`,
`LoopControlASTNode`, `AugAssignASTNode`, `MatchASTNode`, and
`CaseItemASTNode`.
