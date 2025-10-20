// =============================================
// File: include\buchar\ast\ast_node_print.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_AST_NODE_PRINT_HPP
#define BUCHAR_AST_NODE_PRINT_HPP

#include <functional>
#include <iosfwd>
#include <string>
#include <string_view>
#include "ast_kernel.hpp"
#include <buchar/lexer/token_names.hpp> // for token_id_name()

namespace buchar::ast {

// Optional node-name provider; if missing we fall back to ASTNodeFactory or typeid.
using NodeNameProvider = std::function<std::string(const BaseASTNode&)>;
// Print callback: called once per *line* (without a trailing newline added by us).
using PrintFn          = std::function<void(std::string_view)>;

struct ASTPrintOptions {
    // If provided, used to render node class names.
    NodeNameProvider nameOf;

    // Optional token name table to render terminal names like TK_PLUS.
    // If null, we fall back to built-ins or "TK_<id>".
    const buchar::lex::TokenNameIndex* tokenNames = nullptr;

    // Optional filter to hide certain fields (by node + descriptor).
    std::function<bool(const BaseASTNode&, const FieldDescriptor&)> fieldFilter;

    // If provided, used to emit lines. If absent, we write to the ostream passed to printAST.
    PrintFn print;

    // When false, print only the root line (no children). Default: true.
    bool printChild = true;
};

// Print the AST like:
// BinaryOperatorASTNode(Operator=+)
// ├─ LHS: VariableASTNode(Identifier=x)
// └─ RHS: UnaryOperatorASTNode(Operator=-)
//    └─ Operand: NumberASTNode(Value=42.000000)
void printAST(const BaseASTNode& root, const ASTPrintOptions& opt = {});

} // namespace buchar::ast

#endif // BUCHAR_AST_NODE_PRINT_HPP
