// =============================================
// File: src\compiler\backend\llvm\libm_fold.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/backend/llvm/libm_fold.hpp>

#include <bucle/compiler/backend/runtime/libm.hpp>

#include <llvm/ADT/APFloat.h>
#include <llvm/ADT/SmallVector.h>
#include <llvm/ADT/StringMap.h>
#include <llvm/ADT/StringRef.h>
#include <llvm/IR/Constants.h>
#include <llvm/IR/DerivedTypes.h>
#include <llvm/IR/Function.h>
#include <llvm/IR/InstIterator.h>
#include <llvm/IR/Instructions.h>
#include <llvm/IR/ValueHandle.h>
#include <llvm/TargetParser/Host.h>

namespace bucle::llvmutil {

namespace {

// The seventeen entry points of bucle_rt_platform.h, each beside the function
// that computes it at compile time. One-argument entries leave `binary` null.
struct LibmEntry {
  const char* name;
  double (*unary)(double);
  double (*binary)(double, double);
};

namespace libm = ::bucle::runtime::libm;

constexpr LibmEntry kEntries[] = {
    {"bucle_libm_sin", libm::sin, nullptr},
    {"bucle_libm_cos", libm::cos, nullptr},
    {"bucle_libm_tan", libm::tan, nullptr},
    {"bucle_libm_asin", libm::asin, nullptr},
    {"bucle_libm_acos", libm::acos, nullptr},
    {"bucle_libm_atan", libm::atan, nullptr},
    {"bucle_libm_atan2", nullptr, libm::atan2},
    {"bucle_libm_hypot", nullptr, libm::hypot},
    {"bucle_libm_sinh", libm::sinh, nullptr},
    {"bucle_libm_cosh", libm::cosh, nullptr},
    {"bucle_libm_exp", libm::exp, nullptr},
    {"bucle_libm_expm1", libm::expm1, nullptr},
    {"bucle_libm_log", libm::log, nullptr},
    {"bucle_libm_log2", libm::log2, nullptr},
    {"bucle_libm_log10", libm::log10, nullptr},
    {"bucle_libm_log1p", libm::log1p, nullptr},
    {"bucle_libm_pow", nullptr, libm::pow},
};

const LibmEntry* findEntry(llvm::StringRef name) {
  if (!name.starts_with("bucle_libm_")) return nullptr;
  for (const LibmEntry& entry : kEntries)
    if (name == entry.name) return &entry;
  return nullptr;
}

// The entry point's exact type, double(double) or double(double, double). A
// callee that merely shares the name - a user function, say, in a module that
// never linked the fragment - is left alone.
bool hasEntryType(const llvm::Function& callee, const LibmEntry& entry) {
  const llvm::FunctionType* type = callee.getFunctionType();
  const unsigned arity = entry.unary ? 1u : 2u;
  if (type->isVarArg() || !type->getReturnType()->isDoubleTy() ||
      type->getNumParams() != arity)
    return false;
  for (llvm::Type* param : type->params())
    if (!param->isDoubleTy()) return false;
  return true;
}

// The folded value, or null when the call does not qualify.
llvm::Constant* foldCall(const llvm::CallInst& call) {
  if (call.isMustTailCall()) return nullptr;
  const llvm::Function* callee = call.getCalledFunction();
  if (!callee || !callee->hasName()) return nullptr;
  const LibmEntry* entry = findEntry(callee->getName());
  if (!entry || !hasEntryType(*callee, *entry)) return nullptr;

  double args[2] = {0.0, 0.0};
  for (unsigned i = 0; i < call.arg_size(); ++i) {
    const auto* constant = llvm::dyn_cast<llvm::ConstantFP>(call.getArgOperand(i));
    if (!constant) return nullptr;
    args[i] = constant->getValueAPF().convertToDouble();
  }
  const double result =
      entry->unary ? entry->unary(args[0]) : entry->binary(args[0], args[1]);
  // APFloat(double) keeps the bit pattern, so a NaN keeps its sign and payload.
  return llvm::ConstantFP::get(call.getContext(), llvm::APFloat(result));
}

} // namespace

bool hostCanFoldLibm() {
  static const bool capable = [] {
    const llvm::StringMap<bool> features = llvm::sys::getHostCPUFeatures();
    const auto has = [&](llvm::StringRef name) {
      const auto it = features.find(name);
      return it != features.end() && it->second;
    };
    return has("avx2") && has("fma");
  }();
  return capable;
}

llvm::PreservedAnalyses LibmFoldPass::run(llvm::Function& F,
                                          llvm::FunctionAnalysisManager&) {
  if (!hostCanFoldLibm()) return llvm::PreservedAnalyses::all();

  // A worklist rather than one walk: folding a call turns its users' operands
  // into constants, so `exp(log(2.0))` folds whole in one run even where block
  // order puts the user first. A call can be queued twice - once from the walk,
  // once as a folded call's user - so each entry is a WeakVH, which a fold that
  // erased the call has already nulled.
  llvm::SmallVector<llvm::WeakVH, 16> worklist;
  for (llvm::Instruction& instruction : llvm::instructions(F))
    if (llvm::isa<llvm::CallInst>(instruction))
      worklist.emplace_back(&instruction);

  bool changed = false;
  while (!worklist.empty()) {
    auto* call = llvm::cast_or_null<llvm::CallInst>(worklist.pop_back_val());
    if (!call) continue;
    llvm::Constant* folded = foldCall(*call);
    if (!folded) continue;
    for (llvm::User* user : call->users())
      if (llvm::isa<llvm::CallInst>(user)) worklist.emplace_back(user);
    call->replaceAllUsesWith(folded);
    call->eraseFromParent();
    changed = true;
  }

  if (!changed) return llvm::PreservedAnalyses::all();
  llvm::PreservedAnalyses preserved;
  preserved.preserveSet<llvm::CFGAnalyses>();
  return preserved;
}

} // namespace bucle::llvmutil
