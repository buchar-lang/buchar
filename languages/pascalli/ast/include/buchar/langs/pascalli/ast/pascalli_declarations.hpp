// =============================================
// File: languages\pascalli\ast\include\buchar\langs\pascalli\ast\pascalli_declarations.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_LANGUAGES_PASCALLI_AST_PASCALLI_DECLARATIONS_HPP
#define BUCHAR_LANGUAGES_PASCALLI_AST_PASCALLI_DECLARATIONS_HPP

#include <memory>
#include <buchar/ast/ast_kernel.hpp>     // BaseASTNode, ReflectableASTNode, FieldDescriptor, FieldRole
#include <buchar/ast/lang_scoped.hpp>    // LangRegistrar (prefix helper)

namespace buchar::langs::pascalli::ast {


// -----------------------------------------------------------------------------
// ProgramDeclarationASTNode AST
// -----------------------------------------------------------------------------
class ProgramDeclarationASTNode : public ::buchar::ast::ReflectableASTNode<ProgramDeclarationASTNode> {
    std::unique_ptr<BaseASTNode> NAME;
public:
    ProgramDeclarationASTNode() : NAME(nullptr) {}
    ProgramDeclarationASTNode(std::unique_ptr<BaseASTNode> name);
    static void initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// Sequence Item AST
// -----------------------------------------------------------------------------
class SequenceItemASTNode : public ::buchar::ast::ReflectableASTNode<SequenceItemASTNode> {
    std::unique_ptr<BaseASTNode> ITEM;
    std::unique_ptr<BaseASTNode> NEXT;
public:
    SequenceItemASTNode() : ITEM(nullptr), NEXT(nullptr) {}
    SequenceItemASTNode(std::unique_ptr<BaseASTNode> item, std::unique_ptr<BaseASTNode> next);
    static void initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// Registration of all AST nodes in this module
// -----------------------------------------------------------------------------
void registerDeclarationsNodes(::buchar::ast::LangRegistrar* reg);

} // namespace buchar::langs::pascalli::ast

#endif // BUCHAR_LANGUAGES_BUCHAR_AST_ARITHMETIC_HPP
