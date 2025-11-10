// =============================================
// File: languages\pascalli\ast\include\bucle\langs\pascalli\ast\pascalli_types.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGUAGES_PASCALLI_AST_PASCALLI_TYPES_HPP
#define BUCLE_LANGUAGES_PASCALLI_AST_PASCALLI_TYPES_HPP

#include <memory>
#include <bucle/ast/ast_kernel.hpp>     // BaseASTNode, ReflectableASTNode, FieldDescriptor, FieldRole
#include <bucle/ast/lang_scoped.hpp>    // LangRegistrar (prefix helper)

#include <bucle/langs/pascalli/ast/accept_hook.hpp>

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

    const std::string& get_tname() const noexcept { return tname; }

    // Route accept() to IPascalliVisitor if the visitor supports Pascalli
    PASCALLI_ACCEPT()
};

// -----------------------------------------------------------------------------
// Registration of all AST nodes in this module
// -----------------------------------------------------------------------------
void registerTypesNodes(::bucle::ast::LangRegistrar* reg);

}

#endif // BUCLE_LANGUAGES_PASCALLI_AST_PASCALLI_TYPES_HPP