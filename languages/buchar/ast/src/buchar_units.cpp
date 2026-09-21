// =============================================
// File: languages\buchar\ast\src\buchar_units.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/ast/buchar_units.hpp>
#include <bucle/compiler/frontend/ast/ast_registry.hpp>

#include <charconv>
#include <cstdlib>
#include <memory>
#include <string>
#include <utility>

namespace bucle::langs::buchar::ast {

PrefixDeclASTNode::PrefixDeclASTNode(const std::string& name, const std::string& factor)
    : name(name), factor(factor) {}

void PrefixDeclASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "name",
        [](void* obj, const std::string& txt) {
            static_cast<PrefixDeclASTNode*>(obj)->name = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<PrefixDeclASTNode*>(obj)->name;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<PrefixDeclASTNode*>(obj)->name = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<PrefixDeclASTNode*>(obj)->name;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "factor",
        [](void* obj, const std::string& txt) {
            static_cast<PrefixDeclASTNode*>(obj)->factor = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<PrefixDeclASTNode*>(obj)->factor;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<PrefixDeclASTNode*>(obj)->factor = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<PrefixDeclASTNode*>(obj)->factor;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

}

DimNumberASTNode::DimNumberASTNode(const std::string& value)
    : value(value) {}

void DimNumberASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "value",
        [](void* obj, const std::string& txt) {
            static_cast<DimNumberASTNode*>(obj)->value = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<DimNumberASTNode*>(obj)->value;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<DimNumberASTNode*>(obj)->value = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<DimNumberASTNode*>(obj)->value;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

}

UsingDeclASTNode::UsingDeclASTNode(const std::string& system_name, std::unique_ptr<::bucle::ast::BaseASTNode> BODY)
    : system_name(system_name), BODY(std::move(BODY)) {}

void UsingDeclASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "system_name",
        [](void* obj, const std::string& txt) {
            static_cast<UsingDeclASTNode*>(obj)->system_name = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<UsingDeclASTNode*>(obj)->system_name;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<UsingDeclASTNode*>(obj)->system_name = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<UsingDeclASTNode*>(obj)->system_name;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "BODY",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<UsingDeclASTNode*>(obj)->BODY;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<UsingDeclASTNode*>(obj)->BODY;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

RebaseDeclASTNode::RebaseDeclASTNode(const std::string& target_name, std::unique_ptr<::bucle::ast::BaseASTNode> RULES, std::unique_ptr<::bucle::ast::BaseASTNode> BODY)
    : target_name(target_name), RULES(std::move(RULES)), BODY(std::move(BODY)) {}

void RebaseDeclASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "target_name",
        [](void* obj, const std::string& txt) {
            static_cast<RebaseDeclASTNode*>(obj)->target_name = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<RebaseDeclASTNode*>(obj)->target_name;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<RebaseDeclASTNode*>(obj)->target_name = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<RebaseDeclASTNode*>(obj)->target_name;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "RULES",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<RebaseDeclASTNode*>(obj)->RULES;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<RebaseDeclASTNode*>(obj)->RULES;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "BODY",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<RebaseDeclASTNode*>(obj)->BODY;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<RebaseDeclASTNode*>(obj)->BODY;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

ShowDeclASTNode::ShowDeclASTNode(const std::string& target_name, std::unique_ptr<::bucle::ast::BaseASTNode> BODY)
    : target_name(target_name), BODY(std::move(BODY)) {}

void ShowDeclASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "target_name",
        [](void* obj, const std::string& txt) {
            static_cast<ShowDeclASTNode*>(obj)->target_name = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<ShowDeclASTNode*>(obj)->target_name;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<ShowDeclASTNode*>(obj)->target_name = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<ShowDeclASTNode*>(obj)->target_name;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "BODY",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ShowDeclASTNode*>(obj)->BODY;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ShowDeclASTNode*>(obj)->BODY;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

RulesDeclASTNode::RulesDeclASTNode(const std::string& source_name, const std::string& target_name, std::unique_ptr<::bucle::ast::BaseASTNode> RULES)
    : source_name(source_name), target_name(target_name), RULES(std::move(RULES)) {}

void RulesDeclASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "source_name",
        [](void* obj, const std::string& txt) {
            static_cast<RulesDeclASTNode*>(obj)->source_name = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<RulesDeclASTNode*>(obj)->source_name;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<RulesDeclASTNode*>(obj)->source_name = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<RulesDeclASTNode*>(obj)->source_name;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "target_name",
        [](void* obj, const std::string& txt) {
            static_cast<RulesDeclASTNode*>(obj)->target_name = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<RulesDeclASTNode*>(obj)->target_name;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<RulesDeclASTNode*>(obj)->target_name = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<RulesDeclASTNode*>(obj)->target_name;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "RULES",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<RulesDeclASTNode*>(obj)->RULES;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<RulesDeclASTNode*>(obj)->RULES;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

ConversionRuleASTNode::ConversionRuleASTNode(const std::string& dst_dim, std::unique_ptr<::bucle::ast::BaseASTNode> FACTOR)
    : dst_dim(dst_dim), FACTOR(std::move(FACTOR)) {}

void ConversionRuleASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "dst_dim",
        [](void* obj, const std::string& txt) {
            static_cast<ConversionRuleASTNode*>(obj)->dst_dim = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<ConversionRuleASTNode*>(obj)->dst_dim;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<ConversionRuleASTNode*>(obj)->dst_dim = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<ConversionRuleASTNode*>(obj)->dst_dim;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "FACTOR",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ConversionRuleASTNode*>(obj)->FACTOR;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ConversionRuleASTNode*>(obj)->FACTOR;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

void registerUnitNodes(::bucle::ast::LangRegistrar* reg) {
    if (!reg) return;
    reg->add<PrefixDeclASTNode>("PrefixDeclASTNode");
    reg->add<DimNumberASTNode>("DimNumberASTNode");
    reg->add<UsingDeclASTNode>("UsingDeclASTNode");
    reg->add<RebaseDeclASTNode>("RebaseDeclASTNode");
    reg->add<ShowDeclASTNode>("ShowDeclASTNode");
    reg->add<RulesDeclASTNode>("RulesDeclASTNode");
    reg->add<ConversionRuleASTNode>("ConversionRuleASTNode");
}

} // namespace bucle::langs::buchar::ast
