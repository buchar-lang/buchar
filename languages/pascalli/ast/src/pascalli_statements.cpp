// =============================================
// File: languages\pascalli\ast\src\pascalli_statements.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/ast/pascalli_statements.hpp>
#include <bucle/ast/ast_registry.hpp>
#include <algorithm>
#include <cstdlib>
#include <memory>

namespace bucle::langs::pascalli::ast {

// ---------------------------------------------------------------------
// CompoundStatement AST
// ---------------------------------------------------------------------
CompoundStatementASTNode::CompoundStatementASTNode(std::unique_ptr<BaseASTNode> stmt)
    : STATEMENTS(std::move(stmt)) {}

void CompoundStatementASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    // STATEMENTS (child)
    _fields.push_back({
        "STATEMENTS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<CompoundStatementASTNode*>(obj)->STATEMENTS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<CompoundStatementASTNode*>(obj)->STATEMENTS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;
}
    
// ---------------------------------------------------------------------
// AssignmentStatement AST
// ---------------------------------------------------------------------
AssignmentStatementASTNode::AssignmentStatementASTNode(std::unique_ptr<BaseASTNode> lhs, std::unique_ptr<BaseASTNode> rhs)
    : LHS(std::move(lhs)), RHS(std::move(rhs)) {}

void AssignmentStatementASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    // LHS (child)
    _fields.push_back({
        "LHS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<AssignmentStatementASTNode*>(obj)->LHS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<AssignmentStatementASTNode*>(obj)->LHS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    // RHS (child)
    _fields.push_back({
        "RHS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<AssignmentStatementASTNode*>(obj)->RHS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<AssignmentStatementASTNode*>(obj)->RHS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;
}

// ---------------------------------------------------------------------
// GotoStatement AST
// ---------------------------------------------------------------------
GotoStatementASTNode::GotoStatementASTNode(std::unique_ptr<BaseASTNode> label)
    : LABEL(std::move(label)) {}

void GotoStatementASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    // LABEL (child)
    _fields.push_back({
        "LABEL",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<GotoStatementASTNode*>(obj)->LABEL;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<GotoStatementASTNode*>(obj)->LABEL;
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

void registerStatementsNodes(::bucle::ast::LangRegistrar* reg) {
    if (reg) {
        reg->add<CompoundStatementASTNode>("CompoundStatementASTNode");
        reg->add<AssignmentStatementASTNode>("AssignmentStatementASTNode");
        reg->add<GotoStatementASTNode>("GotoStatementASTNode"); 
    }
}


} // namespace bucle::langs::pascalli::ast