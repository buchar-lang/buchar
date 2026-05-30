// =============================================
// File: languages\buchar\ast\include\bucle\langs\buchar\ast\buchar_symbolic.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_SYMBOLIC_HPP
#define LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_SYMBOLIC_HPP

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>
#include <bucle/langs/buchar/ast/accept_hook.hpp>

namespace bucle::langs::buchar::ast {

class SymDiffASTNode : public ::bucle::ast::ReflectableASTNode<SymDiffASTNode> {
    std::string var_name;
    std::string order;
    std::unique_ptr<::bucle::ast::BaseASTNode> EXPR;
public:
    SymDiffASTNode() : var_name(""), order(""), EXPR(nullptr) {}
    SymDiffASTNode(const std::string& var_name, const std::string& order, std::unique_ptr<::bucle::ast::BaseASTNode> EXPR);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_var_name() const noexcept { return var_name; }
    const std::string& get_order() const noexcept { return order; }
    const ::bucle::ast::BaseASTNode* get_EXPR() const noexcept { return EXPR.get(); }

    BUCHAR_ACCEPT()
};

class SymSimplifyASTNode : public ::bucle::ast::ReflectableASTNode<SymSimplifyASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> EXPR;
public:
    SymSimplifyASTNode() : EXPR(nullptr) {}
    explicit SymSimplifyASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> EXPR);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_EXPR() const noexcept { return EXPR.get(); }

    BUCHAR_ACCEPT()
};

class SymExpandASTNode : public ::bucle::ast::ReflectableASTNode<SymExpandASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> EXPR;
public:
    SymExpandASTNode() : EXPR(nullptr) {}
    explicit SymExpandASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> EXPR);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_EXPR() const noexcept { return EXPR.get(); }

    BUCHAR_ACCEPT()
};

class SymFactorASTNode : public ::bucle::ast::ReflectableASTNode<SymFactorASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> EXPR;
public:
    SymFactorASTNode() : EXPR(nullptr) {}
    explicit SymFactorASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> EXPR);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_EXPR() const noexcept { return EXPR.get(); }

    BUCHAR_ACCEPT()
};

class SymCanonicalASTNode : public ::bucle::ast::ReflectableASTNode<SymCanonicalASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> EXPR;
public:
    SymCanonicalASTNode() : EXPR(nullptr) {}
    explicit SymCanonicalASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> EXPR);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_EXPR() const noexcept { return EXPR.get(); }

    BUCHAR_ACCEPT()
};

class SymIntegrateASTNode : public ::bucle::ast::ReflectableASTNode<SymIntegrateASTNode> {
    std::string var_name;
    std::string is_definite;
    std::unique_ptr<::bucle::ast::BaseASTNode> LOWER;
    std::unique_ptr<::bucle::ast::BaseASTNode> UPPER;
    std::unique_ptr<::bucle::ast::BaseASTNode> EXPR;
public:
    SymIntegrateASTNode() : var_name(""), is_definite(""), LOWER(nullptr), UPPER(nullptr), EXPR(nullptr) {}
    SymIntegrateASTNode(const std::string& var_name, const std::string& is_definite, std::unique_ptr<::bucle::ast::BaseASTNode> LOWER, std::unique_ptr<::bucle::ast::BaseASTNode> UPPER, std::unique_ptr<::bucle::ast::BaseASTNode> EXPR);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_var_name() const noexcept { return var_name; }
    const std::string& get_is_definite() const noexcept { return is_definite; }
    const ::bucle::ast::BaseASTNode* get_LOWER() const noexcept { return LOWER.get(); }
    const ::bucle::ast::BaseASTNode* get_UPPER() const noexcept { return UPPER.get(); }
    const ::bucle::ast::BaseASTNode* get_EXPR() const noexcept { return EXPR.get(); }

    BUCHAR_ACCEPT()
};

class SymSubstituteASTNode : public ::bucle::ast::ReflectableASTNode<SymSubstituteASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> BINDINGS;
    std::unique_ptr<::bucle::ast::BaseASTNode> EXPR;
public:
    SymSubstituteASTNode() : BINDINGS(nullptr), EXPR(nullptr) {}
    SymSubstituteASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> BINDINGS, std::unique_ptr<::bucle::ast::BaseASTNode> EXPR);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_BINDINGS() const noexcept { return BINDINGS.get(); }
    const ::bucle::ast::BaseASTNode* get_EXPR() const noexcept { return EXPR.get(); }

    BUCHAR_ACCEPT()
};

class SymSeriesASTNode : public ::bucle::ast::ReflectableASTNode<SymSeriesASTNode> {
    std::string var_name;
    std::string order;
    std::unique_ptr<::bucle::ast::BaseASTNode> POINT;
    std::unique_ptr<::bucle::ast::BaseASTNode> EXPR;
public:
    SymSeriesASTNode() : var_name(""), order(""), POINT(nullptr), EXPR(nullptr) {}
    SymSeriesASTNode(const std::string& var_name, const std::string& order, std::unique_ptr<::bucle::ast::BaseASTNode> POINT, std::unique_ptr<::bucle::ast::BaseASTNode> EXPR);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_var_name() const noexcept { return var_name; }
    const std::string& get_order() const noexcept { return order; }
    const ::bucle::ast::BaseASTNode* get_POINT() const noexcept { return POINT.get(); }
    const ::bucle::ast::BaseASTNode* get_EXPR() const noexcept { return EXPR.get(); }

    BUCHAR_ACCEPT()
};

class SymTextASTNode : public ::bucle::ast::ReflectableASTNode<SymTextASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> EXPR;
public:
    SymTextASTNode() : EXPR(nullptr) {}
    explicit SymTextASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> EXPR);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_EXPR() const noexcept { return EXPR.get(); }

    BUCHAR_ACCEPT()
};

class SymLatexASTNode : public ::bucle::ast::ReflectableASTNode<SymLatexASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> EXPR;
public:
    SymLatexASTNode() : EXPR(nullptr) {}
    explicit SymLatexASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> EXPR);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_EXPR() const noexcept { return EXPR.get(); }

    BUCHAR_ACCEPT()
};

class SymUnitsASTNode : public ::bucle::ast::ReflectableASTNode<SymUnitsASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> EXPR;
public:
    SymUnitsASTNode() : EXPR(nullptr) {}
    explicit SymUnitsASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> EXPR);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_EXPR() const noexcept { return EXPR.get(); }

    BUCHAR_ACCEPT()
};

class SymDimensionASTNode : public ::bucle::ast::ReflectableASTNode<SymDimensionASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> EXPR;
public:
    SymDimensionASTNode() : EXPR(nullptr) {}
    explicit SymDimensionASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> EXPR);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_EXPR() const noexcept { return EXPR.get(); }

    BUCHAR_ACCEPT()
};

class SymEvalASTNode : public ::bucle::ast::ReflectableASTNode<SymEvalASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> BINDINGS;
    std::unique_ptr<::bucle::ast::BaseASTNode> EXPR;
public:
    SymEvalASTNode() : BINDINGS(nullptr), EXPR(nullptr) {}
    SymEvalASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> BINDINGS, std::unique_ptr<::bucle::ast::BaseASTNode> EXPR);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_BINDINGS() const noexcept { return BINDINGS.get(); }
    const ::bucle::ast::BaseASTNode* get_EXPR() const noexcept { return EXPR.get(); }

    BUCHAR_ACCEPT()
};

class SymBindingItemASTNode : public ::bucle::ast::ReflectableASTNode<SymBindingItemASTNode> {
    std::string name;
    std::unique_ptr<::bucle::ast::BaseASTNode> VALUE;
    std::unique_ptr<::bucle::ast::BaseASTNode> NEXT;
public:
    SymBindingItemASTNode() : name(""), VALUE(nullptr), NEXT(nullptr) {}
    SymBindingItemASTNode(const std::string& name, std::unique_ptr<::bucle::ast::BaseASTNode> VALUE, std::unique_ptr<::bucle::ast::BaseASTNode> NEXT);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_name() const noexcept { return name; }
    const ::bucle::ast::BaseASTNode* get_VALUE() const noexcept { return VALUE.get(); }
    const ::bucle::ast::BaseASTNode* get_NEXT() const noexcept { return NEXT.get(); }

    BUCHAR_ACCEPT()
};

void registerSymbolicNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::buchar::ast

#endif // LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_SYMBOLIC_HPP
