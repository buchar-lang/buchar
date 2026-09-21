// =============================================
// File: languages\buchar\ast\include\bucle\langs\buchar\ast\buchar_program.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_PROGRAM_HPP
#define LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_PROGRAM_HPP

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>
#include <bucle/langs/buchar/ast/accept_hook.hpp>

namespace bucle::langs::buchar::ast {

class ProgramASTNode : public ::bucle::ast::ReflectableASTNode<ProgramASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> DECLS;
public:
    ProgramASTNode() : DECLS(nullptr) {}
    explicit ProgramASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> DECLS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_DECLS() const noexcept { return DECLS.get(); }

    BUCHAR_ACCEPT()
};

class UsesDeclarationASTNode : public ::bucle::ast::ReflectableASTNode<UsesDeclarationASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> PATH;
    std::string alias;
public:
    UsesDeclarationASTNode() : PATH(nullptr), alias("") {}
    UsesDeclarationASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> PATH, const std::string& alias);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_PATH() const noexcept { return PATH.get(); }
    const std::string& get_alias() const noexcept { return alias; }

    BUCHAR_ACCEPT()
};

class ModuleDeclarationASTNode : public ::bucle::ast::ReflectableASTNode<ModuleDeclarationASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> PATH;
public:
    ModuleDeclarationASTNode() : PATH(nullptr) {}
    explicit ModuleDeclarationASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> PATH);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_PATH() const noexcept { return PATH.get(); }

    BUCHAR_ACCEPT()
};

class InitializationBlockASTNode : public ::bucle::ast::ReflectableASTNode<InitializationBlockASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> BODY;
public:
    InitializationBlockASTNode() : BODY(nullptr) {}
    explicit InitializationBlockASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> BODY);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_BODY() const noexcept { return BODY.get(); }

    BUCHAR_ACCEPT()
};

class FinalizationBlockASTNode : public ::bucle::ast::ReflectableASTNode<FinalizationBlockASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> BODY;
public:
    FinalizationBlockASTNode() : BODY(nullptr) {}
    explicit FinalizationBlockASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> BODY);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_BODY() const noexcept { return BODY.get(); }

    BUCHAR_ACCEPT()
};

class SequenceItemASTNode : public ::bucle::ast::ReflectableASTNode<SequenceItemASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> ITEM;
    std::unique_ptr<::bucle::ast::BaseASTNode> NEXT;
public:
    SequenceItemASTNode() : ITEM(nullptr), NEXT(nullptr) {}
    SequenceItemASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ITEM, std::unique_ptr<::bucle::ast::BaseASTNode> NEXT);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_ITEM() const noexcept { return ITEM.get(); }
    const ::bucle::ast::BaseASTNode* get_NEXT() const noexcept { return NEXT.get(); }

    BUCHAR_ACCEPT()
};

void registerProgramNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::buchar::ast

#endif // LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_PROGRAM_HPP
