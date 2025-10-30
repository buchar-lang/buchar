// =============================================
// File: languages\pascalli\ast\include\bucle\langs\pascalli\ast\pascalli_loops.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGUAGES_PASCALLI_AST_LOOPS_HPP
#define BUCLE_LANGUAGES_PASCALLI_AST_LOOPS_HPP

#include <memory>
#include <bucle/ast/ast_kernel.hpp>     // BaseASTNode, ReflectableASTNode, FieldDescriptor, FieldRole
#include <bucle/ast/lang_scoped.hpp>    // LangRegistrar (prefix helper)

namespace bucle::langs::pascalli::ast {

// -----------------------------------------------------------------------------
// WhileStatementASTNode 
// -----------------------------------------------------------------------------
class WhileStatementASTNode : public ::bucle::ast::ReflectableASTNode<WhileStatementASTNode> {
    std::unique_ptr<BaseASTNode> CONDITION;
    std::unique_ptr<BaseASTNode> BODY;
public:
    WhileStatementASTNode() : CONDITION(nullptr), BODY(nullptr) {}
    explicit WhileStatementASTNode(std::unique_ptr<BaseASTNode> condition, std::unique_ptr<BaseASTNode> body);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// RepeatStatementASTNode
// -----------------------------------------------------------------------------
class RepeatStatementASTNode : public ::bucle::ast::ReflectableASTNode<RepeatStatementASTNode> {
    std::unique_ptr<BaseASTNode> BODY;
    std::unique_ptr<BaseASTNode> CONDITION;
public:
    RepeatStatementASTNode() : BODY(nullptr), CONDITION(nullptr) {}
    explicit RepeatStatementASTNode(std::unique_ptr<BaseASTNode> body, std::unique_ptr<BaseASTNode> condition);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// LoopControlStatementASTNode
// -----------------------------------------------------------------------------
class LoopControlStatementASTNode : public ::bucle::ast::ReflectableASTNode<LoopControlStatementASTNode> {
    std::string type;
public:
    LoopControlStatementASTNode() : type("") {}
    explicit LoopControlStatementASTNode(const std::string& type);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);
};

// ------------------------------------------------------------------------------
// ForStatementASTNode
// -----------------------------------------------------------------------------
class ForStatementASTNode : public ::bucle::ast::ReflectableASTNode<ForStatementASTNode> {
    std::unique_ptr<BaseASTNode> VARIABLE;
    std::unique_ptr<BaseASTNode> INITIALIZATION;
    std::unique_ptr<BaseASTNode> CONDITION;
    std::unique_ptr<BaseASTNode> STEP_VALUE;
    std::unique_ptr<BaseASTNode> BODY;
public:
    ForStatementASTNode() : VARIABLE(nullptr), INITIALIZATION(nullptr), CONDITION(nullptr),
    STEP_VALUE(nullptr), BODY(nullptr) {}
    explicit ForStatementASTNode(std::unique_ptr<BaseASTNode> variable,
                                 std::unique_ptr<BaseASTNode> initialization,
                                 std::unique_ptr<BaseASTNode> condition,
                                 std::unique_ptr<BaseASTNode> step_value,
                                 std::unique_ptr<BaseASTNode> body);
    static void initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields);
};

// -----------------------------------------------------------------------------
// Registration of all AST nodes in this module
// -----------------------------------------------------------------------------
void registerLoopNodes(::bucle::ast::LangRegistrar* reg);

} // namespace bucle::langs::pascalli::ast

#endif // BUCLE_LANGUAGES_PASCALLI_AST_LOOPS_HPP
