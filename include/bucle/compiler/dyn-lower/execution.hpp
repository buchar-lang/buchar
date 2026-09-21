// =============================================
// File: include/bucle/compiler/dyn-lower/execution.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_LOWER_EXECUTION_HPP
#define BUCLE_LOWER_EXECUTION_HPP

#include <bucle/compiler/dyn-lower/package.hpp>

#include <filesystem>
#include <string>
#include <string_view>

namespace bucle { namespace ast  { class BaseASTNode;  } }
namespace bucle { namespace sem  { struct Context;     } }
namespace bucle { namespace bir  { struct Module;      } }

namespace bucle::lower {

enum class LoweringExecutionMode { Dynamic, Hardcoded };

struct LoweringExecutionOptions {
  std::string languageKey;
  LoweringExecutionMode mode = LoweringExecutionMode::Hardcoded;
  std::filesystem::path loweringContractPath;
  const ::bucle::sem::Context* sem = nullptr;
  // Set true for languages with no semantic pass (e.g. BUBAS). Dynamic mode
  // will use an empty sem::Context instead of failing when sem is null.
  bool allowNullSem = false;
  // Source file path for positioned error messages (set by the compile engine).
  std::string sourcePath;
};

// Signature for a language-specific dynamic lowering function.
// Called by runLoweringPipeline in Dynamic mode.
using DynamicLowerFn =
    bool (*)(const ::bucle::ast::BaseASTNode& root,
             const ::bucle::sem::Context& sem,
             ::bucle::bir::Module& out,
             const LoweringPackage& package,
             std::string& err);

void registerDynamicLowerer(std::string_view languageKey, DynamicLowerFn fn);

// Optional pre-built package registry.  When a language registers a pre-built
// package, runLoweringPipeline in Dynamic mode uses it instead of loading the
// JSON contract file at runtime.  This is the mechanism used by generated
// lowering C++ (LOWER_SOURCE=Dev).
using PrebuiltLoweringPackageFn = const LoweringPackage&(*)();
void registerPrebuiltLoweringPackage(std::string_view languageKey,
                                     PrebuiltLoweringPackageFn fn);

// Front-door: either calls the registered DynamicLowerFn (Dynamic mode)
// or falls through to the hardcoded AstToBir lowerer (Hardcoded mode).
bool runLoweringPipeline(const ::bucle::ast::BaseASTNode& root,
                         const LoweringExecutionOptions& opts,
                         ::bucle::bir::Module& out,
                         std::string& err);

} // namespace bucle::lower

#endif // BUCLE_LOWER_EXECUTION_HPP
