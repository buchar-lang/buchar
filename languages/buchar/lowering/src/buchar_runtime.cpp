// =============================================
// File: languages\buchar\lowering\src\buchar_runtime.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/compiler/backend/runtime/llvm_runtime.hpp>
#include <bucle/compiler/backend/runtime/llvm_runtime_helpers.hpp>

namespace bucle::runtime {
namespace {

// buchar_print_i64(i64 v) — print an integer followed by newline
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

// buchar_print_f64(f64 v) — print a float followed by newline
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

// buchar_print_bool(i1 v) — print "true" or "false" followed by newline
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

} // namespace

// Called by materializeBuiltinRuntime via registerLanguageRuntime("buchar", ...).
static void materializeBucharRuntime(llvm::Module& M) {
  defineBucharPrintI64BodyIfNeeded(M);
  defineBucharPrintF64BodyIfNeeded(M);
  defineBucharPrintBoolBodyIfNeeded(M);
}

namespace {
struct BucharRuntimeRegistrar {
  BucharRuntimeRegistrar() {
    registerLanguageRuntime("buchar", &materializeBucharRuntime);
  }
} g_buchar_runtime_registrar;
} // namespace

} // namespace bucle::runtime
