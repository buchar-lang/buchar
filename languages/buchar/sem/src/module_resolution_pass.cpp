// =============================================
// File: languages\buchar\sem\src\module_resolution_pass.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/sem/module_resolution_pass.hpp>

#include <bucle/langs/buchar/sem/json_hooks.hpp>
#include <bucle/langs/buchar/sem/module_path.hpp>
#include <bucle/langs/buchar/sem/package.hpp>
#include <bucle/langs/buchar/sem/variant_type.hpp>
#include <bucle/langs/buchar/symbolic/symbolic_pass.hpp>

#include <bucle/compiler/sem/passes/registry.hpp>
#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/sem/helpers.hpp>
#include <bucle/compiler/sem/scope.hpp>
#include <bucle/compiler/sem/symbol.hpp>
#include <bucle/compiler/sem/type.hpp>
#include <bucle/compiler/sem/names.hpp>
#include <bucle/compiler/sem/ops/sem_op_state.hpp>
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>
#include <bucle/compiler/frontend/lang/provider_registry.hpp>

#include <cstddef>
#include <filesystem>
#include <memory>
#include <string>
#include <system_error>
#include <unordered_map>
#include <unordered_set>
#include <vector>

namespace bucle::langs::buchar::sem {
namespace {

bool node_is(const ::bucle::ast::BaseASTNode& n, const char* expected) {
  std::string typeName;
  ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(n.nodeTypeId(), typeName);
  if (typeName == expected) return true;
  const std::string needle = std::string("::") + expected;
  return typeName.size() >= needle.size() &&
         typeName.compare(typeName.size() - needle.size(),
                          needle.size(), needle) == 0;
}

const ::bucle::ast::BaseASTNode*
get_child(const ::bucle::ast::BaseASTNode& n, const char* field) {
  const ::bucle::ast::BaseASTNode* child = nullptr;
  n.getField(field, child);
  return child;
}

std::string get_ident_text(const ::bucle::ast::BaseASTNode* identNode) {
  if (!identNode) return {};
  std::string text;
  identNode->getFieldStr("name", text);
  return text;
}

bool is_exported_name(const std::string& name) {
  return !name.empty() && name.front() != '_';
}

// Defined below; declared here because the export diagnostics position on it.
::bucle::lex::SourceLocation earliest_location(const ::bucle::ast::BaseASTNode& node);

// BUCHAR/3-9: the `import` declarations of a file, as nodes.
//
// The node rather than the name, because it is also the position to report
// against when the module it names cannot be loaded — a file that does not
// exist has no location of its own, so the honest caret is on the `import` that
// asked for it. (It is also where BUCHAR/3-10 will read an `as <alias>`.)
void collect_uses_decls(const ::bucle::ast::BaseASTNode* declHead,
                        std::vector<const ::bucle::ast::BaseASTNode*>& out) {
  for (const auto* cur = declHead; cur; cur = get_child(*cur, "NEXT")) {
    const auto* item = get_child(*cur, "ITEM");
    if (item && node_is(*item, "UsesDeclarationASTNode")) out.push_back(item);
  }
}

// Resolves the scalar type name carried by a module's own (unanalyzed) type
// annotation, e.g. `int`/`string` in `let scale: int = 10;`. Only the simple
// named-type shape (`PrimitiveTypeASTNode.name`) is handled here - composite
// type specs (arrays, tuples, records, quantities, ...) have no scalar name
// and are left for a future, larger cross-module type-materialization
// mechanism (declaredType stays nullptr for those, exactly as before this fix).
std::string scalar_type_name_from_spec(const ::bucle::ast::BaseASTNode* typeNode) {
  if (!typeNode) return {};
  if (!node_is(*typeNode, "PrimitiveTypeASTNode")) return {};
  std::string name;
  typeNode->getFieldStr("name", name);
  return name;
}

// Resolves a module-owned type annotation to its equivalent Type* in the
// IMPORTING context. Each sem::Context owns its own Type instances - cross-
// context Type* sharing is impossible by construction - so the correct
// mechanism is a name+kind equivalence lookup, exactly what
// helpers::ensureBuiltinType already performs for in-file resolution.
const ::bucle::sem::Type*
resolve_external_type(::bucle::sem::Context& sem, const ::bucle::ast::BaseASTNode* typeNode) {
  const std::string tname = scalar_type_name_from_spec(typeNode);
  if (tname.empty()) return nullptr;
  // builtin_type_kind() recognizes only canonical lowercase spellings - a
  // fixed internal convention independent of identifier case-sensitivity
  // policy (mirrors canonical_operator()'s treatment of operator tokens).
  // BUCHAR source conventionally uses lowercase type keywords already, but
  // normalizing here keeps cross-module Type* equivalence robust by design.
  const std::string key = ::bucle::sem::canonicalize_name(tname, /*case_sensitive=*/false);
  return ::bucle::sem::helpers::ensureBuiltinType(sem, key);
}

// The `TypeKind::Expression` type for an exported `expr` declaration
// (BUCHAR/3-3), laid out exactly as hook_buchar_declare_symbolic_expr lays out the
// in-module one: params[0] is the always-null result slot that makes
// `params.size() - 1` the arity, and params[1..n] are the formals.
//
// A formal of a symbolic declaration carries no annotation (BUCHAR/1-6), so every
// one is the singleton SymbolicExpr type. That singleton is found rather than
// created twice: `sem.types` owns one per Context, and a second would make two
// `Type*` for one meaning, which cross-module `Type*` equivalence relies on not
// happening.
const ::bucle::sem::Type*
materialize_expression_type(const ::bucle::ast::BaseASTNode* declNode,
                            ::bucle::sem::Context& sem) {
  if (!declNode) return nullptr;

  const ::bucle::sem::Type* formalTy = nullptr;
  for (const auto& t : sem.types)
    if (t && t->kind == ::bucle::sem::TypeKind::SymbolicExpr) { formalTy = t.get(); break; }
  if (!formalTy) formalTy = sem.createType(::bucle::sem::TypeKind::SymbolicExpr, "expr_var");

  const std::string name = get_ident_text(get_child(*declNode, "NAME"));
  auto* exprTy = sem.createType(::bucle::sem::TypeKind::Expression, name);
  exprTy->params.push_back(nullptr);
  for (const auto* fp = get_child(*declNode, "FORMALS"); fp; fp = get_child(*fp, "NEXT"))
    exprTy->params.push_back(formalTy);
  return exprTy;
}

// BUCHAR/1-54 (DG-1-54-A): whether `declNode` declares a `var` - the same answer
// the in-module declaration hooks give, read from the same node. Every other
// declaration an importer can see - a `let`, an `expr`, a function, a type, an
// enum value - is immutable.
bool is_mutable_value_decl(const ::bucle::ast::BaseASTNode* declNode) {
  if (!declNode) return false;
  if (node_is(*declNode, "VarValueDeclASTNode")) return true;
  if (!node_is(*declNode, "GroupedValueDeclASTNode")) return false;
  std::string mut;
  declNode->getFieldStr("mutability", mut);
  return mut == "true";
}

// BUCHAR/1-54 (DG-1-54-A): an imported symbol carries its declaration's
// mutability, so every gate that reads `isMutable` treats a module's `var` as
// writable and its `let` as immutable in the importer exactly as in the module.
void inject_symbol(::bucle::sem::Scope* us,
                    ::bucle::sem::Context& sem,
                    const std::string& name,
                    ::bucle::sem::SymbolKind kind,
                    const ::bucle::ast::BaseASTNode* declNode,
                    const ::bucle::sem::Type* declaredType = nullptr) {
  const std::string key = ::bucle::sem::canonicalize_name(name, sem.identifiersCaseSensitive);
  if (key.empty()) return;
  ::bucle::sem::Symbol* sym = sem.createSymbol(kind, name);
  sym->isExternal   = true;
  sym->isMutable    = is_mutable_value_decl(declNode);
  sym->declNode     = declNode;
  sym->declaredType = declaredType;
  us->names[key]    = sym;
}

// 5-11a: classifies whether `typeNode` is a *composite* (non-scalar) type spec
// whose equivalent Type* cannot yet be materialized in the importing context
// (each sem::Context owns its own Type instances; cross-context composite
// materialization is deferred to 5-11b). Scalar builtins (a PrimitiveTypeASTNode
// naming a known type), `string[N]` fixed-strings, and the dimensioned scalar
// `quantity` remain importable exactly as before - only container/aggregate
// specs and non-builtin named types (records, enums, aliases) are flagged. Such
// an export is diagnosed, not silently injected with an Error type, which would
// otherwise cause memory-level type confusion at any cross-module use site.
bool is_composite_type_spec(const ::bucle::ast::BaseASTNode* typeNode,
                            ::bucle::sem::Context& sem) {
  if (!typeNode) return false;  // no annotation -> inference/void, out of scope
  static const char* const kComposite[] = {
      "ArrayTypeASTNode",   "StaticArrayTypeASTNode", "DynArrayTypeASTNode",
      "ListTypeASTNode",    "SetTypeASTNode",         "TupleTypeASTNode",
      "ViewTypeASTNode",    "QuantityArrayTypeASTNode"};
  for (const char* n : kComposite)
    if (node_is(*typeNode, n)) return true;
  // A PrimitiveTypeASTNode naming a non-builtin type (record / enum / alias)
  // resolves to an Error-kind placeholder - also unsupported cross-module.
  if (node_is(*typeNode, "PrimitiveTypeASTNode")) {
    const ::bucle::sem::Type* t = resolve_external_type(sem, typeNode);
    if (t && t->kind == ::bucle::sem::TypeKind::Error) return true;
  }
  return false;
}

// 5-11a diagnostic emitter: reports a composite cross-module export and returns
// true so the caller skips injecting the symbol.
//
// BUCHAR/3-9: positioned on the offending declaration, which lives in the
// IMPORTED module's file. That is printable now: the location carries the
// module's `fileId`, the compile-wide `bucle::lex` file registry keeps that id
// resolvable for the whole run, and the diagnostic printer renders against the
// file the location names rather than always against the primary input.
bool diagnose_nonscalar_export(::bucle::sem::Context& sem,
                               const std::string& moduleName,
                               const std::string& kindWord,
                               const std::string& symName,
                               const ::bucle::ast::BaseASTNode* declNode) {
  sem.errors.push_back({declNode ? earliest_location(*declNode)
                                 : ::bucle::lex::SourceLocation{}, 1,
      "module '" + moduleName + "': exported " + kindWord + " '" + symName +
      "' has a parameter or return type that cannot cross a module boundary"});
  return true;
}

// Reads a compile-time integer *literal* dimension/capacity node. The imported
// module is not sem-analysed, so only a bare NumberLiteral is resolvable here
// (named-constant dims fall through to nullptr → the shape stays diagnosed).
bool read_int_literal(const ::bucle::ast::BaseASTNode* n, long long& out) {
  if (!n || !node_is(*n, "NumberLiteralASTNode")) return false;
  double v = 0.0;
  if (!n->getField("value", v)) return false;
  out = static_cast<long long>(v);
  return true;
}

// 5-11b Stage 2: resolve a named type (record / enum / alias) to its materialised Type*
// by consulting the injected TypeName symbols — first the module currently being
// extracted (`us`), then every already-resolved unit scope (imports resolve DFS-
// first, so a cross-module type is present). Reusing the injected symbols as the
// interning cache avoids a separate side table.
const ::bucle::sem::Type*
lookup_named_type(::bucle::sem::Context& sem, ::bucle::sem::Scope* us,
                  const std::string& name) {
  if (name.empty()) return nullptr;
  const std::string key =
      ::bucle::sem::canonicalize_name(name, sem.identifiersCaseSensitive);
  auto probe = [&](const ::bucle::sem::Scope* scope) -> const ::bucle::sem::Type* {
    if (!scope) return nullptr;
    auto it = scope->names.find(key);
    if (it != scope->names.end() && it->second
        && it->second->kind == ::bucle::sem::SymbolKind::TypeName)
      return it->second->declaredType;
    return nullptr;
  };
  if (const auto* t = probe(us)) return t;
  for (const auto* other : sem.unitScopes)
    if (const auto* t = probe(other)) return t;
  return nullptr;
}

// 5-11b walker: recursively materialise a BUCHAR type-spec AST node into an
// equivalent Type* in this (importing) Context via the shared Tier-A builders
// (DG-5-O = O-C). A non-builtin named type resolves through lookup_named_type
// (Stage 2). Returns nullptr for shapes not yet supported cross-module (quantity,
// non-literal dims, unknown names) — the caller then keeps the 5-11a diagnostic.
const ::bucle::sem::Type*
materialize_type_spec(const ::bucle::ast::BaseASTNode* typeNode,
                      ::bucle::sem::Context& sem,
                      ::bucle::sem::Scope* us) {
  if (!typeNode) return nullptr;

  if (node_is(*typeNode, "PrimitiveTypeASTNode")) {
    const ::bucle::sem::Type* t = resolve_external_type(sem, typeNode);
    if (t && t->kind != ::bucle::sem::TypeKind::Error) return t;
    // A non-builtin name may be a record/alias declared in this or an imported
    // module — resolve via the injected TypeName symbols (Stage 2).
    std::string tname;
    typeNode->getFieldStr("name", tname);
    if (tname == "variant") {
      // BUCHAR/1-36: one home for the alternatives and the payload width, so an
      // imported unit's `variant` annotation cannot describe a different layout
      // from the importing module's.
      return ::bucle::langs::buchar::sem::ensureVariantType(sem);
    }
    if (const auto* declared =
            ::bucle::langs::buchar::sem::buchar_lookup_predeclared_type(sem, tname))
      return declared;                      // BUCHAR/5-31; see the DimName arm
    return lookup_named_type(sem, us, tname);
  }

  // 5-11c G1: a bare named-type reference (record / alias) parses as a
  // DimNameASTNode in every annotation position — `var x: Point`, a `def`
  // parameter `p: Point`, and a return `-> Point` — whereas a builtin parses as
  // PrimitiveTypeASTNode. Resolve it through the injected TypeName symbols, the
  // same interning cache Stage 2 uses. Without this arm a named-type function
  // signature was wrongly 5-11a-diagnosed and a named-type global was injected
  // with a null declaredType (it only resolved because the importer re-typed its
  // own annotation).
  if (node_is(*typeNode, "DimNameASTNode")) {
    std::string tname;
    typeNode->getFieldStr("name", tname);
    // BUCHAR/5-31: a type BUCHAR predeclares resolves before the injected
    // TypeName symbols, for `variant`'s reason one level down. `file`, the eight
    // handles beside it and the four status vocabularies are interned BY NAME
    // rather than declared in any scope this pass can see (BUCHAR/1-18A, per
    // DG-1-18-A: core learns one `TypeKind::Resource` and the language learns the
    // names), and the importing Context has interned none of them yet. Without
    // this arm the name resolves to nothing, a `handle: file` field materialises
    // as `error`, and the record crosses with its field's type gone - accepted,
    // then miscompiled.
    //
    // Before lookup_named_type rather than after, because these names are
    // reserved: each surface declares its own as a TypeName in the program root
    // scope, so a module cannot define a type called `file` for this to shadow.
    if (const auto* declared =
            ::bucle::langs::buchar::sem::buchar_lookup_predeclared_type(sem, tname))
      return declared;
    return lookup_named_type(sem, us, tname);
  }

  if (node_is(*typeNode, "FixedStringTypeASTNode")) {
    long long cap = 0;
    if (!read_int_literal(get_child(*typeNode, "CAPACITY"), cap)) return nullptr;
    return ::bucle::sem::helpers::ensureFixedStringType(sem, cap, nullptr);
  }

  if (node_is(*typeNode, "ListTypeASTNode")) {
    const auto* e = materialize_type_spec(get_child(*typeNode, "ELEMENT_TYPE"), sem, us);
    return e ? ::bucle::sem::helpers::ensureListType(sem, e) : nullptr;
  }
  if (node_is(*typeNode, "SetTypeASTNode")) {
    const auto* e = materialize_type_spec(get_child(*typeNode, "ELEMENT_TYPE"), sem, us);
    return e ? ::bucle::sem::helpers::ensureHashSetType(sem, e) : nullptr;
  }
  if (node_is(*typeNode, "AssocTypeASTNode")) {
    const auto* key = materialize_type_spec(
        get_child(*typeNode, "KEY_TYPE"), sem, us);
    const auto* value = materialize_type_spec(
        get_child(*typeNode, "VALUE_TYPE"), sem, us);
    if (!key || !value) return nullptr;
    auto* type = ::bucle::sem::helpers::ensureHashMapType(sem, key, value);
    type->name = "assoc<" + key->name + "," + value->name + ">";
    return type;
  }
  if (node_is(*typeNode, "ViewTypeASTNode")) {
    // BUCHAR/5-23: a view carries a rank exactly as a dynarray does, so the DIMS
    // must materialize too — a rank-less view type would mis-shape the cross-module
    // descriptor. Bare `view[T]` is rejected here as it is in the in-file resolver.
    const auto* e = materialize_type_spec(get_child(*typeNode, "ELEMENT_TYPE"), sem, us);
    if (!e) return nullptr;
    std::vector<long long> dims;
    for (const auto* c = get_child(*typeNode, "DIMS"); c; c = get_child(*c, "NEXT")) {
      long long d = 0;
      if (!read_int_literal(get_child(*c, "ITEM"), d) || d < 0) return nullptr;
      dims.push_back(d);
    }
    if (dims.empty()) return nullptr;
    return ::bucle::sem::helpers::ensureViewType(sem, e, dims);
  }

  // BUCHAR/5-20: the two array kinds no longer share an extent rule, so they no
  // longer share an arm. A `dynarray`'s extents are runtime state, never type
  // identity (DG-5-P: compatibility is rank-only), so an extent this pass cannot
  // read as a literal is marked kDynExtentRuntime and the type still materialises
  // — that is what lets `var g: dynarray[int, n]` cross a module boundary. A
  // `StaticArray`'s extents *are* its identity, and the imported module is not
  // sem-analysed here, so a non-literal extent still yields nullptr and keeps the
  // 5-11a diagnostic.
  if (node_is(*typeNode, "DynArrayTypeASTNode")) {
    const auto* e = materialize_type_spec(get_child(*typeNode, "ELEMENT_TYPE"), sem, us);
    if (!e) return nullptr;
    // BUCHAR/5-47: the whole-axis `..` and the bare `vector[T]` / `matrix[T]`
    // materialise as the in-file resolver reads them; a spelling it refuses -
    // `..` beside an extent, a rank the name does not have - yields nullptr.
    std::vector<long long> dims;
    bool anyUnstated = false, anyExtent = false;
    for (const auto* c = get_child(*typeNode, "DIMS"); c; c = get_child(*c, "NEXT")) {
      long long d = 0;
      const auto* item = get_child(*c, "ITEM");
      if (item && node_is(*item, "SliceSpecASTNode")) {
        anyUnstated = true;
        dims.push_back(::bucle::langs::buchar::sem::kDynExtentUnstated);
        continue;
      }
      anyExtent = true;
      // A negative literal is a malformed extent, not a runtime one — reject it
      // rather than letting it alias the sentinel.
      if (!read_int_literal(item, d))
        d = ::bucle::langs::buchar::sem::kDynExtentRuntime;
      else if (d < 0)
        return nullptr;
      dims.push_back(d);
    }
    if (anyUnstated && anyExtent) return nullptr;
    std::string spelling;
    typeNode->getFieldStr("spelling", spelling);
    if (!spelling.empty()) {
      const std::size_t want = spelling == "vector" ? 1u : 2u;
      if (dims.empty())
        dims.assign(want, ::bucle::langs::buchar::sem::kDynExtentUnstated);
      if (dims.size() != want) return nullptr;
    }
    if (dims.empty()) return nullptr;
    return ::bucle::langs::buchar::sem::buchar_ensure_dynarray_type(sem, e, dims);
  }

  if (node_is(*typeNode, "StaticArrayTypeASTNode")) {
    const auto* e = materialize_type_spec(get_child(*typeNode, "ELEMENT_TYPE"), sem, us);
    if (!e) return nullptr;
    std::vector<long long> dims;
    for (const auto* c = get_child(*typeNode, "DIMS"); c; c = get_child(*c, "NEXT")) {
      long long d = 0;
      if (!read_int_literal(get_child(*c, "ITEM"), d) || d < 0) return nullptr;
      dims.push_back(d);
    }
    if (dims.empty()) return nullptr;
    return ::bucle::sem::helpers::ensureStaticArrayType(sem, e, dims);
  }

  // BUCHAR/5-8a (closes the 5-11 G6 residual): both sparse kinds materialise like
  // any other composite. A sparsematrix carries its storage tag as identity, and
  // the tag is the optional third DIMS item — the same flat list the in-file
  // resolver reads, so the two agree by construction rather than by care.
  if (node_is(*typeNode, "SparseArrayTypeASTNode")) {
    const auto* e = materialize_type_spec(get_child(*typeNode, "ELEMENT_TYPE"), sem, us);
    if (!e) return nullptr;
    std::vector<long long> dims;
    for (const auto* c = get_child(*typeNode, "DIMS"); c; c = get_child(*c, "NEXT")) {
      long long d = 0;
      if (!read_int_literal(get_child(*c, "ITEM"), d) || d < 0) return nullptr;
      dims.push_back(d);
    }
    if (dims.empty()) return nullptr;
    return ::bucle::sem::helpers::ensureSparseArrayType(sem, e, dims);
  }

  if (node_is(*typeNode, "SparseMatrixTypeASTNode")) {
    const auto* e = materialize_type_spec(get_child(*typeNode, "ELEMENT_TYPE"), sem, us);
    if (!e) return nullptr;
    // BUCHAR/5-48: `..` and the bare `sparsematrix[T]` materialise as the
    // in-file resolver reads them; `..` beside an extent yields nullptr.
    std::vector<long long> dims;
    std::string storage = "csr";
    std::size_t idx = 0;
    bool anyUnstated = false, anyExtent = false;
    for (const auto* c = get_child(*typeNode, "DIMS"); c; c = get_child(*c, "NEXT"), ++idx) {
      const auto* item = get_child(*c, "ITEM");
      if (idx == 2) {                       // third item is the storage tag
        if (!item || !node_is(*item, "IdentifierASTNode")) return nullptr;
        item->getFieldStr("name", storage);
        continue;
      }
      if (item && node_is(*item, "SliceSpecASTNode")) {
        anyUnstated = true;
        dims.push_back(::bucle::langs::buchar::sem::kDynExtentUnstated);
        continue;
      }
      anyExtent = true;
      long long d = 0;
      if (!read_int_literal(item, d) || d < 0) return nullptr;
      dims.push_back(d);
    }
    if (anyUnstated && anyExtent) return nullptr;
    if (dims.empty())
      dims.assign(2, ::bucle::langs::buchar::sem::kDynExtentUnstated);
    if (dims.size() != 2) return nullptr;
    return ::bucle::sem::helpers::ensureSparseMatrixType(sem, e, dims, storage);
  }

  if (node_is(*typeNode, "TupleTypeASTNode")) {
    std::vector<const ::bucle::sem::Type*> elems;
    for (const auto* c = get_child(*typeNode, "ELEMENTS"); c; c = get_child(*c, "NEXT")) {
      const auto* e = materialize_type_spec(get_child(*c, "ITEM"), sem, us);
      if (!e) return nullptr;
      elems.push_back(e);
    }
    if (elems.empty()) return nullptr;
    return ::bucle::sem::helpers::ensureTupleType(sem, elems);
  }

  // QuantityType / QuantityArrayType and anything else: not yet supported.
  return nullptr;
}

// 5-11b Stage 2: materialise a module-level `type Name = record: … ::` (or a
// type alias) into an equivalent Type* in the importing Context and inject it as
// a TypeName symbol so value/function decls (and cross-module importers) resolve
// it. Two-phase (DG-5-P): the empty Record shell is created and registered
// BEFORE its fields are filled, so a self-referential field resolves to the
// shell. Field types materialise via materialize_type_spec, which resolves
// references to earlier-declared / imported types through the injected symbols
// (declaration-order; a forward reference to a later type stays Error for now).
const ::bucle::sem::Type*
materialize_named_type(const ::bucle::ast::BaseASTNode* typeDeclNode,
                       ::bucle::sem::Scope* us, ::bucle::sem::Context& sem) {
  if (!typeDeclNode) return nullptr;
  const std::string name = get_ident_text(get_child(*typeDeclNode, "NAME"));
  if (name.empty()) return nullptr;
  if (const auto* existing = lookup_named_type(sem, us, name)) return existing;

  const auto* body = get_child(*typeDeclNode, "BODY");
  if (body && node_is(*body, "RecordTypeBodyASTNode")) {
    ::bucle::sem::Type* recTy =
        sem.createType(::bucle::sem::TypeKind::Record, name);
    inject_symbol(us, sem, name, ::bucle::sem::SymbolKind::TypeName,
                  typeDeclNode, recTy);   // register the shell (two-phase)
    for (const auto* f = get_child(*body, "FIELDS"); f; f = get_child(*f, "NEXT")) {
      const std::string fname = get_ident_text(get_child(*f, "NAME"));
      if (fname.empty()) continue;
      const auto* fty = materialize_type_spec(get_child(*f, "TYPE"), sem, us);
      recTy->fieldNames.push_back(fname);
      recTy->fieldTypes.push_back(
          fty ? fty : ::bucle::sem::helpers::ensureBuiltinType(sem, "error"));
    }
    return recTy;
  }

  // BUCHAR/1-2: materialise the named enum and inject its unqualified ordinal
  // constants into the unit scope. retainedModuleAsts owns the declaration
  // nodes, so the generic constant lowering fallback can follow
  // symbol->declNode to sem.constValue in both compilation modes.
  if (body && node_is(*body, "EnumTypeASTNode")) {
    std::vector<std::string> valueNames;
    std::vector<const ::bucle::ast::BaseASTNode*> valueIdents;
    for (const auto* valueItem = get_child(*body, "VALUES"); valueItem;
         valueItem = get_child(*valueItem, "NEXT")) {
      const auto* enumValue = get_child(*valueItem, "ITEM");
      if (!enumValue) continue;
      const auto* ident = get_child(*enumValue, "IDENT");
      const std::string valueName = get_ident_text(ident);
      if (valueName.empty()) continue;
      valueNames.push_back(valueName);
      valueIdents.push_back(ident);
    }

    const ::bucle::sem::Type* enumType =
        ::bucle::sem::helpers::createEnumType(sem, name, valueNames);
    inject_symbol(us, sem, name, ::bucle::sem::SymbolKind::TypeName,
                  typeDeclNode, enumType);
    for (std::size_t i = 0; i < valueNames.size(); ++i) {
      inject_symbol(us, sem, valueNames[i], ::bucle::sem::SymbolKind::Constant,
                    valueIdents[i], enumType);
      ::bucle::sem::ConstValue ordinal;
      ordinal.kind = ::bucle::sem::ConstValue::Kind::Int;
      ordinal.intValue = static_cast<long long>(i);
      sem.constValue[valueIdents[i]] = ordinal;
    }
    return enumType;
  }

  // Type alias: materialise the aliased type and register it under the name.
  const auto* aliasTy = materialize_type_spec(body, sem, us);
  if (aliasTy)
    inject_symbol(us, sem, name, ::bucle::sem::SymbolKind::TypeName,
                  typeDeclNode, aliasTy);
  return aliasTy;
}

// 5-11b Stage 3 (DG-5-Q → Q-A): materialise a module-exported function's full
// signature into an equivalent `TypeKind::Function` type in the importing
// Context — params[0] = return type (or void), params[1..n] = materialised
// parameter types. `ref` is encoded as TypeKind::Reference and `own` as
// ParamMode::Copy, mirroring hook_buchar_resolve_def_fn_type. Returns nullptr if
// the return type or any parameter type is a composite that cannot yet be
// materialised cross-module (the caller then keeps the 5-11a diagnostic).
// Injecting the real Function type — rather than the bare return type, as prior
// stages did — lets the shared core `impl_sem_set_type_from_callee_return_type`
// derive the call's return type and lets the general call-site argument checker
// (hook_buchar_validate_call_arguments) see the parameter list, so an imported
// function behaves identically to an in-file one.
const ::bucle::sem::Type*
materialize_function_signature(const ::bucle::ast::BaseASTNode* defFnNode,
                              ::bucle::sem::Context& sem,
                              ::bucle::sem::Scope* us) {
  if (!defFnNode) return nullptr;

  std::vector<const ::bucle::sem::Type*> paramTypes;
  std::vector<::bucle::sem::ParamMode>   paramModes;

  const auto* retNode = get_child(*defFnNode, "RETURN_TYPE");
  const ::bucle::sem::Type* retTy =
      retNode ? materialize_type_spec(retNode, sem, us)
              : ::bucle::sem::helpers::ensureBuiltinType(sem, "void");
  if (!retTy) return nullptr;   // return type not yet materialisable
  // 5-11c G1b: a by-value aggregate return (record / tuple / static array) now
  // crosses a module boundary correctly — the importer's forward-declaration stub
  // is built with the unit definition's exact ABI (predeclare_external_function_stubs
  // in lower_ops.cpp), so both sides agree on the by-value struct return. No return
  // gate is needed.
  paramTypes.push_back(retTy);

  // PARAMS is a DefParamASTNode linked list threaded by NEXT (no SequenceItem
  // wrapper), each carrying a TYPE child — same shape hook_buchar_resolve_def_fn_type
  // walks in-file.
  std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
  for (const auto* param = get_child(*defFnNode, "PARAMS");
       param && seen.insert(param).second;
       param = get_child(*param, "NEXT")) {
    const auto* pTy = materialize_type_spec(get_child(*param, "TYPE"), sem, us);
    if (!pTy) return nullptr;   // composite parameter not yet materialisable
    // The retained module AST stores the annotated referent type, not the
    // sugared ref[T] type built in the module's own semantic context. Recreate
    // that wrapper in the importing context so a cross-module call has exactly
    // the same signature as an in-file call.
    std::string referenceMode;
    param->getFieldStr("mode", referenceMode);
    if (referenceMode == "ref"
        && pTy->kind != ::bucle::sem::TypeKind::Reference) {
      const ::bucle::sem::Type* refTy = nullptr;
      for (const auto& candidate : sem.types) {
        if (candidate && candidate->kind == ::bucle::sem::TypeKind::Reference
            && !candidate->params.empty() && candidate->params[0] == pTy) {
          refTy = candidate.get();
          break;
        }
      }
      if (!refTy) {
        auto* created = sem.createType(::bucle::sem::TypeKind::Reference,
                                       "ref<" + pTy->name + ">");
        created->params.push_back(pTy);
        refTy = created;
      }
      pTy = refTy;
    }
    paramTypes.push_back(pTy);
    // 5-12: mirror hook_buchar_resolve_def_fn_type — an `own` parameter is carried
    // as ParamMode::Copy so the importer's call sites pass an independent copy;
    // `ref` encodes by-reference in its type, so it stays Value here.
    std::string mode;
    param->getFieldStr("mode", mode);
    paramModes.push_back(mode == "own" ? ::bucle::sem::ParamMode::Copy
                                       : ::bucle::sem::ParamMode::Value);
  }

  return ::bucle::sem::helpers::ensureRoutineType(
      sem, ::bucle::sem::TypeKind::Function, paramTypes, paramModes);
}

// Whether a materialised type can back a cross-module *global variable* under
// the current 5-1b storage lowering (scalar / string / fixed-string / enum /
// subrange). Mirrors `classify` in lower_module_program (lower_ops.cpp): a known,
// documented sem↔lowering coupling. Composite type *materialisation* (this stage)
// already enables composite function returns; aggregate/collection *global
// storage* (ARC lifecycle) is a later stage, so a composite global is gated here
// — at sem time, earlier and parity-clean — instead of reaching the 5-1b error.
bool is_global_storable(const ::bucle::sem::Type* t) {
  using K = ::bucle::sem::TypeKind;
  if (!t) return false;
  switch (t->kind) {
    case K::Integer: case K::Real: case K::Boolean: case K::Char:
    case K::Byte: case K::Shortint: case K::Word: case K::Longword:
    case K::Enum: case K::String: case K::FixedString:
    // BUCHAR/1-3B: complex stores as an inline { f64, f64 } scalar — class 0 in
    // `storage_class`, the lowering-side twin of this allowlist. Both must name
    // it or a `complex` module global is refused by whichever was missed.
    case K::Complex:
      return true;
    // 5-11b Stage 1b-1 / 5-11c G3: ARC-owning heap-pointer collections cross as
    // globals (module constructs in _init, arc_release in _final; importer
    // read/borrows). `dynarray[T,n]` joined in G3 once sem_to_bir gained its i8*
    // ARC-pointer arm (it shares the list/set class-1 lowering path).
    // 5-8a: the sparse kinds join them — same class-1 lowering (an ARC-managed
    // opaque i8* built in `_init`, released in `_final`), so nothing beyond the
    // TypeKind is needed. This is an allowlist by kind, deliberately: a
    // "materialises to non-null" test would sweep in every future kind whose
    // storage nobody has thought about.
    case K::List: case K::HashSet: case K::HashMap: case K::DynArray:
    case K::SparseArray: case K::SparseMatrix:
    // BUCHAR/5-38: a `bigint` is the same class-1 shape, and `storage_class`
    // in BUCHAR's lowering names it too.
    case K::BigInt:
      return true;
    // BUCHAR/5-35: a resource handle is the same class-1 shape - one ARC-owning
    // pointer, released once in `<module>_final` - so nothing beyond the
    // TypeKind was needed here either. It was refused while a RECORD carrying
    // one was admitted, which made the wrapper a bypass rather than a policy:
    // the capability already existed and only its plainest spelling was
    // rejected. A module that opens a log file in its initializer and closes it
    // in `<module>_final` is what `initialization:`/`finalization:` are for.
    //
    // Unlike every kind above it, a resource global legitimately stays NULL:
    // null means "never opened", which is a state a program may read. That is
    // safe only because the runtime doors answer a null handle instead of
    // dereferencing it (bucle_io_rt.c, beside payload_of); before that they
    // segfaulted, which is why this arm could not have been added on its own.
    case K::Resource:
      return true;
    // 5-11b Stage 1b-2 / Stage 4: value composites get inline global storage.
    // POD leaves copy in directly; ARC-leaf-owning aggregates (tuple[string,int],
    // record/static-array owning ARC) copy in via impl_copy_aggregate and are
    // destroyed once at `<mod>_final` (emit_aggregate_arc_walk Destroy) — mirror
    // lower_module_program.classify.
    case K::StaticArray: case K::Tuple: case K::Record: case K::TaggedUnion:
      return true;
    case K::Subrange:
      return is_global_storable(t->subrangeBase);
    default:
      return false;
  }
}

void diagnose_nonstorable_global(::bucle::sem::Context& sem,
                                 const std::string& moduleName,
                                 const std::string& symName,
                                 const ::bucle::ast::BaseASTNode* declNode) {
  sem.errors.push_back({declNode ? earliest_location(*declNode)
                                 : ::bucle::lex::SourceLocation{}, 1,
      "module '" + moduleName + "': exported global '" + symName +
      "' has a type whose cross-module storage is not supported - expose it "
      "through a function returning the value instead", "B0022"});
}

// 5-11b: materialise an exported symbol's declared type and inject it. Composite
// function returns are enabled; a composite *global variable* is gated to sem
// (is_global_storable). A still-unmaterialisable composite (named/record types =
// Stage 2, quantity) keeps the 5-11a diagnostic; scalar/quantity fixed-string
// fall back to the scalar resolver, preserving prior behaviour.
void inject_export(::bucle::sem::Scope* us, ::bucle::sem::Context& sem,
                   const std::string& moduleName, const std::string& name,
                   ::bucle::sem::SymbolKind kind,
                   const ::bucle::ast::BaseASTNode* declNode,
                   const ::bucle::ast::BaseASTNode* typeNode,
                   // BUCHAR/3-3: a type the caller built itself, for a declaration
                   // whose type is not readable from any type NODE. Used by the
                   // `expr` export, whose Expression type comes from its formal
                   // list rather than from an annotation.
                   const ::bucle::sem::Type* prebuilt = nullptr) {
  if (prebuilt) {
    inject_symbol(us, sem, name, kind, declNode, prebuilt);
    return;
  }
  // 5-11b Stage 3: a function exports its full signature (return + params), not
  // just its return type — so the importer resolves return-from-callee typing and
  // call-site argument checking exactly as for an in-file function. `declNode` is
  // the DefFunctionDeclASTNode; `typeNode` (its RETURN_TYPE) is subsumed here.
  if (kind == ::bucle::sem::SymbolKind::Function) {
    if (const ::bucle::sem::Type* sig =
            materialize_function_signature(declNode, sem, us)) {
      inject_symbol(us, sem, name, kind, declNode, sig);
      return;
    }
    diagnose_nonscalar_export(sem, moduleName, "function", name, declNode);
    return;
  }

  if (const ::bucle::sem::Type* mat = materialize_type_spec(typeNode, sem, us)) {
    if (kind == ::bucle::sem::SymbolKind::Variable && !is_global_storable(mat)) {
      diagnose_nonstorable_global(sem, moduleName, name, declNode);
      return;
    }
    inject_symbol(us, sem, name, kind, declNode, mat);
    return;
  }
  if (is_composite_type_spec(typeNode, sem)) {
    diagnose_nonscalar_export(sem, moduleName, "value", name, declNode);
    return;
  }
  inject_symbol(us, sem, name, kind, declNode,
                resolve_external_type(sem, typeNode));
}

// Declaration-shaped top-level node types legal inside a module file (besides
// `module Name;` and the `initialization:`/`finalization:` lifecycle blocks,
// which are tracked separately by validate_module_structure). Mirrors the
// declaration alternatives of <top_decl> minus the bare-<stmt> fallback.
// `using:` is included as a declaration-shaped construct (it is grammared
// alongside basedim/dim/prefix/rules, not as a statement); its body is not
// recursively inspected - that stays out of this phase's scope.
//
// `let`/`var`/grouped value declarations are legal here as of phase 5-1b
// (docs/to-do.md): they lower to BIR globals - persistent, addressable,
// linkable storage shared by every module function and (for non-`_`-prefixed
// names) cross-module importers, mirroring Python's `module.attr` access.
bool is_module_level_declaration(const ::bucle::ast::BaseASTNode& n) {
  return node_is(n, "UsesDeclarationASTNode")  ||
         node_is(n, "BasedimDeclASTNode")      ||
         node_is(n, "DimDeclASTNode")          ||
         node_is(n, "PrefixDeclASTNode")       ||
         node_is(n, "UnitDeclASTNode")         ||
         node_is(n, "RulesDeclASTNode")        ||
         node_is(n, "UsingDeclASTNode")        ||
         node_is(n, "DefFunctionDeclASTNode")  ||
         node_is(n, "LetValueDeclASTNode")     ||
         node_is(n, "VarValueDeclASTNode")     ||
         node_is(n, "ExpressionDeclASTNode")  ||
         // BUCHAR/3-6 Stage B: a `derive` is a compile-time declaration exactly as
         // an `expr` is, so a module may carry one. Without this arm it fell to the
         // bare-statement fallback and a module exporting a recipe was rejected
         // with "statements are not allowed at the top level of a module".
         node_is(n, "DeriveDeclASTNode")      ||
         // BUCHAR/3-28: a group binding is N `expr` declarations once the
         // symbolic stage expands it, so it stands where one `expr` may.
         node_is(n, "ExpressionGroupDeclASTNode") ||
         node_is(n, "GroupedValueDeclASTNode") ||
         node_is(n, "TypeDeclASTNode");   // 5-11b Stage 2: record / alias type decls
}

// Earliest source position anywhere in a subtree.
//
// A statement's own token is usually an interior one — a CallASTNode carries its
// '(', an assignment its '=' — so placing the caret on the item node itself
// points into the middle of the offending line. Taking the leftmost token of the
// whole subtree puts it on the first character of the statement instead: `print`
// rather than the parenthesis after it.
::bucle::lex::SourceLocation
earliest_location(const ::bucle::ast::BaseASTNode& node) {
  struct Collector : ::bucle::ast::BaseASTNode::IVisitor {
    ::bucle::lex::SourceLocation best{};
    bool found = false;
    ::bucle::ast::BaseASTNode::VisitCtl::Action
    pre(const ::bucle::ast::BaseASTNode& n, int) override {
      if (n.hasToken()) {
        const auto& loc = n.getToken().loc;
        if (!found || loc.line < best.line ||
            (loc.line == best.line && loc.column < best.column)) {
          best  = loc;
          found = true;
        }
      }
      return ::bucle::ast::BaseASTNode::VisitCtl::Continue;
    }
  } collector;
  node.traverse(collector);
  return collector.best;
}

// Enforces the strict module-file shape (decision gate, confirmed 2026-06-07):
// `module a.b.name;` must be the declared file's first declaration and its path
// must match the imported path (BUCHAR/3-12: both are dotted spellings joined by
// `module_path_text`, so the comparison is text to text); only declarations are allowed, in
// canonical order, followed by an optional `initialization:` then an optional
// `finalization:` block (each at most once); bare top-level statements are a
// semantic error. Populates unitInitSet/unitFinalSet from block presence.
//
// BUCHAR/3-9: always positioned on the offending declaration. This used to be
// conditional. A diagnostic was rendered against the primary input whatever file
// its location came from, so an imported module's line numbers printed lines
// from the WRONG file, and the importer path had to surrender its positions for
// the 1:1 default - which is the `import` only when the file happens to open
// with one, a header comment being enough to put the caret under prose. A
// location now carries a `fileId` the printer resolves through the compile-wide
// `bucle::lex` registry, so a module's own position is honest and there is
// nothing left to condition on.
bool validate_module_structure(const std::string&               moduleName,
                                 const ::bucle::ast::BaseASTNode* declHead,
                                 ::bucle::sem::Context&           sem) {
  enum class Stage { Declarations, Initialization, Finalization };
  Stage stage = Stage::Declarations;
  bool sawModuleDecl = false;
  bool ok = true;
  bool first = true;

  auto report = [&](const ::bucle::ast::BaseASTNode* at, std::string message,
                    std::string code = std::string()) {
    sem.errors.push_back({at ? earliest_location(*at)
                             : ::bucle::lex::SourceLocation{},
                          1, std::move(message), std::move(code)});
    ok = false;
  };

  for (const auto* cur = declHead; cur; cur = get_child(*cur, "NEXT")) {
    const auto* item = get_child(*cur, "ITEM");
    if (!item) continue;
    const bool isFirst = first;
    first = false;

    if (node_is(*item, "ModuleDeclarationASTNode")) {
      const std::string declaredName = module_path_text(*item);
      if (!isFirst) {
        report(item, "module '" + moduleName + "': 'module' declaration must be "
                     "the first top-level declaration");
      }
      if (declaredName != moduleName) {
        report(item, "module '" + moduleName + "' declares itself as '" +
                     declaredName + "' - expected 'module " + moduleName +
                     ";' to match the imported module path", "B0080");
      }
      sawModuleDecl = true;

    } else if (node_is(*item, "InitializationBlockASTNode")) {
      if (stage == Stage::Finalization) {
        report(item, "module '" + moduleName + "': 'initialization:' must appear "
                     "before 'finalization:'");
      } else if (stage == Stage::Initialization) {
        report(item, "module '" + moduleName +
                     "': duplicate 'initialization:' block");
      }
      stage = Stage::Initialization;
      sem.unitInitSet.insert(moduleName);

    } else if (node_is(*item, "FinalizationBlockASTNode")) {
      if (stage == Stage::Finalization) {
        report(item, "module '" + moduleName +
                     "': duplicate 'finalization:' block");
      }
      stage = Stage::Finalization;
      sem.unitFinalSet.insert(moduleName);

    } else if (is_module_level_declaration(*item)) {
      if (stage != Stage::Declarations) {
        report(item, "module '" + moduleName + "': declarations must precede "
                     "'initialization:'/'finalization:' blocks");
      }
      // Module-level `let`/`var`/grouped value declarations lower to BIR
      // globals (5-1b). Their construction/release runs once per process via
      // `<module>_init`/`<module>_final`, regardless of whether the module
      // text also declares explicit 'initialization:'/'finalization:' blocks
      // - so the lifecycle-function gate (already driving whether importers
      // call these functions and whether lowering emits them) must also fire
      // here. Reusing unitInitSet/unitFinalSet keeps the gate single-sourced
      // (Decision 3 = A, confirmed 2026-06-07).
      if (node_is(*item, "LetValueDeclASTNode")    ||
          node_is(*item, "VarValueDeclASTNode")    ||
          node_is(*item, "ExpressionDeclASTNode") ||
          node_is(*item, "ExpressionGroupDeclASTNode") ||
          node_is(*item, "GroupedValueDeclASTNode")) {
        sem.unitInitSet.insert(moduleName);
        sem.unitFinalSet.insert(moduleName);
      }

    } else {
      report(item, "module '" + moduleName + "': statements are not allowed at "
                   "the top level of a module outside "
                   "'initialization:'/'finalization:' blocks", "B0082");
    }
  }

  if (!sawModuleDecl) {
    report(nullptr, "module '" + moduleName + "' must declare itself with "
                    "'module " + moduleName + ";' as its first declaration");
  }
  return ok;
}

void replay_dim_decl(const ::bucle::ast::BaseASTNode& declNode,
                      ::bucle::sem::Context& sem) {
  const auto& pkg = get_buchar_semantic_package();
  ::bucle::sem::SemOpState s{pkg, sem, &declNode, nullptr};

  if (node_is(declNode, "BasedimDeclASTNode")) {
    std::string sysName;
    declNode.getFieldStr("system_name", sysName);
    if (is_exported_name(sysName)) hook_buchar_declare_basedim(s);
  } else if (node_is(declNode, "DimDeclASTNode")) {
    std::string dimName;
    declNode.getFieldStr("name", dimName);
    if (is_exported_name(dimName)) hook_buchar_declare_dim(s);
  } else if (node_is(declNode, "PrefixDeclASTNode")) {
    std::string name;
    declNode.getFieldStr("name", name);
    if (is_exported_name(name)) hook_buchar_declare_prefix(s);
  } else if (node_is(declNode, "UnitDeclASTNode")) {
    std::string name;
    declNode.getFieldStr("name", name);
    if (is_exported_name(name)) hook_buchar_declare_unit(s);
  } else if (node_is(declNode, "RulesDeclASTNode")) {
    hook_buchar_declare_rules(s);
  }
}

void extract_decls_from_seq(const ::bucle::ast::BaseASTNode* declHead,
                             ::bucle::sem::Scope* us,
                             ::bucle::sem::Context& sem,
                             const std::string& moduleName) {
  // 5-11b Stage 2: pre-materialise this module's record / enum / alias type declarations
  // (in declaration order) and inject them as TypeName symbols, so the value and
  // function declarations processed below — and cross-module importers — can
  // resolve references to these named types.
  for (const auto* cur = declHead; cur; cur = get_child(*cur, "NEXT")) {
    const auto* item = get_child(*cur, "ITEM");
    if (item && node_is(*item, "TypeDeclASTNode"))
      materialize_named_type(item, us, sem);
  }

  for (const auto* cur = declHead; cur; ) {
    const auto* item = get_child(*cur, "ITEM");
    const auto* next = get_child(*cur, "NEXT");

    if (item) {
      if (node_is(*item, "LetValueDeclASTNode") ||
          node_is(*item, "VarValueDeclASTNode")) {
        const std::string name = get_ident_text(get_child(*item, "NAME"));
        if (is_exported_name(name))
          inject_export(us, sem, moduleName, name,
                        ::bucle::sem::SymbolKind::Variable, item,
                        get_child(*item, "TYPE"));

      } else if (node_is(*item, "ExpressionDeclASTNode")) {
        const std::string name = get_ident_text(get_child(*item, "NAME"));
        // BUCHAR/1-8: there is no type NODE to hand over — an expression
        // declaration never named a result type, and 1-8 removed the child. But a
        // null *type* is not the same thing, and passing one was a silent no-op
        // (BUCHAR/3-3): `resolve_external_type(nullptr)` yields nullptr, so the
        // imported symbol carried no declaredType, SEX-4 could not recognise it as
        // TypeKind::Expression, and a call to an imported `expr` was dropped
        // entirely — `print(area(2.))` compiled clean, emitted no call at all, and
        // printed nothing.
        //
        // So the Expression type is built here instead, with exactly the layout
        // hook_buchar_declare_symbolic_expr builds in-module: params[0] is the
        // (always null) result slot that keeps `params.size() - 1` the arity, and
        // params[1..n] are the formals. The formals carry no annotation to read, so
        // each is the generic symbolic-expression type.
        if (is_exported_name(name))
          inject_export(us, sem, moduleName, name,
                        ::bucle::sem::SymbolKind::Variable, item,
                        nullptr, materialize_expression_type(item, sem));

      } else if (node_is(*item, "DefFunctionDeclASTNode")) {
        const std::string name = get_ident_text(get_child(*item, "NAME"));
        if (is_exported_name(name))
          inject_export(us, sem, moduleName, name,
                        ::bucle::sem::SymbolKind::Function, item,
                        get_child(*item, "RETURN_TYPE"));

      } else if (node_is(*item, "GroupedValueDeclASTNode")) {
        const auto* typeNode = get_child(*item, "TYPE");
        for (const auto* nc = get_child(*item, "NAMES"); nc; ) {
          const auto* ni   = get_child(*nc, "ITEM");
          const auto* nnxt = get_child(*nc, "NEXT");
          if (ni) {
            const std::string name = get_ident_text(ni);
            if (is_exported_name(name))
              inject_export(us, sem, moduleName, name,
                            ::bucle::sem::SymbolKind::Variable, item, typeNode);
          }
          nc = nnxt;
        }

      } else if (node_is(*item, "BasedimDeclASTNode") ||
                 node_is(*item, "DimDeclASTNode")    ||
                 node_is(*item, "PrefixDeclASTNode") ||
                 node_is(*item, "UnitDeclASTNode")   ||
                 node_is(*item, "RulesDeclASTNode")) {
        replay_dim_decl(*item, sem);
      }
    }
    cur = next;
  }
}

// BUCHAR/3-6 Stage A (DG-3-AB, option b): make a retained module AST analysable.
//
// An importer never ran the resolution passes over an imported module's AST, so
// `resolvedSymbol`, `resolvedType` and `constValue` were empty for every node in
// it. Both consumers of an `expr` body read exactly those three maps —
// `buchar_infer_symbolic_call_type` in semantics and
// `lower_symbolic_body_with_subst` in lowering — and the gap was total rather
// than partial: a body of pure literals failed identically to one with
// identifiers. What an importer must supply is ordinary leaf resolution;
// dimensions fall out of the operand types once it is there.
//
// The passes run DIRECTLY against the importer's Context, not through a
// `PassManager` (which owns its own). That is what puts the facts where both
// consumers already look, with no merge step and no second `Type*` for one
// meaning — cross-module `Type*` equivalence depends on that.
//
// Order mirrors the language pass plan. `symbolic-eliminate` has already run, in
// its no-sweep form, before `extract_decls_from_seq` (see `resolve_module`): an
// exported `expr` whose body carries an `@` operator must be folded exactly as
// the in-module spelling is, or one declaration would mean two different things
// either side of a module boundary — but the ordinary pass finishes by deleting
// every `derive` declaration, which a module must keep. Recipe bodies are left
// alone either way (`rewrite` declines under a `DeriveDeclASTNode`), so recipes
// stand for the VM to replay on demand.
//
// `resolve-uses` is absent because this IS that pass, and the module's own
// imports were already resolved by the DFS recursion above. The validation-only
// passes are absent too — this is a fact-populating run, and the module's own
// compilation is where its diagnostics belong.
//
// EXACTLY ONCE per module, and that is not new machinery: `resolved` above
// already memoises resolution, so a module imported twice is processed once. It
// matters because `resolve_types` MUTATES what it analyses — a second run
// applies unit-conversion factors twice, turning `5000 [gram]` into
// `5e+06 [gram]`.
void analyse_retained_module(::bucle::ast::BaseASTNode& moduleRoot,
                             ::bucle::sem::Context&      sem) {
  static const char* const kFactPasses[] = {
      "BucharBuildScopesAST",
      "BucharCollectDeclsAST",
      "BucharResolveNamesAST",
      "BucharResolveBuiltinsAST",
      "BucharResolveTypesAST",
  };

  // This run POPULATES FACTS; it does not judge the module. Diagnostics raised
  // here are discarded, and the count is the only safe way to do that because
  // earlier passes share this context and their errors are not ours to drop.
  //
  // Two reasons, and the second is what makes it necessary rather than tidy.
  // A module is separately compilable and its own compilation is where its
  // diagnostics belong — before BUCHAR/3-6 it was not analysed here at all, so
  // discarding restores exactly that reporting behaviour while keeping the new
  // facts. And a module that exports a `derive` legitimately keeps `@` operators
  // inside its recipe bodies, which the passes below flag as
  // "internal error: symbolic operator survived the Symbolic VM stage". That
  // guard is right for a program being compiled — where `sweepDeriveDecls`
  // removes every recipe before semantics — and wrong here, where recipes are
  // deliberately retained for the VM to replay at an importer's binding sites.
  const std::size_t errorsBefore = sem.errors.size();

  // BUCLE/PARITY-1: this module is analysed in the IMPORTING program's Context,
  // and `Context::createScope` claims `globalScope` for the first Global scope
  // it ever makes. Without this window the first imported module's global scope
  // would claim it permanently, and every builtin the program later needs —
  // `ensureBuiltinSymbol` parks its per-name memo in `globalScope` — would be
  // recorded in a module's scope rather than the program's.
  //
  // The window is what makes that correct rather than merely different. While
  // the module's own passes run, the module's global scope IS the right answer
  // for anything they ask; afterwards the slot must be free again so the
  // program's own global scope can claim it, exactly as it does for a program
  // with no imports. Clearing rather than assigning is what leaves the module's
  // scope free to claim the slot for the duration and then yield it back.
  //
  // The dynamic pipeline reached the right answer for the wrong reason: its
  // `sem = {}` reset cleared the stale pointer and let the program re-claim it,
  // so the two modes disagreed about which scope holds the program's builtins,
  // and — when a module used the same builtin — about which symbol the
  // program's call sites bind to. See the matching P2 save/restore in
  // `src/compiler/sem/interpreter.cpp`.
  const ::bucle::sem::Scope* savedGlobalScope = sem.globalScope;
  sem.globalScope = nullptr;

  ::bucle::passes::ASTPassContext ctx;
  ctx.sem = &sem;
  for (const char* passName : kFactPasses) {
    auto pass = ::bucle::passes::makeAstPassByName(passName);
    if (!pass) continue;
    pass->run(moduleRoot, ctx);
  }

  sem.globalScope = savedGlobalScope;

  if (sem.errors.size() > errorsBefore) sem.errors.resize(errorsBefore);
}

// The relative file a dotted module path names: `physics.units.si_units` is
// `physics/units/si_units.bu`. A segment is an identifier, so it can hold
// neither a separator nor a `..`, and the join cannot leave the root it is
// appended to.
std::filesystem::path module_relative_file(const std::string& name) {
  std::filesystem::path rel;
  std::size_t begin = 0;
  for (;;) {
    const std::size_t dot = name.find('.', begin);
    if (dot == std::string::npos) {
      rel /= name.substr(begin) + ".bu";
      return rel;
    }
    rel /= name.substr(begin, dot - begin);
    begin = dot + 1;
  }
}

// The key two module files collide on: the file name, ASCII-folded, because a
// program's objects are named by file name and the host's file system is
// case-insensitive.
std::string file_name_key(const std::filesystem::path& file) {
  std::string key = file.filename().string();
  for (char& c : key)
    if (c >= 'A' && c <= 'Z') c = static_cast<char>(c - 'A' + 'a');
  return key;
}

// `importedAt` is the `import` declaration that asked for this module, used to
// position the diagnostics that have no node of their own to point at: a module
// that does not exist, one that fails to parse, and a cycle. The file naming it
// is the honest place for those, and because a location now carries its own
// `fileId`, a nested `import` correctly reports against the MODULE that wrote
// it rather than against the program at the root of the walk.
//
// `moduleByFileName` maps the file name key of every module loaded so far to
// its dotted name, for the DG-3-12-B refusal below.
void resolve_module(const std::string&               name,
                     ::bucle::sem::Context&           sem,
                     std::unordered_set<std::string>& inProgress,
                     std::unordered_set<std::string>& resolved,
                     std::unordered_map<std::string, std::string>& moduleByFileName,
                     const ::bucle::ast::BaseASTNode* importedAt) {
  const ::bucle::lex::SourceLocation importLoc =
      importedAt ? earliest_location(*importedAt) : ::bucle::lex::SourceLocation{};

  if (resolved.count(name)) return;
  if (inProgress.count(name)) {
    sem.errors.push_back({importLoc, 1, "circular dependency: " + name});
    return;
  }
  inProgress.insert(name);

  namespace fs = std::filesystem;
  const fs::path programFile(sem.sourceFilePath);

  // BUCHAR/3-12: the path is the name, so the lookup is a join and not a
  // search. The importing file's own directory wins, then each root the compile
  // engine supplied, in its order (BUCLE/MODPATH-1); a relative path present
  // under two of them is decided by that order, and nothing is left to be
  // ambiguous. A module root is joined directly. A languages base is a directory
  // of language folders, and where BUCHAR's library sits beneath one is BUCHAR's
  // knowledge, so it is completed here. A directory reached twice is tried once.
  // The `std::error_code` overload keeps a root that does not exist an ordinary
  // `module not found` rather than a thrown `filesystem_error`.
  std::vector<fs::path> roots{programFile.parent_path()};
  for (const auto& searchRoot : sem.moduleSearchRoots) {
    fs::path dir(searchRoot.path);
    if (searchRoot.kind == ::bucle::sem::ModuleSearchRootKind::LanguagesBase)
      dir = dir / "buchar" / "stdlib";
    bool seen = false;
    for (const fs::path& root : roots) seen = seen || root == dir;
    if (!seen) roots.push_back(std::move(dir));
  }

  const fs::path rel = module_relative_file(name);
  fs::path file;
  for (const fs::path& root : roots) {
    std::error_code ec;
    const fs::path candidate = root / rel;
    if (fs::is_regular_file(candidate, ec) && !ec) {
      file = candidate;
      break;
    }
  }

  if (file.empty()) {
    // Naming every directory tried is what tells a misspelled module from a
    // root that was never on the list.
    std::string searched;
    for (const fs::path& root : roots) {
      if (!searched.empty()) searched += ", ";
      searched += root.empty() ? std::string(".") : root.string();
    }
    sem.errors.push_back({importLoc, 1,
        "module not found: " + name + " (searched: " + searched + ")", "B0079"});
    inProgress.erase(name);
    resolved.insert(name);
    return;
  }

  // DG-3-12-B: the modules of one program need distinct file names. A program
  // builds one object per file, named by the file name alone, so `a.x` and `b.x`
  // - distinct modules once a name is a path - would build the same `x.obj`,
  // and so would a module sharing the program's own file name. Refused here,
  // where both spellings are known, rather than left to a link failure that
  // names neither import. A module imported twice never reaches this check:
  // `resolved` returns it above.
  const std::string fileKey = file_name_key(file);
  if (fileKey == file_name_key(programFile)) {
    sem.errors.push_back({importLoc, 1,
        "module '" + name + "' has the same file name as the program ('" +
        file.filename().string() + "'); a program and its modules must have "
        "distinct file names"});
    inProgress.erase(name);
    resolved.insert(name);
    return;
  }
  const auto clash = moduleByFileName.find(fileKey);
  if (clash != moduleByFileName.end()) {
    sem.errors.push_back({importLoc, 1,
        "module '" + name + "' has the same file name as module '" +
        clash->second + "' ('" + file.filename().string() + "'); the modules "
        "of one program must have distinct file names", "B0081"});
    inProgress.erase(name);
    resolved.insert(name);
    return;
  }
  moduleByFileName.emplace(fileKey, name);

  auto provider = ::bucle::lang::ProviderRegistry::instance().make("buchar");
  if (!provider) {
    sem.errors.push_back({importLoc, 1,
                          "buchar provider unavailable while resolving module: " + name});
    inProgress.erase(name);
    return;
  }

  const auto& spec = provider->lexer_spec();
  std::unique_ptr<::bucle::ast::BaseASTNode> moduleRoot;
  if (!provider->parse_file_with_spec(file.string(), moduleRoot, spec) || !moduleRoot) {
    sem.errors.push_back({importLoc, 1, "failed to parse module: " + name});
    inProgress.erase(name);
    resolved.insert(name);
    return;
  }

  const auto* declHead = get_child(*moduleRoot, "DECLS");

  // Positioned: these nodes come from `file` and carry its fileId, which the
  // printer resolves - so each diagnostic lands in the module's own text.
  if (!validate_module_structure(name, declHead, sem)) {
    inProgress.erase(name);
    resolved.insert(name);
    return;
  }

  // Recurse into transitive imports first (DFS order, mirrors PASCALLI).
  std::vector<const ::bucle::ast::BaseASTNode*> subImports;
  collect_uses_decls(declHead, subImports);
  for (const auto* sub : subImports)
    resolve_module(module_path_text(*sub), sem, inProgress, resolved,
                   moduleByFileName, sub);

  // BUCHAR/3-28: the module's symbolic stage runs before its exports are read.
  // A top-level group binding `expr {a(x), b(x)} = recipe(...)` exists as N
  // ordinary `expr` declarations only once this stage has expanded it, and those
  // are what `extract_decls_from_seq` exports. Its own imports are already
  // retained (the DFS above), which is all it reads beyond this module's text.
  ::bucle::langs::buchar::symbolic::SymbolicEliminatePass::runOnRetainedModule(
      *moduleRoot, sem);
  declHead = get_child(*moduleRoot, "DECLS");

  ::bucle::sem::Scope* us = sem.createScope(::bucle::sem::ScopeKind::Unit, nullptr);
  extract_decls_from_seq(declHead, us, sem, name);
  sem.unitScopes.push_back(us);

  sem.unitFilePaths.push_back(file.string());
  sem.unitInitNames.push_back(name);
  sem.unitFinalNames.insert(sem.unitFinalNames.begin(), name);

  // BUCHAR/3-6 Stage A: populate the three maps for this module's nodes, before
  // the AST is handed over and while it is still non-const. After
  // `extract_decls_from_seq`, so the module's exports already carry their types.
  analyse_retained_module(*moduleRoot, sem);

  // 5-11b/DG-5-T: retain this module's AST for the Context lifetime so injected
  // symbols' declNode (and later `derive` bodies) stay valid. `declHead` and the
  // item pointers reference heap nodes that survive the ownership move.
  sem.retainedModuleAsts.push_back(std::move(moduleRoot));

  inProgress.erase(name);
  resolved.insert(name);
}

} // namespace

bool ModuleResolutionPass::run(::bucle::ast::BaseASTNode& root,
                                ::bucle::passes::ASTPassContext& ctx) {
  if (!ctx.sem) return true;
  auto& sem = *ctx.sem;

  const auto* declHead = get_child(root, "DECLS");
  if (!declHead) return true;

  // A `module Name;` file compiled directly is validated here. `resolve_module`
  // runs validate_module_structure only on modules it loads on behalf of an
  // importer, so the root file's own module shape was previously never checked
  // — the same file was diagnosed when imported and accepted when compiled
  // directly. That mattered because lowering diverts a module-first program to
  // lower_module_program, which deliberately emits no `main`: a bare top-level
  // statement then reached the BIR builder with no insertion block at all.
  //
  // The declared name is passed as the module name so the name-match check
  // stays vacuous: direct compilation has no importer whose spelling the file
  // must match. Errors are recorded and the walk continues — the pipeline fails
  // on a non-empty sem.errors, and resolving this file's imports yields further
  // useful diagnostics in the same compile.
  if (const auto* firstItem = get_child(*declHead, "ITEM")) {
    if (node_is(*firstItem, "ModuleDeclarationASTNode")) {
      validate_module_structure(module_path_text(*firstItem), declHead, sem);
    }
  }

  std::vector<const ::bucle::ast::BaseASTNode*> imports;
  collect_uses_decls(declHead, imports);
  if (imports.empty()) return true;

  std::unordered_set<std::string> inProgress;
  std::unordered_set<std::string> resolved;
  std::unordered_map<std::string, std::string> moduleByFileName;
  for (const auto* importDecl : imports)
    resolve_module(module_path_text(*importDecl), sem, inProgress, resolved,
                   moduleByFileName, importDecl);

  return true;
}

void ModuleResolutionPass::registerFactory() {
  ::bucle::passes::registerAstPassFactory(
      "BucharModuleResolutionAST",
      []() { return std::make_unique<ModuleResolutionPass>(); });
}

} // namespace bucle::langs::buchar::sem
