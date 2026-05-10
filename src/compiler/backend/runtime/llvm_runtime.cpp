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

} // namespace

void materializeBuiltinRuntime(llvm::Module& module) {
  defineWriteI64BodyIfNeeded(module);
  defineWriteF64BodyIfNeeded(module);
  defineWriteBoolBodyIfNeeded(module);
  defineWriteCStrBodyIfNeeded(module);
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
}

} // namespace bucle::runtime
