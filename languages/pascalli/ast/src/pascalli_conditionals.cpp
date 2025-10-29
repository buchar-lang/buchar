// =============================================
// File: languages\pascalli\ast\src\pascalli_conditionals.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/ast/pascalli_conditionals.hpp>
#include <bucle/ast/ast_registry.hpp>
#include <algorithm>
#include <cstdlib>
#include <memory>

namespace bucle::langs::pascalli::ast {

// ---------------------------------------------------------------------
// IfStatement AST
// ---------------------------------------------------------------------
IfStatementASTNode::IfStatementASTNode(std::unique_ptr<BaseASTNode> condition, std::unique_ptr<BaseASTNode> then_branch, std::unique_ptr<BaseASTNode> else_branch)
    : CONDITION(std::move(condition)), THEN_BRANCH(std::move(then_branch)), ELSE_BRANCH(std::move(else_branch)) {}

void IfStatementASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    // CONDITION (child)
    _fields.push_back({
        "CONDITION",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<IfStatementASTNode*>(obj)->CONDITION;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<IfStatementASTNode*>(obj)->CONDITION;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    // THEN_BRANCH (child)
    _fields.push_back({
        "THEN_BRANCH",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<IfStatementASTNode*>(obj)->THEN_BRANCH;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<IfStatementASTNode*>(obj)->THEN_BRANCH;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    // ELSE_BRANCH (child)
    _fields.push_back({
        "ELSE_BRANCH",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<IfStatementASTNode*>(obj)->ELSE_BRANCH;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<IfStatementASTNode*>(obj)->ELSE_BRANCH;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;
}

// ---------------------------------------------------------------------
// CaseStatementItem AST
// -----------------------------------------------------------------------------
CaseStatementItemASTNode::CaseStatementItemASTNode(std::unique_ptr<BaseASTNode> selectors, std::unique_ptr<BaseASTNode> statement)
    : SELECTORS(std::move(selectors)), STATEMENT(std::move(statement)) {}   
void CaseStatementItemASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    // SELECTORS (child)
    _fields.push_back({
        "SELECTORS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<CaseStatementItemASTNode*>(obj)->SELECTORS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<CaseStatementItemASTNode*>(obj)->SELECTORS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    // STATEMENT (child)
    _fields.push_back({
        "STATEMENT",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<CaseStatementItemASTNode*>(obj)->STATEMENT;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<CaseStatementItemASTNode*>(obj)->STATEMENT;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;
}

// ---------------------------------------------------------------------
// CaseStatement AST
// ---------------------------------------------------------------------
CaseStatementASTNode::CaseStatementASTNode(std::unique_ptr<BaseASTNode> value, std::unique_ptr<BaseASTNode> case_items, std::unique_ptr<BaseASTNode> otherwise)
    : VALUE(std::move(value)), CASE_ITEMS(std::move(case_items)), OTHERWISE(std::move(otherwise)) {}

void CaseStatementASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    // VALUE (child)
    _fields.push_back({
        "VALUE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<CaseStatementASTNode*>(obj)->VALUE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<CaseStatementASTNode*>(obj)->VALUE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    // CASE_ITEMS (child)
    _fields.push_back({
        "CASE_ITEMS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<CaseStatementASTNode*>(obj)->CASE_ITEMS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<CaseStatementASTNode*>(obj)->CASE_ITEMS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    // OTHERWISE (child)
    _fields.push_back({
        "OTHERWISE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<CaseStatementASTNode*>(obj)->OTHERWISE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<CaseStatementASTNode*>(obj)->OTHERWISE;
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

void registerConditionalNodes(::bucle::ast::LangRegistrar* reg) {
    if (reg) {
        reg->add<IfStatementASTNode>("IfStatementASTNode");
        reg->add<CaseStatementItemASTNode>("CaseStatementItemASTNode");
        reg->add<CaseStatementASTNode>("CaseStatementASTNode");
    }
}


} // namespace bucle::langs::pascalli::ast