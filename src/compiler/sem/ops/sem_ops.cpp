// =============================================
// File: src/compiler/sem/ops/sem_ops.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/sem/ops/sem_ops.hpp>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/sem/helpers.hpp>
#include <bucle/compiler/sem/names.hpp>
#include <bucle/compiler/sem/numeric_domain.hpp>
#include <bucle/compiler/sem/type_spelling.hpp>

#include <cmath>
#include <iostream>
#include <string>
#include <unordered_set>
#include <vector>

namespace bucle::sem::ops {
namespace {

// ============================================================
// Private helpers — used internally by all impl_sem_* functions.
// Not exposed in the header; callers interact only through impl_sem_*.
// ============================================================

static const ::bucle::ast::BaseASTNode*
child_field_node(const ::bucle::ast::BaseASTNode& node, const std::string& field) {
  if (field.empty()) return nullptr;
  const ::bucle::ast::BaseASTNode* child = nullptr;
  (void)node.getField(field, child);
  return child;
}

static bool extract_identifier_like_text(const ::bucle::ast::BaseASTNode& node, std::string& out) {
  if (node.getField("identifier", out)) return true;
  if (node.getField("name",       out)) return true;  // BUCHAR IdentifierASTNode uses "name"
  if (node.getField("tname",      out)) return true;
  if (node.getField("text",       out)) return true;
  return false;
}

static bool extract_string_operand(const ::bucle::ast::BaseASTNode& node,
                                   const std::string& field, std::string& out) {
  if (node.getFieldStr(field, out)) return true;
  const auto* child = child_field_node(node, field);
  if (!child) return false;
  return extract_identifier_like_text(*child, out);
}

static std::vector<const ::bucle::ast::BaseASTNode*>
collect_sequence_items(const ::bucle::ast::BaseASTNode* head,
                       const std::string& itemField = "ITEM") {
  std::vector<const ::bucle::ast::BaseASTNode*> items;
  std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
  const ::bucle::ast::BaseASTNode* cur = head;
  while (cur && seen.insert(cur).second) {
    const ::bucle::ast::BaseASTNode* item = nullptr;
    const ::bucle::ast::BaseASTNode* next = nullptr;
    (void)cur->getField(itemField, item);
    (void)cur->getField("NEXT", next);
    if (item) items.push_back(item);
    cur = next;
  }
  return items;
}

static ParamMode parse_param_mode(const std::string& s) {
  if (s == "var")   return ParamMode::Reference;
  if (s == "const") return ParamMode::Const;
  if (s == "out")   return ParamMode::Out;
  return ParamMode::Value;
}

static const Type* resolved_type_for_node(const Context& sem, const ::bucle::ast::BaseASTNode* n) {
  if (!n) return nullptr;
  auto it = sem.resolvedType.find(n);
  return it != sem.resolvedType.end() ? it->second : nullptr;
}

// The result of a parameterless function type, or null. A Function type lists
// its result first, so a single entry means it takes no parameters.
static const Type* parameterless_result(const Type* ty) {
  return ty && ty->kind == TypeKind::Function && ty->params.size() == 1
             ? ty->params.front() : nullptr;
}

// PASCALLI/FIELD-INDEX: the routine whose called result a selector chain is
// rooted in, or null. Each link's base is under `baseField`, or under
// `otherBaseField` when the link is of the other kind, so the walk crosses
// `F[i].x` and `F.x[i]` alike; it stops at the first named variable.
static const Symbol* chain_call_callee(const Context& sem,
                                       const ::bucle::ast::BaseASTNode* base,
                                       const std::string& baseField,
                                       const std::string& otherBaseField) {
  while (base) {
    auto callIt = sem.resolvedCall.find(base);
    if (callIt != sem.resolvedCall.end() && callIt->second.calleeSymbol)
      return callIt->second.calleeSymbol;
    if (sem.resolvedSymbol.count(base)) break;
    const auto* next = child_field_node(*base, baseField);
    if (!next && !otherBaseField.empty())
      next = child_field_node(*base, otherBaseField);
    base = next;
  }
  return nullptr;
}

// PASCALLI/LOWER-FIX-6: whether a selector chain names a variable's storage -
// an element or a field reached from a mutable variable, or what a pointer
// points at. A link bound as a call and a root that is no mutable variable are
// refused, as a bare name of each is. Each link's base is under
// `elementBaseField` or `fieldBaseField`, whichever the link has; a link with
// `dereferenceField` is a dereference. PASCALLI/LOWER-FIX-7: a string's
// character is a variable too, when the string is; it has no storage of a
// char's width, so lowering passes it through a temporary it stores back.
static bool selector_names_variable(const Context& sem,
                                    const ::bucle::ast::BaseASTNode* node,
                                    const std::string& elementBaseField,
                                    const std::string& fieldBaseField,
                                    const std::string& dereferenceField) {
  bool selected = false;
  while (node) {
    auto callIt = sem.resolvedCall.find(node);
    if (callIt != sem.resolvedCall.end() && callIt->second.calleeSymbol) return false;
    if (sem.resolvedSymbol.count(node)) {
      auto catIt = sem.valueCategory.find(node);
      return selected && catIt != sem.valueCategory.end() &&
             catIt->second == ValueCategory::LValue;
    }
    if (!dereferenceField.empty() && child_field_node(*node, dereferenceField))
      return true;
    const auto* base = elementBaseField.empty()
                           ? nullptr : child_field_node(*node, elementBaseField);
    if (!base && !fieldBaseField.empty())
      base = child_field_node(*node, fieldBaseField);
    if (!base) return false;
    selected = true;
    node = base;
  }
  return false;
}

// PASCALLI/LOWER-FIX-3: what a named symbol is, for a diagnostic. An
// enumeration value is a constant whose ordinal names it in its own type, which
// a constant of that type initialized from another value does not.
static std::string symbol_noun(const Context& sem, const Symbol& sym) {
  switch (sym.kind) {
    case SymbolKind::Variable:  return "variable";
    case SymbolKind::Parameter: return "parameter";
    case SymbolKind::Procedure: return "procedure";
    case SymbolKind::Function:  return "function";
    case SymbolKind::TypeName:  return "type";
    case SymbolKind::Label:     return "label";
    case SymbolKind::Builtin:   return "built-in routine";
    case SymbolKind::Constant:  break;
  }
  const Type* ty = sym.declaredType;
  auto cvIt = sem.constValue.find(sym.declNode);
  if (ty && ty->kind == TypeKind::Enum && cvIt != sem.constValue.end() &&
      cvIt->second.kind == ConstValue::Kind::Int && cvIt->second.intValue >= 0 &&
      static_cast<std::size_t>(cvIt->second.intValue) < ty->enumValues.size() &&
      ty->enumValues[static_cast<std::size_t>(cvIt->second.intValue)] == sym.name)
    return "enumeration value";
  return "constant";
}

} // namespace

// ============================================================
// impl_sem_* function bodies
// ============================================================

void impl_sem_create_scope(SemOpState& s, ScopeKind kind, const Scope* parent) {
  s.sem.createScope(kind, parent, s.currentNode);
}

void impl_sem_set_owning_scope(SemOpState& s) {
  if (!s.currentNode) return;
  const Scope* sc = helpers::scopeByOwner(s.sem, s.currentNode);
  if (sc) helpers::setOwningScope(s.sem, s.currentNode, s.currentNode);
}

void impl_sem_create_child_block_scope(SemOpState& s, const std::string& childField) {
  if (!s.currentNode) return;
  const auto* child = child_field_node(*s.currentNode, childField);
  if (!child) return;   // e.g. an `if` with no ELSE_BODY — nothing to scope
  // Parent = the construct's own scope (if/match, kept as an empty parent); for a
  // node that owns no scope (a `case` arm) fall back to the enclosing scope.
  const Scope* parent = helpers::scopeByOwner(s.sem, s.currentNode);
  if (!parent) parent = s.enclosingScope;
  Scope* sc = s.sem.createScope(ScopeKind::Block, parent, child);
  // Register before the child is walked so the shared walk descends into it under
  // this scope instead of the enclosing one (the walk only fills owningScope when
  // absent). declareSymbol on the child's decls then keys them to this scope.
  s.sem.owningScope[child] = sc;
}

void impl_sem_declare_symbol(SemOpState& s,
                              const std::string& nameField,
                              SymbolKind kind,
                              const Scope* scope,
                              bool record,
                              const bool* overrideMutable) {
  if (!s.currentNode || !scope) return;
  const auto* declNode = child_field_node(*s.currentNode, nameField);
  std::string name;
  if (!declNode || !extract_identifier_like_text(*declNode, name)) return;
  const bool isMut = overrideMutable ? *overrideMutable
                                     : (kind == SymbolKind::Variable || kind == SymbolKind::Parameter);
  const auto* sym = helpers::declareSymbol(s.sem, scope, kind, name, declNode, isMut, s.package);
  if (record && declNode && sym) s.sem.resolvedSymbol[declNode] = sym;
}

void impl_sem_declare_symbols_from_sequence(SemOpState& s,
                                            const std::string& namesField,
                                            SymbolKind kind,
                                            const Scope* scope,
                                            bool record) {
  if (!s.currentNode || !scope) return;
  const auto* head = child_field_node(*s.currentNode, namesField);
  std::string modeStr;
  s.currentNode->getFieldStr("mode", modeStr);
  const ParamMode pm = parse_param_mode(modeStr);
  // Const params are read-only; all other variables and parameters are mutable.
  const bool isMut = (kind == SymbolKind::Variable) ||
                     (kind == SymbolKind::Parameter && pm != ParamMode::Const);
  for (const auto* item : collect_sequence_items(head)) {
    std::string name;
    if (!extract_identifier_like_text(*item, name)) continue;
    const auto* sym = helpers::declareSymbol(s.sem, scope, kind, name, item, isMut, s.package);
    if (sym) const_cast<Symbol*>(sym)->paramMode = pm;
    if (record && sym) s.sem.resolvedSymbol[item] = sym;
  }
}

void impl_sem_bind_identifier(SemOpState& s, const Scope* scope) {
  if (!s.currentNode) return;
  std::string name;
  if (!extract_identifier_like_text(*s.currentNode, name)) return;
  helpers::bindIdentifier(s.sem, s.currentNode, name, scope, s.package);
}

void impl_sem_bind_builtin(SemOpState& s,
                            const std::string& calleeField,
                            bool onlyIfNoResolvedSymbol) {
  if (!s.currentNode) return;
  const auto* callee = child_field_node(*s.currentNode, calleeField);
  if (!callee) return;
  std::string name;
  if (!extract_identifier_like_text(*callee, name)) return;
  helpers::bindBuiltinCall(s.sem, s.currentNode, callee, name, onlyIfNoResolvedSymbol, s.package);
}

void impl_sem_set_type(SemOpState& s, const std::string& typeName) {
  helpers::setBuiltinType(s.sem, s.currentNode, typeName);
}

void impl_sem_set_type_from_symbol(SemOpState& s, const std::string& symbolNodeField) {
  if (!s.currentNode) return;
  const auto* symNode = child_field_node(*s.currentNode, symbolNodeField);
  helpers::setTypeFromSymbol(s.sem, s.currentNode, symNode);
}

void impl_sem_set_type_from_scalar_field(SemOpState& s, const std::string& field) {
  if (!s.currentNode) return;
  std::string typeName;
  if (!extract_string_operand(*s.currentNode, field, typeName)) {
    helpers::setBuiltinType(s.sem, s.currentNode, "error");
    return;
  }
  const std::string key = canonicalize_name(typeName, s.package.namePolicy.caseSensitive);
  helpers::setBuiltinType(s.sem, s.currentNode, key);
  // Fall back to scope lookup for user-defined type aliases.
  auto tyIt = s.sem.resolvedType.find(s.currentNode);
  if (tyIt != s.sem.resolvedType.end() && tyIt->second &&
      tyIt->second->kind == TypeKind::Error) {
    const Symbol* sym = s.enclosingScope
        ? helpers::lookupSymbol(s.enclosingScope, typeName, s.package) : nullptr;
    // 5-11b: the type name may be *imported* — a TypeName symbol injected into a
    // unit scope by module/unit resolution, which is not on the enclosing-scope
    // parent chain (mirrors bindIdentifier's unit-scope fallback).
    if (!sym || sym->kind != SymbolKind::TypeName || !sym->declaredType) {
      for (const Scope* us : s.sem.unitScopes) {
        if (!us) continue;
        auto it = us->names.find(key);
        if (it != us->names.end() && it->second
            && it->second->kind == SymbolKind::TypeName
            && it->second->declaredType) {
          sym = it->second;
          break;
        }
      }
    }
    if (sym && sym->kind == SymbolKind::TypeName && sym->declaredType)
      s.sem.resolvedType[s.currentNode] = sym->declaredType;
  }
}

void impl_sem_declare_type_alias(SemOpState& s,
                                  const std::string& identField,
                                  const std::string& /*typeField*/) {
  // collect_decls pass: register the alias name only.
  // Type resolution happens post-order via resolve_type_alias (resolve_types pass).
  if (!s.currentNode || !s.enclosingScope) return;
  const auto* identNode = child_field_node(*s.currentNode, identField);
  if (!identNode) return;
  std::string aliasName;
  if (!extract_identifier_like_text(*identNode, aliasName)) return;
  helpers::declareSymbol(s.sem, s.enclosingScope,
      SymbolKind::TypeName, aliasName, identNode, /*isMutable=*/false, s.package);
}

void impl_sem_resolve_type_alias(SemOpState& s,
                                  const std::string& identField,
                                  const std::string& typeField) {
  // resolve_types pass (post-order): TYPE child is already fully resolved.
  // Copy resolvedType[TYPE_child] into the TypeName symbol's declaredType.
  // Also sync resolvedType[identNode] so the declaration-site identifier carries
  // the alias type (resolve_names binds n_ident to the symbol, but the symbol's
  // declaredType was null when set_type_and_category_from_symbol ran for n_ident).
  if (!s.currentNode || !s.enclosingScope) return;
  const auto* identNode = child_field_node(*s.currentNode, identField);
  if (!identNode) return;
  std::string aliasName;
  if (!extract_identifier_like_text(*identNode, aliasName)) return;
  const Symbol* sym = helpers::lookupSymbol(s.enclosingScope, aliasName, s.package);
  if (!sym || sym->kind != SymbolKind::TypeName) return;
  const auto* typeNode = child_field_node(*s.currentNode, typeField);
  if (!typeNode) return;
  auto typeIt = s.sem.resolvedType.find(typeNode);
  if (typeIt == s.sem.resolvedType.end() || !typeIt->second) return;
  // PASCALLI/SEM-FIX-5: an alias of a type that failed is `error` itself, so a
  // use of it is not taken for one that precedes the declaration.
  const Type* resolvedTy = typeIt->second;
  const_cast<Symbol*>(sym)->declaredType = resolvedTy;
  s.sem.resolvedType[identNode] = resolvedTy;
}

void impl_sem_set_value_category(SemOpState& s, ValueCategory category) {
  helpers::setValueCategory(s.sem, s.currentNode, category);
}

void impl_sem_set_const_literal(SemOpState& s,
                                 ConstValue::Kind constKind,
                                 const std::string& valueField) {
  if (!s.currentNode) return;
  ConstValue cv;
  cv.kind = constKind;
  switch (constKind) {
    case ConstValue::Kind::String: {
      std::string text;
      if (!s.currentNode->getField(valueField, text)) return;
      cv.stringValue = std::move(text);
      break;
    }
    case ConstValue::Kind::Bool: {
      std::string bt;
      if (!s.currentNode->getFieldStr(valueField, bt)) return;
      const std::string bk = canonicalize_name(bt, false);
      cv.boolValue = (bk == "true" || bk == "1");
      break;
    }
    case ConstValue::Kind::Int: {
      double d = 0.0;
      if (!s.currentNode->getField(valueField, d)) return;
      cv.intValue = static_cast<long long>(d);
      break;
    }
    case ConstValue::Kind::Real: {
      double d = 0.0;
      if (!s.currentNode->getField(valueField, d)) return;
      cv.realValue = d;
      break;
    }
  }
  helpers::setConstValue(s.sem, s.currentNode, std::move(cv));
}

void impl_sem_infer_number_type_and_const(SemOpState& s, const std::string& valueField) {
  if (!s.currentNode) return;
  double d = 0.0;
  if (!s.currentNode->getField(valueField, d)) {
    helpers::setBuiltinType(s.sem, s.currentNode, "error");
    return;
  }
  // The lexeme, not the value, decides the literal's type: a decimal point or
  // an exponent (23. or 23.0 or 1e3) is a real literal even when the value it
  // denotes is integral. An integer literal's value is read from the lexeme as
  // well, because `value` has passed through a double and is exact only up to
  // 2^53. A lexeme this reader does not recognise keeps the double's answer.
  std::string lexText;
  s.currentNode->getFieldStr("text", lexText);
  const helpers::NumberLexeme lexeme = helpers::readNumberLexeme(lexText);
  const bool known = lexeme.status != helpers::NumberLexeme::Status::Malformed;
  const bool isIntegral = known ? !lexeme.realSpelling : (std::floor(d) == d);
  if (isIntegral && lexeme.status == helpers::NumberLexeme::Status::OutOfRange) {
    // BUCHAR/5-38 (DG-5-38-C): a language with an arbitrary-precision integer
    // decides such a literal by where it stands, which this post-order op
    // cannot see, so it is typed with that type and left unresolved for the
    // language to claim or refuse. No constant is recorded: nothing folds it.
    if (const Type* wide = helpers::languageBigIntegerType(s.sem, s.package)) {
      s.sem.resolvedType[s.currentNode] = wide;
      s.sem.unresolvedIntegerLiterals.insert(s.currentNode);
      return;
    }
    helpers::addKeyedDiagnostic(s.sem, s.currentNode,
        "sem.integer-literal-out-of-range",
        "integer literal " + lexText
            + " is out of range (the largest is 9223372036854775807)");
    helpers::setBuiltinType(s.sem, s.currentNode, "error");
    return;
  }
  // BUCHAR/1-97: a literal whose value is past the largest finite double reads
  // as infinity, and is refused here, where it can be located. A subnormal or
  // underflowing one is its correctly rounded value. A whole number so spelled
  // - `1e400` - is an integer past int64 like any other, so a language with an
  // arbitrary-precision integer claims or refuses it as one (DG-5-38-C).
  if (std::isinf(d)) {
    if (lexeme.status == helpers::NumberLexeme::Status::OutOfRange
        && !lexeme.digits.empty()) {
      if (const Type* wide = helpers::languageBigIntegerType(s.sem, s.package)) {
        s.sem.resolvedType[s.currentNode] = wide;
        s.sem.unresolvedIntegerLiterals.insert(s.currentNode);
        return;
      }
    }
    helpers::addKeyedDiagnostic(s.sem, s.currentNode,
        "sem.real-literal-out-of-range",
        "floating-point literal " + lexText
            + " is out of range (the largest is 1.7976931348623157e308)");
    helpers::setBuiltinType(s.sem, s.currentNode, "error");
    return;
  }
  ConstValue cv;
  if (isIntegral) {
    const std::string& intName = s.sem.literalIntTypeName.empty()
                                     ? "integer" : s.sem.literalIntTypeName;
    helpers::setBuiltinType(s.sem, s.currentNode, intName);
    cv.kind     = ConstValue::Kind::Int;
    cv.intValue = known ? lexeme.value : static_cast<long long>(d);
  } else {
    const std::string& realName = s.sem.literalRealTypeName.empty()
                                      ? "real" : s.sem.literalRealTypeName;
    helpers::setBuiltinType(s.sem, s.currentNode, realName);
    cv.kind      = ConstValue::Kind::Real;
    cv.realValue = d;
  }
  helpers::setConstValue(s.sem, s.currentNode, std::move(cv));
}

void impl_sem_set_type_and_category_from_symbol(SemOpState& s,
                                                const std::string& roleField,
                                                const std::string& callRole) {
  if (!s.currentNode) return;
  const Type* errorType = helpers::ensureBuiltinType(s.sem, "error");
  auto it = s.sem.resolvedSymbol.find(s.currentNode);
  if (it != s.sem.resolvedSymbol.end() && it->second) {
    const Symbol* sym = it->second;
    const Type* ty = sym->declaredType;
    if (sym->kind == SymbolKind::Function && ty
        && ty->kind == TypeKind::Function && !ty->params.empty())
      ty = ty->params.front();
    // PASCALLI/SEM-FIX-2 (DG-SEM-FIX-2-B): a function value named in the
    // language's call role is its call, so it has its result's type. Lowering
    // already called it there; semantics typed it as the function, and every
    // value consumer refused it - `Concat(g, '?')`, `Show(h)`.
    std::string role;
    if (!callRole.empty() &&
        (sym->kind == SymbolKind::Variable || sym->kind == SymbolKind::Parameter) &&
        parameterless_result(ty) && s.currentNode->getFieldStr(roleField, role) &&
        role == callRole)
      ty = parameterless_result(ty);
    s.sem.resolvedType[s.currentNode] = ty ? ty : errorType;
    const bool mutableLvalue =
        sym->isMutable &&
        sym->kind != SymbolKind::Builtin   &&
        sym->kind != SymbolKind::Procedure &&
        sym->kind != SymbolKind::Function;
    helpers::setValueCategory(s.sem, s.currentNode,
        mutableLvalue ? ValueCategory::LValue : ValueCategory::RValue);
  } else {
    s.sem.resolvedType[s.currentNode] = errorType;
    helpers::setValueCategory(s.sem, s.currentNode, ValueCategory::Invalid);
  }
}

void impl_sem_propagate_child_type_to_declaration(SemOpState& s,
                                                   const std::string& typeChildField,
                                                   const std::string& identifiersField) {
  if (!s.currentNode) return;
  const auto* typeChild = child_field_node(*s.currentNode, typeChildField);
  const Type* type = resolved_type_for_node(s.sem, typeChild);
  if (!type) type = helpers::ensureBuiltinType(s.sem, "error");
  s.sem.resolvedType[s.currentNode] = type;
  const auto* idents = child_field_node(*s.currentNode, identifiersField);
  for (const auto* item : collect_sequence_items(idents)) {
    auto it = s.sem.resolvedSymbol.find(item);
    if (it == s.sem.resolvedSymbol.end() || !it->second) continue;
    auto* sym = const_cast<Symbol*>(it->second);
    sym->declaredType = type;
    s.sem.resolvedType[item] = type;
  }
}

void impl_sem_propagate_const_value(SemOpState& s,
                                     const std::string& identField,
                                     const std::string& valueChildField) {
  if (!s.currentNode) return;
  const auto* valueChild = child_field_node(*s.currentNode, valueChildField);
  const auto* identChild = child_field_node(*s.currentNode, identField);
  const Type* type = resolved_type_for_node(s.sem, valueChild);
  if (!type) type = helpers::ensureBuiltinType(s.sem, "error");
  s.sem.resolvedType[s.currentNode] = type;
  if (identChild) {
    auto symIt = s.sem.resolvedSymbol.find(identChild);
    if (symIt != s.sem.resolvedSymbol.end() && symIt->second)
      const_cast<Symbol*>(symIt->second)->declaredType = type;
    if (valueChild) {
      auto cvIt = s.sem.constValue.find(valueChild);
      if (cvIt != s.sem.constValue.end()) s.sem.constValue[identChild] = cvIt->second;
    }
  }
}

void impl_sem_build_routine_type(SemOpState& s,
                                  const std::string& routineKind,
                                  const std::string& paramsField,
                                  const std::string& itemsField,
                                  const std::string& itemIdField,
                                  const std::string& identField,
                                  const std::string& returnTypeField) {
  if (!s.currentNode) return;
  const TypeKind kind = (routineKind == "Function") ? TypeKind::Function : TypeKind::Procedure;
  std::vector<const Type*> paramTypes;
  std::vector<ParamMode> paramModes;
  if (kind == TypeKind::Function && !returnTypeField.empty()) {
    const auto* retChild = child_field_node(*s.currentNode, returnTypeField);
    const Type* retType = resolved_type_for_node(s.sem, retChild);
    if (!retType) retType = helpers::ensureBuiltinType(s.sem, "error");
    paramTypes.push_back(retType);
    // return type has no parameter mode entry
  }
  const auto* paramsBlock = child_field_node(*s.currentNode, paramsField);
  if (paramsBlock) {
    const auto* items = child_field_node(*paramsBlock, itemsField);
    for (const auto* item : collect_sequence_items(items)) {
      const Type* itemType = resolved_type_for_node(s.sem, item);
      if (!itemType) itemType = helpers::ensureBuiltinType(s.sem, "error");
      std::string modeStr;
      item->getFieldStr("mode", modeStr);
      const ParamMode pm = parse_param_mode(modeStr);
      if (!itemIdField.empty()) {
        const auto* idents = child_field_node(*item, itemIdField);
        for (const auto* ident : collect_sequence_items(idents)) {
          (void)ident;
          paramTypes.push_back(itemType);
          paramModes.push_back(pm);
        }
      } else {
        paramTypes.push_back(itemType);
        paramModes.push_back(pm);
      }
    }
  }
  Type* routineType = helpers::ensureRoutineType(s.sem, kind, paramTypes, paramModes);
  s.sem.resolvedType[s.currentNode] = routineType;
  const auto* identChild = child_field_node(*s.currentNode, identField);
  if (identChild) {
    auto symIt = s.sem.resolvedSymbol.find(identChild);
    if (symIt != s.sem.resolvedSymbol.end() && symIt->second) {
      auto* sym = const_cast<Symbol*>(symIt->second);
      sym->declaredType = routineType;
      s.sem.resolvedType[identChild] = routineType;
    }
  }
}

void impl_sem_set_type_from_callee_return_type(SemOpState& s, const std::string& calleeField) {
  if (!s.currentNode) return;
  const Type* type = helpers::ensureBuiltinType(s.sem, "error");
  const auto* callee = child_field_node(*s.currentNode, calleeField);
  if (callee) {
    auto it = s.sem.resolvedSymbol.find(callee);
    if (it != s.sem.resolvedSymbol.end() && it->second) {
      const Type* decl = it->second->declaredType;
      if (decl && decl->kind == TypeKind::Function && !decl->params.empty()) {
        type = decl->params.front();
      } else if (decl && decl->kind == TypeKind::Procedure) {
        // Procedure used in expression context — it has no return value.
        std::string name;
        callee->getFieldStr("identifier", name);
        helpers::addDiagnostic(s.sem, callee,
            "'" + (name.empty() ? "procedure" : name) +
            "' is a procedure and returns no value; it cannot be used in an expression");
        // type stays "error" — validate_assignment_types will skip further checks
      }
    }
  }
  s.sem.resolvedType[s.currentNode] = type;
}

void impl_sem_apply_unary_operator_typing(SemOpState& s,
                                           const std::string& operatorField,
                                           const std::string& operandField,
                                           const std::string& tableName) {
  if (!s.currentNode) return;
  std::string oper;
  extract_string_operand(*s.currentNode, operatorField, oper);
  const auto* operandNode = child_field_node(*s.currentNode, operandField);
  const Type* operandType = resolved_type_for_node(s.sem, operandNode);
  std::string err;
  helpers::applyUnaryOperatorTyping(s.sem, s.currentNode, oper, operandType,
                                    s.package, tableName, &err);
}

void impl_sem_apply_binary_operator_typing(SemOpState& s,
                                            const std::string& operatorField,
                                            const std::string& lhsField,
                                            const std::string& rhsField,
                                            const std::string& tableName) {
  if (!s.currentNode) return;
  std::string oper;
  extract_string_operand(*s.currentNode, operatorField, oper);
  const auto* lhsNode = child_field_node(*s.currentNode, lhsField);
  const auto* rhsNode = child_field_node(*s.currentNode, rhsField);
  const Type* lhsType = resolved_type_for_node(s.sem, lhsNode);
  const Type* rhsType = resolved_type_for_node(s.sem, rhsNode);
  std::string err;
  helpers::applyBinaryOperatorTyping(s.sem, s.currentNode, oper, lhsType, rhsType,
                                     s.package, tableName, &err);

  // BUCLE/RUNTIME-7 (7-J), DG-RT-J: a provable integer zero divisor is a
  // semantic error, not a runtime one.
  //
  // SG1 already says semantics owns what it can prove and that the backend is
  // not a diagnostic fallback, and the split is the one collection extents use:
  // reject what the source states, trap what only the run knows. What made it
  // urgent is that the old behaviour was not merely undefined but visibly
  // inconsistent - the same division killed the process or printed a number
  // depending only on whether the divisor happened to fold.
  //
  // Only the INTEGER divisions. A real zero divisor is IEEE-754: `1. / 0.` is
  // an infinity, which is a value the non-finite contract already reasons
  // about, and rejecting it would be inventing a rule the arithmetic does not
  // have.
  //
  // `constValue` is the whole proof, and deliberately so: it holds a literal's
  // value and an immutable binding's folded initializer and nothing else, so
  // this rejects what the program wrote and never speculates about what a
  // variable will hold. A reference to a named constant is resolved the way
  // every other constant consumer resolves one - through the symbol to its
  // declaration node - because the hook that folds a `let` records the value
  // against the DECLARATION, not against each later mention of it. The gate is
  // IMMUTABILITY rather than SymbolKind::Constant: BUCHAR's `let` declares a
  // Variable that cannot be assigned to, and it is exactly the binding whose
  // folded initializer stays true. A mutable binding is skipped even where a
  // language folded its initializer, because the program may assign to it
  // before the division runs.
  //
  // Nothing here rewrites the node's resolved type. The diagnostic already
  // stops the compile, and marking the expression `error` only provoked a
  // second, misleading complaint from the operator-table check that runs after
  // this one.
  // BUCHAR/5-38 (DG-5-38-D): an arbitrary-precision operand divides and
  // raises by the integer rule, so a divisor or a power proven zero is refused
  // the same way. It has no shift, so the count proof below never sees one.
  const auto integral = [](const Type* t) {
    return t && (helpers::isIntegerFamilyKind(t->kind)
                 || t->kind == TypeKind::BigInt);
  };
  const bool bigOperand =
      (lhsType && lhsType->kind == TypeKind::BigInt)
      || (rhsType && rhsType->kind == TypeKind::BigInt);
  const bool integerOperands =
      lhsType && rhsType
      && (bigOperand
              ? integral(lhsType) && integral(rhsType)
                && (oper == "//" || oper == "%" || oper == "^")
              : helpers::isIntegerFamilyKind(lhsType->kind)
                && helpers::isIntegerFamilyKind(rhsType->kind));
  if (!integerOperands || !rhsNode) return;
  // The node's own folded value, or an immutable binding's through its
  // declaration - and, for the shift count, either one under a sign, because
  // `-1` is a unary minus over a literal and has no folded value of its own.
  const auto provenInt = [&s](const ::bucle::ast::BaseASTNode* node,
                              bool throughSign, std::int64_t& out) -> bool {
    long long sign = 1;
    if (throughSign && node) {
      const ::bucle::ast::BaseASTNode* operand = nullptr;
      std::string unaryOp;
      if (node->getField("OPERAND", operand) && operand
          && (node->getFieldStr("op", unaryOp)
              || node->getFieldStr("oper", unaryOp))
          && (unaryOp == "-" || unaryOp == "+")) {
        sign = (unaryOp == "-") ? -1 : 1;
        node = operand;
      }
    }
    const ConstValue* value = nullptr;
    auto direct = s.sem.constValue.find(node);
    if (direct != s.sem.constValue.end()) {
      value = &direct->second;
    } else {
      auto symIt = s.sem.resolvedSymbol.find(node);
      if (symIt != s.sem.resolvedSymbol.end() && symIt->second
          && !symIt->second->isMutable
          && symIt->second->declNode) {
        auto declIt = s.sem.constValue.find(symIt->second->declNode);
        if (declIt != s.sem.constValue.end()) value = &declIt->second;
      }
    }
    if (!value || value->kind != ConstValue::Kind::Int) return false;
    out = sign * value->intValue;
    return true;
  };
  std::int64_t rhsValue = 0;
  if ((oper == "/" || oper == "div" || oper == "//" || oper == "mod"
       || oper == "%")
      && provenInt(rhsNode, false, rhsValue) && rhsValue == 0) {
    helpers::addKeyedDiagnostic(s.sem, rhsNode,
        "sem.constant-division-by-zero",
        "division by zero: the divisor of '" + oper + "' is zero");
  }
  // BUCHAR/1-60 (DG-1-60-C): the same split for a shift count. A count at or
  // past the operand's width is not an error - the result saturates, which is
  // the exact value of x * 2^n or floor(x / 2^n) - but a negative count has no
  // arithmetic meaning, so one the source states is refused here and one only
  // the run knows traps in lowering.
  if ((oper == "shl" || oper == "<<" || oper == "shr" || oper == ">>")
      && provenInt(rhsNode, true, rhsValue) && rhsValue < 0) {
    helpers::addKeyedDiagnostic(s.sem, rhsNode,
        "sem.negative-shift-count",
        "negative shift count: the count of '" + oper + "' is "
            + std::to_string(rhsValue));
  }
  // BUCHAR/1-67 (DG-1-67-A): the same split for an integer power. A negative
  // exponent is the exact reciprocal truncated toward zero, which zero does not
  // have, so a zero base under a negative exponent the source states is refused
  // here and one only the run knows stops the program in bucle_arith_ipow. An
  // unsigned exponent is never negative: a negative value folded for one is a
  // power past 2^63.
  std::int64_t lhsValue = 0;
  if (oper == "^" && !helpers::isUnsignedIntKind(rhsType->kind)
      && provenInt(rhsNode, true, rhsValue) && rhsValue < 0
      && provenInt(lhsNode, true, lhsValue) && lhsValue == 0) {
    helpers::addKeyedDiagnostic(s.sem, rhsNode,
        "sem.zero-to-negative-power",
        "zero raised to a negative power: the exponent of '" + oper + "' is "
            + std::to_string(rhsValue));
  }
}

void impl_sem_bind_builtin_identifier(SemOpState& s, const std::string& tableName) {
  if (!s.currentNode) return;
  if (!s.package.tables.contains(tableName)) return;
  const auto& table = s.package.tables[tableName];
  if (!table.is_object()) return;
  std::string identText;
  extract_identifier_like_text(*s.currentNode, identText);
  if (identText.empty()) return;
  // BUCLE/RUNTIME-10. Match the way every other name in the language is
  // matched. This site compared the source text to the table key literally,
  // while the CALL path beside it canonicalizes - so in a case-insensitive
  // language a call builtin answered to any capitalization and a VALUE builtin
  // answered to exactly one. PASCALLI's `Sqrt(9.0)` worked and its `InputLn`
  // did not: it bound nothing, lowered to nothing, and left the variable
  // uninitialized, which is a crash rather than a diagnostic. Its own guide
  // documents the spelling that failed.
  //
  // canonical_name rather than the call path's canonical_operator, which
  // lowercases unconditionally. A case-SENSITIVE language must keep exact
  // matching here: BUCHAR's value builtins include `I` for the imaginary unit,
  // and folding case would let an undeclared `i` - the commonest loop index
  // there is - bind to it silently instead of being reported as undeclared.
  // This is the same function scope lookup uses, so a builtin value name is now
  // matched exactly as a declared name is.
  const std::string identKey =
      canonicalize_name(identText, s.package.namePolicy.caseSensitive);
  if (!table.contains(identKey)) return;
  const std::string kindName = table[identKey].get<std::string>();
  BuiltinKind bk = BuiltinKind::None;
  if (kindName == "InputLn") bk = BuiltinKind::InputLn;
  if (kindName == "Pi")      bk = BuiltinKind::Pi;
  if (kindName == "Euler")   bk = BuiltinKind::Euler;
  if (kindName == "ImaginaryUnit") bk = BuiltinKind::ImaginaryUnit;
  // BUCLE/RUNTIME-10. The clocks reach a language through whichever of the two
  // nullary shapes that language already has: BUCHAR spells a clock read as the
  // call `now()`, so it maps them in `builtins`; PASCALLI has no empty argument
  // list in its grammar, so it maps them here beside `inputln`, which is Pascal's
  // own nullary precedent and reads as Delphi's `Now` does.
  if (kindName == "MonotonicSeconds") bk = BuiltinKind::MonotonicSeconds;
  if (kindName == "CycleCount")       bk = BuiltinKind::CycleCount;
  if (kindName == "UnixMilliseconds") bk = BuiltinKind::UnixMilliseconds;
  // BUCLE/CMDLN-ARGS-1. The argument count is nullary too, so a language with
  // no empty argument list maps it here, as PASCALLI's `ParamCount`.
  if (kindName == "ArgumentCount")    bk = BuiltinKind::ArgumentCount;
  if (bk == BuiltinKind::None) return;
  CallBinding binding;
  binding.builtin = bk;
  s.sem.resolvedCall[s.currentNode] = binding;
}

void impl_sem_set_type_from_builtin_call_table(SemOpState& s,
                                               const std::string& tableName,
                                               const std::string& argumentsField) {
  if (!s.currentNode) return;
  if (!s.package.tables.contains(tableName)) return;
  auto callIt = s.sem.resolvedCall.find(s.currentNode);
  if (callIt == s.sem.resolvedCall.end()) return;
  std::string kindName;
  switch (callIt->second.builtin) {
    case BuiltinKind::InputLn: kindName = "InputLn"; break;
    case BuiltinKind::Abs:    kindName = "Abs";   break;
    case BuiltinKind::Sqr:    kindName = "Sqr";   break;
    case BuiltinKind::Trunc:  kindName = "Trunc"; break;
    case BuiltinKind::Round:  kindName = "Round"; break;
    case BuiltinKind::Sqrt:   kindName = "Sqrt";  break;
    case BuiltinKind::Pred:   kindName = "Pred";  break;
    case BuiltinKind::Succ:   kindName = "Succ";  break;
    case BuiltinKind::Ord:    kindName = "Ord";    break;
    case BuiltinKind::Chr:    kindName = "Chr";    break;
    case BuiltinKind::Length: kindName = "Length"; break;
    case BuiltinKind::Concat: kindName = "Concat"; break;
    case BuiltinKind::Copy:   kindName = "Copy";   break;
    case BuiltinKind::Pos:    kindName = "Pos";    break;
    case BuiltinKind::Insert: kindName = "Insert"; break;
    case BuiltinKind::Delete: kindName = "Delete"; break;
    // BUCHAR builtins (and any future language builtins using this table).
    case BuiltinKind::Print:     kindName = "Print";     break;
    // BUCHAR/1-102: `write` is print without the line end, and `flush` takes
    // nothing and answers nothing. A language whose table names neither, as
    // PASCALLI's does not, finds no entry and keeps its own typing.
    case BuiltinKind::Write:       kindName = "Write";       break;
    case BuiltinKind::FlushOutput: kindName = "FlushOutput"; break;
    case BuiltinKind::Input:     kindName = "Input";     break;
    case BuiltinKind::CastInt:   kindName = "CastInt";   break;
    case BuiltinKind::CastFloat: kindName = "CastFloat"; break;
    case BuiltinKind::CastStr:   kindName = "CastStr";   break;
    case BuiltinKind::CastBool:  kindName = "CastBool";  break;
    case BuiltinKind::MakeComplex: kindName = "MakeComplex"; break;
    case BuiltinKind::CastBigInt: kindName = "CastBigInt"; break;
    case BuiltinKind::RealPart: kindName = "RealPart"; break;
    case BuiltinKind::ImagPart: kindName = "ImagPart"; break;
    case BuiltinKind::Conjugate: kindName = "Conjugate"; break;
    case BuiltinKind::Argument: kindName = "Argument"; break;
    case BuiltinKind::AbsSquared: kindName = "AbsSquared"; break;
    case BuiltinKind::Floor:     kindName = "Floor";     break;
    case BuiltinKind::Ceil:      kindName = "Ceil";      break;
    case BuiltinKind::Pi:        kindName = "Pi";        break;
    case BuiltinKind::Euler:     kindName = "Euler";     break;
    case BuiltinKind::ImaginaryUnit: kindName = "ImaginaryUnit"; break;
    case BuiltinKind::Sin:       kindName = "Sin";       break;
    case BuiltinKind::Cos:       kindName = "Cos";       break;
    case BuiltinKind::Tan:       kindName = "Tan";       break;
    case BuiltinKind::Asin:      kindName = "Asin";      break;
    case BuiltinKind::Acos:      kindName = "Acos";      break;
    case BuiltinKind::Atan:      kindName = "Atan";      break;
    case BuiltinKind::Atan2:     kindName = "Atan2";     break;
    case BuiltinKind::Exp:       kindName = "Exp";       break;
    case BuiltinKind::Ln:        kindName = "Ln";        break;
    case BuiltinKind::Log2:      kindName = "Log2";      break;
    case BuiltinKind::Log10:     kindName = "Log10";     break;
    case BuiltinKind::Expm1:     kindName = "Expm1";     break;
    case BuiltinKind::Log1p:     kindName = "Log1p";     break;
    case BuiltinKind::Min:       kindName = "Min";       break;
    case BuiltinKind::Max:       kindName = "Max";       break;
    case BuiltinKind::Dot:       kindName = "Dot";       break;
    case BuiltinKind::Outer:     kindName = "Outer";     break;
    case BuiltinKind::Norm:      kindName = "Norm";      break;
    case BuiltinKind::Transpose: kindName = "Transpose"; break;
    case BuiltinKind::Adjoint:   kindName = "Adjoint";   break;
    case BuiltinKind::Axpy:      kindName = "Axpy";      break;
    case BuiltinKind::Hadamard:  kindName = "Hadamard";  break;
    case BuiltinKind::ScaleInto: kindName = "ScaleInto"; break;
    case BuiltinKind::DivideInto: kindName = "DivideInto"; break;
    case BuiltinKind::HadamardInto: kindName = "HadamardInto"; break;
    case BuiltinKind::FillInto: kindName = "FillInto"; break;
    case BuiltinKind::CopyInto: kindName = "CopyInto"; break;
    case BuiltinKind::SpmvInto: kindName = "SpmvInto"; break;
    case BuiltinKind::SpmvTransposeInto:
      kindName = "SpmvTransposeInto";
      break;
    case BuiltinKind::SptrsvLowerInto: kindName = "SptrsvLowerInto"; break;
    case BuiltinKind::SptrsvUnitLowerInto:
      kindName = "SptrsvUnitLowerInto";
      break;
    case BuiltinKind::SptrsvDiagonalInto:
      kindName = "SptrsvDiagonalInto";
      break;
    case BuiltinKind::SptrsvUpperInto: kindName = "SptrsvUpperInto"; break;
    case BuiltinKind::SptrsvLowerTransposeInto:
      kindName = "SptrsvLowerTransposeInto";
      break;
    case BuiltinKind::SptrsvUnitLowerTransposeInto:
      kindName = "SptrsvUnitLowerTransposeInto";
      break;
    case BuiltinKind::SptrsvDiagonalTransposeInto:
      kindName = "SptrsvDiagonalTransposeInto";
      break;
    case BuiltinKind::SptrsvUpperTransposeInto:
      kindName = "SptrsvUpperTransposeInto";
      break;
    case BuiltinKind::Ilu0Into: kindName = "Ilu0Into"; break;
    case BuiltinKind::Ic0Into: kindName = "Ic0Into"; break;
    case BuiltinKind::Ilu0ApplyInto: kindName = "Ilu0ApplyInto"; break;
    case BuiltinKind::Ic0ApplyInto: kindName = "Ic0ApplyInto"; break;
    case BuiltinKind::PermuteRows: kindName = "PermuteRows"; break;
    case BuiltinKind::PermuteColumns: kindName = "PermuteColumns"; break;
    case BuiltinKind::InversePermutation:
      kindName = "InversePermutation";
      break;
    case BuiltinKind::ScaleRows: kindName = "ScaleRows"; break;
    case BuiltinKind::ScaleColumns: kindName = "ScaleColumns"; break;
    case BuiltinKind::AxpbyInto: kindName = "AxpbyInto"; break;
    case BuiltinKind::Sum:       kindName = "Sum";       break;
    case BuiltinKind::Minimum:   kindName = "Minimum";   break;
    case BuiltinKind::Maximum:   kindName = "Maximum";   break;
    case BuiltinKind::Swap:      kindName = "Swap";      break;
    // BUCLE/RUNTIME-7 (7-K): the elementwise map family.
    case BuiltinKind::SqrtInto:  kindName = "SqrtInto";  break;
    case BuiltinKind::AbsInto:   kindName = "AbsInto";   break;
    case BuiltinKind::FloorInto: kindName = "FloorInto"; break;
    case BuiltinKind::CeilInto:  kindName = "CeilInto";  break;
    case BuiltinKind::SinInto:   kindName = "SinInto";   break;
    case BuiltinKind::CosInto:   kindName = "CosInto";   break;
    case BuiltinKind::TanInto:   kindName = "TanInto";   break;
    case BuiltinKind::AsinInto:  kindName = "AsinInto";  break;
    case BuiltinKind::AcosInto:  kindName = "AcosInto";  break;
    case BuiltinKind::AtanInto:  kindName = "AtanInto";  break;
    case BuiltinKind::ExpInto:   kindName = "ExpInto";   break;
    case BuiltinKind::LnInto:    kindName = "LnInto";    break;
    case BuiltinKind::Log10Into: kindName = "Log10Into"; break;
    case BuiltinKind::Expm1Into: kindName = "Expm1Into"; break;
    case BuiltinKind::Log1pInto: kindName = "Log1pInto"; break;
    case BuiltinKind::DirectAnalyzeInto:
      kindName = "DirectAnalyzeInto";
      break;
    case BuiltinKind::DirectFactorInto:
      kindName = "DirectFactorInto";
      break;
    case BuiltinKind::DirectSolveInto:
      kindName = "DirectSolveInto";
      break;
    case BuiltinKind::DirectRelease: kindName = "DirectRelease"; break;
    // BUCLE/RUNTIME-10. The clocks, so a language's builtinReturnTypes entry is
    // found: float for the monotonic seconds, int for the two counts.
    case BuiltinKind::MonotonicSeconds:
      kindName = "MonotonicSeconds";
      break;
    case BuiltinKind::CycleCount: kindName = "CycleCount"; break;
    case BuiltinKind::UnixMilliseconds:
      kindName = "UnixMilliseconds";
      break;
    // BUCLE/CMDLN-ARGS-1: int for the count, string for the argument.
    case BuiltinKind::ArgumentCount:  kindName = "ArgumentCount";  break;
    case BuiltinKind::ArgumentString: kindName = "ArgumentString"; break;
    // BUCHAR/1-43: int for the exit code. ProcessCapture is deliberately absent
    // from this table in every language - its result is a record the LANGUAGE
    // interns, and builtinReturnTypes resolves a name through core's builtin
    // type table, which knows no record. The language's own call hook sets it.
    case BuiltinKind::ProcessRun:     kindName = "ProcessRun";     break;
    default: break;
  }
  if (kindName.empty()) return;
  const auto& table = s.package.tables[tableName];
  if (!table.is_object() || !table.contains(kindName)) return;
  const std::string typeName = table[kindName].get<std::string>();
  // "arg0" means: inherit return type from the first argument
  if (typeName == "arg0") {
    if (argumentsField.empty()) return;
    const auto* argsHead = child_field_node(*s.currentNode, argumentsField);
    // Try ITEM-based sequence first (standard convention), then VALUE-based
    // (used by BUCHAR's ArgItemASTNode which stores the argument under "VALUE").
    auto items = collect_sequence_items(argsHead);
    const ::bucle::ast::BaseASTNode* arg0Node = nullptr;
    if (!items.empty()) {
      arg0Node = items[0];
    } else if (argsHead) {
      const ::bucle::ast::BaseASTNode* v = nullptr;
      (void)argsHead->getField("VALUE", v);
      arg0Node = v;
    }
    if (!arg0Node) return;
    auto typeIt = s.sem.resolvedType.find(arg0Node);
    if (typeIt != s.sem.resolvedType.end() && typeIt->second)
      s.sem.resolvedType[s.currentNode] = typeIt->second;
    return;
  }
  const std::string key = canonicalize_name(typeName, s.package.namePolicy.caseSensitive);
  helpers::setBuiltinType(s.sem, s.currentNode, key);
}

// PASCALLI/ARRAY-BOUNDS: the two declared bounds of an array or subrange type.
// Read through the integer-constant evaluator, so a negated literal is its
// value; before, each bound was a literal's `value` truncated to an integer,
// so `1.5` was 1 and a minus sign could not be written. A bound that is not an
// integer constant, and a range whose low bound exceeds its high one, are
// refused where they were written. False when refused.
static bool read_declared_bounds(SemOpState& s,
                                 const std::string& what,
                                 const ::bucle::ast::BaseASTNode* lowNode,
                                 const ::bucle::ast::BaseASTNode* highNode,
                                 long long& low,
                                 long long& high) {
  std::int64_t lowValue = 0;
  std::int64_t highValue = 0;
  bool ok = true;
  if (!helpers::evaluateIntegerConstant(lowNode, s.sem, lowValue)) {
    helpers::addDiagnostic(s.sem, lowNode ? lowNode : s.currentNode,
                           what + " bound must be an integer constant");
    ok = false;
  }
  if (!helpers::evaluateIntegerConstant(highNode, s.sem, highValue)) {
    helpers::addDiagnostic(s.sem, highNode ? highNode : s.currentNode,
                           what + " bound must be an integer constant");
    ok = false;
  }
  if (ok && lowValue > highValue) {
    helpers::addDiagnostic(s.sem, lowNode ? lowNode : s.currentNode,
        "empty " + (what == "array" ? std::string("array range") : what)
            + ": " + std::to_string(lowValue)
            + " is greater than " + std::to_string(highValue));
    ok = false;
  }
  low = static_cast<long long>(lowValue);
  high = static_cast<long long>(highValue);
  return ok;
}

void impl_sem_resolve_array_type_spec(SemOpState& s,
                                       const std::string& lowField,
                                       const std::string& highField,
                                       const std::string& elemField) {
  if (!s.currentNode) return;
  const Type* errorType = helpers::ensureBuiltinType(s.sem, "error");

  long long low = 0;
  long long high = 0;
  if (!read_declared_bounds(s, "array",
                            child_field_node(*s.currentNode, lowField),
                            child_field_node(*s.currentNode, highField),
                            low, high)) {
    s.sem.resolvedType[s.currentNode] = errorType;
    return;
  }

  const auto* elemNode = child_field_node(*s.currentNode, elemField);
  const Type* elemType = errorType;
  if (elemNode) {
    auto it = s.sem.resolvedType.find(elemNode);
    if (it != s.sem.resolvedType.end() && it->second) elemType = it->second;
  }

  s.sem.resolvedType[s.currentNode] =
      helpers::createArrayType(s.sem, elemType, low, high);
}

void impl_sem_resolve_array_access_type(SemOpState& s,
                                         const std::string& varField,
                                         const std::string& roleField,
                                         const std::string& indexField,
                                         bool callFunctionBase,
                                         const std::string& recordVarField) {
  if (!s.currentNode) return;
  const Type* errorType = helpers::ensureBuiltinType(s.sem, "error");
  const auto* varNode = child_field_node(*s.currentNode, varField);
  const Type* elemType = errorType;
  const Type* baseTy = nullptr;
  std::string role;
  s.currentNode->getFieldStr(roleField, role);
  bool refused = false;
  if (varNode) {
    auto symIt = s.sem.resolvedSymbol.find(varNode);
    if (symIt != s.sem.resolvedSymbol.end() && symIt->second) {
      // BUCLE/ARC-FIX-2: a Function base names its result, as it does for
      // set_type_and_category_from_symbol. `F[i] := s` inside F's body was
      // typed `error`, so it accepted any right-hand side and lowered as a
      // scalar store that neither retained the string nor released the old one.
      const Symbol* sym = symIt->second;
      baseTy = sym->declaredType;
      if (sym->kind == SymbolKind::Function && baseTy
          && baseTy->kind == TypeKind::Function && !baseTy->params.empty())
        baseTy = baseTy->params.front();
      // PASCALLI/SEM-FIX-2 (DG-SEM-FIX-2-A): outside its own body a function
      // base is called and its result indexed, and so is a function value. The
      // binding tells lowering, which stored a constant 0 for `Pair[2]` in the
      // main block. A function taking arguments has no call to make here.
      const bool function = sym->kind == SymbolKind::Function && sym->declaredType &&
                            sym->declaredType->kind == TypeKind::Function;
      const bool functionValue =
          (sym->kind == SymbolKind::Variable || sym->kind == SymbolKind::Parameter) &&
          parameterless_result(sym->declaredType);
      if (callFunctionBase &&
          ((function && !helpers::insideOwnRoutine(s.sem, s.currentNode, sym)) ||
           functionValue)) {
        if (!parameterless_result(sym->declaredType)) {
          helpers::addDiagnostic(s.sem, varNode,
              "'" + sym->name + "' takes arguments, so it can be indexed only"
              " inside its own body");
          refused = true;
        } else {
          s.sem.resolvedCall[varNode].calleeSymbol = sym;
          baseTy = parameterless_result(sym->declaredType);
        }
      }
    } else {
      // Nested access: varNode is an inner ArrayAccessASTNode, not a symbol.
      // Its resolvedType holds the array type at that level (set post-order before us).
      auto typeIt = s.sem.resolvedType.find(varNode);
      if (typeIt != s.sem.resolvedType.end()) baseTy = typeIt->second;
    }
  }
  // An element of a call's result is no variable: the store would reach a
  // temporary and be lost.
  if (callFunctionBase && !refused && role == "array_assignment_lhs") {
    if (const Symbol* callee =
            chain_call_callee(s.sem, varNode, varField, recordVarField)) {
      helpers::addDiagnostic(s.sem, varNode,
          "cannot assign to an element of the result of '" + callee->name + "'");
      refused = true;
    }
  }
  if (refused) {
    s.sem.resolvedType[s.currentNode] = errorType;
    helpers::setValueCategory(s.sem, s.currentNode, ValueCategory::Invalid);
    return;
  }
  if (baseTy && baseTy->kind == TypeKind::Reference)
    baseTy = baseTy->params.empty() ? nullptr : baseTy->params.front();
  // PASCALLI/STR-PLUS (DG-STR-PLUS-B): a string of either kind is a sequence of
  // `char`, so `s[i]` reads and writes one.
  const bool isArray = baseTy && baseTy->kind == TypeKind::Array;
  const bool isString = helpers::isStringLike(baseTy);
  if (isArray && baseTy->elementType)
    elemType = baseTy->elementType;
  else if (isString)
    elemType = helpers::ensureBuiltinType(s.sem, "char");

  // PASCALLI/STR-PLUS (DG-STR-PLUS-C): a language that names the index field
  // has every subscript checked here, before lowering (SG1). Nothing else
  // checked one, so `n[1]` of an integer and `a[1.5]` compiled, the first to a
  // silent 0. A base or index already `error` was reported where it failed.
  if (!indexField.empty()) {
    if (baseTy && baseTy->kind != TypeKind::Error && !isArray && !isString) {
      helpers::addDiagnostic(s.sem, varNode ? varNode : s.currentNode,
          "a value of type '" + baseTy->name + "' cannot be indexed");
    }
    const auto* indexNode = child_field_node(*s.currentNode, indexField);
    const Type* indexTy = resolved_type_for_node(s.sem, indexNode);
    if (indexTy && indexTy->kind != TypeKind::Error
        && !helpers::isIntegerFamilyKind(indexTy->kind)
        && indexTy->kind != TypeKind::Subrange) {
      helpers::addDiagnostic(s.sem, indexNode,
          "an index must be an integer, not '" + indexTy->name + "'");
    }
    // PASCALLI/ARRAY-BOUNDS: the index semantics knows, against the declared
    // bounds - DG-RT-J's split, whose run-time half is bucle_array_index. The
    // range is worded as that trap words it.
    std::int64_t known = 0;
    if (isArray && helpers::evaluateIntegerConstant(indexNode, s.sem, known)
        && (known < baseTy->lowBound || known > baseTy->highBound)) {
      helpers::addDiagnostic(s.sem, indexNode,
          "array index " + std::to_string(known) + " out of range ["
              + std::to_string(baseTy->lowBound) + ", "
              + std::to_string(baseTy->highBound + 1) + ")");
    }
  }
  s.sem.resolvedType[s.currentNode] = elemType;

  helpers::setValueCategory(s.sem, s.currentNode,
      (role == "array_assignment_lhs") ? ValueCategory::LValue : ValueCategory::RValue);
}

void impl_sem_resolve_record_type_spec(SemOpState& s, const std::string& fieldsField) {
  if (!s.currentNode) return;
  const Type* errorType = helpers::ensureBuiltinType(s.sem, "error");

  const auto* fieldsHead = child_field_node(*s.currentNode, fieldsField);
  const auto fieldItems  = collect_sequence_items(fieldsHead);

  std::vector<std::string> fieldNames;
  std::vector<const Type*> fieldTypes;

  for (const auto* item : fieldItems) {
    const auto* identNode = child_field_node(*item, "IDENT");
    const auto* typeNode  = child_field_node(*item, "TYPE");
    if (!identNode || !typeNode) continue;

    std::string name;
    if (!extract_identifier_like_text(*identNode, name)) continue;

    const Type* fieldType = errorType;
    auto typeIt = s.sem.resolvedType.find(typeNode);
    if (typeIt != s.sem.resolvedType.end() && typeIt->second)
      fieldType = typeIt->second;

    fieldNames.push_back(name);
    fieldTypes.push_back(fieldType);
  }

  s.sem.resolvedType[s.currentNode] =
      helpers::createRecordType(s.sem, "record", fieldNames, fieldTypes);
}

void impl_sem_resolve_field_access_type(SemOpState& s,
                                         const std::string& varField,
                                         const std::string& fieldNameField,
                                         const std::string& roleField,
                                         bool callFunctionBase,
                                         const std::string& arrayVarField) {
  if (!s.currentNode) return;
  const Type* errorType = helpers::ensureBuiltinType(s.sem, "error");

  const auto* varNode = child_field_node(*s.currentNode, varField);
  const Type* recordType = nullptr;
  std::string role;
  s.currentNode->getFieldStr(roleField, role);
  bool refused = false;

  if (varNode) {
    // Primary: variable symbol (e.g. p in p.x)
    auto symIt = s.sem.resolvedSymbol.find(varNode);
    if (symIt != s.sem.resolvedSymbol.end() && symIt->second) {
      // PASCALLI/FIELD-INDEX: a function base is handled as the subscript's is
      // in impl_sem_resolve_array_access_type - its result inside its own body,
      // where `F.x := v` was typed `error` and stored nothing, and outside it a
      // call semantics binds and lowering makes.
      const Symbol* sym = symIt->second;
      recordType = sym->declaredType;
      if (sym->kind == SymbolKind::Function && recordType
          && recordType->kind == TypeKind::Function && !recordType->params.empty())
        recordType = recordType->params.front();
      const bool function = sym->kind == SymbolKind::Function && sym->declaredType &&
                            sym->declaredType->kind == TypeKind::Function;
      const bool functionValue =
          (sym->kind == SymbolKind::Variable || sym->kind == SymbolKind::Parameter) &&
          parameterless_result(sym->declaredType);
      if (callFunctionBase &&
          ((function && !helpers::insideOwnRoutine(s.sem, s.currentNode, sym)) ||
           functionValue)) {
        if (!parameterless_result(sym->declaredType)) {
          helpers::addDiagnostic(s.sem, varNode,
              "'" + sym->name + "' takes arguments, so a field of its result can"
              " be selected only inside its own body");
          refused = true;
        } else {
          s.sem.resolvedCall[varNode].calleeSymbol = sym;
          recordType = parameterless_result(sym->declaredType);
        }
      }
    }
    // Fallback: inner FieldAccessASTNode (chained access p.inner.x)
    if (!recordType || recordType->kind == TypeKind::Error) {
      auto typeIt = s.sem.resolvedType.find(varNode);
      if (typeIt != s.sem.resolvedType.end() && typeIt->second)
        recordType = typeIt->second;
    }
  }
  // A field of a call's result is no variable: the store would reach a
  // temporary and be lost.
  if (callFunctionBase && !refused && role == "field_assignment_lhs") {
    if (const Symbol* callee =
            chain_call_callee(s.sem, varNode, varField, arrayVarField)) {
      helpers::addDiagnostic(s.sem, varNode,
          "cannot assign to a field of the result of '" + callee->name + "'");
      refused = true;
    }
  }
  if (refused) {
    s.sem.resolvedType[s.currentNode] = errorType;
    helpers::setValueCategory(s.sem, s.currentNode, ValueCategory::Invalid);
    return;
  }

  // PASCALLI/SEM-FIX-4: a field the base does not have is reported at its name
  // (SG1). Typed `error` and unreported, `r.nosuch := v` stored nothing and a
  // read reached lowering. A base already `error` was reported where it failed.
  const Type* fieldType = errorType;
  const auto* fieldNameNode = child_field_node(*s.currentNode, fieldNameField);
  std::string fieldName;
  if (recordType && recordType->kind != TypeKind::Error && fieldNameNode &&
      extract_identifier_like_text(*fieldNameNode, fieldName)) {
    const Type* ft = recordType->kind == TypeKind::Record
                         ? helpers::getRecordFieldType(recordType, fieldName)
                         : nullptr;
    if (ft)
      fieldType = ft;
    else
      helpers::addDiagnostic(s.sem, fieldNameNode,
          "a value of type '" + recordType->name + "' has no field '" + fieldName + "'");
  }

  s.sem.resolvedType[s.currentNode] = fieldType;

  helpers::setValueCategory(s.sem, s.currentNode,
      (role == "field_assignment_lhs") ? ValueCategory::LValue : ValueCategory::RValue);
}

void impl_sem_resolve_pointer_type_spec(SemOpState& s, const std::string& elementField) {
  if (!s.currentNode) return;
  const Type* errorType = helpers::ensureBuiltinType(s.sem, "error");
  const auto* elemNode = child_field_node(*s.currentNode, elementField);
  const Type* pointeeType = errorType;
  if (elemNode) {
    auto it = s.sem.resolvedType.find(elemNode);
    if (it != s.sem.resolvedType.end() && it->second)
      pointeeType = it->second;
  }
  s.sem.resolvedType[s.currentNode] = helpers::createPointerType(s.sem, pointeeType);
}

void impl_sem_resolve_deref_type(SemOpState& s,
                                  const std::string& ptrField,
                                  const std::string& roleField,
                                  bool callFunctionBase) {
  if (!s.currentNode) return;
  const Type* errorType = helpers::ensureBuiltinType(s.sem, "error");
  const auto* ptrNode = child_field_node(*s.currentNode, ptrField);
  const Type* pointerType = nullptr;
  bool leftToCallRules = false;

  if (ptrNode) {
    // Primary: pointer variable symbol (e.g. p in p^)
    auto symIt = s.sem.resolvedSymbol.find(ptrNode);
    if (symIt != s.sem.resolvedSymbol.end() && symIt->second) {
      // PASCALLI/SEM-FIX-9: a function operand names its result, as a
      // subscript or field base does: the result variable inside its own body,
      // its call's result outside. Typed as the function, `writeln(GetP^)` was
      // typed `error` and reached lowering with no writer. One that takes
      // arguments outside its body has no call to make here; the language's
      // call rules report it. A function value is called only when the
      // language asks; its operand is typed as the result, so lowering calls it.
      const Symbol* sym = symIt->second;
      pointerType = sym->declaredType;
      const bool function = sym->kind == SymbolKind::Function && pointerType &&
                            pointerType->kind == TypeKind::Function &&
                            !pointerType->params.empty();
      if (function && (parameterless_result(pointerType) ||
                       helpers::insideOwnRoutine(s.sem, s.currentNode, sym)))
        pointerType = pointerType->params.front();
      else if (function)
        leftToCallRules = true;
      else if (callFunctionBase &&
               (sym->kind == SymbolKind::Variable || sym->kind == SymbolKind::Parameter) &&
               parameterless_result(pointerType)) {
        pointerType = parameterless_result(pointerType);
        s.sem.resolvedType[ptrNode] = pointerType;
      }
    }
    // Fallback: inner DereferenceASTNode (future chaining support)
    if (!pointerType || pointerType->kind == TypeKind::Error) {
      auto typeIt = s.sem.resolvedType.find(ptrNode);
      if (typeIt != s.sem.resolvedType.end() && typeIt->second)
        pointerType = typeIt->second;
    }
  }

  const Type* pointeeType = errorType;
  if (pointerType && pointerType->kind == TypeKind::Pointer)
    pointeeType = helpers::getPointeeType(pointerType);
  // PASCALLI/SEM-FIX-8: only a pointer can be dereferenced. Anything else is
  // reported here, at the '^', and typed `error` so no later check repeats it,
  // rather than reaching lowering with no writer or store for the result. An
  // operand already `error`, or with no type, was reported where it failed.
  // `Cell^` of a function missing its arguments is reported once, by the call
  // rules. A function value that is not called is no pointer.
  else if (pointerType && pointerType->kind != TypeKind::Error && !leftToCallRules)
    helpers::addDiagnostic(s.sem, s.currentNode,
        "a value of type '" + pointerType->name + "' cannot be dereferenced");
  if (!pointeeType) pointeeType = errorType;

  s.sem.resolvedType[s.currentNode] = pointeeType;

  std::string role;
  s.currentNode->getFieldStr(roleField, role);
  helpers::setValueCategory(s.sem, s.currentNode,
      (role == "deref_lhs") ? ValueCategory::LValue : ValueCategory::RValue);
}

void impl_sem_resolve_address_of_type(SemOpState& s, const std::string& varField) {
  if (!s.currentNode) return;
  const Type* errorType = helpers::ensureBuiltinType(s.sem, "error");
  const auto* varNode = child_field_node(*s.currentNode, varField);
  const Type* varType = errorType;
  if (varNode) {
    auto symIt = s.sem.resolvedSymbol.find(varNode);
    const Symbol* sym = symIt != s.sem.resolvedSymbol.end() ? symIt->second : nullptr;
    // PASCALLI/LOWER-FIX-3: only a variable has storage to point at. Anything
    // else is refused here, typed `error` so no later check repeats it, rather
    // than reaching lowering, which can take only a variable's address. It is
    // reported at the name, which carries the operand's source position. A
    // name bound to nothing is reported as unknown by the language, so it is
    // typed `error` too, not a pointer that an assignment would refuse again.
    if (!sym) {
      s.sem.resolvedType[s.currentNode] = errorType;
      helpers::setValueCategory(s.sem, s.currentNode, ValueCategory::RValue);
      return;
    }
    if (sym->kind != SymbolKind::Variable && sym->kind != SymbolKind::Parameter) {
      helpers::addDiagnostic(s.sem, varNode,
          "cannot take the address of " + symbol_noun(s.sem, *sym) + " '" +
          sym->name + "'; only a variable has an address");
      s.sem.resolvedType[s.currentNode] = errorType;
      helpers::setValueCategory(s.sem, s.currentNode, ValueCategory::RValue);
      return;
    }
    if (sym->declaredType)
      varType = sym->declaredType;
  }
  s.sem.resolvedType[s.currentNode] = helpers::createPointerType(s.sem, varType);
  helpers::setValueCategory(s.sem, s.currentNode, ValueCategory::RValue);
}

void impl_sem_resolve_nil_literal_type(SemOpState& s) {
  if (!s.currentNode) return;
  const Type* voidType = helpers::ensureBuiltinType(s.sem, "void");
  s.sem.resolvedType[s.currentNode] = helpers::createPointerType(s.sem, voidType);
  helpers::setValueCategory(s.sem, s.currentNode, ValueCategory::RValue);
}

// PASCALLI/GRAMMAR-FIX-3: the operand of `new` or `dispose` is a name or a
// selector chain whose outermost link is an lvalue, `new(c^.next)`. A name is
// typed by its symbol, as it always was; a chain by the type semantics
// resolved for that link. Nothing is checked for a name bound to nothing or a
// chain already `error`: each was reported where it failed.
static void check_pointer_operand(SemOpState& s, const std::string& ptrVarField,
                                  const char* message) {
  if (!s.currentNode) return;
  const auto* ptrVarNode = child_field_node(*s.currentNode, ptrVarField);
  if (!ptrVarNode) return;
  const Type* ty = nullptr;
  auto symIt = s.sem.resolvedSymbol.find(ptrVarNode);
  if (symIt != s.sem.resolvedSymbol.end()) {
    if (!symIt->second) return;
    ty = symIt->second->declaredType;
  } else {
    auto typeIt = s.sem.resolvedType.find(ptrVarNode);
    if (typeIt == s.sem.resolvedType.end() || !typeIt->second ||
        typeIt->second->kind == TypeKind::Error)
      return;
    ty = typeIt->second;
  }
  if (!ty || ty->kind != TypeKind::Pointer)
    helpers::addDiagnostic(s.sem, ptrVarNode, message);
}

void impl_sem_resolve_new_stmt(SemOpState& s, const std::string& ptrVarField) {
  check_pointer_operand(s, ptrVarField, "new() argument must be a pointer variable");
}

void impl_sem_resolve_dispose_stmt(SemOpState& s, const std::string& ptrVarField) {
  check_pointer_operand(s, ptrVarField, "dispose() argument must be a pointer variable");
}

void impl_sem_declare_enum_values(SemOpState& s, const std::string& valuesField) {
  if (!s.currentNode || !s.enclosingScope) return;
  const auto* valuesHead = child_field_node(*s.currentNode, valuesField);
  const auto items = collect_sequence_items(valuesHead);
  for (const auto* item : items) {
    const auto* identNode = child_field_node(*item, "IDENT");
    if (!identNode) continue;
    std::string name;
    if (!extract_identifier_like_text(*identNode, name)) continue;
    const auto* sym = helpers::declareSymbol(s.sem, s.enclosingScope,
        SymbolKind::Constant, name, identNode, /*isMutable=*/false, s.package);
    if (sym)
      s.sem.resolvedSymbol[identNode] = sym;
  }
}

void impl_sem_resolve_enum_type_spec(SemOpState& s, const std::string& valuesField) {
  if (!s.currentNode) return;
  const auto* valuesHead = child_field_node(*s.currentNode, valuesField);
  const auto items = collect_sequence_items(valuesHead);

  std::vector<std::string> valueNames;
  valueNames.reserve(items.size());
  for (const auto* item : items) {
    const auto* identNode = child_field_node(*item, "IDENT");
    if (!identNode) continue;
    std::string name;
    if (!extract_identifier_like_text(*identNode, name)) continue;
    valueNames.push_back(name);
  }

  auto* enumType = helpers::createEnumType(s.sem, "enum", valueNames);
  s.sem.resolvedType[s.currentNode] = enumType;

  // Fill in type and ordinal const value on each registered symbol.
  for (std::size_t i = 0; i < items.size() && i < valueNames.size(); ++i) {
    const auto* identNode = child_field_node(*items[i], "IDENT");
    if (!identNode) continue;
    auto symIt = s.sem.resolvedSymbol.find(identNode);
    if (symIt == s.sem.resolvedSymbol.end() || !symIt->second) continue;
    const_cast<Symbol*>(symIt->second)->declaredType = enumType;
    ConstValue cv;
    cv.kind = ConstValue::Kind::Int;
    cv.intValue = static_cast<long long>(i);
    s.sem.constValue[identNode] = cv;
  }
}

void impl_sem_resolve_subrange_type_spec(SemOpState& s,
                                          const std::string& lowField,
                                          const std::string& highField) {
  if (!s.currentNode) return;

  long long low = 0;
  long long high = 0;
  if (!read_declared_bounds(s, "subrange",
                            child_field_node(*s.currentNode, lowField),
                            child_field_node(*s.currentNode, highField),
                            low, high)) {
    s.sem.resolvedType[s.currentNode] =
        helpers::ensureBuiltinType(s.sem, "error");
    return;
  }

  const Type* baseType = helpers::ensureBuiltinType(s.sem, "integer");
  s.sem.resolvedType[s.currentNode] =
      helpers::createSubrangeType(s.sem, baseType, low, high);
}

void impl_sem_resolve_set_type_spec(SemOpState& s, const std::string& elementTypeField) {
  if (!s.currentNode) return;
  const auto* elemNode = child_field_node(*s.currentNode, elementTypeField);
  const Type* elemTy = resolved_type_for_node(s.sem, elemNode);
  if (!elemTy) elemTy = helpers::ensureBuiltinType(s.sem, "error");
  long long low = 0, high = 255;
  switch (elemTy->kind) {
    case TypeKind::Char:     low = 0; high = 255; break;
    case TypeKind::Boolean:  low = 0; high = 1;   break;
    case TypeKind::Byte:     low = 0; high = 255; break;
    case TypeKind::Enum:     low = 0; high = static_cast<long long>(elemTy->enumValues.size()) - 1; break;
    case TypeKind::Subrange: low = elemTy->subrangeLow; high = elemTy->subrangeHigh; break;
    default:                 low = 0; high = 255; break;
  }
  s.sem.resolvedType[s.currentNode] = helpers::ensureSetType(s.sem, elemTy, low, high);
}

void impl_sem_resolve_set_literal_type(SemOpState& s, const std::string& elementsField) {
  if (!s.currentNode) return;
  const auto* elemsHead = child_field_node(*s.currentNode, elementsField);
  const ::bucle::ast::BaseASTNode* firstElem = nullptr;
  if (elemsHead) elemsHead->getField("ITEM", firstElem);
  const Type* setTy = nullptr;
  if (!firstElem) {
    setTy = helpers::ensureBuiltinType(s.sem, "error");
  } else {
    const Type* elemTy = resolved_type_for_node(s.sem, firstElem);
    if (!elemTy || elemTy->kind == TypeKind::Error)
      elemTy = helpers::ensureBuiltinType(s.sem, "error");
    long long low = 0, high = 255;
    if (elemTy->kind == TypeKind::Subrange) {
      low = elemTy->subrangeLow; high = elemTy->subrangeHigh;
    } else if (elemTy->kind == TypeKind::Enum) {
      high = static_cast<long long>(elemTy->enumValues.size()) - 1;
    } else if (elemTy->kind == TypeKind::Boolean) {
      high = 1;
    } else if (elemTy->kind == TypeKind::Byte) {
      high = 255;
    }
    setTy = (elemTy->kind == TypeKind::Error)
        ? elemTy : helpers::ensureSetType(s.sem, elemTy, low, high);
  }
  s.sem.resolvedType[s.currentNode] = setTy;
}

void impl_sem_resolve_set_element_range_type(SemOpState& s, const std::string& lowField) {
  if (!s.currentNode) return;
  const auto* lowNode = child_field_node(*s.currentNode, lowField);
  if (!lowNode) return;
  const Type* ty = resolved_type_for_node(s.sem, lowNode);
  if (ty) s.sem.resolvedType[s.currentNode] = ty;
}

void impl_sem_validate_assignment_lhs(SemOpState& s, const std::string& lhsField,
                                      const std::string& elementBaseField,
                                      const std::string& fieldBaseField,
                                      const std::string& dereferenceField) {
  if (!s.currentNode) return;
  const auto* lhsNode = child_field_node(*s.currentNode, lhsField);
  if (!lhsNode) return;
  // PASCALLI/SEM-FIX-10: an element or a field of a const parameter is part of
  // it, so a store to one is refused as one to the parameter is, at its name;
  // what a pointer points at is not, so a chain crossing a dereference is
  // accepted. A chain rooted in a call's result is reported where it is typed.
  if (!s.sem.resolvedSymbol.count(lhsNode) &&
      (!elementBaseField.empty() || !fieldBaseField.empty())) {
    const auto* node = lhsNode;
    while (node && !s.sem.resolvedSymbol.count(node)) {
      if (s.sem.resolvedCall.count(node)) return;
      if (!dereferenceField.empty() && child_field_node(*node, dereferenceField))
        return;
      const auto* base = elementBaseField.empty()
                             ? nullptr : child_field_node(*node, elementBaseField);
      if (!base && !fieldBaseField.empty())
        base = child_field_node(*node, fieldBaseField);
      node = base;
    }
    if (!node) return;
    const Symbol* root = s.sem.resolvedSymbol.find(node)->second;
    if (root && root->paramMode == ParamMode::Const) {
      helpers::addDiagnostic(s.sem, node,
          "cannot assign to 'const' parameter '" + root->name + "'");
      s.sem.resolvedType[lhsNode] = helpers::ensureBuiltinType(s.sem, "error");
    }
    return;
  }
  auto catIt = s.sem.valueCategory.find(lhsNode);
  if (catIt == s.sem.valueCategory.end() || catIt->second == ValueCategory::LValue) return;
  auto symIt = s.sem.resolvedSymbol.find(lhsNode);
  if (symIt == s.sem.resolvedSymbol.end() || !symIt->second) return;
  const Symbol* sym = symIt->second;
  if (sym->paramMode == ParamMode::Const) {
    helpers::addDiagnostic(s.sem, lhsNode,
        "cannot assign to 'const' parameter '" + sym->name + "'");
    s.sem.resolvedType[lhsNode] = helpers::ensureBuiltinType(s.sem, "error");
  }
}

void impl_sem_validate_assignment_types(SemOpState& s,
                                         const std::string& lhsField,
                                         const std::string& rhsField) {
  if (!s.currentNode) return;
  const auto* lhsNode = child_field_node(*s.currentNode, lhsField);
  const auto* rhsNode = child_field_node(*s.currentNode, rhsField);
  if (!lhsNode || !rhsNode) return;

  auto lhsTypeIt = s.sem.resolvedType.find(lhsNode);
  auto rhsTypeIt = s.sem.resolvedType.find(rhsNode);
  if (lhsTypeIt == s.sem.resolvedType.end() || !lhsTypeIt->second) return;
  if (rhsTypeIt == s.sem.resolvedType.end() || !rhsTypeIt->second) return;

  const Type* lhsTy = lhsTypeIt->second;
  const Type* rhsTy = rhsTypeIt->second;
  if (lhsTy->kind == TypeKind::Error || rhsTy->kind == TypeKind::Error) return;

  // Lossy narrowing: real value assigned to an integer slot.
  // Pascal requires an explicit conversion (trunc, round, etc.).
  if (lhsTy->kind == TypeKind::Integer && rhsTy->kind == TypeKind::Real) {
    helpers::addDiagnostic(s.sem, rhsNode,
        "type mismatch: cannot assign 'real' to 'integer' without explicit conversion");
    s.sem.resolvedType[rhsNode] = helpers::ensureBuiltinType(s.sem, "error");
  }
}

void impl_sem_validate_callee_is_procedure(SemOpState& s, const std::string& calleeField) {
  if (!s.currentNode) return;
  const auto* calleeNode = child_field_node(*s.currentNode, calleeField);
  if (!calleeNode) return;
  auto symIt = s.sem.resolvedSymbol.find(calleeNode);
  if (symIt == s.sem.resolvedSymbol.end() || !symIt->second) return;
  const Symbol* sym = symIt->second;
  if (sym->kind == SymbolKind::Procedure ||
      sym->kind == SymbolKind::Function  ||
      sym->kind == SymbolKind::Builtin)  return;
  // Accept proc-var: Variable or Parameter whose declared type is Procedure/Function.
  if ((sym->kind == SymbolKind::Variable || sym->kind == SymbolKind::Parameter) &&
      sym->declaredType &&
      (sym->declaredType->kind == TypeKind::Procedure ||
       sym->declaredType->kind == TypeKind::Function)) return;
  std::string calleeName;
  calleeNode->getFieldStr("identifier", calleeName);
  helpers::addDiagnostic(s.sem, calleeNode,
      "'" + calleeName + "' is not a procedure");
  s.sem.resolvedType[s.currentNode] = helpers::ensureBuiltinType(s.sem, "error");
}

void impl_sem_validate_call_arguments(SemOpState& s,
                                       const std::string& calleeField,
                                       const std::string& argumentsField,
                                       const std::string& argumentItemField,
                                       bool allowNumericWidening,
                                       bool diagnoseArity,
                                       const std::string& elementBaseField,
                                       const std::string& fieldBaseField,
                                       const std::string& dereferenceField) {
  if (!s.currentNode) return;
  // Skip builtin calls — they have no paramModes
  if (s.sem.resolvedCall.count(s.currentNode)) return;

  const auto* calleeNode = child_field_node(*s.currentNode, calleeField);
  if (!calleeNode) return;
  auto symIt = s.sem.resolvedSymbol.find(calleeNode);
  if (symIt == s.sem.resolvedSymbol.end() || !symIt->second) return;
  const Type* declType = symIt->second->declaredType;
  if (!declType || (declType->kind != TypeKind::Function &&
                    declType->kind != TypeKind::Procedure))
    return;

  const auto* argsHead = child_field_node(*s.currentNode, argumentsField);
  const auto argNodes = collect_sequence_items(argsHead, argumentItemField);
  const Type* errorType = helpers::ensureBuiltinType(s.sem, "error");
  const std::size_t expectedCount = declType->paramModes.size();
  if (diagnoseArity && argNodes.size() != expectedCount) {
    helpers::addDiagnostic(
        s.sem, s.currentNode,
        "call to '" + symIt->second->name + "' expects " +
            std::to_string(expectedCount) + " argument(s), but " +
            std::to_string(argNodes.size()) + " provided");
    s.sem.resolvedType[s.currentNode] = errorType;
    return;
  }
  // For Function types, params[0] is the return type, so param types start at [1].
  const std::size_t paramTypeOffset =
      (declType->kind == TypeKind::Function) ? std::size_t{1} : std::size_t{0};

  for (std::size_t i = 0; i < argNodes.size() && i < declType->paramModes.size(); ++i) {
    const ParamMode pm = declType->paramModes[i];
    const auto* argNode = argNodes[i];

    // PASCALLI/SEM-FIX-2: a function variable a language types as its call's
    // result is still the variable where a function parameter takes it, so it
    // gets its function type back; where a `var` parameter of another type
    // takes it, it is a call's result and no variable.
    const Type* paramType = paramTypeOffset + i < declType->params.size()
                                ? declType->params[paramTypeOffset + i] : nullptr;
    auto argSymIt = s.sem.resolvedSymbol.find(argNode);
    const Symbol* argSym =
        argSymIt != s.sem.resolvedSymbol.end() ? argSymIt->second : nullptr;
    const bool calledValue =
        argSym &&
        (argSym->kind == SymbolKind::Variable || argSym->kind == SymbolKind::Parameter) &&
        parameterless_result(argSym->declaredType) &&
        resolved_type_for_node(s.sem, argNode) != argSym->declaredType;
    const bool takesRoutine = paramType && (paramType->kind == TypeKind::Function ||
                                            paramType->kind == TypeKind::Procedure);
    // PASCALLI/SEM-FIX-7 (DG-SEM-FIX-7-A): a called value stays its call when
    // only the call's result has the parameter's type, so `Apply(mk, 5)` of a
    // `mk: function: TFunc` passes what mk returns.
    const bool resultTakesRoutine =
        calledValue && takesRoutine &&
        !helpers::areTypesStructurallyEquivalent(paramType, argSym->declaredType) &&
        helpers::areTypesStructurallyEquivalent(
            paramType, parameterless_result(argSym->declaredType));
    if (calledValue && takesRoutine && !resultTakesRoutine)
      s.sem.resolvedType[argNode] = argSym->declaredType;

    // --- LValue check for var/out ---
    // PASCALLI/LOWER-FIX-6: an element or a field of a variable, and what a
    // pointer points at, are variables too. Their reads are RValues, so `IncI(a[1])`,
    // `IncI(r.n)` and `IncI(p^)` were refused; lowering already passes the
    // address each access records.
    if (pm == ParamMode::Reference || pm == ParamMode::Out) {
      auto catIt = s.sem.valueCategory.find(argNode);
      const Type* argTy = resolved_type_for_node(s.sem, argNode);
      // PASCALLI/SEM-FIX-8: an argument already `error` was reported where it
      // failed, as `Bump(n^)` of an integer `n` is at its '^'.
      if (argTy && argTy->kind == TypeKind::Error) continue;
      const bool isLValue = ((catIt != s.sem.valueCategory.end() &&
                              catIt->second == ValueCategory::LValue) &&
                             !(calledValue && !takesRoutine)) ||
                            (!argSym && argTy && argTy->kind != TypeKind::Error &&
                             selector_names_variable(s.sem, argNode, elementBaseField,
                                                     fieldBaseField, dereferenceField));
      if (!isLValue) {
        const char* modeStr = (pm == ParamMode::Reference) ? "var" : "out";
        helpers::addDiagnostic(s.sem, argNode,
            std::string("argument ") + std::to_string(i + 1) +
            " must be a variable ('" + modeStr + "' parameter)");
        s.sem.resolvedType[argNode] = errorType;
        continue;
      }
    }

    // --- Type compatibility check ---
    const std::size_t typeIdx = paramTypeOffset + i;
    if (typeIdx < declType->params.size()) {
      const Type* expectedType = declType->params[typeIdx];
      auto argTypeIt = s.sem.resolvedType.find(argNode);
      const Type* argType = (argTypeIt != s.sem.resolvedType.end())
                            ? argTypeIt->second : nullptr;
      const bool exactTypeRequired =
          pm == ParamMode::Reference || pm == ParamMode::Out;
      // PASCALLI/VAR-FUNC-FIX-1: a routine passed by value to a routine
      // parameter must have that parameter's signature, as one assigned to a
      // routine variable must. Before, any function or procedure was admitted
      // wherever any routine was expected, and a routine variable of another
      // signature was never compared at all, so `Apply2(Half)` passed a
      // one-parameter function that the callee then called with two. A named
      // subprogram a language types as its call's result is compared by its
      // declared type; whether a call of it is refused stays the language's.
      const auto isRoutine = [](const Type* t) {
        return t && (t->kind == TypeKind::Function || t->kind == TypeKind::Procedure);
      };
      const Type* routineArg = nullptr;
      if (takesRoutine && !exactTypeRequired && argType &&
          argType->kind != TypeKind::Error) {
        if (isRoutine(argType))
          routineArg = argType;
        else if (argSym && (argSym->kind == SymbolKind::Function ||
                            argSym->kind == SymbolKind::Procedure) &&
                 isRoutine(argSym->declaredType))
          routineArg = argSym->declaredType;
      }
      if (routineArg) {
        if (!helpers::areTypesStructurallyEquivalent(expectedType, routineArg)) {
          helpers::addKeyedDiagnostic(s.sem, argNode,
              "sem.call-argument-type-mismatch",
              std::string("argument ") + std::to_string(i + 1) +
              " type mismatch: " +
              (argSym ? "'" + argSym->name + "'" : std::string("the routine")) +
              " does not have the signature of its '" +
              spellType(s.sem, expectedType) + "' parameter");
          s.sem.resolvedType[argNode] = errorType;
        }
      } else if (expectedType && argType &&
          expectedType->kind != TypeKind::Error && argType->kind != TypeKind::Error &&
          (expectedType->kind != argType->kind ||
           (exactTypeRequired && expectedType != argType))) {
        bool compatible = false;
        const bool byValue = pm == ParamMode::Value || pm == ParamMode::Const ||
                             pm == ParamMode::Copy;
        // The by-value representation changes a parameter of type `target`
        // admits at the boundary.
        const auto admitsByValue = [&](const Type* target) {
          if (!byValue || exactTypeRequired || !target) return false;
          // A by-value string parameter (Value/Const, or Copy — the independent
          // checked-copy mode) accepts any string-like argument; the callee owns a
          // distinct copy, so a cross-representation (ARC/literal → fixed) or
          // cross-capacity source is materialised at the boundary.
          if (helpers::isStringLike(target) && helpers::isStringLike(argType))
            return true;
          // PASCALLI/ARRAY-BOUNDS: a subrange and an integer pass to each other
          // by value, as they assign; lowering checks a value entering a
          // subrange parameter at the call. Before, either direction was
          // refused, so `Show(5)` could not call `Show(x: TDigit)`.
          if ((target->kind == TypeKind::Subrange &&
               (helpers::isIntegerFamilyKind(argType->kind) ||
                argType->kind == TypeKind::Subrange)) ||
              (argType->kind == TypeKind::Subrange &&
               helpers::isIntegerFamilyKind(target->kind)))
            return true;
          // A by-value numeric argument may widen into its parameter when the
          // language allows it; narrowing still requires an explicit conversion.
          // A by-reference parameter aliases the caller's storage, so no
          // representation change may happen at the boundary.
          if (!allowNumericWidening) return false;
          // BUCHAR/5-38: every machine integer widens into an arbitrary-
          // precision parameter; lowering converts it at the call.
          if (target->kind == TypeKind::BigInt &&
              helpers::isIntegerFamilyKind(argType->kind))
            return true;
          // BUCHAR/1-96 (DG-1-96-C): and a `char` fills a `string` parameter
          // as the one-character string, which lowering builds at the call.
          if (target->kind == TypeKind::String &&
              argType->kind == TypeKind::Char)
            return true;
          const auto isNum = [](TypeKind k) {
            return k == TypeKind::Integer || k == TypeKind::Real
                || k == TypeKind::Longword || k == TypeKind::Byte
                || k == TypeKind::Shortint || k == TypeKind::Word
                || k == TypeKind::Complex;
          };
          // BUCHAR/1-3B: the direction is the lattice's question, not a pair of
          // Real comparisons. The kind allowlist above still gates which types
          // participate — `domainOf` also classifies quantities, chars and enums,
          // whose parameter rules belong to their own checks — while the lattice
          // decides which way the widening runs. For Integer and Real this is
          // exactly the rule it replaces; it additionally admits int and real
          // arguments to a complex parameter and refuses the reverse.
          return isNum(target->kind) && isNum(argType->kind) &&
                 domainWidensTo(domainOf(argType), domainOf(target));
        };
        if (admitsByValue(expectedType)) compatible = true;
        // BUCHAR/1-83 (DG-1-83-A): a by-value tagged-union parameter boxes its
        // argument as an initializer does, so it admits whatever one of its
        // alternatives would. Which alternative is selected stays the
        // language's question, decided by its finer argument check.
        if (byValue && !exactTypeRequired &&
            expectedType->kind == TypeKind::TaggedUnion) {
          for (const Type* alternative : expectedType->params) {
            if (alternative && (alternative->kind == argType->kind ||
                                admitsByValue(alternative)))
              compatible = true;
          }
        }
        if (!compatible) {
          // var/out: exact type required.  value/const: type mismatch is also an error
          // in Pascalli (no implicit coercion for now). Both types are named
          // as the language writes them (BUCLE/TYPE-SPELL-1).
          helpers::addKeyedDiagnostic(s.sem, argNode,
              "sem.call-argument-type-mismatch",
              std::string("argument ") + std::to_string(i + 1) +
              " type mismatch: '" + spellType(s.sem, argType) +
              "' cannot be passed as '" + spellType(s.sem, expectedType) + "'");
          s.sem.resolvedType[argNode] = errorType;
        }
      }
      // PASCALLI/ARRAY-BOUNDS: a value semantics knows, passed to a subrange
      // parameter, against its range; lowering checks every other value.
      std::int64_t known = 0;
      if (expectedType && expectedType->kind == TypeKind::Subrange &&
          !exactTypeRequired &&
          helpers::evaluateIntegerConstant(argNode, s.sem, known) &&
          (known < expectedType->subrangeLow ||
           known > expectedType->subrangeHigh)) {
        helpers::addDiagnostic(s.sem, argNode,
            std::string("argument ") + std::to_string(i + 1) + ": subrange value "
                + std::to_string(known) + " out of range ["
                + std::to_string(expectedType->subrangeLow) + ", "
                + std::to_string(expectedType->subrangeHigh) + "]");
      }
    }
  }
}

} // namespace bucle::sem::ops
