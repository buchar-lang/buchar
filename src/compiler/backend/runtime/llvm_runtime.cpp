// =============================================
// File: src/compiler/backend/runtime/llvm_runtime.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/backend/runtime/llvm_runtime.hpp>
#include <bucle/compiler/backend/runtime/llvm_runtime_helpers.hpp>

#include <llvm/IR/Constants.h>
#include <llvm/IR/DerivedTypes.h>
#include <llvm/IR/Function.h>
#include <llvm/IR/GlobalVariable.h>
#include <llvm/IR/IRBuilder.h>
#include <llvm/IR/LLVMContext.h>
#include <llvm/IR/Module.h>
#include <llvm/IR/Type.h>

#include <functional>
#include <mutex>
#include <string>
#include <unordered_map>
#include <vector>

namespace bucle::runtime {
namespace {

// ---- Language runtime registry ----

using LangRuntimeMap = std::unordered_map<std::string, std::function<void(llvm::Module&)>>;
LangRuntimeMap& getLangRuntimeMap() {
  static LangRuntimeMap* m = new LangRuntimeMap();
  return *m;
}
std::mutex& getLangRuntimeMutex() {
  static std::mutex* mu = new std::mutex();
  return *mu;
}

// ---- Generic write helpers ----

static void defineWriteI64BodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("write_i64");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* printfF = getOrCreatePrintf(M, C);
  auto* fmtG = getOrCreateCString(M, C, ".fmt.i64", "%lld");
  B.CreateCall(printfF, {cStringPtr(B, fmtG), W->getArg(0)});
  B.CreateRetVoid();
}

static void defineWriteF64BodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("write_f64");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* printfF = getOrCreatePrintf(M, C);
  auto* fmtG = getOrCreateCString(M, C, ".fmt.f64", "%g");
  B.CreateCall(printfF, {cStringPtr(B, fmtG), W->getArg(0)});
  B.CreateRetVoid();
}

static void defineWriteBoolBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("write_bool");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* printfF = getOrCreatePrintf(M, C);
  auto* fmtG = getOrCreateCString(M, C, ".fmt.bool", "%s");
  auto* trueG = getOrCreateCString(M, C, ".str.true", "true");
  auto* falseG = getOrCreateCString(M, C, ".str.false", "false");
  llvm::Value* cond = W->getArg(0);
  llvm::Value* text = B.CreateSelect(cond, cStringPtr(B, trueG), cStringPtr(B, falseG));
  B.CreateCall(printfF, {cStringPtr(B, fmtG), text});
  B.CreateRetVoid();
}

static void defineWriteCharI64BodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("write_char_i64");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* printfF = getOrCreatePrintf(M, C);
  auto* fmtG = getOrCreateCString(M, C, ".fmt.char", "%c");
  llvm::Value* x32 = B.CreateTrunc(W->getArg(0), llvm::Type::getInt32Ty(C));
  B.CreateCall(printfF, {cStringPtr(B, fmtG), x32});
  B.CreateRetVoid();
}

static void defineWriteNewlineBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("write_newline");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* printfF = getOrCreatePrintf(M, C);
  auto* nlG = getOrCreateCString(M, C, ".str.nl", "\n");
  B.CreateCall(printfF, {cStringPtr(B, nlG)});
  B.CreateRetVoid();
}

// ---- Generic read helpers ----

static void defineReadLineBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("read_line");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* bufTy = llvm::ArrayType::get(i8Ty, 256);
  auto* bufG  = new llvm::GlobalVariable(
    M, bufTy, false, llvm::GlobalValue::PrivateLinkage,
    llvm::ConstantAggregateZero::get(bufTy), "_read_line_buf");
  bufG->setAlignment(llvm::MaybeAlign(1));
  // Use scanf instead of fgets to avoid the Windows CRT stdin symbol issue.
  // "%255[^\n]" reads up to 255 non-newline characters (newline not stored).
  // "%*c"       consumes the trailing newline without storing it.
  auto* scanfF = getOrCreateScanf(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* zero32 = llvm::ConstantInt::get(i32Ty, 0);
  llvm::Value* bufPtr = B.CreateInBoundsGEP(bufTy, bufG, {zero32, zero32});
  auto* rdFmtG   = getOrCreateCString(M, C, ".fmt.rd.str",  "%255[^\n]");
  auto* skipFmtG = getOrCreateCString(M, C, ".fmt.skip.nl", "%*c");
  B.CreateCall(scanfF, {cStringPtr(B, rdFmtG), bufPtr});
  B.CreateCall(scanfF, {cStringPtr(B, skipFmtG)});
  B.CreateRet(bufPtr);
}

static void defineReadI64BodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("read_i64");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* slot   = B.CreateAlloca(i64Ty, nullptr, "val");
  auto* fmtG   = getOrCreateCString(M, C, ".fmt.rd.i64", "%lld");
  auto* scanfF = getOrCreateScanf(M, C);
  B.CreateCall(scanfF, {cStringPtr(B, fmtG), slot});
  B.CreateRet(B.CreateLoad(i64Ty, slot));
}

static void defineReadF64BodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("read_f64");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* f64Ty = llvm::Type::getDoubleTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* slot   = B.CreateAlloca(f64Ty, nullptr, "val");
  auto* fmtG   = getOrCreateCString(M, C, ".fmt.rd.f64", "%lf");
  auto* scanfF = getOrCreateScanf(M, C);
  B.CreateCall(scanfF, {cStringPtr(B, fmtG), slot});
  B.CreateRet(B.CreateLoad(f64Ty, slot));
}

// ---- ARC runtime (B0) ----

// A process-wide ARC type registry shared across every separately-compiled
// module (the main program and each imported unit). The type id stored in an
// object's header is an index into this table, so it MUST denote the same
// descriptor no matter which module allocated the object and which releases it.
// A per-module `internal` table would give each module its own id space — an
// object allocated in unit A and released in the program would index the
// program's (possibly empty) table and dereference a wrong/null descriptor
// (segfault). LinkOnceODR + COMDAT makes the linker fold all modules' copies
// into a single instance with one shared id counter (register_type / alloc /
// release all reference it by symbol, so they operate on the merged table).
static void makeSharedRuntimeGlobal(llvm::Module& M, llvm::GlobalVariable* G) {
  G->setLinkage(llvm::GlobalValue::LinkOnceODRLinkage);
  // COFF requires a COMDAT for a linkonce_odr definition; harmless elsewhere.
  G->setComdat(M.getOrInsertComdat(G->getName()));
}

static llvm::GlobalVariable* getOrCreateArcRegistry(llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* G = M.getNamedGlobal("bucle_arc_registry")) return G;
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* arrTy = llvm::ArrayType::get(ptrTy, 64);
  auto* G = new llvm::GlobalVariable(M, arrTy, false,
                                     llvm::GlobalValue::LinkOnceODRLinkage,
                                     llvm::ConstantAggregateZero::get(arrTy),
                                     "bucle_arc_registry");
  makeSharedRuntimeGlobal(M, G);
  return G;
}

static llvm::GlobalVariable* getOrCreateArcCount(llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* G = M.getNamedGlobal("bucle_arc_count")) return G;
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  // Starts at 1: type_id 0 is reserved as "unregistered".
  auto* G = new llvm::GlobalVariable(M, i32Ty, false,
                                     llvm::GlobalValue::LinkOnceODRLinkage,
                                     llvm::ConstantInt::get(i32Ty, 1), "bucle_arc_count");
  makeSharedRuntimeGlobal(M, G);
  return G;
}

// bucle_arc_register_type(ptr desc) -> i32
static void defineBucleArcRegisterTypeBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bucle_arc_register_type");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* regG   = getOrCreateArcRegistry(M, C);
  auto* countG = getOrCreateArcCount(M, C);
  auto* arrTy  = llvm::ArrayType::get(ptrTy, 64);
  auto* zero32 = llvm::ConstantInt::get(i32Ty, 0);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* count  = B.CreateLoad(i32Ty, countG, "count");
  auto* idxI64 = B.CreateSExt(count, i64Ty, "idx");
  auto* slot   = B.CreateInBoundsGEP(arrTy, regG, {zero32, idxI64}, "slot");
  B.CreateStore(W->getArg(0), slot);
  B.CreateStore(B.CreateAdd(count, llvm::ConstantInt::get(i32Ty, 1)), countG);
  B.CreateRet(count);
}

// bucle_arc_alloc(i32 type_id) -> ptr
static void defineBucleArcAllocBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bucle_arc_alloc");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty   = llvm::Type::getInt8Ty(C);
  auto* i32Ty  = llvm::Type::getInt32Ty(C);
  auto* i64Ty  = llvm::Type::getInt64Ty(C);
  auto* ptrTy  = llvm::PointerType::get(i8Ty, 0);
  auto* hdrTy  = getBucleArcHeaderStructTy(C);
  auto* descTy = getBucleArcTypeDescStructTy(C);
  auto* regG   = getOrCreateArcRegistry(M, C);
  auto* arrTy  = llvm::ArrayType::get(ptrTy, 64);
  auto* mallocF = getOrCreateMalloc(M, C);
  auto* zero32  = llvm::ConstantInt::get(i32Ty, 0);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* type_id = W->getArg(0);
  auto* idxI64  = B.CreateSExt(type_id, i64Ty, "idx");
  auto* slot    = B.CreateInBoundsGEP(arrTy, regG, {zero32, idxI64}, "slot");
  auto* desc    = B.CreateLoad(ptrTy, slot, "desc");
  auto* szPtr   = B.CreateStructGEP(descTy, desc, 1, "szp");
  auto* pSize   = B.CreateLoad(i64Ty, szPtr, "psize");
  auto* total   = B.CreateAdd(llvm::ConstantInt::get(i64Ty, 16), pSize, "total");
  auto* hdr     = B.CreateCall(mallocF, {total}, "hdr");
  B.CreateStore(llvm::ConstantInt::get(i64Ty, 1), B.CreateStructGEP(hdrTy, hdr, 0));
  B.CreateStore(type_id,                           B.CreateStructGEP(hdrTy, hdr, 1));
  B.CreateStore(llvm::ConstantInt::get(i32Ty, 0), B.CreateStructGEP(hdrTy, hdr, 2));
  auto* payload = B.CreateGEP(i8Ty, hdr, {llvm::ConstantInt::get(i64Ty, 16)}, "payload");
  B.CreateRet(payload);
}

// bucle_arc_retain(ptr userPtr) -> ptr
static void defineBucleArcRetainBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bucle_arc_retain");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* hdrTy = getBucleArcHeaderStructTy(C);
  auto* null  = llvm::ConstantPointerNull::get(ptrTy);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry",     W);
  auto* doBB    = llvm::BasicBlock::Create(C, "do_retain", W);
  auto* exitBB  = llvm::BasicBlock::Create(C, "exit",      W);
  llvm::IRBuilder<> B(entryBB);
  auto* userPtr = W->getArg(0);
  B.CreateCondBr(B.CreateICmpEQ(userPtr, null), exitBB, doBB);
  B.SetInsertPoint(doBB);
  auto* hdr = B.CreateGEP(i8Ty, userPtr, {llvm::ConstantInt::get(i64Ty, -16)}, "hdr");
  auto* rcp = B.CreateStructGEP(hdrTy, hdr, 0, "rcp");
  auto* rc  = B.CreateLoad(i64Ty, rcp, "rc");
  B.CreateStore(B.CreateAdd(rc, llvm::ConstantInt::get(i64Ty, 1)), rcp);
  B.CreateBr(exitBB);
  B.SetInsertPoint(exitBB);
  B.CreateRet(userPtr);
}

// bucle_arc_release(ptr userPtr) -> void
static void defineBucleArcReleaseBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bucle_arc_release");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty   = llvm::Type::getInt8Ty(C);
  auto* i32Ty  = llvm::Type::getInt32Ty(C);
  auto* i64Ty  = llvm::Type::getInt64Ty(C);
  auto* ptrTy  = llvm::PointerType::get(i8Ty, 0);
  auto* voidTy = llvm::Type::getVoidTy(C);
  auto* hdrTy  = getBucleArcHeaderStructTy(C);
  auto* descTy = getBucleArcTypeDescStructTy(C);
  auto* regG   = getOrCreateArcRegistry(M, C);
  auto* arrTy  = llvm::ArrayType::get(ptrTy, 64);
  auto* freeF  = getOrCreateFree(M, C);
  auto* null   = llvm::ConstantPointerNull::get(ptrTy);
  auto* zero32 = llvm::ConstantInt::get(i32Ty, 0);
  auto* dtorFnTy = llvm::FunctionType::get(voidTy, {ptrTy}, false);
  auto* entryBB    = llvm::BasicBlock::Create(C, "entry",      W);
  auto* doRelBB    = llvm::BasicBlock::Create(C, "do_release",  W);
  auto* freeBB     = llvm::BasicBlock::Create(C, "do_free",     W);
  auto* callDtorBB = llvm::BasicBlock::Create(C, "call_dtor",   W);
  auto* skipDtorBB = llvm::BasicBlock::Create(C, "skip_dtor",   W);
  auto* exitBB     = llvm::BasicBlock::Create(C, "exit",        W);
  llvm::IRBuilder<> B(entryBB);
  auto* userPtr = W->getArg(0);
  B.CreateCondBr(B.CreateICmpEQ(userPtr, null), exitBB, doRelBB);
  B.SetInsertPoint(doRelBB);
  auto* hdr = B.CreateGEP(i8Ty, userPtr, {llvm::ConstantInt::get(i64Ty, -16)}, "hdr");
  auto* rcp = B.CreateStructGEP(hdrTy, hdr, 0, "rcp");
  auto* rc  = B.CreateLoad(i64Ty, rcp, "rc");
  auto* rc1 = B.CreateSub(rc, llvm::ConstantInt::get(i64Ty, 1), "rc1");
  B.CreateStore(rc1, rcp);
  B.CreateCondBr(B.CreateICmpEQ(rc1, llvm::ConstantInt::get(i64Ty, 0)), freeBB, exitBB);
  B.SetInsertPoint(freeBB);
  auto* tidp    = B.CreateStructGEP(hdrTy, hdr, 1, "tidp");
  auto* type_id = B.CreateLoad(i32Ty, tidp, "tid");
  auto* idxI64  = B.CreateSExt(type_id, i64Ty, "idx");
  auto* slot    = B.CreateInBoundsGEP(arrTy, regG, {zero32, idxI64}, "slot");
  auto* desc    = B.CreateLoad(ptrTy, slot, "desc");
  auto* dtorp   = B.CreateStructGEP(descTy, desc, 2, "dtorp");
  auto* dtor    = B.CreateLoad(ptrTy, dtorp, "dtor");
  B.CreateCondBr(B.CreateICmpEQ(dtor, null), skipDtorBB, callDtorBB);
  B.SetInsertPoint(callDtorBB);
  B.CreateCall(dtorFnTy, dtor, {userPtr});
  B.CreateBr(skipDtorBB);
  B.SetInsertPoint(skipDtorBB);
  B.CreateCall(freeF, {hdr});
  B.CreateBr(exitBB);
  B.SetInsertPoint(exitBB);
  B.CreateRetVoid();
}

static void defineBucleArcTypeIdBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bucle_arc_type_id");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* hdrTy = getBucleArcHeaderStructTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* hdr = B.CreateGEP(llvm::Type::getInt8Ty(C), W->getArg(0),
                           {llvm::ConstantInt::get(i64Ty, -16)}, "hdr");
  B.CreateRet(B.CreateLoad(i32Ty, B.CreateStructGEP(hdrTy, hdr, 1)));
}

static void defineBucleArcRefcountBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bucle_arc_refcount");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* hdrTy = getBucleArcHeaderStructTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* hdr = B.CreateGEP(llvm::Type::getInt8Ty(C), W->getArg(0),
                           {llvm::ConstantInt::get(i64Ty, -16)}, "hdr");
  B.CreateRet(B.CreateLoad(i64Ty, B.CreateStructGEP(hdrTy, hdr, 0)));
}

static void defineBucleArcTypeDescBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bucle_arc_type_desc");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* regG  = getOrCreateArcRegistry(M, C);
  auto* arrTy = llvm::ArrayType::get(ptrTy, 64);
  auto* zero32 = llvm::ConstantInt::get(i32Ty, 0);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* idxI64 = B.CreateSExt(W->getArg(0), i64Ty, "idx");
  auto* slot   = B.CreateInBoundsGEP(arrTy, regG, {zero32, idxI64}, "slot");
  B.CreateRet(B.CreateLoad(ptrTy, slot));
}

} // namespace

void registerLanguageRuntime(const std::string& langKey,
                             std::function<void(llvm::Module&)> materializer) {
  std::lock_guard<std::mutex> lock(getLangRuntimeMutex());
  getLangRuntimeMap()[langKey] = std::move(materializer);
}

void materializeBuiltinRuntime(llvm::Module& module) {
  // Generic write helpers — language-agnostic; used by any language.
  defineWriteI64BodyIfNeeded(module);
  defineWriteF64BodyIfNeeded(module);
  defineWriteBoolBodyIfNeeded(module);
  defineWriteCharI64BodyIfNeeded(module);
  defineWriteNewlineBodyIfNeeded(module);

  // Generic read helpers — language-agnostic.
  defineReadLineBodyIfNeeded(module);
  defineReadI64BodyIfNeeded(module);
  defineReadF64BodyIfNeeded(module);

  // Language-specific runtime materializers are registered explicitly by each
  // language composition adapter. Each callback fills bodies only for
  // functions that were already declared in this module, so it is a no-op for
  // modules that don't use that language's runtime.
  {
    std::lock_guard<std::mutex> lock(getLangRuntimeMutex());
    for (auto& [key, fn] : getLangRuntimeMap())
      fn(module);
  }

  // ARC runtime (B0): must run after ALL language callbacks so every ARC
  // function declaration made by language string alloc/init chains is visible.
  defineBucleArcRegisterTypeBodyIfNeeded(module);
  defineBucleArcAllocBodyIfNeeded(module);
  defineBucleArcRetainBodyIfNeeded(module);
  defineBucleArcReleaseBodyIfNeeded(module);
  defineBucleArcTypeIdBodyIfNeeded(module);
  defineBucleArcRefcountBodyIfNeeded(module);
  defineBucleArcTypeDescBodyIfNeeded(module);
}

} // namespace bucle::runtime
