// =============================================
// File: languages\pascalli\ast\include\buchar\langs\pascalli\ast\pascalli_arithmetic.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_LANGUAGES_PASCALLI_AST_ARITHMETIC_HPP
#define BUCHAR_LANGUAGES_PASCALLI_AST_ARITHMETIC_HPP

#include <memory>
#include <buchar/ast/ast_kernel.hpp>     // BaseASTNode, ReflectableASTNode, FieldDescriptor, FieldRole
#include <buchar/ast/lang_scoped.hpp>    // LangRegistrar (prefix helper)

namespace buchar::langs::pascalli::ast {

// -----------------------------------------------------------------------------
// Unary Expression AST
// -----------------------------------------------------------------------------
class UnaryOperatorASTNode : public ::buchar::ast::ReflectableASTNode<UnaryOperatorASTNode> {
    std::string Operator;
    std::unique_ptr<BaseASTNode> Operand;
public:
    UnaryOperatorASTNode() : Operator(""), Operand(nullptr) {}
    UnaryOperatorASTNode(const std::string& op, std::unique_ptr<BaseASTNode> operand);
    static void initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// Binary Expression AST
// -----------------------------------------------------------------------------
class BinaryOperatorASTNode : public ::buchar::ast::ReflectableASTNode<BinaryOperatorASTNode> {
    std::string Operator;
    std::unique_ptr<BaseASTNode> LHS;
    std::unique_ptr<BaseASTNode> RHS;
public:
    BinaryOperatorASTNode() : Operator(""), LHS(nullptr), RHS(nullptr) {}
    BinaryOperatorASTNode(const std::string& op, std::unique_ptr<BaseASTNode> lhs, std::unique_ptr<BaseASTNode> rhs);
    static void initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields);
};

// New: if 'reg' is provided, also register prefixed names via reg.add<>().
void registerArithmeticNodes(::buchar::ast::LangRegistrar* reg);

} // namespace buchar::langs::pascalli::ast

#endif // BUCHAR_LANGUAGES_PASCALLI_AST_ARITHMETIC_HPP
