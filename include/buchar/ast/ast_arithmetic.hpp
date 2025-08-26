// =============================================
// File: include\buchar\ast\ast_arithmetic.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_AST_ARITHMETIC_HPP
#define BUCHAR_AST_ARITHMETIC_HPP

#include <memory>
#include "ast_kernel.hpp"

namespace buchar::ast {

// -----------------------------------------------------------------------------
// 1) Number Expression AST
// -----------------------------------------------------------------------------
class NumberASTNode : public ReflectableASTNode<NumberASTNode> {
    double Value;
public:
    NumberASTNode() : Value(0.0) {}
    explicit NumberASTNode(double V);
    static void initFieldDescriptors(std::vector<FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// 2) Variable Expression AST
// -----------------------------------------------------------------------------
class VariableASTNode : public ReflectableASTNode<VariableASTNode> {
    std::string Identifier;
public:
    VariableASTNode() : Identifier("") {}
    explicit VariableASTNode(const std::string& Id);
    static void initFieldDescriptors(std::vector<FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// 3) Unary Expression AST
// -----------------------------------------------------------------------------
class UnaryOperatorASTNode : public ReflectableASTNode<UnaryOperatorASTNode> {
    std::string Operator;
    std::unique_ptr<BaseASTNode> Operand;
public:
    UnaryOperatorASTNode() : Operator(""), Operand(nullptr) {}
    UnaryOperatorASTNode(const std::string& op, std::unique_ptr<BaseASTNode> operand);
    static void initFieldDescriptors(std::vector<FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// 4) Binary Expression AST
// -----------------------------------------------------------------------------
class BinaryOperatorASTNode : public ReflectableASTNode<BinaryOperatorASTNode> {
    std::string Operator;
    std::unique_ptr<BaseASTNode> LHS;
    std::unique_ptr<BaseASTNode> RHS;
public:
    BinaryOperatorASTNode() : Operator(""), LHS(nullptr), RHS(nullptr) {}
    BinaryOperatorASTNode(const std::string& op, std::unique_ptr<BaseASTNode> lhs, std::unique_ptr<BaseASTNode> rhs);
    static void initFieldDescriptors(std::vector<FieldDescriptor>& _fields);
};

void registerArithmeticNodes();

} // namespace buchar::ast

#endif // BUCHAR_AST_ARITHMETIC_HPP