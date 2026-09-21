<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Walk Through AST Nodes

This guide explains how to traverse and inspect your AST using the generic traversal API, and how to pretty‑print trees using the reusable `ast_node_print` helper.

---

## Core concept

Your AST nodes inherit from `BaseASTNode` (via `ReflectableASTNode<Derived>`). Every node:

* exposes a reflective list of **field descriptors** (`FieldDescriptor`) created in `initFieldDescriptors`, and
* can be traversed generically via:

```cpp
void BaseASTNode::traverse(IVisitor& v, const TraversalOptions& opt = {}) const;
```

### Visitor interface

Implement `BaseASTNode::IVisitor` to receive callbacks as the traversal walks the tree:

```cpp
struct IVisitor {
  // Called when a node is reached (pre-order). Return Continue / SkipChildren / Stop.
  virtual VisitCtl::Action pre(const BaseASTNode& node, int depth);

  // Called for scalar fields on the current node (strings/numbers), not children.
  virtual void scalar(const BaseASTNode& node, std::string_view field,
                      std::string_view value, int depth);

  // Called for edges to child nodes (one per child field).
  virtual void edge  (const BaseASTNode& node, std::string_view field,
                      const BaseASTNode& child, int depth);

  // Called after all fields/children of the node were processed.
  virtual void post  (const BaseASTNode& node, int depth);
};
```

### Field roles

Each field descriptor may carry a **role** (`FieldRole`):

* `Scalar`: a string/number printed on the node itself,
* `Child`: a pointer to another `BaseASTNode` (an edge in the tree),
* `Auto`: (default) inferred by the traversal (prefers `Child` if a typed getter exists, otherwise `Scalar` if a string getter exists).

You already set roles in your node descriptor initializers, e.g.:

```cpp
_fields.back().role = FieldRole::Scalar; // Operator, Identifier, Value
_fields.back().role = FieldRole::Child;  // LHS, RHS, Operand
```

### Traversal options

`TraversalOptions` lets you filter which fields to visit, limit depth, etc. Ordering follows the order in each node’s descriptor list (no artificial sorting).

```cpp
BaseASTNode::TraversalOptions opt;
opt.fieldFilter = [](const BaseASTNode& node, const FieldDescriptor& f){
  // return false to skip; true to include
  return true;
};
root->traverse(visitor, opt);
```

---

## Pretty printing with `ast_node_print`

For day‑to‑day inspection, use the reusable printer from `ast_node_print.hpp/.cpp`:

```cpp
// Renders a tree like:
// BinaryOperatorASTNode(Operator=+)
// ├─ LHS: VariableASTNode(Identifier=x)
// └─ RHS: UnaryOperatorASTNode(Operator=-)
//    └─ Operand: NumberASTNode(Value=42.000000)
void printAST(const BaseASTNode& root, std::ostream& os, const ASTPrintOptions& opt = {});
```

`ASTPrintOptions`:

* `nameOf`: optional function to supply a node type name. By default, the printer asks `ASTNodeFactory` for the name via `nodeTypeId()` and falls back to `typeid` if needed.
* `fieldFilter`: optional filter (same semantics as traversal’s filter).
* `print`: optional line callback `void(std::string_view)`. If set, the printer calls your callback for each line and **ignores the ostream**.

> The inline summary in parentheses shows **only scalar fields**. Child fields (e.g., `LHS`, `RHS`, `Operand`) are *not* listed there; they are rendered as tree edges.

### Example: manual AST + print

```cpp
#include <iostream>
#include <memory>
#include "AST/ast_arithmetic.hpp"
#include "AST/ast_node_print.hpp"

int main() {
  registerArithmeticNodes();           // also registers names for nodeTypeId()

  // Build: x + (-42)
  auto* num42 = new NumberASTNode(42.0);
  auto* neg   = new UnaryOperatorASTNode("-", num42);
  auto* varX  = new VariableASTNode("x");
  std::unique_ptr<BaseASTNode> root = std::make_unique<BinaryOperatorASTNode>("+", varX, neg);

  ASTPrintOptions opt; // default: use factory for names, no filter, ostream output
  printAST(*root, std::cout, opt);
}
```

### Example: printing from `CodeParser`

```cpp
for (const auto& file : testFiles) {
  codeParser.parseCode(file);
  if (const auto* root = codeParser.root()) {  // read‑only pointer; nullptr if parse failed
    printAST(*root, std::cout);               // or with a Print callback below
  }
}
```

### Using a print callback (e.g., `printf`)

```cpp
#include <cstdio>
static void PrintLine(std::string_view s){ std::printf("%.*s\n", (int)s.size(), s.data()); }

ASTPrintOptions opt;
opt.print = PrintLine;              // printer will call this per line
printAST(*root, std::cout, opt);    // ostream is ignored when opt.print is set
```

> You can also add an overload `printAST(root, opt)` in your project if you prefer not to pass an ostream at all.

---

## Writing your own visitor (quick template)

Sometimes you want custom behavior (e.g., statistics, validation). Here’s a minimal visitor that counts nodes and edges:

```cpp
struct CountVisitor : BaseASTNode::IVisitor {
  size_t nodes = 0, edges = 0;
  BaseASTNode::VisitCtl::Action pre(const BaseASTNode&, int) override { ++nodes; return BaseASTNode::VisitCtl::Continue; }
  void edge(const BaseASTNode&, std::string_view, const BaseASTNode&, int) override { ++edges; }
};

CountVisitor cv;
root->traverse(cv);
std::cout << "nodes=" << cv.nodes << ", edges=" << cv.edges << "\n";
```

---

## Naming nodes

* Each node class gets a **runtime type id** via `Derived::staticTypeId()` / `nodeTypeId()`.
* When you register a node with `ASTNodeTypeRegistry<T>::registerType("Name")`, the `ASTNodeFactory` stores the mapping `id → "Name"`.
* The printer uses that mapping by default, so names stay consistent across your tools.

If you want to override naming (e.g., shorten names), supply `ASTPrintOptions::nameOf`.

---

## Ownership & lifetime recap

* Child links in nodes are `std::unique_ptr<BaseASTNode>`.
* `CodeParser` owns the root via `std::unique_ptr<BaseASTNode> rootNode;`.
* After each `parseCode(...)`, you can get a **read‑only** view with `parser.root()` or a **mutable handle** with `parser.rootHandle()` if you need to replace the root after a transformation.
* If you build trees through `ASTComputer`, use its `take(Register)` (or `release(Register)`) to transfer ownership out of a register safely.

---

## Troubleshooting

* **I see child field names inside parentheses.** Ensure those fields’ descriptors are marked `FieldRole::Child`. The printer’s inline summary only includes `Scalar` fields.
* **I want to hide specific fields from output.** Provide `ASTPrintOptions::fieldFilter` and return `false` for those descriptors.
* **No node names printed?** Make sure you called your node registration (e.g., `registerArithmeticNodes()`) before printing so the factory knows the `id → name` mapping.

---

## See also

* `ast_kernel.hpp/.cpp` — traversal API and reflection
* `ast_node_print.hpp/.cpp` — the reusable pretty printer
* `ast_node_factory.hpp/.cpp` — id↔name mapping used by the printer
* `ast_arithmetic.hpp/.cpp` — example node types with descriptor roles
