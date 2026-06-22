// =============================================
// File: src\compiler\bir\verifier.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/bir/verifier.hpp>
#include <bucle/compiler/bir/module.hpp>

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

VerifyResult fail(const Function& function, const BasicBlock& block,
                  std::size_t instructionIndex, const std::string& message) {
  return {false, "function '" + function.name + "', block '" + block.name
                   + "', instruction " + std::to_string(instructionIndex)
                   + ": " + message};
}

} // namespace

VerifyResult verify(const Module& module) {
  for (const Function& function : module.funcs) {
    std::unordered_map<ValueId, ValueInfo> values;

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

        if (instruction.hasResult && instruction.id != kNoValue) {
          values[instruction.id] = {instruction.ty, producesPointer(instruction)};
        }
      }
    }
  }

  return {true, {}};
}

} // namespace bucle::bir
