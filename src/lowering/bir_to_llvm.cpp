// =============================================
// File: src\lowering\bir_to_llvm.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/lowering/bir_to_llvm.hpp>
#include <bucle/bir/module.hpp>
#include <bucle/bir/function.hpp>
#include <bucle/bir/basic_block.hpp>
#include <bucle/bir/instruction.hpp>
#include <bucle/bir/types.hpp>

/*
#include "llvm/ADT/ArrayRef.h"
#include "llvm/IR/BasicBlock.h"
#include "llvm/IR/Constants.h"
#include "llvm/IR/DerivedTypes.h"
#include "llvm/IR/Function.h"
#include "llvm/IR/GlobalVariable.h"
#include "llvm/IR/IRBuilder.h"
#include "llvm/IR/LLVMContext.h"
#include "llvm/IR/Module.h"
#include "llvm/IR/Type.h"
#include "llvm/IR/Verifier.h"
#include "llvm/Support/FileSystem.h"
#include "llvm/TargetParser/Host.h"
#include "llvm/Support/raw_ostream.h"
#include "llvm/Bitcode/BitcodeWriter.h"
*/

#include <llvm/IR/LLVMContext.h>
#include <llvm/IR/IRBuilder.h>
#include <llvm/IR/Module.h>
#include <llvm/IR/Function.h>
#include <llvm/IR/Type.h>
#include <llvm/IR/Constants.h>
#include <llvm/IR/GlobalVariable.h>
#include <llvm/IR/Verifier.h>

#include <unordered_map>
#include <string>
#include <memory>
#include <optional>

namespace bucle::lowering {

// ---------- helpers: type lowering ----------

static llvm::Type* lowerType(const bucle::bir::Type* T, llvm::LLVMContext& C) {
  using TK = bucle::bir::TypeKind;
  if (!T) return llvm::Type::getVoidTy(C);
  switch (T->kind) {
    case TK::Void: return llvm::Type::getVoidTy(C);
    case TK::I: {
      if (T->bits == 1)  return llvm::Type::getInt1Ty(C);
      if (T->bits == 8)  return llvm::Type::getInt8Ty(C);
      if (T->bits == 16) return llvm::Type::getInt16Ty(C);
      if (T->bits == 32) return llvm::Type::getInt32Ty(C);
      if (T->bits == 64) return llvm::Type::getInt64Ty(C);
      return llvm::IntegerType::get(C, T->bits ? T->bits : 64);
    }
    case TK::F: {
      if (T->bits == 32) return llvm::Type::getFloatTy(C);
      if (T->bits == 64) return llvm::Type::getDoubleTy(C);
      return llvm::Type::getDoubleTy(C);
    }
    case TK::Ptr: {
      // params[0] = pointee
      llvm::Type* elem = T->params.empty() ? llvm::Type::getInt8Ty(C) : lowerType(T->params[0], C);
      return llvm::PointerType::getUnqual(elem);
    }
    case TK::Array: {
      // params[0] = element; bits = count (abusing bits as size here if you use it so)
      llvm::Type* elem = T->params.empty() ? llvm::Type::getInt8Ty(C) : lowerType(T->params[0], C);
      uint64_t count = T->bits ? T->bits : 0;
      return llvm::ArrayType::get(elem, count);
    }
    case TK::Struct: {
      // Minimal: opaque struct with no fields for now
      return llvm::StructType::create(C, T->name.empty() ? "anon.struct" : T->name);
    }
    case TK::Function: {
      // Convention (matches printer): params[0..n-2] = args, params[n-1] = return type
      if (T->params.empty()) {
        return llvm::FunctionType::get(llvm::Type::getVoidTy(C), /*isVarArg*/ false);
      }
      std::vector<llvm::Type*> argTys;
      argTys.reserve(T->params.size() > 0 ? T->params.size()-1 : 0);
      for (size_t i = 0; i + 1 < T->params.size(); ++i)
        argTys.push_back(lowerType(T->params[i], C));
      llvm::Type* retTy = lowerType(T->params.back(), C);
      return llvm::FunctionType::get(retTy, argTys, /*isVarArg*/ false);
    }
  }
  return llvm::Type::getVoidTy(C);
}

// ---------- helpers: parse constants from Instr.dbg ----------

static std::optional<long long> tryParseSignedLL(const std::string& s) {
  if (s.empty()) return std::nullopt;
  char* end = nullptr;
  const long long v = std::strtoll(s.c_str(), &end, 10);
  if (end && *end == '\0') return v;
  return std::nullopt;
}

// We encode immediates by stashing the literal into Instr.dbg (Stage 2).
// This helper reads it and returns an llvm::Value* Constant accordingly.
static llvm::Value* lowerConst(const bucle::bir::Instr& I, llvm::LLVMContext& C) {
  // Only integer immediates for Stage 3
  auto maybeVal = tryParseSignedLL(I.dbg);
  long long v = maybeVal.value_or(0);
  llvm::Type* ty = lowerType(I.ty, C);
  if (ty->isIntegerTy())
    return llvm::ConstantInt::get(ty, v, /*isSigned*/ true);
  if (ty->isFloatingPointTy())
    return ty->isFloatTy() ? llvm::ConstantFP::get(ty, static_cast<float>(v))
                           : llvm::ConstantFP::get(ty, static_cast<double>(v));
  // Fallback: i64
  return llvm::ConstantInt::get(llvm::Type::getInt64Ty(C), v, true);
}

// ---------- helpers: runtime shim for writeln_i64 ----------

static llvm::Function* getOrCreatePrintf(llvm::Module& M, llvm::LLVMContext& C) {
  if (auto *F = M.getFunction("printf")) return F;
  auto *i32Ty = llvm::Type::getInt32Ty(C);
  auto *i8Ty = llvm::Type::getInt8Ty(C);
  auto *i8Ptr = llvm::PointerType::get(i8Ty, /*AddrSpace=*/0);
  auto *FT = llvm::FunctionType::get(/*ret*/ i32Ty, /*params*/ {i8Ptr}, /*isVarArg*/ true);
  return llvm::Function::Create(FT, llvm::Function::ExternalLinkage, "printf", &M);
}

static llvm::GlobalVariable* getOrCreateFmtI64(llvm::Module& M, llvm::LLVMContext& C) {
  if (auto *G = M.getNamedGlobal(".fmt.i64.nl")) return G;
  auto fmtBytes = llvm::ConstantDataArray::getString(C, "%lld\n", /*AddNull*/ true);
  auto *arrTy = fmtBytes->getType();
  auto *G = new llvm::GlobalVariable(
      M, arrTy, /*isConstant*/ true, llvm::GlobalValue::PrivateLinkage,
      fmtBytes, ".fmt.i64.nl");
  G->setUnnamedAddr(llvm::GlobalValue::UnnamedAddr::Global);
  G->setAlignment(llvm::MaybeAlign(1));
  return G;
}

static void defineWritelnI64BodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("writeln_i64");
  if (!W) return;                  // language didn’t declare it
  if (!W->empty()) return;         // already has a body

  auto& C = M.getContext();
  auto *BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);

  auto *printfF = getOrCreatePrintf(M, C);
  auto *fmtG    = getOrCreateFmtI64(M, C);

  auto *zero32 = llvm::ConstantInt::get(llvm::Type::getInt32Ty(C), 0);
  auto *fmtPtr = B.CreateInBoundsGEP(
      fmtG->getValueType(), fmtG,
      {zero32, zero32}, ".fmt.gep");

  llvm::Value *x = W->getArg(0);
  B.CreateCall(printfF, {fmtPtr, x});
  B.CreateRetVoid();
}

// ---------- main lowering function ----------

std::unique_ptr<LLVMOut> lowerBIRtoLLVM(const bucle::bir::Module& BM, const BIRToLLVMOptions&) {
  auto out = std::make_unique<LLVMOut>();
  out->ctx = std::make_unique<llvm::LLVMContext>();
  llvm::LLVMContext& C = *out->ctx;
  out->mod = std::make_unique<llvm::Module>(BM.name.empty() ? "bucle-module" : BM.name, C);
  llvm::Module& M = *out->mod;

  // (1) Create all llvm::Function declarations
  std::unordered_map<const bucle::bir::Function*, llvm::Function*> FMap;
  for (auto& F : BM.funcs) {
    llvm::Type* FTyLL = lowerType(F.type, C);
    auto *FTy = llvm::dyn_cast<llvm::FunctionType>(FTyLL);
    if (!FTy) {
      // If not a function type, fall back to i32() for "main"
      FTy = llvm::FunctionType::get(llvm::Type::getInt32Ty(C), /*isVarArg*/ false);
    }
    auto *LF = llvm::Function::Create(
        FTy,
        llvm::Function::ExternalLinkage,
        F.name.empty() ? "fn" : F.name,
        &M);
    FMap[&F] = LF;
  }

  // (2) Create all basic blocks
  std::unordered_map<const bucle::bir::BasicBlock*, llvm::BasicBlock*> BBMap;
  for (auto& F : BM.funcs) {
    llvm::Function* LF = FMap[&F];
    for (auto& BB : F.blocks) {
      auto *LBB = llvm::BasicBlock::Create(C, BB.name.empty() ? "bb" : BB.name, LF);
      BBMap[&BB] = LBB;
    }
  }

  // (3) Lower instructions
  for (auto& F : BM.funcs) {
    llvm::Function* LF = FMap[&F];

    // map of %id -> llvm::Value*
    std::unordered_map<bucle::bir::ValueId, llvm::Value*> VMap;
    auto putIfHasResult = [&](const bucle::bir::Instr& I, llvm::Value* V) {
      if (!I.hasResult) return;
      // Guard: only first-class, non-void things go to VMap
      if (V && !V->getType()->isVoidTy()) VMap[I.id] = V;
    };

    for (auto& BB : F.blocks) {
      llvm::IRBuilder<> B(BBMap[&BB]);

      for (auto& I : BB.insts) {
        using Op = bucle::bir::Op;

        auto valueOrNull = [&](bucle::bir::ValueId id) -> llvm::Value* {
          auto it = VMap.find(id);
          return it == VMap.end() ? nullptr : it->second;
        };

        switch (I.op) {
          case Op::ConstI64: {
            // Type-aware constant: prefer I.ty if present, else i64
            llvm::Type* ty = I.ty ? lowerType(I.ty, C) : llvm::Type::getInt64Ty(C);
            if (!ty->isIntegerTy()) ty = llvm::Type::getInt64Ty(C);
            auto *Cst = llvm::ConstantInt::get(ty, static_cast<uint64_t>(I.immI64), /*isSigned*/ true);
            putIfHasResult(I, Cst);
            break;
          }
          case Op::Select: // fallthrough (not used in Stage 3)
          case Op::Cast:
          case Op::Load:
          case Op::Store:
          case Op::Alloca:
          case Op::GEP:
          case Op::Icmp:
          case Op::Fcmp:
          case Op::And: case Op::Or: case Op::Xor:
          case Op::Shl: case Op::LShr: case Op::AShr:
          case Op::UDiv: case Op::SDiv: case Op::FDiv:
            // Not implemented yet in Stage 3 (silent skip or assert)
            break;

          // We’ll treat your “const.*” as a dedicated op (Op::Select/Cast slots unused above),
          // but in your code base you likely added Op::Const. If you have Op::Const, replace here:
          default:

          case Op::Add: {
            // integer add: ops[0], ops[1]
            if (I.op == Op::Add) {
              llvm::Value* L = valueOrNull(I.ops.size() > 0 ? I.ops[0] : 0);
              llvm::Value* R = valueOrNull(I.ops.size() > 1 ? I.ops[1] : 0);
              if (L && R) {
                llvm::Value* S = B.CreateAdd(L, R, "add");
                if (I.hasResult) VMap[I.id] = S;
              }
              break;
            }
            break;
          }

          case Op::Call: {
            // Callee name is carried in I.callee
            const std::string& calleeName = I.callee.empty() ? I.dbg : I.callee;
            llvm::Function* Callee = M.getFunction(calleeName);
            // If not declared from BIR function list, declare a prototype from operands’ types (rough)
            if (!Callee) {
              std::vector<llvm::Type*> argTys;
              argTys.reserve(I.ops.size());
              for (auto id : I.ops) {
                llvm::Value* V = valueOrNull(id);
                argTys.push_back(V ? V->getType() : llvm::Type::getInt64Ty(C));
              }
              llvm::Type* retTy = lowerType(I.ty, C);
              auto *FT = llvm::FunctionType::get(
                  retTy ? retTy : llvm::Type::getVoidTy(C),
                  argTys,
                  /*vararg*/ false);
              Callee = llvm::Function::Create(FT, llvm::Function::ExternalLinkage, calleeName, &M);
            }
            std::vector<llvm::Value*> args;
            args.reserve(I.ops.size());
            for (auto id : I.ops) if (auto* V = valueOrNull(id)) args.push_back(V);
            llvm::CallInst* CI = B.CreateCall(Callee, args);
            if (!Callee->getReturnType()->isVoidTy()) {
              putIfHasResult(I, CI);
            }
            break;
          }

          case Op::Ret: {
            llvm::Type* fnRetTy = LF->getReturnType();
            if (fnRetTy->isVoidTy() || I.ops.empty()) {
              B.CreateRetVoid();
            } else {
              llvm::Value* V = valueOrNull(I.ops[0]);
              if (!V) {
                // Safe fallback to a zero of the declared return type
                if (fnRetTy->isIntegerTy()) V = llvm::ConstantInt::get(fnRetTy, 0);
                else if (fnRetTy->isFloatingPointTy()) V = llvm::ConstantFP::get(fnRetTy, 0.0);
                else V = llvm::UndefValue::get(fnRetTy);
              } else if (V->getType() != fnRetTy) {
                // Minimal integer cast to match the declared return
                if (V->getType()->isIntegerTy() && fnRetTy->isIntegerTy()) {
                  V = B.CreateIntCast(V, fnRetTy, /*isSigned*/ true);
                } else if (V->getType()->isFloatingPointTy() && fnRetTy->isFloatingPointTy()) {
                  V = B.CreateFPCast(V, fnRetTy);
                } else {
                  // Last resort for stage-3: zero of correct type
                  if (fnRetTy->isIntegerTy()) V = llvm::ConstantInt::get(fnRetTy, 0);
                  else if (fnRetTy->isFloatingPointTy()) V = llvm::ConstantFP::get(fnRetTy, 0.0);
                  else V = llvm::UndefValue::get(fnRetTy);
                }
              }
              B.CreateRet(V);
            }
            break;
          }

          case Op::Br:
          case Op::CondBr:
          case Op::Phi:
            // Not needed for Stage 3
            break;
        }
      }
    }
  }

  // (4) If writeln_i64 exists (your Stage 2 BIR declares it), define its body here
  defineWritelnI64BodyIfNeeded(M);

  // (5) Verify IR early while iterating
  llvm::verifyModule(M, &llvm::errs());

  return out;
}

} // namespace bucle::lowering
