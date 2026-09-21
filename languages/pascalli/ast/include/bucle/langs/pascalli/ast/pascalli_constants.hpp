// =============================================
// File: languages\pascalli\ast\include\bucle\langs\pascalli\ast\pascalli_constants.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_CONSTANTS_HPP
#define LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_CONSTANTS_HPP

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>
#include <bucle/langs/pascalli/ast/accept_hook.hpp>

namespace bucle::langs::pascalli::ast {

class ConstDeclarationItemASTNode : public ::bucle::ast::ReflectableASTNode<ConstDeclarationItemASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> IDENT;
    std::unique_ptr<::bucle::ast::BaseASTNode> VALUE;
public:
    ConstDeclarationItemASTNode() : IDENT(nullptr), VALUE(nullptr) {}
    ConstDeclarationItemASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> IDENT, std::unique_ptr<::bucle::ast::BaseASTNode> VALUE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_IDENT() const noexcept { return IDENT.get(); }
    const ::bucle::ast::BaseASTNode* get_VALUE() const noexcept { return VALUE.get(); }

    PASCALLI_ACCEPT()
};

class ConstDeclarationBlockASTNode : public ::bucle::ast::ReflectableASTNode<ConstDeclarationBlockASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> CONSTANTS;
public:
    ConstDeclarationBlockASTNode() : CONSTANTS(nullptr) {}
    explicit ConstDeclarationBlockASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> CONSTANTS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_CONSTANTS() const noexcept { return CONSTANTS.get(); }

    PASCALLI_ACCEPT()
};

void registerConstantsNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::pascalli::ast

#endif // LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_CONSTANTS_HPP
