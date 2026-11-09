// =============================================
// File: src/compiler/backend/runtime/llvm_runtime.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/backend/runtime/llvm_runtime.hpp>

#include <bucle/compiler/backend/runtime/llvm_runtime_helpers.hpp>
#include <bucle/compiler/backend/runtime/runtime_fragment.hpp>

#include <cstdint>
#include <set>

#include <llvm/IR/Constants.h>
#include <llvm/IR/DerivedTypes.h>
#include <llvm/IR/Function.h>
#include <llvm/IR/GlobalVariable.h>
#include <llvm/IR/IRBuilder.h>
#include <llvm/IR/Instructions.h>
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

// How many ARC types one program may register. Stated once here because
// BUCLE/RUNTIME-8 made it a checked bound rather than an assumption: every
// reader of the table now compares against it, so a change is one edit and not
// four literal 64s that must agree.
//
// It is a hard ceiling and deliberately not grown here: raising it is cheap in
// bytes and would hide the pressure BUCHAR/1-16, 1-17 and 1-18 are about to
// put on the table, which the sequencing note in docs/todo.md wants visible.
static constexpr unsigned kArcRegistryCapacity = 64;

// BUCLE/RUNTIME-8. The trap an ARC body reaches when a count cannot be honored
// - today only the registry's capacity. It calls the same fragment reporter the
// checked doors in bucle_rt_alloc.h call, so a program has one out-of-memory
// vocabulary rather than one per layer, and ends the block in `unreachable`:
// the reporter is _Noreturn, and saying so lets the optimizer treat the
// surviving edge as the only edge.
//
// The declaration this creates is what pulls bucle_oom_rt in, which is why
// materializeBuiltinRuntime links fragments once more after the ARC definers
// run.
static void emitArcExtentTrap(llvm::Module& M, llvm::IRBuilder<>& B,
                              const char* site, llvm::Value* count) {
  auto& C = M.getContext();
  auto* voidTy = llvm::Type::getVoidTy(C);
  auto* i64Ty  = llvm::Type::getInt64Ty(C);
  auto* ptrTy  = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* reportF = getOrCreateStrFn(M, C, "bucle_rt_extent_error", voidTy,
                                   {ptrTy, i64Ty});
  auto* textG = getOrCreateCString(M, C, ".bucle_arc_site", site);
  B.CreateCall(reportF, {cStringPtr(B, textG), count});
  B.CreateUnreachable();
}

static llvm::GlobalVariable* getOrCreateArcRegistry(llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* G = M.getNamedGlobal("bucle_arc_registry")) return G;
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* arrTy = llvm::ArrayType::get(ptrTy, kArcRegistryCapacity);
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
//
// BUCLE/RUNTIME-8: the registry holds kArcRegistryCapacity descriptors and
// nothing used to check the index. Registering one more wrote a pointer past
// the end of a global, which is corruption rather than a diagnosable failure -
// bucle_rt_workspace.h names this very global as the anti-pattern its own
// checked capacity was written against. Ten types are registered today, but
// BUCHAR/1-16 (variant), 1-17 (assoc) and 1-18's resource handles all draw on
// the same array, and an overflow they cause must say so.
static void defineBucleArcRegisterTypeBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bucle_arc_register_type");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* regG   = getOrCreateArcRegistry(M, C);
  auto* countG = getOrCreateArcCount(M, C);
  auto* arrTy  = llvm::ArrayType::get(ptrTy, kArcRegistryCapacity);
  auto* zero32 = llvm::ConstantInt::get(i32Ty, 0);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  auto* fullBB  = llvm::BasicBlock::Create(C, "registry_full", W);
  auto* okBB    = llvm::BasicBlock::Create(C, "register", W);
  llvm::IRBuilder<> B(entryBB);
  auto* count  = B.CreateLoad(i32Ty, countG, "count");
  B.CreateCondBr(
      B.CreateICmpUGE(count, llvm::ConstantInt::get(i32Ty,
                                                   kArcRegistryCapacity)),
      fullBB, okBB);

  B.SetInsertPoint(fullBB);
  emitArcExtentTrap(M, B, "ARC type registry", B.CreateSExt(count, i64Ty));

  B.SetInsertPoint(okBB);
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
  auto* countG = getOrCreateArcCount(M, C);
  auto* arrTy  = llvm::ArrayType::get(ptrTy, kArcRegistryCapacity);
  auto* mallocF = getOrCreateMalloc(M, C);
  auto* zero32  = llvm::ConstantInt::get(i32Ty, 0);
  auto* nullPtr = llvm::ConstantPointerNull::get(ptrTy);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  auto* lookupBB = llvm::BasicBlock::Create(C, "lookup", W);
  auto* allocBB = llvm::BasicBlock::Create(C, "alloc", W);
  auto* initBB = llvm::BasicBlock::Create(C, "init", W);
  auto* failBB = llvm::BasicBlock::Create(C, "fail", W);
  llvm::IRBuilder<> B(entryBB);
  auto* type_id = W->getArg(0);

  // The ABI has always promised a null result for an invalid id or a failed
  // allocation.  The original body dereferenced both blindly, which made a
  // persistent-resource constructor impossible to make failure-atomic: a
  // HARN-7 malloc failure crashed before the kernel could return its structured
  // ALLOCATION_FAILED status.  Validate the registry index before reading it.
  auto* count = B.CreateLoad(i32Ty, countG, "count");
  auto* idIsZero = B.CreateICmpEQ(type_id,
                                  llvm::ConstantInt::get(i32Ty, 0));
  auto* idPastEnd = B.CreateICmpUGE(type_id, count);
  B.CreateCondBr(B.CreateOr(idIsZero, idPastEnd), failBB, lookupBB);

  B.SetInsertPoint(lookupBB);
  auto* idxI64  = B.CreateSExt(type_id, i64Ty, "idx");
  auto* slot    = B.CreateInBoundsGEP(arrTy, regG, {zero32, idxI64}, "slot");
  auto* desc    = B.CreateLoad(ptrTy, slot, "desc");
  B.CreateCondBr(B.CreateICmpEQ(desc, nullPtr), failBB, allocBB);

  B.SetInsertPoint(allocBB);
  auto* szPtr   = B.CreateStructGEP(descTy, desc, 1, "szp");
  auto* pSize   = B.CreateLoad(i64Ty, szPtr, "psize");
  auto* total   = B.CreateAdd(llvm::ConstantInt::get(i64Ty, 16), pSize, "total");
  auto* hdr     = B.CreateCall(mallocF, {total}, "hdr");
  B.CreateCondBr(B.CreateICmpEQ(hdr, nullPtr), failBB, initBB);

  B.SetInsertPoint(initBB);
  B.CreateStore(llvm::ConstantInt::get(i64Ty, 1), B.CreateStructGEP(hdrTy, hdr, 0));
  B.CreateStore(type_id,                           B.CreateStructGEP(hdrTy, hdr, 1));
  B.CreateStore(llvm::ConstantInt::get(i32Ty, 0), B.CreateStructGEP(hdrTy, hdr, 2));
  auto* payload = B.CreateGEP(i8Ty, hdr, {llvm::ConstantInt::get(i64Ty, 16)}, "payload");
  B.CreateRet(payload);

  B.SetInsertPoint(failBB);
  B.CreateRet(nullPtr);
}

// bucle_arc_alloc_zeroed(i32 type_id, i64 payload_size) -> ptr
//
// BUCHAR/6-3: the same object as bucle_arc_alloc, but the caller states the
// payload size and the whole block is zero-filled. A type whose payload carries
// a variable-length tail - a dynarray's shape and initial element store - is
// then one allocation instead of a header plus side buffers, and its fragment
// never has to restate where the ARC header ends. The descriptor's payloadSize
// is not consulted: it describes the fixed part, and the caller sizes the tail.
//
// `calloc` by name for the reason bucle_rt_alloc.h gives its doors: the HEAPTRC
// redirect and fault injection see the allocation only while the call reads
// calloc, and a large block can come from pages nothing has to touch. A negative
// size, or one the 16-byte header would overflow, answers null like an invalid
// id - the arc_alloc contract - so the checked caller reports it.
//
// bucle_arc_alloc_sized(i32 type_id, i64 payload_size) -> ptr
//
// BUCLE/ARC-UPGRADE-1 (DG-ARC-UPGRADE-1-A): the same object again, uninitialized
// past the header. A heap string is one block - its payload and then its bytes -
// and the bytes are copied in by the constructor at once, so zero-filling them
// first would write every byte twice. `malloc` by name for the reason above.
// The flags word is stored explicitly, because nothing else clears it: HEAPTRC's
// over-release stamp lives in bit 31 and a fresh block must read live.
static void defineBucleArcAllocSizedBody(llvm::Module& M, const char* name,
                                         bool zeroed) {
  llvm::Function* W = M.getFunction(name);
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i32Ty   = llvm::Type::getInt32Ty(C);
  auto* i64Ty   = llvm::Type::getInt64Ty(C);
  auto* ptrTy   = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* hdrTy   = getBucleArcHeaderStructTy(C);
  auto* regG    = getOrCreateArcRegistry(M, C);
  auto* countG  = getOrCreateArcCount(M, C);
  auto* arrTy   = llvm::ArrayType::get(ptrTy, kArcRegistryCapacity);
  auto* zero32  = llvm::ConstantInt::get(i32Ty, 0);
  auto* nullPtr = llvm::ConstantPointerNull::get(ptrTy);
  auto* entryBB  = llvm::BasicBlock::Create(C, "entry", W);
  auto* lookupBB = llvm::BasicBlock::Create(C, "lookup", W);
  auto* allocBB  = llvm::BasicBlock::Create(C, "alloc", W);
  auto* initBB   = llvm::BasicBlock::Create(C, "init", W);
  auto* failBB   = llvm::BasicBlock::Create(C, "fail", W);
  llvm::IRBuilder<> B(entryBB);
  auto* type_id = W->getArg(0);
  auto* pSize   = W->getArg(1);

  auto* count = B.CreateLoad(i32Ty, countG, "count");
  auto* badId = B.CreateOr(
      B.CreateICmpEQ(type_id, zero32), B.CreateICmpUGE(type_id, count));
  auto* badSize = B.CreateICmpUGT(
      pSize, llvm::ConstantInt::get(i64Ty, INT64_MAX - 16));
  B.CreateCondBr(B.CreateOr(badId, badSize), failBB, lookupBB);

  B.SetInsertPoint(lookupBB);
  auto* idxI64 = B.CreateSExt(type_id, i64Ty, "idx");
  auto* slot   = B.CreateInBoundsGEP(arrTy, regG, {zero32, idxI64}, "slot");
  auto* desc   = B.CreateLoad(ptrTy, slot, "desc");
  B.CreateCondBr(B.CreateICmpEQ(desc, nullPtr), failBB, allocBB);

  B.SetInsertPoint(allocBB);
  auto* total = B.CreateAdd(llvm::ConstantInt::get(i64Ty, 16), pSize, "total");
  llvm::Value* hdr = nullptr;
  if (zeroed) {
    auto* callocF = getOrCreateStrFn(M, C, "calloc", ptrTy, {i64Ty, i64Ty});
    hdr = B.CreateCall(callocF, {llvm::ConstantInt::get(i64Ty, 1), total}, "hdr");
  } else {
    hdr = B.CreateCall(getOrCreateMalloc(M, C), {total}, "hdr");
  }
  B.CreateCondBr(B.CreateICmpEQ(hdr, nullPtr), failBB, initBB);

  B.SetInsertPoint(initBB);
  B.CreateStore(llvm::ConstantInt::get(i64Ty, 1), B.CreateStructGEP(hdrTy, hdr, 0));
  B.CreateStore(type_id,                           B.CreateStructGEP(hdrTy, hdr, 1));
  if (!zeroed) B.CreateStore(zero32, B.CreateStructGEP(hdrTy, hdr, 2));
  auto* payload = B.CreateGEP(llvm::Type::getInt8Ty(C), hdr,
                              {llvm::ConstantInt::get(i64Ty, 16)}, "payload");
  B.CreateRet(payload);

  B.SetInsertPoint(failBB);
  B.CreateRet(nullPtr);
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
  auto* arrTy  = llvm::ArrayType::get(ptrTy, kArcRegistryCapacity);
  auto* freeF  = getOrCreateFree(M, C);
  auto* null   = llvm::ConstantPointerNull::get(ptrTy);
  auto* zero32 = llvm::ConstantInt::get(i32Ty, 0);
  auto* dtorFnTy = llvm::FunctionType::get(voidTy, {ptrTy}, false);
  auto* entryBB    = llvm::BasicBlock::Create(C, "entry",      W);
  auto* doRelBB    = llvm::BasicBlock::Create(C, "do_release",  W);
  auto* freeBB     = llvm::BasicBlock::Create(C, "do_free",     W);
  auto* lookupBB   = llvm::BasicBlock::Create(C, "lookup_desc", W);
  auto* readDtorBB = llvm::BasicBlock::Create(C, "read_dtor",   W);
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
  // BUCLE/RUNTIME-8: the type id comes out of the object's own header, so a
  // wild pointer or a use-after-free supplies it. Unchecked, the load below
  // indexed past the registry and then dereferenced whatever it read. Bound it
  // and test the descriptor, exactly as bucle_arc_alloc has since BUCHAR/7-2B2.
  // A bad id skips the destructor rather than trapping: the block is being
  // freed either way, and turning a corrupted header into a diagnostic at
  // teardown would report the symptom at a site that did not cause it.
  auto* idOk = B.CreateAnd(
      B.CreateICmpNE(type_id, llvm::ConstantInt::get(i32Ty, 0)),
      B.CreateICmpULT(type_id,
                      llvm::ConstantInt::get(i32Ty, kArcRegistryCapacity)));
  B.CreateCondBr(idOk, lookupBB, skipDtorBB);

  B.SetInsertPoint(lookupBB);
  auto* idxI64  = B.CreateSExt(type_id, i64Ty, "idx");
  auto* slot    = B.CreateInBoundsGEP(arrTy, regG, {zero32, idxI64}, "slot");
  auto* desc    = B.CreateLoad(ptrTy, slot, "desc");
  B.CreateCondBr(B.CreateICmpEQ(desc, null), skipDtorBB, readDtorBB);

  B.SetInsertPoint(readDtorBB);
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

// BUCLE/RUNTIME-8: the three readers below take a pointer or an id the caller
// may not have checked, and each used to dereference it unconditionally -
// unlike retain and release, which have always had a null guard. Each now
// answers the zero value for an argument it cannot read, which is the answer
// the question actually has: an object that does not exist has no type and no
// references, and an id outside the registry names no descriptor.
static void defineBucleArcTypeIdBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bucle_arc_type_id");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* hdrTy = getBucleArcHeaderStructTy(C);
  auto* null  = llvm::ConstantPointerNull::get(ptrTy);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  auto* readBB  = llvm::BasicBlock::Create(C, "read",  W);
  auto* nullBB  = llvm::BasicBlock::Create(C, "none",  W);
  llvm::IRBuilder<> B(entryBB);
  B.CreateCondBr(B.CreateICmpEQ(W->getArg(0), null), nullBB, readBB);
  B.SetInsertPoint(readBB);
  auto* hdr = B.CreateGEP(i8Ty, W->getArg(0),
                           {llvm::ConstantInt::get(i64Ty, -16)}, "hdr");
  B.CreateRet(B.CreateLoad(i32Ty, B.CreateStructGEP(hdrTy, hdr, 1)));
  B.SetInsertPoint(nullBB);
  B.CreateRet(llvm::ConstantInt::get(i32Ty, 0));  // 0 is "unregistered"
}

static void defineBucleArcRefcountBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bucle_arc_refcount");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* hdrTy = getBucleArcHeaderStructTy(C);
  auto* null  = llvm::ConstantPointerNull::get(ptrTy);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  auto* readBB  = llvm::BasicBlock::Create(C, "read",  W);
  auto* nullBB  = llvm::BasicBlock::Create(C, "none",  W);
  llvm::IRBuilder<> B(entryBB);
  B.CreateCondBr(B.CreateICmpEQ(W->getArg(0), null), nullBB, readBB);
  B.SetInsertPoint(readBB);
  auto* hdr = B.CreateGEP(i8Ty, W->getArg(0),
                           {llvm::ConstantInt::get(i64Ty, -16)}, "hdr");
  B.CreateRet(B.CreateLoad(i64Ty, B.CreateStructGEP(hdrTy, hdr, 0)));
  B.SetInsertPoint(nullBB);
  B.CreateRet(llvm::ConstantInt::get(i64Ty, 0));
}

static void defineBucleArcTypeDescBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bucle_arc_type_desc");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* regG  = getOrCreateArcRegistry(M, C);
  auto* arrTy = llvm::ArrayType::get(ptrTy, kArcRegistryCapacity);
  auto* zero32 = llvm::ConstantInt::get(i32Ty, 0);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  auto* readBB  = llvm::BasicBlock::Create(C, "read",  W);
  auto* nullBB  = llvm::BasicBlock::Create(C, "none",  W);
  llvm::IRBuilder<> B(entryBB);
  auto* type_id = W->getArg(0);
  auto* idOk = B.CreateAnd(
      B.CreateICmpNE(type_id, llvm::ConstantInt::get(i32Ty, 0)),
      B.CreateICmpULT(type_id,
                      llvm::ConstantInt::get(i32Ty, kArcRegistryCapacity)));
  B.CreateCondBr(idOk, readBB, nullBB);
  B.SetInsertPoint(readBB);
  auto* idxI64 = B.CreateSExt(type_id, i64Ty, "idx");
  auto* slot   = B.CreateInBoundsGEP(arrTy, regG, {zero32, idxI64}, "slot");
  B.CreateRet(B.CreateLoad(ptrTy, slot));
  B.SetInsertPoint(nullBB);
  B.CreateRet(llvm::ConstantPointerNull::get(ptrTy));
}

// ---- HEAPTRC: heap-balance accounting (diagnostic regime only) ----
//
// A Free-Pascal-`Heaptrc`/`-gh` analogue. When the diagnostic regime is on,
// installHeapTracking() (below) redirects every call to the CRT allocators
// (`malloc`/`calloc`/`realloc`/`free`) to a thin `bucle_heaptrc_*` wrapper that
// maintains three process-wide counters, then emits a `bucle_heaptrc_report`
// call before `main` returns. This realises DG-HT.1 Option C ("thin
// indirection"): the wrappers are the single logical indirection, and because
// the redirect happens only inside installHeapTracking, the release regime
// (which never calls it) emits byte-identical IR to before the feature existed.

// The BUCLE/HARN-6 over-release counter, named once because three sites read
// it: the balance report below, the guard that bumps it, and the trace runtime's
// native equivalent.
static const char* const kHeaptrcOverReleaseCounter = "bucle_heaptrc_overrelease";

// A process-wide (linkonce_odr + COMDAT) i64 counter, shared across every
// separately-compiled/linked module exactly like `bucle_arc_count`, so
// cross-module allocations and frees accumulate into one balance.
static llvm::GlobalVariable* getOrCreateHeaptrcCounter(llvm::Module& M,
                                                       llvm::LLVMContext& C,
                                                       const char* name) {
  if (auto* G = M.getNamedGlobal(name)) return G;
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* G = new llvm::GlobalVariable(M, i64Ty, false,
                                     llvm::GlobalValue::LinkOnceODRLinkage,
                                     llvm::ConstantInt::get(i64Ty, 0), name);
  makeSharedRuntimeGlobal(M, G);
  return G;
}

// counter += delta (a signed i64 value).
static void heaptrcBump(llvm::IRBuilder<>& B, llvm::GlobalVariable* G,
                        llvm::Value* delta) {
  auto* i64Ty = llvm::Type::getInt64Ty(B.getContext());
  auto* cur = B.CreateLoad(i64Ty, G);
  B.CreateStore(B.CreateAdd(cur, delta), G);
}

// Give a wrapper the shared, COMDAT-folded linkage every module can define.
static llvm::Function* makeHeaptrcFn(llvm::Module& M, llvm::FunctionType* FT,
                                     const char* name) {
  auto* W = llvm::Function::Create(FT, llvm::GlobalValue::LinkOnceODRLinkage,
                                   name, &M);
  W->setComdat(M.getOrInsertComdat(W->getName()));
  return W;
}

// bucle_heaptrc_malloc(i64 size) -> ptr : live++/allocs++ on a non-null result.
static llvm::Function* defineHeaptrcMalloc(llvm::Module& M, llvm::Function* raw) {
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* W = makeHeaptrcFn(M, raw->getFunctionType(), "bucle_heaptrc_malloc");
  llvm::IRBuilder<> B(llvm::BasicBlock::Create(C, "entry", W));
  auto* res = B.CreateCall(raw, {W->getArg(0)});
  auto* inc = B.CreateZExt(
      B.CreateICmpNE(res, llvm::ConstantPointerNull::get(ptrTy)), i64Ty);
  heaptrcBump(B, getOrCreateHeaptrcCounter(M, C, "bucle_heaptrc_live"), inc);
  heaptrcBump(B, getOrCreateHeaptrcCounter(M, C, "bucle_heaptrc_allocs"), inc);
  B.CreateRet(res);
  return W;
}

// bucle_heaptrc_calloc(i64 count, i64 size) -> ptr : same accounting as malloc.
static llvm::Function* defineHeaptrcCalloc(llvm::Module& M, llvm::Function* raw) {
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* W = makeHeaptrcFn(M, raw->getFunctionType(), "bucle_heaptrc_calloc");
  llvm::IRBuilder<> B(llvm::BasicBlock::Create(C, "entry", W));
  auto* res = B.CreateCall(raw, {W->getArg(0), W->getArg(1)});
  auto* inc = B.CreateZExt(
      B.CreateICmpNE(res, llvm::ConstantPointerNull::get(ptrTy)), i64Ty);
  heaptrcBump(B, getOrCreateHeaptrcCounter(M, C, "bucle_heaptrc_live"), inc);
  heaptrcBump(B, getOrCreateHeaptrcCounter(M, C, "bucle_heaptrc_allocs"), inc);
  B.CreateRet(res);
  return W;
}

// bucle_heaptrc_free(ptr p) -> void : live--/frees++ when p is non-null.
static llvm::Function* defineHeaptrcFree(llvm::Module& M, llvm::Function* raw) {
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* W = makeHeaptrcFn(M, raw->getFunctionType(), "bucle_heaptrc_free");
  llvm::IRBuilder<> B(llvm::BasicBlock::Create(C, "entry", W));
  auto* p = W->getArg(0);
  auto* dec = B.CreateZExt(
      B.CreateICmpNE(p, llvm::ConstantPointerNull::get(ptrTy)), i64Ty);
  heaptrcBump(B, getOrCreateHeaptrcCounter(M, C, "bucle_heaptrc_live"),
              B.CreateNeg(dec));
  heaptrcBump(B, getOrCreateHeaptrcCounter(M, C, "bucle_heaptrc_frees"), dec);
  B.CreateCall(raw, {p});
  B.CreateRetVoid();
  return W;
}

// bucle_heaptrc_realloc(ptr p, i64 n) -> ptr : a logical block is born when
// p==null && n!=0, and dies when p!=null && n==0; every other resize is
// balance-neutral (the original malloc/free pairing already covers it).
static llvm::Function* defineHeaptrcRealloc(llvm::Module& M, llvm::Function* raw) {
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* W = makeHeaptrcFn(M, raw->getFunctionType(), "bucle_heaptrc_realloc");
  llvm::IRBuilder<> B(llvm::BasicBlock::Create(C, "entry", W));
  auto* p = W->getArg(0);
  auto* n = W->getArg(1);
  auto* wasNull = B.CreateICmpEQ(p, llvm::ConstantPointerNull::get(ptrTy));
  auto* nZero   = B.CreateICmpEQ(n, llvm::ConstantInt::get(i64Ty, 0));
  auto* born = B.CreateZExt(B.CreateAnd(wasNull, B.CreateNot(nZero)), i64Ty);
  auto* died = B.CreateZExt(B.CreateAnd(B.CreateNot(wasNull), nZero), i64Ty);
  auto* res = B.CreateCall(raw, {p, n});
  heaptrcBump(B, getOrCreateHeaptrcCounter(M, C, "bucle_heaptrc_live"),
              B.CreateSub(born, died));
  heaptrcBump(B, getOrCreateHeaptrcCounter(M, C, "bucle_heaptrc_allocs"), born);
  heaptrcBump(B, getOrCreateHeaptrcCounter(M, C, "bucle_heaptrc_frees"), died);
  B.CreateRet(res);
  return W;
}

// bucle_heaptrc_report() -> void : print the census and every finding to stdout
// at exit (portable, harness-observable).
//
// Two findings, not one. A leak is `live != 0`. An over-release is the
// BUCLE/HARN-6 counter below, which balance accounting cannot reach at all:
// releasing a block twice leaves allocs equal to frees. They are independent
// conditions, so each is tested and printed on its own rather than sharing a
// guard, and a program can report both.
//
// The census (BUCLE/HARN-10) is unconditional and carries its own prefix, and
// both halves of that are the point. A finding is a claim about the program; a
// census is what the program did, and a reader - or a harness - that cannot
// tell "balanced" from "never touched the heap" cannot tell a proof from a
// vacuum. `HEAPTRC-CENSUS:` is deliberately not a `HEAPTRC:` line, so the rule
// that every `HEAPTRC:` line is a finding survives intact and an unrecognised
// one still fails a case rather than passing quietly.
static llvm::Function* defineHeaptrcReport(llvm::Module& M) {
  auto& C = M.getContext();
  auto* i64Ty  = llvm::Type::getInt64Ty(C);
  auto* voidTy = llvm::Type::getVoidTy(C);
  auto* zero64 = llvm::ConstantInt::get(i64Ty, 0);
  auto* FT = llvm::FunctionType::get(voidTy, {}, false);
  auto* W = makeHeaptrcFn(M, FT, "bucle_heaptrc_report");
  auto* liveG   = getOrCreateHeaptrcCounter(M, C, "bucle_heaptrc_live");
  auto* allocsG = getOrCreateHeaptrcCounter(M, C, "bucle_heaptrc_allocs");
  auto* freesG  = getOrCreateHeaptrcCounter(M, C, "bucle_heaptrc_frees");
  auto* overG   = getOrCreateHeaptrcCounter(M, C, kHeaptrcOverReleaseCounter);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry",       W);
  auto* leakBB  = llvm::BasicBlock::Create(C, "report_leak", W);
  auto* afterBB = llvm::BasicBlock::Create(C, "after_leak",  W);
  auto* overBB  = llvm::BasicBlock::Create(C, "report_over", W);
  auto* exitBB  = llvm::BasicBlock::Create(C, "exit",        W);
  llvm::IRBuilder<> B(entryBB);
  auto* live   = B.CreateLoad(i64Ty, liveG,   "live");
  auto* allocs = B.CreateLoad(i64Ty, allocsG, "allocs");
  auto* frees  = B.CreateLoad(i64Ty, freesG,  "frees");
  auto* over   = B.CreateLoad(i64Ty, overG,   "overrelease");
  auto* printfF = getOrCreatePrintf(M, C);
  auto* censusFmtG = getOrCreateCString(
      M, C, ".fmt.heaptrc.census",
      "HEAPTRC-CENSUS: allocs=%lld frees=%lld live=%lld\n");
  B.CreateCall(printfF, {cStringPtr(B, censusFmtG), allocs, frees, live});
  B.CreateCondBr(B.CreateICmpNE(live, zero64), leakBB, afterBB);

  B.SetInsertPoint(leakBB);
  auto* leakFmtG = getOrCreateCString(
      M, C, ".fmt.heaptrc",
      "HEAPTRC: memory leak: %lld block(s) still allocated at exit "
      "(allocs=%lld, frees=%lld)\n");
  B.CreateCall(printfF, {cStringPtr(B, leakFmtG), live, allocs, frees});
  B.CreateBr(afterBB);

  B.SetInsertPoint(afterBB);
  B.CreateCondBr(B.CreateICmpNE(over, zero64), overBB, exitBB);

  B.SetInsertPoint(overBB);
  auto* overFmtG = getOrCreateCString(
      M, C, ".fmt.heaptrc.overrelease",
      "HEAPTRC: over-release: %lld release(s) of an ARC block that was "
      "already freed\n");
  B.CreateCall(printfF, {cStringPtr(B, overFmtG), over});
  B.CreateBr(exitBB);

  B.SetInsertPoint(exitBB);
  B.CreateRetVoid();
  return W;
}

// ---- HEAPTRC Tier B: trace-mode wrappers + function-name table --------------
//
// Trace mode delegates block bookkeeping to the native `bucle_heaptrc_rt` object
// (linked into the target program under --heaptrc-trace) via extern calls; the
// wrappers only forward. The compiler additionally emits a per-module table of
// its defined functions' {address, name} so the runtime can label captured
// return addresses with our own names — no OS symbolizer or debug info needed.

// Declare an extern `void f(i8*)` provided by the native runtime.
static llvm::Function* heaptrcExternPtrToVoid(llvm::Module& M, const char* name) {
  if (auto* F = M.getFunction(name)) return F;
  auto& C = M.getContext();
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* FT = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {ptrTy}, false);
  return llvm::Function::Create(FT, llvm::GlobalValue::ExternalLinkage, name, &M);
}

static llvm::Function* defineHeaptrcMallocTrace(llvm::Module& M, llvm::Function* raw) {
  auto& C = M.getContext();
  auto* W = makeHeaptrcFn(M, raw->getFunctionType(), "bucle_heaptrc_malloc");
  llvm::IRBuilder<> B(llvm::BasicBlock::Create(C, "entry", W));
  auto* res = B.CreateCall(raw, {W->getArg(0)});
  B.CreateCall(heaptrcExternPtrToVoid(M, "bucle_heaptrc_record"), {res});
  B.CreateRet(res);
  return W;
}

static llvm::Function* defineHeaptrcCallocTrace(llvm::Module& M, llvm::Function* raw) {
  auto& C = M.getContext();
  auto* W = makeHeaptrcFn(M, raw->getFunctionType(), "bucle_heaptrc_calloc");
  llvm::IRBuilder<> B(llvm::BasicBlock::Create(C, "entry", W));
  auto* res = B.CreateCall(raw, {W->getArg(0), W->getArg(1)});
  B.CreateCall(heaptrcExternPtrToVoid(M, "bucle_heaptrc_record"), {res});
  B.CreateRet(res);
  return W;
}

static llvm::Function* defineHeaptrcFreeTrace(llvm::Module& M, llvm::Function* raw) {
  auto& C = M.getContext();
  auto* W = makeHeaptrcFn(M, raw->getFunctionType(), "bucle_heaptrc_free");
  llvm::IRBuilder<> B(llvm::BasicBlock::Create(C, "entry", W));
  auto* p = W->getArg(0);
  B.CreateCall(heaptrcExternPtrToVoid(M, "bucle_heaptrc_forget"), {p});
  B.CreateCall(raw, {p});
  B.CreateRetVoid();
  return W;
}

static llvm::Function* defineHeaptrcReallocTrace(llvm::Module& M, llvm::Function* raw) {
  auto& C = M.getContext();
  auto* W = makeHeaptrcFn(M, raw->getFunctionType(), "bucle_heaptrc_realloc");
  llvm::IRBuilder<> B(llvm::BasicBlock::Create(C, "entry", W));
  auto* p = W->getArg(0);
  // realloc = forget(old) then record(new): covers move, in-place, malloc(NULL),
  // and free(size 0) uniformly (record/forget ignore null).
  B.CreateCall(heaptrcExternPtrToVoid(M, "bucle_heaptrc_forget"), {p});
  auto* res = B.CreateCall(raw, {p, W->getArg(1)});
  B.CreateCall(heaptrcExternPtrToVoid(M, "bucle_heaptrc_record"), {res});
  B.CreateRet(res);
  return W;
}

// ---- HEAPTRC: ARC over-release detection (BUCLE/HARN-6) --------------------
//
// Balance accounting cannot see an ownership bug, and this is why.
// `bucle_arc_release` frees a block when its refcount reaches zero; released a
// second time it reads and writes a header the program no longer owns - the
// refcount goes 0 -> -1 inside freed memory - and issues no second `free` at
// all. So allocs still equal frees, the CRT heap absorbs the stray write, and
// the program either finishes normally or faults somewhere unrelated much
// later. That is the class BUCHAR/DYNARRAYVALUEINIT-B3b-(2) survived in: no
// counter can see it, and neither can block identity at `free`, because `free`
// is never reached twice.
//
// The observation that can see it is identity kept alive across the free:
// leave the header readable and let it say whether the block is still owned.
// Under the diagnostic regime the releaser therefore stops returning the block
// to the CRT - `bucle_heaptrc_arc_retire` quarantines it and stamps the header
// dead - and every releasing call site goes through `bucle_heaptrc_arc_release`,
// which reads the stamp and counts an over-release instead of corrupting a dead
// header. Deterministic, portable, attributable to the release rather than to a
// later unrelated fault, and - because it is synthesized IR rather than a linked
// object - it holds under `bucle run` exactly as under an emitted executable.
//
// The cost is that a quarantined block is never reused, which is the point
// rather than a regrettable side effect: an address the CRT can hand out again
// is an address whose stamp means nothing. A diagnostic run holds every ARC
// block it ever allocated, bounded by the program, and that is one more reason
// the regime stays opt-in.
//
// Bit 31 of the header's reserved `flags` word carries the stamp. Bits 0 and 1
// stay reserved for the weak-ref and pinned uses `bucle_rt_arc.h` names;
// nothing outside this regime writes or reads bit 31, and `bucle_arc_alloc`
// zeroes the whole word, so a freshly allocated block always reads live.
static constexpr std::uint32_t kHeaptrcArcDead = 0x80000000u;

// Declare an extern `void f(void)` provided by the native trace runtime.
static llvm::Function* heaptrcExternVoid(llvm::Module& M, const char* name) {
  if (auto* F = M.getFunction(name)) return F;
  auto& C = M.getContext();
  auto* FT = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {}, false);
  return llvm::Function::Create(FT, llvm::GlobalValue::ExternalLinkage, name, &M);
}

// bucle_heaptrc_arc_retire(ptr hdr) -> void : the quarantine.
//
// Replaces the one `free(hdr)` the materialized `bucle_arc_release` body holds.
// The block is still accounted as freed - a correct program must keep reporting
// a clean balance - and is then kept rather than released, with its header
// stamped dead so a later release can be named instead of absorbed.
static llvm::Function* defineHeaptrcArcRetire(llvm::Module& M, bool trace) {
  auto& C = M.getContext();
  auto* i32Ty  = llvm::Type::getInt32Ty(C);
  auto* i64Ty  = llvm::Type::getInt64Ty(C);
  auto* ptrTy  = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* voidTy = llvm::Type::getVoidTy(C);
  auto* hdrTy  = getBucleArcHeaderStructTy(C);
  auto* FT = llvm::FunctionType::get(voidTy, {ptrTy}, false);
  auto* W = makeHeaptrcFn(M, FT, "bucle_heaptrc_arc_retire");
  llvm::IRBuilder<> B(llvm::BasicBlock::Create(C, "entry", W));
  auto* hdr = W->getArg(0);
  B.CreateStore(llvm::ConstantInt::get(i32Ty, kHeaptrcArcDead),
                B.CreateStructGEP(hdrTy, hdr, 2, "flagsp"));
  // Whatever the regime would have done on the way past `free`, minus the free.
  if (trace) {
    B.CreateCall(heaptrcExternPtrToVoid(M, "bucle_heaptrc_forget"), {hdr});
  } else {
    heaptrcBump(B, getOrCreateHeaptrcCounter(M, C, "bucle_heaptrc_live"),
                llvm::ConstantInt::get(i64Ty, -1));
    heaptrcBump(B, getOrCreateHeaptrcCounter(M, C, "bucle_heaptrc_frees"),
                llvm::ConstantInt::get(i64Ty, 1));
  }
  B.CreateRetVoid();
  return W;
}

// bucle_heaptrc_arc_release(ptr p) -> void : the guard.
//
// A stamped header means the program is giving up something it has already
// given up, so the release is counted and NOT performed - performing it is the
// corruption this exists to observe. A null pointer is a no-op, exactly as the
// releaser it fronts.
static llvm::Function* defineHeaptrcArcRelease(llvm::Module& M,
                                               llvm::Function* raw, bool trace) {
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* hdrTy = getBucleArcHeaderStructTy(C);
  auto* zero32 = llvm::ConstantInt::get(i32Ty, 0);
  auto* W = makeHeaptrcFn(M, raw->getFunctionType(), "bucle_heaptrc_arc_release");
  auto* entryBB = llvm::BasicBlock::Create(C, "entry",        W);
  auto* checkBB = llvm::BasicBlock::Create(C, "check",        W);
  auto* deadBB  = llvm::BasicBlock::Create(C, "over_release", W);
  auto* liveBB  = llvm::BasicBlock::Create(C, "do_release",   W);
  auto* exitBB  = llvm::BasicBlock::Create(C, "exit",         W);
  llvm::IRBuilder<> B(entryBB);
  auto* p = W->getArg(0);
  B.CreateCondBr(B.CreateICmpEQ(p, llvm::ConstantPointerNull::get(ptrTy)),
                 exitBB, checkBB);
  B.SetInsertPoint(checkBB);
  auto* hdr = B.CreateGEP(i8Ty, p, {llvm::ConstantInt::get(i64Ty, -16)}, "hdr");
  auto* flags = B.CreateLoad(i32Ty, B.CreateStructGEP(hdrTy, hdr, 2, "flagsp"),
                             "flags");
  auto* dead = B.CreateICmpNE(
      B.CreateAnd(flags, llvm::ConstantInt::get(i32Ty, kHeaptrcArcDead)), zero32);
  B.CreateCondBr(dead, deadBB, liveBB);
  B.SetInsertPoint(deadBB);
  if (trace)
    B.CreateCall(heaptrcExternVoid(M, "bucle_heaptrc_over_release"), {});
  else
    heaptrcBump(B, getOrCreateHeaptrcCounter(M, C, kHeaptrcOverReleaseCounter),
                llvm::ConstantInt::get(i64Ty, 1));
  B.CreateBr(exitBB);
  B.SetInsertPoint(liveBB);
  B.CreateCall(raw, {p});
  B.CreateBr(exitBB);
  B.SetInsertPoint(exitBB);
  B.CreateRetVoid();
  return W;
}

// Append `ctor` to llvm.global_ctors (priority 65535). Built by hand to avoid a
// TransformUtils dependency; preserves any pre-existing ctor list.
static void heaptrcAppendGlobalCtor(llvm::Module& M, llvm::Function* ctor) {
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* elemTy = llvm::StructType::get(C, {i32Ty, ptrTy, ptrTy});
  std::vector<llvm::Constant*> entries;
  if (auto* existing = M.getGlobalVariable("llvm.global_ctors")) {
    if (existing->hasInitializer())
      if (auto* arr = llvm::dyn_cast<llvm::ConstantArray>(existing->getInitializer()))
        for (unsigned i = 0; i < arr->getNumOperands(); ++i)
          entries.push_back(arr->getOperand(i));
    existing->eraseFromParent();
  }
  entries.push_back(llvm::ConstantStruct::get(
      elemTy, {llvm::ConstantInt::get(i32Ty, 65535), ctor,
               llvm::ConstantPointerNull::get(ptrTy)}));
  auto* arrTy = llvm::ArrayType::get(elemTy, entries.size());
  new llvm::GlobalVariable(M, arrTy, false, llvm::GlobalValue::AppendingLinkage,
                           llvm::ConstantArray::get(arrTy, entries),
                           "llvm.global_ctors");
}

// Emit this module's {function-address, name} table and a startup ctor that
// registers it with the native runtime, so leaked-block backtraces resolve to
// our own function names.
static void emitHeaptrcFunctionTable(llvm::Module& M) {
  auto& C = M.getContext();
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* voidTy = llvm::Type::getVoidTy(C);

  std::vector<llvm::Constant*> addrs, names;
  int idx = 0;
  for (auto& F : M) {
    if (F.isDeclaration()) continue;
    addrs.push_back(&F);                       // Function is a ptr constant
    std::string gname = ".heaptrc.fn." + std::to_string(idx++);
    names.push_back(getOrCreateCString(M, C, gname.c_str(), F.getName().str().c_str()));
  }
  if (addrs.empty()) return;

  auto* arrTy   = llvm::ArrayType::get(ptrTy, addrs.size());
  auto* addrsG  = new llvm::GlobalVariable(
      M, arrTy, true, llvm::GlobalValue::InternalLinkage,
      llvm::ConstantArray::get(arrTy, addrs), "bucle_heaptrc_fnaddrs");
  auto* namesG  = new llvm::GlobalVariable(
      M, arrTy, true, llvm::GlobalValue::InternalLinkage,
      llvm::ConstantArray::get(arrTy, names), "bucle_heaptrc_fnnames");

  auto* regFT = llvm::FunctionType::get(voidTy, {ptrTy, ptrTy, i64Ty}, false);
  llvm::Function* regF = M.getFunction("bucle_heaptrc_register_functions");
  if (!regF)
    regF = llvm::Function::Create(regFT, llvm::GlobalValue::ExternalLinkage,
                                  "bucle_heaptrc_register_functions", &M);

  auto* ctorFT = llvm::FunctionType::get(voidTy, {}, false);
  auto* ctorF = llvm::Function::Create(ctorFT, llvm::GlobalValue::InternalLinkage,
                                       "bucle_heaptrc_register_ctor", &M);
  llvm::IRBuilder<> B(llvm::BasicBlock::Create(C, "entry", ctorF));
  B.CreateCall(regF, {addrsG, namesG,
                      llvm::ConstantInt::get(i64Ty, (uint64_t)addrs.size())});
  B.CreateRetVoid();
  heaptrcAppendGlobalCtor(M, ctorF);
}

// ---- FAULTALLOC: allocation fault injection (diagnostic regime only) --------
//
// BUCLE/HARN-7. `RUNTIME-7C` and `7-E` added failure paths - the
// `ALLOCATION_FAILED` status, and the `bucle_rt_ws_abort` that makes a failed
// kernel atomic - which are argued from the code and never executed, because
// nothing in a test run can make an allocation fail.
//
// This reuses HEAPTRC's mechanism rather than inventing one. The redirect below
// is the same module pass keyed on the *called function's* name, so it reaches
// runtime-fragment bitcode for exactly the reason `bucle_rt_platform.h`
// documents: `bucle_rt_alloc` is always_inline, so a kernel's allocation call
// site still literally reads `malloc`. Nothing in the runtime, in a fragment,
// or in the ABI moves; the whole feature is a synthesized wrapper plus one
// synthesized counter.
//
// The contract is "fail the Nth allocation call, and only that one":
//
//   * It isolates a single failure point, which is what makes a 1..K sweep
//     meaningful - each N asks one question.
//   * Sticky failure would poison the reporting path too. A kernel that aborts
//     its workspace and traps through `buchar_linalg_status_error` still needs
//     to print, and `bucle_rt_ws_abort` still needs its frees to behave. Those
//     must run in an otherwise healthy process or the test observes a mess
//     rather than the failure path.
//   * The runtime's own failure handling is already sticky where it matters:
//     one NULL from `bucle_rt_ws_take` sets `ws->failed` and every later request
//     in that kernel returns NULL without allocating. Injecting once is enough
//     to exercise the whole abort path.
//
// `free` is deliberately not wrapped: it is not an allocation, and counting it
// would make N mean something the caller cannot predict.

// The shared allocation counter. LinkOnceODR + COMDAT exactly like the HEAPTRC
// counters, so separately-compiled modules - user code, units, and the
// program's own runtime module - count into one sequence rather than each
// keeping a private N.
static llvm::GlobalVariable* getOrCreateFaultAllocCounter(llvm::Module& M,
                                                          llvm::LLVMContext& C) {
  const char* name = "bucle_faultalloc_count";
  if (auto* G = M.getNamedGlobal(name)) return G;
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* G = new llvm::GlobalVariable(M, i64Ty, false,
                                     llvm::GlobalValue::LinkOnceODRLinkage,
                                     llvm::ConstantInt::get(i64Ty, 0), name);
  makeSharedRuntimeGlobal(M, G);
  return G;
}

// The selected failure point. The compiler-provided value preserves the
// standalone `--fault-alloc N` contract; `BUCLE_FAULT_ALLOC` can replace it at
// process startup so one instrumented executable can serve a complete sweep.
// LinkOnceODR + COMDAT makes every separately-compiled module observe the same
// selector, just as they observe one allocation counter above.
static llvm::GlobalVariable* getOrCreateFaultAllocTarget(llvm::Module& M,
                                                         llvm::LLVMContext& C,
                                                         std::int64_t failAt) {
  const char* name = "bucle_faultalloc_target";
  if (auto* G = M.getNamedGlobal(name)) return G;
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* G = new llvm::GlobalVariable(
      M, i64Ty, false, llvm::GlobalValue::LinkOnceODRLinkage,
      llvm::ConstantInt::get(i64Ty, failAt), name);
  makeSharedRuntimeGlobal(M, G);
  return G;
}

// Read the run-time selector once, before user code can allocate. An absent
// environment override leaves the compiler-provided default intact, which is
// what keeps `bucle run --fault-alloc N` and manually emitted binaries working
// as before.
static llvm::Function* defineFaultAllocInitializer(llvm::Module& M,
                                                   std::int64_t failAt) {
  auto& C = M.getContext();
  auto* i8PtrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* FT = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {}, false);
  auto* W = makeHeaptrcFn(M, FT, "bucle_faultalloc_init");
  auto* target = getOrCreateFaultAllocTarget(M, C, failAt);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  auto* parseBB = llvm::BasicBlock::Create(C, "parse", W);
  auto* doneBB = llvm::BasicBlock::Create(C, "done", W);
  llvm::IRBuilder<> B(entryBB);
  auto* getenvF = getOrCreateStrFn(M, C, "getenv", i8PtrTy, {i8PtrTy});
  auto* value = B.CreateCall(
      getenvF,
      {cStringPtr(B, getOrCreateCString(M, C, ".str.faultalloc.env",
                                        "BUCLE_FAULT_ALLOC"))},
      "selector");
  B.CreateCondBr(B.CreateICmpNE(
                     value, llvm::ConstantPointerNull::get(i8PtrTy)),
                 parseBB, doneBB);
  B.SetInsertPoint(parseBB);
  auto* strtollF = getOrCreateStrFn(M, C, "strtoll", i64Ty,
                                    {i8PtrTy, i8PtrTy, i32Ty});
  auto* parsed = B.CreateCall(
      strtollF,
      {value, llvm::ConstantPointerNull::get(i8PtrTy), B.getInt32(10)},
      "selected");
  B.CreateStore(parsed, target);
  B.CreateBr(doneBB);
  B.SetInsertPoint(doneBB);
  B.CreateRetVoid();
  return W;
}

// Emit the shared prologue of every wrapper: bump the counter and branch on
// whether this call is the injected one. Leaves the builder positioned in the
// "serve it normally" block and returns the block that must return NULL.
//
static llvm::BasicBlock* faultAllocPrologue(llvm::Module& M, llvm::Function* W,
                                            llvm::GlobalVariable* target,
                                            llvm::IRBuilder<>& B) {
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* G = getOrCreateFaultAllocCounter(M, C);
  auto* n = B.CreateAdd(B.CreateLoad(i64Ty, G),
                        llvm::ConstantInt::get(i64Ty, 1), "seq");
  B.CreateStore(n, G);
  auto* failBB  = llvm::BasicBlock::Create(C, "inject", W);
  auto* serveBB = llvm::BasicBlock::Create(C, "serve",  W);
  B.CreateCondBr(B.CreateICmpEQ(n, B.CreateLoad(i64Ty, target, "target")),
                 failBB, serveBB);
  B.SetInsertPoint(serveBB);
  return failBB;
}

// Build `bucle_faultalloc_<crt>`: the Nth call returns NULL without reaching the
// CRT at all; every other call forwards its arguments unchanged.
static llvm::Function* defineFaultAllocWrapper(llvm::Module& M, llvm::Function* raw,
                                               const char* name,
                                               llvm::GlobalVariable* target) {
  auto& C = M.getContext();
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* W = makeHeaptrcFn(M, raw->getFunctionType(), name);
  llvm::IRBuilder<> B(llvm::BasicBlock::Create(C, "entry", W));
  auto* failBB = faultAllocPrologue(M, W, target, B);
  std::vector<llvm::Value*> args;
  for (auto& arg : W->args()) args.push_back(&arg);
  B.CreateRet(B.CreateCall(raw, args));
  B.SetInsertPoint(failBB);
  B.CreateRet(llvm::ConstantPointerNull::get(ptrTy));
  return W;
}

// bucle_faultalloc_report() -> void : state what the run actually did, so a
// sweep can tell "the fault fired and was handled" from "N was past the end of
// the program's allocations" - which is how a sweep knows it is finished.
//
// Emitted before every `return` in `main`, so a program that traps instead of
// returning prints nothing here. That is not a gap: the trap path is observed
// through its own diagnostic and exit code, and this line exists for the runs
// that survive.
static llvm::Function* defineFaultAllocReport(llvm::Module& M,
                                              llvm::GlobalVariable* target) {
  auto& C = M.getContext();
  auto* i64Ty  = llvm::Type::getInt64Ty(C);
  auto* FT = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {}, false);
  auto* W = makeHeaptrcFn(M, FT, "bucle_faultalloc_report");
  auto* G = getOrCreateFaultAllocCounter(M, C);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  auto* firedBB = llvm::BasicBlock::Create(C, "fired", W);
  auto* cleanBB = llvm::BasicBlock::Create(C, "clean", W);
  llvm::IRBuilder<> B(entryBB);
  auto* total = B.CreateLoad(i64Ty, G, "total");
  auto* printfF = getOrCreatePrintf(M, C);
  // Fired iff the program got as far as its Nth allocation. The counter is
  // monotonic, so `total >= N` is exactly that question, and N < 1 (the
  // count-only regime) can never satisfy it.
  auto* at = B.CreateLoad(i64Ty, target, "target");
  B.CreateCondBr(B.CreateAnd(B.CreateICmpSGE(total, at),
                             B.CreateICmpSGE(at, B.getInt64(1))),
                 firedBB, cleanBB);
  B.SetInsertPoint(firedBB);
  B.CreateCall(printfF, {cStringPtr(B, getOrCreateCString(
                             M, C, ".fmt.faultalloc.fired",
                             "FAULTALLOC: %lld allocation(s), failed #%lld\n")),
                         total, at});
  B.CreateRetVoid();
  B.SetInsertPoint(cleanBB);
  B.CreateCall(printfF, {cStringPtr(B, getOrCreateCString(
                             M, C, ".fmt.faultalloc.clean",
                             "FAULTALLOC: %lld allocation(s), no failure injected\n")),
                         total});
  B.CreateRetVoid();
  return W;
}

// ---- The program allocator (BUCLE/ARC-UPGRADE-1, DG-ARC-UPGRADE-1-B) --------
//
// A program's blocks come from bucle_pool_rt.c, a size-class allocator in its
// runtime module, rather than from the C runtime heap, whose two calls were 55%
// of knucleotide's samples. Nothing that allocates was rewritten to say so. The
// runtime, the ARC definers and core lowering keep spelling the four C names,
// for the reason bucle_rt_platform.h gives: the two diagnostic regimes are
// module passes keyed on those names. bindProgramAllocator then renames what is
// left of them, after both regimes have run, so their wrappers are bound too
// and the chain reads heaptrc -> faultalloc -> pool -> CRT. Each regime still
// sees every logical allocation, and what it sees is served by the allocator a
// program ships with rather than by one that stood aside for the diagnosis.
//
// The four pool functions are the only bodies left calling the C names after
// the bind - for chunks and for blocks above the largest class - so all three
// passes skip them. A block cannot cross from one allocator to the other: every
// module of the program is bound, and no runtime frees memory the C runtime
// allocated for it. BUCLE/RUNTIME-16 makes both halves of that fail loudly: the
// bind refuses a module it leaves holding a C name, and the allocator stamps its
// blocks and stops a program that frees one without the stamp.
struct ProgramAllocatorEntry {
  const char* crt;
  const char* pool;
};

constexpr ProgramAllocatorEntry kProgramAllocator[] = {
    {"malloc",  "bucle_pool_malloc"},
    {"calloc",  "bucle_pool_calloc"},
    {"realloc", "bucle_pool_realloc"},
    {"free",    "bucle_pool_free"},
};

bool isProgramAllocatorFunction(const llvm::Function& F) {
  if (!F.hasName()) return false;
  const llvm::StringRef name = F.getName();
  for (const ProgramAllocatorEntry& entry : kProgramAllocator)
    if (name == entry.pool) return true;
  return false;
}

// The pool function standing for `entry`, declared with the C function's own
// type and with what LLVM knows of that function stated as attributes: the
// optimizer recognises `malloc` by name, and a renamed call would otherwise lose
// its `noalias` result and stop being an allocation the optimizer may delete.
// The family keeps the two apart - a pool block is never `free`d by the CRT.
llvm::Function* getOrDeclareProgramAllocator(llvm::Module& M,
                                             const ProgramAllocatorEntry& entry) {
  auto& C = M.getContext();
  auto* i64Ty  = llvm::Type::getInt64Ty(C);
  auto* ptrTy  = llvm::PointerType::get(C, 0);
  auto* voidTy = llvm::Type::getVoidTy(C);

  const llvm::StringRef crt = entry.crt;
  llvm::FunctionType* FT = nullptr;
  llvm::AllocFnKind kind = llvm::AllocFnKind::Unknown;
  if (crt == "malloc") {
    FT = llvm::FunctionType::get(ptrTy, {i64Ty}, false);
    kind = llvm::AllocFnKind::Alloc | llvm::AllocFnKind::Uninitialized;
  } else if (crt == "calloc") {
    FT = llvm::FunctionType::get(ptrTy, {i64Ty, i64Ty}, false);
    kind = llvm::AllocFnKind::Alloc | llvm::AllocFnKind::Zeroed;
  } else if (crt == "realloc") {
    FT = llvm::FunctionType::get(ptrTy, {ptrTy, i64Ty}, false);
    kind = llvm::AllocFnKind::Realloc;
  } else {
    FT = llvm::FunctionType::get(voidTy, {ptrTy}, false);
    kind = llvm::AllocFnKind::Free;
  }

  llvm::Function* F = M.getFunction(entry.pool);
  if (!F)
    F = llvm::Function::Create(FT, llvm::GlobalValue::ExternalLinkage,
                               entry.pool, &M);

  F->addFnAttr(llvm::Attribute::getWithAllocKind(C, kind));
  F->addFnAttr("alloc-family", "bucle_pool");
  if (crt == "malloc") {
    F->addRetAttr(llvm::Attribute::NoAlias);
    F->addFnAttr(llvm::Attribute::getWithAllocSizeArgs(C, 0, std::nullopt));
  } else if (crt == "calloc") {
    F->addRetAttr(llvm::Attribute::NoAlias);
    F->addFnAttr(llvm::Attribute::getWithAllocSizeArgs(C, 0, 1u));
  } else if (crt == "realloc") {
    F->addRetAttr(llvm::Attribute::NoAlias);
    F->addFnAttr(llvm::Attribute::getWithAllocSizeArgs(C, 1, std::nullopt));
    F->addParamAttr(0, llvm::Attribute::AllocatedPointer);
  } else {
    F->addParamAttr(0, llvm::Attribute::AllocatedPointer);
  }
  return F;
}

// Declare the pool functions a module will be bound to, so that the fragment
// link which follows brings the allocator in. Asked of the C names a module
// holds after every materializer has run, which is the only complete answer:
// the ARC definers add `malloc` and `free` after both earlier fragment links.
bool declareProgramAllocator(llvm::Module& M) {
  bool any = false;
  for (const ProgramAllocatorEntry& entry : kProgramAllocator) {
    if (!M.getFunction(entry.crt)) continue;
    any = true;
  }
  if (!any) return false;
  // All four, whichever C name was present: the pool's own bodies call each
  // other, and a bound module may reach any of them through its wrappers.
  for (const ProgramAllocatorEntry& entry : kProgramAllocator)
    getOrDeclareProgramAllocator(M, entry);
  return true;
}

// What LLVM states of the C function it stands for, minus what only a
// declaration may say. A program or unit module declares the allocator, and
// there its calls touch nothing the module can reach - which is what lets the
// optimizer carry a value across an allocation, as it does across `malloc`.
// The definition is never told so: its body writes the allocator's own
// globals, and a body that touches memory its effects rule out is undefined.
void markProgramAllocatorDeclaration(llvm::Function& F, llvm::StringRef crt) {
  if (!F.isDeclaration()) return;
  F.addFnAttr(llvm::Attribute::NoUnwind);
  F.addFnAttr(llvm::Attribute::WillReturn);
  F.addFnAttr(llvm::Attribute::MustProgress);
  if (crt == "malloc" || crt == "calloc") {
    F.addFnAttr(llvm::Attribute::NoFree);
    F.setMemoryEffects(llvm::MemoryEffects::inaccessibleMemOnly());
  } else {
    F.setMemoryEffects(llvm::MemoryEffects::inaccessibleOrArgMemOnly());
  }
}

// BUCLE/RUNTIME-16: what the bind leaves of the C names, stated independently
// of how the rename chose its uses, so a change to that choice cannot hide a
// survivor. A survivor is a definition or any global of a C name, or a use of
// a declared one by anything but an instruction inside the allocator's own
// four bodies. Returns the first, described for a diagnostic, or "".
std::string describeUnboundAllocatorReference(const llvm::Module& M) {
  for (const ProgramAllocatorEntry& entry : kProgramAllocator) {
    const llvm::GlobalValue* raw = M.getNamedValue(entry.crt);
    if (!raw) continue;
    const std::string name = std::string("'") + entry.crt + "'";
    if (!llvm::isa<llvm::Function>(raw) || !raw->isDeclaration())
      return "defines " + name;
    for (const llvm::Use& use : raw->uses()) {
      const auto* inst = llvm::dyn_cast<llvm::Instruction>(use.getUser());
      if (inst && isProgramAllocatorFunction(*inst->getFunction())) continue;
      if (inst)
        return "calls " + name + " in '" +
               inst->getFunction()->getName().str() + "'";
      return "takes the address of " + name;
    }
  }
  return {};
}

} // namespace

bool bindProgramAllocator(llvm::Module& module, std::string& unbound) {
  for (const ProgramAllocatorEntry& entry : kProgramAllocator) {
    llvm::Function* raw = module.getFunction(entry.crt);
    if (!raw) continue;
    llvm::Function* pool = getOrDeclareProgramAllocator(module, entry);
    markProgramAllocatorDeclaration(*pool, entry.crt);
    raw->replaceUsesWithIf(pool, [](llvm::Use& use) {
      auto* inst = llvm::dyn_cast<llvm::Instruction>(use.getUser());
      return !(inst && isProgramAllocatorFunction(*inst->getFunction()));
    });
    if (raw->isDeclaration() && raw->use_empty()) raw->eraseFromParent();
  }
  unbound = describeUnboundAllocatorReference(module);
  return unbound.empty();
}

void registerLanguageRuntime(const std::string& langKey,
                             std::function<void(llvm::Module&)> materializer) {
  std::lock_guard<std::mutex> lock(getLangRuntimeMutex());
  getLangRuntimeMap()[langKey] = std::move(materializer);
}

void materializeBuiltinRuntime(llvm::Module& module) {
  // What this module asked the runtime for, before anything answered. Used at
  // the end to tell an adapter the program actually calls from one that only a
  // fragment-to-fragment reference kept external.
  std::set<std::string> preDeclared;
  for (const llvm::Function& fn : module)
    if (fn.isDeclaration() && fn.hasName()) preDeclared.insert(fn.getName().str());

  // BUCLE/RUNTIME-2: a runtime fragment answers a declared-and-empty function
  // exactly as an IRBuilder definer does, so the two are interchangeable to the
  // module that needs the symbol. Fragments are linked first, which also means
  // a definer whose symbol a fragment has taken over becomes a no-op by its own
  // `if (!F || !F->empty()) return;` guard — that is how a domain migrates one
  // symbol at a time without a flag.
  linkRequiredRuntimeFragments(module);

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

  // A language materializer may itself declare a symbol a fragment provides -
  // the same declarer-before-definer shape the IRBuilder materializers already
  // handle among themselves. The second pass costs nothing once the first has
  // satisfied a fragment, because a fragment with no empty declaration left to
  // fill is skipped without being parsed.
  linkRequiredRuntimeFragments(module);

  // ARC runtime (B0): must run after ALL language callbacks so every ARC
  // function declaration made by language string alloc/init chains is visible.
  defineBucleArcRegisterTypeBodyIfNeeded(module);
  defineBucleArcAllocBodyIfNeeded(module);
  defineBucleArcAllocSizedBody(module, "bucle_arc_alloc_zeroed", /*zeroed=*/true);
  defineBucleArcAllocSizedBody(module, "bucle_arc_alloc_sized",  /*zeroed=*/false);
  defineBucleArcRetainBodyIfNeeded(module);
  defineBucleArcReleaseBodyIfNeeded(module);
  defineBucleArcTypeIdBodyIfNeeded(module);
  defineBucleArcRefcountBodyIfNeeded(module);
  defineBucleArcTypeDescBodyIfNeeded(module);

  // BUCLE/RUNTIME-8: the ARC definers are themselves declarers now -
  // bucle_arc_register_type calls bucle_rt_extent_error when the registry is
  // full - so the declarer-before-definer shape reaches one level further than
  // it used to. A third pass, for the same reason as the second, and at the
  // same cost: a fragment with no empty declaration left to fill is skipped
  // without being parsed, and in practice bucle_oom_rt was already linked by
  // the first pass, because every collection and string runtime reaches it
  // through the checked doors in bucle_rt_alloc.h.
  //
  // BUCLE/ARC-UPGRADE-1: the program allocator rides this pass. Every body that
  // allocates is in the module by now, so the C names it holds are the complete
  // answer to whether the allocator is needed - including a `malloc` seeded from
  // a program module's requirements, which is how PASCALLI's `new` in a unit
  // reaches a runtime module that allocates nothing of its own.
  declareProgramAllocator(module);
  linkRequiredRuntimeFragments(module);

  // Every fragment that is going to be linked has been, so the linkage
  // exemption inter-fragment symbols needed is spent. Releasing it lets an
  // unused ARC adapter be internalized and dropped, exactly as any other
  // unreferenced cluster member is.
  releaseRuntimeFragmentLinkageExemption(module, preDeclared);
}

void installHeapTracking(llvm::Module& module, HeapTrackMode mode) {
  // Must run AFTER materializeBuiltinRuntime so the ARC allocator/releaser
  // bodies (and every language runtime body) already contain their raw
  // malloc/free/calloc/realloc calls and can be redirected here.
  const bool trace = (mode == HeapTrackMode::Trace);

  // Build a wrapper for each CRT allocator actually present in the module, and
  // remember the wrappers so the redirect pass leaves their own raw calls alone.
  std::unordered_map<llvm::Function*, llvm::Function*> redirect;
  std::unordered_map<llvm::Function*, bool> isWrapper;
  auto wrap = [&](const char* crtName,
                  llvm::Function* (*builder)(llvm::Module&, llvm::Function*)) {
    llvm::Function* raw = module.getFunction(crtName);
    if (!raw) return;                 // program never uses this allocator
    llvm::Function* w = builder(module, raw);
    redirect[raw] = w;
    isWrapper[w] = true;
  };
  wrap("malloc",  trace ? &defineHeaptrcMallocTrace  : &defineHeaptrcMalloc);
  wrap("calloc",  trace ? &defineHeaptrcCallocTrace  : &defineHeaptrcCalloc);
  wrap("free",    trace ? &defineHeaptrcFreeTrace    : &defineHeaptrcFree);
  wrap("realloc", trace ? &defineHeaptrcReallocTrace : &defineHeaptrcRealloc);

  // BUCLE/HARN-6: ARC identity, layered on the same redirect. Two edits, and
  // the order between them matters.
  //
  // The retirement first, and only where the releaser is defined - the program
  // runtime module. Its body is the one this file synthesized, so the single
  // `free` it holds is known to be the block's retirement rather than some
  // incidental deallocation, and it is still spelled `free` because the generic
  // redirect below has not run yet. Under P5 a unit module carries a
  // declaration-only stub instead, and has no body to edit.
  //
  // The guard second, and everywhere - a unit releases through the same
  // linkonce_odr guard, which folds with the program's copy at link time. It
  // joins the ordinary redirect map, so every releasing call site in the module
  // is rewritten by the loop below, including the ARC destructors that release
  // a record's fields.
  if (llvm::Function* rawRelease = module.getFunction("bucle_arc_release")) {
    if (!rawRelease->isDeclaration()) {
      llvm::Function* retire = defineHeaptrcArcRetire(module, trace);
      llvm::Function* rawFree = module.getFunction("free");
      for (auto& BB : *rawRelease)
        for (auto& I : BB)
          if (auto* CI = llvm::dyn_cast<llvm::CallInst>(&I))
            if (CI->getCalledFunction() == rawFree) CI->setCalledFunction(retire);
      isWrapper[retire] = true;
    }
    llvm::Function* guard = defineHeaptrcArcRelease(module, rawRelease, trace);
    redirect[rawRelease] = guard;
    isWrapper[guard] = true;
  }

  // Redirect every non-wrapper caller of a raw allocator to its wrapper. The
  // wrappers themselves are skipped so their calls keep hitting the real CRT.
  if (!redirect.empty()) {
    for (auto& F : module) {
      // The program allocator's own calls are its chunks and its large blocks,
      // not allocations of the program's (BUCLE/ARC-UPGRADE-1).
      if (isWrapper.count(&F) || isProgramAllocatorFunction(F)) continue;
      for (auto& BB : F) {
        for (auto& I : BB) {
          auto* CI = llvm::dyn_cast<llvm::CallInst>(&I);
          if (!CI) continue;
          auto it = redirect.find(CI->getCalledFunction());
          if (it != redirect.end()) CI->setCalledFunction(it->second);
        }
      }
    }
  }

  // In trace mode, emit this module's function-name table (+ registration ctor)
  // so the native runtime can label captured return addresses. The report is the
  // native `bucle_heaptrc_report`; in balance mode it is the synthesized one.
  llvm::Function* reportF;
  if (trace) {
    emitHeaptrcFunctionTable(module);
    auto* voidFT = llvm::FunctionType::get(llvm::Type::getVoidTy(module.getContext()),
                                           {}, false);
    reportF = module.getFunction("bucle_heaptrc_report");
    if (!reportF)
      reportF = llvm::Function::Create(voidFT, llvm::GlobalValue::ExternalLinkage,
                                       "bucle_heaptrc_report", &module);
  } else {
    reportF = defineHeaptrcReport(module);
  }

  // Report before every `main` return. Only the program's main-bearing module
  // gets the call; unit modules (no `main`) still redirect + contribute to the
  // shared state. A heap-free program links fine and reports a clean zero (i.e.
  // prints nothing).
  if (llvm::Function* mainF = module.getFunction("main")) {
    if (!mainF->isDeclaration()) {
      for (auto& BB : *mainF) {
        auto* term = BB.getTerminator();
        if (term && llvm::isa<llvm::ReturnInst>(term)) {
          llvm::IRBuilder<> B(term);
          B.CreateCall(reportF, {});
        }
      }
    }
  }
}

void installAllocationFaultInjection(llvm::Module& module,
                                     std::int64_t failAt) {
  // Must run AFTER materializeBuiltinRuntime, for the same reason
  // installHeapTracking does: the ARC allocator and every language runtime body
  // must already hold their raw malloc/calloc/realloc calls to be redirected.
  //
  // Must also run AFTER installHeapTracking when both regimes are on, and the
  // order is load-bearing rather than incidental. HEAPTRC's wrapper is then an
  // ordinary caller of raw `malloc`, so this pass redirects it too and the chain
  // becomes heaptrc -> faultalloc -> CRT. The injected NULL therefore reaches
  // `bucle_heaptrc_malloc`'s own `res != null` test, which declines to count a
  // failed allocation as a live block. Installed the other way round the
  // counters would still balance, but the two passes would each be rewriting the
  // other's calls, and only this order states the layering.
  llvm::Function* rawMalloc  = module.getFunction("malloc");
  llvm::Function* rawCalloc  = module.getFunction("calloc");
  llvm::Function* rawRealloc = module.getFunction("realloc");
  llvm::GlobalVariable* target = getOrCreateFaultAllocTarget(
      module, module.getContext(), failAt);
  llvm::Function* initF = defineFaultAllocInitializer(module, failAt);

  std::unordered_map<llvm::Function*, llvm::Function*> redirect;
  std::unordered_map<llvm::Function*, bool> isWrapper;
  auto wrap = [&](llvm::Function* raw, const char* name) {
    if (!raw) return;               // program never uses this allocator
    llvm::Function* w = defineFaultAllocWrapper(module, raw, name, target);
    redirect[raw] = w;
    isWrapper[w] = true;
  };
  wrap(rawMalloc,  "bucle_faultalloc_malloc");
  wrap(rawCalloc,  "bucle_faultalloc_calloc");
  wrap(rawRealloc, "bucle_faultalloc_realloc");

  // `free` is not wrapped, so `realloc(p, 0)` - a free spelled as a resize - is
  // the one call this counts that does not hand out memory. Failing it returns
  // NULL and leaves `p` alive, which is exactly what C says a failed realloc
  // does, so the caller's own handling stays correct; it only means one sweep
  // step can ask a question about a free rather than about an allocation.
  if (!redirect.empty()) {
    for (auto& F : module) {
      // The program allocator's own calls are its chunks and its large blocks,
      // not allocations of the program's (BUCLE/ARC-UPGRADE-1).
      if (isWrapper.count(&F) || isProgramAllocatorFunction(F)) continue;
      for (auto& BB : F) {
        for (auto& I : BB) {
          auto* CI = llvm::dyn_cast<llvm::CallInst>(&I);
          if (!CI) continue;
          auto it = redirect.find(CI->getCalledFunction());
          if (it != redirect.end()) CI->setCalledFunction(it->second);
        }
      }
    }
  }

  // Report before every `main` return, exactly as HEAPTRC does: only the
  // main-bearing module carries the call, while unit modules still redirect and
  // still count into the shared sequence.
  llvm::Function* reportF = defineFaultAllocReport(module, target);
  if (llvm::Function* mainF = module.getFunction("main")) {
    if (!mainF->isDeclaration()) {
      llvm::IRBuilder<> entryBuilder(
          &*mainF->getEntryBlock().getFirstInsertionPt());
      entryBuilder.CreateCall(initF, {});
      for (auto& BB : *mainF) {
        auto* term = BB.getTerminator();
        if (term && llvm::isa<llvm::ReturnInst>(term)) {
          llvm::IRBuilder<> B(term);
          B.CreateCall(reportF, {});
        }
      }
    }
  }
}

} // namespace bucle::runtime
