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
#include <utility>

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
      llvm::Type* elem = T->params.empty() ? llvm::Type::getInt8Ty(C) : lowerType(T->params[0], C);
      return llvm::PointerType::getUnqual(elem);
    }
    case TK::Array: {
      llvm::Type* elem = T->params.empty() ? llvm::Type::getInt8Ty(C) : lowerType(T->params[0], C);
      uint64_t count = T->bits ? T->bits : 0;
      return llvm::ArrayType::get(elem, count);
    }
    case TK::Struct:
      return llvm::StructType::create(C, T->name.empty() ? "anon.struct" : T->name);
    case TK::Function: {
      if (T->params.empty())
        return llvm::FunctionType::get(llvm::Type::getVoidTy(C), /*isVarArg*/ false);
      std::vector<llvm::Type*> argTys;
      argTys.reserve(T->params.size() - 1);
      for (size_t i = 0; i + 1 < T->params.size(); ++i)
        argTys.push_back(lowerType(T->params[i], C));
      llvm::Type* retTy = lowerType(T->params.back(), C);
      return llvm::FunctionType::get(retTy, argTys, /*isVarArg*/ false);
    }
  }
  return llvm::Type::getVoidTy(C);
}

// ---------- tiny helpers: make operands type-compatible ----------

static inline bool isFP(llvm::Type* T)  { return T && T->isFloatingPointTy(); }
static inline bool isInt(llvm::Type* T) { return T && T->isIntegerTy(); }

static std::pair<llvm::Value*, llvm::Value*>
promoteToCommonFP(llvm::IRBuilder<>& B, llvm::Value* L, llvm::Value* R) {
  llvm::Type* LT = L->getType();
  llvm::Type* RT = R->getType();
  // prefer double when mixed
  if (LT->isDoubleTy() || RT->isDoubleTy()) {
    if (!LT->isDoubleTy()) L = B.CreateFPExt(L, llvm::Type::getDoubleTy(B.getContext()));
    if (!RT->isDoubleTy()) R = B.CreateFPExt(R, llvm::Type::getDoubleTy(B.getContext()));
  } else if (LT->isFloatTy() && RT->isFloatTy()) {
    // ok
  } else if (LT->isFloatTy() && RT->isHalfTy()) {
    R = B.CreateFPExt(R, LT);
  } else if (RT->isFloatTy() && LT->isHalfTy()) {
    L = B.CreateFPExt(L, RT);
  }
  return {L, R};
}

static std::pair<llvm::Value*, llvm::Value*>
promoteToCommonInt(llvm::IRBuilder<>& B, llvm::Value* L, llvm::Value* R, bool signedOps) {
  auto* LC = llvm::dyn_cast<llvm::IntegerType>(L->getType());
  auto* RC = llvm::dyn_cast<llvm::IntegerType>(R->getType());
  unsigned wL = LC ? LC->getBitWidth() : 64;
  unsigned wR = RC ? RC->getBitWidth() : 64;
  unsigned wT = std::max(wL, wR);
  auto* TT = llvm::IntegerType::get(B.getContext(), wT);
  if (wL != wT) L = B.CreateIntCast(L, TT, signedOps);
  if (wR != wT) R = B.CreateIntCast(R, TT, signedOps);
  return {L, R};
}

// If one side is FP and the other INT, cast INT → FP (Pascal ints are signed)
static std::pair<llvm::Value*, llvm::Value*>
harmonizeForAddSubMul(llvm::IRBuilder<>& B, llvm::Value* L, llvm::Value* R) {
  bool lfp = isFP(L->getType()), rfp = isFP(R->getType());
  if (lfp && rfp) return promoteToCommonFP(B, L, R);
  if (isInt(L->getType()) && isInt(R->getType())) return promoteToCommonInt(B, L, R, /*signedOps*/true);

  // mixed: int -> fp (to the wider fp)
  if (lfp && isInt(R->getType())) {
    if (L->getType()->isDoubleTy())
      R = B.CreateSIToFP(R, llvm::Type::getDoubleTy(B.getContext()));
    else
      R = B.CreateSIToFP(R, llvm::Type::getFloatTy(B.getContext()));
    return {L, R};
  }
  if (rfp && isInt(L->getType())) {
    if (R->getType()->isDoubleTy())
      L = B.CreateSIToFP(L, llvm::Type::getDoubleTy(B.getContext()));
    else
      L = B.CreateSIToFP(L, llvm::Type::getFloatTy(B.getContext()));
    return {L, R};
  }
  return {L, R};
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
  if (!W) return;
  if (!W->empty()) return;

  auto& C = M.getContext();
  auto *BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);

  auto *printfF = getOrCreatePrintf(M, C);
  auto *fmtG    = getOrCreateFmtI64(M, C);

  auto *zero32 = llvm::ConstantInt::get(llvm::Type::getInt32Ty(C), 0);
  auto *fmtPtr = B.CreateInBoundsGEP(fmtG->getValueType(), fmtG, {zero32, zero32}, ".fmt.gep");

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
    if (!FTy)
      FTy = llvm::FunctionType::get(llvm::Type::getInt32Ty(C), /*isVarArg*/ false);

    auto *LF = llvm::Function::Create(
        FTy, llvm::Function::ExternalLinkage,
        F.name.empty() ? "fn" : F.name, &M);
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

    std::unordered_map<bucle::bir::ValueId, llvm::Value*> VMap;
    auto putIfHasResult = [&](const bucle::bir::Instr& I, llvm::Value* V) {
      if (!I.hasResult) return;
      if (V && !V->getType()->isVoidTy()) VMap[I.id] = V;
    };
    auto valueOrNull = [&](bucle::bir::ValueId id) -> llvm::Value* {
      auto it = VMap.find(id);
      return it == VMap.end() ? nullptr : it->second;
    };

    for (auto& BB : F.blocks) {
      llvm::IRBuilder<> B(BBMap[&BB]);

      for (auto& I : BB.insts) {
        using Op = bucle::bir::Op;

        switch (I.op) {
          case Op::ConstI64: {
            llvm::Type* ty = I.ty ? lowerType(I.ty, C) : llvm::Type::getInt64Ty(C);
            if (!ty->isIntegerTy()) ty = llvm::Type::getInt64Ty(C);
            auto *Cst = llvm::ConstantInt::get(ty, static_cast<uint64_t>(I.immI64), /*isSigned*/ true);
            putIfHasResult(I, Cst);
            break;
          }

          // ---------- helpers ----------
          default: break; // keep default; fallthrough cases are below.

          case Op::Add:
          case Op::Sub:
          case Op::Mul:
          case Op::UDiv:
          case Op::SDiv:
          /* If your enum has them: */ case Op::URem: case Op::SRem:
          case Op::Shl:  case Op::LShr: case Op::AShr:
          case Op::And:  case Op::Or:   case Op::Xor: {
            auto need = [&](size_t i)->llvm::Value* {
              return (i < I.ops.size()) ? valueOrNull(I.ops[i]) : nullptr;
            };
            llvm::Value* L = need(0);
            llvm::Value* R = need(1);
            if (!L || !R) break; // arity guard: leave unmapped; call will assert below

            // Minimal type harmonization (integers only for now)
            llvm::Type* LT = L->getType();
            llvm::Type* RT = R->getType();
            if (LT != RT) {
              if (LT->isIntegerTy() && RT->isIntegerTy()) {
                R = B.CreateIntCast(R, LT, /*isSigned*/ true);
              } else if (LT->isFloatingPointTy() && RT->isFloatingPointTy()) {
                R = B.CreateFPCast(R, LT);
              }
              // else: leave as-is; later you can add ptr/vec cases
            }

            llvm::Value* V = nullptr;
            switch (I.op) {
              case Op::Add:  V = LT->isFloatingPointTy() ? B.CreateFAdd(L, R) : B.CreateAdd(L, R);  break;
              case Op::Sub:  V = LT->isFloatingPointTy() ? B.CreateFSub(L, R) : B.CreateSub(L, R);  break;
              case Op::Mul:  V = LT->isFloatingPointTy() ? B.CreateFMul(L, R) : B.CreateMul(L, R);  break;
              case Op::UDiv: V = LT->isFloatingPointTy() ? B.CreateFDiv(L, R) : B.CreateUDiv(L, R); break;
              case Op::SDiv: V = LT->isFloatingPointTy() ? B.CreateFDiv(L, R) : B.CreateSDiv(L, R); break;
              /* If present in your enum: */
              case Op::URem: V = B.CreateURem(L, R); break;
              case Op::SRem: V = B.CreateSRem(L, R); break;

              case Op::Shl:  V = B.CreateShl (L, R);  break;
              case Op::LShr: V = B.CreateLShr(L, R);  break;
              case Op::AShr: V = B.CreateAShr(L, R);  break;
              case Op::And:  V = B.CreateAnd (L, R);  break;
              case Op::Or:   V = B.CreateOr  (L, R);  break;
              case Op::Xor:  V = B.CreateXor (L, R);  break;
              default: break;
            }
            if (V) putIfHasResult(I, V);
            break;
          }

          case Op::Call: {
            const std::string& calleeName = I.callee.empty() ? I.dbg : I.callee;
            llvm::Function* Callee = M.getFunction(calleeName);

            // Build arg list from mapped values (don’t silently drop!)
            std::vector<llvm::Value*> args;
            args.reserve(I.ops.size());
            for (auto id : I.ops) {
              auto* V = valueOrNull(id);
              // Hard guard so we catch it early instead of producing () calls
              if (!V) {
                llvm::errs() << "BIR->LLVM: missing SSA value %" << id
                            << " when calling @" << calleeName << "\n";
              }
              args.push_back(V ? V : llvm::UndefValue::get(llvm::Type::getInt64Ty(C)));
            }

            auto buildFT = [&]{
              std::vector<llvm::Type*> argTys;
              argTys.reserve(args.size());
              for (auto* V : args) argTys.push_back(V ? V->getType() : llvm::Type::getInt64Ty(C));
              llvm::Type* retTy = lowerType(I.ty, C);
              return llvm::FunctionType::get(retTy ? retTy : llvm::Type::getVoidTy(C), argTys, /*vararg*/ false);
            };

            if (!Callee) {
              Callee = llvm::Function::Create(buildFT(), llvm::Function::ExternalLinkage, calleeName, &M);
            } else {
              auto* have = Callee->getFunctionType();
              auto* want = buildFT();
              if (!have->isVarArg() && (have->getNumParams() != want->getNumParams())) {
                Callee->eraseFromParent();
                Callee = llvm::Function::Create(want, llvm::Function::ExternalLinkage, calleeName, &M);
              }
            }

            llvm::CallInst* CI = B.CreateCall(Callee, args);
            if (!Callee->getReturnType()->isVoidTy()) putIfHasResult(I, CI);
            break;
          }

          case Op::Ret: {
            llvm::Type* fnRetTy = LF->getReturnType();
            if (fnRetTy->isVoidTy() || I.ops.empty()) {
              B.CreateRetVoid();
            } else {
              llvm::Value* V = valueOrNull(I.ops[0]);
              if (!V) {
                V = fnRetTy->isIntegerTy() ? static_cast<llvm::Value*>(llvm::ConstantInt::get(fnRetTy, 0))
                    : fnRetTy->isFloatingPointTy() ? static_cast<llvm::Value*>(llvm::ConstantFP::get(fnRetTy, 0.0))
                                                  : llvm::UndefValue::get(fnRetTy);
              } else if (V->getType() != fnRetTy) {
                if (V->getType()->isIntegerTy() && fnRetTy->isIntegerTy()) V = B.CreateIntCast(V, fnRetTy, true);
                else if (V->getType()->isFloatingPointTy() && fnRetTy->isFloatingPointTy()) V = B.CreateFPCast(V, fnRetTy);
                else V = fnRetTy->isIntegerTy() ? static_cast<llvm::Value*>(llvm::ConstantInt::get(fnRetTy, 0))
                    : fnRetTy->isFloatingPointTy() ? static_cast<llvm::Value*>(llvm::ConstantFP::get(fnRetTy, 0.0))
                                                    : llvm::UndefValue::get(fnRetTy);
              }
              B.CreateRet(V);
            }
            break;
          }

          case Op::Icmp:
          case Op::Fcmp:
          case Op::Load: case Op::Store: case Op::Alloca: case Op::GEP:
          case Op::Br: case Op::CondBr: case Op::Phi:
          case Op::Select: case Op::Cast:
            // not needed yet
            break;
        } // switch
      }   // for I
    }     // for BB
  }       // for F

  // (4) runtime shim for writeln_i64 (if declared)
  defineWritelnI64BodyIfNeeded(M);

  // (5) verify
  llvm::verifyModule(M, &llvm::errs());
  return out;
}

} // namespace bucle::lowering
