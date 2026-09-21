// =============================================
// File: include\bucle\compiler\backend\llvm\jit.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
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

// BUCLE/CMDLN-ARGS-1 (DG-CMDLN-A): what an in-memory program is told it was
// started with. The running process is the compiler, so its own command line is
// not the program's; executeInMemory composes this one, quoted by the C
// runtime's rules, and answers the program's GetCommandLineW with it. The
// program's runtime splits it back exactly as it splits an executable's.
struct ProgramCommandLine {
  std::string programName;             // reported as argument 0
  std::vector<std::string> arguments;  // UTF-8, reported as 1..count
};

// Add every module to one ORC JITDylib, run constructors, call the generated
// zero-argument i32 main(), then run deinitializers after a normal return.
//
// BUCLE/RUNTIME-14 (DG-RT14-A): with `wholeProgram`, the modules are first
// linked into one module in one context, so the middle end optimizes the whole
// program at once - the in-memory counterpart of an `--lto` link.
JITExecutionResult executeInMemory(
    std::vector<InMemoryModule> modules, OptLevel optLevel,
    bool wholeProgram = false,
    const ProgramCommandLine& commandLine = ProgramCommandLine());

// Which of `symbols` the JIT can resolve, using exactly the symbol resolution
// `executeInMemory` installs: the hand-defined host thunks first, then the
// process itself.
//
// BUCLE/RUNTIME-2 needs this because a C runtime fragment reaches a materially
// larger CRT surface than the three symbols jit.cpp used to define by hand, and
// an unreferenced external in a fragment is never materialized by an ordinary
// run - so executing a program proves nothing about it. `bucle run
// --check-runtime-fragments` enumerates the fragments' externals and asks here.
struct JITSymbolResolution {
  bool ok = false;                    // false only on JIT construction failure
  std::vector<std::string> unresolved;
  std::string error;
};
JITSymbolResolution resolveSymbolsInJIT(const std::vector<std::string>& symbols);

} // namespace bucle::llvmutil

#endif // BUCLE_COMPILER_BACKEND_LLVM_JIT_HPP
