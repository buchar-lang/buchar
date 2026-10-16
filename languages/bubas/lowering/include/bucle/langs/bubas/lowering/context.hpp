// =============================================
// File: languages\bubas\lowering\include\bucle\langs\bubas\lowering\context.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS's Ultrasimple BUCLE Applied Syntax

#ifndef BUCLE_LANGS_BUBAS_LOWERING_CONTEXT_HPP
#define BUCLE_LANGS_BUBAS_LOWERING_CONTEXT_HPP

#include <bucle/compiler/dyn-lower/context.hpp>

namespace bucle::langs::bubas::lowering {

// Runtime shim handles for the BUBAS print/newline/tab runtime functions.
// Cached on first use so the function is only looked up once per module.
struct Hooks {
  ::bucle::bir::Function* ensure_print_number(::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_print_string(::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_print_newline(::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_print_tab    (::bucle::bir::Builder& B);

  // String operation hooks (BIR-6).
  ::bucle::bir::Function* ensure_string_from_cstr(::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_string_concat   (::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_chr             (::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_str_fn          (::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_code            (::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_val             (::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_string_cmp      (::bucle::bir::Builder& B);
};

// BUBAS lowering context: extends LoweringContext with BUBAS-specific execution state.
// Named slots, array slots, string slots, and state-machine registers all live here
// rather than in the generic base (SEP-3c).
struct Context : public ::bucle::lower::LoweringContext {
  Hooks hooks;

  // Named variable slots: keyed by identifier name; value is the alloca ValueId.
  std::unordered_map<std::string, ::bucle::bir::ValueId> namedSlots;

  // Array storage: base pointer and compile-time dimension sizes per array name.
  std::unordered_map<std::string, ::bucle::bir::ValueId>        arraySlots;
  std::unordered_map<std::string, std::vector<long long>>       arrayDims;

  // String variable slots: name → i8* (BubasString*) alloca.
  // Parallel to namedSlots (f64) for string-typed variables.
  std::unordered_map<std::string, ::bucle::bir::ValueId> strSlots;

  // Per-node string flag: true when the node's BIR value is an i8* (string
  // pointer) rather than f64.  Used by print, concat, and comparison dispatch.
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
  ::bucle::bir::BasicBlock* allocaBlock = nullptr;

  // GOTO-style state-machine dispatch (set up by lower_sm_program).
  ::bucle::bir::ValueId pcSlot   = ::bucle::bir::kNoValue; // alloca for program counter (i64)
  ::bucle::bir::ValueId gosubStk = ::bucle::bir::kNoValue; // alloca for GOSUB stack (i64 array)
  ::bucle::bir::ValueId gosubSp  = ::bucle::bir::kNoValue; // alloca for stack pointer (i64)
  std::string smDispatch;          // name of the sm_dispatch block
  long long   smNextLine = -1LL;   // next line number; set per-line for GOSUB return address

  explicit Context(::bucle::bir::Module& m,
                   const ::bucle::sem::Context* sem = nullptr)
      : LoweringContext(m, sem) {}
};

} // namespace bucle::langs::bubas::lowering
#endif // BUCLE_LANGS_BUBAS_LOWERING_CONTEXT_HPP
