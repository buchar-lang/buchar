// =============================================
// File: languages\pascalli\ast\include\bucle\langs\pascalli\ast\pascalli_values.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGUAGES_PASCALLI_AST_PASCALLI_VALUES_HPP
#define BUCLE_LANGUAGES_PASCALLI_AST_PASCALLI_VALUES_HPP

#include <memory>
#include <bucle/ast/ast_kernel.hpp>     // BaseASTNode, ReflectableASTNode, FieldDescriptor, FieldRole
#include <bucle/ast/lang_scoped.hpp>    // LangRegistrar (prefix helper)

#include <bucle/langs/pascalli/ast/accept_hook.hpp>

namespace bucle::langs::pascalli::ast {

// -----------------------------------------------------------------------------
// Identifier AST
// -----------------------------------------------------------------------------
class IdentifierASTNode : public ::bucle::ast::ReflectableASTNode<IdentifierASTNode> {
    std::string identifier;
    std::string role;
public:
    IdentifierASTNode() : identifier(""), role("") {}
    explicit IdentifierASTNode(const std::string& id, const std::string& r);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_identifier() const noexcept { return identifier; }
    const std::string& get_role() const noexcept { return role; }

    // Route accept() to IPascalliVisitor if the visitor supports Pascalli
    PASCALLI_ACCEPT()
};


// -----------------------------------------------------------------------------
// Number AST
// -----------------------------------------------------------------------------
class NumberASTNode : public ::bucle::ast::ReflectableASTNode<NumberASTNode> {
    double value;
public:
    NumberASTNode() : value(0.0) {}
    explicit NumberASTNode(double V);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    double get_value() const noexcept { return value; }

    // Route accept() to IPascalliVisitor if the visitor supports Pascalli
    PASCALLI_ACCEPT()
};

// -----------------------------------------------------------------------------
// String AST
// -----------------------------------------------------------------------------
class StringASTNode : public ::bucle::ast::ReflectableASTNode<StringASTNode> {
    std::string text;
public:
    StringASTNode() : text("") {}
    explicit StringASTNode(const std::string& txt);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    const std::string& get_text() const noexcept { return text; }

    // Route accept() to IPascalliVisitor if the visitor supports Pascalli
    PASCALLI_ACCEPT()
};

// -----------------------------------------------------------------------------
// Boolean AST
// -----------------------------------------------------------------------------
class BooleanASTNode : public ::bucle::ast::ReflectableASTNode<BooleanASTNode> {
    bool value;
public:
    BooleanASTNode() : value(false) {}
    explicit BooleanASTNode(bool v);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);

    bool get_value() const noexcept { return value; }

    // Route accept() to IPascalliVisitor if the visitor supports Pascalli
    PASCALLI_ACCEPT()
};

// -----------------------------------------------------------------------------
// Registration of all AST nodes in this module
// -----------------------------------------------------------------------------
void registerValuesNodes(::bucle::ast::LangRegistrar* reg);

}

#endif // BUCLE_LANGUAGES_PASCALLI_AST_PASCALLI_VALUES_HPP