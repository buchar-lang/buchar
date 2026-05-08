// =============================================
// File: languages\buchar\ast\include\bucle\langs\buchar\ast\buchar_arithmetic.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef BUCLE_LANGUAGES_BUCHAR_AST_ARITHMETIC_HPP
#define BUCLE_LANGUAGES_BUCHAR_AST_ARITHMETIC_HPP

#include <memory>
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>     // BaseASTNode, ReflectableASTNode, FieldDescriptor, FieldRole
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>    // LangRegistrar (prefix helper)

namespace bucle::langs::buchar::ast {

// -----------------------------------------------------------------------------
// 1) Number Expression AST
// -----------------------------------------------------------------------------
class NumberASTNode : public ::bucle::ast::ReflectableASTNode<NumberASTNode> {
    double Value;
public:
    NumberASTNode() : Value(0.0) {}
    explicit NumberASTNode(double V);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// 2) Variable Expression AST
// -----------------------------------------------------------------------------
class VariableASTNode : public ::bucle::ast::ReflectableASTNode<VariableASTNode> {
    std::string Identifier;
public:
    VariableASTNode() : Identifier("") {}
    explicit VariableASTNode(const std::string& Id);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// 3) Unary Expression AST
// -----------------------------------------------------------------------------
class UnaryOperatorASTNode : public ::bucle::ast::ReflectableASTNode<UnaryOperatorASTNode> {
    std::string Operator;
    std::unique_ptr<BaseASTNode> Operand;
public:
    UnaryOperatorASTNode() : Operator(""), Operand(nullptr) {}
    UnaryOperatorASTNode(const std::string& op, std::unique_ptr<BaseASTNode> operand);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// 4) Binary Expression AST
// -----------------------------------------------------------------------------
class BinaryOperatorASTNode : public ::bucle::ast::ReflectableASTNode<BinaryOperatorASTNode> {
    std::string Operator;
    std::unique_ptr<BaseASTNode> LHS;
    std::unique_ptr<BaseASTNode> RHS;
public:
    BinaryOperatorASTNode() : Operator(""), LHS(nullptr), RHS(nullptr) {}
    BinaryOperatorASTNode(const std::string& op, std::unique_ptr<BaseASTNode> lhs, std::unique_ptr<BaseASTNode> rhs);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);
};

// New: if 'reg' is provided, also register prefixed names via reg.add<>().
void registerArithmeticNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::buchar::ast

#endif // BUCLE_LANGUAGES_BUCHAR_AST_ARITHMETIC_HPP
