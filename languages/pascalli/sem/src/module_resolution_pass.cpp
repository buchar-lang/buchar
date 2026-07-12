// =============================================
// File: languages\pascalli\sem\src\module_resolution_pass.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/sem/module_resolution_pass.hpp>

#include <bucle/compiler/sem/passes/registry.hpp>
#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/sem/helpers.hpp>
#include <bucle/compiler/sem/scope.hpp>
#include <bucle/compiler/sem/symbol.hpp>
#include <bucle/compiler/sem/type.hpp>
#include <bucle/compiler/sem/names.hpp>
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>
#include <bucle/compiler/frontend/lang/provider_registry.hpp>

#include <filesystem>
#include <memory>
#include <string>
#include <unordered_set>
#include <vector>

namespace bucle::langs::pascalli::sem {
namespace {

static bool node_is(const ::bucle::ast::BaseASTNode& n, const char* expected) {
  std::string typeName;
  ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(n.nodeTypeId(), typeName);
  if (typeName == expected) return true;
  const std::string needle = std::string("::") + expected;
  return typeName.size() >= needle.size() &&
         typeName.compare(typeName.size() - needle.size(),
                          needle.size(), needle) == 0;
}

static const ::bucle::ast::BaseASTNode*
get_child(const ::bucle::ast::BaseASTNode& n, const char* field) {
  const ::bucle::ast::BaseASTNode* child = nullptr;
  n.getField(field, child);
  return child;
}

static std::string get_ident_text(const ::bucle::ast::BaseASTNode* identNode) {
  if (!identNode) return {};
  std::string text;
  identNode->getFieldStr("identifier", text);
  return text;
}

static void collect_unit_names(const ::bucle::ast::BaseASTNode& usesNode,
                                std::vector<std::string>& out) {
  const auto* units = get_child(usesNode, "UNITS");
  for (const auto* cur = units; cur; ) {
    const auto* item = get_child(*cur, "ITEM");
    const auto* next = get_child(*cur, "NEXT");
    if (item) {
      const std::string name = get_ident_text(item);
      if (!name.empty()) out.push_back(name);
    }
    cur = next;
  }
}

// Resolves the scalar type name carried by a unit's own (unanalyzed) type-spec
// AST node, e.g. `Integer`/`String` in `RunCount: Integer`. Only the simple
// named-type shape (`TypeSpecificationItemASTNode.tname`) is handled here -
// records/arrays/pointers/sets/aliases have no scalar name and are left for a
// future, larger cross-unit type-materialization mechanism (declaredType stays
// nullptr for those, exactly as before this fix).
static std::string scalar_type_name_from_spec(const ::bucle::ast::BaseASTNode* typeNode) {
  if (!typeNode) return {};
  std::string tname;
  if (typeNode->getFieldStr("tname", tname)) return tname;
  return {};
}

// Resolves a unit-owned type annotation to its equivalent Type* in the
// IMPORTING context. Each sem::Context owns its own Type instances - cross-
// context Type* sharing is impossible by construction - so the correct
// mechanism is a name+kind equivalence lookup, exactly what
// helpers::ensureBuiltinType already performs for in-file resolution.
static const ::bucle::sem::Type*
resolve_external_type(::bucle::sem::Context& sem, const ::bucle::ast::BaseASTNode* typeNode) {
  const std::string tname = scalar_type_name_from_spec(typeNode);
  if (tname.empty()) return nullptr;
  // builtin_type_kind() recognizes only canonical lowercase spellings
  // ("integer", "string", ...) - this is a fixed internal convention,
  // independent of the language's identifier case-sensitivity policy (the
  // same reasoning canonical_operator() applies to operator tokens). Source
  // text such as "Integer" must be lowered to "integer" before the lookup so
  // it resolves to the same seeded canonical Type as in-file declarations.
  const std::string key = ::bucle::sem::canonicalize_name(tname, /*case_sensitive=*/false);
  return ::bucle::sem::helpers::ensureBuiltinType(sem, key);
}

static void inject_symbol(::bucle::sem::Scope* us,
                           ::bucle::sem::Context& sem,
                           const std::string& name,
                           ::bucle::sem::SymbolKind kind,
                           const ::bucle::ast::BaseASTNode* declNode,
                           const ::bucle::sem::Type* declaredType = nullptr) {
  const std::string key = ::bucle::sem::canonicalize_name(name, sem.identifiersCaseSensitive);
  if (key.empty()) return;
  ::bucle::sem::Symbol* sym = sem.createSymbol(kind, name);
  sym->isExternal   = true;
  sym->isMutable    = (kind == ::bucle::sem::SymbolKind::Variable);
  sym->declNode     = declNode;
  sym->declaredType = declaredType;
  us->names[key]    = sym;
}

// 5-11a: classifies whether `typeNode` is a *composite* (non-scalar) type spec
// whose equivalent Type* cannot yet be materialized in the importing context
// (each sem::Context owns its own Type instances; cross-context composite
// materialization is deferred to 5-11b). Scalar builtins (a named type spec
// whose `tname` resolves to a builtin) remain importable exactly as before -
// only aggregate/layout specs (array, record, set, pointer) and non-builtin
// named types (record/enum/alias names) are flagged. Such an export is
// diagnosed, not silently injected with an Error type, which would otherwise
// cause memory-level type confusion at any cross-unit use site.
static bool is_composite_type_spec(const ::bucle::ast::BaseASTNode* typeNode,
                                   ::bucle::sem::Context& sem) {
  if (!typeNode) return false;  // no annotation -> out of scope
  static const char* const kComposite[] = {
      "ArrayTypeSpecificationASTNode", "RecordTypeSpecificationASTNode",
      "SetTypeSpecASTNode",            "PointerTypeASTNode"};
  for (const char* n : kComposite)
    if (node_is(*typeNode, n)) return true;
  // A named type that is not a builtin scalar (record/enum/alias name) resolves
  // to an Error-kind placeholder - also unsupported cross-unit.
  const ::bucle::sem::Type* t = resolve_external_type(sem, typeNode);
  if (t && t->kind == ::bucle::sem::TypeKind::Error) return true;
  return false;
}

// 5-11a diagnostic emitter: reports a composite cross-unit export and returns
// true so the caller skips injecting the symbol. Empty SourceLocation matches
// the existing unit-resolution diagnostic style (the offending declaration
// lives in the imported unit file, not the importing translation unit).
static bool diagnose_nonscalar_export(::bucle::sem::Context& sem,
                                      const std::string& unitName,
                                      const std::string& kindWord,
                                      const std::string& symName) {
  sem.errors.push_back({::bucle::lex::SourceLocation{}, 1,
      "unit '" + unitName + "': exported " + kindWord + " '" + symName +
      "' has a non-scalar type that cannot yet cross a unit boundary; only "
      "scalar globals and scalar-returning functions can be imported"});
  return true;
}

static void extract_decls_from_seq(const ::bucle::ast::BaseASTNode* declHead,
                                    ::bucle::sem::Scope* us,
                                    ::bucle::sem::Context& sem,
                                    const std::string& unitName) {
  for (const auto* cur = declHead; cur; ) {
    const auto* item = get_child(*cur, "ITEM");
    const auto* next = get_child(*cur, "NEXT");

    if (item) {
      if (node_is(*item, "ProcedureDeclarationASTNode")) {
        const std::string name = get_ident_text(get_child(*item, "IDENT"));
        if (!name.empty()) inject_symbol(us, sem, name, ::bucle::sem::SymbolKind::Procedure, item);

      } else if (node_is(*item, "FunctionDeclarationASTNode")) {
        const std::string name = get_ident_text(get_child(*item, "IDENT"));
        const auto* retType = get_child(*item, "RETURNTYPE");
        if (!name.empty()) {
          if (is_composite_type_spec(retType, sem))
            diagnose_nonscalar_export(sem, unitName, "function", name);
          else
            inject_symbol(us, sem, name, ::bucle::sem::SymbolKind::Function, item,
                          resolve_external_type(sem, retType));
        }

      } else if (node_is(*item, "VarDeclarationBlockASTNode")) {
        for (const auto* vc = get_child(*item, "VARIABLES"); vc; ) {
          const auto* vi   = get_child(*vc, "ITEM");
          const auto* vnxt = get_child(*vc, "NEXT");
          if (vi && node_is(*vi, "VarDeclarationItemASTNode")) {
            const auto* typeNode = get_child(*vi, "TYPE");
            const bool composite = is_composite_type_spec(typeNode, sem);
            const auto* varTy =
                composite ? nullptr : resolve_external_type(sem, typeNode);
            for (const auto* ic = get_child(*vi, "IDENTIFIERS"); ic; ) {
              const auto* ii   = get_child(*ic, "ITEM");
              const auto* inxt = get_child(*ic, "NEXT");
              if (ii) {
                const std::string name = get_ident_text(ii);
                if (!name.empty()) {
                  if (composite)
                    diagnose_nonscalar_export(sem, unitName, "value", name);
                  else
                    inject_symbol(us, sem, name, ::bucle::sem::SymbolKind::Variable, vi, varTy);
                }
              }
              ic = inxt;
            }
          }
          vc = vnxt;
        }

      } else if (node_is(*item, "ConstDeclarationBlockASTNode")) {
        for (const auto* cc = get_child(*item, "CONSTANTS"); cc; ) {
          const auto* ci   = get_child(*cc, "ITEM");
          const auto* cnxt = get_child(*cc, "NEXT");
          if (ci && node_is(*ci, "ConstDeclarationItemASTNode")) {
            const std::string name = get_ident_text(get_child(*ci, "IDENT"));
            if (!name.empty()) inject_symbol(us, sem, name, ::bucle::sem::SymbolKind::Constant, ci);
          }
          cc = cnxt;
        }

      } else if (node_is(*item, "TypeAliasDeclarationBlockASTNode")) {
        for (const auto* tc = get_child(*item, "ALIASES"); tc; ) {
          const auto* ti   = get_child(*tc, "ITEM");
          const auto* tnxt = get_child(*tc, "NEXT");
          if (ti && node_is(*ti, "TypeAliasDeclarationItemASTNode")) {
            const std::string name = get_ident_text(get_child(*ti, "IDENT"));
            if (!name.empty()) inject_symbol(us, sem, name, ::bucle::sem::SymbolKind::TypeName, ti);
          }
          tc = tnxt;
        }
      }
    }
    cur = next;
  }
}

static void resolve_unit(const std::string&              name,
                          ::bucle::sem::Context&          sem,
                          std::unordered_set<std::string>& inProgress,
                          std::unordered_set<std::string>& resolved) {
  if (resolved.count(name)) return;
  if (inProgress.count(name)) {
    sem.errors.push_back({::bucle::lex::SourceLocation{}, 1,
                          "circular dependency: " + name});
    return;
  }
  inProgress.insert(name);

  namespace fs = std::filesystem;
  const fs::path dir  = fs::path(sem.sourceFilePath).parent_path();
  const fs::path file = dir / (name + ".pas");

  if (!fs::exists(file)) {
    sem.errors.push_back({::bucle::lex::SourceLocation{}, 1,
                          "unit not found: " + name});
    inProgress.erase(name);
    resolved.insert(name);
    return;
  }

  auto provider = ::bucle::lang::ProviderRegistry::instance().make("pascalli");
  if (!provider) {
    sem.errors.push_back({::bucle::lex::SourceLocation{}, 1,
                          "pascalli provider unavailable while resolving unit: " + name});
    inProgress.erase(name);
    return;
  }

  const auto& spec = provider->lexer_spec();
  std::unique_ptr<::bucle::ast::BaseASTNode> unitRoot;
  if (!provider->parse_file_with_spec(file.string(), unitRoot, spec) || !unitRoot) {
    sem.errors.push_back({::bucle::lex::SourceLocation{}, 1,
                          "failed to parse unit: " + name});
    inProgress.erase(name);
    resolved.insert(name);
    return;
  }

  // Recurse: both ProgramDeclarationASTNode and UnitDeclarationASTNode carry USES.
  const auto* subUses = get_child(*unitRoot, "USES");
  if (subUses) {
    std::vector<std::string> subNames;
    collect_unit_names(*subUses, subNames);
    for (const auto& sub : subNames)
      resolve_unit(sub, sem, inProgress, resolved);
  }

  // Determine the declaration head: interface section for unit files, top-level
  // DECLARATIONS for Stage 1 program-as-unit backward compat.
  // For unit files, also record which sections are present for the lowering preamble.
  const ::bucle::ast::BaseASTNode* declHead = nullptr;
  if (node_is(*unitRoot, "UnitDeclarationASTNode")) {
    const auto* iface = get_child(*unitRoot, "INTERFACE");
    if (iface) declHead = get_child(*iface, "DECLARATIONS");
    if (get_child(*unitRoot, "INITIALIZATION")) sem.unitInitSet.insert(name);
    if (get_child(*unitRoot, "FINALIZATION"))   sem.unitFinalSet.insert(name);
  } else {
    declHead = get_child(*unitRoot, "DECLARATIONS");
  }

  ::bucle::sem::Scope* us = sem.createScope(::bucle::sem::ScopeKind::Unit, nullptr);
  extract_decls_from_seq(declHead, us, sem, name);
  sem.unitScopes.push_back(us);

  // Track init/final ordering and file paths (all parallel, DFS order).
  sem.unitFilePaths.push_back(file.string());
  sem.unitInitNames.push_back(name);
  sem.unitFinalNames.insert(sem.unitFinalNames.begin(), name);

  // 5-11b/DG-5-T: retain this unit's AST for the Context lifetime so injected
  // symbols' declNode stay valid after resolution (heap nodes survive the move).
  sem.retainedModuleAsts.push_back(std::move(unitRoot));

  inProgress.erase(name);
  resolved.insert(name);
}

} // namespace

bool ModuleResolutionPass::run(::bucle::ast::BaseASTNode& root,
                                ::bucle::passes::ASTPassContext& ctx) {
  if (!ctx.sem) return true;
  auto& sem = *ctx.sem;

  const auto* usesNode = get_child(root, "USES");
  if (!usesNode) return true;

  std::vector<std::string> unitNames;
  collect_unit_names(*usesNode, unitNames);

  std::unordered_set<std::string> inProgress;
  std::unordered_set<std::string> resolved;
  for (const auto& name : unitNames)
    resolve_unit(name, sem, inProgress, resolved);

  return true;
}

void ModuleResolutionPass::registerFactory() {
  ::bucle::passes::registerAstPassFactory(
      "PascalliModuleResolutionAST",
      []() { return std::make_unique<ModuleResolutionPass>(); });
}

} // namespace bucle::langs::pascalli::sem
