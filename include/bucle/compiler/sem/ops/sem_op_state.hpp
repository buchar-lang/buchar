// =============================================
// File: include/bucle/compiler/sem/ops/sem_op_state.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SEM_OPS_SEM_OP_STATE_HPP
#define BUCLE_SEM_OPS_SEM_OP_STATE_HPP

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/sem/package.hpp>
#include <bucle/compiler/sem/scope.hpp>

namespace bucle::sem {

// Shared execution context for semantic opcode implementations.
// Passed by reference to every impl_sem_* function.
// Mirrors the role of LoweringContext for lowering opcodes.
//
// Both the dynamic semantic interpreter and the compiled-in pass runner
// construct one of these before dispatching to impl_sem_* functions,
// ensuring both execution paths run identical logic.
struct SemOpState {
  const SemanticPackage& package;
  Context& sem;
  const ::bucle::ast::BaseASTNode* currentNode = nullptr;
  const Scope* enclosingScope = nullptr;
};

} // namespace bucle::sem

#endif // BUCLE_SEM_OPS_SEM_OP_STATE_HPP
