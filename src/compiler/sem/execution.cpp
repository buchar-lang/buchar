// =============================================
// File: src\sem\execution.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/sem/execution.hpp>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/sem/interpreter.hpp>
#include <bucle/compiler/sem/package.hpp>
#include <bucle/compiler/sem/validator.hpp>
#include <bucle/compiler/sem/passes/pass_manager.hpp>
#include <bucle/compiler/sem/passes/pass_plan.hpp>
#include <bucle/compiler/sem/passes/registry.hpp>
#include <bucle/compiler/frontend/lang/language_init.hpp>

#include <cstddef>

namespace bucle::sem {

namespace {

bool run_hardcoded_pipeline(const ::bucle::ast::BaseASTNode& root,
                            const SemanticExecutionOptions& options,
                            SemanticExecutionResult& result) {
  ::bucle::passes::PassManager pm;
  pm.configureForLanguage(options.languageKey);
  if (!options.sourceFilePath.empty())
    pm.semanticContext().sourceFilePath = options.sourceFilePath;
  pm.semanticContext().moduleSearchRoots = options.moduleSearchRoots;
  // Populate literal type names BEFORE passes run so number-type inference
  // (impl_sem_infer_number_type_and_const) stamps literals with the correct
  // language-specific names from the start. The hardcoded pipeline reads these
  // from the compiled-in registry — zero JSON I/O at runtime.
  // Note: identifiersCaseSensitive is set on result.sem as post-pass metadata
  // for the lowering pipeline; it does not need to be set here.
  if (const auto* policy = findLanguageNamePolicy(options.languageKey)) {
    pm.semanticContext().literalIntTypeName  = policy->literalIntTypeName;
    pm.semanticContext().literalRealTypeName = policy->literalRealTypeName;
  }
  for (const auto& name : options.astPasses) {
    if (name.empty()) continue;
    (void)pm.addASTByName(name);
  }
  const bool ok = pm.runOnAST(root);
  // Always take the context so sem.errors are available for display even when
  // a pass returns false to abort the pipeline early.
  result.sem = pm.takeSemanticContext();
  if (!ok) return false;
  // Set post-pass metadata for the lowering pipeline.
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
  result.sem.moduleSearchRoots = options.moduleSearchRoots;

  // Run language-declared C++ bridge passes that have no JSON equivalent before
  // the JSON interpreter starts. Pascalli uses this for resolve-uses so imported
  // unit scopes exist before package-driven name resolution.
  // name-resolution pass — making dynamic output identical to hardcoded output.
  // Validate every declared phase up front, so a typo in a post-package entry is
  // reported here rather than silently skipped by both loops.
  for (const auto& bridge : package.bridgePasses) {
    if (bridge.phase == "pre-package" || bridge.phase == "post-package") continue;
    result.error = "Unsupported semantic bridge phase: " + bridge.phase;
    return false;
  }

  std::size_t prePassCount = 0;
  for (const auto& bridge : package.bridgePasses)
    if (bridge.phase == "pre-package") ++prePassCount;

  // The count guard is load-bearing: PassManager::runOnAST falls back to the
  // language's *default* pass plan when no pass was added, so a package whose
  // bridge passes are all post-package would otherwise run the entire hardcoded
  // plan here and then interpret the JSON package on top of it.
  if (!options.languageKey.empty() && prePassCount > 0) {
    ::bucle::lang::initLanguage(options.languageKey); // idempotent; ensures factories registered
    ::bucle::passes::PassManager prePM;
    prePM.configureForLanguage(options.languageKey);
    prePM.semanticContext().sourceFilePath = options.sourceFilePath;
    // BUCLE/MODPATH-1: module resolution is a pre-package bridge pass, so this
    // is the context it reads its search roots from in dynamic mode.
    prePM.semanticContext().moduleSearchRoots = options.moduleSearchRoots;
    // The bridge pre-pass runs LANGUAGE passes, so it needs the language's name
    // policy exactly as the main pass below does. `configureForLanguage` resets
    // the context to defaults (`integer`/`real`), which are PASCALLI's spellings,
    // so any bridge pass that types a literal stamps the wrong type name and the
    // importer then reports `cannot initialize 'int' from 'integer'` — in dynamic
    // mode only, since hardcoded has no pre-pass split. Latent until BUCHAR/3-6
    // analysed retained module ASTs here; it would have bitten any bridge pass
    // that typed a literal.
    prePM.semanticContext().identifiersCaseSensitive = package.namePolicy.caseSensitive;
    prePM.semanticContext().literalIntTypeName  = package.namePolicy.literalIntTypeName;
    prePM.semanticContext().literalRealTypeName = package.namePolicy.literalRealTypeName;
    for (const auto& bridge : package.bridgePasses) {
      if (bridge.phase != "pre-package") continue;   // post-package runs on the populated context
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
    result.sem.dimSystems        = std::move(pre.dimSystems);
    result.sem.dimNamespaces     = std::move(pre.dimNamespaces);
    result.sem.dimPrefixes       = std::move(pre.dimPrefixes);
    result.sem.conversionRules   = std::move(pre.conversionRules);
    result.sem.dimVecKeyToDimName  = std::move(pre.dimVecKeyToDimName);
    // 5-11c G4b / DG-5-T: the bridge's retained imported-module ASTs must outlive
    // `pre` — injected symbols' declNode point into them, and cross-module enum-value
    // ordinals are keyed (in constValue) by those same decl nodes. Without moving
    // both across, the unit ASTs are freed when `pre` is destroyed here (dangling
    // declNode) and the ordinals are lost, so a cross-unit enum silently reads 0 in
    // the dynamic pipeline (a hardcoded-only miscompile — parity defect, rule P2).
    result.sem.retainedModuleAsts = std::move(pre.retainedModuleAsts);
    result.sem.constValue         = std::move(pre.constValue);
    // BUCHAR/3-6: the leaf facts the bridge resolved on those retained ASTs. A
    // module's exported `expr` bodies are analysed at export, and both the
    // symbolic-call type inference and lowering's inline expansion read
    // `resolvedType`/`resolvedSymbol` on the module's own nodes. Omitting them
    // here makes cross-module `expr` a hardcoded-only feature (rule P1).
    // `result.sem` has run no pass of its own yet, so this is a transfer rather
    // than a merge — the same reasoning as `constValue` above.
    result.sem.resolvedType       = std::move(pre.resolvedType);
    result.sem.resolvedSymbol     = std::move(pre.resolvedSymbol);
    // BUCHAR/3-16: the exact exponent of each power node in those bodies, which
    // both consumers read instead of the exponent's folded `constValue`, and the
    // builtin binding of each call in them, which decides whether the body may
    // make that call at all.
    result.sem.powerExponent      = std::move(pre.powerExponent);
    result.sem.resolvedCall       = std::move(pre.resolvedCall);
    // BUCLE/VARIANT-1: and the tagged-union alternative each boxed value or
    // projection in them names, which lowering reads instead of deciding.
    result.sem.taggedUnionAlternative = std::move(pre.taggedUnionAlternative);
  }

  // Populate literal type names BEFORE interpretSemanticPackage so the
  // save/restore block in the interpreter survives the `sem = {}` reset and
  // number-type inference uses the correct language-specific names. The
  // post-call overwrite is kept as a safety net for any post-reset paths.
  result.sem.identifiersCaseSensitive = package.namePolicy.caseSensitive;
  result.sem.literalIntTypeName       = package.namePolicy.literalIntTypeName;
  result.sem.literalRealTypeName      = package.namePolicy.literalRealTypeName;
  if (!interpretSemanticPackage(package, root, result.sem, executionOrder, err)) {
    result.error = err;
    return false;
  }
  if (result.sem.languageKey.empty()) result.sem.languageKey = options.languageKey;
  // Re-assert after interpret in case the reset wiped them (belt-and-suspenders).
  result.sem.identifiersCaseSensitive = package.namePolicy.caseSensitive;
  result.sem.literalIntTypeName       = package.namePolicy.literalIntTypeName;
  result.sem.literalRealTypeName      = package.namePolicy.literalRealTypeName;

  // Post-package bridge passes run against the *populated* context, so they can
  // read resolved types, symbols and scopes that no pre-package pass can see.
  // BUCHAR uses this for the second Symbolic VM stage, where unit-aware @text
  // needs the resolved quantity type of its operand.
  //
  // These run directly rather than through a PassManager: a PassManager owns its
  // Context by value, and the whole point here is to read and mutate the one the
  // package just filled in. Moving it in and out would work but would put the
  // real context out of reach of anything that already holds a reference.
  if (!options.languageKey.empty()) {
    for (const auto& bridge : package.bridgePasses) {
      if (bridge.phase != "post-package") continue;
      ::bucle::lang::initLanguage(options.languageKey);   // idempotent
      auto pass = ::bucle::passes::makeAstPassByName(
          ::bucle::passes::resolveAstPassAlias(options.languageKey, bridge.name));
      if (!pass) {
        result.error = "Semantic bridge pass is not registered: " + bridge.name;
        return false;
      }
      ::bucle::passes::ASTPassContext ctx;
      ctx.sem = &result.sem;
      const bool ok =
          pass->run(const_cast<::bucle::ast::BaseASTNode&>(root), ctx);
      if (!ok || !result.sem.errors.empty()) {
        result.error = "semantic bridge post-pass failed";
        return false;
      }
    }
  }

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
