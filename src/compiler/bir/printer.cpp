// =============================================
// File: src\compiler\bir\printer.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/bir/printer.hpp>
#include <bucle/compiler/bir/module.hpp>
#include <bucle/compiler/bir/instruction.hpp>
#include <bucle/compiler/bir/function.hpp>
#include <bucle/compiler/bir/basic_block.hpp>
#include <bucle/compiler/bir/types.hpp>
#include <iostream>
#include <string>

namespace bucle::bir {

static std::string fmtType(const Type* T) {
  if (!T) return "<nullty>";
  switch (T->kind) {
    case TypeKind::Void:   return "void";
    case TypeKind::I:      return "i" + std::to_string(T->bits);
    case TypeKind::F:      return "f" + std::to_string(T->bits);
    case TypeKind::Ptr:    return "ptr";
    case TypeKind::Array:  return "array";
    case TypeKind::Struct: return "struct" + (T->name.empty() ? "" : (" " + T->name));
    case TypeKind::Function: {
      if (T->params.empty()) return "fn()";
      std::string s = "fn(";
      for (size_t i = 0; i + 1 < T->params.size(); ++i) {
        if (i) s += ", ";
        s += fmtType(T->params[i]);
      }
      s += ") -> " + fmtType(T->params.back());
      return s;
    }
  }
  return "<unk-ty>";
}

static const char* opName(Op op) {
  switch (op) {
    case Op::ConstI64: return "const.i64";
    case Op::ConstF64: return "const.f64";
    case Op::ConstCString: return "const.cstr";
    case Op::Arg:      return "arg";
    case Op::Add:      return "add";
    case Op::Sub:      return "sub";
    case Op::Mul:      return "mul";
    case Op::UDiv:     return "udiv";
    case Op::SDiv:     return "sdiv";
    case Op::FDiv:     return "fdiv";
    case Op::URem:     return "urem";   // NEW
    case Op::SRem:     return "srem";   // NEW
    case Op::And:      return "and";
    case Op::Or:       return "or";
    case Op::Xor:      return "xor";
    case Op::Shl:      return "shl";
    case Op::LShr:     return "lshr";
    case Op::AShr:     return "ashr";
    case Op::Icmp:     return "icmp";
    case Op::Fcmp:     return "fcmp";
    case Op::Load:     return "load";
    case Op::Store:    return "store";
    case Op::Alloca:   return "alloca";
    case Op::GEP:      return "gep";
    case Op::GEPStruct: return "gep.struct";
    case Op::GEPArray:  return "gep.array";
    case Op::MemCopy:   return "memcpy";
    case Op::MemMove:   return "memmove";
    case Op::MemSet:    return "memset";
    case Op::SizeOf:    return "sizeof";
    case Op::PtrNull:    return "ptr.null";
    case Op::New:        return "new";
    case Op::Dispose:    return "dispose";
    case Op::ArcRetain:  return "arc.retain";
    case Op::ArcRelease: return "arc.release";
    case Op::Call:     return "call";
    case Op::Ret:      return "ret";
    case Op::Br:       return "br";
    case Op::CondBr:   return "condbr";
    case Op::Phi:      return "phi";
    case Op::Select:   return "select";
    case Op::Cast:     return "cast";
  }
  return "op";
}

static const char* icmpPredName(ICmpPred p) {
  switch (p) {
    case ICmpPred::EQ:  return "eq";
    case ICmpPred::NE:  return "ne";
    case ICmpPred::ULT: return "ult";
    case ICmpPred::ULE: return "ule";
    case ICmpPred::UGT: return "ugt";
    case ICmpPred::UGE: return "uge";
    case ICmpPred::SLT: return "slt";
    case ICmpPred::SLE: return "sle";
    case ICmpPred::SGT: return "sgt";
    case ICmpPred::SGE: return "sge";
  }
  return "eq";
}

static void printOperands(const Instr& I, std::ostream& os) {
  for (size_t i = 0; i < I.ops.size(); ++i) {
    if (i) os << ", ";
    os << "%" << I.ops[i];
  }
}

// Pointer facts (DG-6-5-C), space-separated: `nonnull deref(48) align(8)`.
static std::string fmtFacts(const PointerFacts& facts) {
  std::string out;
  auto add = [&](const std::string& item) {
    if (!out.empty()) out += " ";
    out += item;
  };
  if (facts.nonnull) add("nonnull");
  if (facts.dereferenceable)
    add("deref(" + std::to_string(facts.dereferenceable) + ")");
  if (facts.align) add("align(" + std::to_string(facts.align) + ")");
  return out;
}

// The access class (DG-6-5-A) and pointer facts a memory access or call
// carries: ` !typed`, then ` !<facts>`. Nothing is printed for an untyped access
// with no facts, so a producer that states neither prints what it did before.
static void printAnnotations(const Instr& I, std::ostream& os) {
  if ((I.op == Op::Load || I.op == Op::Store) && I.access == MemAccess::Typed)
    os << " !typed";
  if ((I.op == Op::Load || I.op == Op::Call || I.op == Op::CallIndirect)
      && I.ptrFacts.any())
    os << " !" << fmtFacts(I.ptrFacts);
}

static void printInstr(const Instr& I, std::ostream& os) {
  if (I.hasResult) os << "%" << I.id << " = ";

  const char* name = opName(I.op);
  const std::string tySfx = I.ty ? fmtType(I.ty) : "";

  switch (I.op) {
    case Op::ConstI64:
      os << name << " " << I.immI64; // e.g., "const.i64 42"
      return;

    case Op::ConstF64:
      os << name << " " << I.immF64;
      return;

    case Op::ConstCString:
      os << name << " \"" << I.immStr << "\"";
      return;

    case Op::Arg:
      os << name << " " << I.immI64;
      return;

    case Op::Br:
      os << name << " " << I.immStr;
      return;

    case Op::CondBr:
      os << name << " %" << (I.ops.empty() ? 0 : I.ops[0])
         << ", " << I.immStr << ", " << I.callee;
      return;

    // typed N-ary integer/bitwise ops
    case Op::Add:
    case Op::Sub:
    case Op::Mul:
    case Op::UDiv:
    case Op::SDiv:
    case Op::FDiv:
    case Op::URem:   // NEW
    case Op::SRem:   // NEW
    case Op::And:
    case Op::Or:
    case Op::Xor:
    case Op::Shl:
    case Op::LShr:
    case Op::AShr: {
      os << name;
      if (I.ty) os << "." << tySfx;
      os << " ";
      printOperands(I, os);
      return;
    }

    case Op::Icmp: {
      // icmp.<pred>[.<restype>] %a, %b
      os << name << "." << icmpPredName(I.icmpPred);
      if (I.ty) os << "." << tySfx; // typically i1
      os << " ";
      printOperands(I, os);
      return;
    }

    case Op::Call: {
      os << name << " " << (I.ty ? fmtType(I.ty) : std::string("void")) << " @"
         << (I.callee.empty() ? "<unknown>" : I.callee) << "(";
      for (size_t i = 0; i < I.ops.size(); ++i) {
        if (i) os << ", ";
        os << "%" << I.ops[i];
      }
      os << ")";
      return;
    }

    case Op::Ret: {
      os << name;
      if (I.ty) os << "." << tySfx;
      if (!I.ops.empty()) os << " %" << I.ops[0];
      return;
    }

    case Op::GEPArray: {
      os << name;
      if (I.sourceTy) os << "." << fmtType(I.sourceTy);
      os << " ";
      printOperands(I, os);
      return;
    }

    case Op::MemCopy:
    case Op::MemMove:
    case Op::MemSet:
      os << name << " ";
      printOperands(I, os);
      return;

    case Op::SizeOf:
      // sizeof.<queried-type> ; result is i64
      os << name;
      if (I.sourceTy) os << "." << fmtType(I.sourceTy);
      os << "()";
      return;

    default: {
      // Generic fallback
      os << name;
      if (I.ty) os << "." << tySfx;
      os << "(";
      for (size_t i = 0; i < I.ops.size(); ++i) {
        if (i) os << ", ";
        os << "%" << I.ops[i];
      }
      os << ")";
      return;
    }
  }
}

void print(const Module& M, std::ostream& os) {
  os << "module " << M.name << " {\n";
  for (auto& f : M.funcs) {
    if (f.type && f.type->kind == TypeKind::Function && !f.type->params.empty()) {
      const Type* ret = f.type->params.back();
      os << "  func " << f.name << "(): " << fmtType(ret);
      for (std::size_t i = 0; i < f.paramFacts.size(); ++i)
        if (f.paramFacts[i].any())
          os << " !arg" << i << "(" << fmtFacts(f.paramFacts[i]) << ")";
      os << " {\n";
    } else {
      os << "  func " << f.name << " {\n";
    }
    for (auto& bb : f.blocks) {
      os << "    " << bb.name << ":\n";
      for (auto& I : bb.insts) {
        os << "      ";
        printInstr(I, os);
        printAnnotations(I, os);
        os << "\n";
      }
    }
    os << "  }\n";
  }
  os << "}\n";
}

} // namespace bucle::bir
