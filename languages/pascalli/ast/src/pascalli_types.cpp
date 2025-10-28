// =============================================
// File: languages\pascalli\ast\src\pascalli_types.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/ast/pascalli_types.hpp>
#include <bucle/ast/ast_registry.hpp>
#include <algorithm>
#include <cstdlib>
#include <memory>

namespace bucle::langs::pascalli::ast {

// ---------------------------------------------------------------------    
// TypeSpecificationItemASTNode
// ---------------------------------------------------------------------    

TypeSpecificationItemASTNode::TypeSpecificationItemASTNode(const std::string& tn) : tname(tn) {}

void TypeSpecificationItemASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "tname",
        [](void* obj, const std::string& txt) {
            static_cast<TypeSpecificationItemASTNode*>(obj)->tname = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<TypeSpecificationItemASTNode*>(obj)->tname;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<TypeSpecificationItemASTNode*>(obj)->tname = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<TypeSpecificationItemASTNode*>(obj)->tname;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;
}

// ---------------------------------------------------------------------    
// --- Registration helpers ---
// ---------------------------------------------------------------------    

void registerTypesNodes(::bucle::ast::LangRegistrar* reg) {
    if (reg) {
        reg->add<TypeSpecificationItemASTNode>("TypeSpecificationItemASTNode");        
    }
}

} // namespace bucle::langs::pascalli::ast