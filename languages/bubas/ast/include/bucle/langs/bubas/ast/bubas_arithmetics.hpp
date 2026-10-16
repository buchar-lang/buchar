// =============================================
// File: languages\bubas\ast\include\bucle\langs\bubas\ast\bubas_arithmetics.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS's Ultrasimple BUCLE Applied Syntax

#ifndef LANGUAGES_BUBAS_AST_INCLUDE_BUCLE_LANGS_BUBAS_AST_BUBAS_ARITHMETICS_HPP
#define LANGUAGES_BUBAS_AST_INCLUDE_BUCLE_LANGS_BUBAS_AST_BUBAS_ARITHMETICS_HPP

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>
#include <bucle/langs/bubas/ast/accept_hook.hpp>

namespace bucle::langs::bubas::ast {

class UnaryOperatorASTNode : public ::bucle::ast::ReflectableASTNode<UnaryOperatorASTNode> {
    std::string oper;
    std::unique_ptr<::bucle::ast::BaseASTNode> OPERAND;
public:
    UnaryOperatorASTNode() : oper(""), OPERAND(nullptr) {}
    UnaryOperatorASTNode(const std::string& oper, std::unique_ptr<::bucle::ast::BaseASTNode> OPERAND);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_oper() const noexcept { return oper; }
    const ::bucle::ast::BaseASTNode* get_OPERAND() const noexcept { return OPERAND.get(); }

    BUBAS_ACCEPT()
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

    BUBAS_ACCEPT()
};

class NumericUnaryFunctionASTNode : public ::bucle::ast::ReflectableASTNode<NumericUnaryFunctionASTNode> {
    std::string name;
    std::unique_ptr<::bucle::ast::BaseASTNode> ARG;
public:
    NumericUnaryFunctionASTNode() : name(""), ARG(nullptr) {}
    NumericUnaryFunctionASTNode(const std::string& name, std::unique_ptr<::bucle::ast::BaseASTNode> ARG);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_name() const noexcept { return name; }
    const ::bucle::ast::BaseASTNode* get_ARG() const noexcept { return ARG.get(); }

    BUBAS_ACCEPT()
};

class FunctionCallASTNode : public ::bucle::ast::ReflectableASTNode<FunctionCallASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> CALLEE;
    std::unique_ptr<::bucle::ast::BaseASTNode> ARGUMENTS;
public:
    FunctionCallASTNode() : CALLEE(nullptr), ARGUMENTS(nullptr) {}
    FunctionCallASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> CALLEE, std::unique_ptr<::bucle::ast::BaseASTNode> ARGUMENTS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_CALLEE() const noexcept { return CALLEE.get(); }
    const ::bucle::ast::BaseASTNode* get_ARGUMENTS() const noexcept { return ARGUMENTS.get(); }

    BUBAS_ACCEPT()
};

class StringArgNumericFunctionASTNode : public ::bucle::ast::ReflectableASTNode<StringArgNumericFunctionASTNode> {
    std::string name;
    std::unique_ptr<::bucle::ast::BaseASTNode> ARG;
public:
    StringArgNumericFunctionASTNode() : name(""), ARG(nullptr) {}
    StringArgNumericFunctionASTNode(const std::string& name, std::unique_ptr<::bucle::ast::BaseASTNode> ARG);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_name() const noexcept { return name; }
    const ::bucle::ast::BaseASTNode* get_ARG() const noexcept { return ARG.get(); }

    BUBAS_ACCEPT()
};

class ShellCallASTNode : public ::bucle::ast::ReflectableASTNode<ShellCallASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> ARGUMENTS;
public:
    ShellCallASTNode() : ARGUMENTS(nullptr) {}
    explicit ShellCallASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ARGUMENTS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_ARGUMENTS() const noexcept { return ARGUMENTS.get(); }

    BUBAS_ACCEPT()
};

void registerArithmeticsNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::bubas::ast

#endif // LANGUAGES_BUBAS_AST_INCLUDE_BUCLE_LANGS_BUBAS_AST_BUBAS_ARITHMETICS_HPP
