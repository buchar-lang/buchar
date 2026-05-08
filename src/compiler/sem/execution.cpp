// =============================================
// File: src\sem\execution.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/sem/execution.hpp>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/sem/interpreter.hpp>
#include <bucle/compiler/sem/package.hpp>
#include <bucle/compiler/sem/validator.hpp>
#include <bucle/compiler/sem/passes/pass_manager.hpp>

namespace bucle::sem {

namespace {

bool run_hardcoded_pipeline(const ::bucle::ast::BaseASTNode& root,
                            const SemanticExecutionOptions& options,
                            SemanticExecutionResult& result) {
  ::bucle::passes::PassManager pm;
  pm.configureForLanguage(options.languageKey);
  for (const auto& name : options.astPasses) {
    if (name.empty()) continue;
    (void)pm.addASTByName(name);
  }
  if (!pm.runOnAST(root)) return false;

  result.sem = pm.takeSemanticContext();
  result.error.clear();
  return true;
}

bool run_dynamic_pipeline(const ::bucle::ast::BaseASTNode& root,
                          const SemanticExecutionOptions& options,
                          SemanticExecutionResult& result) {
  if (options.semanticContractPath.empty()) {
    result.error = "Dynamic semantic execution requires a semantic contract path.";
    return false;
  }

  SemanticPackage package;
  std::string err;
  if (!loadSemanticPackageFromFile(options.semanticContractPath.string(), package, &err)) {
    result.error = err;
    return false;
  }
  if (!validateSemanticPackage(package, &err)) {
    result.error = err;
    return false;
  }
  std::vector<const SemanticPass*> executionOrder;
  if (!resolveSemanticExecutionOrder(package, options.astPasses, executionOrder, &err)) {
    result.error = err;
    return false;
  }

  if (!interpretSemanticPackage(package, root, result.sem, executionOrder, err)) {
    result.error = err;
    return false;
  }
  if (result.sem.languageKey.empty()) result.sem.languageKey = options.languageKey;
  result.error.clear();
  return true;
}

} // namespace

bool runSemanticPipeline(const ::bucle::ast::BaseASTNode& root,
                         const SemanticExecutionOptions& options,
                         SemanticExecutionResult& result) {
  switch (options.mode) {
    case SemanticExecutionMode::Dynamic:
      return run_dynamic_pipeline(root, options, result);
    case SemanticExecutionMode::Hardcoded:
      return run_hardcoded_pipeline(root, options, result);
  }
  return false;
}

} // namespace bucle::sem
