// =============================================
// File: languages\pascalli\ast\include\buchar\langs\pascalli\ast\pascalli_constants.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_LANGUAGES_PASCALLI_AST_PASCALLI_CONSTANTS_HPP
#define BUCHAR_LANGUAGES_PASCALLI_AST_PASCALLI_CONSTANTS_HPP

#include <memory>
#include <buchar/ast/ast_kernel.hpp>     // BaseASTNode, ReflectableASTNode, FieldDescriptor, FieldRole
#include <buchar/ast/lang_scoped.hpp>    // LangRegistrar (prefix helper)

namespace buchar::langs::pascalli::ast {

// -----------------------------------------------------------------------------
// Const Declaration Item AST
// -----------------------------------------------------------------------------
class ConstDeclarationItemASTNode : public ::buchar::ast::ReflectableASTNode<ConstDeclarationItemASTNode> {
    std::unique_ptr<BaseASTNode> IDENT;
    std::unique_ptr<BaseASTNode> VALUE;
public:
    ConstDeclarationItemASTNode() : IDENT(nullptr), VALUE(nullptr) {}
    ConstDeclarationItemASTNode(std::unique_ptr<BaseASTNode> ident, std::unique_ptr<BaseASTNode> value);
    static void initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// Const Declaration Block AST
// -----------------------------------------------------------------------------
class ConstDeclarationBlockASTNode : public ::buchar::ast::ReflectableASTNode<ConstDeclarationBlockASTNode> {
    std::unique_ptr<BaseASTNode> CONSTANTS;
public:
    ConstDeclarationBlockASTNode() : CONSTANTS() {}
    ConstDeclarationBlockASTNode(std::unique_ptr<BaseASTNode> consts);
    static void initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields);
};


// -----------------------------------------------------------------------------
// Registration of all AST nodes in this module
// -----------------------------------------------------------------------------
void registerConstantsNodes(::buchar::ast::LangRegistrar* reg);

}

#endif // BUCHAR_LANGUAGES_PASCALLI_AST_PASCALLI_CONSTANTS_HPP
