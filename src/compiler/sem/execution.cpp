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
  if (!options.sourceFilePath.empty())
    pm.semanticContext().sourceFilePath = options.sourceFilePath;
  for (const auto& name : options.astPasses) {
    if (name.empty()) continue;
    (void)pm.addASTByName(name);
  }
  if (!pm.runOnAST(root)) return false;

  result.sem = pm.takeSemanticContext();
  if (!options.semanticContractPath.empty()) {
    SemanticPackage pkg;
    std::string e;
    if (loadSemanticPackageFromFile(options.semanticContractPath.string(), pkg, &e))
      result.sem.identifiersCaseSensitive = pkg.namePolicy.caseSensitive;
  }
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

  result.sem.sourceFilePath = options.sourceFilePath;
  if (!interpretSemanticPackage(package, root, result.sem, executionOrder, err)) {
    result.error = err;
    return false;
  }
  if (result.sem.languageKey.empty()) result.sem.languageKey = options.languageKey;
  result.sem.identifiersCaseSensitive = package.namePolicy.caseSensitive;
  result.error.clear();
  return true;
}

} // namespace

bool runSemanticPipeline(const ::bucle::ast::BaseASTNode& root,
                         const SemanticExecutionOptions& options,
                         SemanticExecutionResult& result) {
  bool ok = false;
  switch (options.mode) {
    case SemanticExecutionMode::Dynamic:
      ok = run_dynamic_pipeline(root, options, result);
      break;
    case SemanticExecutionMode::Hardcoded:
      ok = run_hardcoded_pipeline(root, options, result);
      break;
  }
  // Semantic errors recorded during passes count as failure even if the
  // pass machinery itself did not abort.
  if (ok && !result.sem.errors.empty()) {
    result.error = "semantic errors detected";
    ok = false;
  }
  return ok;
}

} // namespace bucle::sem
