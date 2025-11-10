// =============================================
// File: languages\pascalli\ast\include\bucle\langs\pascalli\ast\pascalli_variables.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGUAGES_PASCALLI_AST_PASCALLI_VARIABLES_HPP
#define BUCLE_LANGUAGES_PASCALLI_AST_PASCALLI_VARIABLES_HPP

#include <memory>
#include <bucle/ast/ast_kernel.hpp>     // BaseASTNode, ReflectableASTNode, FieldDescriptor, FieldRole
#include <bucle/ast/lang_scoped.hpp>    // LangRegistrar (prefix helper)

#include <bucle/langs/pascalli/ast/accept_hook.hpp>

namespace bucle::langs::pascalli::ast {

// -----------------------------------------------------------------------------
// Variable Declaration Item AST
// -----------------------------------------------------------------------------
class VarDeclarationItemASTNode : public ::bucle::ast::ReflectableASTNode<VarDeclarationItemASTNode> {
    std::unique_ptr<BaseASTNode> IDENTIFIERS;
    std::unique_ptr<BaseASTNode> TYPE;
public:
    VarDeclarationItemASTNode() : IDENTIFIERS(nullptr), TYPE(nullptr) {}
    VarDeclarationItemASTNode(std::unique_ptr<BaseASTNode> ident, std::unique_ptr<BaseASTNode> type);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const BaseASTNode* get_IDENTIFIERS() const noexcept { return IDENTIFIERS.get(); }
    const BaseASTNode* get_TYPE() const noexcept { return TYPE.get(); }

    // Route accept() to IPascalliVisitor if the visitor supports Pascalli
    PASCALLI_ACCEPT()
};

// -----------------------------------------------------------------------------
// Var Declaration Block AST
// -----------------------------------------------------------------------------
class VarDeclarationBlockASTNode : public ::bucle::ast::ReflectableASTNode<VarDeclarationBlockASTNode> {
    std::unique_ptr<BaseASTNode> VARIABLES;
public:
    VarDeclarationBlockASTNode() : VARIABLES() {}
    VarDeclarationBlockASTNode(std::unique_ptr<BaseASTNode> variables);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const BaseASTNode* get_VARIABLES() const noexcept { return VARIABLES.get(); }

    // Route accept() to IPascalliVisitor if the visitor supports Pascalli
    PASCALLI_ACCEPT()
};

// -----------------------------------------------------------------------------
// Registration of all AST nodes in this module
// -----------------------------------------------------------------------------
void registerVariablesNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::pascalli::ast

#endif // BUCLE_LANGUAGES_PASCALLI_AST_PASCALLI_VARIABLES_HPP
