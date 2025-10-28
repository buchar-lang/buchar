// =============================================
// File: languages\pascalli\ast\src\pascalli_values.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/ast/pascalli_values.hpp>
#include <bucle/ast/ast_registry.hpp>
#include <algorithm>
#include <cstdlib>
#include <memory>

namespace bucle::langs::pascalli::ast {

// ---------------------------------------------------------------------    
// IdentifierASTNode
// ---------------------------------------------------------------------    

IdentifierASTNode::IdentifierASTNode(const std::string& id, const std::string& r) : identifier(id), role(r) {}

void IdentifierASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "identifier",
        [](void* obj, const std::string& txt) {
            static_cast<IdentifierASTNode*>(obj)->identifier = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<IdentifierASTNode*>(obj)->identifier;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<IdentifierASTNode*>(obj)->identifier = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<IdentifierASTNode*>(obj)->identifier;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "role",
        [](void* obj, const std::string& txt) {
            static_cast<IdentifierASTNode*>(obj)->role = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<IdentifierASTNode*>(obj)->role;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<IdentifierASTNode*>(obj)->role = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<IdentifierASTNode*>(obj)->role;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;
}

// ---------------------------------------------------------------------    
// NumberASTNode
// ---------------------------------------------------------------------    

NumberASTNode::NumberASTNode(double V) : value(V) {}

void NumberASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "value",
        [](void* obj, const std::string& txt) {
            static_cast<NumberASTNode*>(obj)->value = std::stod(txt);
        },
        [](void* obj, std::string& out) -> bool {
            out = std::to_string(static_cast<NumberASTNode*>(obj)->value);
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<NumberASTNode*>(obj)->value = *static_cast<double*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<NumberASTNode*>(obj)->value;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;
}

// ---------------------------------------------------------------------    
// StringASTNode
// ---------------------------------------------------------------------    

StringASTNode::StringASTNode(const std::string& txt) : text(txt) {}

void StringASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "text",
        [](void* obj, const std::string& txt) {
            static_cast<StringASTNode*>(obj)->text = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<StringASTNode*>(obj)->text;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<StringASTNode*>(obj)->text = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<StringASTNode*>(obj)->text;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;
}

// ---------------------------------------------------------------------    
// BooleanASTNode
// ---------------------------------------------------------------------    

BooleanASTNode::BooleanASTNode(bool v) : value(v) {}

void BooleanASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "value",
        [](void* obj, const std::string& txt) {
            static_cast<BooleanASTNode*>(obj)->value = (txt == "true");
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<BooleanASTNode*>(obj)->value ? "true" : "false";
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<BooleanASTNode*>(obj)->value = *static_cast<bool*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<BooleanASTNode*>(obj)->value;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;
}

// ---------------------------------------------------------------------    
// --- Registration helpers ---
// ---------------------------------------------------------------------    

void registerValuesNodes(::bucle::ast::LangRegistrar* reg) {
    if (reg) {
        reg->add<IdentifierASTNode>("IdentifierASTNode");
        reg->add<NumberASTNode>("NumberASTNode");
        reg->add<StringASTNode>("StringASTNode");
        reg->add<BooleanASTNode>("BooleanASTNode");
    }
}

} // namespace bucle::langs::pascalli::ast
