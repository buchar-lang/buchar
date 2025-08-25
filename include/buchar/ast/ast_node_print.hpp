// =============================================
// File: ast_node_print.hpp
// =============================================

#ifndef BUCHAR_AST_NODE_PRINT_HPP
#define BUCHAR_AST_NODE_PRINT_HPP

#include <functional>
#include <iosfwd>
#include <string>
#include <string_view>
#include "ast_kernel.hpp"

namespace buchar::ast {

// Optional node-name provider; if missing we fall back to ASTNodeFactory or typeid.
using NodeNameProvider = std::function<std::string(const BaseASTNode&)>;
// Print callback: called once per *line* (without a trailing newline added by us).
using PrintFn          = std::function<void(std::string_view)>;

struct ASTPrintOptions {
    // If provided, used to render node class names.
    NodeNameProvider nameOf;

    // Optional filter to hide certain fields (by node + descriptor).
    std::function<bool(const BaseASTNode&, const FieldDescriptor&)> fieldFilter;

    // If provided, used to emit lines. If absent, we write to the ostream passed to printAST.
    PrintFn print;
};

// Print the AST like:
// BinaryOperatorASTNode(Operator=+)
// ├─ LHS: VariableASTNode(Identifier=x)
// └─ RHS: UnaryOperatorASTNode(Operator=-)
//    └─ Operand: NumberASTNode(Value=42.000000)
void printAST(const BaseASTNode& root, const ASTPrintOptions& opt = {});

} // namespace buchar::ast

#endif // BUCHAR_AST_NODE_PRINT_HPP
