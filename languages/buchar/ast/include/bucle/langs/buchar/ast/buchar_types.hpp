// =============================================
// File: languages\buchar\ast\include\bucle\langs\buchar\ast\buchar_types.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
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

class QuantityTypeASTNode : public ::bucle::ast::ReflectableASTNode<QuantityTypeASTNode> {
    std::unique_ptr<::bucle::ast::BaseASTNode> DIM_EXPR;
public:
    QuantityTypeASTNode() : DIM_EXPR(nullptr) {}
    explicit QuantityTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> DIM_EXPR);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const ::bucle::ast::BaseASTNode* get_DIM_EXPR() const noexcept { return DIM_EXPR.get(); }

    BUCHAR_ACCEPT()
};

void registerTypeNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::buchar::ast

#endif // LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_TYPES_HPP
