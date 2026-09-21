// =============================================
// File: languages\buchar\ast\include\bucle\langs\buchar\ast\buchar_units.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_UNITS_HPP
#define LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_UNITS_HPP

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>
#include <bucle/langs/buchar/ast/accept_hook.hpp>

namespace bucle::langs::buchar::ast {

class PrefixDeclASTNode : public ::bucle::ast::ReflectableASTNode<PrefixDeclASTNode> {
    std::string name;
    std::string factor;
public:
    PrefixDeclASTNode() : name(""), factor("") {}
    PrefixDeclASTNode(const std::string& name, const std::string& factor);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_name() const noexcept { return name; }
    const std::string& get_factor() const noexcept { return factor; }

    BUCHAR_ACCEPT()
};

class DimNumberASTNode : public ::bucle::ast::ReflectableASTNode<DimNumberASTNode> {
    std::string value;
public:
    DimNumberASTNode() : value("") {}
    explicit DimNumberASTNode(const std::string& value);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_value() const noexcept { return value; }

    BUCHAR_ACCEPT()
};

class UsingDeclASTNode : public ::bucle::ast::ReflectableASTNode<UsingDeclASTNode> {
    std::string system_name;
    std::unique_ptr<::bucle::ast::BaseASTNode> BODY;
public:
    UsingDeclASTNode() : system_name(""), BODY(nullptr) {}
    UsingDeclASTNode(const std::string& system_name, std::unique_ptr<::bucle::ast::BaseASTNode> BODY);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_system_name() const noexcept { return system_name; }
    const ::bucle::ast::BaseASTNode* get_BODY() const noexcept { return BODY.get(); }

    BUCHAR_ACCEPT()
};

class RebaseDeclASTNode : public ::bucle::ast::ReflectableASTNode<RebaseDeclASTNode> {
    std::string target_name;
    std::unique_ptr<::bucle::ast::BaseASTNode> RULES;
    std::unique_ptr<::bucle::ast::BaseASTNode> BODY;
public:
    RebaseDeclASTNode() : target_name(""), RULES(nullptr), BODY(nullptr) {}
    RebaseDeclASTNode(const std::string& target_name, std::unique_ptr<::bucle::ast::BaseASTNode> RULES, std::unique_ptr<::bucle::ast::BaseASTNode> BODY);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_target_name() const noexcept { return target_name; }
    const ::bucle::ast::BaseASTNode* get_RULES() const noexcept { return RULES.get(); }
    const ::bucle::ast::BaseASTNode* get_BODY() const noexcept { return BODY.get(); }

    BUCHAR_ACCEPT()
};

class ShowDeclASTNode : public ::bucle::ast::ReflectableASTNode<ShowDeclASTNode> {
    std::string target_name;
    std::unique_ptr<::bucle::ast::BaseASTNode> BODY;
public:
    ShowDeclASTNode() : target_name(""), BODY(nullptr) {}
    ShowDeclASTNode(const std::string& target_name, std::unique_ptr<::bucle::ast::BaseASTNode> BODY);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_target_name() const noexcept { return target_name; }
    const ::bucle::ast::BaseASTNode* get_BODY() const noexcept { return BODY.get(); }

    BUCHAR_ACCEPT()
};

class RulesDeclASTNode : public ::bucle::ast::ReflectableASTNode<RulesDeclASTNode> {
    std::string source_name;
    std::string target_name;
    std::unique_ptr<::bucle::ast::BaseASTNode> RULES;
public:
    RulesDeclASTNode() : source_name(""), target_name(""), RULES(nullptr) {}
    RulesDeclASTNode(const std::string& source_name, const std::string& target_name, std::unique_ptr<::bucle::ast::BaseASTNode> RULES);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_source_name() const noexcept { return source_name; }
    const std::string& get_target_name() const noexcept { return target_name; }
    const ::bucle::ast::BaseASTNode* get_RULES() const noexcept { return RULES.get(); }

    BUCHAR_ACCEPT()
};

class ConversionRuleASTNode : public ::bucle::ast::ReflectableASTNode<ConversionRuleASTNode> {
    std::string dst_dim;
    std::unique_ptr<::bucle::ast::BaseASTNode> FACTOR;
public:
    ConversionRuleASTNode() : dst_dim(""), FACTOR(nullptr) {}
    ConversionRuleASTNode(const std::string& dst_dim, std::unique_ptr<::bucle::ast::BaseASTNode> FACTOR);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_dst_dim() const noexcept { return dst_dim; }
    const ::bucle::ast::BaseASTNode* get_FACTOR() const noexcept { return FACTOR.get(); }

    BUCHAR_ACCEPT()
};

void registerUnitNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::buchar::ast

#endif // LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_UNITS_HPP
