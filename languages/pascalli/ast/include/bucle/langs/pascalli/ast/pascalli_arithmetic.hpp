// =============================================
// File: languages\pascalli\ast\include\bucle\langs\pascalli\ast\pascalli_arithmetic.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGUAGES_PASCALLI_AST_ARITHMETIC_HPP
#define BUCLE_LANGUAGES_PASCALLI_AST_ARITHMETIC_HPP

#include <memory>
#include <bucle/ast/ast_kernel.hpp>     // BaseASTNode, ReflectableASTNode, FieldDescriptor, FieldRole
#include <bucle/ast/lang_scoped.hpp>    // LangRegistrar (prefix helper)

#include <bucle/langs/pascalli/ast/accept_hook.hpp> 

namespace bucle::langs::pascalli::ast {

// -----------------------------------------------------------------------------
// Unary Expression AST
// -----------------------------------------------------------------------------
class UnaryOperatorASTNode : public ::bucle::ast::ReflectableASTNode<UnaryOperatorASTNode> {
    std::string oper;
    std::unique_ptr<BaseASTNode> OPERAND;
public:
    UnaryOperatorASTNode() : oper(""), OPERAND(nullptr) {}
    UnaryOperatorASTNode(const std::string& op, std::unique_ptr<BaseASTNode> operand);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_oper() const noexcept { return oper; }
    const BaseASTNode* get_OPERAND() const noexcept { return OPERAND.get(); }

    // Route accept() to IPascalliVisitor if the visitor supports Pascalli
    PASCALLI_ACCEPT()
};

// -----------------------------------------------------------------------------
// Binary Expression AST
// -----------------------------------------------------------------------------
class BinaryOperatorASTNode : public ::bucle::ast::ReflectableASTNode<BinaryOperatorASTNode> {
    std::string oper;
    std::unique_ptr<BaseASTNode> LHS;
    std::unique_ptr<BaseASTNode> RHS;
public:
    BinaryOperatorASTNode() : oper(""), LHS(nullptr), RHS(nullptr) {}
    BinaryOperatorASTNode(const std::string& op, std::unique_ptr<BaseASTNode> lhs, std::unique_ptr<BaseASTNode> rhs);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_oper() const noexcept { return oper; }
    const BaseASTNode* get_LHS() const noexcept { return LHS.get(); }
    const BaseASTNode* get_RHS() const noexcept { return RHS.get(); }

    // Route accept() to IPascalliVisitor if the visitor supports Pascalli
    PASCALLI_ACCEPT()
};

// -----------------------------------------------------------------------------
// Registration of all AST nodes in this module
// -----------------------------------------------------------------------------
void registerArithmeticNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::pascalli::ast

#endif // BUCLE_LANGUAGES_PASCALLI_AST_ARITHMETIC_HPP
