// =============================================
// File: languages\pascalli\ast\src\pascalli_types.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/langs/pascalli/ast/pascalli_types.hpp>
#include <buchar/ast/ast_registry.hpp>
#include <algorithm>
#include <cstdlib>
#include <memory>

namespace buchar::langs::pascalli::ast {

// ---------------------------------------------------------------------    
// TypeSpecificationItemASTNode
// ---------------------------------------------------------------------    

TypeSpecificationItemASTNode::TypeSpecificationItemASTNode(const std::string& tn) : tname(tn) {}

void TypeSpecificationItemASTNode::initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields) {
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
    _fields.back().role = ::buchar::ast::FieldRole::Scalar;
}

// ---------------------------------------------------------------------    
// --- Registration helpers ---
// ---------------------------------------------------------------------    

void registerTypesNodes(::buchar::ast::LangRegistrar* reg) {
    if (reg) {
        reg->add<TypeSpecificationItemASTNode>("TypeSpecificationItemASTNode");        
    }
}

} // namespace buchar::langs::pascalli::ast