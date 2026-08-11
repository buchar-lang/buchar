// =============================================
// File: languages/pascalli/lowering/src/pascalli_runtime.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/lowering/runtime.hpp>

#include <bucle/compiler/backend/runtime/fixed_string_runtime.hpp>
#include <bucle/compiler/backend/runtime/llvm_runtime.hpp>
#include <bucle/compiler/backend/runtime/llvm_runtime_helpers.hpp>

namespace bucle::runtime {
namespace {

// PascalString struct type: { i64 len, i64 cap, ptr data }
static llvm::StructType* getPascalStringStructTy(llvm::LLVMContext& C) {
  if (auto* ty = llvm::StructType::getTypeByName(C, "PascalString")) return ty;
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return llvm::StructType::create(C, {i64Ty, i64Ty, ptrTy}, "PascalString");
}

static llvm::Value* pascalStringFieldAddress(llvm::IRBuilder<>& B,
                                             llvm::Value* string,
                                             unsigned field) {
  return B.CreateStructGEP(getPascalStringStructTy(B.getContext()), string,
                           field);
}

static void definePascalStringViewAdaptersIfNeeded(llvm::Module& M) {
  auto& C = M.getContext();
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* i64Ty = llvm::Type::getInt64Ty(C);

  if (auto* W = M.getFunction("pascal_string_view_data"); W && W->empty()) {
    auto* BB = llvm::BasicBlock::Create(C, "entry", W);
    llvm::IRBuilder<> B(BB);
    B.CreateRet(B.CreateLoad(i8Ptr, pascalStringFieldAddress(B, W->getArg(0), 2)));
  }
  if (auto* W = M.getFunction("pascal_string_view_length"); W && W->empty()) {
    auto* BB = llvm::BasicBlock::Create(C, "entry", W);
    llvm::IRBuilder<> B(BB);
    B.CreateRet(B.CreateLoad(i64Ty, pascalStringFieldAddress(B, W->getArg(0), 0)));
  }
  if (auto* W = M.getFunction("pascal_string_ref_length_address");
      W && W->empty()) {
    auto* BB = llvm::BasicBlock::Create(C, "entry", W);
    llvm::IRBuilder<> B(BB);
    B.CreateRet(B.CreatePointerCast(
        pascalStringFieldAddress(B, W->getArg(0), 0), i8Ptr));
  }
  if (auto* W = M.getFunction("pascal_string_ref_capacity"); W && W->empty()) {
    auto* BB = llvm::BasicBlock::Create(C, "entry", W);
    llvm::IRBuilder<> B(BB);
    B.CreateRet(B.CreateLoad(i64Ty, pascalStringFieldAddress(B, W->getArg(0), 1)));
  }
}

static llvm::Function* getOrCreatePascalStringAlloc(llvm::Module& M, llvm::LLVMContext& C) {
  auto* ptrTy = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  return getOrCreateStrFn(M, C, "pascal_string_alloc", ptrTy, {llvm::Type::getInt64Ty(C)});
}

static llvm::GlobalVariable* getOrCreatePascalStringTypeId(llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* G = M.getNamedGlobal("kPascalStringTypeId")) return G;
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  return new llvm::GlobalVariable(M, i32Ty, false, llvm::GlobalValue::InternalLinkage,
                                  llvm::ConstantInt::get(i32Ty, 0), "kPascalStringTypeId");
}

static llvm::GlobalVariable* getOrCreatePascalStringDesc(llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* G = M.getNamedGlobal("kPascalStringDesc")) return G;
  auto* ptrTy  = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* i64Ty  = llvm::Type::getInt64Ty(C);
  auto* descTy = getBucleArcTypeDescStructTy(C);
  auto* null   = llvm::ConstantPointerNull::get(ptrTy);
  auto* typeNameG = getOrCreateCString(M, C, ".str.pascal_typename", "string");
  auto* dtorFT = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {ptrTy}, false);
  auto* dtorF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("pascal_string_arc_destructor", dtorFT).getCallee());
  auto* descVal = llvm::ConstantStruct::get(descTy,
      {typeNameG,
       llvm::ConstantInt::get(i64Ty, 24),  // payloadSize = sizeof(PascalString)
       dtorF,
       null, null, null});
  return new llvm::GlobalVariable(M, descTy, /*isConstant=*/true,
                                  llvm::GlobalValue::InternalLinkage,
                                  descVal, "kPascalStringDesc");
}

// ---- Math helpers ----

static void definePascalAbsI64BodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_abs_i64");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* x    = W->getArg(0);
  auto* negX = B.CreateNeg(x);
  auto* isNeg = B.CreateICmpSLT(x, llvm::ConstantInt::get(i64Ty, 0));
  B.CreateRet(B.CreateSelect(isNeg, negX, x));
}

static void definePascalAbsF64BodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_abs_f64");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* f64Ty = llvm::Type::getDoubleTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* x    = W->getArg(0);
  auto* negX = B.CreateFNeg(x);
  auto* isNeg = B.CreateFCmpOLT(x, llvm::ConstantFP::get(f64Ty, 0.0));
  B.CreateRet(B.CreateSelect(isNeg, negX, x));
}

static void definePascalSqrtBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_sqrt");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* sqrtF = getOrCreateF64Fn(M, C, "sqrt");
  B.CreateRet(B.CreateCall(sqrtF, {W->getArg(0)}));
}

static void definePascalTruncBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_trunc");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* truncF    = getOrCreateF64Fn(M, C, "trunc");
  auto* truncated = B.CreateCall(truncF, {W->getArg(0)});
  B.CreateRet(B.CreateFPToSI(truncated, i64Ty));
}

static void definePascalRoundBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_round");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* roundF  = getOrCreateF64Fn(M, C, "round");
  auto* rounded = B.CreateCall(roundF, {W->getArg(0)});
  B.CreateRet(B.CreateFPToSI(rounded, i64Ty));
}

static void definePascalOrdBoolBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_ord_bool");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateRet(B.CreateZExt(W->getArg(0), i64Ty));
}

// ---- String write ----

// write_cstr(ptr s) -> void
// Prints the PascalString data buffer via printf %s.
// IR function name stays write_cstr for golden file stability.
static void defineWriteCStrBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("write_cstr");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* strTy = getPascalStringStructTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* printfF = getOrCreatePrintf(M, C);
  auto* fmtG    = getOrCreateCString(M, C, ".fmt.cstr", "%s");
  auto* data    = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(0), 2), "data");
  B.CreateCall(printfF, {cStringPtr(B, fmtG), data});
  B.CreateRetVoid();
}

// ---- String runtime (L1a + L1b) ----

static void definePascalStringFreeBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_string_free");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* releaseF = getOrCreateBucleArcRelease(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateCall(releaseF, {W->getArg(0)});
  B.CreateRetVoid();
}

// pascal_string_from_literal(ptr cstr, i64 len) -> ptr
static void definePascalStringFromLiteralBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_string_from_literal");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* strTy = getPascalStringStructTy(C);
  auto* allocF  = getOrCreatePascalStringAlloc(M, C);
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

// pascal_string_length(ptr s) -> i64
static void definePascalStringLengthBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_string_length");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* strTy = getPascalStringStructTy(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateRet(B.CreateLoad(i64Ty, B.CreateStructGEP(strTy, W->getArg(0), 0)));
}

// pascal_string_concat(ptr a, ptr b) -> ptr
static void definePascalStringConcatBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_string_concat");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty    = llvm::Type::getInt8Ty(C);
  auto* i8Ptr   = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty   = llvm::Type::getInt64Ty(C);
  auto* strTy   = getPascalStringStructTy(C);
  auto* allocF  = getOrCreatePascalStringAlloc(M, C);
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

// pascal_string_copy(ptr s, i64 from, i64 count) -> ptr
// Pascal Copy: from is 1-based; count is clamped to available chars.
static void definePascalStringCopyBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_string_copy");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i8Ty   = llvm::Type::getInt8Ty(C);
  auto* i8Ptr  = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty  = llvm::Type::getInt64Ty(C);
  auto* strTy   = getPascalStringStructTy(C);
  auto* allocF  = getOrCreatePascalStringAlloc(M, C);
  auto* memcpyF = getOrCreateMemcpy(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* s      = W->getArg(0);
  auto* from   = W->getArg(1);
  auto* count  = W->getArg(2);
  auto* srcLen = B.CreateLoad(i64Ty, B.CreateStructGEP(strTy, s, 0), "srclen");
  auto* start  = B.CreateSub(from, llvm::ConstantInt::get(i64Ty, 1), "start");
  auto* avail  = B.CreateSub(srcLen, start, "avail");
  auto* useCount = B.CreateICmpSLE(count, avail, "usecount");
  auto* actual   = B.CreateSelect(useCount, count, avail, "actual");
  auto* pos      = B.CreateICmpSLT(actual, llvm::ConstantInt::get(i64Ty, 0), "neg");
  auto* safe     = B.CreateSelect(pos, llvm::ConstantInt::get(i64Ty, 0), actual, "safe");
  auto* r      = B.CreateCall(allocF, {safe}, "r");
  auto* sData  = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, s, 2), "sdata");
  auto* src    = B.CreateGEP(i8Ty, sData, {start}, "src");
  auto* rData  = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, r, 2), "rdata");
  B.CreateCall(memcpyF, {rData, src, safe});
  B.CreateStore(llvm::ConstantInt::get(i8Ty, 0),
                B.CreateGEP(i8Ty, rData, {safe}, "term"));
  B.CreateStore(safe, B.CreateStructGEP(strTy, r, 0));
  B.CreateRet(r);
}

// pascal_string_copy_heap(ptr s) -> ptr
// ARC retain: both caller and assignee share the same PascalString object.
static void definePascalStringCopyHeapBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_string_copy_heap");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* retainF = getOrCreateBucleArcRetain(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  B.CreateRet(B.CreateCall(retainF, {W->getArg(0)}));
}

// pascal_string_pos(ptr sub, ptr s) -> i64
// Returns 1-based index of sub in s, or 0 if not found.
static void definePascalStringPosBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_string_pos");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* strTy = getPascalStringStructTy(C);
  auto* strstrF = getOrCreateStrFn(M, C, "strstr", i8Ptr, {i8Ptr, i8Ptr});
  auto* null    = llvm::ConstantPointerNull::get(i8Ptr);
  auto* entryBB = llvm::BasicBlock::Create(C, "entry", W);
  auto* foundBB = llvm::BasicBlock::Create(C, "found", W);
  auto* missBB  = llvm::BasicBlock::Create(C, "miss",  W);
  llvm::IRBuilder<> B(entryBB);
  auto* subData = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(0), 2));
  auto* sData   = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(1), 2));
  auto* hit     = B.CreateCall(strstrF, {sData, subData}, "hit");
  B.CreateCondBr(B.CreateICmpEQ(hit, null), missBB, foundBB);
  B.SetInsertPoint(foundBB);
  auto* hitInt  = B.CreatePtrToInt(hit,   i64Ty);
  auto* baseInt = B.CreatePtrToInt(sData, i64Ty);
  B.CreateRet(B.CreateAdd(B.CreateSub(hitInt, baseInt),
                           llvm::ConstantInt::get(i64Ty, 1)));
  B.SetInsertPoint(missBB);
  B.CreateRet(llvm::ConstantInt::get(i64Ty, 0));
}

// pascal_string_eq(ptr a, ptr b) -> i64
// Returns 1 if content equal, 0 otherwise.
static void definePascalStringEqBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_string_eq");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* strTy = getPascalStringStructTy(C);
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

// pascal_string_insert(ptr sub, ptr s, i64 pos) -> void
// In-place: inserts sub into s at pos (1-based); reallocates data if needed.
static void definePascalStringInsertBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_string_insert");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty     = llvm::Type::getInt8Ty(C);
  auto* i8Ptr    = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty    = llvm::Type::getInt64Ty(C);
  auto* strTy    = getPascalStringStructTy(C);
  auto* memcpyF  = getOrCreateMemcpy(M, C);
  auto* memmoveF = getOrCreateMemmove(M, C);
  auto* reallocF = getOrCreateRealloc(M, C);
  auto* i64z     = llvm::ConstantInt::get(i64Ty, 0);
  auto* entryBB  = llvm::BasicBlock::Create(C, "entry",     W);
  auto* doBB     = llvm::BasicBlock::Create(C, "do_insert", W);
  auto* exitBB   = llvm::BasicBlock::Create(C, "exit",      W);
  llvm::IRBuilder<> B(entryBB);
  auto* sub    = W->getArg(0);
  auto* s      = W->getArg(1);
  auto* pos    = W->getArg(2);
  auto* subLen = B.CreateLoad(i64Ty, B.CreateStructGEP(strTy, sub, 0), "sublen");
  B.CreateCondBr(B.CreateICmpEQ(subLen, i64z), exitBB, doBB);
  B.SetInsertPoint(doBB);
  auto* sLen   = B.CreateLoad(i64Ty, B.CreateStructGEP(strTy, s, 0), "slen");
  auto* sCap   = B.CreateLoad(i64Ty, B.CreateStructGEP(strTy, s, 1), "scap");
  auto* newLen = B.CreateAdd(sLen, subLen, "newlen");
  auto* at0    = B.CreateSub(pos, llvm::ConstantInt::get(i64Ty, 1));
  auto* at1    = B.CreateSelect(B.CreateICmpSLT(at0, i64z), i64z, at0);
  auto* at     = B.CreateSelect(B.CreateICmpSGT(at1, sLen), sLen, at1, "at");
  auto* sDataP   = B.CreateStructGEP(strTy, s, 2, "sdatap");
  auto* sData    = B.CreateLoad(i8Ptr, sDataP, "sdata");
  auto* needReal = B.CreateICmpSGE(newLen, sCap);
  auto* newCap   = B.CreateAdd(newLen, llvm::ConstantInt::get(i64Ty, 16));
  auto* rData    = B.CreateCall(reallocF, {sData, newCap}, "rdata");
  auto* fData    = B.CreateSelect(needReal, rData, sData, "fdata");
  B.CreateStore(fData, sDataP);
  B.CreateStore(B.CreateSelect(needReal, newCap, sCap), B.CreateStructGEP(strTy, s, 1));
  auto* tail   = B.CreateSub(sLen, at, "tail");
  auto* movDst = B.CreateGEP(i8Ty, fData, {B.CreateAdd(at, subLen)});
  auto* movSrc = B.CreateGEP(i8Ty, fData, {at});
  B.CreateCall(memmoveF, {movDst, movSrc, tail});
  auto* subData = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, sub, 2), "subdata");
  B.CreateCall(memcpyF, {B.CreateGEP(i8Ty, fData, {at}), subData, subLen});
  B.CreateStore(llvm::ConstantInt::get(i8Ty, 0), B.CreateGEP(i8Ty, fData, {newLen}));
  B.CreateStore(newLen, B.CreateStructGEP(strTy, s, 0));
  B.CreateBr(exitBB);
  B.SetInsertPoint(exitBB);
  B.CreateRetVoid();
}

// pascal_string_delete(ptr s, i64 pos, i64 count) -> void
// In-place delete: removes count chars starting at pos (1-based).
static void definePascalStringDeleteBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_string_delete");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty     = llvm::Type::getInt8Ty(C);
  auto* i8Ptr    = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty    = llvm::Type::getInt64Ty(C);
  auto* strTy    = getPascalStringStructTy(C);
  auto* memmoveF = getOrCreateMemmove(M, C);
  auto* i64z     = llvm::ConstantInt::get(i64Ty, 0);
  auto* entryBB  = llvm::BasicBlock::Create(C, "entry",  W);
  auto* doBB     = llvm::BasicBlock::Create(C, "do_del", W);
  auto* exitBB   = llvm::BasicBlock::Create(C, "exit",   W);
  llvm::IRBuilder<> B(entryBB);
  auto* s     = W->getArg(0);
  auto* pos   = W->getArg(1);
  auto* count = W->getArg(2);
  auto* sLen  = B.CreateLoad(i64Ty, B.CreateStructGEP(strTy, s, 0), "slen");
  auto* at0   = B.CreateSub(pos, llvm::ConstantInt::get(i64Ty, 1), "at0");
  auto* skip  = B.CreateOr(B.CreateICmpSGE(at0, sLen),
                            B.CreateICmpSLE(count, i64z), "skip");
  B.CreateCondBr(skip, exitBB, doBB);
  B.SetInsertPoint(doBB);
  auto* avail  = B.CreateSub(sLen, at0, "avail");
  auto* actual = B.CreateSelect(B.CreateICmpSLE(count, avail), count, avail, "actual");
  auto* sData  = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, s, 2), "sdata");
  auto* dst    = B.CreateGEP(i8Ty, sData, {at0});
  auto* src    = B.CreateGEP(i8Ty, sData, {B.CreateAdd(at0, actual)});
  auto* tail   = B.CreateSub(avail, actual, "tail");
  B.CreateCall(memmoveF, {dst, src, tail});
  auto* newLen = B.CreateSub(sLen, actual, "newlen");
  B.CreateStore(llvm::ConstantInt::get(i8Ty, 0), B.CreateGEP(i8Ty, sData, {newLen}));
  B.CreateStore(newLen, B.CreateStructGEP(strTy, s, 0));
  B.CreateBr(exitBB);
  B.SetInsertPoint(exitBB);
  B.CreateRetVoid();
}

// pascal_string_arc_destructor(ptr payload) -> void
static void definePascalStringArcDestructorBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_string_arc_destructor");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* strTy = getPascalStringStructTy(C);
  auto* freeF = getOrCreateFree(M, C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* data = B.CreateLoad(i8Ptr, B.CreateStructGEP(strTy, W->getArg(0), 2), "data");
  B.CreateCall(freeF, {data});
  B.CreateRetVoid();
}

// pascal_strings_init() -> void
// Idempotent: registers the PascalString type if not yet registered.
static void definePascalStringsInitBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_strings_init");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* regF  = getOrCreateBucleArcRegisterType(M, C);
  auto* descG = getOrCreatePascalStringDesc(M, C);
  auto* tidG  = getOrCreatePascalStringTypeId(M, C);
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

// pascal_string_alloc(i64 cap) -> ptr
// ARC-managed PascalString; calls pascal_strings_init lazily.
static void definePascalStringAllocBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_string_alloc");
  if (!W || !W->empty()) return;
  W->setLinkage(llvm::Function::InternalLinkage);
  auto& C = M.getContext();
  auto* i8Ty    = llvm::Type::getInt8Ty(C);
  auto* i32Ty   = llvm::Type::getInt32Ty(C);
  auto* i64Ty   = llvm::Type::getInt64Ty(C);
  auto* strTy   = getPascalStringStructTy(C);
  auto* mallocF = getOrCreateMalloc(M, C);
  auto* allocF  = getOrCreateBucleArcAlloc(M, C);
  auto* tidG    = getOrCreatePascalStringTypeId(M, C);
  auto* initFT = llvm::FunctionType::get(llvm::Type::getVoidTy(C), {}, false);
  auto* initF  = llvm::cast<llvm::Function>(
      M.getOrInsertFunction("pascal_strings_init", initFT).getCallee());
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

// pascal_set_fill_range(ptr words, i64 lo, i64 hi, i64 base_low) -> void
static void definePascalSetFillRangeBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_set_fill_range");
  if (!W || !W->empty()) return;
  auto& C    = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* words    = W->getArg(0);
  auto* lo       = W->getArg(1);
  auto* hi       = W->getArg(2);
  auto* base_low = W->getArg(3);
  auto* entryBB  = llvm::BasicBlock::Create(C, "entry",       W);
  auto* headerBB = llvm::BasicBlock::Create(C, "loop.header", W);
  auto* bodyBB   = llvm::BasicBlock::Create(C, "loop.body",   W);
  auto* exitBB   = llvm::BasicBlock::Create(C, "exit",        W);
  llvm::IRBuilder<> B(entryBB);
  B.CreateBr(headerBB);
  B.SetInsertPoint(headerBB);
  auto* phi = B.CreatePHI(i64Ty, 2, "i");
  phi->addIncoming(lo, entryBB);
  B.CreateCondBr(B.CreateICmpSLE(phi, hi, "cmp"), bodyBB, exitBB);
  B.SetInsertPoint(bodyBB);
  auto* offset  = B.CreateSub(phi, base_low, "offset");
  auto* wordIdx = B.CreateLShr(offset, llvm::ConstantInt::get(i64Ty, 6), "widx");
  auto* bitIdx  = B.CreateAnd(offset, llvm::ConstantInt::get(i64Ty, 63), "bidx");
  auto* mask    = B.CreateShl(llvm::ConstantInt::get(i64Ty, 1), bitIdx, "mask");
  auto* wPtr    = B.CreateGEP(i64Ty, words, {wordIdx}, "wptr");
  auto* word    = B.CreateLoad(i64Ty, wPtr, "word");
  B.CreateStore(B.CreateOr(word, mask, "nword"), wPtr);
  auto* iNext   = B.CreateAdd(phi, llvm::ConstantInt::get(i64Ty, 1), "inext");
  phi->addIncoming(iNext, bodyBB);
  B.CreateBr(headerBB);
  B.SetInsertPoint(exitBB);
  B.CreateRetVoid();
}

} // namespace

void registerPascalliRuntime() {
    registerLanguageRuntime("pascalli", [](llvm::Module& M) {
      // Math helpers
      definePascalAbsI64BodyIfNeeded(M);
      definePascalAbsF64BodyIfNeeded(M);
      definePascalSqrtBodyIfNeeded(M);
      definePascalTruncBodyIfNeeded(M);
      definePascalRoundBodyIfNeeded(M);
      definePascalOrdBoolBodyIfNeeded(M);
      // String write
      defineWriteCStrBodyIfNeeded(M);
      // String runtime (L1a + L1b) — dependency order:
      //   from_literal/concat declare pascal_string_alloc;
      //   pascal_string_alloc (when filled) declares pascal_strings_init;
      //   pascal_strings_init (when filled) creates kPascalStringDesc which
      //   declares pascal_string_arc_destructor.
      definePascalStringFreeBodyIfNeeded(M);
      definePascalStringFromLiteralBodyIfNeeded(M);   // declares pascal_string_alloc
      definePascalStringConcatBodyIfNeeded(M);         // declares pascal_string_alloc
      definePascalStringCopyHeapBodyIfNeeded(M);       // declares bucle_arc_retain
      definePascalStringAllocBodyIfNeeded(M);          // fills alloc; declares pascal_strings_init
      definePascalStringCopyBodyIfNeeded(M);
      definePascalStringsInitBodyIfNeeded(M);          // fills init; declares pascal_string_arc_destructor
      definePascalStringArcDestructorBodyIfNeeded(M);
      definePascalStringLengthBodyIfNeeded(M);
      definePascalStringPosBodyIfNeeded(M);
      definePascalStringEqBodyIfNeeded(M);
      definePascalStringInsertBodyIfNeeded(M);
      definePascalStringDeleteBodyIfNeeded(M);
      definePascalStringViewAdaptersIfNeeded(M);
      ::bucle::runtime::materializeFixedStringRuntime(M, {
        "pascal",
        "write_fixed_cstr",
        "pascal_fixed_string_capacity_error",
        "pascal_fixed_string_init_literal",
        "pascal_fixed_string_copy",
        "pascal_fixed_string_from_arc",
        "pascal_fixed_string_to_arc",
        "pascal_fixed_string_view_data",
        "pascal_fixed_string_view_length",
        "pascal_fixed_string_ref_length_address",
        "pascal_string_view_equal",
        "pascal_string_view_concat",
        "pascal_string_view_copy",
        "pascal_string_view_pos",
        "pascal_fixed_string_ref_insert",
        "pascal_fixed_string_ref_delete",
        "pascal_string_view_data",
        "pascal_string_view_length",
        "pascal_string_from_literal"
      });
      // Fixed-to/from-ARC helpers may declare the view adapters on demand.
      // Fill any declarations created during materialization in the same pass.
      definePascalStringViewAdaptersIfNeeded(M);
      definePascalSetFillRangeBodyIfNeeded(M);
    });
}

} // namespace bucle::runtime
