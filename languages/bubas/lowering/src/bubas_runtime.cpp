// =============================================
// File: languages/bubas/lowering/src/bubas_runtime.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/bubas/lowering/runtime.hpp>

#include <bucle/compiler/backend/runtime/llvm_runtime.hpp>
#include <bucle/compiler/backend/runtime/llvm_runtime_helpers.hpp>

namespace bucle::runtime {
namespace {

// BubasString struct type: { i64 len, ptr data }
// Immutable: no capacity field.
static llvm::StructType* getBubasStringStructTy(llvm::LLVMContext& C) {
  if (auto* ty = llvm::StructType::getTypeByName(C, "BubasString")) return ty;
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return llvm::StructType::create(C, {i64Ty, ptrTy}, "BubasString");
}

static llvm::Function* getOrCreateSnprintf(llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* F = M.getFunction("snprintf")) return F;
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* FT    = llvm::FunctionType::get(i32Ty, {i8Ptr, i64Ty, i8Ptr}, true);
  return llvm::Function::Create(FT, llvm::Function::ExternalLinkage, "snprintf", &M);
}

static llvm::Function* getOrCreateAtof(llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* F = M.getFunction("atof")) return F;
  auto* f64Ty = llvm::Type::getDoubleTy(C);
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* FT    = llvm::FunctionType::get(f64Ty, {i8Ptr}, false);
  return llvm::Function::Create(FT, llvm::Function::ExternalLinkage, "atof", &M);
}

static llvm::Function* getOrCreateStrcmp(llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* F = M.getFunction("strcmp")) return F;
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* FT    = llvm::FunctionType::get(i32Ty, {i8Ptr, i8Ptr}, false);
  return llvm::Function::Create(FT, llvm::Function::ExternalLinkage, "strcmp", &M);
}

// RUNTIME-1: the per-type ARC type-id cache is LinkOnceODR + COMDAT, matching
// BUCHAR's makeSharedTypeIdCache and PASCALLI's equivalent. Every module's copy
// folds into one instance, so the first module to construct a BUBAS string
// registers the type and every other module sees the non-zero cached id - one
// registry slot per ARC type regardless of how many modules use it.
//
// BUBAS has no unit or module system, so a BUBAS program is one module and this
// was invisible as plain InternalLinkage. That is exactly why it diverged, and
// why it is normalised structurally here rather than left to the suite to catch.
static llvm::GlobalVariable* getOrCreateBubasStringTypeId(llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* G = M.getNamedGlobal("kBubasStringTypeId")) return G;
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* G = new llvm::GlobalVariable(M, i32Ty, false,
                                     llvm::GlobalValue::LinkOnceODRLinkage,
                                     llvm::ConstantInt::get(i32Ty, 0),
                                     "kBubasStringTypeId");
  G->setComdat(M.getOrInsertComdat(G->getName()));   // COFF requires the COMDAT
  return G;
}

static llvm::GlobalVariable* getOrCreateBubasStringDesc(llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* G = M.getNamedGlobal("kBubasStringDesc")) return G;
  auto* ptrTy  = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* i64Ty  = llvm::Type::getInt64Ty(C);
  auto* descTy = getBucleArcTypeDescStructTy(C);
  auto* null   = llvm::ConstantPointerNull::get(ptrTy);
  auto* typeNameG = getOrCreateCString(M, C, ".str.bubas_typename", "bubas_string");
  auto* dtorFT = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {ptrTy}, false);
  auto* dtorF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("bubas_string_arc_destructor", dtorFT).getCallee());
  auto* descVal = llvm::ConstantStruct::get(descTy,
      {typeNameG,
       llvm::ConstantInt::get(i64Ty, 16),  // payloadSize = sizeof(BubasString)
       dtorF,
       null, null, null});
  return new llvm::GlobalVariable(M, descTy, /*isConstant=*/true,
                                  llvm::GlobalValue::InternalLinkage,
                                  descVal, "kBubasStringDesc");
}

static llvm::Function* getOrCreateBubasStringAlloc(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return getOrCreateStrFn(M, C, "bubas_string_alloc", ptrTy, {llvm::Type::getInt64Ty(C)});
}

static llvm::Function* getOrCreateBubasStringFromCstr(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return getOrCreateStrFn(M, C, "bubas_string_from_cstr", ptrTy,
                          {ptrTy, llvm::Type::getInt64Ty(C)});
}

// ---- Print helpers ----

static void defineBubasPrintNumberBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_print_number");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* printfF = getOrCreatePrintf(M, C);
  auto* fmtG    = getOrCreateCString(M, C, ".fmt.bubas.num", "%g");
  B.CreateCall(printfF, {cStringPtr(B, fmtG), W->getArg(0)});
  B.CreateRetVoid();
}

static void defineBubasPrintStringBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_print_string");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* strTy = getBubasStringStructTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* printfF = getOrCreatePrintf(M, C);
  auto* fmtG    = getOrCreateCString(M, C, ".fmt.bubas.str", "%s");
  auto* data    = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(0), 1), "data");
  B.CreateCall(printfF, {cStringPtr(B, fmtG), data});
  B.CreateRetVoid();
}

static void defineBubasPrintNewlineBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_print_newline");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* printfF = getOrCreatePrintf(M, C);
  auto* fmtG    = getOrCreateCString(M, C, ".fmt.bubas.nl", "\n");
  B.CreateCall(printfF, {cStringPtr(B, fmtG)});
  B.CreateRetVoid();
}

static void defineBubasPrintTabBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_print_tab");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* printfF = getOrCreatePrintf(M, C);
  auto* fmtG    = getOrCreateCString(M, C, ".fmt.bubas.tab", "\t");
  B.CreateCall(printfF, {cStringPtr(B, fmtG)});
  B.CreateRetVoid();
}

static void defineBubasPowBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_pow");
  if (!W || !W->empty()) return;
  auto& C  = M.getContext();
  auto* f64 = llvm::Type::getDoubleTy(C);
  llvm::Function* powFn = M.getFunction("pow");
  if (!powFn) {
    auto* powTy = llvm::FunctionType::get(f64, {f64, f64}, false);
    powFn = llvm::Function::Create(powTy, llvm::Function::ExternalLinkage, "pow", &M);
  }
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateRet(B.CreateCall(powFn, {W->getArg(0), W->getArg(1)}));
}

// ---- String runtime (BIR-6) ----

// bubas_string_arc_destructor(ptr s) -> void
static void defineBubasStringArcDestructorBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_string_arc_destructor");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* strTy = getBubasStringStructTy(C);
  auto* freeF = getOrCreateFree(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* data = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(0), 1), "data");
  B.CreateCall(freeF, {data});
  B.CreateRetVoid();
}

// bubas_strings_init() -> void
// Idempotent: registers the BubasString type if not yet registered.
static void defineBubasStringsInitBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_strings_init");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* regF  = getOrCreateBucleArcRegisterType(M, C);
  auto* descG = getOrCreateBubasStringDesc(M, C);
  auto* tidG  = getOrCreateBubasStringTypeId(M, C);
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

// bubas_string_alloc(i64 len) -> ptr
// ARC-managed BubasString; calls bubas_strings_init lazily.
static void defineBubasStringAllocBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_string_alloc");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i8Ty    = llvm::Type::getInt8Ty(C);
  auto* i32Ty   = llvm::Type::getInt32Ty(C);
  auto* i64Ty   = llvm::Type::getInt64Ty(C);
  auto* strTy   = getBubasStringStructTy(C);
  auto* mallocF = getOrCreateMalloc(M, C);
  auto* allocF  = getOrCreateBucleArcAlloc(M, C);
  auto* tidG    = getOrCreateBubasStringTypeId(M, C);
  auto* initFT  = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {}, false);
  auto* initF   = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("bubas_strings_init", initFT).getCallee());
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateCall(initF, {});
  auto* tid    = B.CreateLoad(i32Ty, tidG, "tid");
  auto* s      = B.CreateCall(allocF, {tid}, "s");
  B.CreateStore(llvm::ConstantInt::get(i64Ty, 0), B.CreateStructGEP(strTy, s, 0));
  auto* dataSz = B.CreateAdd(W->getArg(0), llvm::ConstantInt::get(i64Ty, 1), "dsz");
  auto* data   = B.CreateCall(mallocF, {dataSz}, "data");
  B.CreateStore(llvm::ConstantInt::get(i8Ty, 0), data);
  B.CreateStore(data, B.CreateStructGEP(strTy, s, 1));
  B.CreateRet(s);
}

// bubas_string_from_cstr(ptr cstr, i64 len) -> ptr
static void defineBubasStringFromCstrBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_string_from_cstr");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty    = llvm::Type::getInt8Ty(C);
  auto* i8Ptr   = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty   = llvm::Type::getInt64Ty(C);
  auto* strTy   = getBubasStringStructTy(C);
  auto* allocF  = getOrCreateBubasStringAlloc(M, C);
  auto* memcpyF = getOrCreateMemcpy(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* len  = W->getArg(1);
  auto* s    = B.CreateCall(allocF, {len}, "s");
  auto* data = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, s, 1), "data");
  B.CreateCall(memcpyF, {data, W->getArg(0), len});
  auto* term = B.CreateGEP(i8Ty, data, {len}, "term");
  B.CreateStore(llvm::ConstantInt::get(i8Ty, 0), term);
  B.CreateStore(len, B.CreateStructGEP(strTy, s, 0));
  B.CreateRet(s);
}

// bubas_string_concat(ptr a, ptr b) -> ptr
static void defineBubasStringConcatBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_string_concat");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty    = llvm::Type::getInt8Ty(C);
  auto* i8Ptr   = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty   = llvm::Type::getInt64Ty(C);
  auto* strTy   = getBubasStringStructTy(C);
  auto* allocF  = getOrCreateBubasStringAlloc(M, C);
  auto* memcpyF = getOrCreateMemcpy(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* a      = W->getArg(0);
  auto* b      = W->getArg(1);
  auto* aLen   = B.CreateLoad(i64Ty, B.CreateStructGEP(strTy, a, 0), "alen");
  auto* bLen   = B.CreateLoad(i64Ty, B.CreateStructGEP(strTy, b, 0), "blen");
  auto* newLen = B.CreateAdd(aLen, bLen, "newlen");
  auto* r      = B.CreateCall(allocF, {newLen}, "r");
  auto* rData  = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, r, 1), "rdata");
  auto* aData  = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, a, 1), "adata");
  B.CreateCall(memcpyF, {rData, aData, aLen});
  auto* rData2 = B.CreateGEP(i8Ty, rData, {aLen}, "rdata2");
  auto* bData  = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, b, 1), "bdata");
  B.CreateCall(memcpyF, {rData2, bData, bLen});
  B.CreateStore(llvm::ConstantInt::get(i8Ty, 0),
                B.CreateGEP(i8Ty, rData, {newLen}, "term"));
  B.CreateStore(newLen, B.CreateStructGEP(strTy, r, 0));
  B.CreateRet(r);
}

// bubas_chr(f64 code) -> ptr   (CHR$)
static void defineBubasChrBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_chr");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty   = llvm::Type::getInt8Ty(C);
  auto* i8Ptr  = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty  = llvm::Type::getInt64Ty(C);
  auto* strTy  = getBubasStringStructTy(C);
  auto* allocF = getOrCreateBubasStringAlloc(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* s    = B.CreateCall(allocF, {llvm::ConstantInt::get(i64Ty, 1)}, "s");
  auto* data = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, s, 1), "data");
  auto* ch   = B.CreateTrunc(B.CreateFPToSI(W->getArg(0), i64Ty), i8Ty, "ch");
  B.CreateStore(ch, data);
  B.CreateStore(llvm::ConstantInt::get(i8Ty, 0),
                B.CreateGEP(i8Ty, data, {llvm::ConstantInt::get(i64Ty, 1)}, "term"));
  B.CreateStore(llvm::ConstantInt::get(i64Ty, 1), B.CreateStructGEP(strTy, s, 0));
  B.CreateRet(s);
}

// bubas_str_fn(f64 n) -> ptr   (STR$)
static void defineBubasStrFnBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_str_fn");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty      = llvm::Type::getInt8Ty(C);
  auto* i8Ptr     = llvm::PointerType::get(i8Ty, 0);
  auto* i32Ty     = llvm::Type::getInt32Ty(C);
  auto* i64Ty     = llvm::Type::getInt64Ty(C);
  auto* snprintfF = getOrCreateSnprintf(M, C);
  auto* fromCstrF = getOrCreateBubasStringFromCstr(M, C);
  auto* fmtG      = getOrCreateCString(M, C, ".fmt.bubas.str_fn", "%g");
  auto* bufTy     = llvm::ArrayType::get(i8Ty, 32);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* buf    = B.CreateAlloca(bufTy, nullptr, "buf");
  auto* zero32 = llvm::ConstantInt::get(i32Ty, 0);
  auto* bufPtr = B.CreateInBoundsGEP(bufTy, buf, {zero32, zero32}, "bufptr");
  auto* len32  = B.CreateCall(snprintfF,
                               {bufPtr, llvm::ConstantInt::get(i64Ty, 32),
                                cStringPtr(B, fmtG), W->getArg(0)}, "len32");
  auto* len    = B.CreateSExt(len32, i64Ty, "len");
  B.CreateRet(B.CreateCall(fromCstrF, {bufPtr, len}));
}

// bubas_code(ptr s) -> f64   (CODE)
static void defineBubasCodeBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_code");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* f64Ty = llvm::Type::getDoubleTy(C);
  auto* strTy = getBubasStringStructTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* data = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(0), 1), "data");
  auto* ch   = B.CreateLoad(i8Ty, data, "ch");
  B.CreateRet(B.CreateSIToFP(B.CreateZExt(ch, i64Ty), f64Ty));
}

// bubas_val(ptr s) -> f64   (VAL)
static void defineBubasValBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_val");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* strTy = getBubasStringStructTy(C);
  auto* atofF = getOrCreateAtof(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* data = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(0), 1), "data");
  B.CreateRet(B.CreateCall(atofF, {data}));
}

// bubas_string_cmp(ptr a, ptr b) -> f64
static void defineBubasStringCmpBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_string_cmp");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty    = llvm::Type::getInt8Ty(C);
  auto* i8Ptr   = llvm::PointerType::get(i8Ty, 0);
  auto* f64Ty   = llvm::Type::getDoubleTy(C);
  auto* strTy   = getBubasStringStructTy(C);
  auto* strcmpF = getOrCreateStrcmp(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* aData = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(0), 1), "adata");
  auto* bData = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(1), 1), "bdata");
  auto* cmp   = B.CreateCall(strcmpF, {aData, bData}, "cmp");
  B.CreateRet(B.CreateSIToFP(cmp, f64Ty));
}

// ---- I/O + math runtime (BIR-8) ----

// bubas_input_number() -> f64
static void defineBubasInputNumberBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_input_number");
  if (!W || !W->empty()) return;
  auto& C   = M.getContext();
  auto* f64Ty  = llvm::Type::getDoubleTy(C);
  auto* scanfF = getOrCreateScanf(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* slot  = B.CreateAlloca(f64Ty, nullptr, "val");
  auto* fmtG  = getOrCreateCString(M, C, ".fmt.bubas.in.f64", "%lf");
  B.CreateCall(scanfF, {cStringPtr(B, fmtG), slot});
  B.CreateRet(B.CreateLoad(f64Ty, slot));
}

// bubas_read_string() -> ptr
static void defineBubasReadStringBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_read_string");
  if (!W || !W->empty()) return;
  auto& C    = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* bufTy = llvm::ArrayType::get(i8Ty, 256);
  auto* bufG  = new llvm::GlobalVariable(
      M, bufTy, false, llvm::GlobalValue::PrivateLinkage,
      llvm::ConstantAggregateZero::get(bufTy), "_bubas_read_str_buf");
  bufG->setAlignment(llvm::MaybeAlign(1));
  auto* scanfF   = getOrCreateScanf(M, C);
  auto* fromCstr = getOrCreateBubasStringFromCstr(M, C);
  auto* strlenFT = llvm::FunctionType::get(i64Ty, {i8Ptr}, false);
  auto* strlenF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("strlen", strlenFT).getCallee());
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* zero32 = llvm::ConstantInt::get(llvm::Type::getInt32Ty(C), 0);
  auto* bufPtr = B.CreateInBoundsGEP(bufTy, bufG, {zero32, zero32});
  auto* fmtG   = getOrCreateCString(M, C, ".fmt.bubas.in.str", " %255s");
  B.CreateCall(scanfF, {cStringPtr(B, fmtG), bufPtr});
  auto* len    = B.CreateCall(strlenF, {bufPtr}, "len");
  B.CreateRet(B.CreateCall(fromCstr, {bufPtr, len}));
}

// bubas_sgn(f64 x) -> f64
static void defineBubasSgnBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_sgn");
  if (!W || !W->empty()) return;
  auto& C    = M.getContext();
  auto* f64Ty = llvm::Type::getDoubleTy(C);
  auto* x    = W->getArg(0);
  auto* zero = llvm::ConstantFP::get(f64Ty, 0.0);
  auto* one  = llvm::ConstantFP::get(f64Ty, 1.0);
  auto* mone = llvm::ConstantFP::get(f64Ty, -1.0);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* gtZ = B.CreateFCmpOGT(x, zero, "gtZ");
  auto* ltZ = B.CreateFCmpOLT(x, zero, "ltZ");
  B.CreateRet(B.CreateSelect(gtZ, one, B.CreateSelect(ltZ, mone, zero)));
}

// bubas_rnd() -> f64
static void defineBubasRndBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_rnd");
  if (!W || !W->empty()) return;
  auto& C    = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* f64Ty = llvm::Type::getDoubleTy(C);
  auto* randFT = llvm::FunctionType::get(i32Ty, {}, false);
  auto* randF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("rand", randFT).getCallee());
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* r     = B.CreateCall(randF, {}, "r");
  auto* rf    = B.CreateSIToFP(r, f64Ty, "rf");
  auto* scale = llvm::ConstantFP::get(f64Ty, 1.0 / 2147483648.0);
  B.CreateRet(B.CreateFMul(rf, scale));
}

// bubas_rng_init() -> void
static void defineBubasRngInitBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_rng_init");
  if (!W || !W->empty()) return;
  auto& C    = M.getContext();
  auto* i32Ty  = llvm::Type::getInt32Ty(C);
  auto* srandFT = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {i32Ty}, false);
  auto* srandF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("srand", srandFT).getCallee());
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateCall(srandF, {llvm::ConstantInt::get(i32Ty, 42)});
  B.CreateRetVoid();
}

// bubas_error(i64 code) -> void [noreturn]
static void defineBubasErrorBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("bubas_error");
  if (!W || !W->empty()) return;
  auto& C    = M.getContext();
  auto* i32Ty  = llvm::Type::getInt32Ty(C);
  auto* voidTy = llvm::Type::getVoidTy(C);
  auto* printfF = getOrCreatePrintf(M, C);
  auto* exitFT  = llvm::FunctionType::get(voidTy, {i32Ty}, false);
  auto* exitF   = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("exit", exitFT).getCallee());
  exitF->addFnAttr(llvm::Attribute::NoReturn);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* fmtG = getOrCreateCString(M, C, ".fmt.bubas.err", "? Error %lld\n");
  B.CreateCall(printfF, {cStringPtr(B, fmtG), W->getArg(0)});
  B.CreateCall(exitF, {llvm::ConstantInt::get(i32Ty, 1)});
  B.CreateUnreachable();
}

} // namespace

void registerBubasRuntime() {
    registerLanguageRuntime("bubas", [](llvm::Module& M) {
      // Print helpers
      defineBubasPrintNumberBodyIfNeeded(M);
      defineBubasPrintStringBodyIfNeeded(M);
      defineBubasPrintNewlineBodyIfNeeded(M);
      defineBubasPrintTabBodyIfNeeded(M);
      defineBubasPowBodyIfNeeded(M);
      // String runtime (BIR-6) — dependency order:
      //   from_cstr/concat/chr/str_fn declare bubas_string_alloc;
      //   bubas_string_alloc (when filled) declares bubas_strings_init;
      //   bubas_strings_init (when filled) creates kBubasStringDesc which
      //   declares bubas_string_arc_destructor.
      defineBubasStringFromCstrBodyIfNeeded(M);     // declares bubas_string_alloc
      defineBubasStringConcatBodyIfNeeded(M);        // declares bubas_string_alloc
      defineBubasChrBodyIfNeeded(M);                 // declares bubas_string_alloc
      defineBubasStrFnBodyIfNeeded(M);               // declares bubas_string_from_cstr
      defineBubasStringAllocBodyIfNeeded(M);         // fills alloc; declares bubas_strings_init
      defineBubasStringsInitBodyIfNeeded(M);         // fills init; declares bubas_string_arc_destructor
      defineBubasStringArcDestructorBodyIfNeeded(M);
      defineBubasCodeBodyIfNeeded(M);
      defineBubasValBodyIfNeeded(M);
      defineBubasStringCmpBodyIfNeeded(M);
      // I/O + math runtime (BIR-8)
      defineBubasInputNumberBodyIfNeeded(M);
      defineBubasReadStringBodyIfNeeded(M);   // may declare bubas_string_from_cstr
      // Re-run the from_cstr→alloc→init→destructor chain so any declarations
      // made by defineBubasReadStringBodyIfNeeded are filled (idempotent):
      defineBubasStringFromCstrBodyIfNeeded(M);
      defineBubasStringAllocBodyIfNeeded(M);
      defineBubasStringsInitBodyIfNeeded(M);
      defineBubasStringArcDestructorBodyIfNeeded(M);
      defineBubasSgnBodyIfNeeded(M);
      defineBubasRndBodyIfNeeded(M);
      defineBubasRngInitBodyIfNeeded(M);
      defineBubasErrorBodyIfNeeded(M);
    });
}

} // namespace bucle::runtime
