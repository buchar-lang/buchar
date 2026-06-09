// =============================================
// File: languages\buchar\ast\src\buchar_dimensions.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/ast/buchar_dimensions.hpp>
#include <bucle/compiler/frontend/ast/ast_registry.hpp>

#include <cstdlib>
#include <memory>
#include <string>
#include <utility>

namespace bucle::langs::buchar::ast {

DimNameASTNode::DimNameASTNode(const std::string& name)
    : name(name) {}

void DimNameASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "name",
        [](void* obj, const std::string& txt) {
            static_cast<DimNameASTNode*>(obj)->name = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<DimNameASTNode*>(obj)->name;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<DimNameASTNode*>(obj)->name = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<DimNameASTNode*>(obj)->name;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

}

DimBinaryOpASTNode::DimBinaryOpASTNode(const std::string& op, std::unique_ptr<::bucle::ast::BaseASTNode> LHS, std::unique_ptr<::bucle::ast::BaseASTNode> RHS)
    : op(op), LHS(std::move(LHS)), RHS(std::move(RHS)) {}

void DimBinaryOpASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "op",
        [](void* obj, const std::string& txt) {
            static_cast<DimBinaryOpASTNode*>(obj)->op = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<DimBinaryOpASTNode*>(obj)->op;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<DimBinaryOpASTNode*>(obj)->op = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<DimBinaryOpASTNode*>(obj)->op;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "LHS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<DimBinaryOpASTNode*>(obj)->LHS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<DimBinaryOpASTNode*>(obj)->LHS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "RHS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<DimBinaryOpASTNode*>(obj)->RHS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<DimBinaryOpASTNode*>(obj)->RHS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

DimPowerASTNode::DimPowerASTNode(const std::string& exponent_num, const std::string& exponent_den, const std::string& exponent_sign, std::unique_ptr<::bucle::ast::BaseASTNode> BASE)
    : exponent_num(exponent_num), exponent_den(exponent_den), exponent_sign(exponent_sign), BASE(std::move(BASE)) {}

void DimPowerASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "exponent_num",
        [](void* obj, const std::string& txt) {
            static_cast<DimPowerASTNode*>(obj)->exponent_num = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<DimPowerASTNode*>(obj)->exponent_num;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<DimPowerASTNode*>(obj)->exponent_num = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<DimPowerASTNode*>(obj)->exponent_num;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "exponent_den",
        [](void* obj, const std::string& txt) {
            static_cast<DimPowerASTNode*>(obj)->exponent_den = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<DimPowerASTNode*>(obj)->exponent_den;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<DimPowerASTNode*>(obj)->exponent_den = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<DimPowerASTNode*>(obj)->exponent_den;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "exponent_sign",
        [](void* obj, const std::string& txt) {
            static_cast<DimPowerASTNode*>(obj)->exponent_sign = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<DimPowerASTNode*>(obj)->exponent_sign;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<DimPowerASTNode*>(obj)->exponent_sign = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<DimPowerASTNode*>(obj)->exponent_sign;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "BASE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<DimPowerASTNode*>(obj)->BASE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<DimPowerASTNode*>(obj)->BASE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

void registerDimensionNodes(::bucle::ast::LangRegistrar* reg) {
    if (!reg) return;
    reg->add<DimNameASTNode>("DimNameASTNode");
    reg->add<DimBinaryOpASTNode>("DimBinaryOpASTNode");
    reg->add<DimPowerASTNode>("DimPowerASTNode");
}

} // namespace bucle::langs::buchar::ast
