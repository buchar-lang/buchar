// =============================================
// File: include/bucle/compiler/dyn-lower/context.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_LOWER_CONTEXT_HPP
#define BUCLE_LOWER_CONTEXT_HPP

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/bir/module.hpp>
#include <bucle/compiler/bir/builder.hpp>
#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/sem/symbol.hpp>
#include <bucle/compiler/sem/type.hpp>

#include <functional>
#include <string>
#include <unordered_map>
#include <vector>

namespace bucle::lower {

// Loop stack entry: break branches to exit, continue branches to header.
struct LoopContext {
  ::bucle::bir::BasicBlock* header = nullptr;
  ::bucle::bir::BasicBlock* exit   = nullptr;
};

// Shared lowering execution context.
// Language frontends extend this with language-specific state (e.g. cached
// runtime-shim Function* handles).  All generic BIR-building state lives here
// so that shared parametric opcode handlers (F-2/F-3) can receive this type.
struct LoweringContext {
  ::bucle::bir::Module&  M;
  ::bucle::bir::Builder  B;
  const ::bucle::sem::Context* S = nullptr;

  // Per-node value/address caches used across expr/stmt hooks.
  std::unordered_map<const ::bucle::ast::BaseASTNode*, ::bucle::bir::ValueId> val;
  std::unordered_map<const ::bucle::ast::BaseASTNode*, ::bucle::bir::ValueId> addr;

  // Storage slots for resolved symbols (alloca'd on declaration).
  std::unordered_map<const ::bucle::sem::Symbol*, ::bucle::bir::ValueId> slots;

  // BIR function currently being lowered into.
  ::bucle::bir::Function* currentFn = nullptr;

  // Innermost loop is back(): break → exit, continue → header.
  std::vector<LoopContext> loopStack;

  // Counter for generating unique block names within the current function.
  unsigned blockCounter = 0;

  std::string freshLabel(const std::string& prefix) {
    return prefix + std::to_string(blockCounter++);
  }

  // Function return value slot; kNoValue when not inside a function body.
  ::bucle::bir::ValueId resultSlot = ::bucle::bir::kNoValue;
  const ::bucle::sem::Type* resultType = nullptr;

  // Symbol → BIR function mapping used for call resolution.
  std::unordered_map<const ::bucle::sem::Symbol*, ::bucle::bir::Function*> symToFn;

  // Label name → basic block (for goto support; cleared on subroutine entry).
  std::unordered_map<std::string, ::bucle::bir::BasicBlock*> labelBlocks;

  // Traversal callbacks set by the dynamic interpreter; nullptr in the hardcoded path.
  std::function<void(const ::bucle::ast::BaseASTNode*)> lowerExprCallback;
  std::function<void(const ::bucle::ast::BaseASTNode*)> lowerStmtCallback;

  explicit LoweringContext(::bucle::bir::Module& m,
                           const ::bucle::sem::Context* sem = nullptr)
      : M(m), B(&m), S(sem) {}
};

} // namespace bucle::lower

#endif // BUCLE_LOWER_CONTEXT_HPP
