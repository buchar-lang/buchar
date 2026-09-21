// =============================================
// File: languages\pascalli\ast\include\bucle\langs\pascalli\ast\pascalli_parameters.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_PARAMETERS_HPP
#define LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_PARAMETERS_HPP

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>
#include <bucle/langs/pascalli/ast/accept_hook.hpp>

namespace bucle::langs::pascalli::ast {

class ParamDeclarationItemASTNode : public ::bucle::ast::ReflectableASTNode<ParamDeclarationItemASTNode> {
    std::string mode;
    std::unique_ptr<::bucle::ast::BaseASTNode> IDENTIFIERS;
    std::unique_ptr<::bucle::ast::BaseASTNode> TYPE;
public:
    ParamDeclarationItemASTNode() : mode(""), IDENTIFIERS(nullptr), TYPE(nullptr) {}
    ParamDeclarationItemASTNode(const std::string& mode, std::unique_ptr<::bucle::ast::BaseASTNode> IDENTIFIERS, std::unique_ptr<::bucle::ast::BaseASTNode> TYPE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_mode() const noexcept { return mode; }
    const ::bucle::ast::BaseASTNode* get_IDENTIFIERS() const noexcept { return IDENTIFIERS.get(); }
    const ::bucle::ast::BaseASTNode* get_TYPE() const noexcept { return TYPE.get(); }

    PASCALLI_ACCEPT()
};

class ParamDeclarationBlockASTNode : public ::bucle::ast::ReflectableASTNode<ParamDeclarationBlockASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> PARAMETERS;
public:
    ParamDeclarationBlockASTNode() : PARAMETERS(nullptr) {}
    explicit ParamDeclarationBlockASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> PARAMETERS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_PARAMETERS() const noexcept { return PARAMETERS.get(); }

    PASCALLI_ACCEPT()
};

void registerParametersNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::pascalli::ast

#endif // LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_PARAMETERS_HPP
