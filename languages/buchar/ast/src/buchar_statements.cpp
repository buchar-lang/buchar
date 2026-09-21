// =============================================
// File: languages\buchar\ast\src\buchar_statements.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/ast/buchar_statements.hpp>
#include <bucle/compiler/frontend/ast/ast_registry.hpp>

#include <charconv>
#include <cstdlib>
#include <memory>
#include <string>
#include <utility>

namespace bucle::langs::buchar::ast {

AssignmentASTNode::AssignmentASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> TARGET, std::unique_ptr<::bucle::ast::BaseASTNode> VALUE)
    : TARGET(std::move(TARGET)), VALUE(std::move(VALUE)) {}

void AssignmentASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "TARGET",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<AssignmentASTNode*>(obj)->TARGET;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<AssignmentASTNode*>(obj)->TARGET;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "VALUE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<AssignmentASTNode*>(obj)->VALUE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<AssignmentASTNode*>(obj)->VALUE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

IfASTNode::IfASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> COND, std::unique_ptr<::bucle::ast::BaseASTNode> THEN_BODY, std::unique_ptr<::bucle::ast::BaseASTNode> ELSE_BODY)
    : COND(std::move(COND)), THEN_BODY(std::move(THEN_BODY)), ELSE_BODY(std::move(ELSE_BODY)) {}

void IfASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "COND",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<IfASTNode*>(obj)->COND;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<IfASTNode*>(obj)->COND;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "THEN_BODY",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<IfASTNode*>(obj)->THEN_BODY;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<IfASTNode*>(obj)->THEN_BODY;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "ELSE_BODY",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<IfASTNode*>(obj)->ELSE_BODY;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<IfASTNode*>(obj)->ELSE_BODY;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

WhileASTNode::WhileASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> COND, std::unique_ptr<::bucle::ast::BaseASTNode> BODY)
    : COND(std::move(COND)), BODY(std::move(BODY)) {}

void WhileASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "COND",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<WhileASTNode*>(obj)->COND;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<WhileASTNode*>(obj)->COND;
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
            auto& fieldPtr = static_cast<WhileASTNode*>(obj)->BODY;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<WhileASTNode*>(obj)->BODY;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

ForASTNode::ForASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> NAME, const std::string& MUTABILITY, std::unique_ptr<::bucle::ast::BaseASTNode> INDICES, std::unique_ptr<::bucle::ast::BaseASTNode> RANGE, std::unique_ptr<::bucle::ast::BaseASTNode> WHERE, std::unique_ptr<::bucle::ast::BaseASTNode> BODY)
    : NAME(std::move(NAME)), MUTABILITY(MUTABILITY), INDICES(std::move(INDICES)), RANGE(std::move(RANGE)), WHERE(std::move(WHERE)), BODY(std::move(BODY)) {}

void ForASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "NAME",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ForASTNode*>(obj)->NAME;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ForASTNode*>(obj)->NAME;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "MUTABILITY",
        [](void* obj, const std::string& txt) {
            static_cast<ForASTNode*>(obj)->MUTABILITY = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<ForASTNode*>(obj)->MUTABILITY;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<ForASTNode*>(obj)->MUTABILITY = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<ForASTNode*>(obj)->MUTABILITY;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "INDICES",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ForASTNode*>(obj)->INDICES;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ForASTNode*>(obj)->INDICES;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "RANGE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ForASTNode*>(obj)->RANGE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ForASTNode*>(obj)->RANGE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "WHERE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ForASTNode*>(obj)->WHERE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ForASTNode*>(obj)->WHERE;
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
            auto& fieldPtr = static_cast<ForASTNode*>(obj)->BODY;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ForASTNode*>(obj)->BODY;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

WithASTNode::WithASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> BINDINGS, std::unique_ptr<::bucle::ast::BaseASTNode> BODY)
    : BINDINGS(std::move(BINDINGS)), BODY(std::move(BODY)) {}

void WithASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "BINDINGS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<WithASTNode*>(obj)->BINDINGS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<WithASTNode*>(obj)->BINDINGS;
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
            auto& fieldPtr = static_cast<WithASTNode*>(obj)->BODY;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<WithASTNode*>(obj)->BODY;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

ReturnASTNode::ReturnASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> VALUE)
    : VALUE(std::move(VALUE)) {}

void ReturnASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "VALUE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ReturnASTNode*>(obj)->VALUE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ReturnASTNode*>(obj)->VALUE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

StmtItemASTNode::StmtItemASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> STMT, std::unique_ptr<::bucle::ast::BaseASTNode> NEXT)
    : STMT(std::move(STMT)), NEXT(std::move(NEXT)) {}

void StmtItemASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "STMT",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<StmtItemASTNode*>(obj)->STMT;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<StmtItemASTNode*>(obj)->STMT;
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
            auto& fieldPtr = static_cast<StmtItemASTNode*>(obj)->NEXT;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<StmtItemASTNode*>(obj)->NEXT;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

LoopControlASTNode::LoopControlASTNode(const std::string& type)
    : type(type) {}

void LoopControlASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "type",
        [](void* obj, const std::string& txt) {
            static_cast<LoopControlASTNode*>(obj)->type = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<LoopControlASTNode*>(obj)->type;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<LoopControlASTNode*>(obj)->type = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<LoopControlASTNode*>(obj)->type;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

}

AugAssignASTNode::AugAssignASTNode(const std::string& op, std::unique_ptr<::bucle::ast::BaseASTNode> TARGET, std::unique_ptr<::bucle::ast::BaseASTNode> VALUE)
    : op(op), TARGET(std::move(TARGET)), VALUE(std::move(VALUE)) {}

void AugAssignASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "op",
        [](void* obj, const std::string& txt) {
            static_cast<AugAssignASTNode*>(obj)->op = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<AugAssignASTNode*>(obj)->op;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<AugAssignASTNode*>(obj)->op = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<AugAssignASTNode*>(obj)->op;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "TARGET",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<AugAssignASTNode*>(obj)->TARGET;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<AugAssignASTNode*>(obj)->TARGET;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "VALUE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<AugAssignASTNode*>(obj)->VALUE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<AugAssignASTNode*>(obj)->VALUE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

MatchASTNode::MatchASTNode(const std::string& has_else, std::unique_ptr<::bucle::ast::BaseASTNode> VALUE, std::unique_ptr<::bucle::ast::BaseASTNode> ITEMS, std::unique_ptr<::bucle::ast::BaseASTNode> OTHERWISE)
    : has_else(has_else), VALUE(std::move(VALUE)), ITEMS(std::move(ITEMS)), OTHERWISE(std::move(OTHERWISE)) {}

void MatchASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "has_else",
        [](void* obj, const std::string& txt) {
            static_cast<MatchASTNode*>(obj)->has_else = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<MatchASTNode*>(obj)->has_else;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<MatchASTNode*>(obj)->has_else = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<MatchASTNode*>(obj)->has_else;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "VALUE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<MatchASTNode*>(obj)->VALUE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<MatchASTNode*>(obj)->VALUE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "ITEMS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<MatchASTNode*>(obj)->ITEMS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<MatchASTNode*>(obj)->ITEMS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "OTHERWISE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<MatchASTNode*>(obj)->OTHERWISE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<MatchASTNode*>(obj)->OTHERWISE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

CaseItemASTNode::CaseItemASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> SELECTORS, std::unique_ptr<::bucle::ast::BaseASTNode> BODY)
    : SELECTORS(std::move(SELECTORS)), BODY(std::move(BODY)) {}

void CaseItemASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "SELECTORS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<CaseItemASTNode*>(obj)->SELECTORS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<CaseItemASTNode*>(obj)->SELECTORS;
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
            auto& fieldPtr = static_cast<CaseItemASTNode*>(obj)->BODY;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<CaseItemASTNode*>(obj)->BODY;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

TypeCaseItemASTNode::TypeCaseItemASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> NAME, std::unique_ptr<::bucle::ast::BaseASTNode> BODY)
    : TYPE(std::move(TYPE)), NAME(std::move(NAME)), BODY(std::move(BODY)) {}

void TypeCaseItemASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "TYPE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<TypeCaseItemASTNode*>(obj)->TYPE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<TypeCaseItemASTNode*>(obj)->TYPE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "NAME",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<TypeCaseItemASTNode*>(obj)->NAME;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<TypeCaseItemASTNode*>(obj)->NAME;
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
            auto& fieldPtr = static_cast<TypeCaseItemASTNode*>(obj)->BODY;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<TypeCaseItemASTNode*>(obj)->BODY;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

void registerStatementNodes(::bucle::ast::LangRegistrar* reg) {
    if (!reg) return;
    reg->add<AssignmentASTNode>("AssignmentASTNode");
    reg->add<IfASTNode>("IfASTNode");
    reg->add<WhileASTNode>("WhileASTNode");
    reg->add<ForASTNode>("ForASTNode");
    reg->add<WithASTNode>("WithASTNode");
    reg->add<ReturnASTNode>("ReturnASTNode");
    reg->add<StmtItemASTNode>("StmtItemASTNode");
    reg->add<LoopControlASTNode>("LoopControlASTNode");
    reg->add<AugAssignASTNode>("AugAssignASTNode");
    reg->add<MatchASTNode>("MatchASTNode");
    reg->add<CaseItemASTNode>("CaseItemASTNode");
    reg->add<TypeCaseItemASTNode>("TypeCaseItemASTNode");
}

} // namespace bucle::langs::buchar::ast
