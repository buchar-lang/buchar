// =============================================
// File: languages\buchar\ast\src\buchar_types.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/ast/buchar_types.hpp>
#include <bucle/compiler/frontend/ast/ast_registry.hpp>

#include <cstdlib>
#include <memory>
#include <string>
#include <utility>

namespace bucle::langs::buchar::ast {

PrimitiveTypeASTNode::PrimitiveTypeASTNode(const std::string& name)
    : name(name) {}

void PrimitiveTypeASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "name",
        [](void* obj, const std::string& txt) {
            static_cast<PrimitiveTypeASTNode*>(obj)->name = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<PrimitiveTypeASTNode*>(obj)->name;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<PrimitiveTypeASTNode*>(obj)->name = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<PrimitiveTypeASTNode*>(obj)->name;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

}

QuantityTypeASTNode::QuantityTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> DIM_EXPR)
    : DIM_EXPR(std::move(DIM_EXPR)) {}

void QuantityTypeASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "DIM_EXPR",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<QuantityTypeASTNode*>(obj)->DIM_EXPR;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<QuantityTypeASTNode*>(obj)->DIM_EXPR;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

void registerTypeNodes(::bucle::ast::LangRegistrar* reg) {
    if (!reg) return;
    reg->add<PrimitiveTypeASTNode>("PrimitiveTypeASTNode");
    reg->add<QuantityTypeASTNode>("QuantityTypeASTNode");
}

} // namespace bucle::langs::buchar::ast
