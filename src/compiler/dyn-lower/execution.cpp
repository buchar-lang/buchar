// =============================================
// File: src/compiler/dyn-lower/execution.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/dyn-lower/execution.hpp>

#include <bucle/compiler/dyn-lower/validator.hpp>
#include <bucle/compiler/lowering/ast_to_bir.hpp>
#include <bucle/compiler/sem/context.hpp>

#include <unordered_map>
#include <mutex>

namespace bucle::lower {
namespace {

using MapT = std::unordered_map<std::string, DynamicLowerFn>;
MapT& getMap() {
  static MapT* m = new MapT();
  return *m;
}
std::mutex& getMutex() {
  static std::mutex* mu = new std::mutex();
  return *mu;
}

using PrebuiltMapT = std::unordered_map<std::string, PrebuiltLoweringPackageFn>;
PrebuiltMapT& getPrebuiltMap() {
  static PrebuiltMapT* m = new PrebuiltMapT();
  return *m;
}
std::mutex& getPrebuiltMutex() {
  static std::mutex* mu = new std::mutex();
  return *mu;
}

bool run_hardcoded(const ::bucle::ast::BaseASTNode& root,
                   const LoweringExecutionOptions& opts,
                   ::bucle::bir::Module& out,
                   std::string& err) {
  ::bucle::lowering::ASTLoweringOptions lo;
  lo.languageKey   = opts.languageKey;
  lo.sem           = opts.sem;
  lo.sourcePath    = opts.sourcePath;
  std::string lowerErr;
  lo.lowerErrorOut = &lowerErr;
  if (!::bucle::lowering::hasAstToBirLowerer(opts.languageKey)) {
    err = "No AST->BIR lowerer registered for language: " + opts.languageKey;
    return false;
  }
  ::bucle::lowering::lowerASTtoBIR(root, out, lo);
  if (!lowerErr.empty()) { err = lowerErr; return false; }
  err.clear();
  return true;
}

bool run_dynamic(const ::bucle::ast::BaseASTNode& root,
                 const LoweringExecutionOptions& opts,
                 ::bucle::bir::Module& out,
                 std::string& err) {
  if (!opts.sem && !opts.allowNullSem) {
    err = "Dynamic lowering requires a semantic context.";
    return false;
  }

  // Languages with no semantic pass (allowNullSem) receive an empty context.
  static const ::bucle::sem::Context s_emptySem{};
  const ::bucle::sem::Context& semRef = opts.sem ? *opts.sem : s_emptySem;

  DynamicLowerFn fn = nullptr;
  {
    std::lock_guard<std::mutex> lock(getMutex());
    auto it = getMap().find(opts.languageKey);
    if (it != getMap().end()) fn = it->second;
  }
  if (!fn) {
    err = "No dynamic lowerer registered for language: " + opts.languageKey;
    return false;
  }

  // If a pre-built package is registered, use it (no JSON file needed).
  // Copy to allow stamping sourcePath without modifying the shared pre-built instance.
  {
    std::lock_guard<std::mutex> lock(getPrebuiltMutex());
    auto it = getPrebuiltMap().find(opts.languageKey);
    if (it != getPrebuiltMap().end() && it->second) {
      LoweringPackage pkg = it->second();
      pkg.sourcePath = opts.sourcePath;
      return fn(root, semRef, out, pkg, err);
    }
  }

  // Fall back to loading the JSON contract file.
  if (opts.loweringContractPath.empty()) {
    err = "Dynamic lowering requires a lowering contract path (no pre-built package registered for '"
          + opts.languageKey + "').";
    return false;
  }

  LoweringPackage package;
  if (!loadLoweringPackageFromFile(opts.loweringContractPath.string(), package, &err))
    return false;
  if (!validateLoweringPackage(package, &err))
    return false;

  package.sourcePath = opts.sourcePath;
  return fn(root, semRef, out, package, err);
}

} // namespace

void registerDynamicLowerer(std::string_view languageKey, DynamicLowerFn fn) {
  std::lock_guard<std::mutex> lock(getMutex());
  getMap()[std::string(languageKey)] = fn;
}

void registerPrebuiltLoweringPackage(std::string_view languageKey,
                                     PrebuiltLoweringPackageFn fn) {
  std::lock_guard<std::mutex> lock(getPrebuiltMutex());
  getPrebuiltMap()[std::string(languageKey)] = fn;
}

bool runLoweringPipeline(const ::bucle::ast::BaseASTNode& root,
                         const LoweringExecutionOptions& opts,
                         ::bucle::bir::Module& out,
                         std::string& err) {
  switch (opts.mode) {
    case LoweringExecutionMode::Dynamic:
      return run_dynamic(root, opts, out, err);
    case LoweringExecutionMode::Hardcoded:
      return run_hardcoded(root, opts, out, err);
  }
  return false;
}

} // namespace bucle::lower
