// =============================================
// File: include/bucle/compiler/lowering/context.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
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

// PASCALLI/STR-PLUS: `s[i]` in assignment position. A string byte has no
// address the generic store can write a `char` through, so the subscript
// records where the string lives and the assignment stores the byte once its
// right side is known.
struct StringIndexTarget {
  ::bucle::bir::ValueId address = ::bucle::bir::kNoValue;  // handle slot or fixed storage
  const ::bucle::sem::Type* type = nullptr;                // String or FixedString
  ::bucle::bir::ValueId index = ::bucle::bir::kNoValue;
  long long base = 0;                                      // the language's first position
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
  std::unordered_map<const ::bucle::ast::BaseASTNode*, StringIndexTarget> stringIndexTargets;

  // PASCALLI/FIELD-INDEX: nodes whose `addr` names storage another owner keeps
  // - a field, an element, a dereferenced pointee - recorded by the access op
  // that published it. An aggregate read out of one is borrowed, so its ARC
  // leaves are copied in rather than moved.
  std::unordered_set<const ::bucle::ast::BaseASTNode*> borrowedStorage;

  // Storage slots for resolved symbols (alloca'd on declaration).
  std::unordered_map<const ::bucle::sem::Symbol*, ::bucle::bir::ValueId> slots;

  // 5-22: symbols whose slot aliases storage this function does not own — a
  // for-in element/index binding points into the iterated collection. A scope
  // release (block or whole-function) must never free these, or it would corrupt
  // the collection. Populated by the language for-in lowering.
  std::unordered_set<const ::bucle::sem::Symbol*> borrowedLocals;

  // Value parameters for which the current lowering prologue acquired an ARC
  // reference. Parameter modes alone cannot answer this: PASCALLI value strings
  // are owned local copies, while BUCHAR value parameters are borrows. Scope
  // cleanup releases only entries whose prologue recorded ownership here.
  std::unordered_set<const ::bucle::sem::Symbol*> ownedValueParams;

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

  // BUCHAR/1-11 R1 — ARC temporaries owned by the statement being lowered.
  //
  // The scope-exit release walk is symbol-keyed (it iterates `slots`), so an ARC
  // value that no symbol names — an operator result, a constructor used as an
  // argument, a materialized string literal — is not a candidate it rejects, it
  // is unreachable by construction. Such a value is recorded here when produced
  // and released after the enclosing statement, which is the point at which the
  // language guarantees nothing still refers to it.
  //
  // A value whose ownership transfers (moved into a declaration slot, returned)
  // must be withdrawn with `consumeArcTemp`, or the release would free storage
  // the new owner still holds. A producer that is never registered leaks exactly
  // as before, so incomplete registration fails in the pre-existing direction.
  //
  // Core owns the mechanism only: it emits the generic `arc_release`, and every
  // decision about which values are ARC-owning is made by the language lowering
  // that registers them. A language that registers nothing keeps byte-identical
  // output.
  //
  // R1: the registry is a STACK OF FRAMES, not one flat list. A statement
  // boundary alone is too coarse — a temporary produced while lowering an `if`
  // condition lands in the condition's block, while the statement boundary fires
  // when the insertion point is the merge block, so production and release sit on
  // paths that need not execute equally often. That is a wrong answer, not a
  // leak.
  //
  // A frame is opened at each EXPRESSION ROOT (`lowerExprTree` at nesting depth
  // 0) and drained before it returns, so it never spans a branch: every
  // condition, every `match` selector and every for-in `where` predicate releases
  // in the block that produced it. An operand reached at depth > 0 opens no
  // frame, so its consumer still owns it.
  std::vector<std::vector<::bucle::bir::ValueId>> arcTempFrames;

  // BUCHAR/5-26: the aggregate half of the same registry. An unbound AGGREGATE
  // rvalue — a record constructor used without binding it, as in `R().field` —
  // owns ARC references through its fields, but it is an alloca rather than an
  // ARC pointer, so `arc_release` is the wrong operation and the pointer registry
  // above cannot hold it. Its entries carry the type as well as the address, so
  // the drain can dispatch the per-type witness destroy.
  //
  // Frames stay in lockstep with `arcTempFrames`: pushed and popped together, so
  // an aggregate temp is released at exactly the boundary a pointer temp is.
  std::vector<std::vector<
      std::pair<::bucle::bir::ValueId, const ::bucle::sem::Type*>>>
      arcAggregateTempFrames;

  void pushArcTempFrame() {
    arcTempFrames.emplace_back();
    arcAggregateTempFrames.emplace_back();
  }

  void noteArcAggregateTemp(::bucle::bir::ValueId addr,
                            const ::bucle::sem::Type* semTy) {
    if (addr == ::bucle::bir::kNoValue || !semTy) return;
    if (arcAggregateTempFrames.empty()) arcAggregateTempFrames.emplace_back();
    arcAggregateTempFrames.back().emplace_back(addr, semTy);
  }

  // Withdraw an aggregate temp whose ARC leaves were MOVED into a new owner.
  void consumeArcAggregateTemp(::bucle::bir::ValueId addr) {
    if (addr == ::bucle::bir::kNoValue) return;
    for (std::size_t f = arcAggregateTempFrames.size(); f > 0; --f) {
      auto& frame = arcAggregateTempFrames[f - 1];
      for (std::size_t i = frame.size(); i > 0; --i) {
        if (frame[i - 1].first == addr) {
          frame.erase(frame.begin() + static_cast<std::ptrdiff_t>(i - 1));
          return;
        }
      }
    }
  }

  void noteArcTemp(::bucle::bir::ValueId value) {
    if (value == ::bucle::bir::kNoValue) return;
    if (arcTempFrames.empty()) pushArcTempFrame();
    arcTempFrames.back().push_back(value);
  }

  // Withdraw a value whose ownership transferred. Searches innermost-outward: a
  // consumer can sit in an outer frame from the producer that registered it.
  //
  // BUCHAR/1-22: returns whether a registration was actually withdrawn, which
  // answers "was this an OWNED rvalue?" from the registry rather than from the
  // AST. A registration means exactly that — a fresh `+1` that no symbol names —
  // so a consumer taking ownership must move it, never copy it in. The AST
  // cannot answer the same question: `en.dim` (a freshly formatted string) and
  // `r.name` (storage the record keeps) are both a member access with no
  // bracket kind, and only the producer knows which it built. A consumer that
  // ignores the result keeps the previous behaviour.
  bool consumeArcTemp(::bucle::bir::ValueId value) {
    if (value == ::bucle::bir::kNoValue) return false;
    for (std::size_t f = arcTempFrames.size(); f > 0; --f) {
      auto& frame = arcTempFrames[f - 1];
      for (std::size_t i = frame.size(); i > 0; --i) {
        if (frame[i - 1] == value) {
          frame.erase(frame.begin() + static_cast<std::ptrdiff_t>(i - 1));
          return true;
        }
      }
    }
    return false;
  }

  // Set immediately before handing a root to lowerExprCallback when that root is
  // a CONTROL-FLOW TEST — an `if`/`while`/`repeat`/`for` condition, a `match`
  // selector, a for-in `where` predicate. Only such a root opens its own frame
  // and drains it in the block that produced it, which is the whole point of the
  // model: those blocks need not execute as often as the block the statement ends
  // in.
  //
  // Every other root leaves its temporaries in the enclosing statement frame.
  // That is required, not merely tolerated: a statement op lowers its own
  // initializer or RHS and only afterwards takes ownership of it, so a root that
  // drained on its way out would free the value before `consumeArcTemp` could
  // withdraw it. `var t: list[int] = list[int]();` is exactly that shape.
  //
  // The polarity matters. Opting IN to release makes a forgotten mark a leak — the
  // pre-existing failure direction. Opting out would make a forgotten mark a free
  // of a live value, which is a wrong answer.
  bool releaseExprRootTemps = false;

  bool consumeReleaseExprRootTemps() {
    const bool release = releaseExprRootTemps;
    releaseExprRootTemps = false;
    return release;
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

  // BUCLE/CALLBIND-1 (DG-CALLBIND-A = A1): set while the subprogram pre-pass
  // runs over a translation unit's declaration list. A routine-declaration op
  // that sees it declares its BIR function and records the symToFn entry, then
  // returns before lowering the body — so every subprogram of the file is in
  // symToFn before any body is lowered and a call to one declared further down
  // resolves like any other. The flag reuses the definition's own signature
  // code rather than a second ABI derivation, which is the point of doing it
  // this way: there is exactly one place that decides what a routine's BIR
  // signature is.
  bool declareRoutinesOnly = false;

  // BUCHAR/1-52 (DG-1-52-B): the language reads an integer kind that
  // `isUnsignedIntKind` names, at 64 bits, as unsigned. Core then divides,
  // orders, converts to f64 and prints such a value unsigned, and an operation
  // is unsigned when either integer operand is - the conversion C applies when
  // the unsigned operand is as wide as the signed one. Narrower unsigned values
  // are zero-extended into 64 bits, so signed instructions already answer for
  // them. Off by default: a language whose unsigned kinds take the 64-bit
  // representation without promising its range (PASCALLI's `byte`, `word` and
  // `longword`) would otherwise read a wrapped negative as a huge number, and
  // `b < i` with `i = -1` would change its answer. The language states it once,
  // as `unsignedIntegers` at the top of its lowering contract; the dynamic
  // interpreter and the generated engine copy it here.
  bool unsignedIntegers = false;

  // BUCHAR/1-60 (DG-1-60-F): `shr` of a SIGNED integer shifts in zeros rather
  // than copies of the sign bit. Core shifts a signed value arithmetically, so
  // `-8 shr 1` is -4 and `x shr n` is floor(x / 2^n), as every current language
  // with a signed right shift defines it; Pascal's `shr` is logical, and
  // PASCALLI keeps that by setting `logicalShiftRight` in its lowering
  // contract. An unsigned value always shifts logically. The count rule - a
  // negative count traps, 64 or more saturates - is core's in every language.
  bool logicalShiftRight = false;

  // BUCHAR/1-96 (DG-1-96-A): the right operand of a `bool` `and`, `or` or
  // `nand` is evaluated only when the left one leaves the answer open. The
  // language states it as `shortCircuitLogical` in its lowering contract, naming
  // the binary node and its operator and right-operand fields, because the
  // expression walk must leave that operand out before any op runs. Empty: both
  // operands are evaluated, as before the gate.
  std::string shortCircuitNode;
  std::string shortCircuitOperField;
  std::string shortCircuitRhsField;

  // The right operands an expression walk left out under the setting above,
  // each waiting for its binary op to lower it inside the operand's own block.
  // An op that finds its operand here lowers it; one that does not was reached
  // with both operands lowered, and keeps the pre-gate meaning.
  std::unordered_set<const ::bucle::ast::BaseASTNode*> deferredLogicalOperands;

  // BUCHAR/5-38 (DG-5-38-E): the runtime entry points that widen a machine
  // integer into the language's arbitrary-precision integer, each returning a
  // fresh +1 handle - signed and unsigned 64-bit. Core widens at a typed store
  // as it widens into complex, but the names are the language's (LA4): it
  // states them as `bigIntegerRuntime` in its lowering contract, and the
  // dynamic interpreter and the generated engine copy them here. Empty in a
  // language with no such type, which no BigInt value then reaches.
  // `fromDecimal` builds one from a literal's exact digits, `(i8*, i64)`.
  std::string bigIntFromI64Fn;
  std::string bigIntFromU64Fn;
  std::string bigIntFromDecimalFn;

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
