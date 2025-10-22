// =============================================
// File: languages\pascalli\ast\include\buchar\langs\pascalli\ast\pascalli_parameters.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_LANGUAGES_PASCALLI_AST_PASCALLI_PARAMETERS_HPP
#define BUCHAR_LANGUAGES_PASCALLI_AST_PASCALLI_PARAMETERS_HPP

#include <memory>
#include <buchar/ast/ast_kernel.hpp>     // BaseASTNode, ReflectableASTNode, FieldDescriptor, FieldRole
#include <buchar/ast/lang_scoped.hpp>    // LangRegistrar (prefix helper)

namespace buchar::langs::pascalli::ast {

// -----------------------------------------------------------------------------
// Parameter Declaration Item AST
// -----------------------------------------------------------------------------
class ParamDeclarationItemASTNode : public ::buchar::ast::ReflectableASTNode<ParamDeclarationItemASTNode> {
    std::unique_ptr<BaseASTNode> IDENTIFIERS;
    std::unique_ptr<BaseASTNode> TYPE;
public:
    ParamDeclarationItemASTNode() : IDENTIFIERS(nullptr), TYPE(nullptr) {}
    ParamDeclarationItemASTNode(std::unique_ptr<BaseASTNode> identifiers, std::unique_ptr<BaseASTNode> type);
    static void initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// Parameters Declaration Block AST
// -----------------------------------------------------------------------------
class ParamDeclarationBlockASTNode : public ::buchar::ast::ReflectableASTNode<ParamDeclarationBlockASTNode> {
    std::unique_ptr<BaseASTNode> PARAMETERS;
public:
    ParamDeclarationBlockASTNode() : PARAMETERS() {}
    ParamDeclarationBlockASTNode(std::unique_ptr<BaseASTNode> parameters);
    static void initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// Registration of all AST nodes in this module
// -----------------------------------------------------------------------------
void registerParametersNodes(::buchar::ast::LangRegistrar* reg);

} // namespace buchar::langs::pascalli::ast

#endif // BUCHAR_LANGUAGES_PASCALLI_AST_PASCALLI_PARAMETERS_HPP
