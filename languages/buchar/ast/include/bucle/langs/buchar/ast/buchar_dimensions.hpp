// =============================================
// File: languages\buchar\ast\include\bucle\langs\buchar\ast\buchar_dimensions.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_DIMENSIONS_HPP
#define LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_DIMENSIONS_HPP

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>
#include <bucle/langs/buchar/ast/accept_hook.hpp>

namespace bucle::langs::buchar::ast {

class DimNameASTNode : public ::bucle::ast::ReflectableASTNode<DimNameASTNode> {
    std::string name;
public:
    DimNameASTNode() : name("") {}
    explicit DimNameASTNode(const std::string& name);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_name() const noexcept { return name; }

    BUCHAR_ACCEPT()
};

class DimBinaryOpASTNode : public ::bucle::ast::ReflectableASTNode<DimBinaryOpASTNode> {
    std::string op;
    std::unique_ptr<::bucle::ast::BaseASTNode> LHS;
    std::unique_ptr<::bucle::ast::BaseASTNode> RHS;
public:
    DimBinaryOpASTNode() : op(""), LHS(nullptr), RHS(nullptr) {}
    DimBinaryOpASTNode(const std::string& op, std::unique_ptr<::bucle::ast::BaseASTNode> LHS, std::unique_ptr<::bucle::ast::BaseASTNode> RHS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_op() const noexcept { return op; }
    const ::bucle::ast::BaseASTNode* get_LHS() const noexcept { return LHS.get(); }
    const ::bucle::ast::BaseASTNode* get_RHS() const noexcept { return RHS.get(); }

    BUCHAR_ACCEPT()
};

class DimUnaryOpASTNode : public ::bucle::ast::ReflectableASTNode<DimUnaryOpASTNode> {
    std::string op;
    std::unique_ptr<::bucle::ast::BaseASTNode> OPERAND;
public:
    DimUnaryOpASTNode() : op(""), OPERAND(nullptr) {}
    DimUnaryOpASTNode(const std::string& op, std::unique_ptr<::bucle::ast::BaseASTNode> OPERAND);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_op() const noexcept { return op; }
    const ::bucle::ast::BaseASTNode* get_OPERAND() const noexcept { return OPERAND.get(); }

    BUCHAR_ACCEPT()
};

class DimPowerASTNode : public ::bucle::ast::ReflectableASTNode<DimPowerASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> BASE;
    std::unique_ptr<::bucle::ast::BaseASTNode> EXPONENT;
public:
    DimPowerASTNode() : BASE(nullptr), EXPONENT(nullptr) {}
    DimPowerASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> BASE, std::unique_ptr<::bucle::ast::BaseASTNode> EXPONENT);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_BASE() const noexcept { return BASE.get(); }
    const ::bucle::ast::BaseASTNode* get_EXPONENT() const noexcept { return EXPONENT.get(); }

    BUCHAR_ACCEPT()
};

void registerDimensionNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::buchar::ast

#endif // LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_DIMENSIONS_HPP
