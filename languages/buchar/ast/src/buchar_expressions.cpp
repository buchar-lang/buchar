// =============================================
// File: languages\buchar\ast\src\buchar_expressions.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/ast/buchar_expressions.hpp>
#include <bucle/compiler/frontend/ast/ast_registry.hpp>

#include <cstdlib>
#include <memory>
#include <string>
#include <utility>

namespace bucle::langs::buchar::ast {

UnaryOpASTNode::UnaryOpASTNode(const std::string& op, std::unique_ptr<::bucle::ast::BaseASTNode> OPERAND)
    : op(op), OPERAND(std::move(OPERAND)) {}

void UnaryOpASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "op",
        [](void* obj, const std::string& txt) {
            static_cast<UnaryOpASTNode*>(obj)->op = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<UnaryOpASTNode*>(obj)->op;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<UnaryOpASTNode*>(obj)->op = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<UnaryOpASTNode*>(obj)->op;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "OPERAND",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<UnaryOpASTNode*>(obj)->OPERAND;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<UnaryOpASTNode*>(obj)->OPERAND;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

BinaryOpASTNode::BinaryOpASTNode(const std::string& op, std::unique_ptr<::bucle::ast::BaseASTNode> LHS, std::unique_ptr<::bucle::ast::BaseASTNode> RHS)
    : op(op), LHS(std::move(LHS)), RHS(std::move(RHS)) {}

void BinaryOpASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "op",
        [](void* obj, const std::string& txt) {
            static_cast<BinaryOpASTNode*>(obj)->op = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<BinaryOpASTNode*>(obj)->op;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<BinaryOpASTNode*>(obj)->op = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<BinaryOpASTNode*>(obj)->op;
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

    _fields.push_back({
        "LHS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<BinaryOpASTNode*>(obj)->LHS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<BinaryOpASTNode*>(obj)->LHS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "RHS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<BinaryOpASTNode*>(obj)->RHS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<BinaryOpASTNode*>(obj)->RHS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

CallASTNode::CallASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> CALLEE, std::unique_ptr<::bucle::ast::BaseASTNode> ARGS)
    : CALLEE(std::move(CALLEE)), ARGS(std::move(ARGS)) {}

void CallASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "CALLEE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<CallASTNode*>(obj)->CALLEE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<CallASTNode*>(obj)->CALLEE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "ARGS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<CallASTNode*>(obj)->ARGS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<CallASTNode*>(obj)->ARGS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

ArgItemASTNode::ArgItemASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> VALUE, std::unique_ptr<::bucle::ast::BaseASTNode> NEXT)
    : VALUE(std::move(VALUE)), NEXT(std::move(NEXT)) {}

void ArgItemASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "VALUE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ArgItemASTNode*>(obj)->VALUE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ArgItemASTNode*>(obj)->VALUE;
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
            auto& fieldPtr = static_cast<ArgItemASTNode*>(obj)->NEXT;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ArgItemASTNode*>(obj)->NEXT;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

void registerExpressionNodes(::bucle::ast::LangRegistrar* reg) {
    if (!reg) return;
    reg->add<UnaryOpASTNode>("UnaryOpASTNode");
    reg->add<BinaryOpASTNode>("BinaryOpASTNode");
    reg->add<CallASTNode>("CallASTNode");
    reg->add<ArgItemASTNode>("ArgItemASTNode");
}

} // namespace bucle::langs::buchar::ast
