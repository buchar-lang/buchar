// =============================================
// File: languages\pascalli\ast\include\buchar\langs\pascalli\ast\pascalli_variables.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_LANGUAGES_PASCALLI_AST_PASCALLI_VARIABLES_HPP
#define BUCHAR_LANGUAGES_PASCALLI_AST_PASCALLI_VARIABLES_HPP

#include <memory>
#include <buchar/ast/ast_kernel.hpp>     // BaseASTNode, ReflectableASTNode, FieldDescriptor, FieldRole
#include <buchar/ast/lang_scoped.hpp>    // LangRegistrar (prefix helper)

namespace buchar::langs::pascalli::ast {

// -----------------------------------------------------------------------------
// Variable Declaration Item AST
// -----------------------------------------------------------------------------
class VarDeclarationItemASTNode : public ::buchar::ast::ReflectableASTNode<VarDeclarationItemASTNode> {
    std::unique_ptr<BaseASTNode> IDENTIFIERS;
    std::unique_ptr<BaseASTNode> TYPE;
public:
    VarDeclarationItemASTNode() : IDENTIFIERS(nullptr), TYPE(nullptr) {}
    VarDeclarationItemASTNode(std::unique_ptr<BaseASTNode> ident, std::unique_ptr<BaseASTNode> type);
    static void initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// Var Declaration Block AST
// -----------------------------------------------------------------------------
class VarDeclarationBlockASTNode : public ::buchar::ast::ReflectableASTNode<VarDeclarationBlockASTNode> {
    std::unique_ptr<BaseASTNode> VARIABLES;
public:
    VarDeclarationBlockASTNode() : VARIABLES() {}
    VarDeclarationBlockASTNode(std::unique_ptr<BaseASTNode> variables);
    static void initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// Registration of all AST nodes in this module
// -----------------------------------------------------------------------------
void registerVariablesNodes(::buchar::ast::LangRegistrar* reg);

} // namespace buchar::langs::pascalli::ast

#endif // BUCHAR_LANGUAGES_PASCALLI_AST_PASCALLI_VARIABLES_HPP
