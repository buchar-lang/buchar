// =============================================
// File: src\compiler\bir\verifier.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/bir/verifier.hpp>
#include <bucle/compiler/bir/module.hpp>

#include <cstdint>
#include <string>
#include <unordered_map>

namespace bucle::bir {

namespace {

struct ValueInfo {
  const Type* type = nullptr;
  bool isPointer = false;
};

bool producesPointer(const Instr& instruction) {
  switch (instruction.op) {
    case Op::ConstCString:
    case Op::Alloca:
    case Op::GEP:
    case Op::GEPStruct:
    case Op::GEPArray:
    case Op::PtrNull:
    case Op::New:
    case Op::ArcRetain:
    case Op::FnAddr:
    case Op::GlobalAddr:
      return true;
    default:
      return instruction.ty && instruction.ty->kind == TypeKind::Ptr;
  }
}

bool isPowerOfTwoOrZero(std::uint64_t value) {
  return (value & (value - 1)) == 0;
}

VerifyResult fail(const Function& function, const BasicBlock& block,
                  std::size_t instructionIndex, const std::string& message) {
  return {false, "function '" + function.name + "', block '" + block.name
                   + "', instruction " + std::to_string(instructionIndex)
                   + ": " + message};
}

} // namespace

VerifyResult verify(const Module& module) {
  // Callee signatures, for the direct-call arity check below. Only functions
  // DEFINED here are recorded: a declaration-only entry (no blocks) is either an
  // external runtime helper or a cross-module import stub, and an import stub's
  // BIR signature does not carry the unit's parameter list — a PASCALLI
  // `uses`-imported `add(a, b)` appears here declaring none. Checking those
  // would reject correct programs, so the arity rule covers the local-definition
  // case, which is the one a lowering defect can produce and the one BUCHAR/1-10
  // crashed on.
  std::unordered_map<std::string, const Function*> definedByName;
  for (const Function& function : module.funcs)
    if (!function.blocks.empty()) definedByName.emplace(function.name, &function);

  for (const Function& function : module.funcs) {
    std::unordered_map<ValueId, ValueInfo> values;

    // Parameter facts are realized as parameter attributes, which LLVM accepts
    // only on a pointer parameter that exists.
    for (std::size_t param = 0; param < function.paramFacts.size(); ++param) {
      if (!function.paramFacts[param].any()) continue;
      const Type* fnTy = function.type;
      const bool isPointerParam =
          fnTy && fnTy->kind == TypeKind::Function
          && param + 1 < fnTy->params.size() && fnTy->params[param]
          && fnTy->params[param]->kind == TypeKind::Ptr;
      if (!isPointerParam)
        return {false, "function '" + function.name + "': facts for parameter "
                         + std::to_string(param)
                         + ", which is not a pointer parameter"};
      if (!isPowerOfTwoOrZero(function.paramFacts[param].align))
        return {false, "function '" + function.name + "': parameter "
                         + std::to_string(param)
                         + " has an alignment that is not a power of two"};
    }

    for (const BasicBlock& block : function.blocks) {
      for (std::size_t index = 0; index < block.insts.size(); ++index) {
        const Instr& instruction = block.insts[index];

        if (instruction.op == Op::GEPArray) {
          if (!instruction.hasResult || instruction.id == kNoValue)
            return fail(function, block, index, "gep.array must produce a result");
          if (!instruction.sourceTy
              || instruction.sourceTy->kind != TypeKind::Array
              || instruction.sourceTy->params.size() != 1)
            return fail(function, block, index,
                        "gep.array requires an array source type with one element type");
          if (!instruction.ty || instruction.ty->kind != TypeKind::Ptr
              || instruction.ty->params.size() != 1
              || instruction.ty->params.front() != instruction.sourceTy->params.front())
            return fail(function, block, index,
                        "gep.array result must point to the array element type");
          if (instruction.ops.size() != 2)
            return fail(function, block, index,
                        "gep.array requires base-pointer and index operands");

          const auto base = values.find(instruction.ops[0]);
          const auto arrayIndex = values.find(instruction.ops[1]);
          if (base == values.end() || !base->second.isPointer)
            return fail(function, block, index,
                        "gep.array base operand must be a defined pointer");
          if (arrayIndex == values.end() || !arrayIndex->second.type
              || arrayIndex->second.type->kind != TypeKind::I)
            return fail(function, block, index,
                        "gep.array index operand must be a defined integer");
        }

        if (instruction.op == Op::MemCopy || instruction.op == Op::MemMove
            || instruction.op == Op::MemSet) {
          if (instruction.hasResult)
            return fail(function, block, index,
                        "bulk-memory operations must not produce a result");
          if (instruction.ops.size() != 3)
            return fail(function, block, index,
                        "bulk-memory operations require exactly three operands");

          const auto destination = values.find(instruction.ops[0]);
          const auto second = values.find(instruction.ops[1]);
          const auto size = values.find(instruction.ops[2]);
          if (destination == values.end() || !destination->second.isPointer)
            return fail(function, block, index,
                        "bulk-memory destination must be a defined pointer");
          if (second == values.end())
            return fail(function, block, index,
                        "bulk-memory second operand must be defined");
          if ((instruction.op == Op::MemCopy || instruction.op == Op::MemMove)
              && !second->second.isPointer)
            return fail(function, block, index,
                        "memcpy/memmove source must be a pointer");
          if (instruction.op == Op::MemSet
              && (!second->second.type || second->second.type->kind != TypeKind::I))
            return fail(function, block, index,
                        "memset fill value must be an integer");
          if (size == values.end() || !size->second.type
              || size->second.type->kind != TypeKind::I)
            return fail(function, block, index,
                        "bulk-memory size must be a defined integer");
        }

        // A direct call must pass exactly as many arguments as its callee
        // declares. Without this, a lowering defect that drops or duplicates an
        // argument survives BIR verification and first surfaces as a crash in
        // LLVM emission, with nothing pointing back at the producer (BUCHAR/1-11
        // R3; BUCHAR/1-10 emitted `call i64 @take()` against a one-parameter
        // callee this way). `params` holds the parameter types followed by the
        // return type, so the declared count is one less than its size.
        if (instruction.op == Op::Call && !instruction.callee.empty()) {
          const auto callee = definedByName.find(instruction.callee);
          if (callee != definedByName.end() && callee->second->type
              && callee->second->type->kind == TypeKind::Function
              && !callee->second->type->params.empty()) {
            const std::size_t declared =
                callee->second->type->params.size() - 1;
            if (instruction.ops.size() != declared)
              return fail(function, block, index,
                          "call to '" + instruction.callee + "' passes "
                            + std::to_string(instruction.ops.size())
                            + " argument(s), but that function declares "
                            + std::to_string(declared));
          }
        }

        // BUCLE/LOWER-1: `Op::FnAddr` carries the addressed function's signature
        // in `ty` - the builder's `fn_addr(name, fnPtrTy)` takes a Ptr whose
        // element is the Function type, and every producer builds it that way.
        // LLVM emission relies on that to declare a name this module has not
        // seen with the arity it really has, so the shape is checked here rather
        // than assumed there: a producer that passed the bare Function type, or
        // a pointer to something else, would otherwise reach the emitter's
        // last-resort `void()` and hand a definer a function with no arguments.
        if (instruction.op == Op::FnAddr) {
          if (instruction.callee.empty())
            return fail(function, block, index, "fn_addr requires a function name");
          if (!instruction.ty || instruction.ty->kind != TypeKind::Ptr
              || instruction.ty->params.empty()
              || !instruction.ty->params[0]
              || instruction.ty->params[0]->kind != TypeKind::Function)
            return fail(function, block, index,
                        "fn_addr of '" + instruction.callee
                          + "' must be typed as a pointer to a function type");
        }

        if (instruction.op == Op::SizeOf) {
          if (!instruction.hasResult || instruction.id == kNoValue)
            return fail(function, block, index, "sizeof must produce a result");
          if (!instruction.sourceTy)
            return fail(function, block, index,
                        "sizeof requires a queried source type");
          if (!instruction.ty || instruction.ty->kind != TypeKind::I)
            return fail(function, block, index,
                        "sizeof result must be an integer");
        }

        // DG-6-5-A/C: an access class names the scalar type an access reads or
        // writes, and pointer facts describe a pointer an instruction yields.
        // The backend derives a type tag from the first and attaches the second
        // as load metadata or call-site return attributes, so either on a shape
        // they cannot describe would be dropped there in silence.
        if (instruction.access == MemAccess::Typed) {
          if (instruction.op != Op::Load && instruction.op != Op::Store)
            return fail(function, block, index,
                        "only a load or a store may be a typed access");
          if (!instruction.ty
              || (instruction.ty->kind != TypeKind::I
                  && instruction.ty->kind != TypeKind::F
                  && instruction.ty->kind != TypeKind::Ptr))
            return fail(function, block, index,
                        "a typed access must read or write a scalar");
        }
        if (instruction.ptrFacts.any()) {
          if (instruction.op != Op::Load && instruction.op != Op::Call
              && instruction.op != Op::CallIndirect)
            return fail(function, block, index,
                        "pointer facts belong to a load or a call");
          if (!instruction.hasResult || !instruction.ty
              || instruction.ty->kind != TypeKind::Ptr)
            return fail(function, block, index,
                        "pointer facts require a pointer result");
          if (!isPowerOfTwoOrZero(instruction.ptrFacts.align))
            return fail(function, block, index,
                        "a pointer's alignment must be a power of two");
        }

        // BUCHAR/1-101: every operand names a value defined earlier in this
        // function, in block order - the order LLVM emission maps values in.
        // One defined only in a later block, or nowhere, reached the emitter
        // as a missing value; it substituted `undef` and the compile exited 0.
        // A lowering that caches a value for the whole frame and first emits
        // it inside a branch produces exactly this.
        for (const ValueId operand : instruction.ops) {
          if (values.count(operand) == 0)
            return fail(function, block, index,
                        "operand %" + std::to_string(operand)
                          + " is not defined before this use");
        }

        if (instruction.hasResult && instruction.id != kNoValue) {
          values[instruction.id] = {instruction.ty, producesPointer(instruction)};
        }
      }
    }
  }

  return {true, {}};
}

} // namespace bucle::bir
