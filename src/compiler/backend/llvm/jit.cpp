// =============================================
// File: src\compiler\backend\llvm\jit.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/backend/llvm/jit.hpp>

#include <bucle/compiler/backend/llvm/opt_pipeline.hpp>

#include <llvm/ExecutionEngine/Orc/AbsoluteSymbols.h>
#include <llvm/ExecutionEngine/Orc/ExecutionUtils.h>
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

// The Windows UCRT declares printf/scanf/snprintf as inline shims over
// __stdio_common_* rather than exporting them, so no amount of process searching
// finds them and they are supplied by hand. Definitions in a JITDylib are found
// before its generators run, so these keep winning over the process search added
// below.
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

// BUCLE/RUNTIME-2: everything else the runtime reaches - malloc, free, memset,
// memcpy, pow, exit, atof, strcmp - is an ordinary export of the CRT the
// compiler is itself linked against, so the process is the right place to look
// for it.
//
// This is not a repair of a broken path: the object linking layer's memory
// manager already falls back to an in-process search while it links an object,
// which is why programs ran before this existed even though the JIT defined
// only three symbols by hand. It states the policy instead of inheriting it
// from an object-layer default - and, unlike that fallback, it answers a bare
// `lookup`, which is what lets resolveSymbolsInJIT below check a fragment's
// externals without executing anything that happens to call them.
llvm::Error addProcessSymbolGenerator(llvm::orc::LLJIT& jit) {
  auto generator = llvm::orc::DynamicLibrarySearchGenerator::GetForCurrentProcess(
      jit.getDataLayout().getGlobalPrefix());
  if (!generator) return generator.takeError();
  jit.getMainJITDylib().addGenerator(std::move(*generator));
  return llvm::Error::success();
}

// One LLJIT with the symbol resolution both consumers share.
llvm::Expected<std::unique_ptr<llvm::orc::LLJIT>> makeJIT(OptLevel optLevel) {
  initializeNativeTargetOnce();

  auto targetBuilder = llvm::orc::JITTargetMachineBuilder::detectHost();
  if (!targetBuilder) return targetBuilder.takeError();
  targetBuilder->setCodeGenOptLevel(mapOptLevel(optLevel));

  auto jit = llvm::orc::LLJITBuilder()
                 .setJITTargetMachineBuilder(std::move(*targetBuilder))
                 .create();
  if (!jit) return jit.takeError();
  if (llvm::Error error = defineHostRuntimeSymbols(**jit))
    return std::move(error);
  if (llvm::Error error = addProcessSymbolGenerator(**jit))
    return std::move(error);
  return jit;
}

} // namespace

JITExecutionResult executeInMemory(std::vector<InMemoryModule> modules,
                                   OptLevel optLevel) {
  if (modules.empty()) {
    JITExecutionResult result;
    result.error = "no LLVM modules were supplied for execution";
    return result;
  }

  auto jitExpected = makeJIT(optLevel);
  if (!jitExpected) return failure(jitExpected.takeError());
  std::unique_ptr<llvm::orc::LLJIT> jit = std::move(*jitExpected);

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

JITSymbolResolution resolveSymbolsInJIT(const std::vector<std::string>& symbols) {
  JITSymbolResolution result;

  auto jitExpected = makeJIT(OptLevel::O0);
  if (!jitExpected) {
    result.error = llvm::toString(jitExpected.takeError());
    return result;
  }
  std::unique_ptr<llvm::orc::LLJIT> jit = std::move(*jitExpected);

  for (const std::string& symbol : symbols) {
    auto found = jit->lookup(symbol);
    if (found) continue;
    llvm::consumeError(found.takeError());
    result.unresolved.push_back(symbol);
  }
  result.ok = true;
  return result;
}

} // namespace bucle::llvmutil
