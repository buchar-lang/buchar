// =============================================
// File: languages\pascalli\ast\include\bucle\langs\pascalli\ast\pascalli_labels.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGUAGES_PASCALLI_AST_PASCALLI_LABELS_HPP
#define BUCLE_LANGUAGES_PASCALLI_AST_PASCALLI_LABELS_HPP

#include <memory>
#include <bucle/ast/ast_kernel.hpp>     // BaseASTNode, ReflectableASTNode, FieldDescriptor, FieldRole
#include <bucle/ast/lang_scoped.hpp>    // LangRegistrar (prefix helper)

#include <bucle/langs/pascalli/ast/accept_hook.hpp>

namespace bucle::langs::pascalli::ast {

// -----------------------------------------------------------------------------
// Label Declaration Block AST
// -----------------------------------------------------------------------------
class LabelDeclarationBlockASTNode : public ::bucle::ast::ReflectableASTNode<LabelDeclarationBlockASTNode> {
    std::unique_ptr<BaseASTNode> LABELS;
public:
    LabelDeclarationBlockASTNode() : LABELS() {}
    LabelDeclarationBlockASTNode(std::unique_ptr<BaseASTNode> labels);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const BaseASTNode* get_LABELS() const noexcept { return LABELS.get(); }

    // Route accept() to IPascalliVisitor if the visitor supports Pascalli
    PASCALLI_ACCEPT()
};

// -----------------------------------------------------------------------------
// LabelEntryPointASTNode
// -----------------------------------------------------------------------------
class LabelEntryPointASTNode : public ::bucle::ast::ReflectableASTNode<LabelEntryPointASTNode> {
    std::unique_ptr<BaseASTNode> LABEL;
    std::unique_ptr<BaseASTNode> STATEMENT;
public:
    LabelEntryPointASTNode() : LABEL(), STATEMENT() {}
    LabelEntryPointASTNode(std::unique_ptr<BaseASTNode> label, std::unique_ptr<BaseASTNode> statement);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const BaseASTNode* get_LABEL() const noexcept { return LABEL.get(); }
    const BaseASTNode* get_STATEMENT() const noexcept { return STATEMENT.get(); }

    // Route accept() to IPascalliVisitor if the visitor supports Pascalli
    PASCALLI_ACCEPT()
};

// -----------------------------------------------------------------------------
// Registration of all AST nodes in this module
// -----------------------------------------------------------------------------
void registerLabelNodes(::bucle::ast::LangRegistrar* reg);

}

#endif // BUCLE_LANGUAGES_PASCALLI_AST_PASCALLI_LABELS_HPP
