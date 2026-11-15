// =============================================
// File: include/bucle/compiler/dyn-lower/package.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_LOWER_PACKAGE_HPP
#define BUCLE_LOWER_PACKAGE_HPP

#include <string>
#include <unordered_map>
#include <vector>

#include <nlohmann/json.hpp>

namespace bucle::lower {

struct LoweringInstruction {
  std::string op;
  nlohmann::json args = nlohmann::json::object();
};

struct LoweringNodeHook {
  std::string mode;                          // "expr" or "stmt"
  std::string hook;                          // C++ escape hook name ("" if steps-only)
  std::vector<LoweringInstruction> steps;
};

struct LoweringPackage {
  std::string language;
  int contractVersion = 0;
  std::string cppNamespace;
  std::string generatedOutRoot;
  // BUCHAR/1-52: `unsignedIntegers` in the contract; see LoweringContext.
  bool unsignedIntegers = false;
  // BUCHAR/1-60: `logicalShiftRight` in the contract; see LoweringContext.
  bool logicalShiftRight = false;
  // BUCHAR/1-96: `shortCircuitLogical` in the contract; see LoweringContext.
  std::string shortCircuitNode;
  std::string shortCircuitOperField;
  std::string shortCircuitRhsField;
  // BUCHAR/5-38: `bigIntegerRuntime` in the contract; see LoweringContext.
  std::string bigIntFromI64Fn;
  std::string bigIntFromU64Fn;
  std::string bigIntFromDecimalFn;
  nlohmann::json hooksDecl  = nlohmann::json::object();
  std::unordered_map<std::string, LoweringNodeHook> nodeHooks;
  nlohmann::json raw = nlohmann::json::object();
  // Runtime-only: source file path injected by the pipeline for error messages.
  std::string sourcePath;
};

bool loadLoweringPackage(const nlohmann::json& source,
                         LoweringPackage& out,
                         std::string* err);

bool loadLoweringPackageFromFile(const std::string& path,
                                 LoweringPackage& out,
                                 std::string* err);

} // namespace bucle::lower

#endif // BUCLE_LOWER_PACKAGE_HPP
