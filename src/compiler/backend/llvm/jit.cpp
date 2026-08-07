// =============================================
// File: src\compiler\backend\llvm\jit.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/backend/llvm/jit.hpp>

#include <bucle/compiler/backend/llvm/opt_pipeline.hpp>

#include <llvm/ExecutionEngine/Orc/AbsoluteSymbols.h>
#include <llvm/ExecutionEngine/Orc/JITTargetMachineBuilder.h>
#include <llvm/ExecutionEngine/Orc/LLJIT.h>
#include <llvm/ExecutionEngine/Orc/ThreadSafeModule.h>
#include <llvm/IR/LLVMContext.h>
#include <llvm/IR/Module.h>
#include <llvm/Support/Error.h>
#include <llvm/Support/TargetSelect.h>

#include <cstdarg>
#include <cstddef>
#include <cstdio>
#include <memory>
#include <utility>

namespace bucle::llvmutil {

InMemoryModule::InMemoryModule() = default;

InMemoryModule::InMemoryModule(std::unique_ptr<llvm::LLVMContext> context,
                               std::unique_ptr<llvm::Module> module)
    : context(std::move(context)), module(std::move(module)) {}

InMemoryModule::InMemoryModule(InMemoryModule&& other) noexcept = default;

InMemoryModule& InMemoryModule::operator=(InMemoryModule&& other) noexcept {
  if (this == &other) return *this;
  // Destroy/move the module before its owning context. This mirrors ORC's
  // ThreadSafeModule ownership order and keeps LLVM values from outliving C.
  module = std::move(other.module);
  context = std::move(other.context);
  return *this;
}

InMemoryModule::~InMemoryModule() = default;

namespace {

llvm::CodeGenOptLevel mapOptLevel(OptLevel optLevel) {
  switch (optLevel) {
    case OptLevel::O0: return llvm::CodeGenOptLevel::None;
    case OptLevel::O1: return llvm::CodeGenOptLevel::Less;
    case OptLevel::O2: return llvm::CodeGenOptLevel::Default;
    case OptLevel::O3: return llvm::CodeGenOptLevel::Aggressive;
  }
  return llvm::CodeGenOptLevel::Default;
}

void initializeNativeTargetOnce() {
  static const bool initialized = [] {
    llvm::InitializeNativeTarget();
    llvm::InitializeNativeTargetAsmPrinter();
    llvm::InitializeNativeTargetAsmParser();
    return true;
  }();
  (void)initialized;
}

JITExecutionResult failure(llvm::Error error) {
  JITExecutionResult result;
  result.error = llvm::toString(std::move(error));
  return result;
}

int hostPrintf(const char* format, ...) {
  std::va_list args;
  va_start(args, format);
  const int result = std::vprintf(format, args);
  va_end(args);
  return result;
}

int hostScanf(const char* format, ...) {
  std::va_list args;
  va_start(args, format);
  const int result = std::vscanf(format, args);
  va_end(args);
  return result;
}

int hostSnprintf(char* buffer, std::size_t size, const char* format, ...) {
  std::va_list args;
  va_start(args, format);
  const int result = std::vsnprintf(buffer, size, format, args);
  va_end(args);
  return result;
}

llvm::Error defineHostRuntimeSymbols(llvm::orc::LLJIT& jit) {
  llvm::orc::SymbolMap symbols;
  symbols[jit.mangleAndIntern("printf")] = {
      llvm::orc::ExecutorAddr::fromPtr(&hostPrintf),
      llvm::JITSymbolFlags::Exported};
  symbols[jit.mangleAndIntern("scanf")] = {
      llvm::orc::ExecutorAddr::fromPtr(&hostScanf),
      llvm::JITSymbolFlags::Exported};
  symbols[jit.mangleAndIntern("snprintf")] = {
      llvm::orc::ExecutorAddr::fromPtr(&hostSnprintf),
      llvm::JITSymbolFlags::Exported};
  return jit.getMainJITDylib().define(
      llvm::orc::absoluteSymbols(std::move(symbols)));
}

} // namespace

JITExecutionResult executeInMemory(std::vector<InMemoryModule> modules,
                                   OptLevel optLevel) {
  if (modules.empty()) {
    JITExecutionResult result;
    result.error = "no LLVM modules were supplied for execution";
    return result;
  }

  initializeNativeTargetOnce();

  auto targetBuilder = llvm::orc::JITTargetMachineBuilder::detectHost();
  if (!targetBuilder) return failure(targetBuilder.takeError());
  targetBuilder->setCodeGenOptLevel(mapOptLevel(optLevel));

  auto jitExpected = llvm::orc::LLJITBuilder()
                         .setJITTargetMachineBuilder(std::move(*targetBuilder))
                         .create();
  if (!jitExpected) return failure(jitExpected.takeError());
  std::unique_ptr<llvm::orc::LLJIT> jit = std::move(*jitExpected);
  if (llvm::Error error = defineHostRuntimeSymbols(*jit))
    return failure(std::move(error));

  for (auto& input : modules) {
    if (!input.context || !input.module) {
      JITExecutionResult result;
      result.error = "an empty LLVM module was supplied for execution";
      return result;
    }
    input.module->setTargetTriple(jit->getTargetTriple());
    input.module->setDataLayout(jit->getDataLayout());
    // Same middle end as ahead-of-time emission, run after the data layout is
    // in place, so `bucle run` and `bucle compile` optimise identically.
    runMiddleEndPipeline(*input.module, optLevel);
    llvm::orc::ThreadSafeModule module(std::move(input.module),
                                       std::move(input.context));
    if (llvm::Error error = jit->addIRModule(std::move(module)))
      return failure(std::move(error));
  }

  llvm::orc::JITDylib& mainDylib = jit->getMainJITDylib();
  if (llvm::Error error = jit->initialize(mainDylib))
    return failure(std::move(error));

  auto mainSymbol = jit->lookup("main");
  if (!mainSymbol) return failure(mainSymbol.takeError());

  using MainFn = int (*)();
  MainFn mainFn = mainSymbol->toPtr<MainFn>();
  const int exitCode = mainFn();

  if (llvm::Error error = jit->deinitialize(mainDylib))
    return failure(std::move(error));

  JITExecutionResult result;
  result.ok = true;
  result.exitCode = exitCode;
  return result;
}

} // namespace bucle::llvmutil
