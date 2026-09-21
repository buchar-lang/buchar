// =============================================
// File: languages\buchar\ast\include\bucle\langs\buchar\ast\buchar_literals.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_LITERALS_HPP
#define LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_LITERALS_HPP

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>
#include <bucle/langs/buchar/ast/accept_hook.hpp>

namespace bucle::langs::buchar::ast {

class NumberLiteralASTNode : public ::bucle::ast::ReflectableASTNode<NumberLiteralASTNode> {
    double value;
    std::string text;
public:
    NumberLiteralASTNode() : value(0.0), text("") {}
    NumberLiteralASTNode(double value, const std::string& text);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    double get_value() const noexcept { return value; }
    const std::string& get_text() const noexcept { return text; }

    BUCHAR_ACCEPT()
};

class StringLiteralASTNode : public ::bucle::ast::ReflectableASTNode<StringLiteralASTNode> {
    std::string text;
public:
    StringLiteralASTNode() : text("") {}
    explicit StringLiteralASTNode(const std::string& text);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_text() const noexcept { return text; }

    BUCHAR_ACCEPT()
};

class CharLiteralASTNode : public ::bucle::ast::ReflectableASTNode<CharLiteralASTNode> {
    std::string text;
public:
    CharLiteralASTNode() : text("") {}
    explicit CharLiteralASTNode(const std::string& text);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_text() const noexcept { return text; }

    BUCHAR_ACCEPT()
};

class BoolLiteralASTNode : public ::bucle::ast::ReflectableASTNode<BoolLiteralASTNode> {
    std::string text;
public:
    BoolLiteralASTNode() : text("") {}
    explicit BoolLiteralASTNode(const std::string& text);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_text() const noexcept { return text; }

    BUCHAR_ACCEPT()
};

class IdentifierASTNode : public ::bucle::ast::ReflectableASTNode<IdentifierASTNode> {
    std::string name;
    std::string role;
public:
    IdentifierASTNode() : name(""), role("") {}
    IdentifierASTNode(const std::string& name, const std::string& role);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_name() const noexcept { return name; }
    const std::string& get_role() const noexcept { return role; }

    BUCHAR_ACCEPT()
};

void registerLiteralNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::buchar::ast

#endif // LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_BUCHAR_LITERALS_HPP
