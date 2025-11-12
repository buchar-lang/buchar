// =============================================
// File: languages\pascalli\ast\include\bucle\langs\pascalli\ast\pascalli_declarations.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGUAGES_PASCALLI_AST_PASCALLI_DECLARATIONS_HPP
#define BUCLE_LANGUAGES_PASCALLI_AST_PASCALLI_DECLARATIONS_HPP

#include <memory>
#include <bucle/ast/ast_kernel.hpp>     // BaseASTNode, ReflectableASTNode, FieldDescriptor, FieldRole
#include <bucle/ast/lang_scoped.hpp>    // LangRegistrar (prefix helper)

#include <bucle/langs/pascalli/ast/accept_hook.hpp>

namespace bucle::langs::pascalli::ast {


// -----------------------------------------------------------------------------
// ProgramDeclarationASTNode AST
// -----------------------------------------------------------------------------
class ProgramDeclarationASTNode : public ::bucle::ast::ReflectableASTNode<ProgramDeclarationASTNode> {
    std::unique_ptr<BaseASTNode> NAME;
    std::unique_ptr<BaseASTNode> DECLARATIONS;
    std::unique_ptr<BaseASTNode> MAIN;
public:
    ProgramDeclarationASTNode() : NAME(nullptr), DECLARATIONS(nullptr), MAIN(nullptr) {}
    ProgramDeclarationASTNode(std::unique_ptr<BaseASTNode> name, std::unique_ptr<BaseASTNode> declarations,
                              std::unique_ptr<BaseASTNode> main);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const BaseASTNode* get_NAME() const noexcept { return NAME.get(); }
    const BaseASTNode* get_DECLARATIONS() const noexcept { return DECLARATIONS.get(); }
    const BaseASTNode* get_MAIN() const noexcept { return MAIN.get(); }

    // Route accept() to IPascalliVisitor if the visitor supports Pascalli
    PASCALLI_ACCEPT()
};

// -----------------------------------------------------------------------------
// Sequence Item AST
// -----------------------------------------------------------------------------
class SequenceItemASTNode : public ::bucle::ast::ReflectableASTNode<SequenceItemASTNode> {
    std::unique_ptr<BaseASTNode> ITEM;
    std::unique_ptr<BaseASTNode> NEXT;
public:
    SequenceItemASTNode() : ITEM(nullptr), NEXT(nullptr) {}
    SequenceItemASTNode(std::unique_ptr<BaseASTNode> item, std::unique_ptr<BaseASTNode> next);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const BaseASTNode* get_ITEM() const noexcept { return ITEM.get(); }
    const BaseASTNode* get_NEXT() const noexcept { return NEXT.get(); }

    // Route accept() to IPascalliVisitor if the visitor supports Pascalli
    PASCALLI_ACCEPT()
};

// -----------------------------------------------------------------------------
// Registration of all AST nodes in this module
// -----------------------------------------------------------------------------
void registerDeclarationsNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::pascalli::ast

#endif // BUCLE_LANGUAGES_BUCLE_AST_ARITHMETIC_HPP
