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
  auto* i8Ty  = llvm::Type::getInt8Ty(C);
  auto* i8Ptr = llvm::PointerType::get(i8Ty, 0);
  auto* i32Ty = llvm::Type::getInt32Ty(C);

  // Static 256-byte buffer (fine for an academic VM).
  auto* bufTy = llvm::ArrayType::get(i8Ty, 256);
  auto* bufG  = new llvm::GlobalVariable(
    M, bufTy, false, llvm::GlobalValue::PrivateLinkage,
    llvm::ConstantAggregateZero::get(bufTy), "_read_line_buf");
  bufG->setAlignment(llvm::MaybeAlign(1));

  // Declare fgets: ptr fgets(ptr, i32, ptr)
  llvm::Function* fgetsF = M.getFunction("fgets");
  if (!fgetsF) {
    auto* FT = llvm::FunctionType::get(i8Ptr, {i8Ptr, i32Ty, i8Ptr}, false);
    fgetsF = llvm::Function::Create(FT, llvm::Function::ExternalLinkage, "fgets", &M);
  }

  // Declare stdin as an external global ptr.
  llvm::GlobalVariable* stdinG = M.getNamedGlobal("stdin");
  if (!stdinG) {
    auto* ptrTy = llvm::PointerType::get(i8Ty, 0);
    stdinG = new llvm::GlobalVariable(
      M, ptrTy, false, llvm::GlobalValue::ExternalLinkage, nullptr, "stdin");
  }

  auto* BB = llvm::BasicBlock::Create(C, "entry", W);
  llvm::IRBuilder<> B(BB);

  auto* zero32 = llvm::ConstantInt::get(i32Ty, 0);
  llvm::Value* bufPtr = B.CreateInBoundsGEP(bufTy, bufG, {zero32, zero32});
  llvm::Value* stdinPtr = B.CreateLoad(llvm::PointerType::get(i8Ty, 0), stdinG);
  B.CreateCall(fgetsF, {bufPtr, llvm::ConstantInt::get(i32Ty, 256), stdinPtr});
  B.CreateRet(bufPtr);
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
}

} // namespace bucle::runtime
