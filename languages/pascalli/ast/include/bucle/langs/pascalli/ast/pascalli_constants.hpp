// =============================================
// File: languages\pascalli\ast\include\bucle\langs\pascalli\ast\pascalli_constants.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGUAGES_PASCALLI_AST_PASCALLI_CONSTANTS_HPP
#define BUCLE_LANGUAGES_PASCALLI_AST_PASCALLI_CONSTANTS_HPP

#include <memory>
#include <bucle/ast/ast_kernel.hpp>     // BaseASTNode, ReflectableASTNode, FieldDescriptor, FieldRole
#include <bucle/ast/lang_scoped.hpp>    // LangRegistrar (prefix helper)

#include <bucle/langs/pascalli/ast/accept_hook.hpp>

namespace bucle::langs::pascalli::ast {

// -----------------------------------------------------------------------------
// Const Declaration Item AST
// -----------------------------------------------------------------------------
class ConstDeclarationItemASTNode : public ::bucle::ast::ReflectableASTNode<ConstDeclarationItemASTNode> {
    std::unique_ptr<BaseASTNode> IDENT;
    std::unique_ptr<BaseASTNode> VALUE;
public:
    ConstDeclarationItemASTNode() : IDENT(nullptr), VALUE(nullptr) {}
    ConstDeclarationItemASTNode(std::unique_ptr<BaseASTNode> ident, std::unique_ptr<BaseASTNode> value);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const BaseASTNode* get_IDENT() const noexcept { return IDENT.get(); }
    const BaseASTNode* get_VALUE() const noexcept { return VALUE.get(); }

    // Route accept() to IPascalliVisitor if the visitor supports Pascalli
    PASCALLI_ACCEPT()
};

// -----------------------------------------------------------------------------
// Const Declaration Block AST
// -----------------------------------------------------------------------------
class ConstDeclarationBlockASTNode : public ::bucle::ast::ReflectableASTNode<ConstDeclarationBlockASTNode> {
    std::unique_ptr<BaseASTNode> CONSTANTS;
public:
    ConstDeclarationBlockASTNode() : CONSTANTS() {}
    ConstDeclarationBlockASTNode(std::unique_ptr<BaseASTNode> consts);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const BaseASTNode* get_CONSTANTS() const noexcept { return CONSTANTS.get(); }

    // Route accept() to IPascalliVisitor if the visitor supports Pascalli
    PASCALLI_ACCEPT()
};


// -----------------------------------------------------------------------------
// Registration of all AST nodes in this module
// -----------------------------------------------------------------------------
void registerConstantsNodes(::bucle::ast::LangRegistrar* reg);

}

#endif // BUCLE_LANGUAGES_PASCALLI_AST_PASCALLI_CONSTANTS_HPP
