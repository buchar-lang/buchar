// =============================================
// File: include\bucle\bir\instruction.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_BIR_INSTRUCTION_HPP
#define BUCLE_BIR_INSTRUCTION_HPP

#include <vector>
#include <string>
#include <bucle/compiler/bir/types.hpp>
#include <bucle/compiler/bir/value.hpp>

namespace bucle::bir {

enum class Op {
  ConstI64,
  ConstF64,
  ConstCString,
  Arg,          // function parameter value; immI64 = 0-based parameter index
  Add, Sub, Mul, UDiv, SDiv, FDiv,
  URem, SRem,
  And, Or, Xor, Shl, LShr, AShr,
  Icmp, Fcmp,
  Load, Store, Alloca, GEP, GEPStruct, GEPArray,
  MemCopy, MemMove, MemSet,
  SizeOf,
  PtrNull, New, Dispose,
  ArcRetain, ArcRelease,
  Call, CallIndirect,
  FnAddr, GlobalAddr,
  Ret, Br, CondBr, Phi,
  Select, Cast
};

// Integer compare predicates (Pascal relational ops)
enum class ICmpPred {
  EQ, NE,
  ULT, ULE, UGT, UGE,
  SLT, SLE, SGT, SGE
};

struct Instr {
  Op op;
  bool hasResult = false;
  Type* ty = nullptr;
  // Source aggregate type for address operations whose result type is a
  // pointer to a nested element. Currently used by GEPArray.
  Type* sourceTy = nullptr;
  ValueId id = kNoValue;
  std::vector<ValueId> ops; // operands
  std::string dbg;          // source info (optional)
  // minimal payload for ConstI64
  long long immI64 = 0;     // valid iff op == Op::ConstI64
  double immF64 = 0.0;      // valid iff op == Op::ConstF64
  std::string immStr;       // valid iff op == Op::ConstCString
  // valid when op == Op::Call, Op::FnAddr (function name), or
  // Op::GlobalAddr (global name)
  std::string callee;
  // valid iff op == Op::Icmp (ignored otherwise)
  ICmpPred icmpPred = ICmpPred::EQ;
};

} // namespace bir

#endif // BUCLE_BIR_INSTRUCTION_HPP
