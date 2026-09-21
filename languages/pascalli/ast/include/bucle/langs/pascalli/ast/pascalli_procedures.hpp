// =============================================
// File: languages\pascalli\ast\include\bucle\langs\pascalli\ast\pascalli_procedures.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_PROCEDURES_HPP
#define LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_PROCEDURES_HPP

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>
#include <bucle/langs/pascalli/ast/accept_hook.hpp>

namespace bucle::langs::pascalli::ast {

class ProcedureDeclarationASTNode : public ::bucle::ast::ReflectableASTNode<ProcedureDeclarationASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> IDENT;
    std::unique_ptr<::bucle::ast::BaseASTNode> PARAMETERS;
    std::unique_ptr<::bucle::ast::BaseASTNode> IMPLEMENTATION;
public:
    ProcedureDeclarationASTNode() : IDENT(nullptr), PARAMETERS(nullptr), IMPLEMENTATION(nullptr) {}
    ProcedureDeclarationASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> IDENT, std::unique_ptr<::bucle::ast::BaseASTNode> PARAMETERS, std::unique_ptr<::bucle::ast::BaseASTNode> IMPLEMENTATION);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_IDENT() const noexcept { return IDENT.get(); }
    const ::bucle::ast::BaseASTNode* get_PARAMETERS() const noexcept { return PARAMETERS.get(); }
    const ::bucle::ast::BaseASTNode* get_IMPLEMENTATION() const noexcept { return IMPLEMENTATION.get(); }

    PASCALLI_ACCEPT()
};

class FunctionDeclarationASTNode : public ::bucle::ast::ReflectableASTNode<FunctionDeclarationASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> IDENT;
    std::unique_ptr<::bucle::ast::BaseASTNode> PARAMETERS;
    std::unique_ptr<::bucle::ast::BaseASTNode> RETURNTYPE;
    std::unique_ptr<::bucle::ast::BaseASTNode> IMPLEMENTATION;
public:
    FunctionDeclarationASTNode() : IDENT(nullptr), PARAMETERS(nullptr), RETURNTYPE(nullptr), IMPLEMENTATION(nullptr) {}
    FunctionDeclarationASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> IDENT, std::unique_ptr<::bucle::ast::BaseASTNode> PARAMETERS, std::unique_ptr<::bucle::ast::BaseASTNode> RETURNTYPE, std::unique_ptr<::bucle::ast::BaseASTNode> IMPLEMENTATION);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_IDENT() const noexcept { return IDENT.get(); }
    const ::bucle::ast::BaseASTNode* get_PARAMETERS() const noexcept { return PARAMETERS.get(); }
    const ::bucle::ast::BaseASTNode* get_RETURNTYPE() const noexcept { return RETURNTYPE.get(); }
    const ::bucle::ast::BaseASTNode* get_IMPLEMENTATION() const noexcept { return IMPLEMENTATION.get(); }

    PASCALLI_ACCEPT()
};

class ProcedureCallStatementASTNode : public ::bucle::ast::ReflectableASTNode<ProcedureCallStatementASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> CALLEE;
    std::unique_ptr<::bucle::ast::BaseASTNode> ARGUMENTS;
public:
    ProcedureCallStatementASTNode() : CALLEE(nullptr), ARGUMENTS(nullptr) {}
    ProcedureCallStatementASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> CALLEE, std::unique_ptr<::bucle::ast::BaseASTNode> ARGUMENTS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_CALLEE() const noexcept { return CALLEE.get(); }
    const ::bucle::ast::BaseASTNode* get_ARGUMENTS() const noexcept { return ARGUMENTS.get(); }

    PASCALLI_ACCEPT()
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

    PASCALLI_ACCEPT()
};

void registerProceduresNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::pascalli::ast

#endif // LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_PROCEDURES_HPP
