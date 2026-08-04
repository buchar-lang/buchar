// =============================================
// File: include\bucle\compiler\backend\llvm\jit.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_COMPILER_BACKEND_LLVM_JIT_HPP
#define BUCLE_COMPILER_BACKEND_LLVM_JIT_HPP

#include <bucle/compiler/backend/llvm/pipeline.hpp>

#include <memory>
#include <string>
#include <vector>

namespace llvm {
class LLVMContext;
class Module;
} // namespace llvm

namespace bucle::llvmutil {

// One independently lowered LLVM module and its owning context. Programs and
// imported units retain separate contexts and are joined by ORC's symbol domain.
struct InMemoryModule {
  InMemoryModule();
  InMemoryModule(std::unique_ptr<llvm::LLVMContext> context,
                 std::unique_ptr<llvm::Module> module);
  InMemoryModule(InMemoryModule&& other) noexcept;
  InMemoryModule& operator=(InMemoryModule&& other) noexcept;
  ~InMemoryModule();

  InMemoryModule(const InMemoryModule&) = delete;
  InMemoryModule& operator=(const InMemoryModule&) = delete;

  std::unique_ptr<llvm::LLVMContext> context;
  std::unique_ptr<llvm::Module> module;
};

struct JITExecutionResult {
  bool ok = false;
  int exitCode = 9;
  std::string error;
};

// Add every module to one ORC JITDylib, run constructors, call the generated
// zero-argument i32 main(), then run deinitializers after a normal return.
JITExecutionResult executeInMemory(std::vector<InMemoryModule> modules,
                                   OptLevel optLevel);

} // namespace bucle::llvmutil

#endif // BUCLE_COMPILER_BACKEND_LLVM_JIT_HPP
