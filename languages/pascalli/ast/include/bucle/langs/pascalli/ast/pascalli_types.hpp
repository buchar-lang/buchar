// =============================================
// File: languages\pascalli\ast\include\buchar\langs\pascalli\ast\pascalli_types.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCLE_LANGUAGES_PASCALLI_AST_PASCALLI_TYPES_HPP
#define BUCLE_LANGUAGES_PASCALLI_AST_PASCALLI_TYPES_HPP

#include <memory>
#include <bucle/ast/ast_kernel.hpp>     // BaseASTNode, ReflectableASTNode, FieldDescriptor, FieldRole
#include <bucle/ast/lang_scoped.hpp>    // LangRegistrar (prefix helper)

namespace bucle::langs::pascalli::ast {


// -----------------------------------------------------------------------------
// Type specification Item AST
// -----------------------------------------------------------------------------
class TypeSpecificationItemASTNode : public ::bucle::ast::ReflectableASTNode<TypeSpecificationItemASTNode> {
    std::string tname;    
public:
    TypeSpecificationItemASTNode() : tname("") {}
    explicit TypeSpecificationItemASTNode(const std::string& tn);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// Registration of all AST nodes in this module
// -----------------------------------------------------------------------------
void registerTypesNodes(::bucle::ast::LangRegistrar* reg);

}

#endif // BUCLE_LANGUAGES_PASCALLI_AST_PASCALLI_TYPES_HPP