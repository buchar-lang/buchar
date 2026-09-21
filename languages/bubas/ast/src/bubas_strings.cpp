// =============================================
// File: languages\bubas\ast\src\bubas_strings.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS’s Ultrasimple BUCLE Applied Syntax

#include <bucle/langs/bubas/ast/bubas_strings.hpp>
#include <bucle/compiler/frontend/ast/ast_registry.hpp>

#include <charconv>
#include <cstdlib>
#include <memory>
#include <string>
#include <utility>

namespace bucle::langs::bubas::ast {

StringUnaryFunctionASTNode::StringUnaryFunctionASTNode(const std::string& name, std::unique_ptr<::bucle::ast::BaseASTNode> ARG)
    : name(name), ARG(std::move(ARG)) {}

void StringUnaryFunctionASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "name",
        [](void* obj, const std::string& txt) {
            static_cast<StringUnaryFunctionASTNode*>(obj)->name = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<StringUnaryFunctionASTNode*>(obj)->name;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<StringUnaryFunctionASTNode*>(obj)->name = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<StringUnaryFunctionASTNode*>(obj)->name;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "ARG",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<StringUnaryFunctionASTNode*>(obj)->ARG;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<StringUnaryFunctionASTNode*>(obj)->ARG;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

StringSliceASTNode::StringSliceASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> STRING, std::unique_ptr<::bucle::ast::BaseASTNode> FROM, std::unique_ptr<::bucle::ast::BaseASTNode> TO_BOUND)
    : STRING(std::move(STRING)), FROM(std::move(FROM)), TO_BOUND(std::move(TO_BOUND)) {}

void StringSliceASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "STRING",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<StringSliceASTNode*>(obj)->STRING;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<StringSliceASTNode*>(obj)->STRING;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "FROM",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<StringSliceASTNode*>(obj)->FROM;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<StringSliceASTNode*>(obj)->FROM;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "TO_BOUND",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<StringSliceASTNode*>(obj)->TO_BOUND;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<StringSliceASTNode*>(obj)->TO_BOUND;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

void registerStringsNodes(::bucle::ast::LangRegistrar* reg) {
    if (!reg) return;
    reg->add<StringUnaryFunctionASTNode>("StringUnaryFunctionASTNode");
    reg->add<StringSliceASTNode>("StringSliceASTNode");
}

} // namespace bucle::langs::bubas::ast
