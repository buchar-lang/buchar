// =============================================
// File: include/bucle/compiler/lowering/context.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_LOWERING_CONTEXT_HPP
#define BUCLE_LOWERING_CONTEXT_HPP

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/bir/module.hpp>
#include <bucle/compiler/bir/builder.hpp>
#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/sem/symbol.hpp>
#include <bucle/compiler/sem/type.hpp>

#include <functional>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>

namespace bucle::lower {

// Loop stack entry: break branches to exit, continue branches to header.
struct LoopContext {
  ::bucle::bir::BasicBlock* header = nullptr;
  ::bucle::bir::BasicBlock* exit   = nullptr;
  // 5-22: cleanupStack size captured when this loop was entered (before the loop
  // pushed its own body-scope frame). break/continue release every cleanup frame
  // above this depth — the loop's own body scope plus any nested block scopes —
  // so an early exit frees this iteration's ARC locals. A loop that pushes no
  // cleanup frame (e.g. BUCHAR for-in) still bounds the release here, so an inner
  // block is freed without touching an outer loop's scope.
  std::size_t cleanupDepth = 0;
};

// Shared lowering execution context.
// Used by both the dynamic interpreter (dyn-lower/) and the hardcoded generated
// lowering path.  All generic BIR-building state lives here so that shared
// parametric opcode handlers can receive this type without depending on the
// interpreter.  Language-specific execution state lives in language-owned
// context subclasses (e.g. bubas::lowering::Context).
struct LoweringContext {
  ::bucle::bir::Module&  M;
  ::bucle::bir::Builder  B;
  const ::bucle::sem::Context* S = nullptr;

  // Per-node value/address caches used across expr/stmt hooks.
  std::unordered_map<const ::bucle::ast::BaseASTNode*, ::bucle::bir::ValueId> val;
  std::unordered_map<const ::bucle::ast::BaseASTNode*, ::bucle::bir::ValueId> addr;

  // Storage slots for resolved symbols (alloca'd on declaration).
  std::unordered_map<const ::bucle::sem::Symbol*, ::bucle::bir::ValueId> slots;

  // 5-22: symbols whose slot aliases storage this function does not own — a
  // for-in element/index binding points into the iterated collection. A scope
  // release (block or whole-function) must never free these, or it would corrupt
  // the collection. Populated by the language for-in lowering.
  std::unordered_set<const ::bucle::sem::Symbol*> borrowedLocals;

  // BIR function currently being lowered into.
  ::bucle::bir::Function* currentFn = nullptr;

  // Index into currentFn->blocks.front().insts at which the next hoisted
  // alloca should be inserted. Incremented by alloca_ty_hoisted. Allows
  // variable declarations that appear after control-flow statements to still
  // land their allocas at the top of the function entry block.
  std::size_t allocaInsertIdx = 0;

  // Innermost loop is back(): break → exit, continue → header.
  std::vector<LoopContext> loopStack;

  // Cleanup-scope stack (5-22): mirrors lexical block nesting during lowering so
  // ARC-owning locals are released at block exit, not only at function exit.
  // Each frame records the sem::Scope it owns; slot membership is tested by
  // `sym->scope == frame.scope`. push/pop only manage the stack — the actual
  // arc_release walk is emitted by emit_scope_releases_for() at each exit edge.
  // `isLoop` marks a loop-body frame so break/continue know how far to unwind.
  // (Phase A scaffold: declared and maintained here; no op pushes onto it yet.)
  struct CleanupScope {
    const ::bucle::sem::Scope* scope = nullptr;
    bool isLoop = false;
  };
  std::vector<CleanupScope> cleanupStack;

  void pushCleanupScope(const ::bucle::sem::Scope* scope, bool isLoop = false) {
    cleanupStack.push_back({scope, isLoop});
  }
  void popCleanupScope() {
    if (!cleanupStack.empty()) cleanupStack.pop_back();
  }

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

  // Symbol → BIR global mapping (mirrors symToFn). Consulted by ensure_slot
  // to resolve a Variable/Let symbol's storage to a named global's address
  // (via Op::GlobalAddr) instead of allocating a fresh local — used for
  // module-level declarations and cross-module imports of `let`/`var` values.
  std::unordered_map<const ::bucle::sem::Symbol*, ::bucle::bir::Global*> symToGlobal;

  // Label name → basic block (for goto support; cleared on subroutine entry).
  std::unordered_map<std::string, ::bucle::bir::BasicBlock*> labelBlocks;

  // Traversal callbacks set by the dynamic interpreter; nullptr in the hardcoded path.
  std::function<void(const ::bucle::ast::BaseASTNode*)> lowerExprCallback;
  std::function<void(const ::bucle::ast::BaseASTNode*)> lowerStmtCallback;

  // Per-symbol display-unit name overrides. Set by unit-conversion scopes
  // (e.g. rebase blocks) to display the converted unit instead of the
  // declared type's canonical name when printing PhysicalQuantity values.
  std::unordered_map<const ::bucle::sem::Symbol*, std::string> unitNameOverrides;

  // Source file path for error messages (empty = unknown).
  std::string sourcePath;

  // Fatal lowering error. When non-empty the dynamic interpreter stops and
  // the hardcoded path propagates via generated_lower_entry_checked.
  // Format (when sourcePath is set): "path:line:col: error: message"
  std::string lowerError;

  // Returns the identifier case-sensitivity policy from the semantic context,
  // defaulting to case-sensitive when no context is available.
  bool identifiersCaseSensitive() const {
    return S ? S->identifiersCaseSensitive : true;
  }

  explicit LoweringContext(::bucle::bir::Module& m,
                           const ::bucle::sem::Context* sem = nullptr)
      : M(m), B(&m), S(sem) {}
};

} // namespace bucle::lower

#endif // BUCLE_LOWERING_CONTEXT_HPP
