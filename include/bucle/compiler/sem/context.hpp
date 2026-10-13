// =============================================
// File: include\bucle\sem\context.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SEM_CONTEXT_HPP
#define BUCLE_SEM_CONTEXT_HPP

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/lexer/lexer_kernel.hpp>
#include <bucle/compiler/sem/builtin.hpp>
#include <bucle/compiler/sem/scope.hpp>
#include <bucle/compiler/sem/symbol.hpp>
#include <bucle/compiler/sem/type.hpp>
#include <bucle/compiler/sem/value.hpp>

#include <map>
#include <memory>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <utility>
#include <vector>

namespace bucle::sem {

// A positioned semantic diagnostic (error or warning).
struct SemDiagnostic {
  ::bucle::lex::SourceLocation loc{};
  int width = 1;
  std::string message;
};

enum class IterationKind {
  IntegerRange,
  Collection
};

enum class IterationStorage {
  Unknown,
  BorrowedOriginal
};

struct IterationInfo {
  IterationKind kind = IterationKind::IntegerRange;
  IterationStorage storage = IterationStorage::Unknown;
  const bucle::ast::BaseASTNode* baseExpr = nullptr;
  const Type* collectionType = nullptr;
  const Type* elementType = nullptr;
  std::vector<const Type*> locatorTypes;
  bool elementIsAddressable = false;
  bool borrowedReadOnly = true;
};

// One place an imported module is looked for (BUCLE/MODPATH-1). A ModuleRoot is
// joined with a module's relative path directly. A LanguagesBase is a directory
// of language folders, from which a language derives its own library subpath.
enum class ModuleSearchRootKind {
  ModuleRoot,
  LanguagesBase
};

struct ModuleSearchRoot {
  ModuleSearchRootKind kind = ModuleSearchRootKind::ModuleRoot;
  std::string path;
};

struct Context {
  std::string languageKey;
  // Identifier case policy: true = case-sensitive (Pascalli default).
  // Set by runSemanticPipeline from the language's namePolicy in its sem JSON.
  bool identifiersCaseSensitive = true;
  // Language-specific names stamped onto integer/real number literals by
  // impl_sem_infer_number_type_and_const. Sourced from SemanticNamePolicy;
  // defaults match the neutral category names ("integer"/"real") so languages
  // that do not register custom names continue to work unchanged.
  std::string literalIntTypeName  = "integer";
  std::string literalRealTypeName = "real";
  std::vector<SemDiagnostic> errors;

  // Set by the compile engine; used by ModuleResolutionPass to locate unit files.
  std::string sourceFilePath;
  // Set by the compile engine (BUCLE/MODPATH-1): where imported modules are
  // looked for, highest precedence first. The importing file's own directory is
  // not listed; it precedes every entry and follows from sourceFilePath.
  // Saved/restored across interpretSemanticPackage's reset (rule P2).
  std::vector<ModuleSearchRoot> moduleSearchRoots;
  // Populated by ModuleResolutionPass (L9-3); ordered by import declaration.
  std::vector<const Scope*> unitScopes;
  // Absolute file paths of resolved unit files, DFS order (parallel to unitInitNames).
  // Populated by ModuleResolutionPass; read by compile_engine to compile units for --emit exe.
  std::vector<std::string> unitFilePaths;
  // Unit names in DFS resolution order; populated by ModuleResolutionPass (L9b-4).
  // Read by impl_lower_program (L9b-6) to emit preamble init calls.
  std::vector<std::string> unitInitNames;
  // Same names in reverse order for finalization epilogue calls.
  std::vector<std::string> unitFinalNames;
  // Units that actually define an initialization section (subset of unitInitNames).
  std::unordered_set<std::string> unitInitSet;
  // Units that actually define a finalization section (subset of unitFinalNames).
  std::unordered_set<std::string> unitFinalSet;
  // Imported module/unit ASTs retained for the lifetime of this Context
  // (5-11b / DG-5-T). ModuleResolutionPass parses each imported file and moves
  // its root here so pointers into that AST — injected symbols' declNode (record
  // field defaults walked at lowering) and, later, 3-3 `derive` bodies expanded
  // in the importer — stay valid after resolution. Previously each module root
  // was a local that dropped on return, leaving declNode dangling (harmless only
  // while nothing dereferenced it). Saved/restored across interpretSemanticPackage's
  // reset alongside `types` (rule P2).
  std::vector<std::unique_ptr<::bucle::ast::BaseASTNode>> retainedModuleAsts;

  // Physical dimension system registry — BUCHAR-2.
  // Named dimensional systems: system_name → ordered list of base dim names.
  std::map<std::string, std::vector<std::string>> dimSystems;
  // All registered dimension vectors (base + compound): dim_name → exponent map.
  std::map<std::string, std::map<std::string, Rational>> dimVectors;
  // Scale factors for named derived units (dim km = kilo*meter → scale 1000).
  std::map<std::string, double> dimScales;
  // Declared prefix multipliers: kilo → 1e3, milli → 1e-3, etc.
  std::map<std::string, double> dimPrefixes;
  // Dimension systems of the `using` blocks reached so far, never popped, so
  // back() is not the innermost active system; a node's block is found by scope.
  std::vector<std::string> activeDimSystemStack;
  // Backward-compat accessor (set by setbase; shadows stack if non-empty).
  std::string activeDimSystem;
  // Conversion rule entry: factor + base-dim composition of the rule RHS expression.
  // factor: 1 DST.dim = factor × SRC.expr; srcDimVec: base-dim exponents of SRC.expr.
  // srcDimVec.size() > 1 denotes a compound rule (e.g. statcoulomb/second for ampere).
  struct ConversionRuleEntry {
    double factor = 1.0;
    std::map<std::string, Rational> srcDimVec;
  };
  // Conversion rules: (source_system, target_system) → (dst_dim_name → entry).
  std::map<std::pair<std::string,std::string>, std::map<std::string, ConversionRuleEntry>> conversionRules;
  // Quantity inventory: PhysicalQuantity symbols declared inside `using`
  // scopes, in declaration order. One entry is pushed per `using`, but none is
  // popped, so an entry does not identify its block; select by Symbol::scope.
  std::vector<std::vector<const Symbol*>> usingInventoryStack;
  // Source-unit conversion factors for `var/let x: U = v in SrcUnit;` (BUCHAR-PU-B).
  // Maps the declaration node (VarValueDeclASTNode / LetValueDeclASTNode) to the
  // compile-time factor: stored_value = literal × factor = literal × (src_scale / decl_scale).
  std::unordered_map<const bucle::ast::BaseASTNode*, double> sourceUnitScales;
  // Dimension-name lookup by dim-vector key (BUCHAR-PU-D).
  // dimStr(vec) → first-declared dim name for that dimension vector.
  // Populated only by dim/basedim declarations; unit declarations do not update it.
  std::map<std::string, std::string> dimVecKeyToDimName;
  // Canonical unit per dim name (BUCHAR-PU-D).
  // dim_name → the declared RHS unit name (or dim_name itself for compound/self RHS).
  // Populated by dim and basedim declarations.
  std::map<std::string, std::string> dimCanonicalUnit;
  // Names declared with the `dim` keyword (BUCHAR-PU-G1).
  // Used to enforce that only dim-declared names appear in var/let type annotations.
  // basedim names and unit names are NOT in this set.
  std::unordered_set<std::string> dimDeclaredNames;
  // Unit argument for .view[U] / .mag[U] dot-specifiers (BUCHAR-PU-D).
  // Maps the MemberExprASTNode to the resolved unit name stored during sem.
  std::unordered_map<const bucle::ast::BaseASTNode*, std::string> dotSpecifierUnits;

  std::vector<std::unique_ptr<Scope>> scopes;
  std::vector<std::unique_ptr<Symbol>> symbols;
  std::vector<std::unique_ptr<Type>> types;

  const Scope* globalScope = nullptr;

  std::unordered_map<const bucle::ast::BaseASTNode*, const Scope*> owningScope;
  std::unordered_map<const bucle::ast::BaseASTNode*, const Symbol*> resolvedSymbol;
  std::unordered_map<const bucle::ast::BaseASTNode*, const Type*> resolvedType;
  std::unordered_map<const bucle::ast::BaseASTNode*, ConstValue> constValue;
  // The exact exponent of a power node, keyed by the power node itself
  // (BUCHAR/3-16, DG-3-16-A). A language's typing records it wherever the
  // exponent is a compile-time rational, and lowering reads it before any
  // reading of its own, so the dimension a power is typed with and the value it
  // computes come from one decision. `constValue` of the exponent cannot carry
  // it: `1/2` is an `int` expression whose folded value is 0. Saved/restored
  // across interpretSemanticPackage's reset, because a retained module's `expr`
  // bodies are typed by a bridge pass (rule P2).
  std::unordered_map<const bucle::ast::BaseASTNode*, Rational> powerExponent;
  std::unordered_map<const bucle::ast::BaseASTNode*, CallBinding> resolvedCall;
  std::unordered_map<const bucle::ast::BaseASTNode*, ValueCategory> valueCategory;
  std::unordered_map<const bucle::ast::BaseASTNode*, IterationInfo> iterationInfo;

  Scope* createScope(ScopeKind kind,
                     const Scope* parent = nullptr,
                     const bucle::ast::BaseASTNode* owner = nullptr) {
    auto scope = std::make_unique<Scope>();
    scope->kind = kind;
    scope->parent = parent;
    scope->owner = owner;
    Scope* raw = scope.get();
    scopes.push_back(std::move(scope));
    if (kind == ScopeKind::Global && !globalScope) {
      globalScope = raw;
    }
    return raw;
  }

  Symbol* createSymbol(SymbolKind kind, std::string name) {
    auto symbol = std::make_unique<Symbol>();
    symbol->kind = kind;
    symbol->name = std::move(name);
    Symbol* raw = symbol.get();
    symbols.push_back(std::move(symbol));
    return raw;
  }

  Type* createType(TypeKind kind, std::string name = {}) {
    auto type = std::make_unique<Type>();
    type->kind = kind;
    type->name = std::move(name);
    Type* raw = type.get();
    types.push_back(std::move(type));
    return raw;
  }
};

} // namespace bucle::sem

#endif // BUCLE_SEM_CONTEXT_HPP
