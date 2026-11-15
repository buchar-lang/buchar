// =============================================
// File: languages\bubas\ast\src\bubas_values.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS's Ultrasimple BUCLE Applied Syntax

#include <bucle/langs/bubas/ast/bubas_values.hpp>
#include <bucle/compiler/frontend/ast/ast_registry.hpp>

#include <charconv>
#include <cstdlib>
#include <memory>
#include <string>
#include <utility>

namespace bucle::langs::bubas::ast {

IdentifierASTNode::IdentifierASTNode(const std::string& identifier, const std::string& role, std::unique_ptr<::bucle::ast::BaseASTNode> TYPE)
    : identifier(identifier), role(role), TYPE(std::move(TYPE)) {}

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

    _fields.push_back({
        "TYPE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<IdentifierASTNode*>(obj)->TYPE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<IdentifierASTNode*>(obj)->TYPE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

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

void StringTypeASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
}

void NumericTypeASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
}

void RandomNumberASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
}

void TimerASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
}

void TicksASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
}

void MillisecondsASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
}

void CommandCountASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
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

LineNumberASTNode::LineNumberASTNode(double value, const std::string& text)
    : value(value), text(text) {}

void LineNumberASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "value",
        [](void* obj, const std::string& txt) {
            static_cast<LineNumberASTNode*>(obj)->value = std::strtod(txt.c_str(), nullptr);
        },
        [](void* obj, std::string& out) -> bool {
            char _buf[32];
            auto [_p, _ec] = std::to_chars(_buf, _buf + sizeof(_buf), static_cast<double>(static_cast<LineNumberASTNode*>(obj)->value));
            *_p = '\0';
            out = _buf;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<LineNumberASTNode*>(obj)->value = *static_cast<double*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<LineNumberASTNode*>(obj)->value;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "text",
        [](void* obj, const std::string& txt) {
            static_cast<LineNumberASTNode*>(obj)->text = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<LineNumberASTNode*>(obj)->text;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<LineNumberASTNode*>(obj)->text = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<LineNumberASTNode*>(obj)->text;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

}

SequenceItemASTNode::SequenceItemASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ITEM, std::unique_ptr<::bucle::ast::BaseASTNode> NEXT)
    : ITEM(std::move(ITEM)), NEXT(std::move(NEXT)) {}

void SequenceItemASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "ITEM",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SequenceItemASTNode*>(obj)->ITEM;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SequenceItemASTNode*>(obj)->ITEM;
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
            auto& fieldPtr = static_cast<SequenceItemASTNode*>(obj)->NEXT;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SequenceItemASTNode*>(obj)->NEXT;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

void registerValuesNodes(::bucle::ast::LangRegistrar* reg) {
    if (!reg) return;
    reg->add<IdentifierASTNode>("IdentifierASTNode");
    reg->add<NumberASTNode>("NumberASTNode");
    reg->add<StringASTNode>("StringASTNode");
    reg->add<StringTypeASTNode>("StringTypeASTNode");
    reg->add<NumericTypeASTNode>("NumericTypeASTNode");
    reg->add<RandomNumberASTNode>("RandomNumberASTNode");
    reg->add<TimerASTNode>("TimerASTNode");
    reg->add<TicksASTNode>("TicksASTNode");
    reg->add<MillisecondsASTNode>("MillisecondsASTNode");
    reg->add<CommandCountASTNode>("CommandCountASTNode");
    reg->add<ArrayAccessASTNode>("ArrayAccessASTNode");
    reg->add<LineNumberASTNode>("LineNumberASTNode");
    reg->add<SequenceItemASTNode>("SequenceItemASTNode");
}

} // namespace bucle::langs::bubas::ast
