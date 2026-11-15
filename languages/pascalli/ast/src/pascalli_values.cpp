// =============================================
// File: languages\pascalli\ast\src\pascalli_values.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/ast/pascalli_values.hpp>
#include <bucle/compiler/frontend/ast/ast_registry.hpp>

#include <charconv>
#include <cstdlib>
#include <memory>
#include <string>
#include <utility>

namespace bucle::langs::pascalli::ast {

IdentifierASTNode::IdentifierASTNode(const std::string& identifier, const std::string& role)
    : identifier(identifier), role(role) {}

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

NumberASTNode::NumberASTNode(double value, const std::string& text)
    : value(value), text(text) {}

void NumberASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "value",
        [](void* obj, const std::string& txt) {
            static_cast<NumberASTNode*>(obj)->value = std::strtod(txt.c_str(), nullptr);
        },
        [](void* obj, std::string& out) -> bool {
            char _buf[32];
            auto [_p, _ec] = std::to_chars(_buf, _buf + sizeof(_buf), static_cast<double>(static_cast<NumberASTNode*>(obj)->value));
            *_p = '\0';
            out = _buf;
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

    _fields.push_back({
        "text",
        [](void* obj, const std::string& txt) {
            static_cast<NumberASTNode*>(obj)->text = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<NumberASTNode*>(obj)->text;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<NumberASTNode*>(obj)->text = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<NumberASTNode*>(obj)->text;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

}

StringASTNode::StringASTNode(const std::string& text)
    : text(text) {}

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

BooleanASTNode::BooleanASTNode(bool value)
    : value(value) {}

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

ArrayAccessASTNode::ArrayAccessASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ARRAY_VAR, std::unique_ptr<::bucle::ast::BaseASTNode> INDEX, const std::string& role)
    : ARRAY_VAR(std::move(ARRAY_VAR)), INDEX(std::move(INDEX)), role(role) {}

void ArrayAccessASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "ARRAY_VAR",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ArrayAccessASTNode*>(obj)->ARRAY_VAR;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ArrayAccessASTNode*>(obj)->ARRAY_VAR;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "INDEX",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ArrayAccessASTNode*>(obj)->INDEX;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ArrayAccessASTNode*>(obj)->INDEX;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "role",
        [](void* obj, const std::string& txt) {
            static_cast<ArrayAccessASTNode*>(obj)->role = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<ArrayAccessASTNode*>(obj)->role;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<ArrayAccessASTNode*>(obj)->role = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<ArrayAccessASTNode*>(obj)->role;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

}

FieldAccessASTNode::FieldAccessASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> RECORD_VAR, std::unique_ptr<::bucle::ast::BaseASTNode> FIELD_NAME, const std::string& role)
    : RECORD_VAR(std::move(RECORD_VAR)), FIELD_NAME(std::move(FIELD_NAME)), role(role) {}

void FieldAccessASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "RECORD_VAR",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<FieldAccessASTNode*>(obj)->RECORD_VAR;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<FieldAccessASTNode*>(obj)->RECORD_VAR;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "FIELD_NAME",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<FieldAccessASTNode*>(obj)->FIELD_NAME;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<FieldAccessASTNode*>(obj)->FIELD_NAME;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "role",
        [](void* obj, const std::string& txt) {
            static_cast<FieldAccessASTNode*>(obj)->role = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<FieldAccessASTNode*>(obj)->role;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<FieldAccessASTNode*>(obj)->role = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<FieldAccessASTNode*>(obj)->role;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

}

DereferenceASTNode::DereferenceASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> POINTER, const std::string& role)
    : POINTER(std::move(POINTER)), role(role) {}

void DereferenceASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "POINTER",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<DereferenceASTNode*>(obj)->POINTER;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<DereferenceASTNode*>(obj)->POINTER;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "role",
        [](void* obj, const std::string& txt) {
            static_cast<DereferenceASTNode*>(obj)->role = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<DereferenceASTNode*>(obj)->role;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<DereferenceASTNode*>(obj)->role = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<DereferenceASTNode*>(obj)->role;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

}

AddressOfASTNode::AddressOfASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> VARIABLE)
    : VARIABLE(std::move(VARIABLE)) {}

void AddressOfASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "VARIABLE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<AddressOfASTNode*>(obj)->VARIABLE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<AddressOfASTNode*>(obj)->VARIABLE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

void NilLiteralASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
}

void registerValuesNodes(::bucle::ast::LangRegistrar* reg) {
    if (!reg) return;
    reg->add<IdentifierASTNode>("IdentifierASTNode");
    reg->add<NumberASTNode>("NumberASTNode");
    reg->add<StringASTNode>("StringASTNode");
    reg->add<BooleanASTNode>("BooleanASTNode");
    reg->add<ArrayAccessASTNode>("ArrayAccessASTNode");
    reg->add<FieldAccessASTNode>("FieldAccessASTNode");
    reg->add<DereferenceASTNode>("DereferenceASTNode");
    reg->add<AddressOfASTNode>("AddressOfASTNode");
    reg->add<NilLiteralASTNode>("NilLiteralASTNode");
}

} // namespace bucle::langs::pascalli::ast
