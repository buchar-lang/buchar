// =============================================
// File: languages\pascalli\ast\include\bucle\langs\pascalli\ast\pascalli_arithmetic.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_ARITHMETIC_HPP
#define LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_ARITHMETIC_HPP

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>
#include <bucle/langs/pascalli/ast/accept_hook.hpp>

namespace bucle::langs::pascalli::ast {

class UnaryOperatorASTNode : public ::bucle::ast::ReflectableASTNode<UnaryOperatorASTNode> {
    std::string oper;
    std::unique_ptr<::bucle::ast::BaseASTNode> OPERAND;
public:
    UnaryOperatorASTNode() : oper(""), OPERAND(nullptr) {}
    UnaryOperatorASTNode(const std::string& oper, std::unique_ptr<::bucle::ast::BaseASTNode> OPERAND);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_oper() const noexcept { return oper; }
    const ::bucle::ast::BaseASTNode* get_OPERAND() const noexcept { return OPERAND.get(); }

    PASCALLI_ACCEPT()
};

class BinaryOperatorASTNode : public ::bucle::ast::ReflectableASTNode<BinaryOperatorASTNode> {
    std::string oper;
    std::unique_ptr<::bucle::ast::BaseASTNode> LHS;
    std::unique_ptr<::bucle::ast::BaseASTNode> RHS;
public:
    BinaryOperatorASTNode() : oper(""), LHS(nullptr), RHS(nullptr) {}
    BinaryOperatorASTNode(const std::string& oper, std::unique_ptr<::bucle::ast::BaseASTNode> LHS, std::unique_ptr<::bucle::ast::BaseASTNode> RHS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_oper() const noexcept { return oper; }
    const ::bucle::ast::BaseASTNode* get_LHS() const noexcept { return LHS.get(); }
    const ::bucle::ast::BaseASTNode* get_RHS() const noexcept { return RHS.get(); }

    PASCALLI_ACCEPT()
};

void registerArithmeticNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::pascalli::ast

#endif // LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_ARITHMETIC_HPP
