// =============================================
// File: languages\pascalli\ast\include\buchar\langs\pascalli\ast\pascalli_procedures.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_LANGUAGES_PASCALLI_AST_PASCALLI_PROCEDURES_HPP
#define BUCHAR_LANGUAGES_PASCALLI_AST_PASCALLI_PROCEDURES_HPP

#include <memory>
#include <buchar/ast/ast_kernel.hpp>     // BaseASTNode, ReflectableASTNode, FieldDescriptor, FieldRole
#include <buchar/ast/lang_scoped.hpp>    // LangRegistrar (prefix helper)

namespace buchar::langs::pascalli::ast {

// -----------------------------------------------------------------------------
// Procedure Declaration Item AST
// -----------------------------------------------------------------------------
class ProcedureDeclarationASTNode : public ::buchar::ast::ReflectableASTNode<ProcedureDeclarationASTNode> {
    std::unique_ptr<BaseASTNode> IDENT;
    std::unique_ptr<BaseASTNode> PARAMETERS;
public:
    ProcedureDeclarationASTNode() : IDENT(nullptr), PARAMETERS(nullptr) {}
    ProcedureDeclarationASTNode(std::unique_ptr<BaseASTNode> ident, std::unique_ptr<BaseASTNode> parameters);
    static void initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// Function Declaration Item AST
// -----------------------------------------------------------------------------
class FunctionDeclarationASTNode : public ::buchar::ast::ReflectableASTNode<FunctionDeclarationASTNode> {
    std::unique_ptr<BaseASTNode> IDENT;
    std::unique_ptr<BaseASTNode> PARAMETERS;
    std::unique_ptr<BaseASTNode> RETURNTYPE;
public:
    FunctionDeclarationASTNode() : IDENT(nullptr), PARAMETERS(nullptr), RETURNTYPE(nullptr) {}
    FunctionDeclarationASTNode(std::unique_ptr<BaseASTNode> ident, std::unique_ptr<BaseASTNode> parameters, std::unique_ptr<BaseASTNode> returnType);
    static void initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// ProcedureCallStatement AST
// -----------------------------------------------------------------------------
class ProcedureCallStatementASTNode : public ::buchar::ast::ReflectableASTNode<ProcedureCallStatementASTNode> {
    std::unique_ptr<BaseASTNode> CALLEE;
    std::unique_ptr<BaseASTNode> ARGUMENTS;
public:
    ProcedureCallStatementASTNode() : CALLEE(nullptr), ARGUMENTS(nullptr) {}
    ProcedureCallStatementASTNode(std::unique_ptr<BaseASTNode> callee, std::unique_ptr<BaseASTNode> arguments);
    static void initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// FunctionCallStatement AST
// -----------------------------------------------------------------------------
class FunctionCallASTNode : public ::buchar::ast::ReflectableASTNode<FunctionCallASTNode> {
    std::unique_ptr<BaseASTNode> CALLEE;
    std::unique_ptr<BaseASTNode> ARGUMENTS;
public:
    FunctionCallASTNode() : CALLEE(nullptr), ARGUMENTS(nullptr) {}
    FunctionCallASTNode(std::unique_ptr<BaseASTNode> callee, std::unique_ptr<BaseASTNode> arguments);
    static void initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// Registration of all AST nodes in this module
// -----------------------------------------------------------------------------
void registerProceduresNodes(::buchar::ast::LangRegistrar* reg);

}

#endif // BUCHAR_LANGUAGES_PASCALLI_AST_PASCALLI_PROCEDURES_HPP
