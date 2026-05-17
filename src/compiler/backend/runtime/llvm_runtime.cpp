// =============================================
// File: src\compiler\backend\runtime\llvm_runtime.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/backend/runtime/llvm_runtime.hpp>

#include <llvm/IR/Constants.h>
#include <llvm/IR/DerivedTypes.h>
#include <llvm/IR/Function.h>
#include <llvm/IR/GlobalVariable.h>
#include <llvm/IR/IRBuilder.h>
#include <llvm/IR/LLVMContext.h>
#include <llvm/IR/Module.h>
#include <llvm/IR/Type.h>

namespace bucle::runtime {
namespace {

static llvm::Function* getOrCreatePrintf(llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* F = M.getFunction("printf")) return F;
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i8Ty = llvm::Type::getInt8Ty(C);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* FT = llvm::FunctionType::get(i32Ty, {i8Ptr}, true);
  return llvm::Function::Create(FT, llvm::Function::ExternalLinkage, "printf", &M);
}

static llvm::Function* getOrCreateScanf(llvm::Module& M, llvm::LLVMContext& C) {
  if (auto* F = M.getFunction("scanf")) return F;
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* FT = llvm::FunctionType::get(i32Ty, {i8Ptr}, true);
  return llvm::Function::Create(FT, llvm::Function::ExternalLinkage, "scanf", &M);
}

static llvm::GlobalVariable* getOrCreateCString(llvm::Module& M,
                                                llvm::LLVMContext& C,
                                                const char* name,
                                                const char* text) {
  if (auto* G = M.getNamedGlobal(name)) return G;
  auto bytes = llvm::ConstantDataArray::getString(C, text, true);
  auto* arrTy = bytes->getType();
  auto* G = new llvm::GlobalVariable(
    M, arrTy, true, llvm::GlobalValue::PrivateLinkage, bytes, name);
  G->setUnnamedAddr(llvm::GlobalValue::UnnamedAddr::Global);
  G->setAlignment(llvm::MaybeAlign(1));
  return G;
}

static llvm::Value* cStringPtr(llvm::IRBuilder<>& B, llvm::GlobalVariable* G) {
  auto& C = B.getContext();
  auto* zero32 = llvm::ConstantInt::get(llvm::Type::getInt32Ty(C), 0);
  return B.CreateInBoundsGEP(G->getValueType(), G, {zero32, zero32});
}

static void defineWriteI64BodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("write_i64");
  if (!W || !W->empty()) return;

  auto& C = M.getContext();
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);

  auto* printfF = getOrCreatePrintf(M, C);
  auto* fmtG = getOrCreateCString(M, C, ".fmt.i64", "%lld");
  llvm::Value* x = W->getArg(0);
  B.CreateCall(printfF, {cStringPtr(B, fmtG), x});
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
  llvm::Value* x = W->getArg(0);
  B.CreateCall(printfF, {cStringPtr(B, fmtG), x});
  B.CreateRetVoid();
}

static void defineWriteCStrBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("write_cstr");
  if (!W || !W->empty()) return;

  auto& C = M.getContext();
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);

  auto* printfF = getOrCreatePrintf(M, C);
  auto* fmtG = getOrCreateCString(M, C, ".fmt.cstr", "%s");
  llvm::Value* text = W->getArg(0);
  B.CreateCall(printfF, {cStringPtr(B, fmtG), text});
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
  llvm::Value* truePtr = cStringPtr(B, trueG);
  llvm::Value* falsePtr = cStringPtr(B, falseG);
  llvm::Value* text = B.CreateSelect(cond, truePtr, falsePtr);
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
  // Argument is i64; truncate to i32 for printf %c.
  llvm::Value* x = W->getArg(0);
  llvm::Value* x32 = B.CreateTrunc(x, llvm::Type::getInt32Ty(C));
  B.CreateCall(printfF, {cStringPtr(B, fmtG), x32});
  B.CreateRetVoid();
}

static void defineReadLineBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("read_line");
  if (!W || !W->empty()) return;

  auto& C = M.getContext();
  auto* i8Ty = llvm::Type::getInt8Ty(C);
  auto* i32Ty = llvm::Type::getInt32Ty(C);

  // Static 256-byte buffer (fine for an academic VM).
  auto* bufTy = llvm::ArrayType::get(i8Ty, 256);
  auto* bufG  = new llvm::GlobalVariable(
    M, bufTy, false, llvm::GlobalValue::PrivateLinkage,
    llvm::ConstantAggregateZero::get(bufTy), "_read_line_buf");
  bufG->setAlignment(llvm::MaybeAlign(1));

  // Use scanf instead of fgets to avoid the Windows CRT stdin symbol issue.
  // "%255[^\n]" reads up to 255 non-newline characters (newline not stored).
  // "%*c"       consumes the trailing newline without storing it.
  // For an empty line the first scanf returns 0 and buf stays as ""; the
  // second still drains the newline so the next read starts fresh.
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
  auto* result = B.CreateLoad(i64Ty, slot);
  B.CreateRet(result);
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
  auto* result = B.CreateLoad(f64Ty, slot);
  B.CreateRet(result);
}

// Helper: declare a (f64)->f64 C math function if not yet present.
static llvm::Function* getOrCreateF64Fn(llvm::Module& M, llvm::LLVMContext& C,
                                        const char* name) {
  if (auto* F = M.getFunction(name)) return F;
  auto* f64Ty = llvm::Type::getDoubleTy(C);
  auto* FT = llvm::FunctionType::get(f64Ty, {f64Ty}, false);
  return llvm::Function::Create(FT, llvm::Function::ExternalLinkage, name, &M);
}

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
  // fabs via inline select: x < 0.0 ? -x : x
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
  // Delegate to C library sqrt(double)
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
  // C library trunc(double) -> double, then fptosi
  auto* truncF = getOrCreateF64Fn(M, C, "trunc");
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
  // C library round(double) -> double (half-away-from-zero), then fptosi
  auto* roundF = getOrCreateF64Fn(M, C, "round");
  auto* rounded = B.CreateCall(roundF, {W->getArg(0)});
  B.CreateRet(B.CreateFPToSI(rounded, i64Ty));
}

// Helper: declare a (i8*)->i8* or (i8*,i8*)->i8* C string function.
static llvm::Function* getOrCreateStrFn(llvm::Module& M, llvm::LLVMContext& C,
                                        const char* name,
                                        llvm::Type* retTy,
                                        std::initializer_list<llvm::Type*> params) {
  if (auto* F = M.getFunction(name)) return F;
  auto* FT = llvm::FunctionType::get(retTy, llvm::ArrayRef<llvm::Type*>(params), false);
  return llvm::Function::Create(FT, llvm::Function::ExternalLinkage, name, &M);
}

static void definePascalStrlenBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_strlen");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ptr = llvm::PointerType::get(llvm::Type::getInt8Ty(C), 0);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* strlenF = getOrCreateStrFn(M, C, "strlen", i64Ty, {i8Ptr});
  B.CreateRet(B.CreateCall(strlenF, {W->getArg(0)}));
}

static void definePascalConcatBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_concat");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  // Static 2 KB concat buffer.
  auto* bufTy = llvm::ArrayType::get(i8Ty, 2048);
  auto* bufG  = new llvm::GlobalVariable(M, bufTy, false,
      llvm::GlobalValue::PrivateLinkage,
      llvm::ConstantAggregateZero::get(bufTy), "_concat_buf");
  bufG->setAlignment(llvm::MaybeAlign(1));
  auto* strcpyF = getOrCreateStrFn(M, C, "strcpy", i8Ptr, {i8Ptr, i8Ptr});
  auto* strcatF = getOrCreateStrFn(M, C, "strcat", i8Ptr, {i8Ptr, i8Ptr});
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* zero = llvm::ConstantInt::get(i32Ty, 0);
  auto* bufPtr = B.CreateInBoundsGEP(bufTy, bufG, {zero, zero});
  B.CreateCall(strcpyF, {bufPtr, W->getArg(0)});
  B.CreateCall(strcatF, {bufPtr, W->getArg(1)});
  B.CreateRet(bufPtr);
}

static void definePascalCopyBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_copy");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  auto* i32Ty = llvm::Type::getInt32Ty(C);
  // Static 2 KB copy buffer.
  auto* bufTy = llvm::ArrayType::get(i8Ty, 2048);
  auto* bufG  = new llvm::GlobalVariable(M, bufTy, false,
      llvm::GlobalValue::PrivateLinkage,
      llvm::ConstantAggregateZero::get(bufTy), "_copy_buf");
  bufG->setAlignment(llvm::MaybeAlign(1));
  // strncpy(i8*, i8*, i64) -> i8*
  auto* strncpyF = getOrCreateStrFn(M, C, "strncpy", i8Ptr, {i8Ptr, i8Ptr, i64Ty});
  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);
  auto* zero32 = llvm::ConstantInt::get(i32Ty, 0);
  auto* bufPtr = B.CreateInBoundsGEP(bufTy, bufG, {zero32, zero32});
  // src = s + (from - 1)  [convert 1-based to 0-based]
  auto* from0  = B.CreateSub(W->getArg(1), llvm::ConstantInt::get(i64Ty, 1));
  auto* src    = B.CreateGEP(i8Ty, W->getArg(0), {from0});
  B.CreateCall(strncpyF, {bufPtr, src, W->getArg(2)});
  // Null-terminate: bufPtr[count] = '\0'
  auto* termPtr = B.CreateGEP(i8Ty, bufPtr, {W->getArg(2)});
  B.CreateStore(llvm::ConstantInt::get(i8Ty, 0), termPtr);
  B.CreateRet(bufPtr);
}

static void definePascalPosBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_pos");
  if (!W || !W->empty()) return;
  auto& C = M.getContext();
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* i64Ty = llvm::Type::getInt64Ty(C);
  // strstr(haystack, needle) -> i8*
  auto* strstrF = getOrCreateStrFn(M, C, "strstr", i8Ptr, {i8Ptr, i8Ptr});
  auto* found_bb    = llvm::BasicBlock::Create(C, "found", W);
  auto* notfound_bb = llvm::BasicBlock::Create(C, "notfound", W);
  auto* entry_bb    = llvm::BasicBlock::Create(C, "entry", W);
  // Reorder blocks so entry comes first in the function
  entry_bb->moveBefore(found_bb);
  llvm::IRBuilder<> B(entry_bb);
  auto* needle   = W->getArg(0);
  auto* haystack = W->getArg(1);
  auto* hit = B.CreateCall(strstrF, {haystack, needle});
  auto* isNull = B.CreateICmpEQ(hit,
      llvm::ConstantPointerNull::get(llvm::PointerType::get(i8Ty, 0)));
  B.CreateCondBr(isNull, notfound_bb, found_bb);
  B.SetInsertPoint(found_bb);
  // Pascal Pos is 1-based: offset = (hit - haystack) + 1
  auto* hitInt = B.CreatePtrToInt(hit, i64Ty);
  auto* baseInt = B.CreatePtrToInt(haystack, i64Ty);
  B.CreateRet(B.CreateAdd(B.CreateSub(hitInt, baseInt),
                           llvm::ConstantInt::get(i64Ty, 1)));
  B.SetInsertPoint(notfound_bb);
  B.CreateRet(llvm::ConstantInt::get(i64Ty, 0));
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

static void definePascalSetFillRangeBodyIfNeeded(llvm::Module& M) {
  llvm::Function* W = M.getFunction("pascal_set_fill_range");
  if (!W || !W->empty()) return;
  auto& Ctx  = M.getContext();
  auto* i64Ty = llvm::Type::getInt64Ty(Ctx);
  // words(ptr), lo(i64), hi(i64), base_low(i64)
  auto* words    = W->getArg(0);
  auto* lo       = W->getArg(1);
  auto* hi       = W->getArg(2);
  auto* base_low = W->getArg(3);

  auto* entryBB  = llvm::BasicBlock::Create(Ctx, "entry",       W);
  auto* headerBB = llvm::BasicBlock::Create(Ctx, "loop.header", W);
  auto* bodyBB   = llvm::BasicBlock::Create(Ctx, "loop.body",   W);
  auto* exitBB   = llvm::BasicBlock::Create(Ctx, "exit",        W);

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

void materializeBuiltinRuntime(llvm::Module& module) {
  defineWriteI64BodyIfNeeded(module);
  defineWriteF64BodyIfNeeded(module);
  defineWriteBoolBodyIfNeeded(module);
  defineWriteCStrBodyIfNeeded(module);
  defineWriteCharI64BodyIfNeeded(module);
  defineWriteNewlineBodyIfNeeded(module);
  defineReadLineBodyIfNeeded(module);
  defineReadI64BodyIfNeeded(module);
  defineReadF64BodyIfNeeded(module);
  definePascalAbsI64BodyIfNeeded(module);
  definePascalAbsF64BodyIfNeeded(module);
  definePascalSqrtBodyIfNeeded(module);
  definePascalTruncBodyIfNeeded(module);
  definePascalRoundBodyIfNeeded(module);
  definePascalOrdBoolBodyIfNeeded(module);
  definePascalStrlenBodyIfNeeded(module);
  definePascalConcatBodyIfNeeded(module);
  definePascalCopyBodyIfNeeded(module);
  definePascalPosBodyIfNeeded(module);
  definePascalSetFillRangeBodyIfNeeded(module);
}

} // namespace bucle::runtime
