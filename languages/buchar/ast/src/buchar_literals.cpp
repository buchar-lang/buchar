// =============================================
// File: languages\buchar\ast\src\buchar_literals.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/ast/buchar_literals.hpp>
#include <bucle/compiler/frontend/ast/ast_registry.hpp>

#include <charconv>
#include <cstdlib>
#include <memory>
#include <string>
#include <utility>

namespace bucle::langs::buchar::ast {

NumberLiteralASTNode::NumberLiteralASTNode(double value, const std::string& text)
    : value(value), text(text) {}

void NumberLiteralASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "value",
        [](void* obj, const std::string& txt) {
            static_cast<NumberLiteralASTNode*>(obj)->value = std::strtod(txt.c_str(), nullptr);
        },
        [](void* obj, std::string& out) -> bool {
            char _buf[32];
            auto [_p, _ec] = std::to_chars(_buf, _buf + sizeof(_buf), static_cast<double>(static_cast<NumberLiteralASTNode*>(obj)->value));
            *_p = '\0';
            out = _buf;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<NumberLiteralASTNode*>(obj)->value = *static_cast<double*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<NumberLiteralASTNode*>(obj)->value;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "text",
        [](void* obj, const std::string& txt) {
            static_cast<NumberLiteralASTNode*>(obj)->text = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<NumberLiteralASTNode*>(obj)->text;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<NumberLiteralASTNode*>(obj)->text = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<NumberLiteralASTNode*>(obj)->text;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

}

StringLiteralASTNode::StringLiteralASTNode(const std::string& text)
    : text(text) {}

void StringLiteralASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "text",
        [](void* obj, const std::string& txt) {
            static_cast<StringLiteralASTNode*>(obj)->text = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<StringLiteralASTNode*>(obj)->text;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<StringLiteralASTNode*>(obj)->text = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<StringLiteralASTNode*>(obj)->text;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

}

CharLiteralASTNode::CharLiteralASTNode(const std::string& text)
    : text(text) {}

void CharLiteralASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "text",
        [](void* obj, const std::string& txt) {
            static_cast<CharLiteralASTNode*>(obj)->text = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<CharLiteralASTNode*>(obj)->text;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<CharLiteralASTNode*>(obj)->text = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<CharLiteralASTNode*>(obj)->text;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

}

BoolLiteralASTNode::BoolLiteralASTNode(const std::string& text)
    : text(text) {}

void BoolLiteralASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "text",
        [](void* obj, const std::string& txt) {
            static_cast<BoolLiteralASTNode*>(obj)->text = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<BoolLiteralASTNode*>(obj)->text;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<BoolLiteralASTNode*>(obj)->text = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<BoolLiteralASTNode*>(obj)->text;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

}

IdentifierASTNode::IdentifierASTNode(const std::string& name, const std::string& role)
    : name(name), role(role) {}

void IdentifierASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "name",
        [](void* obj, const std::string& txt) {
            static_cast<IdentifierASTNode*>(obj)->name = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<IdentifierASTNode*>(obj)->name;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<IdentifierASTNode*>(obj)->name = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<IdentifierASTNode*>(obj)->name;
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

void registerLiteralNodes(::bucle::ast::LangRegistrar* reg) {
    if (!reg) return;
    reg->add<NumberLiteralASTNode>("NumberLiteralASTNode");
    reg->add<StringLiteralASTNode>("StringLiteralASTNode");
    reg->add<CharLiteralASTNode>("CharLiteralASTNode");
    reg->add<BoolLiteralASTNode>("BoolLiteralASTNode");
    reg->add<IdentifierASTNode>("IdentifierASTNode");
}

} // namespace bucle::langs::buchar::ast
