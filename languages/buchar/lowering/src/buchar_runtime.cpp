// =============================================
// File: languages\buchar\lowering\src\buchar_runtime.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/lowering/runtime.hpp>

#include <bucle/compiler/backend/runtime/llvm_runtime.hpp>
#include <bucle/compiler/backend/runtime/llvm_runtime_helpers.hpp>

namespace bucle::runtime {
namespace {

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
  return new llvm::GlobalVariable(M, i32Ty, false, llvm::GlobalValue::InternalLinkage,
                                  llvm::ConstantInt::get(i32Ty, 0), "kBucharStringTypeId");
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
  llvm::Function* W = M.getFunction("buchar_string_from_literal");
  if (!W || !W->empty()) return;
  auto& C    = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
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

static llvm::Value* fixedStringLengthAddress(llvm::IRBuilder<>& B,
                                             llvm::Value* stringPtr) {
  return B.CreatePointerCast(
      stringPtr, llvm::PointerType::get(llvm::Type::getInt32Ty(B.getContext()), 0));
}

// buchar_print_fixed_string_noeol(ptr fixed) -> void
// The argument is the address of an inline fixed string { i32 length,
// byte data[N + 1] }. The payload at offset 4 is maintained NUL-terminated
// after every operation (FS contract), so it prints directly with "%s".
static void defineBucharPrintFixedStringNoEolBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_print_fixed_string_noeol");
  if (!W || !W->empty()) return;
  auto& C   = M.getContext();
  auto* printfF = getOrCreatePrintf(M, C);
  auto* BB  = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* fmtG = getOrCreateCString(M, C, ".fmt.buchar.fixed.noeol", "%s");
  B.CreateCall(printfF, {cStringPtr(B, fmtG), fixedStringData(B, W->getArg(0))});
  B.CreateRetVoid();
}

static llvm::Function* getOrCreateFixedStringCapacityError(llvm::Module& M) {
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* fnTy = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {i64Ty, i64Ty}, false);
  return llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_fixed_string_capacity_error", fnTy).getCallee());
}

static void defineBucharFixedStringCapacityErrorBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = getOrCreateFixedStringCapacityError(M);
  if (!W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* exitTy = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {i32Ty}, false);
  auto* exitFn = llvm::cast<llvm::Function>(M.getOrInsertFunction("exit", exitTy).getCallee());
  auto* printfF = getOrCreatePrintf(M, C);
  auto* fmt = getOrCreateCString(
      M, C, ".fmt.buchar.fixed.capacity",
      "runtime error: fixed-string capacity exceeded (length=%llu, capacity=%llu)\n");
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateCall(printfF, {cStringPtr(B, fmt), W->getArg(0), W->getArg(1)});
  B.CreateCall(exitFn, {llvm::ConstantInt::get(i32Ty, 1)});
  B.CreateUnreachable();
}

static void emitFixedStringCapacityCheck(llvm::IRBuilder<>& B, llvm::Function& W,
                                         llvm::Value* length, llvm::Value* capacity) {
  auto& M = *W.getParent();
  auto* copyBB = llvm::BasicBlock::Create(B.getContext(), "copy", &W);
  auto* failBB = llvm::BasicBlock::Create(B.getContext(), "overflow", &W);
  B.CreateCondBr(B.CreateICmpULE(length, capacity), copyBB, failBB);
  B.SetInsertPoint(failBB);
  B.CreateCall(getOrCreateFixedStringCapacityError(M), {length, capacity});
  B.CreateUnreachable();
  B.SetInsertPoint(copyBB);
}

static void defineBucharFixedStringInitLiteralBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_fixed_string_init_literal");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* memcpyF = getOrCreateMemcpy(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* len = W->getArg(3);
  emitFixedStringCapacityCheck(B, *W, len, W->getArg(1));
  auto* data = fixedStringData(B, W->getArg(0));
  B.CreateCall(memcpyF, {data, W->getArg(2), B.CreateAdd(len, llvm::ConstantInt::get(i64Ty, 1))});
  B.CreateStore(B.CreateTrunc(len, i32Ty), fixedStringLengthAddress(B, W->getArg(0)));
  B.CreateRetVoid();
}

static void defineBucharFixedStringCopyBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_fixed_string_copy");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* memcpyF = getOrCreateMemcpy(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* len32 = B.CreateLoad(i32Ty, fixedStringLengthAddress(B, W->getArg(2)));
  auto* len = B.CreateZExt(len32, i64Ty);
  emitFixedStringCapacityCheck(B, *W, len, W->getArg(1));
  B.CreateCall(memcpyF, {fixedStringData(B, W->getArg(0)),
                         fixedStringData(B, W->getArg(2)),
                         B.CreateAdd(len, llvm::ConstantInt::get(i64Ty, 1))});
  B.CreateStore(len32, fixedStringLengthAddress(B, W->getArg(0)));
  B.CreateRetVoid();
}

static void defineBucharFixedStringFromArcBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_fixed_string_from_arc");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* strTy = getBucharStringStructTy(C);
  auto* memcpyF = getOrCreateMemcpy(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* len = B.CreateLoad(i64Ty, B.CreateStructGEP(strTy, W->getArg(2), 0));
  emitFixedStringCapacityCheck(B, *W, len, W->getArg(1));
  auto* source = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(2), 2));
  B.CreateCall(memcpyF, {fixedStringData(B, W->getArg(0)), source,
                         B.CreateAdd(len, llvm::ConstantInt::get(i64Ty, 1))});
  B.CreateStore(B.CreateTrunc(len, i32Ty), fixedStringLengthAddress(B, W->getArg(0)));
  B.CreateRetVoid();
}

static void defineBucharFixedStringToArcBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_fixed_string_to_arc");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* fromLitTy = llvm::FunctionType::get(i8Ptr, {i8Ptr, i64Ty}, false);
  auto* fromLit = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_string_from_literal", fromLitTy).getCallee());
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* len = B.CreateZExt(
      B.CreateLoad(i32Ty, fixedStringLengthAddress(B, W->getArg(0))), i64Ty);
  B.CreateRet(B.CreateCall(fromLit, {fixedStringData(B, W->getArg(0)), len}));
}

static void defineBucharStringViewAccessorsIfNeeded(llvm::Module& M) {
  auto& C = M.getContext();
  auto* i8Ty = llvm::Type::getInt8Ty(C);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* i32Ty = llvm::Type::getInt32Ty(C);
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

  llvm::Function* fixedData = M.getFunction("buchar_fixed_string_view_data");
  if (fixedData && fixedData->empty()) {
    auto* BB = llvm::BasicBlock::Create(C, "entry", fixedData);
    llvm::IRBuilder<> B(BB);
    B.CreateRet(fixedStringData(B, fixedData->getArg(0)));
  }
  llvm::Function* fixedLength = M.getFunction("buchar_fixed_string_view_length");
  if (fixedLength && fixedLength->empty()) {
    auto* BB = llvm::BasicBlock::Create(C, "entry", fixedLength);
    llvm::IRBuilder<> B(BB);
    B.CreateRet(B.CreateZExt(
        B.CreateLoad(i32Ty, fixedStringLengthAddress(B, fixedLength->getArg(0))), i64Ty));
  }
  llvm::Function* fixedLengthAddress =
      M.getFunction("buchar_fixed_string_ref_length_address");
  if (fixedLengthAddress && fixedLengthAddress->empty()) {
    auto* BB = llvm::BasicBlock::Create(C, "entry", fixedLengthAddress);
    llvm::IRBuilder<> B(BB);
    B.CreateRet(B.CreatePointerCast(
        fixedStringLengthAddress(B, fixedLengthAddress->getArg(0)), i8Ptr));
  }
}

static void defineBucharStringViewEqualBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_string_view_equal");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* memcmpF = getOrCreateStrFn(M, C, "memcmp", i32Ty, {i8Ptr, i8Ptr, i64Ty});
  auto* entry = llvm::BasicBlock::Create(C, "entry", W);
  auto* compare = llvm::BasicBlock::Create(C, "compare", W);
  auto* mismatch = llvm::BasicBlock::Create(C, "mismatch", W);
  llvm::IRBuilder<> B(entry);
  B.CreateCondBr(B.CreateICmpEQ(W->getArg(1), W->getArg(3)), compare, mismatch);
  B.SetInsertPoint(compare);
  auto* cmp = B.CreateCall(memcmpF, {W->getArg(0), W->getArg(2), W->getArg(1)});
  B.CreateRet(B.CreateZExt(B.CreateICmpEQ(cmp, llvm::ConstantInt::get(i32Ty, 0)), i64Ty));
  B.SetInsertPoint(mismatch);
  B.CreateRet(llvm::ConstantInt::get(i64Ty, 0));
}

static void defineBucharStringViewConcatBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_string_view_concat");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty = llvm::Type::getInt8Ty(C);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* allocF = getOrCreateBucharStringAlloc(M, C);
  auto* memcpyF = getOrCreateMemcpy(M, C);
  auto* strTy = getBucharStringStructTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* newLen = B.CreateAdd(W->getArg(1), W->getArg(3));
  auto* result = B.CreateCall(allocF, {newLen});
  auto* data = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, result, 2));
  B.CreateCall(memcpyF, {data, W->getArg(0), W->getArg(1)});
  auto* tail = B.CreateGEP(i8Ty, data, W->getArg(1));
  B.CreateCall(memcpyF, {tail, W->getArg(2), W->getArg(3)});
  B.CreateStore(llvm::ConstantInt::get(i8Ty, 0), B.CreateGEP(i8Ty, data, newLen));
  B.CreateStore(newLen, B.CreateStructGEP(strTy, result, 0));
  B.CreateRet(result);
}

static void defineBucharStringViewCopyBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_string_view_copy");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty = llvm::Type::getInt8Ty(C);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* fromLitTy = llvm::FunctionType::get(i8Ptr, {i8Ptr, i64Ty}, false);
  auto* fromLit = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("buchar_string_from_literal", fromLitTy).getCallee());
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* zero = llvm::ConstantInt::get(i64Ty, 0);
  auto* one = llvm::ConstantInt::get(i64Ty, 1);
  auto* rawStart = B.CreateSelect(B.CreateICmpSLE(W->getArg(2), one), zero,
                                  B.CreateSub(W->getArg(2), one));
  auto* start = B.CreateSelect(B.CreateICmpUGT(rawStart, W->getArg(1)),
                               W->getArg(1), rawStart);
  auto* available = B.CreateSub(W->getArg(1), start);
  auto* positiveCount = B.CreateSelect(B.CreateICmpSGT(W->getArg(3), zero),
                                       W->getArg(3), zero);
  auto* take = B.CreateSelect(B.CreateICmpUGT(positiveCount, available),
                              available, positiveCount);
  B.CreateRet(B.CreateCall(fromLit,
      {B.CreateGEP(i8Ty, W->getArg(0), start), take}));
}

static void defineBucharStringViewPosBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("buchar_string_view_pos");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty = llvm::Type::getInt8Ty(C);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* strstrTy = llvm::FunctionType::get(i8Ptr, {i8Ptr, i8Ptr}, false);
  auto* strstrF = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("strstr", strstrTy).getCallee());
  auto* entry = llvm::BasicBlock::Create(C, "entry", W);
  auto* found = llvm::BasicBlock::Create(C, "found", W);
  auto* missing = llvm::BasicBlock::Create(C, "missing", W);
  llvm::IRBuilder<> B(entry);
  auto* result = B.CreateCall(strstrF, {W->getArg(2), W->getArg(0)});
  B.CreateCondBr(B.CreateICmpNE(result, llvm::ConstantPointerNull::get(i8Ptr)),
                 found, missing);
  B.SetInsertPoint(found);
  B.CreateRet(B.CreateAdd(
      B.CreateSub(B.CreatePtrToInt(result, i64Ty),
                  B.CreatePtrToInt(W->getArg(2), i64Ty)),
      llvm::ConstantInt::get(i64Ty, 1)));
  B.SetInsertPoint(missing);
  B.CreateRet(llvm::ConstantInt::get(i64Ty, 0));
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
    llvm::Module& M, const char* name, bool fixedLength) {
  llvm::Function* W = M.getFunction(name);
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* mallocF = getOrCreateMalloc(M, C);
  auto* freeF = getOrCreateFree(M, C);
  auto* memcpyF = getOrCreateMemcpy(M, C);
  auto* memmoveF = getOrCreateMemmove(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* oldLength = fixedLength
      ? B.CreateZExt(B.CreateLoad(i32Ty, W->getArg(1)), i64Ty)
      : B.CreateLoad(i64Ty, W->getArg(1));
  auto* newLength = B.CreateAdd(oldLength, W->getArg(4));
  if (fixedLength) emitFixedStringCapacityCheck(B, *W, newLength, W->getArg(2));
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
  if (fixedLength)
    B.CreateStore(B.CreateTrunc(newLength, i32Ty), W->getArg(1));
  else
    B.CreateStore(newLength, W->getArg(1));
  B.CreateRetVoid();
}

static void defineBucharStringViewDeleteBodyIfNeeded(
    llvm::Module& M, const char* name, bool fixedLength) {
  llvm::Function* W = M.getFunction(name);
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty = llvm::Type::getInt8Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* memmoveF = getOrCreateMemmove(M, C);
  auto* entry = llvm::BasicBlock::Create(C, "entry", W);
  auto* mutate = llvm::BasicBlock::Create(C, "mutate", W);
  auto* done = llvm::BasicBlock::Create(C, "done", W);
  llvm::IRBuilder<> B(entry);
  auto* oldLength = fixedLength
      ? B.CreateZExt(B.CreateLoad(i32Ty, W->getArg(1)), i64Ty)
      : B.CreateLoad(i64Ty, W->getArg(1));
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
  if (fixedLength)
    B.CreateStore(B.CreateTrunc(newLength, i32Ty), W->getArg(1));
  else
    B.CreateStore(newLength, W->getArg(1));
  B.CreateBr(done);
  B.SetInsertPoint(done);
  B.CreateRetVoid();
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
  defineBucharPrintFixedStringNoEolBodyIfNeeded(M);
  defineBucharPrintSepBodyIfNeeded(M);
  // Type cast helpers (no string-struct dependency — must come before alloc chain).
  defineBucharPrintQuantityBodyIfNeeded(M);
  defineBucharPrintQuantityNoEolBodyIfNeeded(M);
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
  // String runtime — dependency order: from_literal/concat → alloc → init → destructor
  defineBucharStringFromLiteralBodyIfNeeded(M);   // declares buchar_string_alloc
  defineBucharStringConcatBodyIfNeeded(M);         // declares buchar_string_alloc
  defineBucharStringAllocBodyIfNeeded(M);          // fills alloc; declares buchar_strings_init
  defineBucharStringsInitBodyIfNeeded(M);          // fills init; declares buchar_string_arc_destructor
  defineBucharStringArcDestructorBodyIfNeeded(M);
  defineBucharStringEqBodyIfNeeded(M);
  defineBucharStringLengthBodyIfNeeded(M);
  defineBucharPrintStringBodyIfNeeded(M);
  defineBucharFixedStringInitLiteralBodyIfNeeded(M);
  defineBucharFixedStringCopyBodyIfNeeded(M);
  defineBucharFixedStringFromArcBodyIfNeeded(M);
  defineBucharFixedStringToArcBodyIfNeeded(M);
  defineBucharFixedStringCapacityErrorBodyIfNeeded(M);
  defineBucharStringViewAccessorsIfNeeded(M);
  defineBucharStringViewEqualBodyIfNeeded(M);
  defineBucharStringViewConcatBodyIfNeeded(M);
  defineBucharStringViewCopyBodyIfNeeded(M);
  defineBucharStringViewPosBodyIfNeeded(M);
  defineBucharStringReserveBodyIfNeeded(M);
  defineBucharStringViewInsertBodyIfNeeded(M, "buchar_string_ref_insert", false);
  defineBucharStringViewInsertBodyIfNeeded(M, "buchar_fixed_string_ref_insert", true);
  defineBucharStringViewDeleteBodyIfNeeded(M, "buchar_string_ref_delete", false);
  defineBucharStringViewDeleteBodyIfNeeded(M, "buchar_fixed_string_ref_delete", true);
}

void registerBucharRuntime() {
  registerLanguageRuntime("buchar", &materializeBucharRuntime);
}

} // namespace bucle::runtime
