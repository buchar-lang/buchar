// =============================================
// File: languages\buchar\ast\src\buchar_symbolic.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/ast/buchar_symbolic.hpp>
#include <bucle/compiler/frontend/ast/ast_registry.hpp>

#include <charconv>
#include <cstdlib>
#include <memory>
#include <string>
#include <utility>

namespace bucle::langs::buchar::ast {

SymbolicASTNode::SymbolicASTNode(const std::string& operation_name, const std::string& deferred, std::unique_ptr<::bucle::ast::BaseASTNode> PARAMS, std::unique_ptr<::bucle::ast::BaseASTNode> OPERANDS)
    : operation_name(operation_name), deferred(deferred), PARAMS(std::move(PARAMS)), OPERANDS(std::move(OPERANDS)) {}

void SymbolicASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "operation_name",
        [](void* obj, const std::string& txt) {
            static_cast<SymbolicASTNode*>(obj)->operation_name = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<SymbolicASTNode*>(obj)->operation_name;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<SymbolicASTNode*>(obj)->operation_name = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<SymbolicASTNode*>(obj)->operation_name;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "deferred",
        [](void* obj, const std::string& txt) {
            static_cast<SymbolicASTNode*>(obj)->deferred = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<SymbolicASTNode*>(obj)->deferred;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<SymbolicASTNode*>(obj)->deferred = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<SymbolicASTNode*>(obj)->deferred;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "PARAMS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SymbolicASTNode*>(obj)->PARAMS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SymbolicASTNode*>(obj)->PARAMS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "OPERANDS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SymbolicASTNode*>(obj)->OPERANDS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SymbolicASTNode*>(obj)->OPERANDS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

SymbolicParamASTNode::SymbolicParamASTNode(const std::string& key_name, const std::string& binder, const std::string& is_range, std::unique_ptr<::bucle::ast::BaseASTNode> VALUE, std::unique_ptr<::bucle::ast::BaseASTNode> UPPER, std::unique_ptr<::bucle::ast::BaseASTNode> NEXT)
    : key_name(key_name), binder(binder), is_range(is_range), VALUE(std::move(VALUE)), UPPER(std::move(UPPER)), NEXT(std::move(NEXT)) {}

void SymbolicParamASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "key_name",
        [](void* obj, const std::string& txt) {
            static_cast<SymbolicParamASTNode*>(obj)->key_name = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<SymbolicParamASTNode*>(obj)->key_name;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<SymbolicParamASTNode*>(obj)->key_name = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<SymbolicParamASTNode*>(obj)->key_name;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "binder",
        [](void* obj, const std::string& txt) {
            static_cast<SymbolicParamASTNode*>(obj)->binder = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<SymbolicParamASTNode*>(obj)->binder;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<SymbolicParamASTNode*>(obj)->binder = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<SymbolicParamASTNode*>(obj)->binder;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "is_range",
        [](void* obj, const std::string& txt) {
            static_cast<SymbolicParamASTNode*>(obj)->is_range = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<SymbolicParamASTNode*>(obj)->is_range;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<SymbolicParamASTNode*>(obj)->is_range = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<SymbolicParamASTNode*>(obj)->is_range;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "VALUE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SymbolicParamASTNode*>(obj)->VALUE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SymbolicParamASTNode*>(obj)->VALUE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "UPPER",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SymbolicParamASTNode*>(obj)->UPPER;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SymbolicParamASTNode*>(obj)->UPPER;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "NEXT",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SymbolicParamASTNode*>(obj)->NEXT;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SymbolicParamASTNode*>(obj)->NEXT;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

void registerSymbolicNodes(::bucle::ast::LangRegistrar* reg) {
    if (!reg) return;
    reg->add<SymbolicASTNode>("SymbolicASTNode");
    reg->add<SymbolicParamASTNode>("SymbolicParamASTNode");
}

} // namespace bucle::langs::buchar::ast
