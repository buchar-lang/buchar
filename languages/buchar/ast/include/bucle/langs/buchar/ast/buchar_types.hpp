// =============================================
// File: languages\buchar\ast\include\bucle\langs\buchar\ast\buchar_types.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_TYPES_HPP
#define LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_TYPES_HPP

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>
#include <bucle/langs/buchar/ast/accept_hook.hpp>

namespace bucle::langs::buchar::ast {

class PrimitiveTypeASTNode : public ::bucle::ast::ReflectableASTNode<PrimitiveTypeASTNode> {
    std::string name;
public:
    PrimitiveTypeASTNode() : name("") {}
    explicit PrimitiveTypeASTNode(const std::string& name);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_name() const noexcept { return name; }

    BUCHAR_ACCEPT()
};

class FixedStringTypeASTNode : public ::bucle::ast::ReflectableASTNode<FixedStringTypeASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> CAPACITY;
public:
    FixedStringTypeASTNode() : CAPACITY(nullptr) {}
    explicit FixedStringTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> CAPACITY);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_CAPACITY() const noexcept { return CAPACITY.get(); }

    BUCHAR_ACCEPT()
};

class QuantityTypeASTNode : public ::bucle::ast::ReflectableASTNode<QuantityTypeASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> DIM_EXPR;
public:
    QuantityTypeASTNode() : DIM_EXPR(nullptr) {}
    explicit QuantityTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> DIM_EXPR);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_DIM_EXPR() const noexcept { return DIM_EXPR.get(); }

    BUCHAR_ACCEPT()
};

class QuantityArrayTypeASTNode : public ::bucle::ast::ReflectableASTNode<QuantityArrayTypeASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> DIM_EXPR;
    std::unique_ptr<::bucle::ast::BaseASTNode> SIZE_NODE;
public:
    QuantityArrayTypeASTNode() : DIM_EXPR(nullptr), SIZE_NODE(nullptr) {}
    QuantityArrayTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> DIM_EXPR, std::unique_ptr<::bucle::ast::BaseASTNode> SIZE_NODE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_DIM_EXPR() const noexcept { return DIM_EXPR.get(); }
    const ::bucle::ast::BaseASTNode* get_SIZE_NODE() const noexcept { return SIZE_NODE.get(); }

    BUCHAR_ACCEPT()
};

class TupleTypeASTNode : public ::bucle::ast::ReflectableASTNode<TupleTypeASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENTS;
public:
    TupleTypeASTNode() : ELEMENTS(nullptr) {}
    explicit TupleTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENTS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_ELEMENTS() const noexcept { return ELEMENTS.get(); }

    BUCHAR_ACCEPT()
};

class ArrayTypeASTNode : public ::bucle::ast::ReflectableASTNode<ArrayTypeASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE;
public:
    ArrayTypeASTNode() : ELEMENT_TYPE(nullptr) {}
    explicit ArrayTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_ELEMENT_TYPE() const noexcept { return ELEMENT_TYPE.get(); }

    BUCHAR_ACCEPT()
};

class DynArrayTypeASTNode : public ::bucle::ast::ReflectableASTNode<DynArrayTypeASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE;
    std::unique_ptr<::bucle::ast::BaseASTNode> DIMS;
    std::string spelling;
public:
    DynArrayTypeASTNode() : ELEMENT_TYPE(nullptr), DIMS(nullptr), spelling("") {}
    DynArrayTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> DIMS, const std::string& spelling);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_ELEMENT_TYPE() const noexcept { return ELEMENT_TYPE.get(); }
    const ::bucle::ast::BaseASTNode* get_DIMS() const noexcept { return DIMS.get(); }
    const std::string& get_spelling() const noexcept { return spelling; }

    BUCHAR_ACCEPT()
};

class SparseArrayTypeASTNode : public ::bucle::ast::ReflectableASTNode<SparseArrayTypeASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE;
    std::unique_ptr<::bucle::ast::BaseASTNode> DIMS;
public:
    SparseArrayTypeASTNode() : ELEMENT_TYPE(nullptr), DIMS(nullptr) {}
    SparseArrayTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> DIMS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_ELEMENT_TYPE() const noexcept { return ELEMENT_TYPE.get(); }
    const ::bucle::ast::BaseASTNode* get_DIMS() const noexcept { return DIMS.get(); }

    BUCHAR_ACCEPT()
};

class SparseMatrixTypeASTNode : public ::bucle::ast::ReflectableASTNode<SparseMatrixTypeASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE;
    std::unique_ptr<::bucle::ast::BaseASTNode> DIMS;
public:
    SparseMatrixTypeASTNode() : ELEMENT_TYPE(nullptr), DIMS(nullptr) {}
    SparseMatrixTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> DIMS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_ELEMENT_TYPE() const noexcept { return ELEMENT_TYPE.get(); }
    const ::bucle::ast::BaseASTNode* get_DIMS() const noexcept { return DIMS.get(); }

    BUCHAR_ACCEPT()
};

class StaticArrayTypeASTNode : public ::bucle::ast::ReflectableASTNode<StaticArrayTypeASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE;
    std::unique_ptr<::bucle::ast::BaseASTNode> DIMS;
public:
    StaticArrayTypeASTNode() : ELEMENT_TYPE(nullptr), DIMS(nullptr) {}
    StaticArrayTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> DIMS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_ELEMENT_TYPE() const noexcept { return ELEMENT_TYPE.get(); }
    const ::bucle::ast::BaseASTNode* get_DIMS() const noexcept { return DIMS.get(); }

    BUCHAR_ACCEPT()
};

class ViewTypeASTNode : public ::bucle::ast::ReflectableASTNode<ViewTypeASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE;
    std::unique_ptr<::bucle::ast::BaseASTNode> DIMS;
public:
    ViewTypeASTNode() : ELEMENT_TYPE(nullptr), DIMS(nullptr) {}
    ViewTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> DIMS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_ELEMENT_TYPE() const noexcept { return ELEMENT_TYPE.get(); }
    const ::bucle::ast::BaseASTNode* get_DIMS() const noexcept { return DIMS.get(); }

    BUCHAR_ACCEPT()
};

class SliceSpecASTNode : public ::bucle::ast::ReflectableASTNode<SliceSpecASTNode> {
    std::string is_range;
    std::unique_ptr<::bucle::ast::BaseASTNode> LOWER;
    std::unique_ptr<::bucle::ast::BaseASTNode> UPPER;
public:
    SliceSpecASTNode() : is_range(""), LOWER(nullptr), UPPER(nullptr) {}
    SliceSpecASTNode(const std::string& is_range, std::unique_ptr<::bucle::ast::BaseASTNode> LOWER, std::unique_ptr<::bucle::ast::BaseASTNode> UPPER);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_is_range() const noexcept { return is_range; }
    const ::bucle::ast::BaseASTNode* get_LOWER() const noexcept { return LOWER.get(); }
    const ::bucle::ast::BaseASTNode* get_UPPER() const noexcept { return UPPER.get(); }

    BUCHAR_ACCEPT()
};

class ViewConstructorASTNode : public ::bucle::ast::ReflectableASTNode<ViewConstructorASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE;
    std::unique_ptr<::bucle::ast::BaseASTNode> SPECS;
    std::unique_ptr<::bucle::ast::BaseASTNode> ARGS;
public:
    ViewConstructorASTNode() : ELEMENT_TYPE(nullptr), SPECS(nullptr), ARGS(nullptr) {}
    ViewConstructorASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> SPECS, std::unique_ptr<::bucle::ast::BaseASTNode> ARGS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_ELEMENT_TYPE() const noexcept { return ELEMENT_TYPE.get(); }
    const ::bucle::ast::BaseASTNode* get_SPECS() const noexcept { return SPECS.get(); }
    const ::bucle::ast::BaseASTNode* get_ARGS() const noexcept { return ARGS.get(); }

    BUCHAR_ACCEPT()
};

class StringSliceASTNode : public ::bucle::ast::ReflectableASTNode<StringSliceASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> SPECS;
    std::unique_ptr<::bucle::ast::BaseASTNode> SOURCE;
public:
    StringSliceASTNode() : SPECS(nullptr), SOURCE(nullptr) {}
    StringSliceASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> SPECS, std::unique_ptr<::bucle::ast::BaseASTNode> SOURCE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_SPECS() const noexcept { return SPECS.get(); }
    const ::bucle::ast::BaseASTNode* get_SOURCE() const noexcept { return SOURCE.get(); }

    BUCHAR_ACCEPT()
};

class RefTypeASTNode : public ::bucle::ast::ReflectableASTNode<RefTypeASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE;
public:
    RefTypeASTNode() : ELEMENT_TYPE(nullptr) {}
    explicit RefTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_ELEMENT_TYPE() const noexcept { return ELEMENT_TYPE.get(); }

    BUCHAR_ACCEPT()
};

class ListTypeASTNode : public ::bucle::ast::ReflectableASTNode<ListTypeASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE;
public:
    ListTypeASTNode() : ELEMENT_TYPE(nullptr) {}
    explicit ListTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_ELEMENT_TYPE() const noexcept { return ELEMENT_TYPE.get(); }

    BUCHAR_ACCEPT()
};

class SetTypeASTNode : public ::bucle::ast::ReflectableASTNode<SetTypeASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE;
public:
    SetTypeASTNode() : ELEMENT_TYPE(nullptr) {}
    explicit SetTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_ELEMENT_TYPE() const noexcept { return ELEMENT_TYPE.get(); }

    BUCHAR_ACCEPT()
};

class AssocTypeASTNode : public ::bucle::ast::ReflectableASTNode<AssocTypeASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> KEY_TYPE;
    std::unique_ptr<::bucle::ast::BaseASTNode> VALUE_TYPE;
public:
    AssocTypeASTNode() : KEY_TYPE(nullptr), VALUE_TYPE(nullptr) {}
    AssocTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> KEY_TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> VALUE_TYPE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_KEY_TYPE() const noexcept { return KEY_TYPE.get(); }
    const ::bucle::ast::BaseASTNode* get_VALUE_TYPE() const noexcept { return VALUE_TYPE.get(); }

    BUCHAR_ACCEPT()
};

class DefTypeSpecASTNode : public ::bucle::ast::ReflectableASTNode<DefTypeSpecASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> PARAMS;
    std::unique_ptr<::bucle::ast::BaseASTNode> RETURN_TYPE;
public:
    DefTypeSpecASTNode() : PARAMS(nullptr), RETURN_TYPE(nullptr) {}
    DefTypeSpecASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> PARAMS, std::unique_ptr<::bucle::ast::BaseASTNode> RETURN_TYPE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_PARAMS() const noexcept { return PARAMS.get(); }
    const ::bucle::ast::BaseASTNode* get_RETURN_TYPE() const noexcept { return RETURN_TYPE.get(); }

    BUCHAR_ACCEPT()
};

void registerTypeNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::buchar::ast

#endif // LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_TYPES_HPP
