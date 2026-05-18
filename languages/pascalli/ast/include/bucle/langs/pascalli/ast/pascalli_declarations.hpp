// =============================================
// File: languages\pascalli\ast\include\bucle\langs\pascalli\ast\pascalli_declarations.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_DECLARATIONS_HPP
#define LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_DECLARATIONS_HPP

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>
#include <bucle/langs/pascalli/ast/accept_hook.hpp>

namespace bucle::langs::pascalli::ast {

class ProgramDeclarationASTNode : public ::bucle::ast::ReflectableASTNode<ProgramDeclarationASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> NAME;
    std::unique_ptr<::bucle::ast::BaseASTNode> USES;
    std::unique_ptr<::bucle::ast::BaseASTNode> DECLARATIONS;
    std::unique_ptr<::bucle::ast::BaseASTNode> MAIN;
public:
    ProgramDeclarationASTNode() : NAME(nullptr), USES(nullptr), DECLARATIONS(nullptr), MAIN(nullptr) {}
    ProgramDeclarationASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> NAME, std::unique_ptr<::bucle::ast::BaseASTNode> USES, std::unique_ptr<::bucle::ast::BaseASTNode> DECLARATIONS, std::unique_ptr<::bucle::ast::BaseASTNode> MAIN);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_NAME() const noexcept { return NAME.get(); }
    const ::bucle::ast::BaseASTNode* get_USES() const noexcept { return USES.get(); }
    const ::bucle::ast::BaseASTNode* get_DECLARATIONS() const noexcept { return DECLARATIONS.get(); }
    const ::bucle::ast::BaseASTNode* get_MAIN() const noexcept { return MAIN.get(); }

    PASCALLI_ACCEPT()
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

    PASCALLI_ACCEPT()
};

class UsesClauseASTNode : public ::bucle::ast::ReflectableASTNode<UsesClauseASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> UNITS;
public:
    UsesClauseASTNode() : UNITS(nullptr) {}
    explicit UsesClauseASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> UNITS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_UNITS() const noexcept { return UNITS.get(); }

    PASCALLI_ACCEPT()
};

void registerDeclarationsNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::pascalli::ast

#endif // LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_PASCALLI_DECLARATIONS_HPP
