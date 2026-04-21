# AST Generation Contract - Phase 1

This document defines the first implementation contract for:

```text
bucle gen ast --language <lang>
```

The purpose of Phase 1 is narrow:

* generate the repetitive AST scaffolding for a language into `out/generated/languages/<lang>/ast`
* keep the stable language AST tree under `languages/<lang>/ast` untouched
* prove that the generated AST can match the current handwritten Pascalli AST structure closely enough to be compiled and compared

Phase 1 is intentionally limited to AST scaffolding. It does not yet include semantic generation, Dev/Stable AST source-mode switching in CMake, or AST submission into the stable tree.

## 1. Design goals

The Phase 1 AST contract should:

* stay source-oriented rather than lowering-oriented
* describe node structure in a C++-independent way
* generate the repetitive parts of AST implementation
* remain generic enough for more than just Pascalli
* generate the language visitor scaffolding needed by semantic passes, lowerers, printers, and other tools

The contract should not:

* encode language semantics directly
* encode BIR or LLVM lowering policy
* require every language to share the same surface syntax model

## 2. Entry points

The language manifest remains the entry point, but the detailed AST contract lives in a dedicated file.

Example manifest fragment:

```json
{
  "language": "pascalli",
  "ast": {
    "enabled": true,
    "main": "languages/pascalli/ast/pascalli_ast.json",
    "outRoot": "out/generated/languages/pascalli/ast"
  }
}
```

Phase 1 assumes:

* `manifest.json` points to the AST contract file
* `bucle gen ast` reads the manifest
* the detailed AST contract is stored in `<lang>_ast.json`

## 3. Contract split

The AST generation contract is split into two concerns.

### 3.1 AST Engine-facing structure

This part describes what the node is and how it is reflected for the AST Engine and generic AST tooling.

It must support:

* node class name
* batch / module name
* scalar field names and scalar field types
* child node field names
* optional field roles or metadata
* optional defaults
* registration name

### 3.2 Visitor / pass-facing structure

This part describes what must be generated so AST users can traverse the language tree in a typed way.

It must support:

* forward declarations of all generated node classes
* a generated language visitor interface with typed `visit(const NodeType&)` overloads
* batch and language registry wiring
* stable generated node names so lowering and semantic passes can rely on them

This is important because the AST generation contract must support not only AST creation, but also:

* semantic passes
* lowering visitors
* printers and dumpers
* future language-specific analysis tools

## 4. Phase 1 generated outputs

For a language `<lang>`, Phase 1 should generate:

* batch headers under:
  * `out/generated/languages/<lang>/ast/include/...`
* batch sources under:
  * `out/generated/languages/<lang>/ast/src/...`
* a generated language registry source
* a generated visitor forward-declaration / typed visitor header

The generated AST should cover the repetitive parts only:

* class declarations
* private storage fields
* constructors
* getters
* `initFieldDescriptors(...)`
* batch registration functions
* typed visitor declarations

Phase 1 may still keep some support files handwritten, such as:

* `accept_hook.hpp`
* `registry.hpp`
* custom language helper headers

## 5. Minimal JSON schema shape

Phase 1 does not need a heavy schema system. A stable JSON shape is enough.

Recommended top-level shape:

```json
{
  "language": "pascalli",
  "cppNamespace": "bucle::langs::pascalli::ast",
  "visitorNamespace": "bucle::langs::pascalli::lowering",
  "visitorName": "IPascalliVisitor",
  "acceptHookHeader": "bucle/langs/pascalli/ast/accept_hook.hpp",
  "batches": [
    {
      "name": "pascalli_values",
      "registerFunction": "registerValuesNodes",
      "nodes": []
    }
  ]
}
```

## 6. Node definition contract

Each node definition should look conceptually like this:

```json
{
  "name": "BinaryOperatorASTNode",
  "registrationName": "BinaryOperatorASTNode",
  "fields": [
    { "name": "oper", "kind": "scalar", "type": "string" },
    { "name": "LHS",  "kind": "child" },
    { "name": "RHS",  "kind": "child" }
  ]
}
```

### Field kinds

Phase 1 should support exactly two field kinds:

* `scalar`
* `child`

### Scalar types

Phase 1 should support only the scalar types already needed by Pascalli:

* `string`
* `bool`
* `double`
* `int64`

If Pascalli only needs `string`, `bool`, and `double` initially, that is enough for the first generator implementation.

### Child fields

A child field means:

* private storage type in generated C++ is `std::unique_ptr<BaseASTNode>`
* getter returns `const BaseASTNode*`

Phase 1 does not yet need:

* arrays of children
* optional-vs-required validation rules
* typed child node classes
* inheritance between AST node classes

## 7. Generated C++ obligations per node

Each generated node class must produce:

* class declaration inheriting `::bucle::ast::ReflectableASTNode<NodeType>`
* private storage fields
* default constructor
* value constructor with fields in declared order
* scalar and child getters
* `static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);`
* `PASCALLI_ACCEPT()` or the language-configured accept hook macro

The generated `initFieldDescriptors(...)` must preserve the current reflective behavior expected by:

* AST Engine execution
* AST node printing
* semantic passes
* lowering

## 8. Generated visitor contract

The generator should also emit language visitor scaffolding.

Phase 1 visitor generation should produce:

* forward declarations of all generated node classes
* a typed visitor interface:
  * derives from `::bucle::ast::IAstVisitor`
  * declares `visit(const NodeType&)` for every generated node

This is a key part of the contract, because it keeps the generated AST usable by:

* semantic passes
* lowering visitors
* AST printers/dumpers
* future tooling

The generator should not assume that lowering is the only user of the visitor surface.

## 9. Phase 1 non-goals

Phase 1 intentionally does not include:

* semantic generation
* Dev/Stable AST source selection in CMake
* AST submission into `languages/<lang>/ast`
* custom code injection blocks inside generated nodes
* non-flat AST inheritance schemes
* advanced field kinds such as child arrays or variants

Those can be added in later phases after the MVP is proven.

## 10. Recommended first Pascalli subset

The first generator implementation should target only a small Pascalli subset:

* `pascalli_values`
* `pascalli_arithmetic`
* `pascalli_statements`

That subset is enough to validate:

* scalar fields
* child fields
* registration generation
* visitor generation
* compatibility with current semantic/lowering infrastructure

After that, the remaining Pascalli AST batches can be brought under generation incrementally.

## 11. Example Phase 1 Pascalli AST contract

```json
{
  "language": "pascalli",
  "cppNamespace": "bucle::langs::pascalli::ast",
  "visitorNamespace": "bucle::langs::pascalli::lowering",
  "visitorName": "IPascalliVisitor",
  "acceptHookHeader": "bucle/langs/pascalli/ast/accept_hook.hpp",
  "acceptHookMacro": "PASCALLI_ACCEPT",
  "batches": [
    {
      "name": "pascalli_values",
      "registerFunction": "registerValuesNodes",
      "nodes": [
        {
          "name": "IdentifierASTNode",
          "fields": [
            { "name": "identifier", "kind": "scalar", "type": "string" },
            { "name": "role",       "kind": "scalar", "type": "string" }
          ]
        },
        {
          "name": "NumberASTNode",
          "fields": [
            { "name": "value", "kind": "scalar", "type": "double" }
          ]
        },
        {
          "name": "StringASTNode",
          "fields": [
            { "name": "text", "kind": "scalar", "type": "string" }
          ]
        },
        {
          "name": "BooleanASTNode",
          "fields": [
            { "name": "value", "kind": "scalar", "type": "bool" }
          ]
        }
      ]
    },
    {
      "name": "pascalli_arithmetic",
      "registerFunction": "registerArithmeticNodes",
      "nodes": [
        {
          "name": "UnaryOperatorASTNode",
          "fields": [
            { "name": "oper",    "kind": "scalar", "type": "string" },
            { "name": "OPERAND", "kind": "child" }
          ]
        },
        {
          "name": "BinaryOperatorASTNode",
          "fields": [
            { "name": "oper", "kind": "scalar", "type": "string" },
            { "name": "LHS",  "kind": "child" },
            { "name": "RHS",  "kind": "child" }
          ]
        }
      ]
    },
    {
      "name": "pascalli_statements",
      "registerFunction": "registerStatementsNodes",
      "nodes": [
        {
          "name": "CompoundStatementASTNode",
          "fields": [
            { "name": "STATEMENTS", "kind": "child" }
          ]
        },
        {
          "name": "AssignmentStatementASTNode",
          "fields": [
            { "name": "LHS", "kind": "child" },
            { "name": "RHS", "kind": "child" }
          ]
        },
        {
          "name": "GotoStatementASTNode",
          "fields": [
            { "name": "LABEL", "kind": "child" }
          ]
        }
      ]
    }
  ]
}
```

## 12. Acceptance criteria for Phase 1

Phase 1 is complete when:

* `bucle gen ast --language pascalli` reads the manifest and AST contract
* generated AST files appear under `out/generated/languages/pascalli/ast`
* the generated files are structurally equivalent to the first selected handwritten Pascalli AST batches
* the generated visitor scaffolding is usable by existing typed visitors
* the stable language tree remains unchanged until a later `submit ast` phase is introduced
