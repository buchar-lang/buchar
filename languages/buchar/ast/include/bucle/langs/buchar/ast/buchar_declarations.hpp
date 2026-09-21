// =============================================
// File: languages\buchar\ast\include\bucle\langs\buchar\ast\buchar_declarations.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_DECLARATIONS_HPP
#define LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_DECLARATIONS_HPP

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>
#include <bucle/langs/buchar/ast/accept_hook.hpp>

namespace bucle::langs::buchar::ast {

class LetValueDeclASTNode : public ::bucle::ast::ReflectableASTNode<LetValueDeclASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> NAME;
    std::unique_ptr<::bucle::ast::BaseASTNode> TYPE;
    std::unique_ptr<::bucle::ast::BaseASTNode> VALUE;
    std::unique_ptr<::bucle::ast::BaseASTNode> SOURCE_UNIT;
public:
    LetValueDeclASTNode() : NAME(nullptr), TYPE(nullptr), VALUE(nullptr), SOURCE_UNIT(nullptr) {}
    LetValueDeclASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> NAME, std::unique_ptr<::bucle::ast::BaseASTNode> TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> VALUE, std::unique_ptr<::bucle::ast::BaseASTNode> SOURCE_UNIT);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_NAME() const noexcept { return NAME.get(); }
    const ::bucle::ast::BaseASTNode* get_TYPE() const noexcept { return TYPE.get(); }
    const ::bucle::ast::BaseASTNode* get_VALUE() const noexcept { return VALUE.get(); }
    const ::bucle::ast::BaseASTNode* get_SOURCE_UNIT() const noexcept { return SOURCE_UNIT.get(); }

    BUCHAR_ACCEPT()
};

class ExpressionDeclASTNode : public ::bucle::ast::ReflectableASTNode<ExpressionDeclASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> NAME;
    std::unique_ptr<::bucle::ast::BaseASTNode> FORMALS;
    std::unique_ptr<::bucle::ast::BaseASTNode> BODY;
public:
    ExpressionDeclASTNode() : NAME(nullptr), FORMALS(nullptr), BODY(nullptr) {}
    ExpressionDeclASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> NAME, std::unique_ptr<::bucle::ast::BaseASTNode> FORMALS, std::unique_ptr<::bucle::ast::BaseASTNode> BODY);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_NAME() const noexcept { return NAME.get(); }
    const ::bucle::ast::BaseASTNode* get_FORMALS() const noexcept { return FORMALS.get(); }
    const ::bucle::ast::BaseASTNode* get_BODY() const noexcept { return BODY.get(); }

    BUCHAR_ACCEPT()
};

class ExpressionGroupDeclASTNode : public ::bucle::ast::ReflectableASTNode<ExpressionGroupDeclASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> TARGETS;
    std::unique_ptr<::bucle::ast::BaseASTNode> BODY;
public:
    ExpressionGroupDeclASTNode() : TARGETS(nullptr), BODY(nullptr) {}
    ExpressionGroupDeclASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> TARGETS, std::unique_ptr<::bucle::ast::BaseASTNode> BODY);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_TARGETS() const noexcept { return TARGETS.get(); }
    const ::bucle::ast::BaseASTNode* get_BODY() const noexcept { return BODY.get(); }

    BUCHAR_ACCEPT()
};

class DeriveDeclASTNode : public ::bucle::ast::ReflectableASTNode<DeriveDeclASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> NAME;
    std::unique_ptr<::bucle::ast::BaseASTNode> FORMALS;
    std::unique_ptr<::bucle::ast::BaseASTNode> OUTPUTS;
    std::unique_ptr<::bucle::ast::BaseASTNode> BODY;
public:
    DeriveDeclASTNode() : NAME(nullptr), FORMALS(nullptr), OUTPUTS(nullptr), BODY(nullptr) {}
    DeriveDeclASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> NAME, std::unique_ptr<::bucle::ast::BaseASTNode> FORMALS, std::unique_ptr<::bucle::ast::BaseASTNode> OUTPUTS, std::unique_ptr<::bucle::ast::BaseASTNode> BODY);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_NAME() const noexcept { return NAME.get(); }
    const ::bucle::ast::BaseASTNode* get_FORMALS() const noexcept { return FORMALS.get(); }
    const ::bucle::ast::BaseASTNode* get_OUTPUTS() const noexcept { return OUTPUTS.get(); }
    const ::bucle::ast::BaseASTNode* get_BODY() const noexcept { return BODY.get(); }

    BUCHAR_ACCEPT()
};

class VarValueDeclASTNode : public ::bucle::ast::ReflectableASTNode<VarValueDeclASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> NAME;
    std::unique_ptr<::bucle::ast::BaseASTNode> TYPE;
    std::unique_ptr<::bucle::ast::BaseASTNode> VALUE;
    std::unique_ptr<::bucle::ast::BaseASTNode> SOURCE_UNIT;
public:
    VarValueDeclASTNode() : NAME(nullptr), TYPE(nullptr), VALUE(nullptr), SOURCE_UNIT(nullptr) {}
    VarValueDeclASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> NAME, std::unique_ptr<::bucle::ast::BaseASTNode> TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> VALUE, std::unique_ptr<::bucle::ast::BaseASTNode> SOURCE_UNIT);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_NAME() const noexcept { return NAME.get(); }
    const ::bucle::ast::BaseASTNode* get_TYPE() const noexcept { return TYPE.get(); }
    const ::bucle::ast::BaseASTNode* get_VALUE() const noexcept { return VALUE.get(); }
    const ::bucle::ast::BaseASTNode* get_SOURCE_UNIT() const noexcept { return SOURCE_UNIT.get(); }

    BUCHAR_ACCEPT()
};

class GroupedValueDeclASTNode : public ::bucle::ast::ReflectableASTNode<GroupedValueDeclASTNode> {
    std::string mutability;
    std::unique_ptr<::bucle::ast::BaseASTNode> NAMES;
    std::unique_ptr<::bucle::ast::BaseASTNode> TYPE;
    std::unique_ptr<::bucle::ast::BaseASTNode> VALUES;
public:
    GroupedValueDeclASTNode() : mutability(""), NAMES(nullptr), TYPE(nullptr), VALUES(nullptr) {}
    GroupedValueDeclASTNode(const std::string& mutability, std::unique_ptr<::bucle::ast::BaseASTNode> NAMES, std::unique_ptr<::bucle::ast::BaseASTNode> TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> VALUES);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_mutability() const noexcept { return mutability; }
    const ::bucle::ast::BaseASTNode* get_NAMES() const noexcept { return NAMES.get(); }
    const ::bucle::ast::BaseASTNode* get_TYPE() const noexcept { return TYPE.get(); }
    const ::bucle::ast::BaseASTNode* get_VALUES() const noexcept { return VALUES.get(); }

    BUCHAR_ACCEPT()
};

class DefFunctionDeclASTNode : public ::bucle::ast::ReflectableASTNode<DefFunctionDeclASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> NAME;
    std::unique_ptr<::bucle::ast::BaseASTNode> PARAMS;
    std::unique_ptr<::bucle::ast::BaseASTNode> RETURN_TYPE;
    std::unique_ptr<::bucle::ast::BaseASTNode> BODY;
public:
    DefFunctionDeclASTNode() : NAME(nullptr), PARAMS(nullptr), RETURN_TYPE(nullptr), BODY(nullptr) {}
    DefFunctionDeclASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> NAME, std::unique_ptr<::bucle::ast::BaseASTNode> PARAMS, std::unique_ptr<::bucle::ast::BaseASTNode> RETURN_TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> BODY);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_NAME() const noexcept { return NAME.get(); }
    const ::bucle::ast::BaseASTNode* get_PARAMS() const noexcept { return PARAMS.get(); }
    const ::bucle::ast::BaseASTNode* get_RETURN_TYPE() const noexcept { return RETURN_TYPE.get(); }
    const ::bucle::ast::BaseASTNode* get_BODY() const noexcept { return BODY.get(); }

    BUCHAR_ACCEPT()
};

class FormalParamASTNode : public ::bucle::ast::ReflectableASTNode<FormalParamASTNode> {
    std::string name;
    std::unique_ptr<::bucle::ast::BaseASTNode> TYPE;
    std::unique_ptr<::bucle::ast::BaseASTNode> NEXT;
public:
    FormalParamASTNode() : name(""), TYPE(nullptr), NEXT(nullptr) {}
    FormalParamASTNode(const std::string& name, std::unique_ptr<::bucle::ast::BaseASTNode> TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> NEXT);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_name() const noexcept { return name; }
    const ::bucle::ast::BaseASTNode* get_TYPE() const noexcept { return TYPE.get(); }
    const ::bucle::ast::BaseASTNode* get_NEXT() const noexcept { return NEXT.get(); }

    BUCHAR_ACCEPT()
};

class DefParamASTNode : public ::bucle::ast::ReflectableASTNode<DefParamASTNode> {
    std::string mode;
    std::unique_ptr<::bucle::ast::BaseASTNode> NAME;
    std::unique_ptr<::bucle::ast::BaseASTNode> TYPE;
    std::unique_ptr<::bucle::ast::BaseASTNode> NEXT;
public:
    DefParamASTNode() : mode(""), NAME(nullptr), TYPE(nullptr), NEXT(nullptr) {}
    DefParamASTNode(const std::string& mode, std::unique_ptr<::bucle::ast::BaseASTNode> NAME, std::unique_ptr<::bucle::ast::BaseASTNode> TYPE, std::unique_ptr<::bucle::ast::BaseASTNode> NEXT);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_mode() const noexcept { return mode; }
    const ::bucle::ast::BaseASTNode* get_NAME() const noexcept { return NAME.get(); }
    const ::bucle::ast::BaseASTNode* get_TYPE() const noexcept { return TYPE.get(); }
    const ::bucle::ast::BaseASTNode* get_NEXT() const noexcept { return NEXT.get(); }

    BUCHAR_ACCEPT()
};

class BasedimDeclASTNode : public ::bucle::ast::ReflectableASTNode<BasedimDeclASTNode> {
    std::string system_name;
    std::unique_ptr<::bucle::ast::BaseASTNode> BASES;
public:
    BasedimDeclASTNode() : system_name(""), BASES(nullptr) {}
    BasedimDeclASTNode(const std::string& system_name, std::unique_ptr<::bucle::ast::BaseASTNode> BASES);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_system_name() const noexcept { return system_name; }
    const ::bucle::ast::BaseASTNode* get_BASES() const noexcept { return BASES.get(); }

    BUCHAR_ACCEPT()
};

class BaseNameItemASTNode : public ::bucle::ast::ReflectableASTNode<BaseNameItemASTNode> {
    std::string dim_name;
    std::unique_ptr<::bucle::ast::BaseASTNode> NEXT;
public:
    BaseNameItemASTNode() : dim_name(""), NEXT(nullptr) {}
    BaseNameItemASTNode(const std::string& dim_name, std::unique_ptr<::bucle::ast::BaseASTNode> NEXT);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_dim_name() const noexcept { return dim_name; }
    const ::bucle::ast::BaseASTNode* get_NEXT() const noexcept { return NEXT.get(); }

    BUCHAR_ACCEPT()
};

class DimDeclASTNode : public ::bucle::ast::ReflectableASTNode<DimDeclASTNode> {
    std::string name;
    std::unique_ptr<::bucle::ast::BaseASTNode> DIM_EXPR;
public:
    DimDeclASTNode() : name(""), DIM_EXPR(nullptr) {}
    DimDeclASTNode(const std::string& name, std::unique_ptr<::bucle::ast::BaseASTNode> DIM_EXPR);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_name() const noexcept { return name; }
    const ::bucle::ast::BaseASTNode* get_DIM_EXPR() const noexcept { return DIM_EXPR.get(); }

    BUCHAR_ACCEPT()
};

class UnitDeclASTNode : public ::bucle::ast::ReflectableASTNode<UnitDeclASTNode> {
    std::string name;
    std::unique_ptr<::bucle::ast::BaseASTNode> DIM_EXPR;
public:
    UnitDeclASTNode() : name(""), DIM_EXPR(nullptr) {}
    UnitDeclASTNode(const std::string& name, std::unique_ptr<::bucle::ast::BaseASTNode> DIM_EXPR);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_name() const noexcept { return name; }
    const ::bucle::ast::BaseASTNode* get_DIM_EXPR() const noexcept { return DIM_EXPR.get(); }

    BUCHAR_ACCEPT()
};

void registerDeclarationNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::buchar::ast

#endif // LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_DECLARATIONS_HPP
