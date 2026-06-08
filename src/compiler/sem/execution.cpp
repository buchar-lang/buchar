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
#include <bucle/compiler/frontend/lang/language_init.hpp>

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
  // Hardcoded mode has no semantic-contract I/O dependency at runtime: the
  // language's compiled-in name policy (registered from its generated
  // SemanticPackage during language init) is the source of truth here.
  if (const auto* policy = findLanguageNamePolicy(options.languageKey))
    result.sem.identifiersCaseSensitive = policy->caseSensitive;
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

  // Run language-declared C++ bridge passes that have no JSON equivalent before
  // the JSON interpreter starts. Pascalli uses this for resolve-uses so imported
  // unit scopes exist before package-driven name resolution.
  // name-resolution pass — making dynamic output identical to hardcoded output.
  if (!options.languageKey.empty() && !package.bridgePasses.empty()) {
    ::bucle::lang::initLanguage(options.languageKey); // idempotent; ensures factories registered
    ::bucle::passes::PassManager prePM;
    prePM.configureForLanguage(options.languageKey);
    prePM.semanticContext().sourceFilePath = options.sourceFilePath;
    for (const auto& bridge : package.bridgePasses) {
      if (bridge.phase != "pre-package") {
        result.error = "Unsupported semantic bridge phase: " + bridge.phase;
        return false;
      }
      if (!prePM.addASTByName(bridge.name)) {
        result.error = "Semantic bridge pass is not registered: " + bridge.name;
        return false;
      }
    }
    const bool preOk = prePM.runOnAST(root);
    auto& pre = prePM.semanticContext();
    for (auto& e : pre.errors) result.sem.errors.push_back(std::move(e));
    if (!preOk || !result.sem.errors.empty()) {
      result.error = "semantic bridge pre-pass failed";
      return false;
    }
    // Transfer owned scopes/symbols/types first so the raw Scope*/Type*
    // references (unitScopes, and Symbol::declaredType for cross-unit type
    // propagation) stay valid once `pre` is destroyed at the end of this block.
    for (auto& s : pre.scopes)   result.sem.scopes.push_back(std::move(s));
    for (auto& s : pre.symbols)  result.sem.symbols.push_back(std::move(s));
    for (auto& t : pre.types)    result.sem.types.push_back(std::move(t));
    result.sem.unitScopes    = std::move(pre.unitScopes);
    result.sem.unitFilePaths = std::move(pre.unitFilePaths);
    result.sem.unitInitNames = std::move(pre.unitInitNames);
    result.sem.unitFinalNames= std::move(pre.unitFinalNames);
    result.sem.unitInitSet   = std::move(pre.unitInitSet);
    result.sem.unitFinalSet  = std::move(pre.unitFinalSet);
    // Dimensional system tables: BUCHAR's module-resolution bridge replays
    // imported modules' basedim/dim declarations into these tables so that
    // `using <System>:` blocks in the importing file can resolve them (P1).
    result.sem.dimSystems    = std::move(pre.dimSystems);
    result.sem.dimVectors    = std::move(pre.dimVectors);
    result.sem.dimScales     = std::move(pre.dimScales);
  }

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
