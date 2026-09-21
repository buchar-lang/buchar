// =============================================
// File: languages\buchar\ast\src\buchar_dimensions.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/ast/buchar_dimensions.hpp>
#include <bucle/compiler/frontend/ast/ast_registry.hpp>

#include <charconv>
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

DimUnaryOpASTNode::DimUnaryOpASTNode(const std::string& op, std::unique_ptr<::bucle::ast::BaseASTNode> OPERAND)
    : op(op), OPERAND(std::move(OPERAND)) {}

void DimUnaryOpASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "op",
        [](void* obj, const std::string& txt) {
            static_cast<DimUnaryOpASTNode*>(obj)->op = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<DimUnaryOpASTNode*>(obj)->op;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<DimUnaryOpASTNode*>(obj)->op = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<DimUnaryOpASTNode*>(obj)->op;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "OPERAND",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<DimUnaryOpASTNode*>(obj)->OPERAND;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<DimUnaryOpASTNode*>(obj)->OPERAND;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

DimPowerASTNode::DimPowerASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> BASE, std::unique_ptr<::bucle::ast::BaseASTNode> EXPONENT)
    : BASE(std::move(BASE)), EXPONENT(std::move(EXPONENT)) {}

void DimPowerASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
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

    _fields.push_back({
        "EXPONENT",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<DimPowerASTNode*>(obj)->EXPONENT;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<DimPowerASTNode*>(obj)->EXPONENT;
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
    reg->add<DimUnaryOpASTNode>("DimUnaryOpASTNode");
    reg->add<DimPowerASTNode>("DimPowerASTNode");
}

} // namespace bucle::langs::buchar::ast
