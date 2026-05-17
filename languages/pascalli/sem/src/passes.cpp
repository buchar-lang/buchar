// =============================================
// File: languages\pascalli\sem\src\passes.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/sem/package.hpp>
#include <bucle/langs/pascalli/sem/passes.hpp>

#include <bucle/compiler/sem/ops/sem_ops.hpp>
#include <bucle/compiler/sem/passes/ast_pass.hpp>
#include <bucle/compiler/sem/passes/registry.hpp>
#include <bucle/compiler/sem/helpers.hpp>
#include <bucle/compiler/sem/names.hpp>
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>

#include <cmath>
#include <memory>
#include <string>
#include <unordered_set>
#include <vector>

namespace bucle::langs::pascalli::sem {
namespace {

// ---- Dispatch-level helpers — used by match conditions and walk functions.
// Step body helpers (cfield, seq_items, extract_ident, etc.) have moved to sem_ops.cpp.

static bool nmatch(const ::bucle::ast::BaseASTNode& n, const char* expected) {
  std::string typeName;
  ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(n.nodeTypeId(), typeName);
  if (typeName == expected) return true;
  const std::string needle = std::string("::") + expected;
  return typeName.size() >= needle.size() &&
         typeName.compare(typeName.size() - needle.size(),
                          needle.size(), needle) == 0;
}

static const ::bucle::sem::Scope* own_scope(
    const ::bucle::sem::Context& sem,
    const ::bucle::ast::BaseASTNode* n) {
  if (!n) return nullptr;
  auto it = sem.owningScope.find(n);
  return it != sem.owningScope.end() ? it->second : nullptr;
}

static bool ident_role_eq(
    const ::bucle::ast::BaseASTNode& n, const char* role) {
  std::string r;
  n.getField("role", r);
  return r == role;
}

// If a declaration item's TYPE child is a SetTypeSpecASTNode that has not yet
// been resolved (e.g. because the resolve_types walk doesn't visit it before
// propagate_child_type_to_declaration reads its resolved type), ensure it is
// resolved now.  Detection is by field-presence rather than nmatch so it works
// even when the factory lookup is unavailable for freshly-added node types.
static void impl_resolve_set_type_if_needed(
    const ::bucle::ast::BaseASTNode& declNode,
    ::bucle::sem::Context& sem) {
  const ::bucle::ast::BaseASTNode* typeChild = nullptr;
  declNode.getField("TYPE", typeChild);
  if (!typeChild) return;
  // Already resolved?
  if (sem.resolvedType.count(typeChild)) return;
  // Detect SetTypeSpecASTNode: it has ELEMENT_TYPE but is not Array or Pointer spec.
  // (ArrayTypeSpec also has ELEMENT_TYPE, so we check the structural difference:
  //  ArrayTypeSpec also has LOW and HIGH whereas SetTypeSpec does not.)
  const ::bucle::ast::BaseASTNode* elemChild = nullptr;
  typeChild->getField("ELEMENT_TYPE", elemChild);
  if (!elemChild) return;
  const ::bucle::ast::BaseASTNode* lowChild = nullptr;
  typeChild->getField("LOW", lowChild);
  if (lowChild) return;  // has LOW → ArrayTypeSpec, not SetTypeSpec
  const ::bucle::ast::BaseASTNode* pointeeChild = nullptr;
  typeChild->getField("POINTEE_TYPE", pointeeChild);  // PointerTypeASTNode uses ELEMENT_TYPE too
  // PointerTypeASTNode field name is "element_type" but it has no LOW, so disambiguate:
  // check if ELEMENT_TYPE child is a type specification (has tname or further type children)
  // Simpler: check if resolvedType of elemChild is a Pointer kind — no, elemChild is unresolved.
  // Best heuristic: check if the elemChild has a "tname" scalar (TypeSpecificationItemASTNode)
  // or is a SubrangeTypeASTNode (has LOW). PointerTypeASTNode's elem would be another type spec.
  // The real discriminator: SetTypeSpecASTNode comes from 'set of <type_spec>',
  // and its elemChild is the element type which has already been resolved post-order.
  // If elemChild is already resolved and is a valid ordinal type, this is a SetTypeSpec.
  auto elemIt = sem.resolvedType.find(elemChild);
  const ::bucle::sem::Type* elemTy = (elemIt != sem.resolvedType.end()) ? elemIt->second : nullptr;
  if (!elemTy) {
    // Try to resolve elemChild if it's a SubrangeTypeASTNode (has LOW/HIGH children).
    const ::bucle::ast::BaseASTNode* subLow  = nullptr;
    const ::bucle::ast::BaseASTNode* subHigh = nullptr;
    elemChild->getField("LOW",  subLow);
    elemChild->getField("HIGH", subHigh);
    if (subLow && subHigh) {
      // Looks like a SubrangeTypeASTNode — resolve it now.
      double lo = 0.0, hi = 0.0;
      subLow->getField("value", lo);
      subHigh->getField("value", hi);
      const auto* baseIntTy = ::bucle::sem::helpers::ensureBuiltinType(sem, "integer");
      auto* subTy = ::bucle::sem::helpers::createSubrangeType(
          sem, baseIntTy,
          static_cast<long long>(lo), static_cast<long long>(hi));
      sem.resolvedType[elemChild] = subTy;
      elemTy = subTy;
    }
  }
  // Check for TypeSpecificationItemASTNode (named type like 'char') by tname field
  if (!elemTy) {
    std::string tname;
    if (elemChild->getFieldStr("tname", tname) && !tname.empty()) {
      elemTy = ::bucle::sem::helpers::ensureBuiltinType(sem, tname);
      sem.resolvedType[elemChild] = elemTy;
    }
  }
  if (!elemTy) elemTy = ::bucle::sem::helpers::ensureBuiltinType(sem, "error");
  // Only treat as SetTypeSpec if elemTy is an ordinal type
  using TK = ::bucle::sem::TypeKind;
  const bool isOrdinal = (elemTy->kind == TK::Char || elemTy->kind == TK::Boolean
      || elemTy->kind == TK::Byte || elemTy->kind == TK::Enum
      || elemTy->kind == TK::Subrange || elemTy->kind == TK::Integer
      || elemTy->kind == TK::Word || elemTy->kind == TK::Longword
      || elemTy->kind == TK::Shortint);
  // Also exclude Pointer type spec: PointerTypeASTNode's element_type is a type spec
  // that would typically NOT be an ordinal — but guard with nmatch just in case.
  if (!isOrdinal && !nmatch(*typeChild, "PointerTypeASTNode")) return;
  if (nmatch(*typeChild, "PointerTypeASTNode")) return;
  long long setLow = 0, setHigh = 255;
  switch (elemTy->kind) {
    case TK::Char:     setLow = 0; setHigh = 255; break;
    case TK::Boolean:  setLow = 0; setHigh = 1;   break;
    case TK::Byte:     setLow = 0; setHigh = 255;  break;
    case TK::Enum:     setLow = 0; setHigh = static_cast<long long>(elemTy->enumValues.size()) - 1; break;
    case TK::Subrange: setLow = elemTy->subrangeLow; setHigh = elemTy->subrangeHigh; break;
    default: setLow = 0; setHigh = 255; break;
  }
  auto* setTy = ::bucle::sem::helpers::ensureSetType(sem, elemTy, setLow, setHigh);
  sem.resolvedType[typeChild] = setTy;
  // Also propagate directly to the declared symbols so the type reaches lhsSym->declaredType
  // even when impl_sem_propagate_child_type_to_declaration can't read the TYPE child
  // (which can happen in dynamic mode if the field getter behaves unexpectedly).
  const ::bucle::ast::BaseASTNode* identsHead = nullptr;
  declNode.getField("IDENTIFIERS", identsHead);
  for (const ::bucle::ast::BaseASTNode* cur = identsHead; cur; ) {
    const ::bucle::ast::BaseASTNode* item = nullptr;
    const ::bucle::ast::BaseASTNode* next = nullptr;
    cur->getField("ITEM", item);
    cur->getField("NEXT", next);
    if (item) {
      auto symIt = sem.resolvedSymbol.find(item);
      if (symIt != sem.resolvedSymbol.end() && symIt->second) {
        const_cast<::bucle::sem::Symbol*>(symIt->second)->declaredType = setTy;
        sem.resolvedType[item] = setTy;
      }
    }
    cur = next;
  }
}

// First ITEM node from the head of a sequence (ITEM/NEXT linked list), or nullptr.
static const ::bucle::ast::BaseASTNode*
first_seq_item(const ::bucle::ast::BaseASTNode* head) {
  if (!head) return nullptr;
  const ::bucle::ast::BaseASTNode* item = nullptr;
  head->getField("ITEM", item);
  return item;
}

// Handle set-specific binary operators before the general typing table.
// Returns true (and sets resolvedType) when the operator is set-specific;
// false means fall through to the normal table lookup.
static bool try_set_operator_typing(const ::bucle::ast::BaseASTNode& node,
                                     ::bucle::sem::Context& sem) {
  std::string oper;
  node.getFieldStr("oper", oper);
  oper = ::bucle::sem::canonicalize_name(oper, false);

  const ::bucle::ast::BaseASTNode* lhsNode = nullptr;
  const ::bucle::ast::BaseASTNode* rhsNode = nullptr;
  node.getField("LHS", lhsNode);
  node.getField("RHS", rhsNode);

  const ::bucle::sem::Type* lhsTy = nullptr;
  const ::bucle::sem::Type* rhsTy = nullptr;
  if (lhsNode) { auto it = sem.resolvedType.find(lhsNode); if (it != sem.resolvedType.end()) lhsTy = it->second; }
  if (rhsNode) { auto it = sem.resolvedType.find(rhsNode); if (it != sem.resolvedType.end()) rhsTy = it->second; }

  if (oper == "in") {
    if (rhsTy && rhsTy->kind == ::bucle::sem::TypeKind::Set) {
      sem.resolvedType[&node] = ::bucle::sem::helpers::ensureBuiltinType(sem, "boolean");
      return true;
    }
    return false;
  }
  if ((oper == "+" || oper == "*" || oper == "-") &&
      lhsTy && lhsTy->kind == ::bucle::sem::TypeKind::Set &&
      rhsTy && rhsTy->kind == ::bucle::sem::TypeKind::Set) {
    sem.resolvedType[&node] = lhsTy;
    return true;
  }
  return false;
}

// True when a procedure or function declaration carries a "forward" implementation.
static bool decl_is_forward(const ::bucle::ast::BaseASTNode& node) {
  const ::bucle::ast::BaseASTNode* implNode = nullptr;
  if (!node.getField("IMPLEMENTATION", implNode) || !implNode) return false;
  const ::bucle::ast::BaseASTNode* item = nullptr;
  if (!implNode->getField("ITEM", item) || !item) return false;
  std::string text;
  item->getFieldStr("text", text);
  return text == "forward";
}

static void collect_children(
    const ::bucle::ast::BaseASTNode& n,
    std::vector<const ::bucle::ast::BaseASTNode*>& out) {
  for (const auto& fd : n.getFieldDescriptors()) {
    ::bucle::ast::FieldRole role = fd.role;
    if (role == ::bucle::ast::FieldRole::Auto && fd.getterAny)
      role = ::bucle::ast::FieldRole::Child;
    if (role != ::bucle::ast::FieldRole::Child || !fd.getterAny) continue;
    void* raw = nullptr;
    if (!fd.getterAny(const_cast<::bucle::ast::BaseASTNode*>(&n), raw) || !raw)
      continue;
    out.push_back(static_cast<const ::bucle::ast::BaseASTNode*>(raw));
  }
}

static bool pascalli_build_scopes_process(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  const auto& pkg = get_pascalli_semantic_package();
  ::bucle::sem::SemOpState _s{pkg, sem, &node, encl};
  (void)_s; (void)encl;
  // rule: program_global_scope
  if (nmatch(node, "ProgramDeclarationASTNode")) {
      ::bucle::sem::ops::impl_sem_create_scope(_s, ::bucle::sem::ScopeKind::Global, nullptr);
      ::bucle::sem::ops::impl_sem_set_owning_scope(_s);
      return true;
  }
  // rule: procedure_routine_scope
  if (nmatch(node, "ProcedureDeclarationASTNode")) {
      ::bucle::sem::ops::impl_sem_create_scope(_s, ::bucle::sem::ScopeKind::Routine, encl);
      ::bucle::sem::ops::impl_sem_set_owning_scope(_s);
      return true;
  }
  // rule: function_routine_scope
  if (nmatch(node, "FunctionDeclarationASTNode")) {
      ::bucle::sem::ops::impl_sem_create_scope(_s, ::bucle::sem::ScopeKind::Routine, encl);
      ::bucle::sem::ops::impl_sem_set_owning_scope(_s);
      return true;
  }
  // rule: compound_block_scope
  if (nmatch(node, "CompoundStatementASTNode")) {
      ::bucle::sem::ops::impl_sem_create_scope(_s, ::bucle::sem::ScopeKind::Block, encl);
      ::bucle::sem::ops::impl_sem_set_owning_scope(_s);
      return true;
  }
  return true;
}

static bool pascalli_build_scopes_walk(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  if (encl && sem.owningScope.find(&node) == sem.owningScope.end())
    sem.owningScope[&node] = encl;
  if (!pascalli_build_scopes_process(node, sem, encl)) return false;
  const ::bucle::sem::Scope* childScope = encl;
  auto _scit = sem.owningScope.find(&node);
  if (_scit != sem.owningScope.end()) childScope = _scit->second;
  std::vector<const ::bucle::ast::BaseASTNode*> _ch;
  collect_children(node, _ch);
  for (const auto* c : _ch)
    if (c && !pascalli_build_scopes_walk(*c, sem, childScope)) return false;
  return true;
}

static bool pascalli_collect_decls_process(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  const auto& pkg = get_pascalli_semantic_package();
  ::bucle::sem::SemOpState _s{pkg, sem, &node, encl};
  (void)_s; (void)encl;
  // rule: declare_procedure_symbol
  if (nmatch(node, "ProcedureDeclarationASTNode")) {
      ::bucle::sem::ops::impl_sem_declare_symbol(_s, "IDENT", ::bucle::sem::SymbolKind::Procedure, encl, true);
      if (decl_is_forward(node)) {
        const ::bucle::ast::BaseASTNode* identNode = nullptr;
        node.getField("IDENT", identNode);
        if (identNode) {
          auto symIt = sem.resolvedSymbol.find(identNode);
          if (symIt != sem.resolvedSymbol.end() && symIt->second)
            const_cast<::bucle::sem::Symbol*>(symIt->second)->isForward = true;
        }
      }
      return true;
  }
  // rule: declare_function_symbol
  if (nmatch(node, "FunctionDeclarationASTNode")) {
      ::bucle::sem::ops::impl_sem_declare_symbol(_s, "IDENT", ::bucle::sem::SymbolKind::Function, encl, true);
      if (decl_is_forward(node)) {
        const ::bucle::ast::BaseASTNode* identNode = nullptr;
        node.getField("IDENT", identNode);
        if (identNode) {
          auto symIt = sem.resolvedSymbol.find(identNode);
          if (symIt != sem.resolvedSymbol.end() && symIt->second)
            const_cast<::bucle::sem::Symbol*>(symIt->second)->isForward = true;
        }
      }
      return true;
  }
  // rule: declare_parameters
  if (nmatch(node, "ParamDeclarationItemASTNode")) {
      ::bucle::sem::ops::impl_sem_declare_symbols_from_sequence(_s, "IDENTIFIERS", ::bucle::sem::SymbolKind::Parameter, own_scope(sem, &node), true);
      return true;
  }
  // rule: declare_variables
  if (nmatch(node, "VarDeclarationItemASTNode")) {
      ::bucle::sem::ops::impl_sem_declare_symbols_from_sequence(_s, "IDENTIFIERS", ::bucle::sem::SymbolKind::Variable, own_scope(sem, &node), true);
      return true;
  }
  // rule: declare_const_symbol
  if (nmatch(node, "ConstDeclarationItemASTNode")) {
      ::bucle::sem::ops::impl_sem_declare_symbol(_s, "IDENT", ::bucle::sem::SymbolKind::Constant, own_scope(sem, &node), true);
      return true;
  }
  // rule: declare_labels
  if (nmatch(node, "LabelDeclarationBlockASTNode")) {
      ::bucle::sem::ops::impl_sem_declare_symbols_from_sequence(_s, "LABELS", ::bucle::sem::SymbolKind::Label, own_scope(sem, &node), true);
      return true;
  }
  // rule: declare_type_alias
  if (nmatch(node, "TypeAliasDeclarationItemASTNode")) {
      ::bucle::sem::ops::impl_sem_declare_type_alias(_s, "IDENT", "TYPE");
      return true;
  }
  // rule: enum_values_collect
  if (nmatch(node, "EnumTypeASTNode")) {
      ::bucle::sem::ops::impl_sem_declare_enum_values(_s, "VALUES");
  }
  return true;
}

static bool pascalli_collect_decls_walk(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  if (encl && sem.owningScope.find(&node) == sem.owningScope.end())
    sem.owningScope[&node] = encl;
  if (!pascalli_collect_decls_process(node, sem, encl)) return false;
  const ::bucle::sem::Scope* childScope = encl;
  auto _scit = sem.owningScope.find(&node);
  if (_scit != sem.owningScope.end()) childScope = _scit->second;
  std::vector<const ::bucle::ast::BaseASTNode*> _ch;
  collect_children(node, _ch);
  for (const auto* c : _ch)
    if (c && !pascalli_collect_decls_walk(*c, sem, childScope)) return false;
  return true;
}

static bool pascalli_resolve_names_process(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  const auto& pkg = get_pascalli_semantic_package();
  ::bucle::sem::SemOpState _s{pkg, sem, &node, encl};
  (void)_s; (void)encl;
  // rule: bind_identifier_uses
  if (nmatch(node, "IdentifierASTNode") && !(ident_role_eq(node, "program_name")) && !(ident_role_eq(node, "procedure_name")) && !(ident_role_eq(node, "function_name")) && !(ident_role_eq(node, "variable_declaration")) && !(ident_role_eq(node, "parameter")) && !(ident_role_eq(node, "const_declaration")) && !(ident_role_eq(node, "label_declaration")) && !(ident_role_eq(node, "field_name_declaration")) && !(ident_role_eq(node, "field_name")) && !(ident_role_eq(node, "enum_value_declaration")) && !(sem.resolvedSymbol.count(&node) > 0)) {
      ::bucle::sem::ops::impl_sem_bind_identifier(_s, own_scope(sem, &node));
  }
  return true;
}

static bool pascalli_resolve_names_walk(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  if (encl && sem.owningScope.find(&node) == sem.owningScope.end())
    sem.owningScope[&node] = encl;
  if (!pascalli_resolve_names_process(node, sem, encl)) return false;
  const ::bucle::sem::Scope* childScope = encl;
  auto _scit = sem.owningScope.find(&node);
  if (_scit != sem.owningScope.end()) childScope = _scit->second;
  std::vector<const ::bucle::ast::BaseASTNode*> _ch;
  collect_children(node, _ch);
  for (const auto* c : _ch)
    if (c && !pascalli_resolve_names_walk(*c, sem, childScope)) return false;
  return true;
}

static bool pascalli_resolve_builtins_process(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  const auto& pkg = get_pascalli_semantic_package();
  ::bucle::sem::SemOpState _s{pkg, sem, &node, encl};
  (void)_s; (void)encl;
  // rule: bind_builtin_procedure_call
  if (nmatch(node, "ProcedureCallStatementASTNode")) {
      ::bucle::sem::ops::impl_sem_bind_builtin(_s, "CALLEE", true);
  }
  // rule: bind_builtin_function_call
  if (nmatch(node, "FunctionCallASTNode")) {
      ::bucle::sem::ops::impl_sem_bind_builtin(_s, "CALLEE", true);
  }
  // rule: bind_builtin_value_identifiers
  if (nmatch(node, "IdentifierASTNode")) {
      ::bucle::sem::ops::impl_sem_bind_builtin_identifier(_s, "valueBuiltins");
  }
  return true;
}

static bool pascalli_resolve_builtins_walk(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  if (encl && sem.owningScope.find(&node) == sem.owningScope.end())
    sem.owningScope[&node] = encl;
  if (!pascalli_resolve_builtins_process(node, sem, encl)) return false;
  const ::bucle::sem::Scope* childScope = encl;
  auto _scit = sem.owningScope.find(&node);
  if (_scit != sem.owningScope.end()) childScope = _scit->second;
  std::vector<const ::bucle::ast::BaseASTNode*> _ch;
  collect_children(node, _ch);
  for (const auto* c : _ch)
    if (c && !pascalli_resolve_builtins_walk(*c, sem, childScope)) return false;
  return true;
}

static bool pascalli_resolve_types_process(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  const auto& pkg = get_pascalli_semantic_package();
  ::bucle::sem::SemOpState _s{pkg, sem, &node, encl};
  (void)_s; (void)encl;
  // rule: type_specification_item
  if (nmatch(node, "TypeSpecificationItemASTNode")) {
      ::bucle::sem::ops::impl_sem_set_type_from_scalar_field(_s, "tname");
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: array_type_specification
  if (nmatch(node, "ArrayTypeSpecificationASTNode")) {
      ::bucle::sem::ops::impl_sem_resolve_array_type_spec(_s, "LOW", "HIGH", "ELEMENT_TYPE");
  }
  // rule: type_alias_resolve
  if (nmatch(node, "TypeAliasDeclarationItemASTNode")) {
      ::bucle::sem::ops::impl_sem_resolve_type_alias(_s, "IDENT", "TYPE");
  }
  // rule: record_type_specification
  if (nmatch(node, "RecordTypeSpecificationASTNode")) {
      ::bucle::sem::ops::impl_sem_resolve_record_type_spec(_s, "FIELDS");
  }
  // rule: enum_type_specification
  if (nmatch(node, "EnumTypeASTNode")) {
      ::bucle::sem::ops::impl_sem_resolve_enum_type_spec(_s, "VALUES");
  }
  // rule: subrange_type_specification
  if (nmatch(node, "SubrangeTypeASTNode")) {
      ::bucle::sem::ops::impl_sem_resolve_subrange_type_spec(_s, "LOW", "HIGH");
      return true;
  }
  // rule: set_type_specification
  // Use field-presence detection as a reliable fallback independent of factory
  // name lookup (which can fail when the factory hasn't registered the new type
  // yet — e.g. when the AST registration .cpp is stale from an older build).
  // SetTypeSpecASTNode is the only spec node with "element_type" that is not
  // ArrayTypeSpecificationASTNode or PointerTypeASTNode (those are checked first
  // with their own nmatch rules, but we guard here as well).
  {
    const ::bucle::ast::BaseASTNode* _elemChild = nullptr;
    node.getField("ELEMENT_TYPE", _elemChild);
    const bool _isSetSpec = _elemChild
        && !nmatch(node, "ArrayTypeSpecificationASTNode")
        && !nmatch(node, "PointerTypeASTNode");
    if (_isSetSpec) {
      const ::bucle::sem::Type* _elemTy = nullptr;
      auto _eIt = sem.resolvedType.find(_elemChild);
      if (_eIt != sem.resolvedType.end()) _elemTy = _eIt->second;
      if (!_elemTy) _elemTy = ::bucle::sem::helpers::ensureBuiltinType(sem, "error");
      long long _setLow = 0, _setHigh = 255;
      switch (_elemTy->kind) {
        case ::bucle::sem::TypeKind::Char:     _setLow = 0; _setHigh = 255; break;
        case ::bucle::sem::TypeKind::Boolean:  _setLow = 0; _setHigh = 1;   break;
        case ::bucle::sem::TypeKind::Byte:     _setLow = 0; _setHigh = 255; break;
        case ::bucle::sem::TypeKind::Enum:     _setLow = 0; _setHigh = static_cast<long long>(_elemTy->enumValues.size()) - 1; break;
        case ::bucle::sem::TypeKind::Subrange: _setLow = _elemTy->subrangeLow; _setHigh = _elemTy->subrangeHigh; break;
        default: break;
      }
      sem.resolvedType[&node] = ::bucle::sem::helpers::ensureSetType(sem, _elemTy, _setLow, _setHigh);
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
      return true;
    }
  }
  if (nmatch(node, "SetTypeSpecASTNode")) {
      const ::bucle::ast::BaseASTNode* setElemNode = nullptr;
      node.getField("ELEMENT_TYPE", setElemNode);
      const ::bucle::sem::Type* setElemTy = nullptr;
      if (setElemNode) {
        auto setElemIt = sem.resolvedType.find(setElemNode);
        if (setElemIt != sem.resolvedType.end()) setElemTy = setElemIt->second;
      }
      if (!setElemTy) setElemTy = ::bucle::sem::helpers::ensureBuiltinType(sem, "error");
      long long setLow = 0, setHigh = 255;
      switch (setElemTy->kind) {
        case ::bucle::sem::TypeKind::Char:     setLow = 0; setHigh = 255; break;
        case ::bucle::sem::TypeKind::Boolean:  setLow = 0; setHigh = 1;   break;
        case ::bucle::sem::TypeKind::Byte:     setLow = 0; setHigh = 255; break;
        case ::bucle::sem::TypeKind::Enum:     setLow = 0; setHigh = static_cast<long long>(setElemTy->enumValues.size()) - 1; break;
        case ::bucle::sem::TypeKind::Subrange: setLow = setElemTy->subrangeLow; setHigh = setElemTy->subrangeHigh; break;
        default: setLow = 0; setHigh = 255; break;
      }
      sem.resolvedType[&node] = ::bucle::sem::helpers::ensureSetType(sem, setElemTy, setLow, setHigh);
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
      return true;
  }
  // rule: set_element_range_type — type = type of the low-bound expression
  if (nmatch(node, "SetElementRangeASTNode")) {
      const ::bucle::ast::BaseASTNode* lowNode = nullptr;
      node.getField("LOW", lowNode);
      if (lowNode) {
        auto it = sem.resolvedType.find(lowNode);
        if (it != sem.resolvedType.end() && it->second)
          sem.resolvedType[&node] = it->second;
      }
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
      return true;
  }
  // rule: set_literal_type — infer set type from first element; empty '[]' → error
  if (nmatch(node, "SetLiteralASTNode")) {
      const ::bucle::ast::BaseASTNode* elemsHead = nullptr;
      node.getField("ELEMENTS", elemsHead);
      const auto* firstElem = first_seq_item(elemsHead);
      const ::bucle::sem::Type* setTy = nullptr;
      if (!firstElem) {
        setTy = ::bucle::sem::helpers::ensureBuiltinType(sem, "error");
      } else {
        const ::bucle::sem::Type* elemTy = nullptr;
        auto it = sem.resolvedType.find(firstElem);
        if (it != sem.resolvedType.end()) elemTy = it->second;
        if (!elemTy || elemTy->kind == ::bucle::sem::TypeKind::Error)
          elemTy = ::bucle::sem::helpers::ensureBuiltinType(sem, "error");
        long long low = 0, high = 255;
        if (elemTy->kind == ::bucle::sem::TypeKind::Subrange) {
          low = elemTy->subrangeLow; high = elemTy->subrangeHigh;
        } else if (elemTy->kind == ::bucle::sem::TypeKind::Enum) {
          high = static_cast<long long>(elemTy->enumValues.size()) - 1;
        } else if (elemTy->kind == ::bucle::sem::TypeKind::Boolean) {
          high = 1;
        } else if (elemTy->kind == ::bucle::sem::TypeKind::Byte) {
          high = 255;
        }
        setTy = (elemTy->kind == ::bucle::sem::TypeKind::Error)
                ? elemTy
                : ::bucle::sem::helpers::ensureSetType(sem, elemTy, low, high);
      }
      sem.resolvedType[&node] = setTy;
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
      return true;
  }
  // rule: field_access_type
  if (nmatch(node, "FieldAccessASTNode")) {
      ::bucle::sem::ops::impl_sem_resolve_field_access_type(_s, "RECORD_VAR", "FIELD_NAME", "role");
  }
  // rule: pointer_type_specification
  if (nmatch(node, "PointerTypeASTNode")) {
      ::bucle::sem::ops::impl_sem_resolve_pointer_type_spec(_s, "ELEMENT_TYPE");
  }
  // rule: procedure_type_specification
  if (nmatch(node, "ProcedureTypeSpecASTNode")) {
      ::bucle::sem::ops::impl_sem_build_routine_type(_s, "Procedure", "PARAMETERS", "PARAMETERS", "IDENTIFIERS", "", "");
  }
  // rule: function_type_specification
  if (nmatch(node, "FunctionTypeSpecASTNode")) {
      ::bucle::sem::ops::impl_sem_build_routine_type(_s, "Function", "PARAMETERS", "PARAMETERS", "IDENTIFIERS", "", "RETURN_TYPE");
  }
  // rule: deref_type
  if (nmatch(node, "DereferenceASTNode")) {
      ::bucle::sem::ops::impl_sem_resolve_deref_type(_s, "POINTER", "role");
  }
  // rule: address_of_type
  if (nmatch(node, "AddressOfASTNode")) {
      ::bucle::sem::ops::impl_sem_resolve_address_of_type(_s, "VARIABLE");
  }
  // rule: nil_literal_type
  if (nmatch(node, "NilLiteralASTNode")) {
      ::bucle::sem::ops::impl_sem_resolve_nil_literal_type(_s);
  }
  // rule: new_stmt_validate
  if (nmatch(node, "NewStmtASTNode")) {
      ::bucle::sem::ops::impl_sem_resolve_new_stmt(_s, "POINTER_VAR");
  }
  // rule: dispose_stmt_validate
  if (nmatch(node, "DisposeStmtASTNode")) {
      ::bucle::sem::ops::impl_sem_resolve_dispose_stmt(_s, "POINTER_VAR");
  }
  // rule: number_literal
  if (nmatch(node, "NumberASTNode")) {
      ::bucle::sem::ops::impl_sem_infer_number_type_and_const(_s, "value");
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: string_literal
  if (nmatch(node, "StringASTNode")) {
      ::bucle::sem::ops::impl_sem_set_type(_s, "string");
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
      ::bucle::sem::ops::impl_sem_set_const_literal(_s, ::bucle::sem::ConstValue::Kind::String, "text");
  }
  // rule: boolean_literal
  if (nmatch(node, "BooleanASTNode")) {
      ::bucle::sem::ops::impl_sem_set_type(_s, "boolean");
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
      ::bucle::sem::ops::impl_sem_set_const_literal(_s, ::bucle::sem::ConstValue::Kind::Bool, "value");
  }
  // rule: builtin_identifier_type
  if (nmatch(node, "IdentifierASTNode")) {
      ::bucle::sem::ops::impl_sem_set_type_from_builtin_call_table(_s, "builtinReturnTypes", "");
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: identifier_type_from_symbol
  if (nmatch(node, "IdentifierASTNode") && !(sem.resolvedCall.count(&node) > 0)) {
      ::bucle::sem::ops::impl_sem_set_type_and_category_from_symbol(_s);
  }
  // rule: array_access_type
  if (nmatch(node, "ArrayAccessASTNode")) {
      ::bucle::sem::ops::impl_sem_resolve_array_access_type(_s, "ARRAY_VAR", "role");
  }
  // rule: parameter_decl_type
  if (nmatch(node, "ParamDeclarationItemASTNode")) {
      impl_resolve_set_type_if_needed(node, sem);
      ::bucle::sem::ops::impl_sem_propagate_child_type_to_declaration(_s, "TYPE", "IDENTIFIERS");
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: variable_decl_type
  if (nmatch(node, "VarDeclarationItemASTNode")) {
      impl_resolve_set_type_if_needed(node, sem);
      ::bucle::sem::ops::impl_sem_propagate_child_type_to_declaration(_s, "TYPE", "IDENTIFIERS");
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: const_decl_type_and_value
  if (nmatch(node, "ConstDeclarationItemASTNode")) {
      ::bucle::sem::ops::impl_sem_propagate_const_value(_s, "IDENT", "VALUE");
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: procedure_decl_type
  if (nmatch(node, "ProcedureDeclarationASTNode")) {
      // Forward-declaration match check: save the forward type before build_routine_type
      // overwrites it, then compare afterwards. Types are structurally interned, so
      // pointer equality is sufficient to detect mismatches.
      const ::bucle::sem::Type* forwardType = nullptr;
      const ::bucle::ast::BaseASTNode* identNodeP = nullptr;
      node.getField("IDENT", identNodeP);
      if (!decl_is_forward(node) && identNodeP) {
        auto symIt = sem.resolvedSymbol.find(identNodeP);
        if (symIt != sem.resolvedSymbol.end() && symIt->second
            && symIt->second->isForward && symIt->second->declaredType)
          forwardType = symIt->second->declaredType;
      }
      ::bucle::sem::ops::impl_sem_build_routine_type(_s, "Procedure", "PARAMETERS", "PARAMETERS", "IDENTIFIERS", "IDENT", "");
      if (forwardType && identNodeP) {
        auto symIt = sem.resolvedSymbol.find(identNodeP);
        if (symIt != sem.resolvedSymbol.end() && symIt->second) {
          auto* sym = const_cast<::bucle::sem::Symbol*>(symIt->second);
          if (sym->declaredType != forwardType)
            ::bucle::sem::helpers::addDiagnostic(sem, identNodeP,
                "forward declaration of '" + sym->name + "' does not match definition");
          sym->isForward = false;
        }
      }
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: function_decl_type
  if (nmatch(node, "FunctionDeclarationASTNode")) {
      const ::bucle::sem::Type* forwardType = nullptr;
      const ::bucle::ast::BaseASTNode* identNodeF = nullptr;
      node.getField("IDENT", identNodeF);
      if (!decl_is_forward(node) && identNodeF) {
        auto symIt = sem.resolvedSymbol.find(identNodeF);
        if (symIt != sem.resolvedSymbol.end() && symIt->second
            && symIt->second->isForward && symIt->second->declaredType)
          forwardType = symIt->second->declaredType;
      }
      ::bucle::sem::ops::impl_sem_build_routine_type(_s, "Function", "PARAMETERS", "PARAMETERS", "IDENTIFIERS", "IDENT", "RETURNTYPE");
      if (forwardType && identNodeF) {
        auto symIt = sem.resolvedSymbol.find(identNodeF);
        if (symIt != sem.resolvedSymbol.end() && symIt->second) {
          auto* sym = const_cast<::bucle::sem::Symbol*>(symIt->second);
          if (sym->declaredType != forwardType)
            ::bucle::sem::helpers::addDiagnostic(sem, identNodeF,
                "forward declaration of '" + sym->name + "' does not match definition");
          sym->isForward = false;
        }
      }
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: unary_operator_type
  if (nmatch(node, "UnaryOperatorASTNode")) {
      ::bucle::sem::ops::impl_sem_apply_unary_operator_typing(_s, "oper", "OPERAND", "unaryOperatorTyping");
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: binary_operator_type
  if (nmatch(node, "BinaryOperatorASTNode")) {
      // Set-specific operators ('in', '+', '*', '-' on sets) are handled before
      // the general table so the result type reflects the actual set semantics.
      if (!try_set_operator_typing(node, sem))
        ::bucle::sem::ops::impl_sem_apply_binary_operator_typing(_s, "oper", "LHS", "RHS", "binaryOperatorTyping");
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
  }
  // rule: function_call_type
  if (nmatch(node, "FunctionCallASTNode")) {
      ::bucle::sem::ops::impl_sem_set_type_from_callee_return_type(_s, "CALLEE");
      ::bucle::sem::ops::impl_sem_set_type_from_builtin_call_table(_s, "builtinReturnTypes", "ARGUMENTS");
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
      ::bucle::sem::ops::impl_sem_validate_call_arguments(_s, "CALLEE", "ARGUMENTS");
  }
  // rule: procedure_call_statement_type
  if (nmatch(node, "ProcedureCallStatementASTNode")) {
      ::bucle::sem::ops::impl_sem_set_type(_s, "void");
      ::bucle::sem::ops::impl_sem_set_value_category(_s, ::bucle::sem::ValueCategory::RValue);
      ::bucle::sem::ops::impl_sem_validate_call_arguments(_s, "CALLEE", "ARGUMENTS");
      ::bucle::sem::ops::impl_sem_validate_callee_is_procedure(_s, "CALLEE");
  }
  // rule: assignment_lhs_mutability
  if (nmatch(node, "AssignmentStatementASTNode")) {
      ::bucle::sem::ops::impl_sem_validate_assignment_lhs(_s, "LHS");
      ::bucle::sem::ops::impl_sem_validate_assignment_types(_s, "LHS", "RHS");
  }
  return true;
}

static bool pascalli_resolve_types_walk(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* encl) {
  if (encl && sem.owningScope.find(&node) == sem.owningScope.end())
    sem.owningScope[&node] = encl;
  const ::bucle::sem::Scope* childScope = encl;
  auto _scit = sem.owningScope.find(&node);
  if (_scit != sem.owningScope.end()) childScope = _scit->second;
  std::vector<const ::bucle::ast::BaseASTNode*> _ch;
  collect_children(node, _ch);
  for (const auto* c : _ch)
    if (c && !pascalli_resolve_types_walk(*c, sem, childScope)) return false;
  if (!pascalli_resolve_types_process(node, sem, encl)) return false;
  return true;
}

class PascalliBuildScopesAST final : public ::bucle::passes::ASTPass {
public:
  const char* name() const override { return "PascalliBuildScopesAST"; }
  bool run(::bucle::ast::BaseASTNode& root,
           ::bucle::passes::ASTPassContext& ctx) override {
    if (!ctx.sem) return true;
    auto& sem = *ctx.sem;
    sem.languageKey = "pascalli";
    const auto& pkg = get_pascalli_semantic_package();
    for (const auto& bt : pkg.builtinTypes)
      ::bucle::sem::helpers::ensureBuiltinType(sem, bt);
    return pascalli_build_scopes_walk(root, sem, nullptr);
  }
};

class PascalliCollectDeclsAST final : public ::bucle::passes::ASTPass {
public:
  const char* name() const override { return "PascalliCollectDeclsAST"; }
  bool run(::bucle::ast::BaseASTNode& root,
           ::bucle::passes::ASTPassContext& ctx) override {
    if (!ctx.sem) return true;
    auto& sem = *ctx.sem;
    sem.languageKey = "pascalli";
    const auto& pkg = get_pascalli_semantic_package();
    for (const auto& bt : pkg.builtinTypes)
      ::bucle::sem::helpers::ensureBuiltinType(sem, bt);
    return pascalli_collect_decls_walk(root, sem, nullptr);
  }
};

class PascalliResolveNamesAST final : public ::bucle::passes::ASTPass {
public:
  const char* name() const override { return "PascalliResolveNamesAST"; }
  bool run(::bucle::ast::BaseASTNode& root,
           ::bucle::passes::ASTPassContext& ctx) override {
    if (!ctx.sem) return true;
    auto& sem = *ctx.sem;
    sem.languageKey = "pascalli";
    const auto& pkg = get_pascalli_semantic_package();
    for (const auto& bt : pkg.builtinTypes)
      ::bucle::sem::helpers::ensureBuiltinType(sem, bt);
    return pascalli_resolve_names_walk(root, sem, nullptr);
  }
};

class PascalliResolveBuiltinsAST final : public ::bucle::passes::ASTPass {
public:
  const char* name() const override { return "PascalliResolveBuiltinsAST"; }
  bool run(::bucle::ast::BaseASTNode& root,
           ::bucle::passes::ASTPassContext& ctx) override {
    if (!ctx.sem) return true;
    auto& sem = *ctx.sem;
    sem.languageKey = "pascalli";
    const auto& pkg = get_pascalli_semantic_package();
    for (const auto& bt : pkg.builtinTypes)
      ::bucle::sem::helpers::ensureBuiltinType(sem, bt);
    return pascalli_resolve_builtins_walk(root, sem, nullptr);
  }
};

class PascalliResolveTypesAST final : public ::bucle::passes::ASTPass {
public:
  const char* name() const override { return "PascalliResolveTypesAST"; }
  bool run(::bucle::ast::BaseASTNode& root,
           ::bucle::passes::ASTPassContext& ctx) override {
    if (!ctx.sem) return true;
    auto& sem = *ctx.sem;
    sem.languageKey = "pascalli";
    const auto& pkg = get_pascalli_semantic_package();
    for (const auto& bt : pkg.builtinTypes)
      ::bucle::sem::helpers::ensureBuiltinType(sem, bt);
    return pascalli_resolve_types_walk(root, sem, nullptr);
  }
};

} // namespace

void register_pascalli_semantic_passes() {
  ::bucle::passes::registerAstPassFactory(
    "PascalliBuildScopesAST",
    []() { return std::make_unique<PascalliBuildScopesAST>(); });
  ::bucle::passes::registerAstPassFactory(
    "PascalliCollectDeclsAST",
    []() { return std::make_unique<PascalliCollectDeclsAST>(); });
  ::bucle::passes::registerAstPassFactory(
    "PascalliResolveNamesAST",
    []() { return std::make_unique<PascalliResolveNamesAST>(); });
  ::bucle::passes::registerAstPassFactory(
    "PascalliResolveBuiltinsAST",
    []() { return std::make_unique<PascalliResolveBuiltinsAST>(); });
  ::bucle::passes::registerAstPassFactory(
    "PascalliResolveTypesAST",
    []() { return std::make_unique<PascalliResolveTypesAST>(); });
}

} // namespace bucle::langs::pascalli::sem
