// =============================================
// File: languages\pascalli\ast\include\buchar\langs\pascalli\ast\pascalli_values.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_LANGUAGES_PASCALLI_AST_PASCALLI_VALUES_HPP
#define BUCHAR_LANGUAGES_PASCALLI_AST_PASCALLI_VALUES_HPP

#include <memory>
#include <buchar/ast/ast_kernel.hpp>     // BaseASTNode, ReflectableASTNode, FieldDescriptor, FieldRole
#include <buchar/ast/lang_scoped.hpp>    // LangRegistrar (prefix helper)

namespace buchar::langs::pascalli::ast {

// -----------------------------------------------------------------------------
// Identifier AST
// -----------------------------------------------------------------------------
class IdentifierASTNode : public ::buchar::ast::ReflectableASTNode<IdentifierASTNode> {
    std::string identifier;
    std::string role;
public:
    IdentifierASTNode() : identifier(""), role("") {}
    explicit IdentifierASTNode(const std::string& id, const std::string& r);
    static void initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields);
};


// -----------------------------------------------------------------------------
// Number AST
// -----------------------------------------------------------------------------
class NumberASTNode : public ::buchar::ast::ReflectableASTNode<NumberASTNode> {
    double value;
public:
    NumberASTNode() : value(0.0) {}
    explicit NumberASTNode(double V);
    static void initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// String AST
// -----------------------------------------------------------------------------
class StringASTNode : public ::buchar::ast::ReflectableASTNode<StringASTNode> {
    std::string text;
public:
    StringASTNode() : text("") {}
    explicit StringASTNode(const std::string& txt);
    static void initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// Boolean AST
// -----------------------------------------------------------------------------
class BooleanASTNode : public ::buchar::ast::ReflectableASTNode<BooleanASTNode> {
    bool value;
public:
    BooleanASTNode() : value(false) {}
    explicit BooleanASTNode(bool v);
    static void initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// Registration of all AST nodes in this module
// -----------------------------------------------------------------------------
void registerValuesNodes(::buchar::ast::LangRegistrar* reg);

}

#endif // BUCHAR_LANGUAGES_PASCALLI_AST_PASCALLI_VALUES_HPP