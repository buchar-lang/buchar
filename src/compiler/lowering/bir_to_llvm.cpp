// =============================================
// File: src\compiler\lowering\bir_to_llvm.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/lowering/bir_to_llvm.hpp>
#include <bucle/compiler/bir/module.hpp>
#include <bucle/compiler/bir/function.hpp>
#include <bucle/compiler/bir/basic_block.hpp>
#include <bucle/compiler/bir/instruction.hpp>
#include <bucle/compiler/bir/types.hpp>

#include <llvm/IR/Attributes.h>
#include <llvm/IR/LLVMContext.h>
#include <llvm/IR/IRBuilder.h>
#include <llvm/IR/Instructions.h>
#include <llvm/IR/Module.h>
#include <llvm/IR/Function.h>
#include <llvm/IR/Type.h>
#include <llvm/IR/Constants.h>
#include <llvm/IR/DataLayout.h>
#include <llvm/IR/GlobalVariable.h>
#include <llvm/IR/MDBuilder.h>
#include <llvm/IR/Metadata.h>
#include <llvm/IR/Verifier.h>
#include <llvm/Support/Alignment.h>
#include <llvm/Support/ModRef.h>

#include <cstdint>
#include <unordered_map>
#include <string>
#include <memory>
#include <optional>
#include <utility>

namespace bucle::lowering {

// ---------- helpers: memory access facts (DG-6-5-A, DG-6-5-C) ----------

// The name clang's C type-based alias analysis gives the C type an access of
// this LLVM type has in a runtime fragment, or nullptr where no tag is worth
// stating: an i8 or i1 access is a character type, which aliases everything.
// The names are clang's and the mapping is this target's - `int64_t` is
// `long long` under LLP64 - and both are a soundness contract rather than a
// convention: a tag that differs from the fragments' by spelling alone sits
// under the same root as theirs and is therefore assumed never to alias them.
// tests/runtime/check_runtime_fragments.py compiles the C types through the
// fragment compiler and fails if any name here is not the one it emits.
static const char* cTypeAliasName(llvm::Type* T) {
  if (T->isPointerTy()) return "any pointer";
  if (T->isDoubleTy()) return "double";
  if (T->isFloatTy()) return "float";
  if (T->isIntegerTy(64)) return "long long";
  if (T->isIntegerTy(32)) return "int";
  if (T->isIntegerTy(16)) return "short";
  return nullptr;
}

// The scalar access tag clang emits for a C lvalue of the same type. MDNodes
// are uniqued by content, so this is the very node an inlined fragment body
// carries, and generated and C-authored accesses share one type system.
static llvm::MDNode* typedAccessTag(llvm::LLVMContext& C, llvm::Type* T) {
  const char* name = cTypeAliasName(T);
  if (!name) return nullptr;
  llvm::MDBuilder MDB(C);
  llvm::MDNode* root = MDB.createTBAARoot("Simple C/C++ TBAA");
  llvm::MDNode* omnipotentChar =
      MDB.createTBAAScalarTypeNode("omnipotent char", root);
  llvm::MDNode* scalar = MDB.createTBAAScalarTypeNode(name, omnipotentChar);
  return MDB.createTBAAStructTagNode(scalar, scalar, 0);
}

static void tagTypedAccess(llvm::Instruction* I, llvm::Type* accessTy,
                           const bucle::bir::Instr& source) {
  if (source.access != bucle::bir::MemAccess::Typed) return;
  if (llvm::MDNode* tag = typedAccessTag(I->getContext(), accessTy))
    I->setMetadata(llvm::LLVMContext::MD_tbaa, tag);
}

static llvm::MDNode* i64Metadata(llvm::LLVMContext& C, std::uint64_t value) {
  return llvm::MDNode::get(C, llvm::ConstantAsMetadata::get(llvm::ConstantInt::get(
                                  llvm::Type::getInt64Ty(C), value)));
}

// A loaded pointer's facts as load metadata. `nonnull` takes `noundef` with it:
// promoting the slot to a register keeps the fact only when both are present.
static void attachLoadFacts(llvm::LoadInst* LI,
                            const bucle::bir::PointerFacts& facts) {
  if (!facts.any() || !LI->getType()->isPointerTy()) return;
  llvm::LLVMContext& C = LI->getContext();
  if (facts.nonnull) {
    LI->setMetadata(llvm::LLVMContext::MD_nonnull, llvm::MDNode::get(C, {}));
    LI->setMetadata(llvm::LLVMContext::MD_noundef, llvm::MDNode::get(C, {}));
  }
  if (facts.dereferenceable)
    LI->setMetadata(llvm::LLVMContext::MD_dereferenceable,
                    i64Metadata(C, facts.dereferenceable));
  if (facts.align)
    LI->setMetadata(llvm::LLVMContext::MD_align, i64Metadata(C, facts.align));
}

// The same facts as attributes, for a call's result or a parameter.
static llvm::AttrBuilder pointerFactAttrs(llvm::LLVMContext& C,
                                          const bucle::bir::PointerFacts& facts) {
  llvm::AttrBuilder attrs(C);
  if (facts.nonnull) {
    attrs.addAttribute(llvm::Attribute::NonNull);
    attrs.addAttribute(llvm::Attribute::NoUndef);
  }
  if (facts.dereferenceable)
    attrs.addDereferenceableAttr(facts.dereferenceable);
  if (facts.align)
    attrs.addAlignmentAttr(llvm::Align(facts.align));
  return attrs;
}

static void attachCallFacts(llvm::CallInst* CI,
                            const bucle::bir::PointerFacts& facts) {
  if (!facts.any() || !CI->getType()->isPointerTy()) return;
  CI->addRetAttrs(pointerFactAttrs(CI->getContext(), facts));
}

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
    case TK::Struct: {
      std::vector<llvm::Type*> fieldTys;
      fieldTys.reserve(T->params.size());
      for (auto* p : T->params)
        fieldTys.push_back(lowerType(p, C));
      // Use StructType::get (anonymous, uniqued by structure) so every call with
      // the same field types returns the identical LLVM type pointer.  This ensures
      // alloca element types and GEPStruct source types always agree, which is
      // required for the LLVM IR verifier to accept the GEP instruction.
      return llvm::StructType::get(C, fieldTys);
    }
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

static llvm::GlobalVariable* getOrCreateCString(llvm::Module& M,
                                                llvm::LLVMContext& C,
                                                const std::string& name,
                                                const std::string& text) {
  if (auto* G = M.getNamedGlobal(name)) return G;
  auto bytes = llvm::ConstantDataArray::getString(C, text, true);
  auto* arrTy = bytes->getType();
  auto* G = new llvm::GlobalVariable(
    M, arrTy, true, llvm::GlobalValue::PrivateLinkage, bytes, name);
  G->setUnnamedAddr(llvm::GlobalValue::UnnamedAddr::Global);
  G->setAlignment(llvm::MaybeAlign(1));
  return G;
}

// Materialize a BIR GlobalInit into an llvm::Constant of the global's value
// type. Kind::None (and any kind/type mismatch) yields a zero-initializer —
// the storage is then populated at runtime in the unit's init function.
static llvm::Constant* lowerGlobalInit(const bucle::bir::GlobalInit& init,
                                       llvm::Type* valTy,
                                       llvm::LLVMContext& C) {
  using Kind = bucle::bir::GlobalInitKind;
  switch (init.kind) {
    case Kind::I64:
      if (valTy->isIntegerTy())
        return llvm::ConstantInt::get(valTy, static_cast<uint64_t>(init.i64Value), /*isSigned*/ true);
      break;
    case Kind::F64:
      if (valTy->isFloatingPointTy())
        return llvm::ConstantFP::get(valTy, init.f64Value);
      break;
    case Kind::Bool:
      if (valTy->isIntegerTy())
        return llvm::ConstantInt::get(valTy, init.boolValue ? 1 : 0);
      break;
    case Kind::FixedString: {
      // Fold a string literal into the inline { i32 length, [N+1 x i8] data }
      // layout. The capacity (N+1 storage bytes) comes from the value type.
      auto* st = llvm::dyn_cast<llvm::StructType>(valTy);
      if (!st || st->getNumElements() != 2) break;
      auto* lenTy = llvm::dyn_cast<llvm::IntegerType>(st->getElementType(0));
      auto* arrTy = llvm::dyn_cast<llvm::ArrayType>(st->getElementType(1));
      if (!lenTy || !arrTy || !arrTy->getElementType()->isIntegerTy(8)) break;
      const uint64_t storage = arrTy->getNumElements(); // N + 1
      std::string bytes = init.strValue;
      if (storage == 0) break;
      if (bytes.size() > storage - 1) bytes.resize(storage - 1); // sem guarantees fit
      llvm::Type* i8 = llvm::Type::getInt8Ty(C);
      std::vector<llvm::Constant*> dataElems;
      dataElems.reserve(storage);
      for (uint64_t i = 0; i < storage; ++i) {
        const uint8_t b = i < bytes.size() ? static_cast<uint8_t>(bytes[i]) : 0;
        dataElems.push_back(llvm::ConstantInt::get(i8, b));
      }
      llvm::Constant* lenC = llvm::ConstantInt::get(lenTy, bytes.size());
      llvm::Constant* dataC = llvm::ConstantArray::get(arrTy, dataElems);
      return llvm::ConstantStruct::get(st, {lenC, dataC});
    }
    case Kind::CString:
    case Kind::None:
    default:
      break;
  }
  return llvm::Constant::getNullValue(valTy);
}

static llvm::Value* cStringPtr(llvm::IRBuilder<>& B, llvm::GlobalVariable* G) {
  auto& C = B.getContext();
  auto* zero32 = llvm::ConstantInt::get(llvm::Type::getInt32Ty(C), 0);
  return B.CreateInBoundsGEP(G->getValueType(), G, {zero32, zero32});
}


// ---------- main lowering function ----------

std::unique_ptr<LLVMOut> lowerBIRtoLLVM(const bucle::bir::Module& BM,
                                        const BIRToLLVMOptions& opt) {
  auto out = std::make_unique<LLVMOut>();
  out->ctx = std::make_unique<llvm::LLVMContext>();
  llvm::LLVMContext& C = *out->ctx;
  out->mod = std::make_unique<llvm::Module>(BM.name.empty() ? "bucle-module" : BM.name, C);
  llvm::Module& M = *out->mod;

  // The layout used to *measure* a type. Op::SizeOf folds to a byte count while
  // this module is still being built, but the backend is the first to stamp a
  // layout onto the module, so every size query was answered from LLVM's default
  // — where i64 has 4-byte ABI alignment rather than the target's 8. That was
  // invisible for as long as every aggregate field was 8 bytes wide, because a
  // struct with no padding measures the same under both. BUCHAR/1-13 introduced
  // narrow fields and with them real padding: `record { int64; int8 }` measured
  // 12 and was memcpy'd 12 bytes into a 16-byte object, silently dropping the
  // trailing field.
  //
  // Deliberately NOT stamped onto the module here. Doing so also changes the
  // alignment LLVM attaches to every load and store it creates (`align 4` becomes
  // `align 8`), which is more accurate but rewrites the IR of every language —
  // a separate improvement with its own golden cost, not this phase's business.
  const llvm::DataLayout sizingDL(opt.dataLayout);

  // (1) Create all llvm::Function declarations
  std::unordered_map<const bucle::bir::Function*, llvm::Function*> FMap;
  for (auto& F : BM.funcs) {
    llvm::Type* FTyLL = lowerType(F.type, C);
    auto *FTy = llvm::dyn_cast<llvm::FunctionType>(FTyLL);
    if (!FTy)
      FTy = llvm::FunctionType::get(llvm::Type::getInt32Ty(C), /*isVarArg*/ false);

    // A defined function is internal unless another module can name it: a
    // unit's exports, and `main`. A program module has no exports, so every
    // function it defines but `main` is internal, and the optimizer may inline
    // one called once and delete the original (BUCLE/OPT-6, DG-OPT-6-A).
    const bool isExported =
        F.blocks.empty() ||               // external/runtime stubs always external
        (BM.isUnit && BM.exportedFunctions.count(F.name)) ||
        F.name == "main";
    auto linkage = isExported ? llvm::Function::ExternalLinkage
                              : llvm::Function::InternalLinkage;
    auto *LF = llvm::Function::Create(
        FTy, linkage,
        F.name.empty() ? "fn" : F.name, &M);

    // A declaration the language lowering marked side-effect-free. The three
    // attributes are what a middle-end pass needs before it may merge two calls
    // with equal arguments: memory(none) rules out any read or write (including
    // errno), willreturn rules out non-termination, and nounwind rules out an
    // exceptional edge. Without all three, LLVM keeps every call, which is why
    // annotation and pipeline are only useful together.
    if (F.isPure) {
      LF->setMemoryEffects(llvm::MemoryEffects::none());
      LF->setWillReturn();
      LF->setDoesNotThrow();
    }

    // What every caller guarantees about a pointer argument (DG-6-5-C).
    for (std::size_t i = 0; i < F.paramFacts.size() && i < LF->arg_size(); ++i)
      if (F.paramFacts[i].any() && LF->getArg(i)->getType()->isPointerTy())
        LF->addParamAttrs(static_cast<unsigned>(i),
                          pointerFactAttrs(C, F.paramFacts[i]));

    FMap[&F] = LF;
  }

  // (1.5) Create all llvm::GlobalVariable definitions/declarations.
  // Linkage follows the established P5 rule: InternalLinkage for
  // non-exported names in unit modules, ExternalLinkage for exported names
  // and (via the GlobalAddr stub path below) the importing side's externs.
  for (auto& G : BM.globals) {
    llvm::Type* valTy = lowerType(G.type, C);
    if (!valTy) valTy = llvm::Type::getInt64Ty(C);
    if (G.isExternalDecl) {
      // Reference to another module's definition: declaration only — no
      // initializer (an initializer would make this a definition and collide
      // with the owning module's at link time).
      new llvm::GlobalVariable(M, valTy, /*isConstant=*/false,
                               llvm::GlobalValue::ExternalLinkage,
                               /*Initializer=*/nullptr,
                               G.name.empty() ? "g" : G.name);
      continue;
    }
    llvm::Constant* init = lowerGlobalInit(G.init, valTy, C);
    const bool isExported = !BM.isUnit || BM.exportedGlobals.count(G.name);
    auto linkage = isExported ? llvm::GlobalValue::ExternalLinkage
                              : llvm::GlobalValue::InternalLinkage;
    new llvm::GlobalVariable(
        M, valTy, G.isConst, linkage, init, G.name.empty() ? "g" : G.name);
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
  // BUCHAR/1-101: an operand with no value is a producer defect, never a value
  // to guess. Every site below reads operands through valueOrNull, which counts
  // each miss; the module then fails rather than ship the `undef` the sites
  // substitute to keep building. Before this, a module global's address cached
  // in a branch and read after its merge compiled, exited 0, and printed an
  // address-sized integer.
  std::size_t missingOperands = 0;
  std::string firstMissingAt;
  for (auto& F : BM.funcs) {
    llvm::Function* LF = FMap[&F];
    const bucle::bir::BasicBlock* currentBB = nullptr;

    // Build a name → llvm::BasicBlock* map for branch-target resolution
    std::unordered_map<std::string, llvm::BasicBlock*> nameToLLVMBB;
    for (auto& BB : F.blocks) {
      nameToLLVMBB[BB.name] = BBMap[&BB];
    }

    std::unordered_map<bucle::bir::ValueId, llvm::Value*> VMap;
    auto putIfHasResult = [&](const bucle::bir::Instr& I, llvm::Value* V) {
      if (!I.hasResult) return;
      if (V && !V->getType()->isVoidTy()) VMap[I.id] = V;
    };
    auto valueOrNull = [&](bucle::bir::ValueId id) -> llvm::Value* {
      auto it = VMap.find(id);
      if (it != VMap.end()) return it->second;
      if (missingOperands++ == 0)
        firstMissingAt = "function '" + F.name + "', block '"
                         + (currentBB ? currentBB->name : std::string())
                         + "': operand %" + std::to_string(id);
      return nullptr;
    };

    // BUCLE/LOWER-4 (DG-LOWER-4-A): a BIR alloca is a slot in the function's
    // frame. One of constant size that a later block emits is created in the
    // entry block, as clang places every local: emitted where it stands inside
    // a loop, it took new stack on each iteration until the stack ran out.
    // Hoisted slots keep their BIR order ahead of the entry block's own code;
    // a counted alloca whose size is a run-time value stays in place.
    llvm::BasicBlock* entryLBB = F.blocks.empty() ? nullptr
                                                  : BBMap[&F.blocks.front()];
    llvm::AllocaInst* lastHoistedAlloca = nullptr;

    for (auto& BB : F.blocks) {
      llvm::IRBuilder<> B(BBMap[&BB]);
      const bool inEntryBlock = BBMap[&BB] == entryLBB;
      currentBB = &BB;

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

          case Op::ConstF64: {
            llvm::Type* ty = I.ty ? lowerType(I.ty, C) : llvm::Type::getDoubleTy(C);
            if (!ty->isFloatingPointTy()) ty = llvm::Type::getDoubleTy(C);
            auto* Cst = llvm::ConstantFP::get(ty, I.immF64);
            putIfHasResult(I, Cst);
            break;
          }

          case Op::ConstCString: {
            auto* G = getOrCreateCString(M, C, (".str.lit." + std::to_string(I.id)).c_str(), I.immStr.c_str());
            auto* Ptr = cStringPtr(B, G);
            putIfHasResult(I, Ptr);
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

            // Type harmonization: int/int, fp/fp, and Pascal int→real widening.
            llvm::Type* LT = L->getType();
            llvm::Type* RT = R->getType();
            if (LT != RT) {
              if (LT->isIntegerTy() && RT->isIntegerTy()) {
                R = B.CreateIntCast(R, LT, /*isSigned*/ true);
              } else if (LT->isFloatingPointTy() && RT->isFloatingPointTy()) {
                R = B.CreateFPCast(R, LT);
              } else if (LT->isFloatingPointTy() && RT->isIntegerTy()) {
                R = B.CreateSIToFP(R, LT);  // integer literal in real context
              } else if (LT->isIntegerTy() && RT->isFloatingPointTy()) {
                L  = B.CreateSIToFP(L, RT);  // integer literal in real context
                LT = RT; // arithmetic dispatch below uses LT; must reflect promoted type
              }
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

          case Op::FnAddr: {
            // Produce a pointer value for the address of a named function.
            // LLVM: Function* is-a Value*; use it directly as the pointer result.
            llvm::Function* F = M.getFunction(I.callee);
            if (!F) {
              // External reference whose definition arrives later in this module
              // or from another one (a runtime fragment's symbol, an imported
              // unit's subprogram); the linker resolves it. The signature comes
              // from I.ty->params[0] - I.ty is the BIR Ptr the builder's
              // `fn_addr(name, fnPtrTy)` requires, so its element is the
              // Function type - exactly as Op::GlobalAddr below takes its
              // pointee from the same slot.
              //
              // BUCLE/LOWER-1: this declared `void()` instead, discarding the
              // type it had just computed. A definer that later fills the body
              // read arguments off a function that had none and the compiler
              // segfaulted, so every caller had to declare the name itself
              // first. The signature was always here to be used.
              llvm::FunctionType* fnTy = nullptr;
              if (I.ty && !I.ty->params.empty())
                fnTy = llvm::dyn_cast<llvm::FunctionType>(
                    lowerType(I.ty->params[0], C));
              // A malformed FnAddr type is a lowering defect the BIR verifier
              // rejects by name. Reaching here anyway keeps the IR valid rather
              // than dereferencing nothing.
              if (!fnTy)
                fnTy = llvm::FunctionType::get(llvm::Type::getVoidTy(C),
                                               /*isVarArg*/false);
              F = llvm::Function::Create(
                  fnTy, llvm::Function::ExternalLinkage, I.callee, &M);
            }
            putIfHasResult(I, F);
            break;
          }

          case Op::GlobalAddr: {
            // Produce a pointer value for the address of a named global.
            // LLVM: GlobalVariable* is-a Value*; use it directly as the result.
            llvm::GlobalVariable* G = M.getNamedGlobal(I.callee);
            if (!G) {
              // External reference whose definition lives in another module
              // (e.g. an imported unit's exported `let`/`var`); the linker
              // resolves it. Pointee (value) type comes from I.ty.params[0]
              // — the BIR Ptr type's element type (I.ty is ptr-to-value-type).
              llvm::Type* valTy = (I.ty && !I.ty->params.empty())
                                  ? lowerType(I.ty->params[0], C)
                                  : llvm::Type::getInt64Ty(C);
              G = new llvm::GlobalVariable(
                  M, valTy, /*isConstant*/ false,
                  llvm::GlobalValue::ExternalLinkage, nullptr, I.callee);
            }
            putIfHasResult(I, G);
            break;
          }

          case Op::CallIndirect: {
            // Indirect call through a function pointer.
            // ops[0] = callee ptr; ops[1..] = arguments; I.ty = fn type.
            if (I.ops.empty() || !I.ty) break;
            llvm::Value* fnPtr = valueOrNull(I.ops[0]);
            if (!fnPtr) break;
            llvm::Type* llvmFnTy = lowerType(I.ty, C);
            auto* fnTy = llvm::dyn_cast<llvm::FunctionType>(llvmFnTy);
            if (!fnTy) break;
            std::vector<llvm::Value*> args;
            args.reserve(I.ops.size() - 1);
            for (size_t k = 1; k < I.ops.size(); ++k) {
              auto* V = valueOrNull(I.ops[k]);
              args.push_back(V ? V : llvm::UndefValue::get(llvm::Type::getInt64Ty(C)));
            }
            llvm::CallInst* CI = B.CreateCall(fnTy, fnPtr, args);
            attachCallFacts(CI, I.ptrFacts);
            if (!fnTy->getReturnType()->isVoidTy()) putIfHasResult(I, CI);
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
            // Facts at the call site rather than on the declaration: the
            // declaration is replaced when a runtime body is linked in, and a
            // call-site attribute survives that.
            attachCallFacts(CI, I.ptrFacts);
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

          case Op::Arg:
          case Op::Icmp:
          case Op::Fcmp:
          case Op::Load:
          case Op::Store:
          case Op::Alloca:
          case Op::GEP:
          case Op::GEPStruct:
          case Op::GEPArray:
          case Op::MemCopy:
          case Op::MemMove:
          case Op::MemSet:
          case Op::SizeOf:
          case Op::PtrNull:
          case Op::New:
          case Op::Dispose:
          case Op::ArcRetain:
          case Op::ArcRelease:
          case Op::Br: case Op::CondBr: case Op::Phi:
          case Op::Select: case Op::Cast:
            // Op::Arg — read the Nth llvm::Argument of the current function
            if (I.op == Op::Arg) {
              int idx = static_cast<int>(I.immI64);
              auto argIt = LF->arg_begin();
              std::advance(argIt, idx);
              if (argIt != LF->arg_end()) {
                putIfHasResult(I, &*argIt);
              }
              break;
            }

            // Op::Icmp — integer comparison
            if (I.op == Op::Icmp) {
              if (I.ops.size() < 2) break;
              llvm::Value* L = valueOrNull(I.ops[0]);
              llvm::Value* R = valueOrNull(I.ops[1]);
              if (!L || !R) break;
              if (L->getType() != R->getType()) {
                if (L->getType()->isIntegerTy() && R->getType()->isIntegerTy())
                  R = B.CreateIntCast(R, L->getType(), /*isSigned*/ true);
              }
              llvm::Value* V = nullptr;
              using P = bucle::bir::ICmpPred;
              switch (I.icmpPred) {
                case P::EQ:  V = B.CreateICmpEQ (L, R); break;
                case P::NE:  V = B.CreateICmpNE (L, R); break;
                case P::ULT: V = B.CreateICmpULT(L, R); break;
                case P::ULE: V = B.CreateICmpULE(L, R); break;
                case P::UGT: V = B.CreateICmpUGT(L, R); break;
                case P::UGE: V = B.CreateICmpUGE(L, R); break;
                case P::SLT: V = B.CreateICmpSLT(L, R); break;
                case P::SLE: V = B.CreateICmpSLE(L, R); break;
                case P::SGT: V = B.CreateICmpSGT(L, R); break;
                case P::SGE: V = B.CreateICmpSGE(L, R); break;
              }
              if (V) putIfHasResult(I, V);
              break;
            }

            // Op::Fcmp — floating-point comparison.
            //
            // Ordered everywhere except NE, which is UNORDERED not-equal.
            // BUCLE/RUNTIME-7 (7-J) settled that: `one` made `!=` and `==`
            // something other than negations of each other, because both
            // answered false for a NaN, and a language whose purpose is
            // numerical computing then had no idiomatic way to detect one -
            // t807 and t831 both work around it with a pair of ordered
            // comparisons and say so in their headers. `une` restores the
            // negation identity, makes `x != x` the NaN test, and is what C,
            // C++ and IEEE-754 mean by `!=`. It differs from `one` only when an
            // operand is a NaN; for every other value the two are the same
            // instruction, so the change reaches exactly the programs that were
            // getting the wrong answer.
            //
            // The ORDERING predicates stay ordered, which is the other half of
            // the same statement: `<` on a NaN must be false, not true, and an
            // unordered `<` would make sorting and convergence tests silently
            // admit one.
            //
            // The site is shared, so this is one rule for all three languages -
            // BUCHAR's `!=`, PASCALLI's and BUBAS's `<>`, and the `x != 0.0`
            // truth test each of them lowers a real condition through, where
            // unordered is also what C means by `if (x)`.
            if (I.op == Op::Fcmp) {
              if (I.ops.size() < 2) break;
              llvm::Value* L = valueOrNull(I.ops[0]);
              llvm::Value* R = valueOrNull(I.ops[1]);
              if (!L || !R) break;
              llvm::Value* V = nullptr;
              using P = bucle::bir::ICmpPred;
              switch (I.icmpPred) {
                case P::EQ:  V = B.CreateFCmpOEQ(L, R); break;
                case P::NE:  V = B.CreateFCmpUNE(L, R); break;
                case P::SLT: V = B.CreateFCmpOLT(L, R); break;
                case P::SLE: V = B.CreateFCmpOLE(L, R); break;
                case P::SGT: V = B.CreateFCmpOGT(L, R); break;
                case P::SGE: V = B.CreateFCmpOGE(L, R); break;
                default:     V = B.CreateFCmpOEQ(L, R); break;
              }
              if (V) putIfHasResult(I, V);
              break;
            }

            // Op::Br — unconditional branch
            if (I.op == Op::Br) {
              auto it = nameToLLVMBB.find(I.immStr);
              if (it != nameToLLVMBB.end()) B.CreateBr(it->second);
              break;
            }

            // Op::CondBr — conditional branch
            if (I.op == Op::CondBr) {
              if (I.ops.empty()) break;
              llvm::Value* cond = valueOrNull(I.ops[0]);
              if (!cond) break;
              if (!cond->getType()->isIntegerTy(1))
                cond = B.CreateICmpNE(cond, llvm::ConstantInt::get(cond->getType(), 0));
              auto itT = nameToLLVMBB.find(I.immStr);
              auto itF = nameToLLVMBB.find(I.callee);
              if (itT != nameToLLVMBB.end() && itF != nameToLLVMBB.end())
                B.CreateCondBr(cond, itT->second, itF->second);
              break;
            }

            if (I.op == Op::Alloca) {
              llvm::Type* elemTy = llvm::Type::getInt64Ty(C);
              if (I.ty && I.ty->kind == bucle::bir::TypeKind::Ptr && !I.ty->params.empty()) {
                elemTy = lowerType(I.ty->params[0], C);
              }
              // Count from runtime ValueId (alloca_array_hoisted path)
              llvm::Value* countV = (!I.ops.empty()) ? valueOrNull(I.ops[0]) : nullptr;
              // Count from embedded literal (alloca_array_const path — avoids forward refs)
              if (!countV && I.ops.empty() && I.immI64 > 1)
                countV = llvm::ConstantInt::getSigned(llvm::Type::getInt64Ty(C), I.immI64);
              if (!inEntryBlock && entryLBB && I.ops.empty()) {
                llvm::IRBuilder<> EB(C);
                if (lastHoistedAlloca)
                  EB.SetInsertPoint(lastHoistedAlloca->getNextNode());
                else
                  EB.SetInsertPoint(entryLBB, entryLBB->getFirstInsertionPt());
                lastHoistedAlloca = countV ? EB.CreateAlloca(elemTy, countV)
                                           : EB.CreateAlloca(elemTy);
                putIfHasResult(I, lastHoistedAlloca);
                break;
              }
              llvm::Value* V = countV ? B.CreateAlloca(elemTy, countV)
                                      : B.CreateAlloca(elemTy);
              putIfHasResult(I, V);
              break;
            }

            if (I.op == Op::GEPStruct) {
              if (I.ops.empty() || !I.ty) break;
              llvm::Value* Ptr = valueOrNull(I.ops[0]);
              if (!Ptr) break;
              // I.ty is the BIR struct type; field index is in immI64.
              llvm::Type* structTy = lowerType(I.ty, C);
              unsigned fieldIdx = static_cast<unsigned>(I.immI64);
              auto* zero32 = llvm::ConstantInt::get(llvm::Type::getInt32Ty(C), 0);
              auto* idx32  = llvm::ConstantInt::get(llvm::Type::getInt32Ty(C), fieldIdx);
              llvm::Value* V = B.CreateInBoundsGEP(structTy, Ptr, {zero32, idx32});
              putIfHasResult(I, V);
              break;
            }

            if (I.op == Op::GEPArray) {
              if (I.ops.size() < 2 || !I.sourceTy) break;
              llvm::Value* Ptr = valueOrNull(I.ops[0]);
              llvm::Value* Idx = valueOrNull(I.ops[1]);
              if (!Ptr || !Idx) break;
              llvm::Type* arrayTy = lowerType(I.sourceTy, C);
              if (!arrayTy->isArrayTy()) break;
              auto* zero32 = llvm::ConstantInt::get(llvm::Type::getInt32Ty(C), 0);
              llvm::Value* V = B.CreateInBoundsGEP(arrayTy, Ptr, {zero32, Idx});
              putIfHasResult(I, V);
              break;
            }

            if (I.op == Op::MemCopy || I.op == Op::MemMove
                || I.op == Op::MemSet) {
              if (I.ops.size() < 3) break;
              llvm::Value* Dst = valueOrNull(I.ops[0]);
              llvm::Value* Second = valueOrNull(I.ops[1]);
              llvm::Value* Size = valueOrNull(I.ops[2]);
              if (!Dst || !Second || !Size) break;

              if (I.op == Op::MemCopy) {
                B.CreateMemCpy(Dst, llvm::MaybeAlign(1), Second,
                               llvm::MaybeAlign(1), Size);
              } else if (I.op == Op::MemMove) {
                B.CreateMemMove(Dst, llvm::MaybeAlign(1), Second,
                                llvm::MaybeAlign(1), Size);
              } else {
                llvm::Type* i8Ty = llvm::Type::getInt8Ty(C);
                if (!Second->getType()->isIntegerTy()) break;
                if (Second->getType() != i8Ty)
                  Second = B.CreateIntCast(Second, i8Ty, false);
                B.CreateMemSet(Dst, Second, Size, llvm::MaybeAlign(1));
              }
              break;
            }

            if (I.op == Op::SizeOf) {
              if (!I.sourceTy) break;
              llvm::Type* queriedTy = lowerType(I.sourceTy, C);
              uint64_t sizeBytes =
                  sizingDL.getTypeAllocSize(queriedTy).getFixedValue();
              llvm::Value* V = llvm::ConstantInt::get(
                  llvm::Type::getInt64Ty(C), sizeBytes);
              putIfHasResult(I, V);
              break;
            }

            if (I.op == Op::PtrNull) {
              if (!I.ty) break;
              llvm::Type* ptrLLVMTy = lowerType(I.ty, C);
              if (!ptrLLVMTy->isPointerTy()) break;
              llvm::Value* V = llvm::ConstantPointerNull::get(
                  llvm::cast<llvm::PointerType>(ptrLLVMTy));
              putIfHasResult(I, V);
              break;
            }

            if (I.op == Op::New) {
              if (!I.ty) break;
              llvm::Type* pointeeTy = lowerType(I.ty, C);
              // Get-or-insert malloc: i64 -> ptr
              llvm::Function* mallocFn = M.getFunction("malloc");
              if (!mallocFn) {
                auto* mallocTy = llvm::FunctionType::get(
                    llvm::PointerType::get(C, 0),
                    {llvm::Type::getInt64Ty(C)}, /*isVarArg=*/false);
                mallocFn = llvm::Function::Create(
                    mallocTy, llvm::Function::ExternalLinkage, "malloc", &M);
              }
              uint64_t sizeBytes = sizingDL.getTypeAllocSize(pointeeTy).getFixedValue();
              llvm::Value* sizeVal = llvm::ConstantInt::get(llvm::Type::getInt64Ty(C), sizeBytes);
              llvm::Value* V = B.CreateCall(mallocFn, {sizeVal});
              putIfHasResult(I, V);
              break;
            }

            if (I.op == Op::Dispose) {
              if (I.ops.empty()) break;
              llvm::Value* ptrV = valueOrNull(I.ops[0]);
              if (!ptrV) break;
              // Get-or-insert free: ptr -> void
              llvm::Function* freeFn = M.getFunction("free");
              if (!freeFn) {
                auto* freeTy = llvm::FunctionType::get(
                    llvm::Type::getVoidTy(C),
                    {llvm::PointerType::get(C, 0)}, /*isVarArg=*/false);
                freeFn = llvm::Function::Create(
                    freeTy, llvm::Function::ExternalLinkage, "free", &M);
              }
              B.CreateCall(freeFn, {ptrV});
              break;
            }

            if (I.op == Op::ArcRetain) {
              if (I.ops.empty()) break;
              llvm::Value* ptrV = valueOrNull(I.ops[0]);
              if (!ptrV) break;
              auto* ptrTy = llvm::PointerType::get(C, 0);
              llvm::Function* retainFn = M.getFunction("bucle_arc_retain");
              if (!retainFn) {
                auto* fnTy = llvm::FunctionType::get(ptrTy, {ptrTy}, /*isVarArg=*/false);
                retainFn = llvm::Function::Create(
                    fnTy, llvm::Function::ExternalLinkage, "bucle_arc_retain", &M);
              }
              llvm::Value* V = B.CreateCall(retainFn, {ptrV});
              putIfHasResult(I, V);
              break;
            }

            if (I.op == Op::ArcRelease) {
              if (I.ops.empty()) break;
              llvm::Value* ptrV = valueOrNull(I.ops[0]);
              if (!ptrV) break;
              auto* ptrTy = llvm::PointerType::get(C, 0);
              llvm::Function* releaseFn = M.getFunction("bucle_arc_release");
              if (!releaseFn) {
                auto* fnTy = llvm::FunctionType::get(
                    llvm::Type::getVoidTy(C), {ptrTy}, /*isVarArg=*/false);
                releaseFn = llvm::Function::Create(
                    fnTy, llvm::Function::ExternalLinkage, "bucle_arc_release", &M);
              }
              B.CreateCall(releaseFn, {ptrV});
              break;
            }

            if (I.op == Op::Cast) {
              if (I.ops.empty()) break;
              llvm::Value* Src = valueOrNull(I.ops[0]);
              if (!Src) break;
              llvm::Type* dstTy = I.ty ? lowerType(I.ty, C) : llvm::Type::getInt64Ty(C);
              llvm::Value* V = nullptr;
              if (Src->getType()->isFloatingPointTy() && dstTy && dstTy->isIntegerTy())
                V = B.CreateFPToSI(Src, dstTy);
              else if (Src->getType()->isIntegerTy() && dstTy && dstTy->isFloatingPointTy())
                // BUCHAR/1-52: immI64 marks an unsigned source, as it does for
                // the integer extension below.
                V = I.immI64 != 0 ? B.CreateUIToFP(Src, dstTy)
                                  : B.CreateSIToFP(Src, dstTy);
              // BUCHAR/1-13: integer-to-integer used to fall through to the
              // identity below, which is what let an i64 value reach an i8 slot
              // unconverted. immI64 selects zero- over sign-extension when the
              // source type is unsigned; narrowing needs no such flag.
              else if (Src->getType()->isIntegerTy() && dstTy && dstTy->isIntegerTy()
                       && Src->getType() != dstTy)
                V = Src->getType()->getIntegerBitWidth() > dstTy->getIntegerBitWidth()
                        ? B.CreateTrunc(Src, dstTy)
                        : (I.immI64 != 0 ? B.CreateZExt(Src, dstTy)
                                         : B.CreateSExt(Src, dstTy));
              else
                V = Src;  // already the right type — identity
              if (V) putIfHasResult(I, V);
              break;
            }

            if (I.op == Op::GEP) {
              if (I.ops.size() < 2) break;
              llvm::Value* Ptr = valueOrNull(I.ops[0]);
              llvm::Value* Idx = valueOrNull(I.ops[1]);
              if (!Ptr || !Idx) break;
              llvm::Type* elemTy = llvm::Type::getInt64Ty(C);
              if (I.ty && I.ty->kind == bucle::bir::TypeKind::Ptr && !I.ty->params.empty())
                elemTy = lowerType(I.ty->params[0], C);
              llvm::Value* V = B.CreateInBoundsGEP(elemTy, Ptr, {Idx});
              putIfHasResult(I, V);
              break;
            }

            if (I.op == Op::Load) {
              if (I.ops.empty()) break;
              llvm::Value* Ptr = valueOrNull(I.ops[0]);
              if (!Ptr) break;
              llvm::Type* valTy = lowerType(I.ty, C);
              llvm::LoadInst* LI = B.CreateLoad(valTy, Ptr);
              tagTypedAccess(LI, valTy, I);
              attachLoadFacts(LI, I.ptrFacts);
              putIfHasResult(I, LI);
              break;
            }

            if (I.op == Op::Store) {
              if (I.ops.size() < 2) break;
              llvm::Value* Ptr = valueOrNull(I.ops[0]);
              llvm::Value* Val = valueOrNull(I.ops[1]);
              if (!Ptr || !Val) break;
              // Coerce Val to the slot's declared element type (Pascal int→real widening).
              if (I.ty) {
                llvm::Type* slotTy = lowerType(I.ty, C);
                if (slotTy && Val->getType() != slotTy) {
                  if (Val->getType()->isIntegerTy() && slotTy->isFloatingPointTy())
                    Val = B.CreateSIToFP(Val, slotTy);
                  else if (Val->getType()->isFloatingPointTy() && slotTy->isIntegerTy())
                    Val = B.CreateFPToSI(Val, slotTy);
                  // BUCHAR/1-13: a wider value reaching a narrower slot is the
                  // memory-safety defect this phase exists to close — an i64
                  // stored through a one-byte slot writes eight bytes. Producers
                  // truncate deliberately; this is the backstop that makes a
                  // missed producer site a wrong value rather than a smashed
                  // frame. The opposite direction is left alone: its correct
                  // extension depends on a signedness this instruction does not
                  // carry, and invariant W means values arrive 64-bit wide.
                  else if (Val->getType()->isIntegerTy() && slotTy->isIntegerTy()
                           && Val->getType()->getIntegerBitWidth()
                                  > slotTy->getIntegerBitWidth())
                    Val = B.CreateTrunc(Val, slotTy);
                }
              }
              llvm::StoreInst* SI = B.CreateStore(Val, Ptr);
              tagTypedAccess(SI, Val->getType(), I);
              break;
            }

            // not needed yet
            break;
        } // switch
      }   // for I
    }     // for BB
  }       // for F

  if (missingOperands != 0) {
    llvm::errs() << "BIR->LLVM: " << missingOperands
                 << " operand(s) have no value; the first is in "
                 << firstMissingAt << "\n";
    return nullptr;
  }

  // (4) verify
  llvm::verifyModule(M, &llvm::errs());
  return out;
}

} // namespace bucle::lowering
