// =============================================
// File: include\bucle\bir\instruction.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_BIR_INSTRUCTION_HPP
#define BUCLE_BIR_INSTRUCTION_HPP

#include <cstdint>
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

// How a Load or Store may be told apart from other memory accesses (DG-6-5-A).
// Typed asserts that the accessed memory is only ever read or written as the
// access's own scalar type, or as bytes, by anything - generated code and C
// runtime alike. The backend realizes it as the type-based alias tag a C
// compiler gives that type, so a typed access and a runtime body that reads the
// same object through a C lvalue share one type system. The claim is language
// policy: core never decides that an access is typed, it only transports and
// realizes the decision a language lowering supplies.
enum class MemAccess { Untyped, Typed };

// What a producer knows about a pointer it yields (DG-6-5-C): never null, how
// many bytes from it may be read, and its alignment. Zero means unknown. The
// claim must hold on every execution that reaches the instruction; the backend
// realizes it as load metadata, call-site return attributes or parameter
// attributes, which license the middle end to speculate reads through it.
struct PointerFacts {
  bool nonnull = false;
  std::uint64_t dereferenceable = 0; // bytes
  std::uint64_t align = 0;           // bytes
  bool any() const { return nonnull || dereferenceable != 0 || align != 0; }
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
  // valid iff op == Op::Load or Op::Store
  MemAccess access = MemAccess::Untyped;
  // valid iff op == Op::Load, Op::Call or Op::CallIndirect producing a pointer
  PointerFacts ptrFacts;
};

} // namespace bir

#endif // BUCLE_BIR_INSTRUCTION_HPP
