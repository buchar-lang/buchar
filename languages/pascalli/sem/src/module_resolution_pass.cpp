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
#include <bucle/compiler/sem/value.hpp>
#include <bucle/compiler/sem/names.hpp>
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>
#include <bucle/compiler/frontend/lang/provider_registry.hpp>

#include <cstdint>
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

// 5-11b Stage 2 (PASCALLI mirror): resolve a named type (record / alias) to its
// materialised Type* via the injected TypeName symbols — the current unit (`us`)
// then every already-resolved unit scope (uses resolve DFS-first). Reuses the
// injected symbols as the interning cache, as in BUCHAR.
static const ::bucle::sem::Type*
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

// Reads a compile-time integer *literal* bound (NumberASTNode.value). The imported
// unit is not sem-analysed, so only a bare numeric literal is resolvable here;
// a named-constant bound falls through to nullptr → the shape stays diagnosed.
static bool read_int_literal(const ::bucle::ast::BaseASTNode* n, long long& out) {
  if (!n) return false;
  double v = 0.0;
  if (!n->getField("value", v)) return false;
  out = static_cast<long long>(v);
  return true;
}

// Cross-unit `const name = <literal>`: the imported unit is not sem-analysed, so the
// value that the normal set_const_literal/propagate_const_value rules would record is
// missing — an importer's read finds no constValue and lowers to 0 (int/bool/real) or
// `write_cstr(i64 0)` (string). Materialise the value here from the const's VALUE
// literal, inject the const with its scalar type, and record constValue keyed on the
// const-item decl node (impl_load_symbol_value's Constant arm falls back to
// constValue[sym->declNode]). Returns false for a non-literal initializer (const
// expression / named-constant fold) → caller keeps the prior bare injection.
static bool materialize_const_value(const ::bucle::ast::BaseASTNode* ci,
                                    ::bucle::sem::Scope* us,
                                    ::bucle::sem::Context& sem,
                                    const std::string& name) {
  const auto* value = get_child(*ci, "VALUE");
  if (!value) return false;
  ::bucle::sem::ConstValue cv;
  const ::bucle::sem::Type* ty = nullptr;
  if (node_is(*value, "StringASTNode")) {
    std::string text;
    value->getFieldStr("text", text);
    cv.kind = ::bucle::sem::ConstValue::Kind::String;
    cv.stringValue = text;
    ty = ::bucle::sem::helpers::ensureBuiltinType(sem, "string");
  } else if (node_is(*value, "BooleanASTNode")) {
    bool b = false;
    value->getField("value", b);
    cv.kind = ::bucle::sem::ConstValue::Kind::Bool;
    cv.boolValue = b;
    ty = ::bucle::sem::helpers::ensureBuiltinType(sem, "boolean");
  } else if (node_is(*value, "NumberASTNode")) {
    double v = 0.0;
    value->getField("value", v);
    std::string text;
    value->getFieldStr("text", text);
    const bool isReal =
        text.find('.') != std::string::npos ||
        text.find('e') != std::string::npos || text.find('E') != std::string::npos;
    if (isReal) {
      cv.kind = ::bucle::sem::ConstValue::Kind::Real;
      cv.realValue = v;
      ty = ::bucle::sem::helpers::ensureBuiltinType(sem, "real");
    } else {
      cv.kind = ::bucle::sem::ConstValue::Kind::Int;
      cv.intValue = static_cast<long long>(v);
      ty = ::bucle::sem::helpers::ensureBuiltinType(sem, "integer");
    }
  } else {
    return false;
  }
  inject_symbol(us, sem, name, ::bucle::sem::SymbolKind::Constant, ci, ty);
  sem.constValue[ci] = cv;
  return true;
}

// 5-11c G5: forward declaration — build a Procedure/Function Type* from a
// PARAMETERS block (+ return-type node for functions). Shared by a routine
// declaration (materialize_routine_signature) and a procedural TYPE SPEC
// (ProcedureTypeSpec/FunctionTypeSpec arms of materialize_type_spec below);
// defined after param_mode_from_str. Mutually recursive with materialize_type_spec
// (a routine param/return may itself be procedural), hence the forward decl.
static const ::bucle::sem::Type*
build_routine_type_from(const ::bucle::ast::BaseASTNode* paramsBlock,
                        const ::bucle::ast::BaseASTNode* retNode,
                        ::bucle::sem::Context& sem, ::bucle::sem::Scope* us,
                        bool isFunction);

// 5-11b Stage 2 / 5-11c G4a (PASCALLI mirror): recursively materialise a PASCALLI
// type-spec AST node into an equivalent Type* in the importing Context. A named
// type (TypeSpecificationItem.tname) resolves to a builtin scalar or, failing
// that, to a record/alias via lookup_named_type. G4a adds array / set / enum /
// subrange (mirroring the in-file impl_sem_resolve_*_type_spec ops). Returns
// nullptr for shapes not yet supported cross-unit (non-literal bounds, unknown
// names), so the caller keeps the 5-11a diagnostic for those.
static const ::bucle::sem::Type*
materialize_type_spec(const ::bucle::ast::BaseASTNode* typeNode,
                      ::bucle::sem::Context& sem, ::bucle::sem::Scope* us) {
  if (!typeNode) return nullptr;

  if (node_is(*typeNode, "TypeSpecificationItemASTNode")) {
    const ::bucle::sem::Type* t = resolve_external_type(sem, typeNode);
    if (t && t->kind != ::bucle::sem::TypeKind::Error) return t;
    std::string tname;
    typeNode->getFieldStr("tname", tname);
    return lookup_named_type(sem, us, tname);
  }

  if (node_is(*typeNode, "PointerTypeASTNode")) {
    const auto* e = materialize_type_spec(get_child(*typeNode, "ELEMENT_TYPE"), sem, us);
    return e ? ::bucle::sem::helpers::createPointerType(sem, e) : nullptr;
  }

  // 5-11c G4a: `array[lo..hi] of T` — inclusive integer bounds + element type
  // (mirrors impl_sem_resolve_array_type_spec → helpers::createArrayType).
  if (node_is(*typeNode, "ArrayTypeSpecificationASTNode")) {
    long long low = 0, high = 0;
    if (!read_int_literal(get_child(*typeNode, "LOW"), low) ||
        !read_int_literal(get_child(*typeNode, "HIGH"), high)) return nullptr;
    const auto* e = materialize_type_spec(get_child(*typeNode, "ELEMENT_TYPE"), sem, us);
    return e ? ::bucle::sem::helpers::createArrayType(sem, e, low, high) : nullptr;
  }

  // 5-11c G4a: `lo..hi` subrange over an integer base (mirrors
  // impl_sem_resolve_subrange_type_spec → helpers::createSubrangeType).
  if (node_is(*typeNode, "SubrangeTypeASTNode")) {
    long long low = 0, high = 0;
    if (!read_int_literal(get_child(*typeNode, "LOW"), low) ||
        !read_int_literal(get_child(*typeNode, "HIGH"), high)) return nullptr;
    const auto* base = ::bucle::sem::helpers::ensureBuiltinType(sem, "integer");
    return ::bucle::sem::helpers::createSubrangeType(sem, base, low, high);
  }

  // 5-11c G4b: `(A, B, C)` enumeration — create the enum Type* AND inject each value
  // name as a cross-unit ordinal Constant (declaredType = the enum, constValue = the
  // ordinal, keyed on the value's decl node). Mirrors the in-file pair
  // impl_sem_declare_enum_values + impl_sem_resolve_enum_type_spec. VALUES is an
  // ITEM/NEXT sequence of EnumValueASTNode, each carrying an IDENT. The value decl
  // nodes stay alive via retainedModuleAsts, and the core lowerExprCallback resolves a
  // use through `symbol->declNode → constValue[declNode]` (its enum fallback), so an
  // importer's `c := Green` and set literals `[Red, Blue]` lower to the right ordinals
  // in both pipelines — no lowering change is needed.
  if (node_is(*typeNode, "EnumTypeASTNode")) {
    std::vector<std::string> valueNames;
    std::vector<const ::bucle::ast::BaseASTNode*> valueIdents;
    for (const auto* vseq = get_child(*typeNode, "VALUES"); vseq;
         vseq = get_child(*vseq, "NEXT")) {
      const auto* ev = get_child(*vseq, "ITEM");
      if (!ev) continue;
      const auto* ident = get_child(*ev, "IDENT");
      const std::string vn = get_ident_text(ident);
      if (vn.empty()) continue;
      valueNames.push_back(vn);
      valueIdents.push_back(ident);
    }
    const ::bucle::sem::Type* enumTy =
        ::bucle::sem::helpers::createEnumType(sem, "enum", valueNames);
    for (std::size_t i = 0; i < valueNames.size(); ++i) {
      inject_symbol(us, sem, valueNames[i], ::bucle::sem::SymbolKind::Constant,
                    valueIdents[i], enumTy);
      ::bucle::sem::ConstValue cv;
      cv.kind = ::bucle::sem::ConstValue::Kind::Int;
      cv.intValue = static_cast<long long>(i);
      sem.constValue[valueIdents[i]] = cv;
    }
    return enumTy;
  }

  // 5-11c G4b: `set of T` — materialise the element type and intern the set type over
  // its ordinal bounds (mirrors impl_sem_resolve_set_type_spec → helpers::ensureSetType).
  if (node_is(*typeNode, "SetTypeSpecASTNode")) {
    const auto* elemTy =
        materialize_type_spec(get_child(*typeNode, "ELEMENT_TYPE"), sem, us);
    if (!elemTy) return nullptr;
    long long low = 0, high = 255;
    switch (elemTy->kind) {
      case ::bucle::sem::TypeKind::Char:     low = 0; high = 255; break;
      case ::bucle::sem::TypeKind::Boolean:  low = 0; high = 1;   break;
      case ::bucle::sem::TypeKind::Byte:     low = 0; high = 255; break;
      case ::bucle::sem::TypeKind::Enum:
        low = 0;
        high = static_cast<long long>(elemTy->enumValues.size()) - 1;
        break;
      case ::bucle::sem::TypeKind::Subrange:
        low = elemTy->subrangeLow; high = elemTy->subrangeHigh;
        break;
      default:                               low = 0; high = 255; break;
    }
    return ::bucle::sem::helpers::ensureSetType(sem, elemTy, low, high);
  }

  if (node_is(*typeNode, "FixedStringTypeASTNode")) {
    const auto* capacityNode = get_child(*typeNode, "CAPACITY");
    std::int64_t capacity = 0;
    if (!::bucle::sem::helpers::evaluateIntegerConstant(
            capacityNode, sem, capacity))
      return nullptr;
    return ::bucle::sem::helpers::ensureFixedStringType(sem, capacity);
  }

  // 5-11c G5: procedural type spec — `procedure(...)` / `function(...): T`. Build a
  // Procedure/Function Type* (a function pointer) so a fn-ptr-typed cross-unit `var`
  // and an imported higher-order routine's function-typed parameter materialise.
  // Mirrors the in-file build_routine_type op (PARAMETERS = ParamDeclarationBlock;
  // the function form adds RETURN_TYPE — note the underscore, vs a decl's RETURNTYPE).
  if (node_is(*typeNode, "ProcedureTypeSpecASTNode"))
    return build_routine_type_from(get_child(*typeNode, "PARAMETERS"),
                                   nullptr, sem, us, /*isFunction=*/false);
  if (node_is(*typeNode, "FunctionTypeSpecASTNode"))
    return build_routine_type_from(get_child(*typeNode, "PARAMETERS"),
                                   get_child(*typeNode, "RETURN_TYPE"), sem, us,
                                   /*isFunction=*/true);

  if (node_is(*typeNode, "RecordTypeSpecificationASTNode")) {
    // Anonymous inline record: build a Record Type* from its fields.
    ::bucle::sem::Type* recTy =
        sem.createType(::bucle::sem::TypeKind::Record, "record");
    for (const auto* fseq = get_child(*typeNode, "FIELDS"); fseq;
         fseq = get_child(*fseq, "NEXT")) {
      const auto* f = get_child(*fseq, "ITEM");
      if (!f) continue;
      const std::string fname = get_ident_text(get_child(*f, "IDENT"));
      if (fname.empty()) continue;
      const auto* fty = materialize_type_spec(get_child(*f, "TYPE"), sem, us);
      recTy->fieldNames.push_back(fname);
      recTy->fieldTypes.push_back(
          fty ? fty : ::bucle::sem::helpers::ensureBuiltinType(sem, "error"));
    }
    return recTy;
  }

  // Any shape without an arm above (e.g. a non-literal bound, an unknown named type)
  // stays unmaterialised → the caller keeps the 5-11a diagnostic. Array / Subrange
  // (G4a) and Enum / Set (G4b) are handled above; the imported-function-signature gap
  // is closed by G4c (materialize_routine_signature below).
  return nullptr;
}

// 5-11b Stage 2 (PASCALLI mirror): materialise one `type Name = <spec>` interface
// declaration (TypeAliasDeclarationItem) into a Type* and inject it as a TypeName
// symbol. Two-phase (DG-5-P) for records: register the empty Record shell BEFORE
// filling fields so a self-referential field resolves to the shell.
static const ::bucle::sem::Type*
materialize_named_type(const ::bucle::ast::BaseASTNode* aliasItem,
                       ::bucle::sem::Scope* us, ::bucle::sem::Context& sem) {
  if (!aliasItem) return nullptr;
  const std::string name = get_ident_text(get_child(*aliasItem, "IDENT"));
  if (name.empty()) return nullptr;
  if (const auto* existing = lookup_named_type(sem, us, name)) return existing;

  const auto* body = get_child(*aliasItem, "TYPE");
  if (body && node_is(*body, "RecordTypeSpecificationASTNode")) {
    ::bucle::sem::Type* recTy =
        sem.createType(::bucle::sem::TypeKind::Record, name);
    inject_symbol(us, sem, name, ::bucle::sem::SymbolKind::TypeName,
                  aliasItem, recTy);   // register shell first (two-phase)
    for (const auto* fseq = get_child(*body, "FIELDS"); fseq;
         fseq = get_child(*fseq, "NEXT")) {
      const auto* f = get_child(*fseq, "ITEM");
      if (!f) continue;
      const std::string fname = get_ident_text(get_child(*f, "IDENT"));
      if (fname.empty()) continue;
      const auto* fty = materialize_type_spec(get_child(*f, "TYPE"), sem, us);
      recTy->fieldNames.push_back(fname);
      recTy->fieldTypes.push_back(
          fty ? fty : ::bucle::sem::helpers::ensureBuiltinType(sem, "error"));
    }
    return recTy;
  }

  const auto* aliasTy = materialize_type_spec(body, sem, us);
  if (aliasTy)
    inject_symbol(us, sem, name, ::bucle::sem::SymbolKind::TypeName,
                  aliasItem, aliasTy);
  return aliasTy;
}

// Pascal parameter modes: `var` (by-ref), `const`, `out`, else value. Mirrors the
// core static parse_param_mode in sem_ops.cpp (not exported), so the imported
// signature's modes match what the in-file resolver records.
static ::bucle::sem::ParamMode param_mode_from_str(const std::string& s) {
  if (s == "var")   return ::bucle::sem::ParamMode::Reference;
  if (s == "const") return ::bucle::sem::ParamMode::Const;
  if (s == "out")   return ::bucle::sem::ParamMode::Out;
  return ::bucle::sem::ParamMode::Value;
}

// 5-11c G4c (PASCALLI mirror of BUCHAR Stage 3 / DG-5-Q → Q-A): materialise an
// imported procedure/function's full signature into an equivalent routine Type*
// in the importing Context — for a function, params[0] = return type;
// params[1..n] = one materialised parameter type per formal identifier, with a
// parallel ParamMode. Mirrors the in-file core impl_sem_build_routine_type.
// Injecting the real Function type — rather than the bare return type, as G4a did
// — lets the shared core impl_sem_set_type_from_callee_return_type (which requires
// kind==Function) derive a call's return type, so an imported function behaves
// identically to an in-file one: a scalar `x := GetVal` no longer resolves to 0.
// Returns nullptr if the return type or any parameter type is a composite not yet
// materialisable cross-unit; the caller then keeps the 5-11a diagnostic.
static const ::bucle::sem::Type*
build_routine_type_from(const ::bucle::ast::BaseASTNode* paramsBlock,
                        const ::bucle::ast::BaseASTNode* retNode,
                        ::bucle::sem::Context& sem, ::bucle::sem::Scope* us,
                        bool isFunction) {
  std::vector<const ::bucle::sem::Type*> paramTypes;
  std::vector<::bucle::sem::ParamMode>   paramModes;

  // A function contributes params[0] = return type; a procedure has none.
  if (isFunction) {
    const ::bucle::sem::Type* retTy = materialize_type_spec(retNode, sem, us);
    if (!retTy) return nullptr;   // return type not yet materialisable
    paramTypes.push_back(retTy);
  }

  // PARAMETERS -> ParamDeclarationBlock -> PARAMETERS (ITEM/NEXT sequence of
  // ParamDeclarationItem); each item groups IDENTIFIERS sharing one TYPE + mode.
  const auto* itemsHead =
      paramsBlock ? get_child(*paramsBlock, "PARAMETERS") : nullptr;
  for (const auto* pc = itemsHead; pc; pc = get_child(*pc, "NEXT")) {
    const auto* item = get_child(*pc, "ITEM");
    if (!item) continue;
    const auto* pTy = materialize_type_spec(get_child(*item, "TYPE"), sem, us);
    if (!pTy) return nullptr;     // composite parameter not yet materialisable
    std::string modeStr;
    item->getFieldStr("mode", modeStr);
    const ::bucle::sem::ParamMode pm = param_mode_from_str(modeStr);
    for (const auto* ic = get_child(*item, "IDENTIFIERS"); ic;
         ic = get_child(*ic, "NEXT")) {
      if (!get_child(*ic, "ITEM")) continue;
      paramTypes.push_back(pTy);
      paramModes.push_back(pm);
    }
  }

  const ::bucle::sem::TypeKind kind =
      isFunction ? ::bucle::sem::TypeKind::Function
                 : ::bucle::sem::TypeKind::Procedure;
  return ::bucle::sem::helpers::ensureRoutineType(sem, kind, paramTypes, paramModes);
}

static const ::bucle::sem::Type*
materialize_routine_signature(const ::bucle::ast::BaseASTNode* routineNode,
                              ::bucle::sem::Context& sem, ::bucle::sem::Scope* us,
                              bool isFunction) {
  if (!routineNode) return nullptr;
  return build_routine_type_from(get_child(*routineNode, "PARAMETERS"),
                                 get_child(*routineNode, "RETURNTYPE"),
                                 sem, us, isFunction);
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

// 5-11c G4d/L9c: whether a materialised unit-var type can back a cross-unit BIR
// global under the generic impl_lower_unit storage. PASCALLI value kinds get a
// zero-initialised value global with no ARC lifecycle. An ARC-owning kind
// (`String`) gets an `i8*`/null-init global plus a single `arc_release` in the
// unit's `<unit>_final` (the cross-unit ARC lifecycle — the PASCALLI analogue of
// BUCHAR's 5-1b ARC module globals; the generic impl_lower_unit emits it).
// Mirrors BUCHAR's is_global_storable (its lower_ops.cpp).
static bool is_unit_var_storable(const ::bucle::sem::Type* t) {
  using K = ::bucle::sem::TypeKind;
  if (!t) return false;
  switch (t->kind) {
    case K::Integer: case K::Real: case K::Boolean: case K::Char:
    case K::Byte: case K::Shortint: case K::Word: case K::Longword:
    case K::Enum: case K::Subrange:
    case K::Record: case K::Array: case K::StaticArray:
    case K::Set: case K::Pointer:
    // 5-11c G5: a procedural/functional type lowers to a function pointer, so a
    // fn-ptr-typed unit `var` is a pointer-sized global (zero/null-init, then
    // assigned a `fn_addr`) — storable like any other pointer.
    case K::Function: case K::Procedure:
    // ARC-owning unit vars: a `String` is an `i8*` ARC heap pointer. It backs a
    // null-init global and is released once at `<unit>_final` (generic core path).
    case K::String: case K::FixedString:
      return true;
    default:
      return false;  // Error and not-yet-supported kinds
  }
}

// True for a materialised unit-var type whose cross-unit global owns an ARC
// heap reference and therefore needs a single `arc_release` at `<unit>_final`.
// Today only PASCALLI `String`; structurally the same single-pointer release
// applies to any future top-level ARC-pointer kind (list / set / dynarray).
static bool is_unit_var_arc_owning(const ::bucle::sem::Type* t) {
  using K = ::bucle::sem::TypeKind;
  if (!t) return false;
  switch (t->kind) {
    case K::String: case K::List: case K::HashSet: case K::DynArray:
      return true;
    default:
      return false;
  }
}

static void extract_decls_from_seq(const ::bucle::ast::BaseASTNode* declHead,
                                    ::bucle::sem::Scope* us,
                                    ::bucle::sem::Context& sem,
                                    const std::string& unitName) {
  // 5-11b Stage 2 (PASCALLI mirror): pre-materialise this unit's interface
  // `type` declarations (records / aliases, in declaration order) and inject
  // them as TypeName symbols, so function-return types and cross-unit importers
  // can resolve references to these named types.
  for (const auto* cur = declHead; cur; cur = get_child(*cur, "NEXT")) {
    const auto* item = get_child(*cur, "ITEM");
    if (item && node_is(*item, "TypeAliasDeclarationBlockASTNode")) {
      for (const auto* tc = get_child(*item, "ALIASES"); tc; tc = get_child(*tc, "NEXT")) {
        const auto* ti = get_child(*tc, "ITEM");
        if (ti && node_is(*ti, "TypeAliasDeclarationItemASTNode"))
          materialize_named_type(ti, us, sem);
      }
    }
  }

  for (const auto* cur = declHead; cur; ) {
    const auto* item = get_child(*cur, "ITEM");
    const auto* next = get_child(*cur, "NEXT");

    if (item) {
      if (node_is(*item, "ProcedureDeclarationASTNode")) {
        const std::string name = get_ident_text(get_child(*item, "IDENT"));
        if (!name.empty()) {
          // 5-11c G4c: inject the full Procedure signature (params + modes), as
          // the in-file resolver does. A composite parameter that cannot yet be
          // materialised leaves the signature null → inject untyped (the prior
          // behaviour), so no procedure regresses.
          const ::bucle::sem::Type* sig =
              materialize_routine_signature(item, sem, us, /*isFunction=*/false);
          inject_symbol(us, sem, name, ::bucle::sem::SymbolKind::Procedure, item, sig);
        }

      } else if (node_is(*item, "FunctionDeclarationASTNode")) {
        const std::string name = get_ident_text(get_child(*item, "IDENT"));
        const auto* retType = get_child(*item, "RETURNTYPE");
        if (!name.empty()) {
          // 5-11c G4c: inject the full TypeKind::Function signature (return +
          // params), so the shared core return-from-callee typing resolves an
          // imported function call exactly like an in-file one. A composite return
          // or parameter that cannot yet be materialised falls back to the 5-11a
          // diagnostic (composite return) or the scalar-return path.
          if (const ::bucle::sem::Type* sig =
                  materialize_routine_signature(item, sem, us, /*isFunction=*/true))
            inject_symbol(us, sem, name, ::bucle::sem::SymbolKind::Function, item, sig);
          else if (is_composite_type_spec(retType, sem))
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
            // 5-11c G4d/L9c: materialise the var's type (scalar or any composite
            // G4a/b/c can build) so a unit-level `var` of that type gets real
            // cross-unit storage via the generic impl_lower_unit global. A type
            // that still cannot materialise keeps the 5-11a diagnostic rather than
            // producing a broken/null global.
            const ::bucle::sem::Type* varTy = materialize_type_spec(typeNode, sem, us);
            const bool storable = is_unit_var_storable(varTy);
            // ARC-owning unit-var storage (String): the global holds one owning
            // heap reference that must be released once at `<unit>_final`. Widen
            // unitFinalSet so an importer calls this unit's `_final` even when the
            // source declares no explicit `finalization` section — mirrors BUCHAR's
            // validate_module_structure widening for ARC module globals (5-1b).
            if (storable && is_unit_var_arc_owning(varTy))
              sem.unitFinalSet.insert(unitName);
            for (const auto* ic = get_child(*vi, "IDENTIFIERS"); ic; ) {
              const auto* ii   = get_child(*ic, "ITEM");
              const auto* inxt = get_child(*ic, "NEXT");
              if (ii) {
                const std::string name = get_ident_text(ii);
                if (!name.empty()) {
                  if (varTy && storable)
                    inject_symbol(us, sem, name, ::bucle::sem::SymbolKind::Variable, vi, varTy);
                  else
                    diagnose_nonscalar_export(sem, unitName, "value", name);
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
            if (!name.empty()) {
              // Materialise a literal const's value + scalar type so it crosses the
              // `uses` boundary; a non-literal initializer keeps the bare injection.
              if (!materialize_const_value(ci, us, sem, name))
                inject_symbol(us, sem, name, ::bucle::sem::SymbolKind::Constant, ci);
            }
          }
          cc = cnxt;
        }

      }
      // TypeAliasDeclarationBlockASTNode is materialised in the Stage-2 pre-pass
      // above (records/aliases → TypeName symbols with a real declaredType), so
      // it is intentionally not re-handled here.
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

  // PASCALLI is case-insensitive. `sem.identifiersCaseSensitive` is populated as
  // post-pass metadata, so at this bridge-pass point it may still hold the `true`
  // default — which would make inject_symbol key imported symbols case-preserved
  // while resolve-time lookups canonicalise with the (false) package policy,
  // so every uppercase cross-unit import (function / var / type) would silently
  // fail to resolve. Pin the correct policy before injecting any symbol.
  sem.identifiersCaseSensitive = false;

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
