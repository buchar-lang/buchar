// =============================================
// File: languages\pascalli\ast\include\buchar\langs\pascalli\ast\pascalli_modules.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_LANGUAGES_PASCALLI_AST_PASCALLI_MODULES_HPP
#define BUCHAR_LANGUAGES_PASCALLI_AST_PASCALLI_MODULES_HPP

#include <memory>
#include <buchar/ast/ast_kernel.hpp>     // BaseASTNode, ReflectableASTNode, FieldDescriptor, FieldRole
#include <buchar/ast/lang_scoped.hpp>    // LangRegistrar (prefix helper)

namespace buchar::langs::pascalli::ast {

// -----------------------------------------------------------------------------
// 1) Identifier AST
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
// 2) Number AST
// -----------------------------------------------------------------------------
class NumberASTNode : public ::buchar::ast::ReflectableASTNode<NumberASTNode> {
    double value;
public:
    NumberASTNode() : value(0.0) {}
    explicit NumberASTNode(double V);
    static void initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// 2) Number AST
// -----------------------------------------------------------------------------
class StringASTNode : public ::buchar::ast::ReflectableASTNode<StringASTNode> {
    std::string text;
public:
    StringASTNode() : text("") {}
    explicit StringASTNode(const std::string& txt);
    static void initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// 4) Const Declaration Item AST
// -----------------------------------------------------------------------------
class ConstDeclarationItemASTNode : public ::buchar::ast::ReflectableASTNode<ConstDeclarationItemASTNode> {
    std::unique_ptr<BaseASTNode> IDENT;
    std::unique_ptr<BaseASTNode> VALUE;
public:
    ConstDeclarationItemASTNode() : IDENT(nullptr), VALUE(nullptr) {}
    ConstDeclarationItemASTNode(std::unique_ptr<BaseASTNode> ident, std::unique_ptr<BaseASTNode> value);
    static void initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// 5) Type specification Item AST
// -----------------------------------------------------------------------------
class TypeSpecificationItemASTNode : public ::buchar::ast::ReflectableASTNode<TypeSpecificationItemASTNode> {
    std::string tname;    
public:
    TypeSpecificationItemASTNode() : tname("") {}
    explicit TypeSpecificationItemASTNode(const std::string& tn);
    static void initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// 6) Const Declaration Block AST
// -----------------------------------------------------------------------------
class ConstDeclarationBlockASTNode : public ::buchar::ast::ReflectableASTNode<ConstDeclarationBlockASTNode> {
    std::unique_ptr<BaseASTNode> CONSTANTS;
public:
    ConstDeclarationBlockASTNode() : CONSTANTS() {}
    ConstDeclarationBlockASTNode(std::unique_ptr<BaseASTNode> const);
    static void initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// 7) Sequence Item AST
// -----------------------------------------------------------------------------
class SequenceItemASTNode : public ::buchar::ast::ReflectableASTNode<SequenceItemASTNode> {
    std::unique_ptr<BaseASTNode> ITEM;
    std::unique_ptr<BaseASTNode> NEXT;
public:
    SequenceItemASTNode() : ITEM(nullptr), NEXT(nullptr) {}
    SequenceItemASTNode(std::unique_ptr<BaseASTNode> item, std::unique_ptr<BaseASTNode> next);
    static void initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// 8) Variable Declaration Item AST
// -----------------------------------------------------------------------------
class VarDeclarationItemASTNode : public ::buchar::ast::ReflectableASTNode<VarDeclarationItemASTNode> {
    std::unique_ptr<BaseASTNode> IDENTIFIERS;
    std::unique_ptr<BaseASTNode> TYPE;
public:
    VarDeclarationItemASTNode() : IDENTIFIERS(nullptr), TYPE(nullptr) {}
    VarDeclarationItemASTNode(std::unique_ptr<BaseASTNode> ident, std::unique_ptr<BaseASTNode> type);
    static void initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// 9) Var Declaration Block AST
// -----------------------------------------------------------------------------
class VarDeclarationBlockASTNode : public ::buchar::ast::ReflectableASTNode<VarDeclarationBlockASTNode> {
    std::unique_ptr<BaseASTNode> VARIABLES;
public:
    VarDeclarationBlockASTNode() : VARIABLES() {}
    VarDeclarationBlockASTNode(std::unique_ptr<BaseASTNode> variables);
    static void initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields);
};



// -----------------------------------------------------------------------------
// Registration of all AST nodes in this module
// -----------------------------------------------------------------------------
void registerModulesNodes(::buchar::ast::LangRegistrar* reg);

} // namespace buchar::langs::pascalli::ast

#endif // BUCHAR_LANGUAGES_BUCHAR_AST_ARITHMETIC_HPP
