// =============================================
// File: languages\pascalli\lowering\include\bucle\langs\pascalli\lowering\context.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGUAGES_PASCALLI_CONTEXT_HPP
#define BUCLE_LANGUAGES_PASCALLI_CONTEXT_HPP

#include <bucle/ast/ast_kernel.hpp>     // BaseASTNode

#include <bucle/bir/module.hpp>
#include <bucle/bir/builder.hpp>
#include <bucle/sem/context.hpp>
#include <bucle/sem/symbol.hpp>
#include <bucle/sem/type.hpp>

#include <functional>
#include <string>
#include <unordered_map>
#include <vector>


namespace bucle::langs::pascalli::lowering {

// Loop context entry pushed onto the stack when entering a loop.
// break branches to exit; continue branches to header.
struct LoopContext {
  ::bucle::bir::BasicBlock* header = nullptr;
  ::bucle::bir::BasicBlock* exit   = nullptr;
};

struct Hooks {
  ::bucle::bir::Function* ensure_write_i64(::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_write_f64(::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_write_bool(::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_write_cstr(::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_newline(::bucle::bir::Builder& B);
};

struct Context {
  ::bucle::bir::Module& M;
  ::bucle::bir::Builder B;
  const ::bucle::sem::Context* S = nullptr;
  Hooks hooks;
  // per-node value cache for expressions
  std::unordered_map<const ::bucle::ast::BaseASTNode*, ::bucle::bir::ValueId> val;
  // per-node lvalue address cache
  std::unordered_map<const ::bucle::ast::BaseASTNode*, ::bucle::bir::ValueId> addr;
  // storage slots for resolved symbols
  std::unordered_map<const ::bucle::sem::Symbol*, ::bucle::bir::ValueId> slots;

  // BIR function currently being lowered into (set by ensureMain / subroutine entry)
  ::bucle::bir::Function* currentFn = nullptr;

  // Loop stack: innermost loop is back(); break/continue branch to exit/header
  std::vector<LoopContext> loopStack;

  // Counter for generating unique block names within the current function
  unsigned blockCounter = 0;

  std::string freshLabel(const std::string& prefix) {
    return prefix + std::to_string(blockCounter++);
  }

  // Function return value slot; kNoValue when not inside a function body
  ::bucle::bir::ValueId resultSlot = ::bucle::bir::kNoValue;
  const ::bucle::sem::Type* resultType = nullptr;

  // Symbol → BIR function mapping used for call resolution
  std::unordered_map<const ::bucle::sem::Symbol*, ::bucle::bir::Function*> symToFn;

  // Label name → basic block (for goto support; cleared on subroutine entry)
  std::unordered_map<std::string, ::bucle::bir::BasicBlock*> labelBlocks;

  // Traversal callbacks — set by the dynamic interpreter; nullptr in the hardcoded path.
  std::function<void(const ::bucle::ast::BaseASTNode*)> lowerExprCallback;
  std::function<void(const ::bucle::ast::BaseASTNode*)> lowerStmtCallback;

  explicit Context(::bucle::bir::Module& m, const ::bucle::sem::Context* sem = nullptr)
      : M(m), B(&m), S(sem) {}
};

} // namespace bucle::langs::pascalli::lowering

#endif // BUCLE_LANGUAGES_PASCALLI_CONTEXT_HPP
