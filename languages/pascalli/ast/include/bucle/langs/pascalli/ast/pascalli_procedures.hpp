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

#include <bucle/langs/pascalli/ast/accept_hook.hpp>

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

    const BaseASTNode* get_IDENT() const noexcept { return IDENT.get(); }
    const BaseASTNode* get_PARAMETERS() const noexcept { return PARAMETERS.get(); }
    const BaseASTNode* get_IMPLEMENTATION() const noexcept { return IMPLEMENTATION.get(); }

    // Route accept() to IPascalliVisitor if the visitor supports Pascalli
    PASCALLI_ACCEPT()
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

    const BaseASTNode* get_IDENT() const noexcept { return IDENT.get(); }
    const BaseASTNode* get_PARAMETERS() const noexcept { return PARAMETERS.get(); }
    const BaseASTNode* get_RETURNTYPE() const noexcept { return RETURNTYPE.get(); }
    const BaseASTNode* get_IMPLEMENTATION() const noexcept { return IMPLEMENTATION.get(); }

    // Route accept() to IPascalliVisitor if the visitor supports Pascalli
    PASCALLI_ACCEPT()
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

    const BaseASTNode* get_CALLEE() const noexcept { return CALLEE.get(); }
    const BaseASTNode* get_ARGUMENTS() const noexcept { return ARGUMENTS.get(); }

    // Route accept() to IPascalliVisitor if the visitor supports Pascalli
    PASCALLI_ACCEPT()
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

    const BaseASTNode* get_CALLEE() const noexcept { return CALLEE.get(); }
    const BaseASTNode* get_ARGUMENTS() const noexcept { return ARGUMENTS.get(); }

    // Route accept() to IPascalliVisitor if the visitor supports Pascalli
    PASCALLI_ACCEPT()
};

// -----------------------------------------------------------------------------
// Registration of all AST nodes in this module
// -----------------------------------------------------------------------------
void registerProceduresNodes(::bucle::ast::LangRegistrar* reg);

}

#endif // BUCLE_LANGUAGES_PASCALLI_AST_PASCALLI_PROCEDURES_HPP
