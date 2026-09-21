// =============================================
// File: include/bucle/compiler/dyn-lower/interpreter.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_LOWER_INTERPRETER_HPP
#define BUCLE_LOWER_INTERPRETER_HPP

#include <bucle/compiler/dyn-lower/context.hpp>
#include <bucle/compiler/dyn-lower/package.hpp>
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>

#include <functional>
#include <string>

namespace bucle::lower {

// Register a language-specific opcode dispatcher.
// When the generic interpreter fails to match an opcode, it calls the
// dispatcher registered for the package's language (if any).  The dispatcher
// receives the opcode string, the shared LoweringContext, the current AST node,
// and the full LoweringInstruction (including args).  It must return true if it
// handled the opcode, false if it did not recognise it.
//
// Languages that use a context subclass should perform a static_cast to their
// subtype inside the dispatcher — this is safe as long as the language's dynamic
// lowerer always constructs the correct subtype before invoking the interpreter.
void registerLangOpcodeDispatcher(
    const std::string& lang,
    std::function<bool(const std::string& op,
                       LoweringContext&,
                       const ::bucle::ast::BaseASTNode&,
                       const LoweringInstruction&)> dispatcher);

// Generic lowering interpreter.
// Drives AST -> BIR lowering via a LoweringPackage's nodeHooks and the
// shared parametric opcode handlers.  Language frontends instantiate this
// with a LoweringContext (from bucle/compiler/dyn-lower/context.hpp) and a LoweringPackage
// loaded from the language's *_lower.json contract.
class LoweringInterpreter {
public:
  LoweringInterpreter(LoweringContext& C, const LoweringPackage& pkg);
  ~LoweringInterpreter();

  // Drive the lowering from the AST root.  Returns false and populates err
  // on failure.
  bool lower(const ::bucle::ast::BaseASTNode& root, std::string& err);

private:
  void lowerExprTree(const ::bucle::ast::BaseASTNode* root);
  void lowerStatement(const ::bucle::ast::BaseASTNode* stmt);
  void dispatchExpr(const ::bucle::ast::BaseASTNode& node);
  void dispatchStmt(const ::bucle::ast::BaseASTNode& node);
  const LoweringNodeHook* findHook(const ::bucle::ast::BaseASTNode& node) const;
  void execHook(const LoweringNodeHook& hook, const ::bucle::ast::BaseASTNode& node);
  bool execStep(const LoweringInstruction& step, const ::bucle::ast::BaseASTNode& node);

  LoweringContext& C_;
  const LoweringPackage& pkg_;
  std::string err_;
  // BUCHAR/1-11 R1: expression-tree nesting depth; 0 marks an expression root.
  unsigned exprDepth_ = 0;
};

} // namespace bucle::lower

#endif // BUCLE_LOWER_INTERPRETER_HPP
