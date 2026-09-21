// =============================================
// File: include\bucle\ast\ast_node_print.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_AST_NODE_PRINT_HPP
#define BUCLE_AST_NODE_PRINT_HPP

#include <functional>
#include <iosfwd>
#include <string>
#include <string_view>
#include "ast_kernel.hpp"
#include <bucle/compiler/frontend/lexer/token_names.hpp> // for token_id_name()

namespace bucle::ast {

// Optional node-name provider; if missing we fall back to ASTNodeFactory or typeid.
using NodeNameProvider = std::function<std::string(const BaseASTNode&)>;
// Print callback: called once per *line* (without a trailing newline added by us).
using PrintFn          = std::function<void(std::string_view)>;

struct ASTPrintOptions {
    // If provided, used to render node class names.
    NodeNameProvider nameOf;

    // Optional token name table to render terminal names like TK_PLUS.
    // If null, we fall back to built-ins or "TK_<id>".
    const bucle::lex::TokenNameIndex* tokenNames = nullptr;

    // Optional filter to hide certain fields (by node + descriptor).
    std::function<bool(const BaseASTNode&, const FieldDescriptor&)> fieldFilter;

    // If provided, used to emit lines. If absent, we write to the ostream passed to printAST.
    PrintFn print;

    // When false, print only the root line (no children). Default: true.
    bool printChild = true;

    // When true, flatten chains formed by nodes that have two child fields
    // named "item" and "next" (case-insensitive). Only ITEM subtrees are printed;
    // NEXT links are followed but not printed as nodes.
    bool flattenSequenceChains = false;

    // Case-insensitive field names used to detect the sequence pattern.
    // You can change these if your descriptors use different spellings.
    std::string seqItemField = "item";
    std::string seqNextField = "next";
};

// Print the AST like:
// BinaryOperatorASTNode(Operator=+)
// ├─ LHS: VariableASTNode(Identifier=x)
// └─ RHS: UnaryOperatorASTNode(Operator=-)
//    └─ Operand: NumberASTNode(Value=42.000000)
void printAST(const BaseASTNode& root, const ASTPrintOptions& opt = {});

// Convenience wrapper that enables sequence-chain flattening.
inline void printASTFlattened(const BaseASTNode& root, ASTPrintOptions opt = {}) {
    opt.flattenSequenceChains = true;
    printAST(root, opt);
}
    
} // namespace bucle::ast

#endif // BUCLE_AST_NODE_PRINT_HPP
