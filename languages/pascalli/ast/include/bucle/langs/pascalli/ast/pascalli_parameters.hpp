// =============================================
// File: languages\pascalli\ast\include\bucle\langs\pascalli\ast\pascalli_parameters.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGUAGES_PASCALLI_AST_PASCALLI_PARAMETERS_HPP
#define BUCLE_LANGUAGES_PASCALLI_AST_PASCALLI_PARAMETERS_HPP

#include <memory>
#include <bucle/ast/ast_kernel.hpp>     // BaseASTNode, ReflectableASTNode, FieldDescriptor, FieldRole
#include <bucle/ast/lang_scoped.hpp>    // LangRegistrar (prefix helper)

#include <bucle/langs/pascalli/ast/accept_hook.hpp>

namespace bucle::langs::pascalli::ast {

// -----------------------------------------------------------------------------
// Parameter Declaration Item AST
// -----------------------------------------------------------------------------
class ParamDeclarationItemASTNode : public ::bucle::ast::ReflectableASTNode<ParamDeclarationItemASTNode> {
    std::unique_ptr<BaseASTNode> IDENTIFIERS;
    std::unique_ptr<BaseASTNode> TYPE;
public:
    ParamDeclarationItemASTNode() : IDENTIFIERS(nullptr), TYPE(nullptr) {}
    ParamDeclarationItemASTNode(std::unique_ptr<BaseASTNode> identifiers, std::unique_ptr<BaseASTNode> type);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const BaseASTNode* get_IDENTIFIERS() const noexcept { return IDENTIFIERS.get(); }
    const BaseASTNode* get_TYPE() const noexcept { return TYPE.get(); }

    // Route accept() to IPascalliVisitor if the visitor supports Pascalli
    PASCALLI_ACCEPT()
};

// -----------------------------------------------------------------------------
// Parameters Declaration Block AST
// -----------------------------------------------------------------------------
class ParamDeclarationBlockASTNode : public ::bucle::ast::ReflectableASTNode<ParamDeclarationBlockASTNode> {
    std::unique_ptr<BaseASTNode> PARAMETERS;
public:
    ParamDeclarationBlockASTNode() : PARAMETERS() {}
    ParamDeclarationBlockASTNode(std::unique_ptr<BaseASTNode> parameters);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const BaseASTNode* get_PARAMETERS() const noexcept { return PARAMETERS.get(); }

    // Route accept() to IPascalliVisitor if the visitor supports Pascalli
    PASCALLI_ACCEPT()
};

// -----------------------------------------------------------------------------
// Registration of all AST nodes in this module
// -----------------------------------------------------------------------------
void registerParametersNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::pascalli::ast

#endif // BUCLE_LANGUAGES_PASCALLI_AST_PASCALLI_PARAMETERS_HPP
