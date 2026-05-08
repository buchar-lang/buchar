// =============================================
// File: languages\pascalli\ast\src\pascalli_types.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/ast/pascalli_types.hpp>
#include <bucle/compiler/frontend/ast/ast_registry.hpp>

#include <cstdlib>
#include <memory>
#include <string>
#include <utility>

namespace bucle::langs::pascalli::ast {

TypeSpecificationItemASTNode::TypeSpecificationItemASTNode(const std::string& tname)
    : tname(tname) {}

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

ArrayTypeSpecificationASTNode::ArrayTypeSpecificationASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> LOW, std::unique_ptr<::bucle::ast::BaseASTNode> HIGH, std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE)
    : LOW(std::move(LOW)), HIGH(std::move(HIGH)), ELEMENT_TYPE(std::move(ELEMENT_TYPE)) {}

void ArrayTypeSpecificationASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "LOW",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ArrayTypeSpecificationASTNode*>(obj)->LOW;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ArrayTypeSpecificationASTNode*>(obj)->LOW;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "HIGH",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ArrayTypeSpecificationASTNode*>(obj)->HIGH;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ArrayTypeSpecificationASTNode*>(obj)->HIGH;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "ELEMENT_TYPE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ArrayTypeSpecificationASTNode*>(obj)->ELEMENT_TYPE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ArrayTypeSpecificationASTNode*>(obj)->ELEMENT_TYPE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

void registerTypesNodes(::bucle::ast::LangRegistrar* reg) {
    if (!reg) return;
    reg->add<TypeSpecificationItemASTNode>("TypeSpecificationItemASTNode");
    reg->add<ArrayTypeSpecificationASTNode>("ArrayTypeSpecificationASTNode");
}

} // namespace bucle::langs::pascalli::ast
