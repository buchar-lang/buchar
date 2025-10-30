// =============================================
// File: languages\pascalli\ast\src\pascalli_loops.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/ast/pascalli_loops.hpp>
#include <bucle/ast/ast_registry.hpp>
#include <algorithm>
#include <cstdlib>
#include <memory>

namespace bucle::langs::pascalli::ast {

// ---------------------------------------------------------------------
// WhileStatement AST
// ---------------------------------------------------------------------
WhileStatementASTNode::WhileStatementASTNode(std::unique_ptr<BaseASTNode> condition, std::unique_ptr<BaseASTNode> body)
    : CONDITION(std::move(condition)), BODY(std::move(body)) {}

void WhileStatementASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    // CONDITION (child)
    _fields.push_back({
        "CONDITION",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<WhileStatementASTNode*>(obj)->CONDITION;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<WhileStatementASTNode*>(obj)->CONDITION;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    // BODY (child)
    _fields.push_back({
        "BODY",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<WhileStatementASTNode*>(obj)->BODY;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<WhileStatementASTNode*>(obj)->BODY;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;
}

// ---------------------------------------------------------------------
// RepeatStatement AST
// -----------------------------------------------------------------------------
RepeatStatementASTNode::RepeatStatementASTNode(std::unique_ptr<BaseASTNode> body, std::unique_ptr<BaseASTNode> condition)
    : BODY(std::move(body)), CONDITION(std::move(condition)) {}
void RepeatStatementASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    // BODY (child)
    _fields.push_back({
        "BODY",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<RepeatStatementASTNode*>(obj)->BODY;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<RepeatStatementASTNode*>(obj)->BODY;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    // CONDITION (child)
    _fields.push_back({
        "CONDITION",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<RepeatStatementASTNode*>(obj)->CONDITION;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<RepeatStatementASTNode*>(obj)->CONDITION;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;
}

// ---------------------------------------------------------------------
// LoopControlStatementASTNode AST
// ---------------------------------------------------------------------
LoopControlStatementASTNode::LoopControlStatementASTNode(const std::string& tp)
    : type(tp) {}

void LoopControlStatementASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "type",
        [](void* obj, const std::string& txt) {
            static_cast<LoopControlStatementASTNode*>(obj)->type = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<LoopControlStatementASTNode*>(obj)->type;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<LoopControlStatementASTNode*>(obj)->type = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<LoopControlStatementASTNode*>(obj)->type;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;
}

// ---------------------------------------------------------------------
// ForStatementASTNode AST
// ---------------------------------------------------------------------
ForStatementASTNode::ForStatementASTNode(std::unique_ptr<BaseASTNode> variable,
                                 std::unique_ptr<BaseASTNode> initialization,
                                 std::unique_ptr<BaseASTNode> condition,
                                 std::unique_ptr<BaseASTNode> step_value,
                                 std::unique_ptr<BaseASTNode> body)
    : VARIABLE(std::move(variable)),
      INITIALIZATION(std::move(initialization)),
      CONDITION(std::move(condition)),
      STEP_VALUE(std::move(step_value)),
      BODY(std::move(body)) {}
void ForStatementASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    // VARIABLE (child)
    _fields.push_back({
        "VARIABLE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ForStatementASTNode*>(obj)->VARIABLE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ForStatementASTNode*>(obj)->VARIABLE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    // INITIALIZATION (child)
    _fields.push_back({
        "INITIALIZATION",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ForStatementASTNode*>(obj)->INITIALIZATION;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ForStatementASTNode*>(obj)->INITIALIZATION;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    // CONDITION (child)
    _fields.push_back({
        "CONDITION",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ForStatementASTNode*>(obj)->CONDITION;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ForStatementASTNode*>(obj)->CONDITION;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    // STEP_VALUE (child)
    _fields.push_back({
        "STEP_VALUE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ForStatementASTNode*>(obj)->STEP_VALUE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ForStatementASTNode*>(obj)->STEP_VALUE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    // BODY (child)
    _fields.push_back({
        "BODY",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ForStatementASTNode*>(obj)->BODY;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ForStatementASTNode*>(obj)->BODY;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;
}

// ---------------------------------------------------------------------
// --- Registration helpers ---
// ---------------------------------------------------------------------    

void registerLoopNodes(::bucle::ast::LangRegistrar* reg) {
    if (reg) {
        reg->add<WhileStatementASTNode>("WhileStatementASTNode");
        reg->add<RepeatStatementASTNode>("RepeatStatementASTNode");
        reg->add<LoopControlStatementASTNode>("LoopControlStatementASTNode");
        reg->add<ForStatementASTNode>("ForStatementASTNode");
    }
}


} // namespace bucle::langs::pascalli::ast