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
#include <vector>

namespace bucle::lower {

// Loop stack entry: break branches to exit, continue branches to header.
struct LoopContext {
  ::bucle::bir::BasicBlock* header = nullptr;
  ::bucle::bir::BasicBlock* exit   = nullptr;
};

// Shared lowering execution context.
// Used by both the dynamic interpreter (dyn-lower/) and the hardcoded generated
// lowering path.  All generic BIR-building state lives here so that shared
// parametric opcode handlers can receive this type without depending on the
// interpreter.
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

  // Named variable slots: used by languages without semantic analysis (e.g. BUBAS).
  // Keyed by identifier name; value is the alloca ValueId.
  std::unordered_map<std::string, ::bucle::bir::ValueId> namedSlots;

  // Array storage: base pointer and compile-time dimension sizes per array name.
  // Used by languages without semantic analysis (e.g. BUBAS DIM / subscript).
  std::unordered_map<std::string, ::bucle::bir::ValueId>        arraySlots;
  std::unordered_map<std::string, std::vector<long long>>       arrayDims;

  // String variable slots: name → i8* (BubasString*) alloca.
  // Parallel to namedSlots (f64); languages that have both numeric and string
  // variables use strSlots for the string-typed ones.
  std::unordered_map<std::string, ::bucle::bir::ValueId> strSlots;

  // Per-node string flag: true when the node's BIR value is an i8* (string
  // pointer) rather than f64.  Set by expression lowering ops so that print,
  // concat, and comparison operators can dispatch to the right runtime call.
  std::unordered_map<const ::bucle::ast::BaseASTNode*, bool> isStr;

  // FOR loop records populated during the state-machine pre-scan.
  struct ForLoopRecord {
    ::bucle::bir::ValueId limitSlot = ::bucle::bir::kNoValue;
    ::bucle::bir::ValueId stepSlot  = ::bucle::bir::kNoValue;
    long long             bodyLine  = -1LL; // first line of loop body
    long long             postLine  = -1LL; // first line after matching NEXT
  };
  std::unordered_map<std::string, ForLoopRecord> forLoops;

  // Block where named-variable allocas should be emitted (set to entry block).
  // When non-null, ensureVarSlot / impl_load_f64_var redirects alloca emission
  // there instead of the current block, ensuring LLVM dominator validity.
  ::bucle::bir::BasicBlock* allocaBlock = nullptr;

  // GOTO-style state-machine dispatch (set up by lower_sm_program).
  ::bucle::bir::ValueId pcSlot   = ::bucle::bir::kNoValue; // alloca for program counter (i64)
  ::bucle::bir::ValueId gosubStk = ::bucle::bir::kNoValue; // alloca for GOSUB stack (i64 array)
  ::bucle::bir::ValueId gosubSp  = ::bucle::bir::kNoValue; // alloca for stack pointer (i64)
  std::string smDispatch;          // name of the sm_dispatch block
  long long   smNextLine = -1LL;   // next line number; set per-line for GOSUB return address

  // Traversal callbacks set by the dynamic interpreter; nullptr in the hardcoded path.
  std::function<void(const ::bucle::ast::BaseASTNode*)> lowerExprCallback;
  std::function<void(const ::bucle::ast::BaseASTNode*)> lowerStmtCallback;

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
