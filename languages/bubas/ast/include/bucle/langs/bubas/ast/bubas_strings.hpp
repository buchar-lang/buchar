// =============================================
// File: languages\bubas\ast\include\bucle\langs\bubas\ast\bubas_strings.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS's Ultrasimple BUCLE Applied Syntax

#ifndef LANGUAGES_BUBAS_AST_INCLUDE_BUCLE_LANGS_BUBAS_AST_BUBAS_STRINGS_HPP
#define LANGUAGES_BUBAS_AST_INCLUDE_BUCLE_LANGS_BUBAS_AST_BUBAS_STRINGS_HPP

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>
#include <bucle/langs/bubas/ast/accept_hook.hpp>

namespace bucle::langs::bubas::ast {

class StringUnaryFunctionASTNode : public ::bucle::ast::ReflectableASTNode<StringUnaryFunctionASTNode> {
    std::string name;
    std::unique_ptr<::bucle::ast::BaseASTNode> ARG;
public:
    StringUnaryFunctionASTNode() : name(""), ARG(nullptr) {}
    StringUnaryFunctionASTNode(const std::string& name, std::unique_ptr<::bucle::ast::BaseASTNode> ARG);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_name() const noexcept { return name; }
    const ::bucle::ast::BaseASTNode* get_ARG() const noexcept { return ARG.get(); }

    BUBAS_ACCEPT()
};

class StringSliceASTNode : public ::bucle::ast::ReflectableASTNode<StringSliceASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> STRING;
    std::unique_ptr<::bucle::ast::BaseASTNode> FROM;
    std::unique_ptr<::bucle::ast::BaseASTNode> TO_BOUND;
public:
    StringSliceASTNode() : STRING(nullptr), FROM(nullptr), TO_BOUND(nullptr) {}
    StringSliceASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> STRING, std::unique_ptr<::bucle::ast::BaseASTNode> FROM, std::unique_ptr<::bucle::ast::BaseASTNode> TO_BOUND);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_STRING() const noexcept { return STRING.get(); }
    const ::bucle::ast::BaseASTNode* get_FROM() const noexcept { return FROM.get(); }
    const ::bucle::ast::BaseASTNode* get_TO_BOUND() const noexcept { return TO_BOUND.get(); }

    BUBAS_ACCEPT()
};

void registerStringsNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::bubas::ast

#endif // LANGUAGES_BUBAS_AST_INCLUDE_BUCLE_LANGS_BUBAS_AST_BUBAS_STRINGS_HPP
