// =============================================
// File: languages\buchar\ast\include\bucle\langs\buchar\ast\buchar_dimensions.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_DIMENSIONS_HPP
#define LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_DIMENSIONS_HPP

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>
#include <bucle/langs/buchar/ast/accept_hook.hpp>

namespace bucle::langs::buchar::ast {

class DimNameASTNode : public ::bucle::ast::ReflectableASTNode<DimNameASTNode> {
    std::string name;
public:
    DimNameASTNode() : name("") {}
    explicit DimNameASTNode(const std::string& name);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_name() const noexcept { return name; }

    BUCHAR_ACCEPT()
};

class DimBinaryOpASTNode : public ::bucle::ast::ReflectableASTNode<DimBinaryOpASTNode> {
    std::string op;
    std::unique_ptr<::bucle::ast::BaseASTNode> LHS;
    std::unique_ptr<::bucle::ast::BaseASTNode> RHS;
public:
    DimBinaryOpASTNode() : op(""), LHS(nullptr), RHS(nullptr) {}
    DimBinaryOpASTNode(const std::string& op, std::unique_ptr<::bucle::ast::BaseASTNode> LHS, std::unique_ptr<::bucle::ast::BaseASTNode> RHS);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_op() const noexcept { return op; }
    const ::bucle::ast::BaseASTNode* get_LHS() const noexcept { return LHS.get(); }
    const ::bucle::ast::BaseASTNode* get_RHS() const noexcept { return RHS.get(); }

    BUCHAR_ACCEPT()
};

class DimPowerASTNode : public ::bucle::ast::ReflectableASTNode<DimPowerASTNode> {
    std::string exponent_num;
    std::string exponent_den;
    std::string exponent_sign;
    std::unique_ptr<::bucle::ast::BaseASTNode> BASE;
public:
    DimPowerASTNode() : exponent_num(""), exponent_den(""), exponent_sign(""), BASE(nullptr) {}
    DimPowerASTNode(const std::string& exponent_num, const std::string& exponent_den, const std::string& exponent_sign, std::unique_ptr<::bucle::ast::BaseASTNode> BASE);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_exponent_num() const noexcept { return exponent_num; }
    const std::string& get_exponent_den() const noexcept { return exponent_den; }
    const std::string& get_exponent_sign() const noexcept { return exponent_sign; }
    const ::bucle::ast::BaseASTNode* get_BASE() const noexcept { return BASE.get(); }

    BUCHAR_ACCEPT()
};

void registerDimensionNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::buchar::ast

#endif // LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_DIMENSIONS_HPP
