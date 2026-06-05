# BUCHAR Syntax to AST Mapping

The grammar constructs AST nodes directly. The AST schema in
`languages/buchar/ast/buchar_ast.json` is the authoritative field contract.

## Common Lists

Comma-separated and statement/declaration chains are represented with
`SequenceItemASTNode`, `ArgItemASTNode`, `StmtItemASTNode`, or node-specific
`NEXT` fields.

## Declaration Mapping

| Syntax | AST Node |
| --- | --- |
| `let a: T = v;` | `LetValueDeclASTNode` |
| `var a: T = v;` | `VarValueDeclASTNode` |
| `let a, b: T = x, y;` | `GroupedValueDeclASTNode(mutability="let")` |
| `var a, b: T = x, y;` | `GroupedValueDeclASTNode(mutability="var")` |
| `let (a, b) := value;` | `TupleUnpackASTNode(declare="true", mutability="let")` |
| `var (a, b) := value;` | `TupleUnpackASTNode(declare="true", mutability="var")` |
| `def f(...): ... .` | `DefFunctionDeclASTNode` |

## Expression Mapping

| Syntax | AST Node |
| --- | --- |
| numeric, string, boolean literals | `NumberLiteralASTNode`, `StringLiteralASTNode`, `BoolLiteralASTNode` |
| identifier | `IdentifierASTNode` |
| `f(args...)` | `CallASTNode` |
| `obj.member` or `obj.member(args...)` | `MemberExprASTNode` |
| `a[i, j]` | `SubscriptASTNode(INDICES)` |
| `(a, b, c)` | `TupleLiteralASTNode` |
| `[a, b, c]` | `ArrayLiteralASTNode` |
| unary/binary operators | `UnaryOpASTNode`, `BinaryOpASTNode` |

## Statement Mapping

Assignments use `AssignmentASTNode`; augmented assignments use
`AugAssignASTNode`; control flow maps to `IfASTNode`, `WhileASTNode`,
`ForASTNode`, `LoopControlASTNode`, and `MatchASTNode`.
