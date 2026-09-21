// =============================================
// File: include\bucle\sem\execution.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SEM_EXECUTION_HPP
#define BUCLE_SEM_EXECUTION_HPP

#include <bucle/compiler/sem/context.hpp>

#include <filesystem>
#include <string>
#include <vector>

namespace bucle { namespace ast { struct BaseASTNode; } }

namespace bucle::sem {

enum class SemanticExecutionMode {
  Dynamic,
  Hardcoded
};

struct SemanticExecutionOptions {
  std::string languageKey;
  SemanticExecutionMode mode = SemanticExecutionMode::Hardcoded;
  std::vector<std::string> astPasses;
  std::filesystem::path semanticContractPath;
  std::string sourceFilePath;
  std::vector<ModuleSearchRoot> moduleSearchRoots;
};

struct SemanticExecutionResult {
  Context sem;
  std::string error;
};

bool runSemanticPipeline(const ::bucle::ast::BaseASTNode& root,
                         const SemanticExecutionOptions& options,
                         SemanticExecutionResult& result);

} // namespace bucle::sem

#endif // BUCLE_SEM_EXECUTION_HPP
