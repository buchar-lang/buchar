// =============================================
// File: languages\buchar\lowering\src\buchar_runtime.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/lowering/runtime.hpp>

#include <bucle/compiler/backend/runtime/fixed_string_runtime.hpp>
#include <bucle/compiler/backend/runtime/llvm_runtime.hpp>
#include <bucle/compiler/backend/runtime/llvm_runtime_helpers.hpp>

// BUCHAR/5-8b: the linear-algebra kernels are compiled from C to bitcode by the
// build and embedded here (CMake target buchar_linalg_rt_bc), then parsed and
// linked into each program module by materializeBucharLinalgRuntime.
#include "embedded_linalg_rt.hpp"

#include <llvm/Bitcode/BitcodeReader.h>
#include <llvm/Linker/Linker.h>
#include <llvm/Support/Error.h>
#include <llvm/Support/MemoryBuffer.h>

namespace bucle::runtime {
namespace {

// 5-12B/ARC-RESIDUALS Part A: make a per-type ARC type-id cache shared across all
// separately-compiled modules (LinkOnceODR + COMDAT), like `bucle_arc_registry`
// itself. The linker folds every module's copy into one instance, so the first
// module to construct the type registers it (into the shared registry) and every
// other module's `<type>_init` sees the non-zero cached id and skips — each ARC
// type consumes exactly one registry slot regardless of how many modules use it.
static void makeSharedTypeIdCache(llvm::Module& M, llvm::GlobalVariable* G) {
  G->setLinkage(llvm::GlobalValue::LinkOnceODRLinkage);
  G->setComdat(M.getOrInsertComdat(G->getName()));   // COFF requires the COMDAT
}

// ─────────────────────────────────────────────────────────────────────────────
// BucharString struct: { i64 len, i64 cap, i8* data }
// Same layout as PascalString; defined independently per LA1/LA4.
// Field indices: 0 = len, 1 = cap, 2 = data.
// ─────────────────────────────────────────────────────────────────────────────
static llvm::StructType* getBucharStringStructTy(llvm::LLVMContext& C) {
  if (auto* ty = llvm::StructType::getTypeByName(C, "BucharString")) return ty;
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return llvm::StructType::create(C, {i64Ty, i64Ty, ptrTy}, "BucharString");
}

static llvm::Function* getOrCreateBucharStringAlloc(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return getOrCreateStrFn(M, C, "buchar_string_alloc", ptrTy, {llvm::Type::getInt64Ty(C)});
}

static llvm::GlobalVariable* getOrCreateBucharStringTypeId(llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* G = M.getNamedGlobal("kBucharStringTypeId")) return G;
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* G = new llvm::GlobalVariable(M, i32Ty, false,
                                     llvm::GlobalValue::LinkOnceODRLinkage,
                                     llvm::ConstantInt::get(i32Ty, 0), "kBucharStringTypeId");
  makeSharedTypeIdCache(M, G);
  return G;
}

static llvm::GlobalVariable* getOrCreateBucharStringDesc(llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* G = M.getNamedGlobal("kBucharStringDesc")) return G;
  auto* ptrTy  = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* i64Ty  = llvm::Type::getInt64Ty(C);
  auto* descTy = getBucleArcTypeDescStructTy(C);
  auto* null   = llvm::ConstantPointerNull::get(ptrTy);
  auto* typeNameG = getOrCreateCString(M, C, ".str.buchar_typename", "string");
  auto* dtorFT = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {ptrTy}, false);
  auto* dtorF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_string_arc_destructor", dtorFT).getCallee());
  auto* descVal = llvm::ConstantStruct::get(descTy,
      {typeNameG,
       llvm::ConstantInt::get(i64Ty, 24),  // payloadSize = sizeof(BucharString)
       dtorF,
       null, null, null});
  return new llvm::GlobalVariable(M, descTy, /*isConstant=*/true,
                                  llvm::GlobalValue::InternalLinkage,
                                  descVal, "kBucharStringDesc");
}

// ─────────────────────────────────────────────────────────────────────────────
// Numeric print helpers
// ─────────────────────────────────────────────────────────────────────────────

static void defineBucharPrintI64BodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_print_i64");
  if (!W || !W->empty()) return;
  auto& C   = M.getContext();
  auto* printfF = getOrCreatePrintf(M, C);
  auto* BB  = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* fmtG = getOrCreateCString(M, C, ".fmt.buchar.i64", "%lld\n");
  B.CreateCall(printfF, {cStringPtr(B, fmtG), W->getArg(0)});
  B.CreateRetVoid();
}

static void defineBucharPrintF64BodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_print_f64");
  if (!W || !W->empty()) return;
  auto& C   = M.getContext();
  auto* printfF = getOrCreatePrintf(M, C);
  auto* BB  = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* fmtG = getOrCreateCString(M, C, ".fmt.buchar.f64", "%g\n");
  B.CreateCall(printfF, {cStringPtr(B, fmtG), W->getArg(0)});
  B.CreateRetVoid();
}

static void defineBucharPrintBoolBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_print_bool");
  if (!W || !W->empty()) return;
  auto& C   = M.getContext();
  auto* printfF = getOrCreatePrintf(M, C);
  auto* BB  = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* trueG  = getOrCreateCString(M, C, ".buchar.bool.true",  "true\n");
  auto* falseG = getOrCreateCString(M, C, ".buchar.bool.false", "false\n");
  auto* cond   = B.CreateICmpNE(W->getArg(0),
      llvm::ConstantInt::get(llvm::Type::getInt1Ty(C), 0));
  auto* fmtPtr = B.CreateSelect(cond, cStringPtr(B, trueG), cStringPtr(B, falseG));
  B.CreateCall(printfF, {fmtPtr});
  B.CreateRetVoid();
}

// ─────────────────────────────────────────────────────────────────────────────
// String runtime helpers
// ─────────────────────────────────────────────────────────────────────────────

// buchar_string_arc_destructor(ptr payload) -> void
// Frees the data buffer; ARC frees the BucharString struct itself.
static void defineBucharStringArcDestructorBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_string_arc_destructor");
  if (!W || !W->empty()) return;
  auto& C   = M.getContext();
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* strTy = getBucharStringStructTy(C);
  auto* freeF = getOrCreateFree(M, C);
  auto* BB    = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* data = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(0), 2), "data");
  B.CreateCall(freeF, {data});
  B.CreateRetVoid();
}

// buchar_strings_init() -> void
// Idempotent: registers the BucharString ARC type if not yet registered.
static void defineBucharStringsInitBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_strings_init");
  if (!W || !W->empty()) return;
  auto& C   = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* regF  = getOrCreateBucleArcRegisterType(M, C);
  auto* descG = getOrCreateBucharStringDesc(M, C);
  auto* tidG  = getOrCreateBucharStringTypeId(M, C);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry",  W);
  auto* doRegBB = llvm::BasicBlock::Create(C, "do_reg", W);
  auto* exitBB  = llvm::BasicBlock::Create(C, "exit",   W);
  llvm::IRBuilder<> B(entryBB);
  auto* tid = B.CreateLoad(i32Ty, tidG, "tid");
  B.CreateCondBr(B.CreateICmpNE(tid, llvm::ConstantInt::get(i32Ty, 0)), exitBB, doRegBB);
  B.SetInsertPoint(doRegBB);
  auto* newTid = B.CreateCall(regF, {descG}, "new_tid");
  B.CreateStore(newTid, tidG);
  B.CreateBr(exitBB);
  B.SetInsertPoint(exitBB);
  B.CreateRetVoid();
}

// buchar_string_alloc(i64 cap) -> ptr
// ARC-managed BucharString; calls buchar_strings_init lazily.
static void defineBucharStringAllocBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_string_alloc");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C    = M.getContext();
  auto* i8Ty   = llvm::Type::getInt8Ty(C);
  auto* i32Ty  = llvm::Type::getInt32Ty(C);
  auto* i64Ty  = llvm::Type::getInt64Ty(C);
  auto* strTy  = getBucharStringStructTy(C);
  auto* mallocF = getOrCreateMalloc(M, C);
  auto* allocF  = getOrCreateBucleArcAlloc(M, C);
  auto* tidG    = getOrCreateBucharStringTypeId(M, C);
  auto* initFT  = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {}, false);
  auto* initF   = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_strings_init", initFT).getCallee());
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateCall(initF, {});
  auto* tid    = B.CreateLoad(i32Ty, tidG, "tid");
  auto* s      = B.CreateCall(allocF, {tid}, "s");
  B.CreateStore(llvm::ConstantInt::get(i64Ty, 0), B.CreateStructGEP(strTy, s, 0));
  B.CreateStore(W->getArg(0),                      B.CreateStructGEP(strTy, s, 1));
  auto* dataSz = B.CreateAdd(W->getArg(0), llvm::ConstantInt::get(i64Ty, 1), "dsz");
  auto* data   = B.CreateCall(mallocF, {dataSz}, "data");
  B.CreateStore(llvm::ConstantInt::get(i8Ty, 0), data);
  B.CreateStore(data, B.CreateStructGEP(strTy, s, 2));
  B.CreateRet(s);
}

// buchar_string_from_literal(ptr cstr, i64 len) -> ptr
static void defineBucharStringFromLiteralBodyIfNeeded(llvm::Module& M) {
  auto& C    = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* fromLiteralTy = llvm::FunctionType::get(i8Ptr, {i8Ptr, i64Ty}, false);
  auto* W = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_string_from_literal", fromLiteralTy).getCallee());
  if (!W->empty()) return;
  auto* strTy  = getBucharStringStructTy(C);
  auto* allocF  = getOrCreateBucharStringAlloc(M, C);
  auto* memcpyF = getOrCreateMemcpy(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* len  = W->getArg(1);
  auto* s    = B.CreateCall(allocF, {len}, "s");
  auto* data = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, s, 2), "data");
  B.CreateCall(memcpyF, {data, W->getArg(0), len});
  auto* term = B.CreateGEP(i8Ty, data, {len}, "term");
  B.CreateStore(llvm::ConstantInt::get(i8Ty, 0), term);
  B.CreateStore(len, B.CreateStructGEP(strTy, s, 0));
  B.CreateRet(s);
}

// buchar_string_concat(ptr a, ptr b) -> ptr
static void defineBucharStringConcatBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_string_concat");
  if (!W || !W->empty()) return;
  auto& C    = M.getContext();
  auto* i8Ty   = llvm::Type::getInt8Ty(C);
  auto* i8Ptr  = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty  = llvm::Type::getInt64Ty(C);
  auto* strTy  = getBucharStringStructTy(C);
  auto* allocF  = getOrCreateBucharStringAlloc(M, C);
  auto* memcpyF = getOrCreateMemcpy(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* a      = W->getArg(0);
  auto* b      = W->getArg(1);
  auto* aLen   = B.CreateLoad(i64Ty, B.CreateStructGEP(strTy, a, 0), "alen");
  auto* bLen   = B.CreateLoad(i64Ty, B.CreateStructGEP(strTy, b, 0), "blen");
  auto* newLen = B.CreateAdd(aLen, bLen, "newlen");
  auto* r      = B.CreateCall(allocF, {newLen}, "r");
  auto* rData  = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, r, 2), "rdata");
  auto* aData  = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, a, 2), "adata");
  B.CreateCall(memcpyF, {rData, aData, aLen});
  auto* rData2 = B.CreateGEP(i8Ty, rData, {aLen}, "rdata2");
  auto* bData  = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, b, 2), "bdata");
  B.CreateCall(memcpyF, {rData2, bData, bLen});
  B.CreateStore(llvm::ConstantInt::get(i8Ty, 0),
                B.CreateGEP(i8Ty, rData, {newLen}, "term"));
  B.CreateStore(newLen, B.CreateStructGEP(strTy, r, 0));
  B.CreateRet(r);
}

// buchar_string_eq(ptr a, ptr b) -> i64
// Returns 1 if content equal, 0 otherwise.
static void defineBucharStringEqBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_string_eq");
  if (!W || !W->empty()) return;
  auto& C    = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* strTy = getBucharStringStructTy(C);
  auto* memcmpF = getOrCreateStrFn(M, C, "memcmp", i32Ty, {i8Ptr, i8Ptr, i64Ty});
  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  auto* cmpBB   = llvm::BasicBlock::Create(C, "cmp",   W);
  auto* retTBB  = llvm::BasicBlock::Create(C, "ret1",  W);
  auto* retFBB  = llvm::BasicBlock::Create(C, "ret0",  W);
  llvm::IRBuilder<> B(entryBB);
  auto* aLen = B.CreateLoad(i64Ty, B.CreateStructGEP(strTy, W->getArg(0), 0), "alen");
  auto* bLen = B.CreateLoad(i64Ty, B.CreateStructGEP(strTy, W->getArg(1), 0), "blen");
  B.CreateCondBr(B.CreateICmpEQ(aLen, bLen), cmpBB, retFBB);
  B.SetInsertPoint(cmpBB);
  auto* aData = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(0), 2));
  auto* bData = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(1), 2));
  auto* cmp   = B.CreateCall(memcmpF, {aData, bData, aLen});
  B.CreateCondBr(B.CreateICmpEQ(cmp, llvm::ConstantInt::get(i32Ty, 0)), retTBB, retFBB);
  B.SetInsertPoint(retTBB);
  B.CreateRet(llvm::ConstantInt::get(i64Ty, 1));
  B.SetInsertPoint(retFBB);
  B.CreateRet(llvm::ConstantInt::get(i64Ty, 0));
}

// buchar_string_length(ptr s) -> i64
static void defineBucharStringLengthBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_string_length");
  if (!W || !W->empty()) return;
  auto& C   = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* strTy = getBucharStringStructTy(C);
  auto* BB    = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateRet(B.CreateLoad(i64Ty, B.CreateStructGEP(strTy, W->getArg(0), 0)));
}

// buchar_print_string(ptr s) -> void
// Prints the string payload followed by a newline.
static void defineBucharPrintStringBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_print_string");
  if (!W || !W->empty()) return;
  auto& C   = M.getContext();
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* strTy  = getBucharStringStructTy(C);
  auto* printfF = getOrCreatePrintf(M, C);
  auto* BB      = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* fmtG = getOrCreateCString(M, C, ".fmt.buchar.str", "%s\n");
  auto* data = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(0), 2), "data");
  B.CreateCall(printfF, {cStringPtr(B, fmtG), data});
  B.CreateRetVoid();
}

// ─────────────────────────────────────────────────────────────────────────────
// Variadic print helpers — no end-of-line (B1: no-EOL variants)
// ─────────────────────────────────────────────────────────────────────────────

static void defineBucharPrintI64NoEolBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_print_i64_noeol");
  if (!W || !W->empty()) return;
  auto& C   = M.getContext();
  auto* printfF = getOrCreatePrintf(M, C);
  auto* BB  = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* fmtG = getOrCreateCString(M, C, ".fmt.buchar.i64.noeol", "%lld");
  B.CreateCall(printfF, {cStringPtr(B, fmtG), W->getArg(0)});
  B.CreateRetVoid();
}

static void defineBucharPrintF64NoEolBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_print_f64_noeol");
  if (!W || !W->empty()) return;
  auto& C   = M.getContext();
  auto* printfF = getOrCreatePrintf(M, C);
  auto* BB  = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* fmtG = getOrCreateCString(M, C, ".fmt.buchar.f64.noeol", "%g");
  B.CreateCall(printfF, {cStringPtr(B, fmtG), W->getArg(0)});
  B.CreateRetVoid();
}

static void defineBucharPrintBoolNoEolBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_print_bool_noeol");
  if (!W || !W->empty()) return;
  auto& C   = M.getContext();
  auto* printfF = getOrCreatePrintf(M, C);
  auto* BB  = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* trueG  = getOrCreateCString(M, C, ".buchar.bool.true.noeol",  "true");
  auto* falseG = getOrCreateCString(M, C, ".buchar.bool.false.noeol", "false");
  auto* cond   = B.CreateICmpNE(W->getArg(0),
      llvm::ConstantInt::get(llvm::Type::getInt1Ty(C), 0));
  auto* fmtPtr = B.CreateSelect(cond, cStringPtr(B, trueG), cStringPtr(B, falseG));
  B.CreateCall(printfF, {fmtPtr});
  B.CreateRetVoid();
}

static void defineBucharPrintStringNoEolBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_print_string_noeol");
  if (!W || !W->empty()) return;
  auto& C   = M.getContext();
  auto* i8Ptr  = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* strTy  = getBucharStringStructTy(C);
  auto* printfF = getOrCreatePrintf(M, C);
  auto* BB  = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* fmtG = getOrCreateCString(M, C, ".fmt.buchar.str.noeol", "%s");
  auto* data = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(0), 2), "data");
  B.CreateCall(printfF, {cStringPtr(B, fmtG), data});
  B.CreateRetVoid();
}

// buchar_print_sep() — space separator between variadic print arguments.
static void defineBucharPrintSepBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_print_sep");
  if (!W || !W->empty()) return;
  auto& C   = M.getContext();
  auto* printfF = getOrCreatePrintf(M, C);
  auto* BB  = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* fmtG = getOrCreateCString(M, C, ".fmt.buchar.sep", " ");
  B.CreateCall(printfF, {cStringPtr(B, fmtG)});
  B.CreateRetVoid();
}

// ─────────────────────────────────────────────────────────────────────────────
// Type cast helpers — Python model: int(string) → i64, float(string) → f64
// ─────────────────────────────────────────────────────────────────────────────

// buchar_cast_to_i64(ptr s) -> i64
// Parses the string's data buffer as a signed 64-bit integer via strtoll.
static void defineBucharCastToI64BodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_cast_to_i64");
  if (!W || !W->empty()) return;
  auto& C    = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* strTy = getBucharStringStructTy(C);
  auto* strtollFT = llvm::FunctionType::get(i64Ty, {i8Ptr, llvm::PointerType::get(i8Ptr, 0), llvm::Type::getInt32Ty(C)}, false);
  auto* strtollF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("strtoll", strtollFT).getCallee());
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* data = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(0), 2), "data");
  auto* null = llvm::ConstantPointerNull::get(llvm::PointerType::get(i8Ptr, 0));
  auto* base = llvm::ConstantInt::get(llvm::Type::getInt32Ty(C), 10);
  B.CreateRet(B.CreateCall(strtollF, {data, null, base}));
}

// buchar_cast_to_f64(ptr s) -> f64
// Parses the string's data buffer as a 64-bit float via strtod.
static void defineBucharCastToF64BodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_cast_to_f64");
  if (!W || !W->empty()) return;
  auto& C    = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* f64Ty = llvm::Type::getDoubleTy(C);
  auto* strTy = getBucharStringStructTy(C);
  auto* strtodFT = llvm::FunctionType::get(f64Ty, {i8Ptr, llvm::PointerType::get(i8Ptr, 0)}, false);
  auto* strtodF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("strtod", strtodFT).getCallee());
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* data = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(0), 2), "data");
  auto* null = llvm::ConstantPointerNull::get(llvm::PointerType::get(i8Ptr, 0));
  B.CreateRet(B.CreateCall(strtodF, {data, null}));
}

// ─────────────────────────────────────────────────────────────────────────────
// input() helper — C1: fixed 4096-byte static buffer via scanf
// ─────────────────────────────────────────────────────────────────────────────

// buchar_input(ptr prompt_or_null) -> ptr
// Uses scanf to avoid the Windows CRT stdin symbol issue (same approach as read_line).
// Limit: 4095 characters per line; truncated silently if exceeded.
static void defineBucharInputBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_input");
  if (!W || !W->empty()) return;
  auto& C    = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* strTy = getBucharStringStructTy(C);

  // Global static 4096-byte input buffer (PrivateLinkage, zero-initialised).
  const int BUF_SIZE = 4096;
  auto* bufTy = llvm::ArrayType::get(i8Ty, BUF_SIZE);
  auto* bufG  = new llvm::GlobalVariable(M, bufTy, /*isConstant=*/false,
      llvm::GlobalValue::PrivateLinkage,
      llvm::ConstantAggregateZero::get(bufTy), "_buchar_input_buf");
  bufG->setAlignment(llvm::MaybeAlign(1));

  auto* printfF = getOrCreatePrintf(M, C);
  auto* scanfF  = getOrCreateScanf(M, C);
  auto* strlenF = getOrCreateStrFn(M, C, "strlen", i64Ty, {i8Ptr});

  // buchar_string_from_literal — declared lazily if not yet in the module.
  auto* fromLitFT = llvm::FunctionType::get(i8Ptr, {i8Ptr, i64Ty}, false);
  auto* fromLitF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_string_from_literal", fromLitFT).getCallee());

  auto* entryBB  = llvm::BasicBlock::Create(C, "entry",  W);
  auto* promptBB = llvm::BasicBlock::Create(C, "prompt", W);
  auto* readBB   = llvm::BasicBlock::Create(C, "read",   W);

  // Entry: zero buf[0] so empty input yields "".
  llvm::IRBuilder<> B(entryBB);
  auto* zero32  = llvm::ConstantInt::get(i32Ty, 0);
  auto* zero8   = llvm::ConstantInt::get(i8Ty, 0);
  auto* bufPtr  = B.CreateInBoundsGEP(bufTy, bufG, {zero32, zero32}, "buf");
  B.CreateStore(zero8, bufPtr);
  // Branch: has prompt?
  auto* prompt  = W->getArg(0);
  auto* isNull  = B.CreateICmpEQ(prompt, llvm::ConstantPointerNull::get(i8Ptr));
  B.CreateCondBr(isNull, readBB, promptBB);

  // Print the BucharString prompt (field 2 = data pointer).
  B.SetInsertPoint(promptBB);
  auto* pFmtG   = getOrCreateCString(M, C, ".fmt.buchar.input.prompt", "%s");
  auto* pData   = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, prompt, 2), "pdata");
  B.CreateCall(printfF, {cStringPtr(B, pFmtG), pData});
  B.CreateBr(readBB);

  // scanf-based line read (avoids Windows CRT stdin symbol issue).
  B.SetInsertPoint(readBB);
  auto* rdFmtG   = getOrCreateCString(M, C, ".fmt.buchar.input.rd",   "%4095[^\n]");
  auto* skipFmtG = getOrCreateCString(M, C, ".fmt.buchar.input.skip", "%*c");
  B.CreateCall(scanfF, {cStringPtr(B, rdFmtG), bufPtr});
  B.CreateCall(scanfF, {cStringPtr(B, skipFmtG)});
  auto* len = B.CreateCall(strlenF, {bufPtr}, "len");
  B.CreateRet(B.CreateCall(fromLitF, {bufPtr, len}));
}

// ─────────────────────────────────────────────────────────────────────────────
// buchar_print_quantity(f64 value, ptr unit_name_cstr)
// Prints "value [unit]\n" — used inside `using` blocks for dimensioned values.
// ─────────────────────────────────────────────────────────────────────────────
// buchar_print_quantity(f64 val, ptr unit) — prints "val [unit]\n"
static void defineBucharPrintQuantityBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_print_quantity");
  if (!W || !W->empty()) return;
  auto& C   = M.getContext();
  auto* printfF = getOrCreatePrintf(M, C);
  auto* BB  = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* fmtG = getOrCreateCString(M, C, ".fmt.buchar.qty", "%g [%s]\n");
  B.CreateCall(printfF, {cStringPtr(B, fmtG), W->getArg(0), W->getArg(1)});
  B.CreateRetVoid();
}

// buchar_print_quantity_noeol(f64 val, ptr unit) — prints "val [unit]" (no newline)
static void defineBucharPrintQuantityNoEolBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_print_quantity_noeol");
  if (!W || !W->empty()) return;
  auto& C   = M.getContext();
  auto* printfF = getOrCreatePrintf(M, C);
  auto* BB  = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* fmtG = getOrCreateCString(M, C, ".fmt.buchar.qty.noeol", "%g [%s]");
  B.CreateCall(printfF, {cStringPtr(B, fmtG), W->getArg(0), W->getArg(1)});
  B.CreateRetVoid();
}

// ─────────────────────────────────────────────────────────────────────────────
// buchar_print_complex_noeol(f64 re, f64 im) — prints "a+bi" / "a-bi"
//
// BUCHAR/1-3B. The components arrive as two plain doubles rather than as the
// { f64, f64 } pair, so this helper makes no aggregate-ABI assumption (core's
// Print arm unpacks them). `%g` is the same numeric formatting `float` uses;
// `%+g` on the imaginary part is what produces the sign, so a negative
// imaginary component reads `a-bi` rather than `a+-bi`.
// ─────────────────────────────────────────────────────────────────────────────
static void defineBucharPrintComplexNoEolBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_print_complex_noeol");
  if (!W || !W->empty()) return;
  auto& C   = M.getContext();
  auto* printfF = getOrCreatePrintf(M, C);
  auto* BB  = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* fmtG = getOrCreateCString(M, C, ".fmt.buchar.complex.noeol", "%g%+gi");
  B.CreateCall(printfF, {cStringPtr(B, fmtG), W->getArg(0), W->getArg(1)});
  B.CreateRetVoid();
}

// ─────────────────────────────────────────────────────────────────────────────
// buchar_complex_div(f64 ar, f64 ai, f64 br, f64 bi, f64* out)
//
// BUCHAR/1-3C. Complex division by Smith's algorithm rather than the textbook
// formula. The naive form divides by `br*br + bi*bi`, which overflows to
// infinity whenever either component exceeds about 1e154 and flushes to zero
// below about 1e-162 - so `complex(1e200, 0.) / complex(1e200, 0.)` yields
// `nan` instead of `1`, for operands nowhere near the edge of the format.
// Smith's form factors out the larger component first, so the intermediate
// stays within range for any operand pair the format can hold.
//
// The result travels through an out pointer rather than as a returned pair.
// Every other complex helper here does the same, and the reason is the same:
// by-value aggregate returns are the fragile part of any C ABI, and 1-3B made
// no promise about how the `{ f64, f64 }` pair is passed. The caller allocates
// the destination it was going to need anyway, because BIR has no
// `insertvalue` and assembles every aggregate through memory.
//
// The two arms compute (a/b) as:
//   |br| >= |bi|:  r = bi/br, d = br + bi*r, out = ((ar + ai*r)/d, (ai - ar*r)/d)
//   otherwise:     r = br/bi, d = br*r + bi, out = ((ar*r + ai)/d, (ai*r - ar)/d)
// ─────────────────────────────────────────────────────────────────────────────
static void defineBucharComplexDivBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_complex_div");
  if (!W || !W->empty()) return;
  auto& C     = M.getContext();
  auto* f64Ty = llvm::Type::getDoubleTy(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry",     W);
  auto* bigBB   = llvm::BasicBlock::Create(C, "re.bigger", W);
  auto* smlBB   = llvm::BasicBlock::Create(C, "im.bigger", W);
  auto* doneBB  = llvm::BasicBlock::Create(C, "done",      W);

  auto* ar  = W->getArg(0);
  auto* ai  = W->getArg(1);
  auto* br  = W->getArg(2);
  auto* bi  = W->getArg(3);
  auto* out = W->getArg(4);

  llvm::IRBuilder<> B(entryBB);
  auto* fabsFT = llvm::FunctionType::get(f64Ty, {f64Ty}, false);
  auto* fabsF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("fabs", fabsFT).getCallee());
  auto* absBr = B.CreateCall(fabsF, {br}, "absbr");
  auto* absBi = B.CreateCall(fabsF, {bi}, "absbi");
  B.CreateCondBr(B.CreateFCmpOGE(absBr, absBi), bigBB, smlBB);

  // |br| >= |bi|: factor out br.
  B.SetInsertPoint(bigBB);
  auto* r1  = B.CreateFDiv(bi, br, "r");
  auto* d1  = B.CreateFAdd(br, B.CreateFMul(bi, r1), "d");
  auto* re1 = B.CreateFDiv(B.CreateFAdd(ar, B.CreateFMul(ai, r1)), d1, "re");
  auto* im1 = B.CreateFDiv(B.CreateFSub(ai, B.CreateFMul(ar, r1)), d1, "im");
  B.CreateBr(doneBB);

  // |bi| > |br|: factor out bi.
  B.SetInsertPoint(smlBB);
  auto* r2  = B.CreateFDiv(br, bi, "r");
  auto* d2  = B.CreateFAdd(B.CreateFMul(br, r2), bi, "d");
  auto* re2 = B.CreateFDiv(B.CreateFAdd(B.CreateFMul(ar, r2), ai), d2, "re");
  auto* im2 = B.CreateFDiv(B.CreateFSub(B.CreateFMul(ai, r2), ar), d2, "im");
  B.CreateBr(doneBB);

  B.SetInsertPoint(doneBB);
  auto* re = B.CreatePHI(f64Ty, 2, "re");
  auto* im = B.CreatePHI(f64Ty, 2, "im");
  re->addIncoming(re1, bigBB);
  re->addIncoming(re2, smlBB);
  im->addIncoming(im1, bigBB);
  im->addIncoming(im2, smlBB);
  B.CreateStore(re, out);
  B.CreateStore(im, B.CreateGEP(f64Ty, out, {llvm::ConstantInt::get(i64Ty, 1)}));
  B.CreateRetVoid();
}

// ─────────────────────────────────────────────────────────────────────────────
// buchar_complex_pow_int(f64 zr, f64 zi, i64 n, f64* out)
//
// BUCHAR/1-3C. `z ^ n` for every integer n, by exponentiation by squaring:
// O(log |n|) complex multiplications, and exact for the small exponents that
// dominate real code - `z ^ 2` is one multiply, where `exp(n * ln(z))` would
// round twice through transcendentals and hand back 3.0000000000000004.
//
// The INT64_MIN case needs no special arm, which is worth stating because it
// looks like it should. The magnitude is computed as `0 - n`, which for
// INT64_MIN overflows back to INT64_MIN in two's complement; read as
// *unsigned* that bit pattern is exactly 2^63, the magnitude wanted. Every
// subsequent use of the counter is unsigned - `lshr` to halve it and a compare
// against zero to stop - so the value is never interpreted as negative and the
// arithmetic is correct rather than accidentally correct. A `-n` on a signed
// counter would have been undefined behaviour at exactly this input.
//
// A negative exponent takes the reciprocal at the end rather than inverting the
// base first: one division on the finished accumulator instead of one before a
// loop that would then square the rounding error.
// ─────────────────────────────────────────────────────────────────────────────
static void defineBucharComplexPowIntBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_complex_pow_int");
  if (!W || !W->empty()) return;
  auto& C     = M.getContext();
  auto* f64Ty = llvm::Type::getDoubleTy(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* divFT = llvm::FunctionType::get(
      llvm::Type::getVoidTy(C), {f64Ty, f64Ty, f64Ty, f64Ty, ptrTy}, false);
  auto* divF = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_complex_div", divFT).getCallee());

  auto* entryBB = llvm::BasicBlock::Create(C, "entry",    W);
  auto* headBB  = llvm::BasicBlock::Create(C, "pow.head", W);
  auto* bodyBB  = llvm::BasicBlock::Create(C, "pow.body", W);
  auto* mulBB   = llvm::BasicBlock::Create(C, "pow.mul",  W);
  auto* stepBB  = llvm::BasicBlock::Create(C, "pow.step", W);
  auto* doneBB  = llvm::BasicBlock::Create(C, "pow.done", W);
  auto* recipBB = llvm::BasicBlock::Create(C, "recip",    W);
  auto* storeBB = llvm::BasicBlock::Create(C, "store",    W);

  auto* zr  = W->getArg(0);
  auto* zi  = W->getArg(1);
  auto* n   = W->getArg(2);
  auto* out = W->getArg(3);

  auto* zero64 = llvm::ConstantInt::get(i64Ty, 0);
  auto* one64  = llvm::ConstantInt::get(i64Ty, 1);
  auto* zeroF  = llvm::ConstantFP::get(f64Ty, 0.0);
  auto* oneF   = llvm::ConstantFP::get(f64Ty, 1.0);

  llvm::IRBuilder<> B(entryBB);
  auto* isNeg = B.CreateICmpSLT(n, zero64, "n.neg");
  // Unsigned magnitude of n; see the header comment on INT64_MIN.
  auto* mag = B.CreateSelect(isNeg, B.CreateSub(zero64, n), n, "mag");
  B.CreateBr(headBB);

  // head: accumulator (rr, ri), running square (br, bi), remaining bits m.
  B.SetInsertPoint(headBB);
  auto* m  = B.CreatePHI(i64Ty, 2, "m");
  auto* rr = B.CreatePHI(f64Ty, 2, "rr");
  auto* ri = B.CreatePHI(f64Ty, 2, "ri");
  auto* br = B.CreatePHI(f64Ty, 2, "br");
  auto* bi = B.CreatePHI(f64Ty, 2, "bi");
  m->addIncoming(mag, entryBB);
  rr->addIncoming(oneF, entryBB);
  ri->addIncoming(zeroF, entryBB);
  br->addIncoming(zr, entryBB);
  bi->addIncoming(zi, entryBB);
  B.CreateCondBr(B.CreateICmpNE(m, zero64), bodyBB, doneBB);

  // body: fold the running square into the accumulator when this bit is set.
  B.SetInsertPoint(bodyBB);
  auto* bitSet = B.CreateICmpNE(B.CreateAnd(m, one64), zero64, "odd");
  B.CreateCondBr(bitSet, mulBB, stepBB);

  B.SetInsertPoint(mulBB);
  auto* mrr = B.CreateFSub(B.CreateFMul(rr, br), B.CreateFMul(ri, bi), "mrr");
  auto* mri = B.CreateFAdd(B.CreateFMul(rr, bi), B.CreateFMul(ri, br), "mri");
  B.CreateBr(stepBB);

  // step: square the base, halve the counter, and go round again.
  B.SetInsertPoint(stepBB);
  auto* arr = B.CreatePHI(f64Ty, 2, "arr");
  auto* ari = B.CreatePHI(f64Ty, 2, "ari");
  arr->addIncoming(rr, bodyBB);
  arr->addIncoming(mrr, mulBB);
  ari->addIncoming(ri, bodyBB);
  ari->addIncoming(mri, mulBB);
  auto* sbr = B.CreateFSub(B.CreateFMul(br, br), B.CreateFMul(bi, bi), "sbr");
  auto* sbi = B.CreateFMul(llvm::ConstantFP::get(f64Ty, 2.0),
                           B.CreateFMul(br, bi), "sbi");
  auto* m2  = B.CreateLShr(m, one64, "m2");
  m->addIncoming(m2, stepBB);
  rr->addIncoming(arr, stepBB);
  ri->addIncoming(ari, stepBB);
  br->addIncoming(sbr, stepBB);
  bi->addIncoming(sbi, stepBB);
  B.CreateBr(headBB);

  B.SetInsertPoint(doneBB);
  B.CreateCondBr(isNeg, recipBB, storeBB);

  // A negative exponent: 1 / z^|n|, written into out by the division helper.
  B.SetInsertPoint(recipBB);
  B.CreateCall(divF, {oneF, zeroF, rr, ri, out});
  B.CreateRetVoid();

  B.SetInsertPoint(storeBB);
  B.CreateStore(rr, out);
  B.CreateStore(ri, B.CreateGEP(f64Ty, out, {llvm::ConstantInt::get(i64Ty, 1)}));
  B.CreateRetVoid();
}

// ─────────────────────────────────────────────────────────────────────────────
// buchar_format_quantity(f64 value, ptr unit_name_cstr) -> BucharString*
// Returns "value [unit]" as a managed BucharString — used by .view[U].
// ─────────────────────────────────────────────────────────────────────────────
static void defineBucharFormatQuantityBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_format_quantity");
  if (!W || !W->empty()) return;
  auto& C    = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* f64Ty = llvm::Type::getDoubleTy(C);
  auto* fromLitFT = llvm::FunctionType::get(i8Ptr, {i8Ptr, i64Ty}, false);
  auto* fromLitF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_string_from_literal", fromLitFT).getCallee());
  auto* snprintfFT = llvm::FunctionType::get(i32Ty, {i8Ptr, i64Ty, i8Ptr}, true);
  auto* snprintfF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("snprintf", snprintfFT).getCallee());
  auto* strlenFT  = llvm::FunctionType::get(i64Ty, {i8Ptr}, false);
  auto* strlenF   = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("strlen", strlenFT).getCallee());
  // W args: (0) f64 val, (1) ptr unit_cstr
  auto* bufTy = llvm::ArrayType::get(i8Ty, 128);
  auto* BB    = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* buf    = B.CreateAlloca(bufTy, nullptr, "buf");
  auto* zero   = llvm::ConstantInt::get(i32Ty, 0);
  auto* size   = llvm::ConstantInt::get(i64Ty, 128);
  auto* bufPtr = B.CreateInBoundsGEP(bufTy, buf, {zero, zero}, "bufptr");
  (void)f64Ty; // referenced via W->getArg(0)
  auto* fmtG  = getOrCreateCString(M, C, ".fmt.buchar.fmtqty", "%g [%s]");
  B.CreateCall(snprintfF, {bufPtr, size, cStringPtr(B, fmtG), W->getArg(0), W->getArg(1)});
  auto* len   = B.CreateCall(strlenF, {bufPtr}, "len");
  B.CreateRet(B.CreateCall(fromLitF, {bufPtr, len}));
}

// ─────────────────────────────────────────────────────────────────────────────
// Rounding helpers — Python model: round(float) → int, trunc(float) → int
// ─────────────────────────────────────────────────────────────────────────────

// buchar_round_to_i64(f64 x) -> i64   — rounds to nearest (ties away from zero)
static void defineBucharRoundToI64BodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_round_to_i64");
  if (!W || !W->empty()) return;
  auto& C    = M.getContext();
  auto* f64Ty = llvm::Type::getDoubleTy(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* roundFT = llvm::FunctionType::get(f64Ty, {f64Ty}, false);
  auto* roundF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("round", roundFT).getCallee());
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* rounded = B.CreateCall(roundF, {W->getArg(0)});
  B.CreateRet(B.CreateFPToSI(rounded, i64Ty));
}

// buchar_trunc_to_i64(f64 x) -> i64   — truncates toward zero
static void defineBucharTruncToI64BodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_trunc_to_i64");
  if (!W || !W->empty()) return;
  auto& C    = M.getContext();
  auto* f64Ty = llvm::Type::getDoubleTy(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateRet(B.CreateFPToSI(W->getArg(0), i64Ty));
}

// buchar_abs_i64(i64 x) -> i64   — absolute value of a signed 64-bit integer
static void defineBucharAbsI64BodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_abs_i64");
  if (!W || !W->empty()) return;
  auto& C    = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* x    = W->getArg(0);
  auto* zero = llvm::ConstantInt::get(i64Ty, 0);
  auto* neg  = B.CreateNeg(x, "neg");
  auto* cond = B.CreateICmpSLT(x, zero, "is_neg");
  B.CreateRet(B.CreateSelect(cond, neg, x, "abs"));
}

// ─────────────────────────────────────────────────────────────────────────────
// str() cast helpers — Python model: str(int) → string, str(float) → string
// Both use snprintf into a fixed 64-byte stack buffer, then buchar_string_from_literal.
// ─────────────────────────────────────────────────────────────────────────────

// buchar_cast_i64_to_str(i64 v) -> BucharString*
static void defineBucharCastI64ToStrBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_cast_i64_to_str");
  if (!W || !W->empty()) return;
  auto& C    = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* fromLitFT = llvm::FunctionType::get(i8Ptr, {i8Ptr, i64Ty}, false);
  auto* fromLitF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_string_from_literal", fromLitFT).getCallee());
  auto* snprintfFT = llvm::FunctionType::get(i32Ty, {i8Ptr, i64Ty, i8Ptr}, true);
  auto* snprintfF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("snprintf", snprintfFT).getCallee());
  auto* strlenFT  = llvm::FunctionType::get(i64Ty, {i8Ptr}, false);
  auto* strlenF   = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("strlen", strlenFT).getCallee());

  auto* bufTy = llvm::ArrayType::get(i8Ty, 64);
  auto* BB    = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* buf   = B.CreateAlloca(bufTy, nullptr, "buf");
  auto* zero  = llvm::ConstantInt::get(i32Ty, 0);
  auto* size  = llvm::ConstantInt::get(i64Ty, 64);
  auto* bufPtr = B.CreateInBoundsGEP(bufTy, buf, {zero, zero}, "bufptr");
  auto* fmtG  = getOrCreateCString(M, C, ".fmt.buchar.caststr.i64", "%lld");
  B.CreateCall(snprintfF, {bufPtr, size, cStringPtr(B, fmtG), W->getArg(0)});
  auto* len   = B.CreateCall(strlenF, {bufPtr}, "len");
  B.CreateRet(B.CreateCall(fromLitF, {bufPtr, len}));
}

// buchar_cast_f64_to_str(f64 v) -> BucharString*
static void defineBucharCastF64ToStrBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_cast_f64_to_str");
  if (!W || !W->empty()) return;
  auto& C    = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* f64Ty = llvm::Type::getDoubleTy(C);
  auto* fromLitFT = llvm::FunctionType::get(i8Ptr, {i8Ptr, i64Ty}, false);
  auto* fromLitF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_string_from_literal", fromLitFT).getCallee());
  auto* snprintfFT = llvm::FunctionType::get(i32Ty, {i8Ptr, i64Ty, i8Ptr}, true);
  auto* snprintfF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("snprintf", snprintfFT).getCallee());
  auto* strlenFT  = llvm::FunctionType::get(i64Ty, {i8Ptr}, false);
  auto* strlenF   = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("strlen", strlenFT).getCallee());

  auto* bufTy = llvm::ArrayType::get(i8Ty, 64);
  auto* BB    = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* buf   = B.CreateAlloca(bufTy, nullptr, "buf");
  auto* zero  = llvm::ConstantInt::get(i32Ty, 0);
  auto* size  = llvm::ConstantInt::get(i64Ty, 64);
  auto* bufPtr = B.CreateInBoundsGEP(bufTy, buf, {zero, zero}, "bufptr");
  auto* fmtG  = getOrCreateCString(M, C, ".fmt.buchar.caststr.f64", "%g");
  B.CreateCall(snprintfF, {bufPtr, size, cStringPtr(B, fmtG), W->getArg(0)});
  auto* len   = B.CreateCall(strlenF, {bufPtr}, "len");
  B.CreateRet(B.CreateCall(fromLitF, {bufPtr, len}));
}

// Canonical fixed-string prefix is { i32 length, byte data[] }. Capacity is
// passed separately because each concrete BIR type has a distinct array size.
static llvm::Value* fixedStringData(llvm::IRBuilder<>& B, llvm::Value* stringPtr) {
  auto* i8Ty = llvm::Type::getInt8Ty(B.getContext());
  return B.CreateGEP(i8Ty, stringPtr,
                     llvm::ConstantInt::get(llvm::Type::getInt64Ty(B.getContext()), 4));
}

// BUCHAR/5-18: runtime length-mismatch trap for a collection conversion into a
// fixed-shape target (`array`/`dynarray`). Emitted only when the source length is
// a runtime value (a static source length is checked at compile time, SG1).
static llvm::Function* getOrCreateConvertLengthError(llvm::Module& M) {
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* fnTy = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {i64Ty, i64Ty}, false);
  return llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_collection_convert_length_error", fnTy).getCallee());
}

static void defineBucharConvertLengthErrorBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = getOrCreateConvertLengthError(M);
  if (!W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* exitTy = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {i32Ty}, false);
  auto* exitFn = llvm::cast<llvm::Function>(M.getOrInsertFunction("exit", exitTy).getCallee());
  auto* printfF = getOrCreatePrintf(M, C);
  auto* fmt = getOrCreateCString(
      M, C, ".fmt.buchar.convert.length",
      "runtime error: collection conversion length mismatch "
      "(source length=%llu, target element count=%llu)\n");
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateCall(printfF, {cStringPtr(B, fmt), W->getArg(0), W->getArg(1)});
  B.CreateCall(exitFn, {llvm::ConstantInt::get(i32Ty, 1)});
  B.CreateUnreachable();
}

// BUCHAR/1-13 (DG-1-13-B): a checked narrow-integer cast asserts that the value
// fits its declared type. `int8(x)` means "this is an int8", so a value that is
// not one is a runtime error rather than a silent wrap — the same promise Swift's
// `Int8(x)` and Zig's `@intCast` make, and the same trap-and-exit shape the
// collection conversion guard above already uses.
static llvm::Function* getOrCreateNarrowCastRangeError(llvm::Module& M) {
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::getUnqual(C);
  auto* fnTy = llvm::FunctionType::get(llvm::Type::getVoidTy(C),
                                       {i64Ty, i64Ty, i64Ty, ptrTy}, false);
  return llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_narrow_cast_range_error", fnTy).getCallee());
}

static void defineBucharNarrowCastRangeErrorBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = getOrCreateNarrowCastRangeError(M);
  if (!W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* exitTy = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {i32Ty}, false);
  auto* exitFn = llvm::cast<llvm::Function>(M.getOrInsertFunction("exit", exitTy).getCallee());
  auto* printfF = getOrCreatePrintf(M, C);
  auto* fmt = getOrCreateCString(
      M, C, ".fmt.buchar.narrow.cast",
      "runtime error: value %lld is out of range for '%s' (%lld to %lld)\n");
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateCall(printfF, {cStringPtr(B, fmt), W->getArg(0), W->getArg(3),
                         W->getArg(1), W->getArg(2)});
  B.CreateCall(exitFn, {llvm::ConstantInt::get(i32Ty, 1)});
  B.CreateUnreachable();
}

static void defineBucharStringViewAccessorsIfNeeded(llvm::Module& M) {
  auto& C = M.getContext();
  auto* i8Ty = llvm::Type::getInt8Ty(C);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* strTy = getBucharStringStructTy(C);

  const auto defineArcPointer = [&](const char* name, unsigned field) {
    llvm::Function* W = M.getFunction(name);
    if (!W || !W->empty()) return;
    auto* BB = llvm::BasicBlock::Create(C, "entry", W);
    llvm::IRBuilder<> B(BB);
    if (field == 2)
      B.CreateRet(B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(0), field)));
    else
      B.CreateRet(B.CreatePointerCast(B.CreateStructGEP(strTy, W->getArg(0), field), i8Ptr));
  };
  defineArcPointer("buchar_string_view_data", 2);
  defineArcPointer("buchar_string_ref_length_address", 0);

  const auto defineArcInteger = [&](const char* name, unsigned field) {
    llvm::Function* W = M.getFunction(name);
    if (!W || !W->empty()) return;
    auto* BB = llvm::BasicBlock::Create(C, "entry", W);
    llvm::IRBuilder<> B(BB);
    B.CreateRet(B.CreateLoad(i64Ty, B.CreateStructGEP(strTy, W->getArg(0), field)));
  };
  defineArcInteger("buchar_string_view_length", 0);
  defineArcInteger("buchar_string_ref_capacity", 1);

}

static void defineBucharStringByteAtBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_string_byte_at");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* strTy = getBucharStringStructTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* data = B.CreateLoad(llvm::PointerType::get(i8Ty, 0),
                            B.CreateStructGEP(strTy, W->getArg(0), 2), "data");
  auto* byte = B.CreateLoad(i8Ty, B.CreateGEP(i8Ty, data, {W->getArg(1)}), "byte");
  B.CreateRet(B.CreateZExt(byte, i64Ty));
}

static void defineBucharFixedStringByteAtBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_fixed_string_byte_at");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* data = fixedStringData(B, W->getArg(0));
  auto* byte = B.CreateLoad(i8Ty, B.CreateGEP(i8Ty, data, {W->getArg(1)}), "byte");
  B.CreateRet(B.CreateZExt(byte, i64Ty));
}

static void defineBucharStringReserveBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_string_reserve");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* strTy = getBucharStringStructTy(C);
  auto* reallocF = getOrCreateRealloc(M, C);
  auto* entry = llvm::BasicBlock::Create(C, "entry", W);
  auto* grow = llvm::BasicBlock::Create(C, "grow", W);
  auto* done = llvm::BasicBlock::Create(C, "done", W);
  llvm::IRBuilder<> B(entry);
  auto* capAddress = B.CreateStructGEP(strTy, W->getArg(0), 1);
  auto* cap = B.CreateLoad(i64Ty, capAddress);
  B.CreateCondBr(B.CreateICmpUGT(W->getArg(1), cap), grow, done);
  B.SetInsertPoint(grow);
  auto* dataAddress = B.CreateStructGEP(strTy, W->getArg(0), 2);
  auto* data = B.CreateLoad(i8Ptr, dataAddress);
  auto* sourceAliasesData = B.CreateICmpEQ(W->getArg(2), data);
  auto* resized = B.CreateCall(reallocF,
      {data, B.CreateAdd(W->getArg(1), llvm::ConstantInt::get(i64Ty, 1))});
  B.CreateStore(resized, dataAddress);
  B.CreateStore(W->getArg(1), capAddress);
  B.CreateRet(B.CreateSelect(sourceAliasesData, resized, W->getArg(2)));
  B.SetInsertPoint(done);
  B.CreateRet(W->getArg(2));
}

static void defineBucharStringViewInsertBodyIfNeeded(
    llvm::Module& M, const char* name) {
  llvm::Function* W = M.getFunction(name);
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* mallocF = getOrCreateMalloc(M, C);
  auto* freeF = getOrCreateFree(M, C);
  auto* memcpyF = getOrCreateMemcpy(M, C);
  auto* memmoveF = getOrCreateMemmove(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* oldLength = B.CreateLoad(i64Ty, W->getArg(1));
  auto* newLength = B.CreateAdd(oldLength, W->getArg(4));
  auto* one = llvm::ConstantInt::get(i64Ty, 1);
  auto* lowerPos = B.CreateSelect(B.CreateICmpSLT(W->getArg(5), one), one, W->getArg(5));
  auto* endPos = B.CreateAdd(oldLength, one);
  auto* clampedPos = B.CreateSelect(B.CreateICmpUGT(lowerPos, endPos), endPos, lowerPos);
  auto* offset = B.CreateSub(clampedPos, one);
  auto* sourceCopy = B.CreateCall(mallocF,
      {B.CreateSelect(B.CreateICmpEQ(W->getArg(4), llvm::ConstantInt::get(i64Ty, 0)),
                      one, W->getArg(4))});
  B.CreateCall(memcpyF, {sourceCopy, W->getArg(3), W->getArg(4)});
  auto* destination = B.CreateGEP(i8Ty, W->getArg(0), offset);
  B.CreateCall(memmoveF,
      {B.CreateGEP(i8Ty, destination, W->getArg(4)), destination,
       B.CreateAdd(B.CreateSub(oldLength, offset), one)});
  B.CreateCall(memcpyF, {destination, sourceCopy, W->getArg(4)});
  B.CreateCall(freeF, {sourceCopy});
  B.CreateStore(newLength, W->getArg(1));
  B.CreateRetVoid();
}

static void defineBucharStringViewDeleteBodyIfNeeded(
    llvm::Module& M, const char* name) {
  llvm::Function* W = M.getFunction(name);
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* memmoveF = getOrCreateMemmove(M, C);
  auto* entry = llvm::BasicBlock::Create(C, "entry", W);
  auto* mutate = llvm::BasicBlock::Create(C, "mutate", W);
  auto* done = llvm::BasicBlock::Create(C, "done", W);
  llvm::IRBuilder<> B(entry);
  auto* oldLength = B.CreateLoad(i64Ty, W->getArg(1));
  auto* zero = llvm::ConstantInt::get(i64Ty, 0);
  auto* valid = B.CreateAnd(B.CreateICmpSGT(W->getArg(3), zero),
      B.CreateAnd(B.CreateICmpSGT(W->getArg(4), zero),
                  B.CreateICmpULE(W->getArg(3), oldLength)));
  B.CreateCondBr(valid, mutate, done);
  B.SetInsertPoint(mutate);
  auto* offset = B.CreateSub(W->getArg(3), llvm::ConstantInt::get(i64Ty, 1));
  auto* available = B.CreateSub(oldLength, offset);
  auto* removed = B.CreateSelect(B.CreateICmpUGT(W->getArg(4), available),
                                 available, W->getArg(4));
  auto* newLength = B.CreateSub(oldLength, removed);
  auto* destination = B.CreateGEP(i8Ty, W->getArg(0), offset);
  auto* source = B.CreateGEP(i8Ty, destination, removed);
  B.CreateCall(memmoveF,
      {destination, source, B.CreateAdd(B.CreateSub(newLength, offset),
                                        llvm::ConstantInt::get(i64Ty, 1))});
  B.CreateStore(newLength, W->getArg(1));
  B.CreateBr(done);
  B.SetInsertPoint(done);
  B.CreateRetVoid();
}

// ─────────────────────────────────────────────────────────────────────────────
// BUCHAR-5-3: dynamic arrays (`dynarray`) — ARC-managed heap arrays.
// ── Element-ARC callee accessors (phase B2/B3) ───────────────────────────────
// Declare the element copy-in / release helpers so the dynarray/list op bodies
// can call them; bodies are materialised at the end of materializeBucharRuntime.
// `elemDesc` is a per-element-type witness fn `void(i64 op, i8* slot)` (op 0
// copy-in, 1 retain/move, 2 destroy); these accessors declare the guarded-
// dispatch helpers (buchar_arc_elem_{copyin,retain,release} + the _n loops) that
// call it. Bodies are materialised at the end of materializeBucharRuntime.
static llvm::Function* getElemCopyin1(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* ft = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {ptrTy, ptrTy}, false);
  return llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_arc_elem_copyin", ft).getCallee());
}
// Plain retain of one element (move-via-retain, not a value copy) — used only by
// resize, which retains survivors and then releases all old elements.
static llvm::Function* getElemRetain1(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* ft = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {ptrTy, ptrTy}, false);
  return llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_arc_elem_retain", ft).getCallee());
}
static llvm::Function* getElemRelease1(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* ft = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {ptrTy, ptrTy}, false);
  return llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_arc_elem_release", ft).getCallee());
}
// copyin=true selects the copy-in-each variant; copyin=false the release-each.
static llvm::Function* getElemApplyN(llvm::Module& M, llvm::LLVMContext& C, bool copyin) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ft = llvm::FunctionType::get(llvm::Type::getVoidTy(C),
                                     {ptrTy, ptrTy, i64Ty, i64Ty}, false);
  return llvm::cast<llvm::Function>(
      M.getOrInsertFunction(
          copyin ? "buchar_arc_elems_copyin_n" : "buchar_arc_elems_release_n",
          ft).getCallee());
}

// BucharDynArray payload:
//   { i8* data, i64* shape, i64 rank, i64 cap, i64 elemSize, i8* elemDesc }
//   data     — flat row-major backing store (cap * elemSize bytes)
//   shape    — `rank` int64 extents; product(shape) == live element count
//   rank     — compile-time rank (>= 1)
//   cap      — allocated element slots (>= product(shape))
//   elemSize — bytes per element
//   elemDesc — element ownership descriptor (BUCHAR/DYNARRAYVALUEINIT follow-up B,
//              phase B1): NULL for POD/plain elements; a BucleArcTypeDesc* once
//              element-ARC (B2/B3) sets it. Borrowed (a static global), never freed.
// Field indices: 0 data, 1 shape, 2 rank, 3 cap, 4 elemSize, 5 elemDesc. The
// payload struct is ARC-managed; its destructor frees `data` and `shape` (ARC
// frees the struct itself). Addressing is computed row-major from `shape`
// directly, so no separate stride vector is stored.
// ─────────────────────────────────────────────────────────────────────────────
static llvm::StructType* getBucharDynArrayStructTy(llvm::LLVMContext& C) {
  if (auto* ty = llvm::StructType::getTypeByName(C, "BucharDynArray")) return ty;
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return llvm::StructType::create(C, {ptrTy, ptrTy, i64Ty, i64Ty, i64Ty, ptrTy},
                                  "BucharDynArray");
}

static llvm::Function* getOrCreateCalloc(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  return getOrCreateStrFn(M, C, "calloc", ptrTy, {i64Ty, i64Ty});
}
static llvm::Function* getOrCreateMemset(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return getOrCreateStrFn(M, C, "memset", ptrTy,
      {ptrTy, llvm::Type::getInt32Ty(C), llvm::Type::getInt64Ty(C)});
}
static llvm::Function* getOrCreateExitFn(llvm::Module& M, llvm::LLVMContext& C) {
  return getOrCreateStrFn(M, C, "exit", llvm::Type::getVoidTy(C),
      {llvm::Type::getInt32Ty(C)});
}

static llvm::GlobalVariable* getOrCreateBucharDynArrayTypeId(llvm::Module& M,
                                                             llvm::LLVMContext& C) {
  if (auto* G = M.getNamedGlobal("kBucharDynArrayTypeId")) return G;
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* G = new llvm::GlobalVariable(M, i32Ty, false,
                                     llvm::GlobalValue::LinkOnceODRLinkage,
                                     llvm::ConstantInt::get(i32Ty, 0),
                                     "kBucharDynArrayTypeId");
  makeSharedTypeIdCache(M, G);
  return G;
}

static llvm::GlobalVariable* getOrCreateBucharDynArrayDesc(llvm::Module& M,
                                                           llvm::LLVMContext& C) {
  if (auto* G = M.getNamedGlobal("kBucharDynArrayDesc")) return G;
  auto* ptrTy  = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* i64Ty  = llvm::Type::getInt64Ty(C);
  auto* descTy = getBucleArcTypeDescStructTy(C);
  auto* null   = llvm::ConstantPointerNull::get(ptrTy);
  auto* typeNameG = getOrCreateCString(M, C, ".str.buchar_dynarray_typename",
                                       "dynarray");
  auto* dtorFT = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {ptrTy}, false);
  auto* dtorF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_dynarray_arc_destructor", dtorFT).getCallee());
  auto* descVal = llvm::ConstantStruct::get(descTy,
      {typeNameG,
       llvm::ConstantInt::get(i64Ty, 48),  // payloadSize = sizeof(BucharDynArray)
       dtorF,
       null, null, null});
  return new llvm::GlobalVariable(M, descTy, /*isConstant=*/true,
                                  llvm::GlobalValue::InternalLinkage,
                                  descVal, "kBucharDynArrayDesc");
}

// buchar_dynarray_arc_destructor(ptr payload) -> void — releases any ARC
// elements, then frees data and shape.
static void defineBucharDynArrayArcDestructorBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_dynarray_arc_destructor");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* sTy   = getBucharDynArrayStructTy(C);
  auto* freeF = getOrCreateFree(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* self  = W->getArg(0);
  auto* data  = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "data");
  auto* shape = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 1), "shape");
  // Release each live element (cap == product(shape) for committed/resized
  // arrays); a no-op when elemDesc is NULL (POD elements).
  auto* elemDesc = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 5), "edesc");
  auto* cap      = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 3), "cap");
  auto* esz      = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 4), "esz");
  B.CreateCall(getElemApplyN(M, C, /*copyin=*/false), {elemDesc, data, cap, esz});
  B.CreateCall(freeF, {data});   // free(NULL) is a no-op for empty arrays
  B.CreateCall(freeF, {shape});
  B.CreateRetVoid();
}

// buchar_dynarray_init() -> void — idempotent ARC-type registration.
static void defineBucharDynArrayInitBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_dynarray_init");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* regF  = getOrCreateBucleArcRegisterType(M, C);
  auto* descG = getOrCreateBucharDynArrayDesc(M, C);
  auto* tidG  = getOrCreateBucharDynArrayTypeId(M, C);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry",  W);
  auto* doRegBB = llvm::BasicBlock::Create(C, "do_reg", W);
  auto* exitBB  = llvm::BasicBlock::Create(C, "exit",   W);
  llvm::IRBuilder<> B(entryBB);
  auto* tid = B.CreateLoad(i32Ty, tidG, "tid");
  B.CreateCondBr(B.CreateICmpNE(tid, llvm::ConstantInt::get(i32Ty, 0)),
                 exitBB, doRegBB);
  B.SetInsertPoint(doRegBB);
  auto* newTid = B.CreateCall(regF, {descG}, "new_tid");
  B.CreateStore(newTid, tidG);
  B.CreateBr(exitBB);
  B.SetInsertPoint(exitBB);
  B.CreateRetVoid();
}

// buchar_dynarray_new(i64 rank, i64 elemSize) -> i8*
// Allocates an empty ARC-managed dynarray: shape zero-filled, cap 0, data null.
static void defineBucharDynArrayNewBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_dynarray_new");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* sTy   = getBucharDynArrayStructTy(C);
  auto* callocF = getOrCreateCalloc(M, C);
  auto* allocF  = getOrCreateBucleArcAlloc(M, C);
  auto* tidG    = getOrCreateBucharDynArrayTypeId(M, C);
  auto* initFT  = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {}, false);
  auto* initF   = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_dynarray_init", initFT).getCallee());
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* rank     = W->getArg(0);
  auto* elemSize = W->getArg(1);
  B.CreateCall(initF, {});
  auto* tid  = B.CreateLoad(i32Ty, tidG, "tid");
  auto* self = B.CreateCall(allocF, {tid}, "arr");
  auto* shape = B.CreateCall(callocF, {rank, llvm::ConstantInt::get(i64Ty, 8)}, "shape");
  B.CreateStore(llvm::ConstantPointerNull::get(ptrTy), B.CreateStructGEP(sTy, self, 0));
  B.CreateStore(shape,    B.CreateStructGEP(sTy, self, 1));
  B.CreateStore(rank,     B.CreateStructGEP(sTy, self, 2));
  B.CreateStore(llvm::ConstantInt::get(i64Ty, 0), B.CreateStructGEP(sTy, self, 3));
  B.CreateStore(elemSize, B.CreateStructGEP(sTy, self, 4));
  // elemDesc (B1): NULL until element-ARC (B2/B3) registers a per-element descriptor.
  B.CreateStore(llvm::ConstantPointerNull::get(ptrTy), B.CreateStructGEP(sTy, self, 5));
  B.CreateRet(self);
}

// buchar_dynarray_set_extent(i8* arr, i64 dim, i64 size) -> void
static void defineBucharDynArraySetExtentBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_dynarray_set_extent");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* sTy   = getBucharDynArrayStructTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* shape = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, W->getArg(0), 1), "shape");
  auto* slot  = B.CreateGEP(i64Ty, shape, {W->getArg(1)}, "extslot");
  B.CreateStore(W->getArg(2), slot);
  B.CreateRetVoid();
}

// Emit an inline product(shape[0..rank)) loop; returns the product value.
static llvm::Value* emitProductOfShape(llvm::IRBuilder<>& B, llvm::Function* W,
                                       llvm::Value* shape, llvm::Value* rank) {
  auto& C = B.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* headBB = llvm::BasicBlock::Create(C, "prod.head", W);
  auto* bodyBB = llvm::BasicBlock::Create(C, "prod.body", W);
  auto* doneBB = llvm::BasicBlock::Create(C, "prod.done", W);
  auto* entryBB = B.GetInsertBlock();
  B.CreateBr(headBB);
  B.SetInsertPoint(headBB);
  auto* idx  = B.CreatePHI(i64Ty, 2, "d");
  auto* prod = B.CreatePHI(i64Ty, 2, "prod");
  idx->addIncoming(llvm::ConstantInt::get(i64Ty, 0), entryBB);
  prod->addIncoming(llvm::ConstantInt::get(i64Ty, 1), entryBB);
  B.CreateCondBr(B.CreateICmpSLT(idx, rank), bodyBB, doneBB);
  B.SetInsertPoint(bodyBB);
  auto* ext = B.CreateLoad(i64Ty, B.CreateGEP(i64Ty, shape, {idx}), "ext");
  auto* prod2 = B.CreateMul(prod, ext, "prod2");
  auto* idx2  = B.CreateAdd(idx, llvm::ConstantInt::get(i64Ty, 1), "d2");
  idx->addIncoming(idx2, bodyBB);
  prod->addIncoming(prod2, bodyBB);
  B.CreateBr(headBB);
  B.SetInsertPoint(doneBB);
  return prod;
}

// buchar_dynarray_commit(i8* arr) -> void
// cap = product(shape); (re)allocate a zero-filled data buffer of that size.
static void defineBucharDynArrayCommitBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_dynarray_commit");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* sTy   = getBucharDynArrayStructTy(C);
  auto* callocF = getOrCreateCalloc(M, C);
  auto* freeF   = getOrCreateFree(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* self  = W->getArg(0);
  auto* shape = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 1), "shape");
  auto* rank  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 2), "rank");
  auto* elemSize = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 4), "esz");
  auto* prod  = emitProductOfShape(B, W, shape, rank);
  auto* oldData = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "olddata");
  B.CreateCall(freeF, {oldData});
  auto* data  = B.CreateCall(callocF, {prod, elemSize}, "data");
  B.CreateStore(data, B.CreateStructGEP(sTy, self, 0));
  B.CreateStore(prod, B.CreateStructGEP(sTy, self, 3));
  B.CreateRetVoid();
}

// buchar_dynarray_len(i8* arr) -> i64 = product(shape).
static void defineBucharDynArrayLenBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_dynarray_len");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* sTy   = getBucharDynArrayStructTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* self  = W->getArg(0);
  auto* shape = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 1), "shape");
  auto* rank  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 2), "rank");
  auto* prod  = emitProductOfShape(B, W, shape, rank);
  B.CreateRet(prod);
}

// buchar_dynarray_capacity(i8* arr) -> i64.
static void defineBucharDynArrayCapacityBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_dynarray_capacity");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* sTy   = getBucharDynArrayStructTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateRet(B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, W->getArg(0), 3)));
}

// buchar_dynarray_dimension(i8* arr, i64 idx) -> i64 — current extent of axis idx.
// The runtime counterpart of `array`'s .dimensions(i); returns shape[idx].
static void defineBucharDynArrayDimensionBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_dynarray_dimension");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* sTy   = getBucharDynArrayStructTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* shape = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, W->getArg(0), 1), "shape");
  auto* slot  = B.CreateGEP(i64Ty, shape, {W->getArg(1)}, "dimslot");
  B.CreateRet(B.CreateLoad(i64Ty, slot));
}

// buchar_dynarray_dimension_or(i8* arr, i64 idx, i64 fallback) -> i64 — as
// buchar_dynarray_dimension, but yields `fallback` for a null array instead of
// dereferencing it. BUCHAR/1-14 (DG-1-14-A) reads the extents of the array a
// dynarray assignment is about to replace, and a target slot can still hold the
// hoisted null of 5-22; the caller passes the declared arrayDims entry as the
// fallback, so a null target allocates exactly as it did before 1-14 and lands on
// the 1-12 length guard. Kept separate from buchar_dynarray_dimension, which
// backs `.dimensions(i)` and must keep failing loudly on null.
static void defineBucharDynArrayDimensionOrBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_dynarray_dimension_or");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* sTy   = getBucharDynArrayStructTy(C);
  auto* entry = llvm::BasicBlock::Create(C, "entry", W);
  auto* readBB = llvm::BasicBlock::Create(C, "read", W);
  auto* nullBB = llvm::BasicBlock::Create(C, "isnull", W);
  llvm::IRBuilder<> B(entry);
  B.CreateCondBr(B.CreateICmpNE(W->getArg(0),
                 llvm::ConstantPointerNull::get(ptrTy)), readBB, nullBB);
  B.SetInsertPoint(readBB);
  auto* shape = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, W->getArg(0), 1), "shape");
  auto* slot  = B.CreateGEP(i64Ty, shape, {W->getArg(1)}, "dimslot");
  B.CreateRet(B.CreateLoad(i64Ty, slot));
  B.SetInsertPoint(nullBB);
  B.CreateRet(W->getArg(2));
}

// buchar_dynarray_append(i8* arr, i8* elemPtr) -> void — rank-1 push-back.
static void defineBucharDynArrayAppendBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_dynarray_append");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharDynArrayStructTy(C);
  auto* reallocF = getOrCreateRealloc(M, C);
  auto* memcpyF  = getOrCreateMemcpy(M, C);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  auto* growBB  = llvm::BasicBlock::Create(C, "grow",  W);
  auto* storeBB = llvm::BasicBlock::Create(C, "store", W);
  llvm::IRBuilder<> B(entryBB);
  auto* self  = W->getArg(0);
  auto* shape = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 1), "shape");
  auto* n     = B.CreateLoad(i64Ty, shape, "n");                 // shape[0]
  auto* cap   = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 3), "cap");
  auto* esz   = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 4), "esz");
  B.CreateCondBr(B.CreateICmpSGE(n, cap), growBB, storeBB);
  B.SetInsertPoint(growBB);
  auto* four   = llvm::ConstantInt::get(i64Ty, 4);
  auto* dbl    = B.CreateMul(cap, llvm::ConstantInt::get(i64Ty, 2), "dbl");
  auto* newcap = B.CreateSelect(B.CreateICmpSLT(cap, four), four, dbl, "newcap");
  auto* oldData = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "olddata");
  auto* nbytes  = B.CreateMul(newcap, esz, "nbytes");
  auto* grown   = B.CreateCall(reallocF, {oldData, nbytes}, "grown");
  B.CreateStore(grown,  B.CreateStructGEP(sTy, self, 0));
  B.CreateStore(newcap, B.CreateStructGEP(sTy, self, 3));
  B.CreateBr(storeBB);
  B.SetInsertPoint(storeBB);
  auto* data = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "data");
  auto* off  = B.CreateMul(n, esz, "off");
  auto* dst  = B.CreateGEP(i8Ty, data, {off}, "dst");
  B.CreateCall(memcpyF, {dst, W->getArg(1), esz});
  B.CreateStore(B.CreateAdd(n, llvm::ConstantInt::get(i64Ty, 1)), shape);  // shape[0]++
  B.CreateRetVoid();
}

// buchar_dynarray_resize(i8* arr, i64 n) -> void — rank-1 length change.
static void defineBucharDynArrayResizeBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_dynarray_resize");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharDynArrayStructTy(C);
  auto* reallocF = getOrCreateRealloc(M, C);
  auto* memsetF  = getOrCreateMemset(M, C);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry",   W);
  auto* growBB  = llvm::BasicBlock::Create(C, "grow",    W);
  auto* afterGrowBB = llvm::BasicBlock::Create(C, "aftergrow", W);
  auto* fillBB  = llvm::BasicBlock::Create(C, "fill",    W);
  auto* setBB   = llvm::BasicBlock::Create(C, "set",     W);
  llvm::IRBuilder<> B(entryBB);
  auto* self  = W->getArg(0);
  auto* n     = W->getArg(1);
  auto* shape = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 1), "shape");
  auto* oldn  = B.CreateLoad(i64Ty, shape, "oldn");
  auto* cap   = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 3), "cap");
  auto* esz   = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 4), "esz");
  B.CreateCondBr(B.CreateICmpSGT(n, cap), growBB, afterGrowBB);
  B.SetInsertPoint(growBB);
  auto* oldData = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "olddata");
  auto* grown   = B.CreateCall(reallocF, {oldData, B.CreateMul(n, esz)}, "grown");
  B.CreateStore(grown, B.CreateStructGEP(sTy, self, 0));
  B.CreateStore(n,     B.CreateStructGEP(sTy, self, 3));
  B.CreateBr(afterGrowBB);
  B.SetInsertPoint(afterGrowBB);
  B.CreateCondBr(B.CreateICmpSGT(n, oldn), fillBB, setBB);
  B.SetInsertPoint(fillBB);
  auto* data = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "data");
  auto* dst  = B.CreateGEP(i8Ty, data, {B.CreateMul(oldn, esz)}, "dst");
  auto* fillBytes = B.CreateMul(B.CreateSub(n, oldn), esz, "fillbytes");
  B.CreateCall(memsetF, {dst, llvm::ConstantInt::get(i32Ty, 0), fillBytes});
  B.CreateBr(setBB);
  B.SetInsertPoint(setBB);
  B.CreateStore(n, shape);  // shape[0] = n
  B.CreateRetVoid();
}

// buchar_dynarray_oob(i64 idx, i64 bound) -> void — terminating range diagnostic.
static void defineBucharDynArrayOobBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_dynarray_oob");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* printfF = getOrCreatePrintf(M, C);
  auto* exitF   = getOrCreateExitFn(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* fmtG = getOrCreateCString(M, C, ".fmt.buchar.dynarray.oob",
      "dynarray index %lld out of range [0, %lld)\n");
  B.CreateCall(printfF, {cStringPtr(B, fmtG), W->getArg(0), W->getArg(1)});
  B.CreateCall(exitF, {llvm::ConstantInt::get(i32Ty, 1)});
  B.CreateUnreachable();
}

// buchar_dynarray_addr{K}(i8* arr, i64 i0, ... i{K-1}) -> i8* — element address.
// Row-major flat offset from `shape`, with per-axis bounds checks.
static void defineBucharDynArrayAddrBodyIfNeeded(llvm::Module& M, int K) {
  const std::string name = "buchar_dynarray_addr" + std::to_string(K);
  llvm::Function* W = M.getFunction(name);
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharDynArrayStructTy(C);
  auto* oobFT = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {i64Ty, i64Ty}, false);
  auto* oobF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_dynarray_oob", oobFT).getCallee());
  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(entryBB);
  auto* self  = W->getArg(0);
  auto* data  = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "data");
  auto* shape = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 1), "shape");
  auto* esz   = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 4), "esz");
  llvm::Value* flat = llvm::ConstantInt::get(i64Ty, 0);
  for (int d = 0; d < K; ++d) {
    auto* id    = W->getArg(1 + d);
    auto* bound = B.CreateLoad(i64Ty,
        B.CreateGEP(i64Ty, shape, {llvm::ConstantInt::get(i64Ty, d)}), "bound");
    auto* okBB  = llvm::BasicBlock::Create(C, "ok" + std::to_string(d), W);
    auto* badBB = llvm::BasicBlock::Create(C, "bad" + std::to_string(d), W);
    auto* lo = B.CreateICmpSGE(id, llvm::ConstantInt::get(i64Ty, 0));
    auto* hi = B.CreateICmpSLT(id, bound);
    B.CreateCondBr(B.CreateAnd(lo, hi), okBB, badBB);
    B.SetInsertPoint(badBB);
    B.CreateCall(oobF, {id, bound});
    B.CreateUnreachable();
    B.SetInsertPoint(okBB);
    flat = B.CreateAdd(B.CreateMul(flat, bound), id, "flat");
  }
  auto* off = B.CreateMul(flat, esz, "off");
  B.CreateRet(B.CreateGEP(i8Ty, data, {off}, "elem"));
}

// buchar_dynarray_flat_addr(i8* arr, i64 flat) -> i8* = data + flat*elemSize.
// Row-major flat element address, no bounds check — an internal helper for
// declaration-time array-literal population, where the caller emits exactly
// product(shape) writes with compile-time-known flat indices in range.
static void defineBucharDynArrayFlatAddrBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_dynarray_flat_addr");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharDynArrayStructTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* self = W->getArg(0);
  auto* data = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "data");
  auto* esz  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 4), "esz");
  auto* off  = B.CreateMul(W->getArg(1), esz, "off");
  B.CreateRet(B.CreateGEP(i8Ty, data, {off}, "elem"));
}

// buchar_dynarray_clone(i8* src) -> i8* — independent (deep) copy.
// Allocates a fresh ARC dynarray (refcount 1), copies the shape vector and the
// flat backing buffer (cap * elemSize bytes) verbatim. POD/aggregate elements
// only: element sub-buffers are NOT retained/deep-copied (element-ARC is a
// deferred 5-3 residual), so cloning a dynarray of ARC-managed elements would
// alias them — guarded against at the language layer until element-ARC lands.
static void defineBucharDynArrayCloneBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_dynarray_clone");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharDynArrayStructTy(C);
  auto* newFT = llvm::FunctionType::get(ptrTy, {i64Ty, i64Ty}, false);
  auto* newF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_dynarray_new", newFT).getCallee());
  auto* mallocF = getOrCreateMalloc(M, C);
  auto* memcpyF = getOrCreateMemcpy(M, C);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry",    W);
  auto* copyBB  = llvm::BasicBlock::Create(C, "copydata", W);
  auto* doneBB  = llvm::BasicBlock::Create(C, "done",     W);
  llvm::IRBuilder<> B(entryBB);
  auto* src  = W->getArg(0);
  auto* rank = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, src, 2), "rank");
  auto* cap  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, src, 3), "cap");
  auto* esz  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, src, 4), "esz");
  // new(rank, esz): fresh shape buffer (rank int64s, zeroed), cap 0, data null.
  auto* self = B.CreateCall(newF, {rank, esz}, "clone");
  // elemDesc (B1): carry the element descriptor so a clone knows its element type
  // (NULL in B1; meaningful once element-ARC lands in B2). Borrowed pointer copy.
  B.CreateStore(B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, src, 5), "sdesc"),
                B.CreateStructGEP(sTy, self, 5));
  auto* dstShape = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 1), "dshape");
  auto* srcShape = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, src, 1),  "sshape");
  B.CreateCall(memcpyF, {dstShape, srcShape,
                         B.CreateMul(rank, llvm::ConstantInt::get(i64Ty, 8))});
  B.CreateStore(cap, B.CreateStructGEP(sTy, self, 3));
  B.CreateCondBr(B.CreateICmpSGT(cap, llvm::ConstantInt::get(i64Ty, 0)),
                 copyBB, doneBB);
  B.SetInsertPoint(copyBB);
  auto* bytes   = B.CreateMul(cap, esz, "bytes");
  auto* data    = B.CreateCall(mallocF, {bytes}, "data");
  auto* srcData = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, src, 0), "sdata");
  B.CreateCall(memcpyF, {data, srcData, bytes});
  B.CreateStore(data, B.CreateStructGEP(sTy, self, 0));
  // Value-semantics deep copy: the clone co-owns each (shared-immutable) ARC
  // element, so retain each. A no-op when elemDesc is NULL (POD elements).
  auto* elemDesc = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, src, 5), "edesc");
  B.CreateCall(getElemApplyN(M, C, /*copyin=*/true), {elemDesc, data, cap, esz});
  B.CreateBr(doneBB);
  B.SetInsertPoint(doneBB);
  B.CreateRet(self);
}

// Forward declaration: the list struct type is defined later in this file; the
// list element-ARC marker below needs it.
static llvm::StructType* getBucharListStructTy(llvm::LLVMContext& C);

// ─────────────────────────────────────────────────────────────────────────────
// Element-ARC helpers (BUCHAR/DYNARRAYVALUEINIT follow-up B, phases B2/B3).
// A collection's `elemDesc` field holds an **element copy-in function pointer**
// (NULL = POD): the per-element-type copy discipline applied when an element
// enters the container or a container is cloned. `destroy` is uniform for all
// pointer elements (release the element pointer, which recurses via the object's
// own ARC destructor). When `elemDesc` is NULL every helper is a no-op, so POD
// collections are unaffected (same stdout).
//
//   string element (B2)      → copy-in = retain  (shared-immutable)
//   dynarray/list element(B3)→ copy-in = deep clone (value semantics)
//
// Aggregate-with-ARC elements (record/tuple/static-array containing ARC) still
// need field-walk witnesses (B3b) and remain rejected by the sem guard.
// ─────────────────────────────────────────────────────────────────────────────

// Forward declaration: the list deep-clone is defined later; the list copy-in
// function below references it.
static void defineBucharListCloneBodyIfNeeded(llvm::Module& M);

// ── Element-ARC value-witness (B2/B3; op-dispatch form, B3b Stage A) ──────────
// `elemDesc` holds a per-element-type **witness function pointer** (NULL = POD):
//     void witness(i64 op, i8* slot)
// dispatching the element's ownership discipline by `op`:
//   op 0  COPYIN  — value copy-in (string: retain; collection: deep clone;
//                   aggregate: field-walk retain/clone). Applied when an element
//                   enters the container or a container is cloned.
//   op 1  RETAIN  — shallow retain / move-balance (bump each ARC leaf refcount,
//                   never clone); used by resize to move survivors before the
//                   old buffer is released.
//   op 2  DESTROY — release each ARC leaf; used by destructor / resize drop /
//                   remove / pop. For a pointer element this is a plain release;
//                   for an inline aggregate element it walks the ARC fields.
// This single-function-per-type form (rather than a `{copyin,destroy}` table
// global) is what BIR can emit: BIR globals take only scalar initialisers, but a
// function's address is available via fn_addr — so an aggregate element gets a
// per-type witness emitted at lowering (B3b Stage A) with the same op contract.

// The witness function type `void(i64 op, i8* slot)` used for indirect calls
// through `elemDesc`.
static llvm::FunctionType* witnessFnTy(llvm::LLVMContext& C) {
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return llvm::FunctionType::get(llvm::Type::getVoidTy(C), {i64Ty, ptrTy}, false);
}

// Accessor for a witness function `void(i64 op, i8* slot)`. Used by the markers
// to store the function's address into `elemDesc`.
static llvm::Function* getWitnessFn(llvm::Module& M, llvm::LLVMContext& C,
                                    const char* name) {
  return llvm::cast<llvm::Function>(
      M.getOrInsertFunction(name, witnessFnTy(C)).getCallee());
}

// Parameterised pointer-element witness body (slot = address of the element
// pointer): p = *(i8**)slot; op 0 → *(i8**)slot = copyinOp(p) (retain for a
// shared-immutable `string`, deep clone for a value collection); op 1 →
// bucle_arc_retain(p); op 2 → bucle_arc_release(p). Materialised only if a marker
// declared it (so POD / string-only programs never pull the clone targets).
static void defineElemWitnessPtr(llvm::Module& M, const char* name,
                                 const char* copyinOpFnName) {
  llvm::Function* W = M.getFunction(name);
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* opTy  = llvm::FunctionType::get(ptrTy, {ptrTy}, false);
  auto* copyinF = llvm::cast<llvm::Function>(
      M.getOrInsertFunction(copyinOpFnName, opTy).getCallee());
  auto* retainF  = getOrCreateBucleArcRetain(M, C);
  auto* releaseF = getOrCreateBucleArcRelease(M, C);
  auto* op   = W->getArg(0);
  auto* slot = W->getArg(1);
  auto* entry   = llvm::BasicBlock::Create(C, "entry",   W);
  auto* bCopyin = llvm::BasicBlock::Create(C, "copyin",  W);
  auto* bRetain = llvm::BasicBlock::Create(C, "retain",  W);
  auto* bDestr  = llvm::BasicBlock::Create(C, "destroy", W);
  auto* ret     = llvm::BasicBlock::Create(C, "ret",     W);
  llvm::IRBuilder<> B(entry);
  auto* p  = B.CreateLoad(ptrTy, slot, "p");
  auto* sw = B.CreateSwitch(op, ret, 3);
  sw->addCase(llvm::ConstantInt::get(i64Ty, 0), bCopyin);
  sw->addCase(llvm::ConstantInt::get(i64Ty, 1), bRetain);
  sw->addCase(llvm::ConstantInt::get(i64Ty, 2), bDestr);
  B.SetInsertPoint(bCopyin);
  B.CreateStore(B.CreateCall(copyinF, {p}, "cp"), slot);
  B.CreateBr(ret);
  B.SetInsertPoint(bRetain);
  B.CreateCall(retainF, {p});
  B.CreateBr(ret);
  B.SetInsertPoint(bDestr);
  B.CreateCall(releaseF, {p});
  B.CreateBr(ret);
  B.SetInsertPoint(ret);
  B.CreateRetVoid();
}

// The three fixed pointer-element witnesses. `bucle_arc_retain` returns the same
// pointer (refcount++); the clones return a fresh independent object.
static void defineBucharElemWitnessFnsIfNeeded(llvm::Module& M) {
  defineElemWitnessPtr(M, "buchar_elem_witness_string",   "bucle_arc_retain");
  defineElemWitnessPtr(M, "buchar_elem_witness_dynarray", "buchar_dynarray_clone");
  // clone_list is referenced by the list witness (declared on demand); then
  // materialise that deep-clone.
  defineElemWitnessPtr(M, "buchar_elem_witness_list",     "buchar_list_clone");
  defineBucharListCloneBodyIfNeeded(M);
  // S-5: a `set` element of a list/dynarray/aggregate deep-clones via
  // buchar_set_clone (filled by the collection-pass fixpoint).
  defineElemWitnessPtr(M, "buchar_elem_witness_set",      "buchar_set_clone");
}

// Emit the guarded-indirect-dispatch body of buchar_arc_elem_{copyin,retain,
// release}(i8* elemDesc, i8* slot): if elemDesc != NULL, call it as the witness
// with the given op; else no-op.
static void defineBucharArcElemDispatch(llvm::Module& M, const char* name,
                                        long long opVal) {
  llvm::Function* W = M.getFunction(name);
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* wty = witnessFnTy(C);
  auto* entry = llvm::BasicBlock::Create(C, "entry", W);
  auto* doBB  = llvm::BasicBlock::Create(C, "do",   W);
  auto* ret   = llvm::BasicBlock::Create(C, "ret",  W);
  llvm::IRBuilder<> B(entry);
  B.CreateCondBr(B.CreateICmpNE(W->getArg(0),
                 llvm::ConstantPointerNull::get(ptrTy)), doBB, ret);
  B.SetInsertPoint(doBB);
  B.CreateCall(wty, W->getArg(0),
               {llvm::ConstantInt::get(i64Ty, opVal), W->getArg(1)});
  B.CreateBr(ret);
  B.SetInsertPoint(ret);
  B.CreateRetVoid();
}

// buchar_arc_elem_copyin(i8* elemDesc, i8* slot) -> void : witness(0, slot)
static void defineBucharArcElemCopyinBodyIfNeeded(llvm::Module& M) {
  defineBucharArcElemDispatch(M, "buchar_arc_elem_copyin", /*op=*/0);
}
// buchar_arc_elem_retain(i8* elemDesc, i8* slot) -> void : witness(1, slot)
static void defineBucharArcElemRetainBodyIfNeeded(llvm::Module& M) {
  defineBucharArcElemDispatch(M, "buchar_arc_elem_retain", /*op=*/1);
}
// buchar_arc_elem_release(i8* elemDesc, i8* slot) -> void : witness(2, slot)
static void defineBucharArcElemReleaseBodyIfNeeded(llvm::Module& M) {
  defineBucharArcElemDispatch(M, "buchar_arc_elem_release", /*op=*/2);
}

// Count-loop variants over `count` elements at data + j*esz, guarded on elemDesc;
// each dispatches the witness with `opVal` (0 copy-in / 2 destroy).
static void defineBucharArcElemsApplyN(llvm::Module& M, const char* name,
                                       long long opVal) {
  llvm::Function* W = M.getFunction(name);
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* wty = witnessFnTy(C);
  // args: (0) elemDesc, (1) data, (2) count, (3) esz
  auto* entry = llvm::BasicBlock::Create(C, "entry", W);
  auto* head  = llvm::BasicBlock::Create(C, "head",  W);
  auto* body  = llvm::BasicBlock::Create(C, "body",  W);
  auto* ret   = llvm::BasicBlock::Create(C, "ret",   W);
  llvm::IRBuilder<> B(entry);
  B.CreateCondBr(B.CreateICmpNE(W->getArg(0),
                 llvm::ConstantPointerNull::get(ptrTy)), head, ret);
  B.SetInsertPoint(head);
  auto* j = B.CreatePHI(i64Ty, 2, "j");
  j->addIncoming(llvm::ConstantInt::get(i64Ty, 0), entry);
  B.CreateCondBr(B.CreateICmpSLT(j, W->getArg(2)), body, ret);
  B.SetInsertPoint(body);
  auto* slot = B.CreateGEP(i8Ty, W->getArg(1),
                           {B.CreateMul(j, W->getArg(3))}, "slot");
  B.CreateCall(wty, W->getArg(0),
               {llvm::ConstantInt::get(i64Ty, opVal), slot});   // indirect
  j->addIncoming(B.CreateAdd(j, llvm::ConstantInt::get(i64Ty, 1)), body);
  B.CreateBr(head);
  B.SetInsertPoint(ret);
  B.CreateRetVoid();
}

// buchar_arc_elems_copyin_n(i8* elemDesc, i8* data, i64 count, i64 esz) -> void
static void defineBucharArcElemsCopyinNBodyIfNeeded(llvm::Module& M) {
  defineBucharArcElemsApplyN(M, "buchar_arc_elems_copyin_n", /*op=*/0);
}
// buchar_arc_elems_release_n(i8* elemDesc, i8* data, i64 count, i64 esz) -> void
static void defineBucharArcElemsReleaseNBodyIfNeeded(llvm::Module& M) {
  defineBucharArcElemsApplyN(M, "buchar_arc_elems_release_n", /*op=*/2);
}

// Store a single witness function pointer into a container's elemDesc slot.
// One marker per (container, element-kind) so that materialising a marker pulls
// in ONLY that kind's witness (and its clone target) — a string-element list
// must not drag in the dynarray clone machinery.
static void emitMarkElemFn(llvm::Module& M, llvm::Function* W,
                           llvm::StructType* sTy, unsigned elemDescFieldIdx,
                           const char* witnessFnName) {
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* fn = getWitnessFn(M, C, witnessFnName);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateStore(B.CreateBitCast(fn, ptrTy),
                B.CreateStructGEP(sTy, W->getArg(0), elemDescFieldIdx));
  B.CreateRetVoid();
}

// Generic witness marker (materialise-if-declared): store a caller-supplied
// witness fn pointer into the container's elemDesc slot. Used for aggregate
// element types (B3b Stage A), whose witness is a per-type function emitted at
// lowering — so, unlike the fixed per-kind markers, the address is passed in.
//   buchar_{dynarray,list}_mark_witness(i8* coll, i8* witness) -> void
static void emitMarkWitnessFn(llvm::Module& M, llvm::Function* W,
                              llvm::StructType* sTy, unsigned elemDescFieldIdx) {
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateStore(W->getArg(1),
                B.CreateStructGEP(sTy, W->getArg(0), elemDescFieldIdx));
  B.CreateRetVoid();
}

// Per-kind markers (materialise-if-declared). Names: buchar_{dynarray,list}_mark_
// {string,dynarray,list}(i8* coll) -> void, plus the generic _mark_witness form.
static void defineBucharMarkElemBodiesIfNeeded(llvm::Module& M) {
  auto* dynTy  = getBucharDynArrayStructTy(M.getContext());
  auto* listTy = getBucharListStructTy(M.getContext());
  emitMarkElemFn(M, M.getFunction("buchar_dynarray_mark_string"),   dynTy, 5,
                 "buchar_elem_witness_string");
  emitMarkElemFn(M, M.getFunction("buchar_dynarray_mark_dynarray"), dynTy, 5,
                 "buchar_elem_witness_dynarray");
  emitMarkElemFn(M, M.getFunction("buchar_dynarray_mark_list"),     dynTy, 5,
                 "buchar_elem_witness_list");
  emitMarkElemFn(M, M.getFunction("buchar_list_mark_string"),   listTy, 4,
                 "buchar_elem_witness_string");
  emitMarkElemFn(M, M.getFunction("buchar_list_mark_dynarray"), listTy, 4,
                 "buchar_elem_witness_dynarray");
  emitMarkElemFn(M, M.getFunction("buchar_list_mark_list"),     listTy, 4,
                 "buchar_elem_witness_list");
  // S-5: a `set` element of a list/dynarray.
  emitMarkElemFn(M, M.getFunction("buchar_dynarray_mark_set"), dynTy, 5,
                 "buchar_elem_witness_set");
  emitMarkElemFn(M, M.getFunction("buchar_list_mark_set"),     listTy, 4,
                 "buchar_elem_witness_set");
  emitMarkWitnessFn(M, M.getFunction("buchar_dynarray_mark_witness"), dynTy, 5);
  emitMarkWitnessFn(M, M.getFunction("buchar_list_mark_witness"),     listTy, 4);
}

// buchar_list_clone(i8* src) -> i8* — independent (deep) copy of a list.
// Copies len/cap/elemDesc + the backing buffer, then applies the per-element
// copy-in (retain for a string element, deep clone for a value-collection
// element). B2/B3 value semantics; recurses for nested collections.
static void defineBucharListCloneBodyIfNeeded(llvm::Module& M) {
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  // Materialise only if declared (by the list copy-in wrapper that targets it).
  llvm::Function* W = M.getFunction("buchar_list_clone");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto* sTy = getBucharListStructTy(C);
  auto* newFT = llvm::FunctionType::get(ptrTy, {i64Ty}, false);
  auto* newF = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_list_new", newFT).getCallee());
  auto* mallocF = getOrCreateMalloc(M, C);
  auto* memcpyF = getOrCreateMemcpy(M, C);
  auto* copyinN = getElemApplyN(M, C, /*copyin=*/true);
  auto* entry  = llvm::BasicBlock::Create(C, "entry",    W);
  auto* copyBB = llvm::BasicBlock::Create(C, "copydata", W);
  auto* doneBB = llvm::BasicBlock::Create(C, "done",     W);
  llvm::IRBuilder<> B(entry);
  auto* src  = W->getArg(0);
  auto* esz  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, src, 3), "esz");
  auto* len  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, src, 1), "len");
  auto* self = B.CreateCall(newF, {esz}, "clone");   // empty list (len 0, elemDesc NULL)
  // Carry the element copy-in descriptor.
  auto* elemDesc = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, src, 4), "edesc");
  B.CreateStore(elemDesc, B.CreateStructGEP(sTy, self, 4));
  B.CreateCondBr(B.CreateICmpSGT(len, llvm::ConstantInt::get(i64Ty, 0)),
                 copyBB, doneBB);
  B.SetInsertPoint(copyBB);
  auto* bytes   = B.CreateMul(len, esz, "bytes");
  auto* data    = B.CreateCall(mallocF, {bytes}, "data");
  auto* srcData = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, src, 0), "sdata");
  B.CreateCall(memcpyF, {data, srcData, bytes});
  B.CreateStore(data, B.CreateStructGEP(sTy, self, 0));
  B.CreateStore(len,  B.CreateStructGEP(sTy, self, 1));   // len
  B.CreateStore(len,  B.CreateStructGEP(sTy, self, 2));   // cap = len
  // Value-copy each element (retain string / deep-clone collection).
  B.CreateCall(copyinN, {elemDesc, data, len, esz});
  B.CreateBr(doneBB);
  B.SetInsertPoint(doneBB);
  B.CreateRet(self);
}

// buchar_dynarray_resize_nd(i8* arr, i64* newshape) -> void
// Per-dimension resize (rank unchanged): the overlapping [0..min(old,new)) block
// per axis is preserved by multi-index position, grown regions are zero-filled,
// shrunk regions dropped. Reallocates the flat row-major backing store.
static void defineBucharDynArrayResizeNdBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_dynarray_resize_nd");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharDynArrayStructTy(C);
  auto* callocF = getOrCreateCalloc(M, C);
  auto* mallocF = getOrCreateMalloc(M, C);
  auto* freeF   = getOrCreateFree(M, C);
  auto* memcpyF = getOrCreateMemcpy(M, C);
  auto* c0 = llvm::ConstantInt::get(i64Ty, 0);
  auto* c1 = llvm::ConstantInt::get(i64Ty, 1);
  auto* cm1 = llvm::ConstantInt::get(i64Ty, -1);

  auto* self = W->getArg(0);
  auto* newshape = W->getArg(1);
  auto* entry = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(entry);
  auto* rank = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 2), "rank");
  auto* rm1  = B.CreateSub(rank, c1, "rm1");   // rank-1 (dominates all loops)
  auto* esz  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 4), "esz");
  auto* shape   = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 1), "shape");
  auto* oldData = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "olddata");
  // Element-ARC (B2): load elemDesc + the old element count now, before the shape
  // and cap fields are overwritten below. Strategy: retain each survivor as it is
  // copied into the new buffer, then release every old element before freeing the
  // old buffer — net, survivors' ownership moves to the new buffer and dropped
  // elements are released. No-op when elemDesc is NULL (POD elements).
  auto* elemDesc = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 5), "edesc");
  auto* oldCap   = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 3), "oldcap");
  auto* bytes = B.CreateMul(rank, llvm::ConstantInt::get(i64Ty, 8));
  auto* oBuf  = B.CreateCall(mallocF, {bytes}, "obuf");   // overlap extents
  auto* osBuf = B.CreateCall(mallocF, {bytes}, "osbuf");  // old row-major strides
  auto* nsBuf = B.CreateCall(mallocF, {bytes}, "nsbuf");  // new row-major strides

  // ── L1 forward: o[i] = min(shape[i], newshape[i]); newTotal, overlapTotal ──
  auto* l1h = llvm::BasicBlock::Create(C, "l1.head", W);
  auto* l1b = llvm::BasicBlock::Create(C, "l1.body", W);
  auto* l2h = llvm::BasicBlock::Create(C, "l2.head", W);
  B.CreateBr(l1h);
  B.SetInsertPoint(l1h);
  auto* i1  = B.CreatePHI(i64Ty, 2, "i1");
  auto* nt  = B.CreatePHI(i64Ty, 2, "nt");
  auto* ot  = B.CreatePHI(i64Ty, 2, "ot");
  i1->addIncoming(c0, entry); nt->addIncoming(c1, entry); ot->addIncoming(c1, entry);
  B.CreateCondBr(B.CreateICmpSLT(i1, rank), l1b, l2h);
  B.SetInsertPoint(l1b);
  auto* os_i = B.CreateLoad(i64Ty, B.CreateGEP(i64Ty, shape,    {i1}), "os_i");
  auto* ns_i = B.CreateLoad(i64Ty, B.CreateGEP(i64Ty, newshape, {i1}), "ns_i");
  auto* oi   = B.CreateSelect(B.CreateICmpSLT(os_i, ns_i), os_i, ns_i, "oi");
  B.CreateStore(oi, B.CreateGEP(i64Ty, oBuf, {i1}));
  auto* nt2 = B.CreateMul(nt, ns_i, "nt2");
  auto* ot2 = B.CreateMul(ot, oi, "ot2");
  auto* i1n = B.CreateAdd(i1, c1, "i1n");
  i1->addIncoming(i1n, l1b); nt->addIncoming(nt2, l1b); ot->addIncoming(ot2, l1b);
  B.CreateBr(l1h);

  // ── L2 backward: row-major strides osBuf[i]=prod(shape[i+1..]), nsBuf likewise
  B.SetInsertPoint(l2h);
  auto* newTotal = nt;        // final loop values dominate here
  auto* overlapTotal = ot;
  auto* l2b = llvm::BasicBlock::Create(C, "l2.body", W);
  auto* allocBB = llvm::BasicBlock::Create(C, "alloc", W);
  auto* i2  = B.CreatePHI(i64Ty, 2, "i2");
  auto* ao  = B.CreatePHI(i64Ty, 2, "accOld");
  auto* an  = B.CreatePHI(i64Ty, 2, "accNew");
  i2->addIncoming(rm1, l1h);
  ao->addIncoming(c1, l1h); an->addIncoming(c1, l1h);
  B.CreateCondBr(B.CreateICmpSGE(i2, c0), l2b, allocBB);
  B.SetInsertPoint(l2b);
  B.CreateStore(ao, B.CreateGEP(i64Ty, osBuf, {i2}));
  B.CreateStore(an, B.CreateGEP(i64Ty, nsBuf, {i2}));
  auto* os_i2 = B.CreateLoad(i64Ty, B.CreateGEP(i64Ty, shape,    {i2}), "os_i2");
  auto* ns_i2 = B.CreateLoad(i64Ty, B.CreateGEP(i64Ty, newshape, {i2}), "ns_i2");
  auto* ao2 = B.CreateMul(ao, os_i2, "ao2");
  auto* an2 = B.CreateMul(an, ns_i2, "an2");
  auto* i2n = B.CreateAdd(i2, cm1, "i2n");
  i2->addIncoming(i2n, l2b); ao->addIncoming(ao2, l2b); an->addIncoming(an2, l2b);
  B.CreateBr(l2h);

  // ── allocate new zero-filled backing store ────────────────────────────────
  B.SetInsertPoint(allocBB);
  auto* newData = B.CreateCall(callocF, {newTotal, esz}, "newdata");

  // ── L3 outer: for k in [0, overlapTotal) copy one element ──────────────────
  auto* kh = llvm::BasicBlock::Create(C, "k.head", W);
  auto* kb = llvm::BasicBlock::Create(C, "k.body", W);
  auto* dh = llvm::BasicBlock::Create(C, "d.head", W);   // inner decompose
  auto* db = llvm::BasicBlock::Create(C, "d.body", W);
  auto* cp = llvm::BasicBlock::Create(C, "copy", W);
  auto* fin = llvm::BasicBlock::Create(C, "fin", W);
  B.CreateBr(kh);
  B.SetInsertPoint(kh);
  auto* k = B.CreatePHI(i64Ty, 2, "k");
  k->addIncoming(c0, allocBB);
  B.CreateCondBr(B.CreateICmpSLT(k, overlapTotal), kb, fin);
  B.SetInsertPoint(kb);
  B.CreateBr(dh);
  // inner: i = rank-1 downTo 0; ci = rem % o[i]; rem /= o[i]; accumulate offsets
  B.SetInsertPoint(dh);
  auto* di   = B.CreatePHI(i64Ty, 2, "di");
  auto* rem  = B.CreatePHI(i64Ty, 2, "rem");
  auto* oOff = B.CreatePHI(i64Ty, 2, "oOff");
  auto* nOff = B.CreatePHI(i64Ty, 2, "nOff");
  di->addIncoming(rm1, kb); rem->addIncoming(k, kb);
  oOff->addIncoming(c0, kb); nOff->addIncoming(c0, kb);
  B.CreateCondBr(B.CreateICmpSGE(di, c0), db, cp);
  B.SetInsertPoint(db);
  auto* oi_d = B.CreateLoad(i64Ty, B.CreateGEP(i64Ty, oBuf, {di}), "oi_d");
  auto* ci   = B.CreateSRem(rem, oi_d, "ci");
  auto* rem2 = B.CreateSDiv(rem, oi_d, "rem2");
  auto* osd  = B.CreateLoad(i64Ty, B.CreateGEP(i64Ty, osBuf, {di}), "osd");
  auto* nsd  = B.CreateLoad(i64Ty, B.CreateGEP(i64Ty, nsBuf, {di}), "nsd");
  auto* oOff2 = B.CreateAdd(oOff, B.CreateMul(ci, osd), "oOff2");
  auto* nOff2 = B.CreateAdd(nOff, B.CreateMul(ci, nsd), "nOff2");
  auto* din  = B.CreateAdd(di, cm1, "din");
  di->addIncoming(din, db); rem->addIncoming(rem2, db);
  oOff->addIncoming(oOff2, db); nOff->addIncoming(nOff2, db);
  B.CreateBr(dh);
  // copy element at oOff -> nOff
  B.SetInsertPoint(cp);
  auto* src = B.CreateGEP(i8Ty, oldData, {B.CreateMul(oOff, esz)}, "src");
  auto* dst = B.CreateGEP(i8Ty, newData, {B.CreateMul(nOff, esz)}, "dst");
  B.CreateCall(memcpyF, {dst, src, esz});
  // Retain the survivor now held by the new buffer — a move (not a value copy),
  // balanced by the release-all-old below. No-op for POD elements.
  B.CreateCall(getElemRetain1(M, C), {elemDesc, dst});
  auto* kn = B.CreateAdd(k, c1, "kn");
  k->addIncoming(kn, cp);
  B.CreateBr(kh);

  // ── finalize: free old data + temps; write back data/cap; copy shape ───────
  B.SetInsertPoint(fin);
  // Release every old element (survivors were re-retained above, so their
  // ownership moves to the new buffer; dropped elements are freed here).
  B.CreateCall(getElemApplyN(M, C, /*copyin=*/false),
               {elemDesc, oldData, oldCap, esz});
  B.CreateCall(freeF, {oldData});
  B.CreateStore(newData,  B.CreateStructGEP(sTy, self, 0));
  B.CreateStore(newTotal, B.CreateStructGEP(sTy, self, 3));  // cap = product(new)
  auto* sh = llvm::BasicBlock::Create(C, "shape.head", W);
  auto* sb = llvm::BasicBlock::Create(C, "shape.body", W);
  auto* done = llvm::BasicBlock::Create(C, "done", W);
  B.CreateBr(sh);
  B.SetInsertPoint(sh);
  auto* si = B.CreatePHI(i64Ty, 2, "si");
  si->addIncoming(c0, fin);
  B.CreateCondBr(B.CreateICmpSLT(si, rank), sb, done);
  B.SetInsertPoint(sb);
  auto* nv = B.CreateLoad(i64Ty, B.CreateGEP(i64Ty, newshape, {si}), "nv");
  B.CreateStore(nv, B.CreateGEP(i64Ty, shape, {si}));
  auto* sin = B.CreateAdd(si, c1, "sin");
  si->addIncoming(sin, sb);
  B.CreateBr(sh);
  B.SetInsertPoint(done);
  B.CreateCall(freeF, {oBuf});
  B.CreateCall(freeF, {osBuf});
  B.CreateCall(freeF, {nsBuf});
  B.CreateRetVoid();
}

// ─────────────────────────────────────────────────────────────────────────────
// BUCHAR-5-4: growable 1-D lists (`list`) — ARC-managed heap collections.
// BucharList payload: { i8* data, i64 len, i64 cap, i64 elemSize, i8* elemDesc }
//   data     — contiguous backing store (cap * elemSize bytes), or null
//   len      — number of live elements
//   cap      — allocated element slots (doubling growth)
//   elemSize — bytes per element
//   elemDesc — element ownership descriptor (follow-up B phase B1): NULL for
//              POD/plain elements; a BucleArcTypeDesc* once element-ARC (B2/B3)
//              sets it. Borrowed (a static global), never freed.
// Field indices: 0 data, 1 len, 2 cap, 3 elemSize, 4 elemDesc. The payload struct
// is ARC-managed; its destructor frees `data` (ARC frees the struct itself).
// Elements are POD/scalar in this phase (no per-element ARC).
// ─────────────────────────────────────────────────────────────────────────────
static llvm::StructType* getBucharListStructTy(llvm::LLVMContext& C) {
  if (auto* ty = llvm::StructType::getTypeByName(C, "BucharList")) return ty;
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return llvm::StructType::create(C, {ptrTy, i64Ty, i64Ty, i64Ty, ptrTy},
                                  "BucharList");
}

static llvm::Function* getOrCreateMemcmp(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return getOrCreateStrFn(M, C, "memcmp", llvm::Type::getInt32Ty(C),
                          {ptrTy, ptrTy, llvm::Type::getInt64Ty(C)});
}

static llvm::GlobalVariable* getOrCreateBucharListTypeId(llvm::Module& M,
                                                         llvm::LLVMContext& C) {
  if (auto* G = M.getNamedGlobal("kBucharListTypeId")) return G;
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* G = new llvm::GlobalVariable(M, i32Ty, false,
                                     llvm::GlobalValue::LinkOnceODRLinkage,
                                     llvm::ConstantInt::get(i32Ty, 0),
                                     "kBucharListTypeId");
  makeSharedTypeIdCache(M, G);
  return G;
}

static llvm::GlobalVariable* getOrCreateBucharListDesc(llvm::Module& M,
                                                       llvm::LLVMContext& C) {
  if (auto* G = M.getNamedGlobal("kBucharListDesc")) return G;
  auto* ptrTy  = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* i64Ty  = llvm::Type::getInt64Ty(C);
  auto* descTy = getBucleArcTypeDescStructTy(C);
  auto* null   = llvm::ConstantPointerNull::get(ptrTy);
  auto* typeNameG = getOrCreateCString(M, C, ".str.buchar_list_typename", "list");
  auto* dtorFT = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {ptrTy}, false);
  auto* dtorF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_list_arc_destructor", dtorFT).getCallee());
  auto* descVal = llvm::ConstantStruct::get(descTy,
      {typeNameG,
       llvm::ConstantInt::get(i64Ty, 40),  // payloadSize = sizeof(BucharList)
       dtorF,
       null, null, null});
  return new llvm::GlobalVariable(M, descTy, /*isConstant=*/true,
                                  llvm::GlobalValue::InternalLinkage,
                                  descVal, "kBucharListDesc");
}

// buchar_list_arc_destructor(ptr payload) -> void — frees the backing store.
static void defineBucharListArcDestructorBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_list_arc_destructor");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* sTy   = getBucharListStructTy(C);
  auto* freeF = getOrCreateFree(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* self = W->getArg(0);
  auto* data = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "data");
  // Element-ARC (B2): release each live element before freeing the buffer.
  auto* elemDesc = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 4), "edesc");
  auto* len      = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 1), "len");
  auto* esz      = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 3), "esz");
  B.CreateCall(getElemApplyN(M, C, /*copyin=*/false), {elemDesc, data, len, esz});
  B.CreateCall(freeF, {data});   // free(NULL) is a no-op for empty lists
  B.CreateRetVoid();
}

// buchar_list_init() -> void — idempotent ARC-type registration.
static void defineBucharListInitBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_list_init");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* regF  = getOrCreateBucleArcRegisterType(M, C);
  auto* descG = getOrCreateBucharListDesc(M, C);
  auto* tidG  = getOrCreateBucharListTypeId(M, C);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry",  W);
  auto* doRegBB = llvm::BasicBlock::Create(C, "do_reg", W);
  auto* exitBB  = llvm::BasicBlock::Create(C, "exit",   W);
  llvm::IRBuilder<> B(entryBB);
  auto* tid = B.CreateLoad(i32Ty, tidG, "tid");
  B.CreateCondBr(B.CreateICmpNE(tid, llvm::ConstantInt::get(i32Ty, 0)),
                 exitBB, doRegBB);
  B.SetInsertPoint(doRegBB);
  auto* newTid = B.CreateCall(regF, {descG}, "new_tid");
  B.CreateStore(newTid, tidG);
  B.CreateBr(exitBB);
  B.SetInsertPoint(exitBB);
  B.CreateRetVoid();
}

// buchar_list_new(i64 elemSize) -> i8* — empty ARC-managed list (data null).
static void defineBucharListNewBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_list_new");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* sTy   = getBucharListStructTy(C);
  auto* allocF = getOrCreateBucleArcAlloc(M, C);
  auto* tidG   = getOrCreateBucharListTypeId(M, C);
  auto* initFT = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {}, false);
  auto* initF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_list_init", initFT).getCallee());
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateCall(initF, {});
  auto* tid  = B.CreateLoad(i32Ty, tidG, "tid");
  auto* self = B.CreateCall(allocF, {tid}, "lst");
  B.CreateStore(llvm::ConstantPointerNull::get(ptrTy), B.CreateStructGEP(sTy, self, 0));
  B.CreateStore(llvm::ConstantInt::get(i64Ty, 0), B.CreateStructGEP(sTy, self, 1));
  B.CreateStore(llvm::ConstantInt::get(i64Ty, 0), B.CreateStructGEP(sTy, self, 2));
  B.CreateStore(W->getArg(0), B.CreateStructGEP(sTy, self, 3));
  // elemDesc (B1): NULL until element-ARC (B2/B3) registers a per-element descriptor.
  B.CreateStore(llvm::ConstantPointerNull::get(ptrTy), B.CreateStructGEP(sTy, self, 4));
  B.CreateRet(self);
}

// buchar_list_len(i8*) -> i64.
static void defineBucharListLenBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_list_len");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* sTy = getBucharListStructTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateRet(B.CreateLoad(llvm::Type::getInt64Ty(C),
                           B.CreateStructGEP(sTy, W->getArg(0), 1)));
}

// buchar_list_capacity(i8*) -> i64.
static void defineBucharListCapacityBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_list_capacity");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* sTy = getBucharListStructTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateRet(B.CreateLoad(llvm::Type::getInt64Ty(C),
                           B.CreateStructGEP(sTy, W->getArg(0), 2)));
}

// buchar_list_reserve(i8* arr, i64 mincap) -> void — ensure cap >= mincap by
// doubling (minimum capacity 4). Reallocates the backing store when it grows.
static void defineBucharListReserveBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_list_reserve");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* sTy   = getBucharListStructTy(C);
  auto* reallocF = getOrCreateRealloc(M, C);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  auto* headBB  = llvm::BasicBlock::Create(C, "head",  W);
  auto* growBB  = llvm::BasicBlock::Create(C, "grow",  W);
  auto* doneBB  = llvm::BasicBlock::Create(C, "done",  W);
  llvm::IRBuilder<> B(entryBB);
  auto* self   = W->getArg(0);
  auto* mincap = W->getArg(1);
  auto* cap0   = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 2), "cap0");
  // Seed the growth loop at max(cap, 4). Computed in the entry block so it
  // dominates the entry -> head PHI edge.
  auto* four = llvm::ConstantInt::get(i64Ty, 4);
  auto* seed = B.CreateSelect(B.CreateICmpSLT(cap0, four), four, cap0, "seed");
  B.CreateCondBr(B.CreateICmpSGE(cap0, mincap), doneBB, headBB);
  // Loop: double `ncap` until it reaches `mincap` so a single bulk insert
  // (extend) still fits in one growth.
  B.SetInsertPoint(headBB);
  auto* ncap = B.CreatePHI(i64Ty, 2, "ncap");
  ncap->addIncoming(seed, entryBB);
  B.CreateCondBr(B.CreateICmpSLT(ncap, mincap), growBB, doneBB);
  B.SetInsertPoint(growBB);
  auto* dbl = B.CreateMul(ncap, llvm::ConstantInt::get(i64Ty, 2), "dbl");
  ncap->addIncoming(dbl, growBB);
  B.CreateBr(headBB);
  B.SetInsertPoint(doneBB);
  auto* newcap = B.CreatePHI(i64Ty, 2, "newcap");
  newcap->addIncoming(cap0, entryBB);
  newcap->addIncoming(ncap, headBB);
  // Reallocate only when capacity actually increased.
  auto* changed = B.CreateICmpNE(newcap, cap0, "changed");
  auto* reallocBB = llvm::BasicBlock::Create(C, "realloc", W);
  auto* retBB     = llvm::BasicBlock::Create(C, "ret",     W);
  B.CreateCondBr(changed, reallocBB, retBB);
  B.SetInsertPoint(reallocBB);
  auto* esz     = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 3), "esz");
  auto* oldData = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "olddata");
  auto* grown   = B.CreateCall(reallocF, {oldData, B.CreateMul(newcap, esz)}, "grown");
  B.CreateStore(grown,  B.CreateStructGEP(sTy, self, 0));
  B.CreateStore(newcap, B.CreateStructGEP(sTy, self, 2));
  B.CreateBr(retBB);
  B.SetInsertPoint(retBB);
  B.CreateRetVoid();
}

// buchar_list_oob(i64 idx, i64 bound) -> void — terminating range diagnostic.
static void defineBucharListOobBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_list_oob");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* printfF = getOrCreatePrintf(M, C);
  auto* exitF   = getOrCreateExitFn(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* fmtG = getOrCreateCString(M, C, ".fmt.buchar.list.oob",
      "list index %lld out of range [0, %lld)\n");
  B.CreateCall(printfF, {cStringPtr(B, fmtG), W->getArg(0), W->getArg(1)});
  B.CreateCall(exitF, {llvm::ConstantInt::get(i32Ty, 1)});
  B.CreateUnreachable();
}

// buchar_list_addr(i8* arr, i64 i) -> i8* — bounds-checked element address.
static void defineBucharListAddrBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_list_addr");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharListStructTy(C);
  auto* oobFT = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {i64Ty, i64Ty}, false);
  auto* oobF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_list_oob", oobFT).getCallee());
  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  auto* okBB    = llvm::BasicBlock::Create(C, "ok",    W);
  auto* badBB   = llvm::BasicBlock::Create(C, "bad",   W);
  llvm::IRBuilder<> B(entryBB);
  auto* self = W->getArg(0);
  auto* idx  = W->getArg(1);
  auto* len  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 1), "len");
  auto* lo = B.CreateICmpSGE(idx, llvm::ConstantInt::get(i64Ty, 0));
  auto* hi = B.CreateICmpSLT(idx, len);
  B.CreateCondBr(B.CreateAnd(lo, hi), okBB, badBB);
  B.SetInsertPoint(badBB);
  B.CreateCall(oobF, {idx, len});
  B.CreateUnreachable();
  B.SetInsertPoint(okBB);
  auto* data = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "data");
  auto* esz  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 3), "esz");
  B.CreateRet(B.CreateGEP(i8Ty, data, {B.CreateMul(idx, esz)}, "elem"));
}

// buchar_list_append(i8* arr, i8* elemPtr) -> void — push-back with growth.
static void defineBucharListAppendBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_list_append");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharListStructTy(C);
  auto* memcpyF   = getOrCreateMemcpy(M, C);
  auto* reserveFT = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {ptrTy, i64Ty}, false);
  auto* reserveF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_list_reserve", reserveFT).getCallee());
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* self = W->getArg(0);
  auto* len  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 1), "len");
  B.CreateCall(reserveF, {self, B.CreateAdd(len, llvm::ConstantInt::get(i64Ty, 1))});
  auto* data = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "data");
  auto* esz  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 3), "esz");
  auto* dst  = B.CreateGEP(i8Ty, data, {B.CreateMul(len, esz)}, "dst");
  B.CreateCall(memcpyF, {dst, W->getArg(1), esz});
  // Element-ARC (B2): the list co-owns the appended element — retain it (no-op
  // for POD elements). elemDesc is list field 4.
  B.CreateCall(getElemCopyin1(M, C),
               {B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 4)), dst});
  B.CreateStore(B.CreateAdd(len, llvm::ConstantInt::get(i64Ty, 1)),
                B.CreateStructGEP(sTy, self, 1));
  B.CreateRetVoid();
}

// buchar_list_insert(i8* arr, i64 i, i8* elemPtr) -> void — shift-right + store.
// i is clamped into [0, len]; i == len is an append.
static void defineBucharListInsertBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_list_insert");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharListStructTy(C);
  auto* memcpyF  = getOrCreateMemcpy(M, C);
  auto* memmoveF = getOrCreateMemmove(M, C);
  auto* reserveFT = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {ptrTy, i64Ty}, false);
  auto* reserveF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_list_reserve", reserveFT).getCallee());
  auto* c0 = llvm::ConstantInt::get(i64Ty, 0);
  auto* c1 = llvm::ConstantInt::get(i64Ty, 1);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* self = W->getArg(0);
  auto* len  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 1), "len");
  // Clamp i into [0, len].
  llvm::Value* iC = W->getArg(1);
  iC = B.CreateSelect(B.CreateICmpSLT(iC, c0), c0, iC, "iclo");
  iC = B.CreateSelect(B.CreateICmpSGT(iC, len), len, iC, "ic");
  B.CreateCall(reserveF, {self, B.CreateAdd(len, c1)});
  auto* data = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "data");
  auto* esz  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 3), "esz");
  auto* at   = B.CreateGEP(i8Ty, data, {B.CreateMul(iC, esz)}, "at");
  auto* nxt  = B.CreateGEP(i8Ty, at, {esz}, "nxt");
  auto* tail = B.CreateMul(B.CreateSub(len, iC), esz, "tail");
  B.CreateCall(memmoveF, {nxt, at, tail});
  B.CreateCall(memcpyF, {at, W->getArg(2), esz});
  // Element-ARC (B2): the list co-owns the inserted element — retain it.
  B.CreateCall(getElemCopyin1(M, C),
               {B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 4)), at});
  B.CreateStore(B.CreateAdd(len, c1), B.CreateStructGEP(sTy, self, 1));
  B.CreateRetVoid();
}

// buchar_list_pop_last(i8* arr, i8* outPtr) -> void — remove+return last.
static void defineBucharListPopLastBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_list_pop_last");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharListStructTy(C);
  auto* memcpyF = getOrCreateMemcpy(M, C);
  auto* oobFT = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {i64Ty, i64Ty}, false);
  auto* oobF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_list_oob", oobFT).getCallee());
  auto* c0 = llvm::ConstantInt::get(i64Ty, 0);
  auto* c1 = llvm::ConstantInt::get(i64Ty, 1);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  auto* okBB    = llvm::BasicBlock::Create(C, "ok",    W);
  auto* badBB   = llvm::BasicBlock::Create(C, "bad",   W);
  llvm::IRBuilder<> B(entryBB);
  auto* self = W->getArg(0);
  auto* len  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 1), "len");
  B.CreateCondBr(B.CreateICmpSGT(len, c0), okBB, badBB);
  B.SetInsertPoint(badBB);
  B.CreateCall(oobF, {c0, c0});   // pop from empty list
  B.CreateUnreachable();
  B.SetInsertPoint(okBB);
  auto* nl   = B.CreateSub(len, c1, "nl");
  auto* data = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "data");
  auto* esz  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 3), "esz");
  auto* src  = B.CreateGEP(i8Ty, data, {B.CreateMul(nl, esz)}, "src");
  B.CreateCall(memcpyF, {W->getArg(1), src, esz});
  B.CreateStore(nl, B.CreateStructGEP(sTy, self, 1));
  B.CreateRetVoid();
}

// buchar_list_pop_at(i8* arr, i64 i, i8* outPtr) -> void — remove+return at i.
static void defineBucharListPopAtBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_list_pop_at");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharListStructTy(C);
  auto* memcpyF  = getOrCreateMemcpy(M, C);
  auto* memmoveF = getOrCreateMemmove(M, C);
  auto* oobFT = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {i64Ty, i64Ty}, false);
  auto* oobF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_list_oob", oobFT).getCallee());
  auto* c0 = llvm::ConstantInt::get(i64Ty, 0);
  auto* c1 = llvm::ConstantInt::get(i64Ty, 1);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  auto* okBB    = llvm::BasicBlock::Create(C, "ok",    W);
  auto* badBB   = llvm::BasicBlock::Create(C, "bad",   W);
  llvm::IRBuilder<> B(entryBB);
  auto* self = W->getArg(0);
  auto* idx  = W->getArg(1);
  auto* len  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 1), "len");
  auto* lo = B.CreateICmpSGE(idx, c0);
  auto* hi = B.CreateICmpSLT(idx, len);
  B.CreateCondBr(B.CreateAnd(lo, hi), okBB, badBB);
  B.SetInsertPoint(badBB);
  B.CreateCall(oobF, {idx, len});
  B.CreateUnreachable();
  B.SetInsertPoint(okBB);
  auto* data = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "data");
  auto* esz  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 3), "esz");
  auto* at   = B.CreateGEP(i8Ty, data, {B.CreateMul(idx, esz)}, "at");
  B.CreateCall(memcpyF, {W->getArg(2), at, esz});   // return removed element
  auto* nxt  = B.CreateGEP(i8Ty, at, {esz}, "nxt");
  auto* tail = B.CreateMul(B.CreateSub(B.CreateSub(len, idx), c1), esz, "tail");
  B.CreateCall(memmoveF, {at, nxt, tail});
  B.CreateStore(B.CreateSub(len, c1), B.CreateStructGEP(sTy, self, 1));
  B.CreateRetVoid();
}

// buchar_list_remove(i8* arr, i8* elemPtr) -> void — remove first byte-equal
// occurrence; no-op if not present.
static void defineBucharListRemoveBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_list_remove");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharListStructTy(C);
  auto* memcmpF  = getOrCreateMemcmp(M, C);
  auto* memmoveF = getOrCreateMemmove(M, C);
  auto* c0 = llvm::ConstantInt::get(i64Ty, 0);
  auto* c1 = llvm::ConstantInt::get(i64Ty, 1);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  auto* headBB  = llvm::BasicBlock::Create(C, "scan.head", W);
  auto* testBB  = llvm::BasicBlock::Create(C, "scan.test", W);
  auto* incBB   = llvm::BasicBlock::Create(C, "scan.inc",  W);
  auto* foundBB = llvm::BasicBlock::Create(C, "found",     W);
  auto* doneBB  = llvm::BasicBlock::Create(C, "done",      W);
  llvm::IRBuilder<> B(entryBB);
  auto* self = W->getArg(0);
  auto* data = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "data");
  auto* len  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 1), "len");
  auto* esz  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 3), "esz");
  B.CreateBr(headBB);
  B.SetInsertPoint(headBB);
  auto* i = B.CreatePHI(i64Ty, 2, "i");
  i->addIncoming(c0, entryBB);
  B.CreateCondBr(B.CreateICmpSLT(i, len), testBB, doneBB);
  B.SetInsertPoint(testBB);
  auto* at  = B.CreateGEP(i8Ty, data, {B.CreateMul(i, esz)}, "at");
  auto* cmp = B.CreateCall(memcmpF, {at, W->getArg(1), esz}, "cmp");
  B.CreateCondBr(B.CreateICmpEQ(cmp, llvm::ConstantInt::get(i32Ty, 0)),
                 foundBB, incBB);
  B.SetInsertPoint(incBB);
  i->addIncoming(B.CreateAdd(i, c1), incBB);
  B.CreateBr(headBB);
  B.SetInsertPoint(foundBB);
  // Element-ARC (B2): release the removed element before it is shifted over.
  B.CreateCall(getElemRelease1(M, C),
               {B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 4)), at});
  auto* nxt  = B.CreateGEP(i8Ty, at, {esz}, "nxt");
  auto* tail = B.CreateMul(B.CreateSub(B.CreateSub(len, i), c1), esz, "tail");
  B.CreateCall(memmoveF, {at, nxt, tail});
  B.CreateStore(B.CreateSub(len, c1), B.CreateStructGEP(sTy, self, 1));
  B.CreateBr(doneBB);
  B.SetInsertPoint(doneBB);
  B.CreateRetVoid();
}

// buchar_list_remove_str(i8* arr, i8* elemPtr) -> void — B5-3 (DG-B5-1a): the
// `string`-element variant of remove. A `string` element slot holds an ARC `i8*`
// pointer, so the generic byte-compare `buchar_list_remove` matches by object
// identity (equal pointers) rather than content. This variant loads the two `i8*`
// string pointers (the stored element and the `elemPtr` target) and compares them
// with `buchar_string_eq`, so `l.remove("lit")` drops an equal-but-distinct string.
// The lowering selects this fn when the element type is `String`; POD elements keep
// the byte-compare `buchar_list_remove`. Removal/shift/release logic is identical.
static void defineBucharListRemoveStrBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_list_remove_str");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharListStructTy(C);
  auto* memmoveF = getOrCreateMemmove(M, C);
  auto* eqFT = llvm::FunctionType::get(i64Ty, {ptrTy, ptrTy}, false);
  auto* eqF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_string_eq", eqFT).getCallee());
  // The string helpers are materialised earlier in the pipeline than this
  // collection-pass helper, so `buchar_string_eq` may still be a bare declaration
  // here (it is only referenced now). Fill its body immediately so the reference
  // resolves; the guard inside makes a second fill a no-op.
  defineBucharStringEqBodyIfNeeded(M);
  auto* c0 = llvm::ConstantInt::get(i64Ty, 0);
  auto* c1 = llvm::ConstantInt::get(i64Ty, 1);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  auto* headBB  = llvm::BasicBlock::Create(C, "scan.head", W);
  auto* testBB  = llvm::BasicBlock::Create(C, "scan.test", W);
  auto* incBB   = llvm::BasicBlock::Create(C, "scan.inc",  W);
  auto* foundBB = llvm::BasicBlock::Create(C, "found",     W);
  auto* doneBB  = llvm::BasicBlock::Create(C, "done",      W);
  llvm::IRBuilder<> B(entryBB);
  auto* self = W->getArg(0);
  auto* data = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "data");
  auto* len  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 1), "len");
  auto* esz  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 3), "esz");
  auto* want = B.CreateLoad(ptrTy, W->getArg(1), "want");   // target string pointer
  B.CreateBr(headBB);
  B.SetInsertPoint(headBB);
  auto* i = B.CreatePHI(i64Ty, 2, "i");
  i->addIncoming(c0, entryBB);
  B.CreateCondBr(B.CreateICmpSLT(i, len), testBB, doneBB);
  B.SetInsertPoint(testBB);
  auto* at  = B.CreateGEP(i8Ty, data, {B.CreateMul(i, esz)}, "at");
  auto* cur = B.CreateLoad(ptrTy, at, "cur");               // stored string pointer
  auto* eq  = B.CreateCall(eqF, {cur, want}, "eq");         // 1 iff content-equal
  B.CreateCondBr(B.CreateICmpNE(eq, c0), foundBB, incBB);
  B.SetInsertPoint(incBB);
  i->addIncoming(B.CreateAdd(i, c1), incBB);
  B.CreateBr(headBB);
  B.SetInsertPoint(foundBB);
  // Element-ARC (B2): release the removed element before it is shifted over.
  B.CreateCall(getElemRelease1(M, C),
               {B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 4)), at});
  auto* nxt  = B.CreateGEP(i8Ty, at, {esz}, "nxt");
  auto* tail = B.CreateMul(B.CreateSub(B.CreateSub(len, i), c1), esz, "tail");
  B.CreateCall(memmoveF, {at, nxt, tail});
  B.CreateStore(B.CreateSub(len, c1), B.CreateStructGEP(sTy, self, 1));
  B.CreateBr(doneBB);
  B.SetInsertPoint(doneBB);
  B.CreateRetVoid();
}

// buchar_list_extend(i8* arr, i8* other) -> void — bulk append other's elements.
static void defineBucharListExtendBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_list_extend");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharListStructTy(C);
  auto* memcpyF   = getOrCreateMemcpy(M, C);
  auto* reserveFT = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {ptrTy, i64Ty}, false);
  auto* reserveF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_list_reserve", reserveFT).getCallee());
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* self  = W->getArg(0);
  auto* other = W->getArg(1);
  auto* len   = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 1), "len");
  auto* esz   = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 3), "esz");
  auto* olen  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, other, 1), "olen");
  auto* odata = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, other, 0), "odata");
  auto* total = B.CreateAdd(len, olen, "total");
  B.CreateCall(reserveF, {self, total});
  auto* data = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "data");
  auto* dst  = B.CreateGEP(i8Ty, data, {B.CreateMul(len, esz)}, "dst");
  B.CreateCall(memcpyF, {dst, odata, B.CreateMul(olen, esz)});
  // Element-ARC (B2): the list co-owns each appended element — retain the olen
  // freshly-copied elements (no-op for POD elements).
  B.CreateCall(getElemApplyN(M, C, /*copyin=*/true),
               {B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 4)), dst, olen, esz});
  B.CreateStore(total, B.CreateStructGEP(sTy, self, 1));
  B.CreateRetVoid();
}

// buchar_list_reverse(i8* arr) -> void — in-place element reversal.
static void defineBucharListReverseBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_list_reverse");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharListStructTy(C);
  auto* mallocF = getOrCreateMalloc(M, C);
  auto* freeF   = getOrCreateFree(M, C);
  auto* memcpyF = getOrCreateMemcpy(M, C);
  auto* c0 = llvm::ConstantInt::get(i64Ty, 0);
  auto* c1 = llvm::ConstantInt::get(i64Ty, 1);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  auto* headBB  = llvm::BasicBlock::Create(C, "head",  W);
  auto* bodyBB  = llvm::BasicBlock::Create(C, "body",  W);
  auto* doneBB  = llvm::BasicBlock::Create(C, "done",  W);
  llvm::IRBuilder<> B(entryBB);
  auto* self = W->getArg(0);
  auto* data = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "data");
  auto* len  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 1), "len");
  auto* esz  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 3), "esz");
  auto* tmp  = B.CreateCall(mallocF, {esz}, "tmp");
  B.CreateBr(headBB);
  B.SetInsertPoint(headBB);
  auto* i = B.CreatePHI(i64Ty, 2, "i");
  i->addIncoming(c0, entryBB);
  auto* j = B.CreateSub(B.CreateSub(len, i), c1, "j");   // len-1-i
  B.CreateCondBr(B.CreateICmpSLT(i, j), bodyBB, doneBB);
  B.SetInsertPoint(bodyBB);
  auto* pi = B.CreateGEP(i8Ty, data, {B.CreateMul(i, esz)}, "pi");
  auto* pj = B.CreateGEP(i8Ty, data, {B.CreateMul(j, esz)}, "pj");
  B.CreateCall(memcpyF, {tmp, pi, esz});
  B.CreateCall(memcpyF, {pi, pj, esz});
  B.CreateCall(memcpyF, {pj, tmp, esz});
  i->addIncoming(B.CreateAdd(i, c1), bodyBB);
  B.CreateBr(headBB);
  B.SetInsertPoint(doneBB);
  B.CreateCall(freeF, {tmp});
  B.CreateRetVoid();
}

// buchar_list_clear(i8* arr) -> void — set len to 0 (keeps capacity/buffer).
static void defineBucharListClearBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_list_clear");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* sTy = getBucharListStructTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* self = W->getArg(0);
  // Element-ARC (B2): release every live element before dropping the count.
  auto* elemDesc = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 4), "edesc");
  auto* data = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "data");
  auto* len  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 1), "len");
  auto* esz  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 3), "esz");
  B.CreateCall(getElemApplyN(M, C, /*copyin=*/false), {elemDesc, data, len, esz});
  B.CreateStore(llvm::ConstantInt::get(i64Ty, 0),
                B.CreateStructGEP(sTy, self, 1));
  B.CreateRetVoid();
}

// ─────────────────────────────────────────────────────────────────────────────
// BUCHAR-5-5: sets (`set[T]`) — ARC-managed open-addressing hash table.
//
// BucharSet payload (field indices):
//   0 buckets    — one allocation of `cap` AoS slots, or null when cap == 0
//   1 count      — live element count
//   2 used       — occupied + tombstone slots (drives the 0.75 growth trigger)
//   3 cap        — slot count; always a power of two → probe index = hash & (cap-1)
//   4 elemSize   — bytes per key (esz)
//   5 elemDesc   — ARC key witness fn ptr (copy-in/destroy), or null for POD keys.
//                  Same convention as the list/dynarray elemDesc; drives the
//                  guarded buchar_arc_elem_{copyin,release} dispatch. Borrowed.
//   6 keyWitness — per-type hash/eq witness `i64(i64 op, i8* a, i8* b)`
//                  (op 0 = HASH of *a; op 1 = EQ of *a vs *b). Installed at
//                  construction (S-2/S-4); never null once the set is used.
//
// AoS slot layout (DG-5-B, layout confirmed 2026-07-11):
//   { i8 state; i8[7] pad; i64 hash; i8[esz] key }   stride = 16 + align8(esz)
//   state: 0 = empty, 1 = occupied, 2 = tombstone.
// Slot buffers come from calloc, so a fresh slot's state byte is 0 (empty).
// Growth is grow-only (shrink-on-remove deferred to a later phase); linear
// probing; tombstone deletion. The payload is ARC-managed — its destructor frees
// `buckets` (ARC frees the struct itself). See docs/todo.md 5-5.
// ─────────────────────────────────────────────────────────────────────────────
static constexpr int8_t kBucharSetEmpty     = 0;
static constexpr int8_t kBucharSetOccupied  = 1;
static constexpr int8_t kBucharSetTombstone = 2;
static constexpr int64_t kBucharSetKeyOpHash = 0;
static constexpr int64_t kBucharSetKeyOpEq   = 1;

static llvm::StructType* getBucharSetStructTy(llvm::LLVMContext& C) {
  if (auto* ty = llvm::StructType::getTypeByName(C, "BucharSet")) return ty;
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return llvm::StructType::create(
      C, {ptrTy, i64Ty, i64Ty, i64Ty, i64Ty, ptrTy, ptrTy}, "BucharSet");
}

// slot stride = 16 + align8(esz): a state byte + 7 pad, an i64 cached hash, then
// the inline key rounded up to 8 so the next slot's hash/key stay 8-aligned.
static llvm::Value* bucharSetStride(llvm::IRBuilder<>& B, llvm::Value* esz) {
  auto* i64Ty = B.getInt64Ty();
  auto* aligned = B.CreateAnd(B.CreateAdd(esz, llvm::ConstantInt::get(i64Ty, 7)),
                              llvm::ConstantInt::get(i64Ty, ~UINT64_C(7)), "esz.a8");
  return B.CreateAdd(llvm::ConstantInt::get(i64Ty, 16), aligned, "stride");
}

// Indirect call into the per-type key witness stored in field 6.
static llvm::Value* bucharSetCallKeyWitness(llvm::IRBuilder<>& B, llvm::LLVMContext& C,
                                            llvm::Value* wptr, int64_t op,
                                            llvm::Value* a, llvm::Value* b,
                                            const char* name) {
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* ft = llvm::FunctionType::get(i64Ty, {i64Ty, ptrTy, ptrTy}, false);
  auto* nul = llvm::ConstantPointerNull::get(ptrTy);
  return B.CreateCall(ft, wptr,
                      {llvm::ConstantInt::get(i64Ty, op), a, b ? b : nul}, name);
}

static llvm::GlobalVariable* getOrCreateBucharSetTypeId(llvm::Module& M,
                                                        llvm::LLVMContext& C) {
  if (auto* G = M.getNamedGlobal("kBucharSetTypeId")) return G;
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* G = new llvm::GlobalVariable(M, i32Ty, false,
                                     llvm::GlobalValue::LinkOnceODRLinkage,
                                     llvm::ConstantInt::get(i32Ty, 0), "kBucharSetTypeId");
  makeSharedTypeIdCache(M, G);
  return G;
}

static llvm::GlobalVariable* getOrCreateBucharSetDesc(llvm::Module& M,
                                                      llvm::LLVMContext& C) {
  if (auto* G = M.getNamedGlobal("kBucharSetDesc")) return G;
  auto* ptrTy  = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* i64Ty  = llvm::Type::getInt64Ty(C);
  auto* descTy = getBucleArcTypeDescStructTy(C);
  auto* null   = llvm::ConstantPointerNull::get(ptrTy);
  auto* typeNameG = getOrCreateCString(M, C, ".str.buchar_set_typename", "set");
  auto* dtorFT = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {ptrTy}, false);
  auto* dtorF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_set_arc_destructor", dtorFT).getCallee());
  auto* descVal = llvm::ConstantStruct::get(descTy,
      {typeNameG,
       llvm::ConstantInt::get(i64Ty, 56),  // payloadSize = sizeof(BucharSet)
       dtorF,
       null, null, null});
  return new llvm::GlobalVariable(M, descTy, /*isConstant=*/true,
                                  llvm::GlobalValue::InternalLinkage,
                                  descVal, "kBucharSetDesc");
}

// buchar_hash_bytes(i8* p, i64 n) -> i64 — FNV-1a 64-bit content hash. The shared
// leaf hasher: `buchar_string_hash` hashes the string bytes through it, and the
// S-2 aggregate key witness combines member hashes with it.
static void defineBucharHashBytesBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_hash_bytes");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* basis = llvm::ConstantInt::get(i64Ty, UINT64_C(0xcbf29ce484222325));
  auto* prime = llvm::ConstantInt::get(i64Ty, UINT64_C(0x100000001b3));
  auto* c0 = llvm::ConstantInt::get(i64Ty, 0);
  auto* c1 = llvm::ConstantInt::get(i64Ty, 1);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  auto* headBB  = llvm::BasicBlock::Create(C, "head",  W);
  auto* bodyBB  = llvm::BasicBlock::Create(C, "body",  W);
  auto* doneBB  = llvm::BasicBlock::Create(C, "done",  W);
  llvm::IRBuilder<> B(entryBB);
  auto* p = W->getArg(0);
  auto* n = W->getArg(1);
  B.CreateBr(headBB);
  B.SetInsertPoint(headBB);
  auto* h = B.CreatePHI(i64Ty, 2, "h");
  auto* i = B.CreatePHI(i64Ty, 2, "i");
  h->addIncoming(basis, entryBB);
  i->addIncoming(c0, entryBB);
  B.CreateCondBr(B.CreateICmpSLT(i, n), bodyBB, doneBB);
  B.SetInsertPoint(bodyBB);
  auto* byte = B.CreateLoad(i8Ty, B.CreateGEP(i8Ty, p, {i}, "bp"), "byte");
  auto* xored = B.CreateXor(h, B.CreateZExt(byte, i64Ty), "xored");
  auto* nh = B.CreateMul(xored, prime, "nh");
  h->addIncoming(nh, bodyBB);
  i->addIncoming(B.CreateAdd(i, c1), bodyBB);
  B.CreateBr(headBB);
  B.SetInsertPoint(doneBB);
  B.CreateRet(h);
}

// buchar_string_hash(ptr s) -> i64 — content hash of a BucharString.
static void defineBucharStringHashBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_string_hash");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* strTy = getBucharStringStructTy(C);
  auto* hbFT = llvm::FunctionType::get(i64Ty, {ptrTy, i64Ty}, false);
  auto* hbF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_hash_bytes", hbFT).getCallee());
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* s    = W->getArg(0);
  auto* len  = B.CreateLoad(i64Ty, B.CreateStructGEP(strTy, s, 0), "len");
  auto* data = B.CreateLoad(ptrTy, B.CreateStructGEP(strTy, s, 2), "data");
  B.CreateRet(B.CreateCall(hbF, {data, len}));
}

// buchar_set_init() -> void — idempotent ARC-type registration (mirrors list).
static void defineBucharSetInitBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_set_init");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* regF  = getOrCreateBucleArcRegisterType(M, C);
  auto* descG = getOrCreateBucharSetDesc(M, C);
  auto* tidG  = getOrCreateBucharSetTypeId(M, C);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry",  W);
  auto* doRegBB = llvm::BasicBlock::Create(C, "do_reg", W);
  auto* exitBB  = llvm::BasicBlock::Create(C, "exit",   W);
  llvm::IRBuilder<> B(entryBB);
  auto* tid = B.CreateLoad(i32Ty, tidG, "tid");
  B.CreateCondBr(B.CreateICmpNE(tid, llvm::ConstantInt::get(i32Ty, 0)),
                 exitBB, doRegBB);
  B.SetInsertPoint(doRegBB);
  auto* newTid = B.CreateCall(regF, {descG}, "new_tid");
  B.CreateStore(newTid, tidG);
  B.CreateBr(exitBB);
  B.SetInsertPoint(exitBB);
  B.CreateRetVoid();
}

// buchar_set_new(i64 elemSize, i8* elemDesc, i8* keyWitness) -> i8* — empty
// ARC-managed set (buckets null, cap 0). The witnesses are installed at
// construction by lowering (S-4): elemDesc is null for POD keys.
static void defineBucharSetNewBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_set_new");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* sTy   = getBucharSetStructTy(C);
  auto* allocF = getOrCreateBucleArcAlloc(M, C);
  auto* tidG   = getOrCreateBucharSetTypeId(M, C);
  auto* initFT = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {}, false);
  auto* initF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_set_init", initFT).getCallee());
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateCall(initF, {});
  auto* tid  = B.CreateLoad(i32Ty, tidG, "tid");
  auto* self = B.CreateCall(allocF, {tid}, "set");
  auto* nullP = llvm::ConstantPointerNull::get(ptrTy);
  auto* zero  = llvm::ConstantInt::get(i64Ty, 0);
  B.CreateStore(nullP,          B.CreateStructGEP(sTy, self, 0));  // buckets
  B.CreateStore(zero,           B.CreateStructGEP(sTy, self, 1));  // count
  B.CreateStore(zero,           B.CreateStructGEP(sTy, self, 2));  // used
  B.CreateStore(zero,           B.CreateStructGEP(sTy, self, 3));  // cap
  B.CreateStore(W->getArg(0),   B.CreateStructGEP(sTy, self, 4));  // elemSize
  B.CreateStore(W->getArg(1),   B.CreateStructGEP(sTy, self, 5));  // elemDesc
  B.CreateStore(W->getArg(2),   B.CreateStructGEP(sTy, self, 6));  // keyWitness
  B.CreateRet(self);
}

// buchar_set_len(i8*) -> i64 — live element count.
static void defineBucharSetLenBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_set_len");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* sTy = getBucharSetStructTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateRet(B.CreateLoad(llvm::Type::getInt64Ty(C),
                           B.CreateStructGEP(sTy, W->getArg(0), 1)));
}

// buchar_set_capacity(i8*) -> i64 - bucket capacity for read-only iteration.
static void defineBucharSetCapacityBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_set_capacity");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* sTy = getBucharSetStructTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateRet(B.CreateLoad(llvm::Type::getInt64Ty(C),
                           B.CreateStructGEP(sTy, W->getArg(0), 3)));
}

// buchar_set_slot_state(i8* self, i64 idx) -> i64.
// Returns 0/1/2 for empty/occupied/tombstone; out-of-range reads return empty.
static void defineBucharSetSlotStateBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_set_slot_state");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharSetStructTy(C);
  auto* c0 = llvm::ConstantInt::get(i64Ty, 0);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  auto* readBB  = llvm::BasicBlock::Create(C, "read",  W);
  auto* emptyBB = llvm::BasicBlock::Create(C, "empty", W);
  llvm::IRBuilder<> B(entryBB);
  auto* self = W->getArg(0);
  auto* idx  = W->getArg(1);
  auto* cap  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 3), "cap");
  B.CreateCondBr(B.CreateICmpULT(idx, cap), readBB, emptyBB);
  B.SetInsertPoint(readBB);
  auto* buckets = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "buckets");
  auto* esz     = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 4), "esz");
  auto* stride  = bucharSetStride(B, esz);
  auto* slot    = B.CreateGEP(i8Ty, buckets, {B.CreateMul(idx, stride)}, "slot");
  auto* state   = B.CreateLoad(i8Ty, slot, "state");
  B.CreateRet(B.CreateZExt(state, i64Ty));
  B.SetInsertPoint(emptyBB);
  B.CreateRet(c0);
}

// buchar_set_slot_key(i8* self, i64 idx) -> i8*.
// Returns the inline key address for an occupied slot. The caller checks state.
static void defineBucharSetSlotKeyBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_set_slot_key");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharSetStructTy(C);
  auto* c16 = llvm::ConstantInt::get(i64Ty, 16);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* self = W->getArg(0);
  auto* idx  = W->getArg(1);
  auto* buckets = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "buckets");
  auto* esz     = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 4), "esz");
  auto* stride  = bucharSetStride(B, esz);
  auto* slot    = B.CreateGEP(i8Ty, buckets, {B.CreateMul(idx, stride)}, "slot");
  B.CreateRet(B.CreateGEP(i8Ty, slot, {c16}, "key"));
}

// buchar_set_arc_destructor(ptr) -> void - release each occupied key, free buckets.
static void defineBucharSetArcDestructorBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_set_arc_destructor");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharSetStructTy(C);
  auto* freeF = getOrCreateFree(M, C);
  auto* c0 = llvm::ConstantInt::get(i64Ty, 0);
  auto* c1 = llvm::ConstantInt::get(i64Ty, 1);
  auto* c16 = llvm::ConstantInt::get(i64Ty, 16);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  auto* headBB  = llvm::BasicBlock::Create(C, "head",  W);
  auto* bodyBB  = llvm::BasicBlock::Create(C, "body",  W);
  auto* relBB   = llvm::BasicBlock::Create(C, "rel",   W);
  auto* incBB   = llvm::BasicBlock::Create(C, "inc",   W);
  auto* freeBB  = llvm::BasicBlock::Create(C, "free",  W);
  llvm::IRBuilder<> B(entryBB);
  auto* self    = W->getArg(0);
  auto* buckets = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "buckets");
  auto* cap     = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 3), "cap");
  auto* esz     = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 4), "esz");
  auto* elemDesc = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 5), "edesc");
  auto* stride  = bucharSetStride(B, esz);
  B.CreateBr(headBB);
  B.SetInsertPoint(headBB);
  auto* i = B.CreatePHI(i64Ty, 2, "i");
  i->addIncoming(c0, entryBB);
  B.CreateCondBr(B.CreateICmpSLT(i, cap), bodyBB, freeBB);
  B.SetInsertPoint(bodyBB);
  auto* slot  = B.CreateGEP(i8Ty, buckets, {B.CreateMul(i, stride)}, "slot");
  auto* state = B.CreateLoad(i8Ty, slot, "state");
  B.CreateCondBr(B.CreateICmpEQ(state, llvm::ConstantInt::get(i8Ty, kBucharSetOccupied)),
                 relBB, incBB);
  B.SetInsertPoint(relBB);
  B.CreateCall(getElemRelease1(M, C),
               {elemDesc, B.CreateGEP(i8Ty, slot, {c16}, "key")});
  B.CreateBr(incBB);
  B.SetInsertPoint(incBB);
  i->addIncoming(B.CreateAdd(i, c1), incBB);
  B.CreateBr(headBB);
  B.SetInsertPoint(freeBB);
  B.CreateCall(freeF, {buckets});   // free(NULL) is a no-op for empty sets
  B.CreateRetVoid();
}

// buchar_set_rehash(i8* self, i64 newcap) -> void — reallocate to `newcap` slots
// (a power of two) and reinsert every occupied key by move (tombstones dropped).
static void defineBucharSetRehashBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_set_rehash");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharSetStructTy(C);
  auto* callocF = getOrCreateCalloc(M, C);
  auto* freeF   = getOrCreateFree(M, C);
  auto* memcpyF = getOrCreateMemcpy(M, C);
  auto* c0  = llvm::ConstantInt::get(i64Ty, 0);
  auto* c1  = llvm::ConstantInt::get(i64Ty, 1);
  auto* c8  = llvm::ConstantInt::get(i64Ty, 8);
  auto* c16 = llvm::ConstantInt::get(i64Ty, 16);
  auto* occ = llvm::ConstantInt::get(i8Ty, kBucharSetOccupied);
  auto* entryBB   = llvm::BasicBlock::Create(C, "entry",    W);
  auto* headBB    = llvm::BasicBlock::Create(C, "scan.head", W);
  auto* bodyBB    = llvm::BasicBlock::Create(C, "scan.body", W);
  auto* moveBB    = llvm::BasicBlock::Create(C, "move",      W);
  auto* probeBB   = llvm::BasicBlock::Create(C, "probe",     W);
  auto* nextBB    = llvm::BasicBlock::Create(C, "probe.next", W);
  auto* placeBB   = llvm::BasicBlock::Create(C, "place",     W);
  auto* incBB     = llvm::BasicBlock::Create(C, "scan.inc",  W);
  auto* doneBB    = llvm::BasicBlock::Create(C, "done",      W);
  llvm::IRBuilder<> B(entryBB);
  auto* self    = W->getArg(0);
  auto* newcap  = W->getArg(1);
  auto* oldB    = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "oldb");
  auto* count   = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 1), "count");
  auto* oldCap  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 3), "oldcap");
  auto* esz     = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 4), "esz");
  auto* stride  = bucharSetStride(B, esz);
  auto* newB    = B.CreateCall(callocF, {newcap, stride}, "newb");
  auto* newMask = B.CreateSub(newcap, c1, "newmask");
  B.CreateBr(headBB);
  // Scan the old buffer for occupied slots.
  B.SetInsertPoint(headBB);
  auto* i = B.CreatePHI(i64Ty, 2, "i");
  i->addIncoming(c0, entryBB);
  B.CreateCondBr(B.CreateICmpSLT(i, oldCap), bodyBB, doneBB);
  B.SetInsertPoint(bodyBB);
  auto* oslot  = B.CreateGEP(i8Ty, oldB, {B.CreateMul(i, stride)}, "oslot");
  auto* ostate = B.CreateLoad(i8Ty, oslot, "ostate");
  B.CreateCondBr(B.CreateICmpEQ(ostate, occ), moveBB, incBB);
  // Move one occupied key into the new buffer (linear probe; no dup check).
  B.SetInsertPoint(moveBB);
  auto* oh   = B.CreateLoad(i64Ty, B.CreateGEP(i8Ty, oslot, {c8}, "ohp"), "oh");
  auto* okey = B.CreateGEP(i8Ty, oslot, {c16}, "okey");
  auto* midx0 = B.CreateAnd(oh, newMask, "midx0");   // in moveBB → dominates the PHI edge
  B.CreateBr(probeBB);
  B.SetInsertPoint(probeBB);
  auto* idx = B.CreatePHI(i64Ty, 2, "idx");
  idx->addIncoming(midx0, moveBB);
  auto* nslot  = B.CreateGEP(i8Ty, newB, {B.CreateMul(idx, stride)}, "nslot");
  auto* nstate = B.CreateLoad(i8Ty, nslot, "nstate");
  // calloc-zeroed → an empty slot is the only non-occupied state here.
  B.CreateCondBr(B.CreateICmpEQ(nstate, occ), nextBB, placeBB);
  B.SetInsertPoint(nextBB);
  idx->addIncoming(B.CreateAnd(B.CreateAdd(idx, c1), newMask), nextBB);
  B.CreateBr(probeBB);
  B.SetInsertPoint(placeBB);
  B.CreateStore(occ, nslot);
  B.CreateStore(oh, B.CreateGEP(i8Ty, nslot, {c8}, "nhp"));
  B.CreateCall(memcpyF, {B.CreateGEP(i8Ty, nslot, {c16}, "nkey"), okey, esz});
  B.CreateBr(incBB);
  B.SetInsertPoint(incBB);
  i->addIncoming(B.CreateAdd(i, c1), incBB);
  B.CreateBr(headBB);
  B.SetInsertPoint(doneBB);
  B.CreateCall(freeF, {oldB});
  B.CreateStore(newB,   B.CreateStructGEP(sTy, self, 0));  // buckets
  B.CreateStore(count,  B.CreateStructGEP(sTy, self, 2));  // used = count (no tombs)
  B.CreateStore(newcap, B.CreateStructGEP(sTy, self, 3));  // cap
  B.CreateRetVoid();
}

// buchar_set_add(i8* self, i8* keyptr) -> i64 — 1 if newly inserted, 0 if the key
// was already present. Copies the key in with value semantics (memcpy + ARC
// copy-in), growing (grow-only) when the 0.75 load factor would be exceeded.
static void defineBucharSetAddBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_set_add");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharSetStructTy(C);
  auto* memcpyF = getOrCreateMemcpy(M, C);
  auto* rehashFT = llvm::FunctionType::get(llvm::Type::getVoidTy(C),
                                           {ptrTy, i64Ty}, false);
  auto* rehashF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_set_rehash", rehashFT).getCallee());
  auto* c0  = llvm::ConstantInt::get(i64Ty, 0);
  auto* c1  = llvm::ConstantInt::get(i64Ty, 1);
  auto* c3  = llvm::ConstantInt::get(i64Ty, 3);
  auto* c4  = llvm::ConstantInt::get(i64Ty, 4);
  auto* c8  = llvm::ConstantInt::get(i64Ty, 8);
  auto* c16 = llvm::ConstantInt::get(i64Ty, 16);
  auto* cm1 = llvm::ConstantInt::get(i64Ty, ~UINT64_C(0));  // -1 sentinel
  auto* empty = llvm::ConstantInt::get(i8Ty, kBucharSetEmpty);
  auto* tomb  = llvm::ConstantInt::get(i8Ty, kBucharSetTombstone);
  auto* occ   = llvm::ConstantInt::get(i8Ty, kBucharSetOccupied);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry",   W);
  auto* growBB  = llvm::BasicBlock::Create(C, "grow",    W);
  auto* probeBB = llvm::BasicBlock::Create(C, "probe",   W);
  auto* headBB  = llvm::BasicBlock::Create(C, "probe.head", W);
  auto* tombBB  = llvm::BasicBlock::Create(C, "tomb",    W);
  auto* occBB   = llvm::BasicBlock::Create(C, "occ",     W);
  auto* eqBB    = llvm::BasicBlock::Create(C, "occ.eq",  W);
  auto* nextBB  = llvm::BasicBlock::Create(C, "probe.next", W);
  auto* insertBB= llvm::BasicBlock::Create(C, "insert",  W);
  llvm::IRBuilder<> B(entryBB);
  auto* self   = W->getArg(0);
  auto* keyptr = W->getArg(1);
  auto* cap0   = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 3), "cap0");
  auto* used0  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 2), "used0");
  // grow when cap == 0, or when (used+1)/cap would exceed 0.75.
  auto* capZero = B.CreateICmpEQ(cap0, c0, "capzero");
  auto* over    = B.CreateICmpSGT(B.CreateMul(B.CreateAdd(used0, c1), c4),
                                  B.CreateMul(cap0, c3), "over");
  B.CreateCondBr(B.CreateOr(capZero, over), growBB, probeBB);
  B.SetInsertPoint(growBB);
  auto* dbl = B.CreateMul(cap0, llvm::ConstantInt::get(i64Ty, 2), "dbl");
  auto* newcap = B.CreateSelect(capZero, c8, dbl, "newcap");
  B.CreateCall(rehashF, {self, newcap});
  B.CreateBr(probeBB);
  // Probe (in the possibly-grown table) for the key, tracking the first tombstone.
  B.SetInsertPoint(probeBB);
  auto* kw      = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 6), "kw");
  auto* h       = bucharSetCallKeyWitness(B, C, kw, kBucharSetKeyOpHash, keyptr, nullptr, "h");
  auto* buckets = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "buckets");
  auto* cap     = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 3), "cap");
  auto* esz     = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 4), "esz");
  auto* stride  = bucharSetStride(B, esz);
  auto* mask    = B.CreateSub(cap, c1, "mask");
  auto* idx0    = B.CreateAnd(h, mask, "idx0");   // in probeBB → dominates the PHI edge
  B.CreateBr(headBB);
  B.SetInsertPoint(headBB);
  auto* idx  = B.CreatePHI(i64Ty, 3, "idx");
  auto* ftmb = B.CreatePHI(i64Ty, 3, "ftomb");   // first tombstone idx, or -1
  idx->addIncoming(idx0, probeBB);
  ftmb->addIncoming(cm1, probeBB);
  auto* slot  = B.CreateGEP(i8Ty, buckets, {B.CreateMul(idx, stride)}, "slot");
  auto* state = B.CreateLoad(i8Ty, slot, "state");
  // empty → insert here; otherwise dispatch tombstone vs occupied in tombBB.
  B.CreateCondBr(B.CreateICmpEQ(state, empty), insertBB, tombBB);
  B.SetInsertPoint(tombBB);
  auto* isTomb = B.CreateICmpEQ(state, tomb, "istomb");
  auto* tombThenBB = llvm::BasicBlock::Create(C, "tomb.mark", W);
  B.CreateCondBr(isTomb, tombThenBB, occBB);
  B.SetInsertPoint(tombThenBB);
  // Remember the first tombstone so a reused slot doesn't lengthen probes.
  auto* newFtmb = B.CreateSelect(B.CreateICmpEQ(ftmb, cm1), idx, ftmb, "newftomb");
  auto* nidxT = B.CreateAnd(B.CreateAdd(idx, c1), mask, "nidx.t");
  idx->addIncoming(nidxT, tombThenBB);
  ftmb->addIncoming(newFtmb, tombThenBB);
  B.CreateBr(headBB);
  // Occupied: compare cached hash, then the key witness EQ.
  B.SetInsertPoint(occBB);
  auto* sh = B.CreateLoad(i64Ty, B.CreateGEP(i8Ty, slot, {c8}, "shp"), "sh");
  B.CreateCondBr(B.CreateICmpEQ(sh, h), eqBB, nextBB);
  B.SetInsertPoint(eqBB);
  auto* key = B.CreateGEP(i8Ty, slot, {c16}, "key");
  auto* eq  = bucharSetCallKeyWitness(B, C, kw, kBucharSetKeyOpEq, key, keyptr, "eq");
  auto* present = B.CreateICmpNE(eq, c0, "present");
  auto* retPresentBB = llvm::BasicBlock::Create(C, "ret.present", W);
  B.CreateCondBr(present, retPresentBB, nextBB);
  B.SetInsertPoint(retPresentBB);
  B.CreateRet(c0);   // already present
  B.SetInsertPoint(nextBB);
  auto* nidx = B.CreateAnd(B.CreateAdd(idx, c1), mask, "nidx");
  idx->addIncoming(nidx, nextBB);
  ftmb->addIncoming(ftmb, nextBB);
  B.CreateBr(headBB);
  // Insert: reuse the first tombstone if we saw one, else the empty slot at idx.
  B.SetInsertPoint(insertBB);
  auto* usedTomb = B.CreateICmpNE(ftmb, cm1, "usedtomb");
  auto* pos   = B.CreateSelect(usedTomb, ftmb, idx, "pos");
  auto* pslot = B.CreateGEP(i8Ty, buckets, {B.CreateMul(pos, stride)}, "pslot");
  B.CreateStore(occ, pslot);
  B.CreateStore(h, B.CreateGEP(i8Ty, pslot, {c8}, "phash"));
  auto* pkey = B.CreateGEP(i8Ty, pslot, {c16}, "pkey");
  B.CreateCall(memcpyF, {pkey, keyptr, esz});              // shallow copy
  B.CreateCall(getElemCopyin1(M, C),
               {B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 5)), pkey});  // borrowed→owned
  B.CreateStore(B.CreateAdd(B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 1)), c1),
                B.CreateStructGEP(sTy, self, 1));   // count++
  // used++ only when filling a genuinely empty slot (a tombstone was already used).
  auto* usedNow = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 2), "usednow");
  auto* usedInc = B.CreateSelect(usedTomb, usedNow, B.CreateAdd(usedNow, c1), "usedinc");
  B.CreateStore(usedInc, B.CreateStructGEP(sTy, self, 2));
  B.CreateRet(c1);
}

// buchar_set_contains(i8* self, i8* keyptr) -> i64 — 1 if present, else 0.
static void defineBucharSetContainsBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_set_contains");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharSetStructTy(C);
  auto* c0  = llvm::ConstantInt::get(i64Ty, 0);
  auto* c1  = llvm::ConstantInt::get(i64Ty, 1);
  auto* c8  = llvm::ConstantInt::get(i64Ty, 8);
  auto* c16 = llvm::ConstantInt::get(i64Ty, 16);
  auto* empty = llvm::ConstantInt::get(i8Ty, kBucharSetEmpty);
  auto* occ   = llvm::ConstantInt::get(i8Ty, kBucharSetOccupied);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry",  W);
  auto* probeBB = llvm::BasicBlock::Create(C, "probe",  W);
  auto* headBB  = llvm::BasicBlock::Create(C, "head",   W);
  auto* occBB   = llvm::BasicBlock::Create(C, "occ",    W);
  auto* eqBB    = llvm::BasicBlock::Create(C, "eq",     W);
  auto* nextBB  = llvm::BasicBlock::Create(C, "next",   W);
  auto* miss0BB = llvm::BasicBlock::Create(C, "miss0",  W);
  llvm::IRBuilder<> B(entryBB);
  auto* self   = W->getArg(0);
  auto* keyptr = W->getArg(1);
  auto* cap    = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 3), "cap");
  B.CreateCondBr(B.CreateICmpEQ(cap, c0), miss0BB, probeBB);
  B.SetInsertPoint(miss0BB);
  B.CreateRet(c0);
  B.SetInsertPoint(probeBB);
  auto* kw      = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 6), "kw");
  auto* h       = bucharSetCallKeyWitness(B, C, kw, kBucharSetKeyOpHash, keyptr, nullptr, "h");
  auto* buckets = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "buckets");
  auto* esz     = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 4), "esz");
  auto* stride  = bucharSetStride(B, esz);
  auto* mask    = B.CreateSub(cap, c1, "mask");
  auto* idx0    = B.CreateAnd(h, mask, "idx0");   // in probeBB → dominates the PHI edge
  B.CreateBr(headBB);
  B.SetInsertPoint(headBB);
  auto* idx = B.CreatePHI(i64Ty, 2, "idx");
  idx->addIncoming(idx0, probeBB);
  auto* slot  = B.CreateGEP(i8Ty, buckets, {B.CreateMul(idx, stride)}, "slot");
  auto* state = B.CreateLoad(i8Ty, slot, "state");
  B.CreateCondBr(B.CreateICmpEQ(state, empty), miss0BB, occBB);
  B.SetInsertPoint(occBB);
  auto* isOcc = B.CreateICmpEQ(state, occ, "isocc");
  B.CreateCondBr(isOcc, eqBB, nextBB);
  B.SetInsertPoint(eqBB);
  auto* sh = B.CreateLoad(i64Ty, B.CreateGEP(i8Ty, slot, {c8}, "shp"), "sh");
  auto* hashEq = B.CreateICmpEQ(sh, h, "hasheq");
  auto* eqCallBB = llvm::BasicBlock::Create(C, "eq.call", W);
  B.CreateCondBr(hashEq, eqCallBB, nextBB);
  B.SetInsertPoint(eqCallBB);
  auto* key = B.CreateGEP(i8Ty, slot, {c16}, "key");
  auto* eq  = bucharSetCallKeyWitness(B, C, kw, kBucharSetKeyOpEq, key, keyptr, "eq");
  auto* hitBB = llvm::BasicBlock::Create(C, "hit", W);
  B.CreateCondBr(B.CreateICmpNE(eq, c0), hitBB, nextBB);
  B.SetInsertPoint(hitBB);
  B.CreateRet(c1);
  B.SetInsertPoint(nextBB);
  idx->addIncoming(B.CreateAnd(B.CreateAdd(idx, c1), mask), nextBB);
  B.CreateBr(headBB);
}

// buchar_set_remove(i8* self, i8* keyptr) -> i64 — 1 if a live key was removed
// (tombstoned), else 0. Shrink-on-remove is deferred.
static void defineBucharSetRemoveBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_set_remove");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharSetStructTy(C);
  auto* c0  = llvm::ConstantInt::get(i64Ty, 0);
  auto* c1  = llvm::ConstantInt::get(i64Ty, 1);
  auto* c8  = llvm::ConstantInt::get(i64Ty, 8);
  auto* c16 = llvm::ConstantInt::get(i64Ty, 16);
  auto* empty = llvm::ConstantInt::get(i8Ty, kBucharSetEmpty);
  auto* occ   = llvm::ConstantInt::get(i8Ty, kBucharSetOccupied);
  auto* tomb  = llvm::ConstantInt::get(i8Ty, kBucharSetTombstone);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry",  W);
  auto* probeBB = llvm::BasicBlock::Create(C, "probe",  W);
  auto* headBB  = llvm::BasicBlock::Create(C, "head",   W);
  auto* occBB   = llvm::BasicBlock::Create(C, "occ",    W);
  auto* eqBB    = llvm::BasicBlock::Create(C, "eq",     W);
  auto* delBB   = llvm::BasicBlock::Create(C, "del",    W);
  auto* nextBB  = llvm::BasicBlock::Create(C, "next",   W);
  auto* miss0BB = llvm::BasicBlock::Create(C, "miss0",  W);
  llvm::IRBuilder<> B(entryBB);
  auto* self   = W->getArg(0);
  auto* keyptr = W->getArg(1);
  auto* cap    = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 3), "cap");
  B.CreateCondBr(B.CreateICmpEQ(cap, c0), miss0BB, probeBB);
  B.SetInsertPoint(miss0BB);
  B.CreateRet(c0);
  B.SetInsertPoint(probeBB);
  auto* kw      = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 6), "kw");
  auto* h       = bucharSetCallKeyWitness(B, C, kw, kBucharSetKeyOpHash, keyptr, nullptr, "h");
  auto* buckets = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "buckets");
  auto* esz     = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 4), "esz");
  auto* elemDesc = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 5), "edesc");
  auto* stride  = bucharSetStride(B, esz);
  auto* mask    = B.CreateSub(cap, c1, "mask");
  auto* idx0    = B.CreateAnd(h, mask, "idx0");   // in probeBB → dominates the PHI edge
  B.CreateBr(headBB);
  B.SetInsertPoint(headBB);
  auto* idx = B.CreatePHI(i64Ty, 2, "idx");
  idx->addIncoming(idx0, probeBB);
  auto* slot  = B.CreateGEP(i8Ty, buckets, {B.CreateMul(idx, stride)}, "slot");
  auto* state = B.CreateLoad(i8Ty, slot, "state");
  B.CreateCondBr(B.CreateICmpEQ(state, empty), miss0BB, occBB);
  B.SetInsertPoint(occBB);
  B.CreateCondBr(B.CreateICmpEQ(state, occ), eqBB, nextBB);
  B.SetInsertPoint(eqBB);
  auto* sh = B.CreateLoad(i64Ty, B.CreateGEP(i8Ty, slot, {c8}, "shp"), "sh");
  auto* eqCallBB = llvm::BasicBlock::Create(C, "eq.call", W);
  B.CreateCondBr(B.CreateICmpEQ(sh, h), eqCallBB, nextBB);
  B.SetInsertPoint(eqCallBB);
  auto* key = B.CreateGEP(i8Ty, slot, {c16}, "key");
  auto* eq  = bucharSetCallKeyWitness(B, C, kw, kBucharSetKeyOpEq, key, keyptr, "eq");
  B.CreateCondBr(B.CreateICmpNE(eq, c0), delBB, nextBB);
  B.SetInsertPoint(delBB);
  B.CreateCall(getElemRelease1(M, C), {elemDesc, key});   // destroy owned key
  B.CreateStore(tomb, slot);                               // occupied → tombstone
  B.CreateStore(B.CreateSub(B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 1)), c1),
                B.CreateStructGEP(sTy, self, 1));           // count-- (used unchanged)
  B.CreateRet(c1);
  B.SetInsertPoint(nextBB);
  idx->addIncoming(B.CreateAnd(B.CreateAdd(idx, c1), mask), nextBB);
  B.CreateBr(headBB);
}

// buchar_set_clear(i8* self) -> void — release every live key and reset all slots
// to empty; keeps the buckets buffer and capacity.
static void defineBucharSetClearBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_set_clear");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharSetStructTy(C);
  auto* memsetF = getOrCreateMemset(M, C);
  auto* c0  = llvm::ConstantInt::get(i64Ty, 0);
  auto* c1  = llvm::ConstantInt::get(i64Ty, 1);
  auto* c16 = llvm::ConstantInt::get(i64Ty, 16);
  auto* occ = llvm::ConstantInt::get(i8Ty, kBucharSetOccupied);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  auto* headBB  = llvm::BasicBlock::Create(C, "head",  W);
  auto* bodyBB  = llvm::BasicBlock::Create(C, "body",  W);
  auto* relBB   = llvm::BasicBlock::Create(C, "rel",   W);
  auto* incBB   = llvm::BasicBlock::Create(C, "inc",   W);
  auto* wipeBB  = llvm::BasicBlock::Create(C, "wipe",  W);
  auto* skipBB  = llvm::BasicBlock::Create(C, "skip",  W);
  auto* doneBB  = llvm::BasicBlock::Create(C, "done",  W);
  llvm::IRBuilder<> B(entryBB);
  auto* self    = W->getArg(0);
  auto* buckets = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "buckets");
  auto* cap     = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 3), "cap");
  auto* esz     = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 4), "esz");
  auto* elemDesc = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 5), "edesc");
  auto* stride  = bucharSetStride(B, esz);
  B.CreateBr(headBB);
  B.SetInsertPoint(headBB);
  auto* i = B.CreatePHI(i64Ty, 2, "i");
  i->addIncoming(c0, entryBB);
  B.CreateCondBr(B.CreateICmpSLT(i, cap), bodyBB, wipeBB);
  B.SetInsertPoint(bodyBB);
  auto* slot  = B.CreateGEP(i8Ty, buckets, {B.CreateMul(i, stride)}, "slot");
  auto* state = B.CreateLoad(i8Ty, slot, "state");
  B.CreateCondBr(B.CreateICmpEQ(state, occ), relBB, incBB);
  B.SetInsertPoint(relBB);
  B.CreateCall(getElemRelease1(M, C),
               {elemDesc, B.CreateGEP(i8Ty, slot, {c16}, "key")});
  B.CreateBr(incBB);
  B.SetInsertPoint(incBB);
  i->addIncoming(B.CreateAdd(i, c1), incBB);
  B.CreateBr(headBB);
  B.SetInsertPoint(wipeBB);
  // Reset states to empty in one memset (only when a buffer exists).
  B.CreateCondBr(B.CreateICmpSGT(cap, c0), skipBB, doneBB);
  B.SetInsertPoint(skipBB);
  B.CreateCall(memsetF, {buckets, llvm::ConstantInt::get(i32Ty, 0),
                         B.CreateMul(cap, stride)});
  B.CreateBr(doneBB);
  B.SetInsertPoint(doneBB);
  B.CreateStore(c0, B.CreateStructGEP(sTy, self, 1));   // count = 0
  B.CreateStore(c0, B.CreateStructGEP(sTy, self, 2));   // used = 0
  B.CreateRetVoid();
}

// buchar_set_clone(i8* src) -> i8* — S-5: independent (deep) copy of a set. Builds
// a fresh set carrying the same elemSize/elemDesc/keyWitness, then re-adds every
// live key; buchar_set_add copies each key in by value (deep-cloning ARC keys via
// elemDesc), so the clone shares no ARC storage with the source. Signature matches
// the pointer-element copy-in op (i8* -> i8*), so buchar_elem_witness_set can use it.
static void defineBucharSetCloneBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_set_clone");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharSetStructTy(C);
  auto* newFT = llvm::FunctionType::get(ptrTy, {i64Ty, ptrTy, ptrTy}, false);
  auto* newF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_set_new", newFT).getCallee());
  auto* addFT = llvm::FunctionType::get(i64Ty, {ptrTy, ptrTy}, false);
  auto* addF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_set_add", addFT).getCallee());
  auto* c0 = llvm::ConstantInt::get(i64Ty, 0);
  auto* c1 = llvm::ConstantInt::get(i64Ty, 1);
  auto* c16 = llvm::ConstantInt::get(i64Ty, 16);
  auto* occ = llvm::ConstantInt::get(i8Ty, kBucharSetOccupied);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  auto* headBB  = llvm::BasicBlock::Create(C, "head",  W);
  auto* bodyBB  = llvm::BasicBlock::Create(C, "body",  W);
  auto* addBB   = llvm::BasicBlock::Create(C, "add",   W);
  auto* incBB   = llvm::BasicBlock::Create(C, "inc",   W);
  auto* doneBB  = llvm::BasicBlock::Create(C, "done",  W);
  llvm::IRBuilder<> B(entryBB);
  auto* src      = W->getArg(0);
  auto* elemSize = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, src, 4), "esz");
  auto* elemDesc = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, src, 5), "edesc");
  auto* keyW     = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, src, 6), "kw");
  auto* dst      = B.CreateCall(newF, {elemSize, elemDesc, keyW}, "dst");
  auto* buckets  = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, src, 0), "buckets");
  auto* cap      = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, src, 3), "cap");
  auto* stride   = bucharSetStride(B, elemSize);
  B.CreateBr(headBB);
  B.SetInsertPoint(headBB);
  auto* i = B.CreatePHI(i64Ty, 2, "i");
  i->addIncoming(c0, entryBB);
  B.CreateCondBr(B.CreateICmpSLT(i, cap), bodyBB, doneBB);
  B.SetInsertPoint(bodyBB);
  auto* slot  = B.CreateGEP(i8Ty, buckets, {B.CreateMul(i, stride)}, "slot");
  auto* state = B.CreateLoad(i8Ty, slot, "state");
  B.CreateCondBr(B.CreateICmpEQ(state, occ), addBB, incBB);
  B.SetInsertPoint(addBB);
  B.CreateCall(addF, {dst, B.CreateGEP(i8Ty, slot, {c16}, "key")});
  B.CreateBr(incBB);
  B.SetInsertPoint(incBB);
  i->addIncoming(B.CreateAdd(i, c1), incBB);
  B.CreateBr(headBB);
  B.SetInsertPoint(doneBB);
  B.CreateRet(dst);
}

// Per-kind + generic element-ARC witness markers for a set's elemDesc (field 5),
// mirroring the list/dynarray markers. Installed after buchar_set_new so an ARC
// key (string/dynarray/list/aggregate) copies-in and destroys correctly. Reuses
// the shared emitMarkElemFn / emitMarkWitnessFn definers.
static void defineBucharSetMarkBodiesIfNeeded(llvm::Module& M) {
  auto* setTy = getBucharSetStructTy(M.getContext());
  emitMarkElemFn(M, M.getFunction("buchar_set_mark_string"),   setTy, 5,
                 "buchar_elem_witness_string");
  emitMarkElemFn(M, M.getFunction("buchar_set_mark_dynarray"), setTy, 5,
                 "buchar_elem_witness_dynarray");
  emitMarkElemFn(M, M.getFunction("buchar_set_mark_list"),     setTy, 5,
                 "buchar_elem_witness_list");
  emitMarkWitnessFn(M, M.getFunction("buchar_set_mark_witness"), setTy, 5);
}

// ─────────────────────────────────────────────────────────────────────────────
// BUCHAR-5-5 S-2b: collection-leaf key helpers. A `list`/`dynarray` used as (or
// inside) a set key hashes/compares by *content*. The core set-key witness holds
// no per-element knowledge, so it delegates a collection leaf to these helpers,
// passing the element type's own `__set_key_witness_<E>` — Option 1 (delegation):
// the helper iterates the collection and indirect-calls that element witness per
// element (op 0 hash / op 1 eq). FNV-1a combine, matching the core witness.
// ─────────────────────────────────────────────────────────────────────────────

// acc = (acc ^ x) * FNV_prime.
static llvm::Value* bucharFnvCombine(llvm::IRBuilder<>& B, llvm::Value* acc, llvm::Value* x) {
  auto* prime = llvm::ConstantInt::get(B.getInt64Ty(), UINT64_C(0x100000001b3));
  return B.CreateMul(B.CreateXor(acc, x), prime);
}

// Indirect call into an element key witness `i64(i64 op, i8* a, i8* b)`.
static llvm::Value* bucharCallElemWitness(llvm::IRBuilder<>& B, llvm::LLVMContext& C,
                                          llvm::Value* wptr, int64_t op,
                                          llvm::Value* a, llvm::Value* b) {
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* ft = llvm::FunctionType::get(i64Ty, {i64Ty, ptrTy, ptrTy}, false);
  auto* nul = llvm::ConstantPointerNull::get(ptrTy);
  return B.CreateCall(ft, wptr, {llvm::ConstantInt::get(i64Ty, op), a, b ? b : nul});
}

// buchar_list_hash_with(i8* list, i8* elemWitness) -> i64.
static void defineBucharListHashWithBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_list_hash_with");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharListStructTy(C);
  auto* basis = llvm::ConstantInt::get(i64Ty, UINT64_C(0xcbf29ce484222325));
  auto* c0 = llvm::ConstantInt::get(i64Ty, 0);
  auto* c1 = llvm::ConstantInt::get(i64Ty, 1);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  auto* headBB  = llvm::BasicBlock::Create(C, "head",  W);
  auto* bodyBB  = llvm::BasicBlock::Create(C, "body",  W);
  auto* doneBB  = llvm::BasicBlock::Create(C, "done",  W);
  llvm::IRBuilder<> B(entryBB);
  auto* self = W->getArg(0);
  auto* wptr = W->getArg(1);
  auto* data = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "data");
  auto* len  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 1), "len");
  auto* esz  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 3), "esz");
  auto* acc0 = bucharFnvCombine(B, basis, len);   // fold length so [] ≠ [0]
  B.CreateBr(headBB);
  B.SetInsertPoint(headBB);
  auto* acc = B.CreatePHI(i64Ty, 2, "acc");
  auto* i   = B.CreatePHI(i64Ty, 2, "i");
  acc->addIncoming(acc0, entryBB);
  i->addIncoming(c0, entryBB);
  B.CreateCondBr(B.CreateICmpSLT(i, len), bodyBB, doneBB);
  B.SetInsertPoint(bodyBB);
  auto* ea = B.CreateGEP(i8Ty, data, {B.CreateMul(i, esz)}, "ea");
  auto* eh = bucharCallElemWitness(B, C, wptr, 0, ea, nullptr);
  acc->addIncoming(bucharFnvCombine(B, acc, eh), bodyBB);
  i->addIncoming(B.CreateAdd(i, c1), bodyBB);
  B.CreateBr(headBB);
  B.SetInsertPoint(doneBB);
  B.CreateRet(acc);
}

// buchar_list_eq_with(i8* a, i8* b, i8* elemWitness) -> i64.
static void defineBucharListEqWithBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_list_eq_with");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharListStructTy(C);
  auto* c0 = llvm::ConstantInt::get(i64Ty, 0);
  auto* c1 = llvm::ConstantInt::get(i64Ty, 1);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  auto* headBB  = llvm::BasicBlock::Create(C, "head",  W);
  auto* bodyBB  = llvm::BasicBlock::Create(C, "body",  W);
  auto* neBB    = llvm::BasicBlock::Create(C, "ne",    W);
  auto* okBB    = llvm::BasicBlock::Create(C, "ok",    W);
  auto* ret0BB  = llvm::BasicBlock::Create(C, "ret0",  W);
  llvm::IRBuilder<> B(entryBB);
  auto* a = W->getArg(0);
  auto* b = W->getArg(1);
  auto* wptr = W->getArg(2);
  auto* la = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, a, 1), "la");
  auto* lb = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, b, 1), "lb");
  auto* da = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, a, 0), "da");
  auto* db = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, b, 0), "db");
  auto* esz = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, a, 3), "esz");
  B.CreateCondBr(B.CreateICmpEQ(la, lb), headBB, ret0BB);
  B.SetInsertPoint(headBB);
  auto* i = B.CreatePHI(i64Ty, 2, "i");
  i->addIncoming(c0, entryBB);
  B.CreateCondBr(B.CreateICmpSLT(i, la), bodyBB, okBB);
  B.SetInsertPoint(bodyBB);
  auto* off = B.CreateMul(i, esz);
  auto* ea = B.CreateGEP(i8Ty, da, {off}, "ea");
  auto* eb = B.CreateGEP(i8Ty, db, {off}, "eb");
  auto* r  = bucharCallElemWitness(B, C, wptr, 1, ea, eb);
  B.CreateCondBr(B.CreateICmpNE(r, c0), neBB, ret0BB);   // equal → continue
  B.SetInsertPoint(neBB);
  i->addIncoming(B.CreateAdd(i, c1), neBB);
  B.CreateBr(headBB);
  B.SetInsertPoint(okBB);
  B.CreateRet(c1);
  B.SetInsertPoint(ret0BB);
  B.CreateRet(c0);
}

// buchar_dynarray_hash_with(i8* arr, i8* elemWitness) -> i64 — folds rank, each
// shape extent, then every flat element's witness hash.
static void defineBucharDynArrayHashWithBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_dynarray_hash_with");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharDynArrayStructTy(C);
  auto* basis = llvm::ConstantInt::get(i64Ty, UINT64_C(0xcbf29ce484222325));
  auto* c0 = llvm::ConstantInt::get(i64Ty, 0);
  auto* c1 = llvm::ConstantInt::get(i64Ty, 1);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(entryBB);
  auto* self = W->getArg(0);
  auto* wptr = W->getArg(1);
  auto* data  = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0), "data");
  auto* shape = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 1), "shape");
  auto* rank  = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 2), "rank");
  auto* esz   = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 4), "esz");
  auto* shapePtr = B.CreateBitCast(shape, ptrTy);   // i8* → treated as i64* via GEP
  // shape folding loop.
  auto* sHeadBB = llvm::BasicBlock::Create(C, "sh.head", W);
  auto* sBodyBB = llvm::BasicBlock::Create(C, "sh.body", W);
  auto* eHeadBB = llvm::BasicBlock::Create(C, "el.head", W);
  auto* eBodyBB = llvm::BasicBlock::Create(C, "el.body", W);
  auto* doneBB  = llvm::BasicBlock::Create(C, "done",    W);
  auto* acc0 = bucharFnvCombine(B, basis, rank);
  B.CreateBr(sHeadBB);
  B.SetInsertPoint(sHeadBB);
  auto* sacc = B.CreatePHI(i64Ty, 2, "sacc");
  auto* sj   = B.CreatePHI(i64Ty, 2, "sj");
  auto* prod = B.CreatePHI(i64Ty, 2, "prod");
  sacc->addIncoming(acc0, entryBB);
  sj->addIncoming(c0, entryBB);
  prod->addIncoming(c1, entryBB);
  B.CreateCondBr(B.CreateICmpSLT(sj, rank), sBodyBB, eHeadBB);
  B.SetInsertPoint(sBodyBB);
  auto* dim = B.CreateLoad(i64Ty, B.CreateGEP(i64Ty, shapePtr, {sj}, "dimp"), "dim");
  sacc->addIncoming(bucharFnvCombine(B, sacc, dim), sBodyBB);
  prod->addIncoming(B.CreateMul(prod, dim), sBodyBB);
  sj->addIncoming(B.CreateAdd(sj, c1), sBodyBB);
  B.CreateBr(sHeadBB);
  // element folding loop over the flat count (== prod at sHead exit).
  B.SetInsertPoint(eHeadBB);
  auto* acc = B.CreatePHI(i64Ty, 2, "acc");
  auto* i   = B.CreatePHI(i64Ty, 2, "i");
  acc->addIncoming(sacc, sHeadBB);
  i->addIncoming(c0, sHeadBB);
  B.CreateCondBr(B.CreateICmpSLT(i, prod), eBodyBB, doneBB);
  B.SetInsertPoint(eBodyBB);
  auto* ea = B.CreateGEP(i8Ty, data, {B.CreateMul(i, esz)}, "ea");
  auto* eh = bucharCallElemWitness(B, C, wptr, 0, ea, nullptr);
  acc->addIncoming(bucharFnvCombine(B, acc, eh), eBodyBB);
  i->addIncoming(B.CreateAdd(i, c1), eBodyBB);
  B.CreateBr(eHeadBB);
  B.SetInsertPoint(doneBB);
  B.CreateRet(acc);
}

// buchar_dynarray_eq_with(i8* a, i8* b, i8* elemWitness) -> i64 — equal rank, equal
// shape, then elementwise witness equality.
static void defineBucharDynArrayEqWithBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_dynarray_eq_with");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharDynArrayStructTy(C);
  auto* c0 = llvm::ConstantInt::get(i64Ty, 0);
  auto* c1 = llvm::ConstantInt::get(i64Ty, 1);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry",   W);
  auto* shHeadBB= llvm::BasicBlock::Create(C, "sh.head", W);
  auto* shBodyBB= llvm::BasicBlock::Create(C, "sh.body", W);
  auto* shContBB= llvm::BasicBlock::Create(C, "sh.cont", W);
  auto* elHeadBB= llvm::BasicBlock::Create(C, "el.head", W);
  auto* elBodyBB= llvm::BasicBlock::Create(C, "el.body", W);
  auto* elContBB= llvm::BasicBlock::Create(C, "el.cont", W);
  auto* okBB    = llvm::BasicBlock::Create(C, "ok",      W);
  auto* ret0BB  = llvm::BasicBlock::Create(C, "ret0",    W);
  llvm::IRBuilder<> B(entryBB);
  auto* a = W->getArg(0);
  auto* b = W->getArg(1);
  auto* wptr = W->getArg(2);
  auto* ranka = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, a, 2), "ranka");
  auto* rankb = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, b, 2), "rankb");
  auto* sha = B.CreateBitCast(B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, a, 1)), ptrTy);
  auto* shb = B.CreateBitCast(B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, b, 1)), ptrTy);
  auto* da  = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, a, 0), "da");
  auto* db  = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, b, 0), "db");
  auto* esz = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, a, 4), "esz");
  B.CreateCondBr(B.CreateICmpEQ(ranka, rankb), shHeadBB, ret0BB);
  // shape-equality loop, accumulating the flat product of a's shape.
  B.SetInsertPoint(shHeadBB);
  auto* prod = B.CreatePHI(i64Ty, 2, "prod");
  auto* sj   = B.CreatePHI(i64Ty, 2, "sj");
  prod->addIncoming(c1, entryBB);
  sj->addIncoming(c0, entryBB);
  B.CreateCondBr(B.CreateICmpSLT(sj, ranka), shBodyBB, elHeadBB);
  B.SetInsertPoint(shBodyBB);
  auto* dima = B.CreateLoad(i64Ty, B.CreateGEP(i64Ty, sha, {sj}, "dap"), "dima");
  auto* dimb = B.CreateLoad(i64Ty, B.CreateGEP(i64Ty, shb, {sj}, "dbp"), "dimb");
  B.CreateCondBr(B.CreateICmpEQ(dima, dimb), shContBB, ret0BB);
  B.SetInsertPoint(shContBB);
  prod->addIncoming(B.CreateMul(prod, dima), shContBB);
  sj->addIncoming(B.CreateAdd(sj, c1), shContBB);
  B.CreateBr(shHeadBB);
  // elementwise equality loop over the flat count.
  B.SetInsertPoint(elHeadBB);
  auto* i = B.CreatePHI(i64Ty, 2, "i");
  i->addIncoming(c0, shHeadBB);
  B.CreateCondBr(B.CreateICmpSLT(i, prod), elBodyBB, okBB);
  B.SetInsertPoint(elBodyBB);
  auto* off = B.CreateMul(i, esz);
  auto* ea = B.CreateGEP(i8Ty, da, {off}, "ea");
  auto* eb = B.CreateGEP(i8Ty, db, {off}, "eb");
  auto* r  = bucharCallElemWitness(B, C, wptr, 1, ea, eb);
  B.CreateCondBr(B.CreateICmpNE(r, c0), elContBB, ret0BB);
  B.SetInsertPoint(elContBB);
  i->addIncoming(B.CreateAdd(i, c1), elContBB);
  B.CreateBr(elHeadBB);
  B.SetInsertPoint(okBB);
  B.CreateRet(c1);
  B.SetInsertPoint(ret0BB);
  B.CreateRet(c0);
}

// ─────────────────────────────────────────────────────────────────────────────
// BUCHAR/5-8a — sparse runtime (DG-5-C)
//
// Two representations, because assembly and computation want opposite things.
//
// BucharSparseArray payload — coordinate list (COO), rank N:
//   { i8* coords, i8* values, i8* shape, i64 rank, i64 nnz, i64 cap, i64 elemSize }
//   coords   — cap * rank int64 coordinates, interleaved as coords[k*rank + d].
//              Interleaved rather than one array per axis: an entry is then one
//              contiguous run, which is what both appending and the permutation
//              step of finalisation touch. The structure-of-arrays layout the
//              concept survey prefers pays off only in a vectorised sort, which
//              is not what this phase builds.
//   values   — cap * elemSize bytes
//   shape    — rank int64 extents
//   nnz      — live entries; duplicates are legal here and merge at finalisation
//   cap      — allocated entry slots (doubling growth)
// Field indices: 0 coords, 1 values, 2 shape, 3 rank, 4 nnz, 5 cap, 6 elemSize.
//
// BucharSparseMatrix payload — compressed sparse row (CSR), rank 2:
//   { i8* rowOffsets, i8* colIndices, i8* values, i64 rows, i64 cols, i64 nnz,
//     i64 elemSize }
//   rowOffsets — rows+1 int64; row r occupies [rowOffsets[r], rowOffsets[r+1])
//   colIndices — nnz int64, ascending within each row
//   values     — nnz * elemSize bytes
// Field indices: 0 rowOffsets, 1 colIndices, 2 values, 3 rows, 4 cols, 5 nnz,
// 6 elemSize.
//
// Both payloads are ARC-managed; each destructor frees its own buffers and ARC
// frees the struct. Elements are numeric (semantics rejects anything else), so
// neither carries an element descriptor and no element-ARC walk is needed —
// unlike BucharDynArray, which must own one.
// ─────────────────────────────────────────────────────────────────────────────

static llvm::StructType* getBucharSparseArrayStructTy(llvm::LLVMContext& C) {
  if (auto* ty = llvm::StructType::getTypeByName(C, "BucharSparseArray")) return ty;
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return llvm::StructType::create(
      C, {ptrTy, ptrTy, ptrTy, i64Ty, i64Ty, i64Ty, i64Ty}, "BucharSparseArray");
}

static llvm::StructType* getBucharSparseMatrixStructTy(llvm::LLVMContext& C) {
  if (auto* ty = llvm::StructType::getTypeByName(C, "BucharSparseMatrix")) return ty;
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return llvm::StructType::create(
      C, {ptrTy, ptrTy, ptrTy, i64Ty, i64Ty, i64Ty, i64Ty}, "BucharSparseMatrix");
}

static llvm::GlobalVariable* getOrCreateBucharSparseArrayTypeId(
    llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* G = M.getNamedGlobal("kBucharSparseArrayTypeId")) return G;
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* G = new llvm::GlobalVariable(M, i32Ty, false,
                                     llvm::GlobalValue::LinkOnceODRLinkage,
                                     llvm::ConstantInt::get(i32Ty, 0),
                                     "kBucharSparseArrayTypeId");
  makeSharedTypeIdCache(M, G);
  return G;
}

static llvm::GlobalVariable* getOrCreateBucharSparseMatrixTypeId(
    llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* G = M.getNamedGlobal("kBucharSparseMatrixTypeId")) return G;
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* G = new llvm::GlobalVariable(M, i32Ty, false,
                                     llvm::GlobalValue::LinkOnceODRLinkage,
                                     llvm::ConstantInt::get(i32Ty, 0),
                                     "kBucharSparseMatrixTypeId");
  makeSharedTypeIdCache(M, G);
  return G;
}

static llvm::GlobalVariable* getOrCreateBucharSparseArrayDesc(
    llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* G = M.getNamedGlobal("kBucharSparseArrayDesc")) return G;
  auto* ptrTy  = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* i64Ty  = llvm::Type::getInt64Ty(C);
  auto* descTy = getBucleArcTypeDescStructTy(C);
  auto* null   = llvm::ConstantPointerNull::get(ptrTy);
  auto* typeNameG = getOrCreateCString(M, C, ".str.buchar_sparsearray_typename",
                                       "sparsearray");
  auto* dtorFT = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {ptrTy}, false);
  auto* dtorF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_sparsearray_arc_destructor", dtorFT).getCallee());
  auto* descVal = llvm::ConstantStruct::get(descTy,
      {typeNameG,
       llvm::ConstantInt::get(i64Ty, 56),  // sizeof(BucharSparseArray)
       dtorF, null, null, null});
  return new llvm::GlobalVariable(M, descTy, /*isConstant=*/true,
                                  llvm::GlobalValue::InternalLinkage,
                                  descVal, "kBucharSparseArrayDesc");
}

static llvm::GlobalVariable* getOrCreateBucharSparseMatrixDesc(
    llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* G = M.getNamedGlobal("kBucharSparseMatrixDesc")) return G;
  auto* ptrTy  = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* i64Ty  = llvm::Type::getInt64Ty(C);
  auto* descTy = getBucleArcTypeDescStructTy(C);
  auto* null   = llvm::ConstantPointerNull::get(ptrTy);
  auto* typeNameG = getOrCreateCString(M, C, ".str.buchar_sparsematrix_typename",
                                       "sparsematrix");
  auto* dtorFT = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {ptrTy}, false);
  auto* dtorF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_sparsematrix_arc_destructor", dtorFT).getCallee());
  auto* descVal = llvm::ConstantStruct::get(descTy,
      {typeNameG,
       llvm::ConstantInt::get(i64Ty, 56),  // sizeof(BucharSparseMatrix)
       dtorF, null, null, null});
  return new llvm::GlobalVariable(M, descTy, /*isConstant=*/true,
                                  llvm::GlobalValue::InternalLinkage,
                                  descVal, "kBucharSparseMatrixDesc");
}

// Emit the once-only ARC type registration shared by both sparse kinds.
static void defineSparseInitBody(llvm::Module& M, const char* fnName,
                                 llvm::GlobalVariable* descG,
                                 llvm::GlobalVariable* tidG) {
  llvm::Function* W = M.getFunction(fnName);
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* regF  = getOrCreateBucleArcRegisterType(M, C);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry",  W);
  auto* doRegBB = llvm::BasicBlock::Create(C, "do_reg", W);
  auto* exitBB  = llvm::BasicBlock::Create(C, "exit",   W);
  llvm::IRBuilder<> B(entryBB);
  auto* tid = B.CreateLoad(i32Ty, tidG, "tid");
  B.CreateCondBr(B.CreateICmpNE(tid, llvm::ConstantInt::get(i32Ty, 0)),
                 exitBB, doRegBB);
  B.SetInsertPoint(doRegBB);
  auto* newTid = B.CreateCall(regF, {descG}, "new_tid");
  B.CreateStore(newTid, tidG);
  B.CreateBr(exitBB);
  B.SetInsertPoint(exitBB);
  B.CreateRetVoid();
}

// Both wrappers must test for the declaration BEFORE building the descriptor:
// getOrCreate*Desc creates a global and declares the destructor as a side effect,
// so calling it unconditionally would plant a descriptor and a dangling
// destructor declaration in every module, sparse or not.
static void defineBucharSparseArrayInitBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_sparsearray_init");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  defineSparseInitBody(M, "buchar_sparsearray_init",
                       getOrCreateBucharSparseArrayDesc(M, C),
                       getOrCreateBucharSparseArrayTypeId(M, C));
}

static void defineBucharSparseMatrixInitBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_sparsematrix_init");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  defineSparseInitBody(M, "buchar_sparsematrix_init",
                       getOrCreateBucharSparseMatrixDesc(M, C),
                       getOrCreateBucharSparseMatrixTypeId(M, C));
}

// Free the three buffers at field indices 0, 1, 2 of a sparse payload. Both
// layouts deliberately put every owned pointer first, so one routine serves both.
static void defineSparseDestructorBody(llvm::Module& M, const char* fnName,
                                       llvm::StructType* sTy) {
  llvm::Function* W = M.getFunction(fnName);
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* freeF = getOrCreateFree(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* self = W->getArg(0);
  for (unsigned i = 0; i < 3; ++i) {
    auto* p = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, i));
    B.CreateCall(freeF, {p});   // free(NULL) is well-defined
  }
  B.CreateRetVoid();
}

static void defineBucharSparseArrayArcDestructorBodyIfNeeded(llvm::Module& M) {
  defineSparseDestructorBody(M, "buchar_sparsearray_arc_destructor",
                             getBucharSparseArrayStructTy(M.getContext()));
}
static void defineBucharSparseMatrixArcDestructorBodyIfNeeded(llvm::Module& M) {
  defineSparseDestructorBody(M, "buchar_sparsematrix_arc_destructor",
                             getBucharSparseMatrixStructTy(M.getContext()));
}

// buchar_sparsearray_new(i64 rank, i64 elemSize) -> i8*
// An empty COO array: no coordinates, no values, shape zero-filled.
static void defineBucharSparseArrayNewBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_sparsearray_new");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* sTy   = getBucharSparseArrayStructTy(C);
  auto* callocF = getOrCreateCalloc(M, C);
  auto* allocF  = getOrCreateBucleArcAlloc(M, C);
  auto* tidG    = getOrCreateBucharSparseArrayTypeId(M, C);
  auto* initFT  = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {}, false);
  auto* initF   = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_sparsearray_init", initFT).getCallee());
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* rank     = W->getArg(0);
  auto* elemSize = W->getArg(1);
  B.CreateCall(initF, {});
  auto* tid  = B.CreateLoad(i32Ty, tidG, "tid");
  auto* self = B.CreateCall(allocF, {tid}, "sa");
  auto* shape = B.CreateCall(callocF, {rank, llvm::ConstantInt::get(i64Ty, 8)},
                             "shape");
  auto* null = llvm::ConstantPointerNull::get(ptrTy);
  auto* zero = llvm::ConstantInt::get(i64Ty, 0);
  B.CreateStore(null,     B.CreateStructGEP(sTy, self, 0));  // coords
  B.CreateStore(null,     B.CreateStructGEP(sTy, self, 1));  // values
  B.CreateStore(shape,    B.CreateStructGEP(sTy, self, 2));
  B.CreateStore(rank,     B.CreateStructGEP(sTy, self, 3));
  B.CreateStore(zero,     B.CreateStructGEP(sTy, self, 4));  // nnz
  B.CreateStore(zero,     B.CreateStructGEP(sTy, self, 5));  // cap
  B.CreateStore(elemSize, B.CreateStructGEP(sTy, self, 6));
  B.CreateRet(self);
}

// buchar_sparsematrix_new(i64 rows, i64 cols, i64 elemSize) -> i8*
// An empty CSR matrix: rowOffsets is rows+1 zeros, which is the valid encoding of
// "every row empty" — so a freshly built matrix is already canonical, not a
// special case the readers must test for.
static void defineBucharSparseMatrixNewBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_sparsematrix_new");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* sTy   = getBucharSparseMatrixStructTy(C);
  auto* callocF = getOrCreateCalloc(M, C);
  auto* allocF  = getOrCreateBucleArcAlloc(M, C);
  auto* tidG    = getOrCreateBucharSparseMatrixTypeId(M, C);
  auto* initFT  = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {}, false);
  auto* initF   = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_sparsematrix_init", initFT).getCallee());
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* rows     = W->getArg(0);
  auto* cols     = W->getArg(1);
  auto* elemSize = W->getArg(2);
  B.CreateCall(initF, {});
  auto* tid  = B.CreateLoad(i32Ty, tidG, "tid");
  auto* self = B.CreateCall(allocF, {tid}, "sm");
  auto* one  = llvm::ConstantInt::get(i64Ty, 1);
  auto* rowOff = B.CreateCall(callocF,
      {B.CreateAdd(rows, one), llvm::ConstantInt::get(i64Ty, 8)}, "rowoff");
  auto* null = llvm::ConstantPointerNull::get(ptrTy);
  auto* zero = llvm::ConstantInt::get(i64Ty, 0);
  B.CreateStore(rowOff,   B.CreateStructGEP(sTy, self, 0));
  B.CreateStore(null,     B.CreateStructGEP(sTy, self, 1));  // colIndices
  B.CreateStore(null,     B.CreateStructGEP(sTy, self, 2));  // values
  B.CreateStore(rows,     B.CreateStructGEP(sTy, self, 3));
  B.CreateStore(cols,     B.CreateStructGEP(sTy, self, 4));
  B.CreateStore(zero,     B.CreateStructGEP(sTy, self, 5));  // nnz
  B.CreateStore(elemSize, B.CreateStructGEP(sTy, self, 6));
  B.CreateRet(self);
}

// buchar_sparsematrix_adopt(i8* rowOff, i8* colIdx, i8* vals,
//                           i64 rows, i64 cols, i64 nnz, i64 elemSize) -> i8*
//
// BUCHAR/5-8b: wrap three malloc'd CSR buffers in a fresh ARC sparsematrix,
// taking ownership of them. The sparse linear-algebra kernels (spadd, spmm)
// cannot know their result's nonzero count before they run, so they allocate
// their own buffers and hand them back; this turns that raw triple into a
// first-class value.
//
// Deliberately not built on buchar_sparsematrix_new, which callocs a rowOffsets
// array of its own — adopting means installing the caller's buffer, so a second
// allocation would leak. The destructor is the ordinary sparsematrix one: it
// frees exactly these three pointers, which is why the kernels must allocate
// them with the same malloc the runtime frees with.
static void defineBucharSparseMatrixAdoptBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_sparsematrix_adopt");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* sTy   = getBucharSparseMatrixStructTy(C);
  auto* allocF = getOrCreateBucleArcAlloc(M, C);
  auto* tidG   = getOrCreateBucharSparseMatrixTypeId(M, C);
  auto* initFT = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {}, false);
  auto* initF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_sparsematrix_init", initFT).getCallee());
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateCall(initF, {});
  auto* tid  = B.CreateLoad(i32Ty, tidG, "tid");
  auto* self = B.CreateCall(allocF, {tid}, "sm");
  for (unsigned i = 0; i < 7; ++i)
    B.CreateStore(W->getArg(i), B.CreateStructGEP(sTy, self, i));
  B.CreateRet(self);
}

// buchar_sparsearray_set_extent(i8* a, i64 dim, i64 size) -> void
static void defineBucharSparseArraySetExtentBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_sparsearray_set_extent");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* sTy   = getBucharSparseArrayStructTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* shape = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, W->getArg(0), 2),
                             "shape");
  B.CreateStore(W->getArg(2),
                B.CreateGEP(i64Ty, shape, {W->getArg(1)}, "extslot"));
  B.CreateRetVoid();
}

// Read one i64 field of a sparse payload by index — serves nnz and the two
// SparseMatrix extents, all of which are plain scalar loads.
static void defineSparseI64FieldReader(llvm::Module& M, const char* fnName,
                                       llvm::StructType* sTy, unsigned fieldIdx) {
  llvm::Function* W = M.getFunction(fnName);
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateRet(B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, W->getArg(0), fieldIdx)));
}

// buchar_sparsearray_extent(i8* a, i64 dim) -> i64
static void defineBucharSparseArrayExtentBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_sparsearray_extent");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* sTy   = getBucharSparseArrayStructTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* shape = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, W->getArg(0), 2),
                             "shape");
  B.CreateRet(B.CreateLoad(i64Ty,
      B.CreateGEP(i64Ty, shape, {W->getArg(1)}, "extslot")));
}

// buchar_sparsematrix_extent(i8* m, i64 dim) -> i64 — dim 0 rows, else cols.
static void defineBucharSparseMatrixExtentBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_sparsematrix_extent");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* sTy   = getBucharSparseMatrixStructTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* self = W->getArg(0);
  auto* isRows = B.CreateICmpEQ(W->getArg(1), llvm::ConstantInt::get(i64Ty, 0));
  auto* rows = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 3));
  auto* cols = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 4));
  B.CreateRet(B.CreateSelect(isRows, rows, cols));
}

static void defineBucharSparseArrayNnzBodyIfNeeded(llvm::Module& M) {
  defineSparseI64FieldReader(M, "buchar_sparsearray_nnz",
                             getBucharSparseArrayStructTy(M.getContext()), 4);
}
static void defineBucharSparseMatrixNnzBodyIfNeeded(llvm::Module& M) {
  defineSparseI64FieldReader(M, "buchar_sparsematrix_nnz",
                             getBucharSparseMatrixStructTy(M.getContext()), 5);
}

// buchar_sparsearray_clear(i8* a) -> void
// Drops every entry but keeps the buffers: an assembly loop that clears and
// refills should not re-pay the growth, and the shape is unchanged.
static void defineBucharSparseArrayClearBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_sparsearray_clear");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* sTy   = getBucharSparseArrayStructTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateStore(llvm::ConstantInt::get(i64Ty, 0),
                B.CreateStructGEP(sTy, W->getArg(0), 4));
  B.CreateRetVoid();
}

// buchar_sparsearray_add(i8* a, i64* idx, i8* valp) -> void
// Append one coordinate/value pair. No search and no ordering: duplicates are
// legal and merge at finalisation, which is what makes assembly O(1) per
// contribution and is the whole reason COO exists as a separate type.
// Growth doubles from 8, so a full assembly is amortised linear.
static void defineBucharSparseArrayAddBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_sparsearray_add");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharSparseArrayStructTy(C);
  auto* reallocF = getOrCreateStrFn(M, C, "realloc", ptrTy, {ptrTy, i64Ty});
  auto* memcpyF  = getOrCreateMemcpy(M, C);

  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  auto* growBB  = llvm::BasicBlock::Create(C, "grow",  W);
  auto* storeBB = llvm::BasicBlock::Create(C, "store", W);
  llvm::IRBuilder<> B(entryBB);
  auto* self = W->getArg(0);
  auto* idx  = W->getArg(1);
  auto* valp = W->getArg(2);
  auto* rank     = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 3), "rank");
  auto* nnz      = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 4), "nnz");
  auto* cap      = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 5), "cap");
  auto* elemSize = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 6), "esz");
  B.CreateCondBr(B.CreateICmpULT(nnz, cap), storeBB, growBB);

  B.SetInsertPoint(growBB);
  auto* eight = llvm::ConstantInt::get(i64Ty, 8);
  auto* two   = llvm::ConstantInt::get(i64Ty, 2);
  auto* dbl   = B.CreateMul(cap, two);
  auto* newCap = B.CreateSelect(B.CreateICmpEQ(cap, llvm::ConstantInt::get(i64Ty, 0)),
                                eight, dbl, "newcap");
  auto* oldCoords = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0));
  auto* oldValues = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 1));
  auto* newCoords = B.CreateCall(reallocF,
      {oldCoords, B.CreateMul(B.CreateMul(newCap, rank), eight)}, "ncoords");
  auto* newValues = B.CreateCall(reallocF,
      {oldValues, B.CreateMul(newCap, elemSize)}, "nvalues");
  B.CreateStore(newCoords, B.CreateStructGEP(sTy, self, 0));
  B.CreateStore(newValues, B.CreateStructGEP(sTy, self, 1));
  B.CreateStore(newCap,    B.CreateStructGEP(sTy, self, 5));
  B.CreateBr(storeBB);

  B.SetInsertPoint(storeBB);
  auto* coords = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0));
  auto* values = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 1));
  // coords[nnz*rank .. +rank) = idx[0 .. rank)
  auto* coordOff = B.CreateMul(B.CreateMul(nnz, rank), eight);
  B.CreateCall(memcpyF, {B.CreateGEP(i8Ty, coords, {coordOff}),
                         idx, B.CreateMul(rank, eight)});
  // values[nnz] = *valp
  auto* valOff = B.CreateMul(nnz, elemSize);
  B.CreateCall(memcpyF, {B.CreateGEP(i8Ty, values, {valOff}), valp, elemSize});
  B.CreateStore(B.CreateAdd(nnz, llvm::ConstantInt::get(i64Ty, 1)),
                B.CreateStructGEP(sTy, self, 4));
  B.CreateRetVoid();
}

// Copy `n` bytes from src to dst through malloc, returning the new buffer; a zero
// length yields NULL, which is exactly what an empty sparse buffer already holds.
static llvm::Value* emitSparseDupBuffer(llvm::Module& M, llvm::IRBuilder<>& B,
                                        llvm::Function* W, llvm::Value* src,
                                        llvm::Value* nbytes) {
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* mallocF = getOrCreateMalloc(M, C);
  auto* memcpyF = getOrCreateMemcpy(M, C);
  auto* doBB   = llvm::BasicBlock::Create(C, "dup", W);
  auto* joinBB = llvm::BasicBlock::Create(C, "dup_join", W);
  auto* fromBB = B.GetInsertBlock();
  auto* nonEmpty = B.CreateICmpNE(nbytes, llvm::ConstantInt::get(i64Ty, 0));
  B.CreateCondBr(nonEmpty, doBB, joinBB);
  B.SetInsertPoint(doBB);
  auto* buf = B.CreateCall(mallocF, {nbytes}, "buf");
  B.CreateCall(memcpyF, {buf, src, nbytes});
  B.CreateBr(joinBB);
  B.SetInsertPoint(joinBB);
  auto* phi = B.CreatePHI(ptrTy, 2, "dupbuf");
  phi->addIncoming(llvm::ConstantPointerNull::get(ptrTy), fromBB);
  phi->addIncoming(buf, doBB);
  return phi;
}

// buchar_sparsearray_clone(i8* src) -> i8*
// Deep copy: BUCHAR collections are value types (DG-5-N), so `var b = a` must not
// alias — two ARC-owning slots pointing at one payload would double-free.
static void defineBucharSparseArrayCloneBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_sparsearray_clone");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* sTy   = getBucharSparseArrayStructTy(C);
  auto* memcpyF = getOrCreateMemcpy(M, C);
  auto* newFT = llvm::FunctionType::get(ptrTy, {i64Ty, i64Ty}, false);
  auto* newF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_sparsearray_new", newFT).getCallee());
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* src = W->getArg(0);
  auto* rank     = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, src, 3), "rank");
  auto* nnz      = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, src, 4), "nnz");
  auto* elemSize = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, src, 6), "esz");
  auto* dst = B.CreateCall(newF, {rank, elemSize}, "dst");
  // shape: `new` already allocated rank*8 zeroed bytes, so copy over them.
  auto* srcShape = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, src, 2));
  auto* dstShape = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, dst, 2));
  B.CreateCall(memcpyF, {dstShape, srcShape,
                         B.CreateMul(rank, llvm::ConstantInt::get(i64Ty, 8))});
  auto* srcCoords = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, src, 0));
  auto* srcValues = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, src, 1));
  auto* coordBytes = B.CreateMul(B.CreateMul(nnz, rank),
                                 llvm::ConstantInt::get(i64Ty, 8));
  auto* valueBytes = B.CreateMul(nnz, elemSize);
  auto* newCoords = emitSparseDupBuffer(M, B, W, srcCoords, coordBytes);
  auto* newValues = emitSparseDupBuffer(M, B, W, srcValues, valueBytes);
  B.CreateStore(newCoords, B.CreateStructGEP(sTy, dst, 0));
  B.CreateStore(newValues, B.CreateStructGEP(sTy, dst, 1));
  B.CreateStore(nnz, B.CreateStructGEP(sTy, dst, 4));
  B.CreateStore(nnz, B.CreateStructGEP(sTy, dst, 5));  // cap == nnz, exact fit
  B.CreateRet(dst);
}

// buchar_sparsematrix_clone(i8* src) -> i8*
static void defineBucharSparseMatrixCloneBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_sparsematrix_clone");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* sTy   = getBucharSparseMatrixStructTy(C);
  auto* memcpyF = getOrCreateMemcpy(M, C);
  auto* newFT = llvm::FunctionType::get(ptrTy, {i64Ty, i64Ty, i64Ty}, false);
  auto* newF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_sparsematrix_new", newFT).getCallee());
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* src = W->getArg(0);
  auto* rows     = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, src, 3), "rows");
  auto* cols     = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, src, 4), "cols");
  auto* nnz      = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, src, 5), "nnz");
  auto* elemSize = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, src, 6), "esz");
  auto* dst = B.CreateCall(newF, {rows, cols, elemSize}, "dst");
  // rowOffsets: `new` allocated (rows+1)*8 zeroed bytes; copy over them.
  auto* srcRowOff = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, src, 0));
  auto* dstRowOff = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, dst, 0));
  B.CreateCall(memcpyF, {dstRowOff, srcRowOff,
      B.CreateMul(B.CreateAdd(rows, llvm::ConstantInt::get(i64Ty, 1)),
                  llvm::ConstantInt::get(i64Ty, 8))});
  auto* srcCols   = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, src, 1));
  auto* srcValues = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, src, 2));
  auto* newCols = emitSparseDupBuffer(M, B, W, srcCols,
                      B.CreateMul(nnz, llvm::ConstantInt::get(i64Ty, 8)));
  auto* newValues = emitSparseDupBuffer(M, B, W, srcValues,
                      B.CreateMul(nnz, elemSize));
  B.CreateStore(newCols,   B.CreateStructGEP(sTy, dst, 1));
  B.CreateStore(newValues, B.CreateStructGEP(sTy, dst, 2));
  B.CreateStore(nnz,       B.CreateStructGEP(sTy, dst, 5));
  B.CreateRet(dst);
}

// buchar_sparsematrix_finalize(i8* coo, i64 rows, i64 cols, i64 isFloat) -> i8*
//
// COO → CSR. The defined semantics of the conversion (DG-5-C): validate
// coordinates, sort, merge duplicates by summation, drop explicit zeros.
//
// `isFloat` is not redundant with elemSize: merging duplicates *adds* values, and
// i64 and f64 are both eight bytes, so the width cannot tell `add` from `fadd`.
// The element type is known at compile time, so the caller passes the tag.
//
// Shape: counting sort by row (O(nnz)), then an insertion sort by column within
// each row. Per-row insertion is O(nnz_r^2), which is the right trade for the FEM
// case this exists to serve — rows hold tens of entries, and the alternative is a
// general sort with far more IR to get wrong. Compaction is in place: the write
// cursor never overtakes the read cursor, because merging and zero-dropping only
// ever remove entries.
static void defineBucharSparseMatrixFinalizeBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_sparsematrix_finalize");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* f64Ty = llvm::Type::getDoubleTy(C);
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* cooTy = getBucharSparseArrayStructTy(C);
  auto* csrTy = getBucharSparseMatrixStructTy(C);
  auto* callocF = getOrCreateCalloc(M, C);
  auto* freeF   = getOrCreateFree(M, C);
  auto* memcpyF = getOrCreateMemcpy(M, C);
  auto* newFT = llvm::FunctionType::get(ptrTy, {i64Ty, i64Ty, i64Ty}, false);
  auto* newF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_sparsematrix_new", newFT).getCallee());
  auto* oobF = getOrCreateStrFn(M, C, "buchar_sparse_coord_error",
                                llvm::Type::getVoidTy(C), {});

  auto* zero = llvm::ConstantInt::get(i64Ty, 0);
  auto* one  = llvm::ConstantInt::get(i64Ty, 1);
  auto* eight = llvm::ConstantInt::get(i64Ty, 8);

  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(entryBB);
  auto* coo  = W->getArg(0);
  auto* rows = W->getArg(1);
  auto* cols = W->getArg(2);
  auto* isFloat = W->getArg(3);
  auto* elemSize = B.CreateLoad(i64Ty, B.CreateStructGEP(cooTy, coo, 6), "esz");
  auto* nnz = B.CreateLoad(i64Ty, B.CreateStructGEP(cooTy, coo, 4), "nnz");
  auto* dst = B.CreateCall(newF, {rows, cols, elemSize}, "dst");
  auto* srcCoords = B.CreateLoad(ptrTy, B.CreateStructGEP(cooTy, coo, 0));
  auto* srcValues = B.CreateLoad(ptrTy, B.CreateStructGEP(cooTy, coo, 1));
  auto* rowOff = B.CreateLoad(ptrTy, B.CreateStructGEP(csrTy, dst, 0));

  auto* emptyBB = llvm::BasicBlock::Create(C, "empty", W);
  auto* workBB  = llvm::BasicBlock::Create(C, "work",  W);
  B.CreateCondBr(B.CreateICmpEQ(nnz, zero), emptyBB, workBB);
  B.SetInsertPoint(emptyBB);
  B.CreateRet(dst);
  B.SetInsertPoint(workBB);

  // Small helper: emit a counted loop over [0, n) and return the induction PHI,
  // leaving the builder positioned in the body. `latch` receives the block to
  // branch back from; caller fills the body then calls the returned closure.
  struct Loop { llvm::PHINode* iv; llvm::BasicBlock* body; llvm::BasicBlock* exit; };
  auto beginLoop = [&](llvm::Value* n, const char* nm) -> Loop {
    auto* head = llvm::BasicBlock::Create(C, std::string(nm) + ".head", W);
    auto* body = llvm::BasicBlock::Create(C, std::string(nm) + ".body", W);
    auto* exit = llvm::BasicBlock::Create(C, std::string(nm) + ".exit", W);
    auto* pre = B.GetInsertBlock();
    B.CreateBr(head);
    B.SetInsertPoint(head);
    auto* iv = B.CreatePHI(i64Ty, 2, nm);
    iv->addIncoming(zero, pre);
    B.CreateCondBr(B.CreateICmpSLT(iv, n), body, exit);
    B.SetInsertPoint(body);
    return {iv, body, exit};
  };
  auto endLoop = [&](Loop& L) {
    auto* cur = B.GetInsertBlock();
    auto* next = B.CreateAdd(L.iv, one);
    L.iv->addIncoming(next, cur);
    B.CreateBr(L.iv->getParent());
    B.SetInsertPoint(L.exit);
  };

  auto coordAt = [&](llvm::Value* k, int which) {
    auto* off = B.CreateMul(B.CreateAdd(B.CreateMul(k, llvm::ConstantInt::get(i64Ty, 2)),
                                        llvm::ConstantInt::get(i64Ty, which)), eight);
    return B.CreateLoad(i64Ty, B.CreateGEP(i8Ty, srcCoords, {off}));
  };

  // Pass 1 — count entries per row into rowOff[r+1], validating coordinates.
  {
    Loop L = beginLoop(nnz, "count");
    auto* r = coordAt(L.iv, 0);
    auto* c = coordAt(L.iv, 1);
    auto* badBB = llvm::BasicBlock::Create(C, "badcoord", W);
    auto* okBB  = llvm::BasicBlock::Create(C, "coordok", W);
    auto* rBad = B.CreateOr(B.CreateICmpSLT(r, zero), B.CreateICmpSGE(r, rows));
    auto* cBad = B.CreateOr(B.CreateICmpSLT(c, zero), B.CreateICmpSGE(c, cols));
    B.CreateCondBr(B.CreateOr(rBad, cBad), badBB, okBB);
    B.SetInsertPoint(badBB);
    B.CreateCall(oobF, {});
    B.CreateUnreachable();
    B.SetInsertPoint(okBB);
    auto* slot = B.CreateGEP(i8Ty, rowOff, {B.CreateMul(B.CreateAdd(r, one), eight)});
    B.CreateStore(B.CreateAdd(B.CreateLoad(i64Ty, slot), one), slot);
    endLoop(L);
  }
  // Pass 2 — prefix sum, so rowOff[r] is where row r begins.
  {
    Loop L = beginLoop(rows, "prefix");
    auto* i = B.CreateAdd(L.iv, one);
    auto* cur  = B.CreateGEP(i8Ty, rowOff, {B.CreateMul(i, eight)});
    auto* prev = B.CreateGEP(i8Ty, rowOff, {B.CreateMul(L.iv, eight)});
    B.CreateStore(B.CreateAdd(B.CreateLoad(i64Ty, cur), B.CreateLoad(i64Ty, prev)),
                  cur);
    endLoop(L);
  }
  // Scatter into freshly allocated column/value buffers, using a cursor copy.
  auto* colBuf = B.CreateCall(callocF, {nnz, eight}, "colbuf");
  auto* valBuf = B.CreateCall(callocF, {nnz, elemSize}, "valbuf");
  auto* cursor = B.CreateCall(callocF, {B.CreateAdd(rows, one), eight}, "cursor");
  B.CreateCall(memcpyF, {cursor, rowOff,
                         B.CreateMul(B.CreateAdd(rows, one), eight)});
  {
    Loop L = beginLoop(nnz, "scatter");
    auto* r = coordAt(L.iv, 0);
    auto* c = coordAt(L.iv, 1);
    auto* cslot = B.CreateGEP(i8Ty, cursor, {B.CreateMul(r, eight)});
    auto* p = B.CreateLoad(i64Ty, cslot);
    B.CreateStore(B.CreateAdd(p, one), cslot);
    B.CreateStore(c, B.CreateGEP(i8Ty, colBuf, {B.CreateMul(p, eight)}));
    B.CreateCall(memcpyF, {B.CreateGEP(i8Ty, valBuf, {B.CreateMul(p, elemSize)}),
                           B.CreateGEP(i8Ty, srcValues,
                                       {B.CreateMul(L.iv, elemSize)}),
                           elemSize});
    endLoop(L);
  }

  // Per row: insertion-sort by column, then merge duplicates and drop zeros,
  // compacting into a global write cursor. newOff is built alongside.
  auto* newOff = B.CreateCall(callocF, {B.CreateAdd(rows, one), eight}, "newoff");
  auto* wSlot = B.CreateAlloca(i64Ty, nullptr, "w");
  B.CreateStore(zero, wSlot);
  auto loadVal = [&](llvm::Value* buf, llvm::Value* i) -> llvm::Value* {
    return B.CreateLoad(f64Ty, B.CreateGEP(i8Ty, buf, {B.CreateMul(i, elemSize)}));
  };
  {
    Loop R = beginLoop(rows, "row");
    auto* rowStart = B.CreateLoad(i64Ty,
        B.CreateGEP(i8Ty, rowOff, {B.CreateMul(R.iv, eight)}));
    auto* rowEnd = B.CreateLoad(i64Ty,
        B.CreateGEP(i8Ty, rowOff, {B.CreateMul(B.CreateAdd(R.iv, one), eight)}));
    B.CreateStore(B.CreateLoad(i64Ty, wSlot),
                  B.CreateGEP(i8Ty, newOff, {B.CreateMul(R.iv, eight)}));
    auto* len = B.CreateSub(rowEnd, rowStart);

    // Insertion sort [rowStart, rowEnd) by column.
    {
      Loop I = beginLoop(len, "ins");
      auto* i = B.CreateAdd(rowStart, I.iv);
      auto* jSlot = B.CreateAlloca(i64Ty, nullptr, "j");
      B.CreateStore(i, jSlot);
      auto* wh = llvm::BasicBlock::Create(C, "ins.wh", W);
      auto* wb = llvm::BasicBlock::Create(C, "ins.wb", W);
      auto* we = llvm::BasicBlock::Create(C, "ins.we", W);
      B.CreateBr(wh);
      B.SetInsertPoint(wh);
      auto* j = B.CreateLoad(i64Ty, jSlot);
      auto* gt = B.CreateICmpSGT(j, rowStart);
      auto* jm1 = B.CreateSub(j, one);
      auto* cj  = B.CreateLoad(i64Ty, B.CreateGEP(i8Ty, colBuf, {B.CreateMul(j, eight)}));
      auto* cjm = B.CreateLoad(i64Ty, B.CreateGEP(i8Ty, colBuf, {B.CreateMul(jm1, eight)}));
      B.CreateCondBr(B.CreateAnd(gt, B.CreateICmpSLT(cj, cjm)), wb, we);
      B.SetInsertPoint(wb);
      // swap columns and values at j-1, j
      B.CreateStore(cjm, B.CreateGEP(i8Ty, colBuf, {B.CreateMul(j, eight)}));
      B.CreateStore(cj,  B.CreateGEP(i8Ty, colBuf, {B.CreateMul(jm1, eight)}));
      auto* vj  = loadVal(valBuf, j);
      auto* vjm = loadVal(valBuf, jm1);
      B.CreateStore(vjm, B.CreateGEP(i8Ty, valBuf, {B.CreateMul(j, elemSize)}));
      B.CreateStore(vj,  B.CreateGEP(i8Ty, valBuf, {B.CreateMul(jm1, elemSize)}));
      B.CreateStore(jm1, jSlot);
      B.CreateBr(wh);
      B.SetInsertPoint(we);
      endLoop(I);
    }
    // Merge equal columns by summation, dropping zeros, compacting to w.
    {
      Loop K = beginLoop(len, "merge");
      auto* k = B.CreateAdd(rowStart, K.iv);
      auto* ck = B.CreateLoad(i64Ty, B.CreateGEP(i8Ty, colBuf, {B.CreateMul(k, eight)}));
      auto* vk = loadVal(valBuf, k);
      auto* w  = B.CreateLoad(i64Ty, wSlot);
      auto* rowW0 = B.CreateLoad(i64Ty,
          B.CreateGEP(i8Ty, newOff, {B.CreateMul(R.iv, eight)}));
      auto* mergeBB = llvm::BasicBlock::Create(C, "mg.same", W);
      auto* freshBB = llvm::BasicBlock::Create(C, "mg.new",  W);
      auto* doneBB  = llvm::BasicBlock::Create(C, "mg.done", W);
      auto* wm1 = B.CreateSub(w, one);
      auto* hasPrev = B.CreateICmpSGT(w, rowW0);
      auto* prevCol = B.CreateLoad(i64Ty,
          B.CreateGEP(i8Ty, colBuf, {B.CreateMul(B.CreateSelect(hasPrev, wm1, zero), eight)}));
      B.CreateCondBr(B.CreateAnd(hasPrev, B.CreateICmpEQ(prevCol, ck)),
                     mergeBB, freshBB);
      B.SetInsertPoint(mergeBB);
      auto* prevV = loadVal(valBuf, wm1);
      auto* sumF = B.CreateFAdd(prevV, vk);
      auto* sumI = B.CreateBitCast(
          B.CreateAdd(B.CreateBitCast(prevV, i64Ty), B.CreateBitCast(vk, i64Ty)),
          f64Ty);
      auto* sum = B.CreateSelect(B.CreateICmpNE(isFloat, zero), sumF, sumI);
      B.CreateStore(sum, B.CreateGEP(i8Ty, valBuf, {B.CreateMul(wm1, elemSize)}));
      B.CreateBr(doneBB);
      B.SetInsertPoint(freshBB);
      B.CreateStore(ck, B.CreateGEP(i8Ty, colBuf, {B.CreateMul(w, eight)}));
      B.CreateStore(vk, B.CreateGEP(i8Ty, valBuf, {B.CreateMul(w, elemSize)}));
      B.CreateStore(B.CreateAdd(w, one), wSlot);
      B.CreateBr(doneBB);
      B.SetInsertPoint(doneBB);
      endLoop(K);
    }
    // Drop trailing explicit zeros produced by cancellation in this row.
    {
      auto* rowW0 = B.CreateLoad(i64Ty,
          B.CreateGEP(i8Ty, newOff, {B.CreateMul(R.iv, eight)}));
      auto* wEnd = B.CreateLoad(i64Ty, wSlot);
      auto* keepSlot = B.CreateAlloca(i64Ty, nullptr, "keep");
      B.CreateStore(rowW0, keepSlot);
      Loop Z = beginLoop(B.CreateSub(wEnd, rowW0), "zdrop");
      auto* p = B.CreateAdd(rowW0, Z.iv);
      auto* v = loadVal(valBuf, p);
      auto* isZeroF = B.CreateFCmpOEQ(v, llvm::ConstantFP::get(f64Ty, 0.0));
      auto* isZeroI = B.CreateICmpEQ(B.CreateBitCast(v, i64Ty), zero);
      auto* isZ = B.CreateSelect(B.CreateICmpNE(isFloat, zero), isZeroF, isZeroI);
      auto* keepBB = llvm::BasicBlock::Create(C, "z.keep", W);
      auto* skipBB = llvm::BasicBlock::Create(C, "z.skip", W);
      B.CreateCondBr(isZ, skipBB, keepBB);
      B.SetInsertPoint(keepBB);
      auto* kp = B.CreateLoad(i64Ty, keepSlot);
      auto* cp = B.CreateLoad(i64Ty, B.CreateGEP(i8Ty, colBuf, {B.CreateMul(p, eight)}));
      B.CreateStore(cp, B.CreateGEP(i8Ty, colBuf, {B.CreateMul(kp, eight)}));
      B.CreateStore(v,  B.CreateGEP(i8Ty, valBuf, {B.CreateMul(kp, elemSize)}));
      B.CreateStore(B.CreateAdd(kp, one), keepSlot);
      B.CreateBr(skipBB);
      B.SetInsertPoint(skipBB);
      endLoop(Z);
      B.CreateStore(B.CreateLoad(i64Ty, keepSlot), wSlot);
    }
    endLoop(R);
  }
  auto* total = B.CreateLoad(i64Ty, wSlot);
  B.CreateStore(total, B.CreateGEP(i8Ty, newOff, {B.CreateMul(rows, eight)}));
  B.CreateCall(memcpyF, {rowOff, newOff,
                         B.CreateMul(B.CreateAdd(rows, one), eight)});
  B.CreateCall(freeF, {newOff});
  B.CreateCall(freeF, {cursor});
  B.CreateStore(colBuf, B.CreateStructGEP(csrTy, dst, 1));
  B.CreateStore(valBuf, B.CreateStructGEP(csrTy, dst, 2));
  B.CreateStore(total,  B.CreateStructGEP(csrTy, dst, 5));
  B.CreateRet(dst);
}

// buchar_sparsematrix_find(i8* m, i64 r, i64 c) -> i64
// Index into colIndices/values of entry (r,c), or -1 when it is not stored.
// Binary search within the row, which the finalised column order makes valid:
// O(log nnz_r). Coordinates outside the shape are a fault, not an implicit zero —
// asking for A[9,9] of a 4x4 is a bug, whereas asking for an unstored A[1,2] is
// the ordinary case and answers zero.
static void defineBucharSparseMatrixFindBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_sparsematrix_find");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharSparseMatrixStructTy(C);
  auto* oobF  = getOrCreateStrFn(M, C, "buchar_sparse_index_error",
                                 llvm::Type::getVoidTy(C), {i64Ty, i64Ty});
  auto* zero = llvm::ConstantInt::get(i64Ty, 0);
  auto* one  = llvm::ConstantInt::get(i64Ty, 1);
  auto* eight = llvm::ConstantInt::get(i64Ty, 8);

  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  auto* badBB   = llvm::BasicBlock::Create(C, "bad", W);
  auto* okBB    = llvm::BasicBlock::Create(C, "ok", W);
  auto* headBB  = llvm::BasicBlock::Create(C, "bs.head", W);
  auto* bodyBB  = llvm::BasicBlock::Create(C, "bs.body", W);
  auto* ltBB    = llvm::BasicBlock::Create(C, "bs.lt", W);
  auto* geBB    = llvm::BasicBlock::Create(C, "bs.ge", W);
  auto* hitBB   = llvm::BasicBlock::Create(C, "bs.hit", W);
  auto* contBB  = llvm::BasicBlock::Create(C, "bs.cont", W);
  auto* missBB  = llvm::BasicBlock::Create(C, "bs.miss", W);

  llvm::IRBuilder<> B(entryBB);
  auto* self = W->getArg(0);
  auto* r = W->getArg(1);
  auto* c = W->getArg(2);
  auto* rows = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 3));
  auto* cols = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 4));
  auto* rBad = B.CreateOr(B.CreateICmpSLT(r, zero), B.CreateICmpSGE(r, rows));
  auto* cBad = B.CreateOr(B.CreateICmpSLT(c, zero), B.CreateICmpSGE(c, cols));
  B.CreateCondBr(B.CreateOr(rBad, cBad), badBB, okBB);
  B.SetInsertPoint(badBB);
  B.CreateCall(oobF, {r, c});
  B.CreateUnreachable();

  B.SetInsertPoint(okBB);
  auto* rowOff = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0));
  auto* colIdx = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 1));
  auto* lo0 = B.CreateLoad(i64Ty, B.CreateGEP(i8Ty, rowOff, {B.CreateMul(r, eight)}));
  auto* hi0 = B.CreateLoad(i64Ty,
      B.CreateGEP(i8Ty, rowOff, {B.CreateMul(B.CreateAdd(r, one), eight)}));
  B.CreateBr(headBB);

  B.SetInsertPoint(headBB);
  auto* lo = B.CreatePHI(i64Ty, 2, "lo");
  auto* hi = B.CreatePHI(i64Ty, 2, "hi");
  lo->addIncoming(lo0, okBB);
  hi->addIncoming(hi0, okBB);
  B.CreateCondBr(B.CreateICmpSLT(lo, hi), bodyBB, missBB);

  B.SetInsertPoint(bodyBB);
  auto* mid = B.CreateAdd(lo, B.CreateSDiv(B.CreateSub(hi, lo),
                                           llvm::ConstantInt::get(i64Ty, 2)));
  auto* cm = B.CreateLoad(i64Ty, B.CreateGEP(i8Ty, colIdx, {B.CreateMul(mid, eight)}));
  B.CreateCondBr(B.CreateICmpEQ(cm, c), hitBB, contBB);
  B.SetInsertPoint(hitBB);
  B.CreateRet(mid);
  B.SetInsertPoint(contBB);
  B.CreateCondBr(B.CreateICmpSLT(cm, c), ltBB, geBB);
  B.SetInsertPoint(ltBB);
  lo->addIncoming(B.CreateAdd(mid, one), ltBB);
  hi->addIncoming(hi, ltBB);
  B.CreateBr(headBB);
  B.SetInsertPoint(geBB);
  lo->addIncoming(lo, geBB);
  hi->addIncoming(mid, geBB);
  B.CreateBr(headBB);

  B.SetInsertPoint(missBB);
  B.CreateRet(llvm::ConstantInt::get(i64Ty, -1));
}

// buchar_sparsematrix_entry_at(i8* m, i64 idx, i8* out, i8* rowOut) -> i64
// Copy CSR stored entry `idx` into `out`, write its row coordinate to rowOut,
// and return its column coordinate. The value is copied deliberately: ordinary
// sparse foreach is by-value and must not create a writable alias into the
// finalised matrix. A binary search over row offsets locates the row without
// scanning dense coordinates; idx is internal and already bounded by `.nnz`.
static void defineBucharSparseMatrixEntryAtBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_sparsematrix_entry_at");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharSparseMatrixStructTy(C);
  auto* memcpyF = getOrCreateMemcpy(M, C);
  auto* zero  = llvm::ConstantInt::get(i64Ty, 0);
  auto* one   = llvm::ConstantInt::get(i64Ty, 1);
  auto* eight = llvm::ConstantInt::get(i64Ty, 8);

  auto* entryBB  = llvm::BasicBlock::Create(C, "entry", W);
  auto* headBB   = llvm::BasicBlock::Create(C, "row.head", W);
  auto* bodyBB   = llvm::BasicBlock::Create(C, "row.body", W);
  auto* advanceBB = llvm::BasicBlock::Create(C, "row.advance", W);
  auto* shrinkBB = llvm::BasicBlock::Create(C, "row.shrink", W);
  auto* doneBB   = llvm::BasicBlock::Create(C, "row.done", W);

  llvm::IRBuilder<> B(entryBB);
  auto* self = W->getArg(0);
  auto* idx = W->getArg(1);
  auto* out = W->getArg(2);
  auto* rowOut = W->getArg(3);
  auto* rows = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 3));
  auto* rowOff = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 0));
  B.CreateBr(headBB);

  B.SetInsertPoint(headBB);
  auto* lo = B.CreatePHI(i64Ty, 3, "lo");
  auto* hi = B.CreatePHI(i64Ty, 3, "hi");
  lo->addIncoming(zero, entryBB);
  hi->addIncoming(rows, entryBB);
  B.CreateCondBr(B.CreateICmpSLT(lo, hi), bodyBB, doneBB);

  B.SetInsertPoint(bodyBB);
  auto* mid = B.CreateAdd(lo, B.CreateSDiv(B.CreateSub(hi, lo),
                                           llvm::ConstantInt::get(i64Ty, 2)));
  auto* nextRow = B.CreateAdd(mid, one);
  auto* nextOff = B.CreateLoad(
      i64Ty, B.CreateGEP(i8Ty, rowOff, {B.CreateMul(nextRow, eight)}));
  B.CreateCondBr(B.CreateICmpSLE(nextOff, idx), advanceBB, shrinkBB);

  B.SetInsertPoint(advanceBB);
  auto* advancedLo = B.CreateAdd(mid, one);
  B.CreateBr(headBB);
  lo->addIncoming(advancedLo, advanceBB);
  hi->addIncoming(hi, advanceBB);

  B.SetInsertPoint(shrinkBB);
  B.CreateBr(headBB);
  lo->addIncoming(lo, shrinkBB);
  hi->addIncoming(mid, shrinkBB);

  B.SetInsertPoint(doneBB);
  B.CreateStore(lo, rowOut);
  auto* colIdx = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 1));
  auto* col = B.CreateLoad(
      i64Ty, B.CreateGEP(i8Ty, colIdx, {B.CreateMul(idx, eight)}));
  auto* values = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 2));
  auto* elemSize = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 6));
  B.CreateCall(memcpyF, {out, B.CreateGEP(i8Ty, values,
                                          {B.CreateMul(idx, elemSize)}),
                         elemSize});
  B.CreateRet(col);
}

// buchar_sparsematrix_get(i8* m, i64 r, i64 c, i8* out) -> void
// Copy the stored value into `out`, or zero it when the coordinate is not stored.
// Byte-width generic, so one entry point serves every numeric element type.
static void defineBucharSparseMatrixGetBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_sparsematrix_get");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharSparseMatrixStructTy(C);
  auto* memcpyF = getOrCreateMemcpy(M, C);
  auto* memsetF = getOrCreateMemset(M, C);
  auto* findFT = llvm::FunctionType::get(i64Ty, {ptrTy, i64Ty, i64Ty}, false);
  auto* findF = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_sparsematrix_find", findFT).getCallee());
  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  auto* hitBB   = llvm::BasicBlock::Create(C, "hit", W);
  auto* zeroBB  = llvm::BasicBlock::Create(C, "zero", W);
  llvm::IRBuilder<> B(entryBB);
  auto* self = W->getArg(0);
  auto* out  = W->getArg(3);
  auto* elemSize = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 6));
  auto* idx = B.CreateCall(findF, {self, W->getArg(1), W->getArg(2)}, "idx");
  B.CreateCondBr(B.CreateICmpSGE(idx, llvm::ConstantInt::get(i64Ty, 0)),
                 hitBB, zeroBB);
  B.SetInsertPoint(hitBB);
  auto* values = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 2));
  B.CreateCall(memcpyF, {out, B.CreateGEP(i8Ty, values,
                                          {B.CreateMul(idx, elemSize)}), elemSize});
  B.CreateRetVoid();
  B.SetInsertPoint(zeroBB);
  B.CreateCall(memsetF, {out, llvm::ConstantInt::get(i32Ty, 0), elemSize});
  B.CreateRetVoid();
}

// buchar_sparsematrix_update(i8* m, i64 r, i64 c, i8* valp) -> void
// Overwrite an already-stored value. A coordinate that is not stored is a fault:
// creating one would change the structure, which a finalised matrix does not do.
static void defineBucharSparseMatrixUpdateBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_sparsematrix_update");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
  auto* sTy   = getBucharSparseMatrixStructTy(C);
  auto* memcpyF = getOrCreateMemcpy(M, C);
  auto* absentF = getOrCreateStrFn(M, C, "buchar_sparse_absent_error",
                                   llvm::Type::getVoidTy(C), {i64Ty, i64Ty});
  auto* findFT = llvm::FunctionType::get(i64Ty, {ptrTy, i64Ty, i64Ty}, false);
  auto* findF = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_sparsematrix_find", findFT).getCallee());
  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  auto* hitBB   = llvm::BasicBlock::Create(C, "hit", W);
  auto* missBB  = llvm::BasicBlock::Create(C, "miss", W);
  llvm::IRBuilder<> B(entryBB);
  auto* self = W->getArg(0);
  auto* r = W->getArg(1);
  auto* c = W->getArg(2);
  auto* elemSize = B.CreateLoad(i64Ty, B.CreateStructGEP(sTy, self, 6));
  auto* idx = B.CreateCall(findF, {self, r, c}, "idx");
  B.CreateCondBr(B.CreateICmpSGE(idx, llvm::ConstantInt::get(i64Ty, 0)),
                 hitBB, missBB);
  B.SetInsertPoint(hitBB);
  auto* values = B.CreateLoad(ptrTy, B.CreateStructGEP(sTy, self, 2));
  B.CreateCall(memcpyF, {B.CreateGEP(i8Ty, values, {B.CreateMul(idx, elemSize)}),
                         W->getArg(3), elemSize});
  B.CreateRetVoid();
  B.SetInsertPoint(missBB);
  B.CreateCall(absentF, {r, c});
  B.CreateUnreachable();
}

// buchar_sparse_index_error(i64 r, i64 c) -> void
static void defineBucharSparseIndexErrorBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_sparse_index_error");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* fmtG = getOrCreateCString(M, C, ".fmt.buchar.sparse.index",
      "sparsematrix index [%lld, %lld] out of range\n");
  B.CreateCall(getOrCreatePrintf(M, C),
               {cStringPtr(B, fmtG), W->getArg(0), W->getArg(1)});
  B.CreateCall(getOrCreateExitFn(M, C), {llvm::ConstantInt::get(i32Ty, 1)});
  B.CreateUnreachable();
}

// buchar_sparse_absent_error(i64 r, i64 c) -> void
static void defineBucharSparseAbsentErrorBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_sparse_absent_error");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* fmtG = getOrCreateCString(M, C, ".fmt.buchar.sparse.absent",
      "sparsematrix .update at [%lld, %lld]: no stored entry there; a finalised "
      "matrix cannot gain one\n");
  B.CreateCall(getOrCreatePrintf(M, C),
               {cStringPtr(B, fmtG), W->getArg(0), W->getArg(1)});
  B.CreateCall(getOrCreateExitFn(M, C), {llvm::ConstantInt::get(i32Ty, 1)});
  B.CreateUnreachable();
}

// buchar_sparse_coord_error() -> void — out-of-range coordinate at finalisation.
static void defineBucharSparseCoordErrorBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_sparse_coord_error");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* printfF = getOrCreatePrintf(M, C);
  auto* exitF   = getOrCreateExitFn(M, C);
  auto* fmtG = getOrCreateCString(M, C, ".fmt.buchar.sparse.coord",
      "sparse coordinate outside the declared matrix shape\n");
  B.CreateCall(printfF, {cStringPtr(B, fmtG)});
  B.CreateCall(exitF, {llvm::ConstantInt::get(i32Ty, 1)});
  B.CreateUnreachable();
}

// Materialise every sparse helper. No ordering is imposed here: each define fills
// an existing declaration and is a no-op otherwise, and the caller runs the whole
// collection batch to a fixpoint, which is what resolves the
// new → init → descriptor → destructor declaration chain.
static void materializeBucharSparseRuntime(llvm::Module& M) {
  defineBucharSparseArrayNewBodyIfNeeded(M);
  defineBucharSparseMatrixNewBodyIfNeeded(M);
  defineBucharSparseMatrixAdoptBodyIfNeeded(M);
  defineBucharSparseArraySetExtentBodyIfNeeded(M);
  defineBucharSparseArrayExtentBodyIfNeeded(M);
  defineBucharSparseMatrixExtentBodyIfNeeded(M);
  defineBucharSparseArrayNnzBodyIfNeeded(M);
  defineBucharSparseMatrixNnzBodyIfNeeded(M);
  defineBucharSparseArrayCloneBodyIfNeeded(M);
  defineBucharSparseMatrixCloneBodyIfNeeded(M);
  defineBucharSparseArrayAddBodyIfNeeded(M);
  defineBucharSparseArrayClearBodyIfNeeded(M);
  defineBucharSparseMatrixFinalizeBodyIfNeeded(M);
  defineBucharSparseCoordErrorBodyIfNeeded(M);
  defineBucharSparseMatrixFindBodyIfNeeded(M);
  defineBucharSparseMatrixEntryAtBodyIfNeeded(M);
  defineBucharSparseMatrixGetBodyIfNeeded(M);
  defineBucharSparseMatrixUpdateBodyIfNeeded(M);
  defineBucharSparseIndexErrorBodyIfNeeded(M);
  defineBucharSparseAbsentErrorBodyIfNeeded(M);
  defineBucharSparseArrayInitBodyIfNeeded(M);
  defineBucharSparseMatrixInitBodyIfNeeded(M);
  defineBucharSparseArrayArcDestructorBodyIfNeeded(M);
  defineBucharSparseMatrixArcDestructorBodyIfNeeded(M);
}

// ─────────────────────────────────────────────────────────────────────────────
// BUCHAR/5-8b — linear-algebra kernels (DG-5-Z)
//
// Unlike every other helper in this file, these bodies are not emitted with
// IRBuilder. They are authored as C in languages/buchar/lowering/runtime/
// buchar_linalg_rt.c, compiled to bitcode by the build, and embedded in the
// compiler as a byte array; here that module is parsed and linked in. The
// kernels are ordinary numeric loops over raw buffers, which C states far more
// clearly than a few hundred IRBuilder calls, and sparse matrix-matrix product
// in particular is not something to hand-emit.
//
// Nothing extra ships: the bitcode travels inside the compiler executable, and
// because the definitions land in the module itself, `bucle run` (ORC LLJIT,
// which performs no link step) works exactly as the ahead-of-time path does.
//
// Linked only when lowering has actually declared one of the kernels, so a
// program that uses no linear algebra carries none of them. Linkage is forced
// to internal afterwards for the same reason every other helper here is
// internal: a unit module must not export them (P5).
static void materializeBucharLinalgRuntime(llvm::Module& M) {
  static const char* const kKernels[] = {
      "buchar_linalg_matvec_f64",  "buchar_linalg_matvec_i64",
      "buchar_linalg_matmul_f64",  "buchar_linalg_matmul_i64",
      "buchar_linalg_axpby_f64",   "buchar_linalg_axpby_i64",
      "buchar_linalg_scale_f64",   "buchar_linalg_scale_i64",
      "buchar_linalg_spmv_f64",    "buchar_linalg_spmv_i64",
      "buchar_linalg_spadd_f64",   "buchar_linalg_spmm_f64",
      "buchar_linalg_spscale_f64",
      "buchar_linalg_dot_f64",     "buchar_linalg_dot_i64",
      "buchar_linalg_norm_f64",    "buchar_linalg_norm_i64",
      "buchar_linalg_outer_f64",   "buchar_linalg_outer_i64",
      "buchar_linalg_transpose_f64", "buchar_linalg_transpose_i64",
      "buchar_linalg_hadamard_f64",  "buchar_linalg_hadamard_i64",
      "buchar_linalg_axpy_f64",      "buchar_linalg_axpy_i64",
  };

  bool wanted = false;
  for (const char* name : kKernels) {
    llvm::Function* F = M.getFunction(name);
    if (F && F->empty()) { wanted = true; break; }
  }
  if (!wanted) return;

  llvm::StringRef bc(
      reinterpret_cast<const char*>(
          ::bucle::langs::buchar::lowering::kBucharLinalgBitcode),
      ::bucle::langs::buchar::lowering::kBucharLinalgBitcode_size);
  auto buf = llvm::MemoryBuffer::getMemBuffer(bc, "buchar_linalg_rt", false);
  auto parsed = llvm::parseBitcodeFile(buf->getMemBufferRef(), M.getContext());
  if (!parsed) {
    // A corrupt embedded module is a build defect, not a program error: the
    // bytes are produced by our own build step. Consume the error and leave the
    // declarations empty so the failure surfaces at IR verification with the
    // undefined symbol named, rather than as a silent miscompile.
    llvm::consumeError(parsed.takeError());
    return;
  }

  // The embedded module is built for the host by the same clang that builds the
  // compiler, but the program module's triple/layout is set by the backend; take
  // the destination's so the linker does not warn about a mismatch.
  (*parsed)->setTargetTriple(M.getTargetTriple());
  (*parsed)->setDataLayout(M.getDataLayout());

  if (llvm::Linker::linkModules(M, std::move(*parsed),
                                llvm::Linker::Flags::OverrideFromSrc))
    return;

  for (const char* name : kKernels) {
    if (llvm::Function* F = M.getFunction(name))
      if (!F->empty()) F->setLinkage(llvm::GlobalValue::InternalLinkage);
  }
}

} // namespace

// Called by materializeBuiltinRuntime via registerLanguageRuntime("buchar", ...).
// Dependency order mirrors the PASCALLI pattern:
//   from_literal/concat declare buchar_string_alloc;
//   buchar_string_alloc (when filled) declares buchar_strings_init;
//   buchar_strings_init (when filled) creates kBucharStringDesc which
//   declares buchar_string_arc_destructor.
static void materializeBucharRuntime(llvm::Module& M) {
  // Numeric print (with newline)
  defineBucharPrintI64BodyIfNeeded(M);
  defineBucharPrintF64BodyIfNeeded(M);
  defineBucharPrintBoolBodyIfNeeded(M);
  // Variadic print helpers (no newline, separator)
  defineBucharPrintI64NoEolBodyIfNeeded(M);
  defineBucharPrintF64NoEolBodyIfNeeded(M);
  defineBucharPrintBoolNoEolBodyIfNeeded(M);
  defineBucharPrintStringNoEolBodyIfNeeded(M);
  defineBucharPrintSepBodyIfNeeded(M);
  // Type cast helpers (no string-struct dependency — must come before alloc chain).
  defineBucharPrintQuantityBodyIfNeeded(M);
  defineBucharPrintQuantityNoEolBodyIfNeeded(M);
  defineBucharPrintComplexNoEolBodyIfNeeded(M);
  // Power first, division second: the power helper's negative-exponent arm
  // *declares* buchar_complex_div, and a declaration is what the div definer
  // looks for. The reverse order leaves an undefined symbol in any program
  // that writes `z ^ -n` without ever writing a complex `/`. This is the same
  // declarer-before-definer ordering the string helpers above follow.
  defineBucharComplexPowIntBodyIfNeeded(M);
  defineBucharComplexDivBodyIfNeeded(M);
  defineBucharFormatQuantityBodyIfNeeded(M);
  defineBucharCastToI64BodyIfNeeded(M);
  defineBucharCastToF64BodyIfNeeded(M);
  defineBucharCastI64ToStrBodyIfNeeded(M);
  defineBucharCastF64ToStrBodyIfNeeded(M);
  defineBucharRoundToI64BodyIfNeeded(M);
  defineBucharTruncToI64BodyIfNeeded(M);
  defineBucharAbsI64BodyIfNeeded(M);
  // input() goes FIRST among string helpers so that its getOrInsertFunction call
  // for buchar_string_from_literal inserts the declaration before
  // defineBucharStringFromLiteralBodyIfNeeded runs and tries to fill it.
  defineBucharInputBodyIfNeeded(M);
  // String runtime. buchar_string_alloc is declared (on demand) by every ARC
  // string producer: from_literal, ARC concat, AND the view-concat/view-copy/etc.
  // helpers below. A program that produces ARC strings *only* through the view
  // helpers (e.g. `string[N] + string[N]`, or any fixed→ARC path) therefore
  // declares buchar_string_alloc only after the earlier producers ran, so the
  // alloc→init→destructor fill chain must run *after* all of them or its body is
  // left as a bare declaration (link error). Materialise every producer first,
  // then fill the alloc chain last.
  defineBucharStringFromLiteralBodyIfNeeded(M);   // declares buchar_string_alloc
  defineBucharStringConcatBodyIfNeeded(M);         // declares buchar_string_alloc
  defineBucharStringEqBodyIfNeeded(M);
  defineBucharStringLengthBodyIfNeeded(M);
  defineBucharPrintStringBodyIfNeeded(M);
  ::bucle::runtime::materializeFixedStringRuntime(M, {
      "buchar",
      "buchar_print_fixed_string_noeol",
      "buchar_fixed_string_capacity_error",
      "buchar_fixed_string_init_literal",
      "buchar_fixed_string_copy",
      "buchar_fixed_string_from_arc",
      "buchar_fixed_string_to_arc",
      "buchar_fixed_string_view_data",
      "buchar_fixed_string_view_length",
      "buchar_fixed_string_ref_length_address",
      "buchar_string_view_equal",
      "buchar_string_view_concat",
      "buchar_string_view_copy",
      "buchar_string_view_pos",
      "buchar_fixed_string_ref_insert",
      "buchar_fixed_string_ref_delete",
      "buchar_string_view_data",
      "buchar_string_view_length",
      "buchar_string_from_literal"});
  defineBucharConvertLengthErrorBodyIfNeeded(M);
  defineBucharNarrowCastRangeErrorBodyIfNeeded(M);
  defineBucharStringViewAccessorsIfNeeded(M);
  defineBucharStringByteAtBodyIfNeeded(M);
  defineBucharFixedStringByteAtBodyIfNeeded(M);
  defineBucharStringReserveBodyIfNeeded(M);
  defineBucharStringViewInsertBodyIfNeeded(M, "buchar_string_ref_insert");
  defineBucharStringViewDeleteBodyIfNeeded(M, "buchar_string_ref_delete");
  // alloc chain last — dependency order: alloc → init → destructor.
  defineBucharStringAllocBodyIfNeeded(M);          // fills alloc; declares buchar_strings_init
  defineBucharStringsInitBodyIfNeeded(M);          // fills init; declares buchar_string_arc_destructor
  defineBucharStringArcDestructorBodyIfNeeded(M);
  // Dynarray (5-3) + list (5-4) + element-ARC (B2/B3) runtime. These reference
  // each other on demand under the materialize-if-declared pattern — and the
  // element-ARC clones cross the layers (a `list[dynarray[…]]` marker pulls in
  // the dynarray clone, which pulls in the whole dynarray sub-runtime, none of
  // which the program constructs directly). A single ordered pass can therefore
  // leave a late-declared body unfilled. Run the whole batch to a fixpoint: each
  // define is a no-op once its body exists, so convergence is fast (dependency
  // depth is small) and re-running is cheap.
  auto collectionPass = [](llvm::Module& M) {
    defineBucharDynArrayNewBodyIfNeeded(M);
    defineBucharDynArrayInitBodyIfNeeded(M);
    defineBucharDynArrayArcDestructorBodyIfNeeded(M);
    defineBucharDynArraySetExtentBodyIfNeeded(M);
    defineBucharDynArrayCommitBodyIfNeeded(M);
    defineBucharDynArrayLenBodyIfNeeded(M);
    defineBucharDynArrayCapacityBodyIfNeeded(M);
    defineBucharDynArrayDimensionBodyIfNeeded(M);
    defineBucharDynArrayDimensionOrBodyIfNeeded(M);
    defineBucharDynArrayAppendBodyIfNeeded(M);
    defineBucharDynArrayResizeBodyIfNeeded(M);
    defineBucharDynArrayAddrBodyIfNeeded(M, 1);
    defineBucharDynArrayAddrBodyIfNeeded(M, 2);
    defineBucharDynArrayAddrBodyIfNeeded(M, 3);
    defineBucharDynArrayAddrBodyIfNeeded(M, 4);
    defineBucharDynArrayFlatAddrBodyIfNeeded(M);
    defineBucharDynArrayCloneBodyIfNeeded(M);
    defineBucharDynArrayOobBodyIfNeeded(M);
    defineBucharDynArrayResizeNdBodyIfNeeded(M);
    materializeBucharSparseRuntime(M);
    materializeBucharLinalgRuntime(M);
    defineBucharListNewBodyIfNeeded(M);
    defineBucharListInitBodyIfNeeded(M);
    defineBucharListArcDestructorBodyIfNeeded(M);
    defineBucharListLenBodyIfNeeded(M);
    defineBucharListCapacityBodyIfNeeded(M);
    defineBucharListAppendBodyIfNeeded(M);
    defineBucharListInsertBodyIfNeeded(M);
    defineBucharListPopLastBodyIfNeeded(M);
    defineBucharListPopAtBodyIfNeeded(M);
    defineBucharListRemoveBodyIfNeeded(M);
    defineBucharListRemoveStrBodyIfNeeded(M);
    defineBucharListExtendBodyIfNeeded(M);
    defineBucharListReverseBodyIfNeeded(M);
    defineBucharListClearBodyIfNeeded(M);
    defineBucharListAddrBodyIfNeeded(M);
    defineBucharListReserveBodyIfNeeded(M);
    defineBucharListOobBodyIfNeeded(M);
    // Sets (5-5) — leaf hashers + open-addressing hash table. Materialised under
    // the same if-declared pattern; no-ops until lowering (S-4) references them.
    defineBucharHashBytesBodyIfNeeded(M);
    defineBucharStringHashBodyIfNeeded(M);
    defineBucharSetInitBodyIfNeeded(M);
    defineBucharSetNewBodyIfNeeded(M);
    defineBucharSetArcDestructorBodyIfNeeded(M);
    defineBucharSetRehashBodyIfNeeded(M);
    defineBucharSetAddBodyIfNeeded(M);
    defineBucharSetContainsBodyIfNeeded(M);
    defineBucharSetRemoveBodyIfNeeded(M);
    defineBucharSetClearBodyIfNeeded(M);
    defineBucharSetLenBodyIfNeeded(M);
    defineBucharSetCapacityBodyIfNeeded(M);
    defineBucharSetSlotStateBodyIfNeeded(M);
    defineBucharSetSlotKeyBodyIfNeeded(M);
    defineBucharSetCloneBodyIfNeeded(M);
    defineBucharSetMarkBodiesIfNeeded(M);
    // S-2b: collection-leaf key hash/eq (delegated element-witness recursion).
    defineBucharListHashWithBodyIfNeeded(M);
    defineBucharListEqWithBodyIfNeeded(M);
    defineBucharDynArrayHashWithBodyIfNeeded(M);
    defineBucharDynArrayEqWithBodyIfNeeded(M);
    defineBucharArcElemCopyinBodyIfNeeded(M);
    defineBucharArcElemRetainBodyIfNeeded(M);
    defineBucharArcElemReleaseBodyIfNeeded(M);
    defineBucharArcElemsCopyinNBodyIfNeeded(M);
    defineBucharArcElemsReleaseNBodyIfNeeded(M);
    defineBucharMarkElemBodiesIfNeeded(M);
    defineBucharElemWitnessFnsIfNeeded(M);
  };
  std::size_t prevDefined = 0;
  for (int pass = 0; pass < 8; ++pass) {
    collectionPass(M);
    std::size_t nDefined = 0;
    for (llvm::Function& f : M.functions())
      if (!f.isDeclaration()) ++nDefined;
    if (nDefined == prevDefined) break;
    prevDefined = nDefined;
  }
}

void registerBucharRuntime() {
  registerLanguageRuntime("buchar", &materializeBucharRuntime);
}

} // namespace bucle::runtime
