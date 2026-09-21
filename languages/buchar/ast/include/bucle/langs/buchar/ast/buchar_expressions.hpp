// =============================================
// File: languages\buchar\ast\include\bucle\langs\buchar\ast\buchar_expressions.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_EXPRESSIONS_HPP
#define LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_EXPRESSIONS_HPP

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>
#include <bucle/langs/buchar/ast/accept_hook.hpp>

namespace bucle::langs::buchar::ast {

class UnaryOpASTNode : public ::bucle::ast::ReflectableASTNode<UnaryOpASTNode> {
    std::string op;
    std::unique_ptr<::bucle::ast::BaseASTNode> OPERAND;
public:
    UnaryOpASTNode() : op(""), OPERAND(nullptr) {}
    UnaryOpASTNode(const std::string& op, std::unique_ptr<::bucle::ast::BaseASTNode> OPERAND);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_op() const noexcept { return op; }
    const ::bucle::ast::BaseASTNode* get_OPERAND() const noexcept { return OPERAND.get(); }

    BUCHAR_ACCEPT()
};

class BinaryOpASTNode : public ::bucle::ast::ReflectableASTNode<BinaryOpASTNode> {
    std::string op;
    std::unique_ptr<::bucle::ast::BaseASTNode> LHS;
    std::unique_ptr<::bucle::ast::BaseASTNode> RHS;
public:
    BinaryOpASTNode() : op(""), LHS(nullptr), RHS(nullptr) {}
    BinaryOpASTNode(const std::string& op, std::unique_ptr<::bucle::ast::BaseASTNode> LHS, std::unique_ptr<::bucle::ast::BaseASTNode> RHS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_op() const noexcept { return op; }
    const ::bucle::ast::BaseASTNode* get_LHS() const noexcept { return LHS.get(); }
    const ::bucle::ast::BaseASTNode* get_RHS() const noexcept { return RHS.get(); }

    BUCHAR_ACCEPT()
};

class VariantIsASTNode : public ::bucle::ast::ReflectableASTNode<VariantIsASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> VALUE;
    std::unique_ptr<::bucle::ast::BaseASTNode> TYPE;
public:
    VariantIsASTNode() : VALUE(nullptr), TYPE(nullptr) {}
    VariantIsASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> VALUE, std::unique_ptr<::bucle::ast::BaseASTNode> TYPE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_VALUE() const noexcept { return VALUE.get(); }
    const ::bucle::ast::BaseASTNode* get_TYPE() const noexcept { return TYPE.get(); }

    BUCHAR_ACCEPT()
};

class VariantAsASTNode : public ::bucle::ast::ReflectableASTNode<VariantAsASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> VALUE;
    std::unique_ptr<::bucle::ast::BaseASTNode> TYPE;
public:
    VariantAsASTNode() : VALUE(nullptr), TYPE(nullptr) {}
    VariantAsASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> VALUE, std::unique_ptr<::bucle::ast::BaseASTNode> TYPE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_VALUE() const noexcept { return VALUE.get(); }
    const ::bucle::ast::BaseASTNode* get_TYPE() const noexcept { return TYPE.get(); }

    BUCHAR_ACCEPT()
};

class CallASTNode : public ::bucle::ast::ReflectableASTNode<CallASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> CALLEE;
    std::unique_ptr<::bucle::ast::BaseASTNode> ARGS;
public:
    CallASTNode() : CALLEE(nullptr), ARGS(nullptr) {}
    CallASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> CALLEE, std::unique_ptr<::bucle::ast::BaseASTNode> ARGS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_CALLEE() const noexcept { return CALLEE.get(); }
    const ::bucle::ast::BaseASTNode* get_ARGS() const noexcept { return ARGS.get(); }

    BUCHAR_ACCEPT()
};

class ArgItemASTNode : public ::bucle::ast::ReflectableASTNode<ArgItemASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> NAME;
    std::unique_ptr<::bucle::ast::BaseASTNode> VALUE;
    std::unique_ptr<::bucle::ast::BaseASTNode> NEXT;
public:
    ArgItemASTNode() : NAME(nullptr), VALUE(nullptr), NEXT(nullptr) {}
    ArgItemASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> NAME, std::unique_ptr<::bucle::ast::BaseASTNode> VALUE, std::unique_ptr<::bucle::ast::BaseASTNode> NEXT);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_NAME() const noexcept { return NAME.get(); }
    const ::bucle::ast::BaseASTNode* get_VALUE() const noexcept { return VALUE.get(); }
    const ::bucle::ast::BaseASTNode* get_NEXT() const noexcept { return NEXT.get(); }

    BUCHAR_ACCEPT()
};

class TupleLiteralASTNode : public ::bucle::ast::ReflectableASTNode<TupleLiteralASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENTS;
public:
    TupleLiteralASTNode() : ELEMENTS(nullptr) {}
    explicit TupleLiteralASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENTS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_ELEMENTS() const noexcept { return ELEMENTS.get(); }

    BUCHAR_ACCEPT()
};

class TupleUnpackASTNode : public ::bucle::ast::ReflectableASTNode<TupleUnpackASTNode> {
    std::string declare;
    std::string mutability;
    std::unique_ptr<::bucle::ast::BaseASTNode> TARGETS;
    std::unique_ptr<::bucle::ast::BaseASTNode> TYPE;
    std::unique_ptr<::bucle::ast::BaseASTNode> VALUE;
public:
    TupleUnpackASTNode() : declare(""), mutability(""), TARGETS(nullptr), TYPE(nullptr), VALUE(nullptr) {}
    TupleUnpackASTNode(const std::string& declare, const std::string& mutability, std::unique_ptr<::bucle::ast::BaseASTNode> TARGETS, std::unique_ptr<::bucle::ast::BaseASTNode> TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> VALUE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_declare() const noexcept { return declare; }
    const std::string& get_mutability() const noexcept { return mutability; }
    const ::bucle::ast::BaseASTNode* get_TARGETS() const noexcept { return TARGETS.get(); }
    const ::bucle::ast::BaseASTNode* get_TYPE() const noexcept { return TYPE.get(); }
    const ::bucle::ast::BaseASTNode* get_VALUE() const noexcept { return VALUE.get(); }

    BUCHAR_ACCEPT()
};

class MemberExprASTNode : public ::bucle::ast::ReflectableASTNode<MemberExprASTNode> {
    std::string member_name;
    std::string bracket_kind;
    std::unique_ptr<::bucle::ast::BaseASTNode> OBJECT;
    std::unique_ptr<::bucle::ast::BaseASTNode> ARGS;
    std::unique_ptr<::bucle::ast::BaseASTNode> BRACKET_ARGS;
public:
    MemberExprASTNode() : member_name(""), bracket_kind(""), OBJECT(nullptr), ARGS(nullptr), BRACKET_ARGS(nullptr) {}
    MemberExprASTNode(const std::string& member_name, const std::string& bracket_kind, std::unique_ptr<::bucle::ast::BaseASTNode> OBJECT, std::unique_ptr<::bucle::ast::BaseASTNode> ARGS, std::unique_ptr<::bucle::ast::BaseASTNode> BRACKET_ARGS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_member_name() const noexcept { return member_name; }
    const std::string& get_bracket_kind() const noexcept { return bracket_kind; }
    const ::bucle::ast::BaseASTNode* get_OBJECT() const noexcept { return OBJECT.get(); }
    const ::bucle::ast::BaseASTNode* get_ARGS() const noexcept { return ARGS.get(); }
    const ::bucle::ast::BaseASTNode* get_BRACKET_ARGS() const noexcept { return BRACKET_ARGS.get(); }

    BUCHAR_ACCEPT()
};

class SubscriptASTNode : public ::bucle::ast::ReflectableASTNode<SubscriptASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> OBJECT;
    std::unique_ptr<::bucle::ast::BaseASTNode> INDICES;
public:
    SubscriptASTNode() : OBJECT(nullptr), INDICES(nullptr) {}
    SubscriptASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> OBJECT, std::unique_ptr<::bucle::ast::BaseASTNode> INDICES);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_OBJECT() const noexcept { return OBJECT.get(); }
    const ::bucle::ast::BaseASTNode* get_INDICES() const noexcept { return INDICES.get(); }

    BUCHAR_ACCEPT()
};

class ArrayLiteralASTNode : public ::bucle::ast::ReflectableASTNode<ArrayLiteralASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENTS;
public:
    ArrayLiteralASTNode() : ELEMENTS(nullptr) {}
    explicit ArrayLiteralASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENTS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_ELEMENTS() const noexcept { return ELEMENTS.get(); }

    BUCHAR_ACCEPT()
};

class ListingLiteralASTNode : public ::bucle::ast::ReflectableASTNode<ListingLiteralASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENTS;
public:
    ListingLiteralASTNode() : ELEMENTS(nullptr) {}
    explicit ListingLiteralASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENTS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_ELEMENTS() const noexcept { return ELEMENTS.get(); }

    BUCHAR_ACCEPT()
};

class RefExprASTNode : public ::bucle::ast::ReflectableASTNode<RefExprASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> OPERAND;
public:
    RefExprASTNode() : OPERAND(nullptr) {}
    explicit RefExprASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> OPERAND);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_OPERAND() const noexcept { return OPERAND.get(); }

    BUCHAR_ACCEPT()
};

class ArrayConstructorASTNode : public ::bucle::ast::ReflectableASTNode<ArrayConstructorASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> TYPE;
    std::unique_ptr<::bucle::ast::BaseASTNode> ARGS;
public:
    ArrayConstructorASTNode() : TYPE(nullptr), ARGS(nullptr) {}
    ArrayConstructorASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> ARGS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_TYPE() const noexcept { return TYPE.get(); }
    const ::bucle::ast::BaseASTNode* get_ARGS() const noexcept { return ARGS.get(); }

    BUCHAR_ACCEPT()
};

class DynArrayConstructorASTNode : public ::bucle::ast::ReflectableASTNode<DynArrayConstructorASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> TYPE;
    std::unique_ptr<::bucle::ast::BaseASTNode> ARGS;
public:
    DynArrayConstructorASTNode() : TYPE(nullptr), ARGS(nullptr) {}
    DynArrayConstructorASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> ARGS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_TYPE() const noexcept { return TYPE.get(); }
    const ::bucle::ast::BaseASTNode* get_ARGS() const noexcept { return ARGS.get(); }

    BUCHAR_ACCEPT()
};

class ListConstructorASTNode : public ::bucle::ast::ReflectableASTNode<ListConstructorASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE;
    std::unique_ptr<::bucle::ast::BaseASTNode> ARGS;
public:
    ListConstructorASTNode() : ELEMENT_TYPE(nullptr), ARGS(nullptr) {}
    ListConstructorASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> ARGS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_ELEMENT_TYPE() const noexcept { return ELEMENT_TYPE.get(); }
    const ::bucle::ast::BaseASTNode* get_ARGS() const noexcept { return ARGS.get(); }

    BUCHAR_ACCEPT()
};

class SetConstructorASTNode : public ::bucle::ast::ReflectableASTNode<SetConstructorASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE;
    std::unique_ptr<::bucle::ast::BaseASTNode> ARGS;
public:
    SetConstructorASTNode() : ELEMENT_TYPE(nullptr), ARGS(nullptr) {}
    SetConstructorASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> ARGS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_ELEMENT_TYPE() const noexcept { return ELEMENT_TYPE.get(); }
    const ::bucle::ast::BaseASTNode* get_ARGS() const noexcept { return ARGS.get(); }

    BUCHAR_ACCEPT()
};

class AssocConstructorASTNode : public ::bucle::ast::ReflectableASTNode<AssocConstructorASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> KEY_TYPE;
    std::unique_ptr<::bucle::ast::BaseASTNode> VALUE_TYPE;
    std::unique_ptr<::bucle::ast::BaseASTNode> ARGS;
public:
    AssocConstructorASTNode() : KEY_TYPE(nullptr), VALUE_TYPE(nullptr), ARGS(nullptr) {}
    AssocConstructorASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> KEY_TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> VALUE_TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> ARGS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_KEY_TYPE() const noexcept { return KEY_TYPE.get(); }
    const ::bucle::ast::BaseASTNode* get_VALUE_TYPE() const noexcept { return VALUE_TYPE.get(); }
    const ::bucle::ast::BaseASTNode* get_ARGS() const noexcept { return ARGS.get(); }

    BUCHAR_ACCEPT()
};

class SparseMatrixConstructorASTNode : public ::bucle::ast::ReflectableASTNode<SparseMatrixConstructorASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> TYPE;
    std::unique_ptr<::bucle::ast::BaseASTNode> ARGS;
public:
    SparseMatrixConstructorASTNode() : TYPE(nullptr), ARGS(nullptr) {}
    SparseMatrixConstructorASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> ARGS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_TYPE() const noexcept { return TYPE.get(); }
    const ::bucle::ast::BaseASTNode* get_ARGS() const noexcept { return ARGS.get(); }

    BUCHAR_ACCEPT()
};

void registerExpressionNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::buchar::ast

#endif // LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_EXPRESSIONS_HPP
