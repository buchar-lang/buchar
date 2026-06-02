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

} // namespace

// Called by materializeBuiltinRuntime via registerLanguageRuntime("buchar", ...).
// Dependency order mirrors the PASCALLI pattern:
//   from_literal/concat declare buchar_string_alloc;
//   buchar_string_alloc (when filled) declares buchar_strings_init;
//   buchar_strings_init (when filled) creates kBucharStringDesc which
//   declares buchar_string_arc_destructor.
static void materializeBucharRuntime(llvm::Module& M) {
  defineBucharPrintI64BodyIfNeeded(M);
  defineBucharPrintF64BodyIfNeeded(M);
  defineBucharPrintBoolBodyIfNeeded(M);
  defineBucharStringFromLiteralBodyIfNeeded(M);   // declares buchar_string_alloc
  defineBucharStringConcatBodyIfNeeded(M);         // declares buchar_string_alloc
  defineBucharStringAllocBodyIfNeeded(M);          // fills alloc; declares buchar_strings_init
  defineBucharStringsInitBodyIfNeeded(M);          // fills init; declares buchar_string_arc_destructor
  defineBucharStringArcDestructorBodyIfNeeded(M);
  defineBucharStringEqBodyIfNeeded(M);
  defineBucharStringLengthBodyIfNeeded(M);
  defineBucharPrintStringBodyIfNeeded(M);
}

void registerBucharRuntime() {
  registerLanguageRuntime("buchar", &materializeBucharRuntime);
}

} // namespace bucle::runtime
