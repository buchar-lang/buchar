// =============================================
// File: languages\pascalli\ast\src\pascalli_statements.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/langs/pascalli/ast/pascalli_statements.hpp>
#include <buchar/ast/ast_registry.hpp>
#include <algorithm>
#include <cstdlib>
#include <memory>

namespace buchar::langs::pascalli::ast {

// ---------------------------------------------------------------------
// CompoundStatement AST
// ---------------------------------------------------------------------
CompoundStatementASTNode::CompoundStatementASTNode(std::unique_ptr<BaseASTNode> stmt)
    : STATEMENTS(std::move(stmt)) {}

void CompoundStatementASTNode::initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields) {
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
    _fields.back().role = ::buchar::ast::FieldRole::Child;
}
    
// ---------------------------------------------------------------------
// AssignmentStatement AST
// ---------------------------------------------------------------------
AssignmentStatementASTNode::AssignmentStatementASTNode(std::unique_ptr<BaseASTNode> lhs, std::unique_ptr<BaseASTNode> rhs)
    : LHS(std::move(lhs)), RHS(std::move(rhs)) {}

void AssignmentStatementASTNode::initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields) {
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
    _fields.back().role = ::buchar::ast::FieldRole::Child;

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
    _fields.back().role = ::buchar::ast::FieldRole::Child;
}

// ---------------------------------------------------------------------    
// --- Registration helpers ---
// ---------------------------------------------------------------------    

void registerStatementsNodes(::buchar::ast::LangRegistrar* reg) {
    if (reg) {
        reg->add<CompoundStatementASTNode>("CompoundStatementASTNode");
        reg->add<AssignmentStatementASTNode>("AssignmentStatementASTNode");
    }
}


} // namespace buchar::langs::pascalli::ast