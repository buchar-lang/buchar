// =============================================
// File: languages\pascalli\ast\include\bucle\langs\pascalli\ast\pascalli_procedures.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGUAGES_PASCALLI_AST_PASCALLI_PROCEDURES_HPP
#define BUCLE_LANGUAGES_PASCALLI_AST_PASCALLI_PROCEDURES_HPP

#include <memory>
#include <bucle/ast/ast_kernel.hpp>     // BaseASTNode, ReflectableASTNode, FieldDescriptor, FieldRole
#include <bucle/ast/lang_scoped.hpp>    // LangRegistrar (prefix helper)

namespace bucle::langs::pascalli::ast {

// -----------------------------------------------------------------------------
// Procedure Declaration Item AST
// -----------------------------------------------------------------------------
class ProcedureDeclarationASTNode : public ::bucle::ast::ReflectableASTNode<ProcedureDeclarationASTNode> {
    std::unique_ptr<BaseASTNode> IDENT;
    std::unique_ptr<BaseASTNode> PARAMETERS;
    std::unique_ptr<BaseASTNode> IMPLEMENTATION;
public:
    ProcedureDeclarationASTNode() : IDENT(nullptr), PARAMETERS(nullptr), IMPLEMENTATION(nullptr) {}
    ProcedureDeclarationASTNode(std::unique_ptr<BaseASTNode> ident, std::unique_ptr<BaseASTNode> parameters, std::unique_ptr<BaseASTNode> implementation);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// Function Declaration Item AST
// -----------------------------------------------------------------------------
class FunctionDeclarationASTNode : public ::bucle::ast::ReflectableASTNode<FunctionDeclarationASTNode> {
    std::unique_ptr<BaseASTNode> IDENT;
    std::unique_ptr<BaseASTNode> PARAMETERS;
    std::unique_ptr<BaseASTNode> RETURNTYPE;
    std::unique_ptr<BaseASTNode> IMPLEMENTATION;
public:
    FunctionDeclarationASTNode() : IDENT(nullptr), PARAMETERS(nullptr), RETURNTYPE(nullptr), IMPLEMENTATION(nullptr) {}
    FunctionDeclarationASTNode(std::unique_ptr<BaseASTNode> ident, std::unique_ptr<BaseASTNode> parameters, std::unique_ptr<BaseASTNode> returnType, std::unique_ptr<BaseASTNode> implementation);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// ProcedureCallStatement AST
// -----------------------------------------------------------------------------
class ProcedureCallStatementASTNode : public ::bucle::ast::ReflectableASTNode<ProcedureCallStatementASTNode> {
    std::unique_ptr<BaseASTNode> CALLEE;
    std::unique_ptr<BaseASTNode> ARGUMENTS;
public:
    ProcedureCallStatementASTNode() : CALLEE(nullptr), ARGUMENTS(nullptr) {}
    ProcedureCallStatementASTNode(std::unique_ptr<BaseASTNode> callee, std::unique_ptr<BaseASTNode> arguments);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// FunctionCallStatement AST
// -----------------------------------------------------------------------------
class FunctionCallASTNode : public ::bucle::ast::ReflectableASTNode<FunctionCallASTNode> {
    std::unique_ptr<BaseASTNode> CALLEE;
    std::unique_ptr<BaseASTNode> ARGUMENTS;
public:
    FunctionCallASTNode() : CALLEE(nullptr), ARGUMENTS(nullptr) {}
    FunctionCallASTNode(std::unique_ptr<BaseASTNode> callee, std::unique_ptr<BaseASTNode> arguments);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// Registration of all AST nodes in this module
// -----------------------------------------------------------------------------
void registerProceduresNodes(::bucle::ast::LangRegistrar* reg);

}

#endif // BUCLE_LANGUAGES_PASCALLI_AST_PASCALLI_PROCEDURES_HPP
