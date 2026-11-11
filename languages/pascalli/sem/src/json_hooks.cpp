// =============================================
// File: languages\pascalli\sem\src\json_hooks.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
//
// Language-specific semantic hook implementations.
// Generated passes.cpp calls these for logic that parametric opcodes cannot express.

#include <bucle/langs/pascalli/sem/json_hooks.hpp>

#include <bucle/compiler/sem/hook_registry.hpp>
#include <bucle/compiler/sem/ops/sem_ops.hpp>
#include <bucle/compiler/sem/helpers.hpp>
#include <bucle/compiler/sem/names.hpp>
#include <bucle/compiler/sem/package.hpp>
#include <bucle/compiler/sem/scope.hpp>
#include <bucle/compiler/sem/symbol.hpp>
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>
#include <bucle/langs/pascalli/sem/package.hpp>

#include <charconv>
#include <cmath>
#include <cstdint>
#include <initializer_list>
#include <limits>
#include <string>
#include <unordered_set>
#include <vector>

namespace bucle::langs::pascalli::sem {
namespace {

static bool checked_add(std::int64_t lhs, std::int64_t rhs,
                        std::int64_t& result) {
  if ((rhs > 0 && lhs > std::numeric_limits<std::int64_t>::max() - rhs) ||
      (rhs < 0 && lhs < std::numeric_limits<std::int64_t>::min() - rhs))
    return false;
  result = lhs + rhs;
  return true;
}

static bool checked_sub(std::int64_t lhs, std::int64_t rhs,
                        std::int64_t& result) {
  if ((rhs > 0 && lhs < std::numeric_limits<std::int64_t>::min() + rhs) ||
      (rhs < 0 && lhs > std::numeric_limits<std::int64_t>::max() + rhs))
    return false;
  result = lhs - rhs;
  return true;
}

static bool checked_mul(std::int64_t lhs, std::int64_t rhs,
                        std::int64_t& result) {
  if (lhs == 0 || rhs == 0) {
    result = 0;
    return true;
  }
  if ((lhs == -1 && rhs == std::numeric_limits<std::int64_t>::min()) ||
      (rhs == -1 && lhs == std::numeric_limits<std::int64_t>::min()))
    return false;
  if (lhs > 0) {
    if ((rhs > 0 && lhs > std::numeric_limits<std::int64_t>::max() / rhs) ||
        (rhs < 0 && rhs < std::numeric_limits<std::int64_t>::min() / lhs))
      return false;
  } else {
    if ((rhs > 0 && lhs < std::numeric_limits<std::int64_t>::min() / rhs) ||
        (rhs < 0 && lhs < std::numeric_limits<std::int64_t>::max() / rhs))
      return false;
  }
  result = lhs * rhs;
  return true;
}

static const ::bucle::sem::ConstValue* const_value_for_identifier(
    const ::bucle::ast::BaseASTNode* node,
    const ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* scope) {
  auto valueIt = sem.constValue.find(node);
  if (valueIt != sem.constValue.end()) return &valueIt->second;

  const ::bucle::sem::Symbol* symbol = nullptr;
  auto symbolIt = sem.resolvedSymbol.find(node);
  if (symbolIt != sem.resolvedSymbol.end()) symbol = symbolIt->second;

  if (!symbol && scope) {
    std::string name;
    node->getFieldStr("identifier", name);
    const std::string key =
        ::bucle::sem::canonicalize_name(name, sem.identifiersCaseSensitive);
    auto scopeIt = scope->names.find(key);
    if (scopeIt != scope->names.end()) symbol = scopeIt->second;
  }
  if (!symbol || symbol->kind != ::bucle::sem::SymbolKind::Constant ||
      !symbol->declNode)
    return nullptr;

  valueIt = sem.constValue.find(symbol->declNode);
  return valueIt != sem.constValue.end() ? &valueIt->second : nullptr;
}

static bool evaluate_const_expression_impl(
    const ::bucle::ast::BaseASTNode* node,
    const ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* scope,
    ::bucle::sem::ConstValue& result) {
  if (!node) return false;

  if (const auto* known = const_value_for_identifier(node, sem, scope)) {
    result = *known;
    return known->kind != ::bucle::sem::ConstValue::Kind::None;
  }

  std::string text;
  if (node->getFieldStr("text", text)) {
    double value = 0.0;
    if (!node->getField("value", value)) {
      result.kind = ::bucle::sem::ConstValue::Kind::String;
      result.stringValue = text;
      return true;
    }
    const bool isReal = text.find('.') != std::string::npos ||
                        text.find('e') != std::string::npos ||
                        text.find('E') != std::string::npos;
    if (isReal) {
      if (!std::isfinite(value)) return false;
      result.kind = ::bucle::sem::ConstValue::Kind::Real;
      result.realValue = value;
      return true;
    }
    std::int64_t integer = 0;
    const char* begin = text.data();
    const char* end = begin + text.size();
    const auto parsed = std::from_chars(begin, end, integer);
    if (parsed.ec != std::errc{} || parsed.ptr != end) return false;
    result.kind = ::bucle::sem::ConstValue::Kind::Int;
    result.intValue = integer;
    return true;
  }

  bool boolean = false;
  if (node->getField("value", boolean)) {
    result.kind = ::bucle::sem::ConstValue::Kind::Bool;
    result.boolValue = boolean;
    return true;
  }

  const ::bucle::ast::BaseASTNode* operand = nullptr;
  if (node->getField("OPERAND", operand) && operand) {
    ::bucle::sem::ConstValue value;
    if (!evaluate_const_expression_impl(operand, sem, scope, value)) return false;
    std::string oper;
    node->getFieldStr("oper", oper);
    if (oper == "+" && (value.kind == ::bucle::sem::ConstValue::Kind::Int ||
                         value.kind == ::bucle::sem::ConstValue::Kind::Real)) {
      result = value;
      return true;
    }
    if (oper != "-") return false;
    if (value.kind == ::bucle::sem::ConstValue::Kind::Int) {
      if (value.intValue == std::numeric_limits<std::int64_t>::min()) return false;
      result.kind = ::bucle::sem::ConstValue::Kind::Int;
      result.intValue = -value.intValue;
      return true;
    }
    if (value.kind == ::bucle::sem::ConstValue::Kind::Real) {
      result.kind = ::bucle::sem::ConstValue::Kind::Real;
      result.realValue = -value.realValue;
      return std::isfinite(result.realValue);
    }
    return false;
  }

  const ::bucle::ast::BaseASTNode* lhsNode = nullptr;
  const ::bucle::ast::BaseASTNode* rhsNode = nullptr;
  if (!node->getField("LHS", lhsNode) || !lhsNode ||
      !node->getField("RHS", rhsNode) || !rhsNode)
    return false;

  ::bucle::sem::ConstValue lhs;
  ::bucle::sem::ConstValue rhs;
  if (!evaluate_const_expression_impl(lhsNode, sem, scope, lhs) ||
      !evaluate_const_expression_impl(rhsNode, sem, scope, rhs))
    return false;
  const bool lhsNumeric = lhs.kind == ::bucle::sem::ConstValue::Kind::Int ||
                          lhs.kind == ::bucle::sem::ConstValue::Kind::Real;
  const bool rhsNumeric = rhs.kind == ::bucle::sem::ConstValue::Kind::Int ||
                          rhs.kind == ::bucle::sem::ConstValue::Kind::Real;
  if (!lhsNumeric || !rhsNumeric) return false;

  std::string oper;
  node->getFieldStr("oper", oper);
  if (oper != "+" && oper != "-" && oper != "*") return false;
  if (lhs.kind == ::bucle::sem::ConstValue::Kind::Int &&
      rhs.kind == ::bucle::sem::ConstValue::Kind::Int) {
    std::int64_t value = 0;
    const bool ok = oper == "+" ? checked_add(lhs.intValue, rhs.intValue, value)
                    : oper == "-" ? checked_sub(lhs.intValue, rhs.intValue, value)
                                   : checked_mul(lhs.intValue, rhs.intValue, value);
    if (!ok) return false;
    result.kind = ::bucle::sem::ConstValue::Kind::Int;
    result.intValue = value;
    return true;
  }

  const double lhsReal = lhs.kind == ::bucle::sem::ConstValue::Kind::Real
                             ? lhs.realValue
                             : static_cast<double>(lhs.intValue);
  const double rhsReal = rhs.kind == ::bucle::sem::ConstValue::Kind::Real
                             ? rhs.realValue
                             : static_cast<double>(rhs.intValue);
  const double value = oper == "+" ? lhsReal + rhsReal
                       : oper == "-" ? lhsReal - rhsReal
                                      : lhsReal * rhsReal;
  if (!std::isfinite(value)) return false;
  result.kind = ::bucle::sem::ConstValue::Kind::Real;
  result.realValue = value;
  return true;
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
  std::string typeName;
  ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(typeChild->nodeTypeId(), typeName);
  const bool isPointerSpec = (typeName.find("PointerTypeASTNode") != std::string::npos);
  if (!isOrdinal && !isPointerSpec) return;
  if (isPointerSpec) return;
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
  // even when impl_sem_propagate_child_type_to_declaration can't read the TYPE child.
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

// Returns true when the binary operator is a set or string op and the result type
// has been recorded in sem.resolvedType.  Returns false to fall through to the
// general binaryOperatorTyping table.
static bool try_set_operator_typing_impl(const ::bucle::ast::BaseASTNode& node,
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

  if (::bucle::sem::helpers::isStringLike(lhsTy) &&
      ::bucle::sem::helpers::isStringLike(rhsTy) &&
      (oper == "=" || oper == "<>")) {
    sem.resolvedType[&node] =
        ::bucle::sem::helpers::ensureBuiltinType(sem, "boolean");
    return true;
  }

  // PASCALLI/STR-PLUS: `+` concatenates any two of string, string[N] and char
  // into a string. Decided here rather than by a typing row, because a row
  // matches a type's name and every capacity names its own string[N].
  const auto is_text = [](const ::bucle::sem::Type* t) {
    return ::bucle::sem::helpers::isStringLike(t) ||
           (t && t->kind == ::bucle::sem::TypeKind::Char);
  };
  if (oper == "+" && is_text(lhsTy) && is_text(rhsTy)) {
    sem.resolvedType[&node] =
        ::bucle::sem::helpers::ensureBuiltinType(sem, "string");
    return true;
  }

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

static const ::bucle::sem::Type* resolved_type(
    const ::bucle::sem::Context& sem,
    const ::bucle::ast::BaseASTNode* node) {
  if (!node) return nullptr;
  auto it = sem.resolvedType.find(node);
  return it == sem.resolvedType.end() ? nullptr : it->second;
}

static bool is_integer_storage_type(const ::bucle::sem::Type* type) {
  if (!type) return false;
  using TK = ::bucle::sem::TypeKind;
  switch (type->kind) {
    case TK::Integer:
    case TK::Byte:
    case TK::Shortint:
    case TK::Word:
    case TK::Longword:
    case TK::Subrange:
      return true;
    default:
      return false;
  }
}

// PASCALLI/CHAR-LITERAL: the kinds a case label, a `for` control variable, a
// set element and the argument of Ord, Succ and Pred may have.
static bool is_ordinal_type(const ::bucle::sem::Type* type) {
  if (!type) return false;
  using TK = ::bucle::sem::TypeKind;
  return is_integer_storage_type(type) || type->kind == TK::Char ||
         type->kind == TK::Boolean || type->kind == TK::Enum;
}

// PASCALLI/CHAR-LITERAL (DG-CHAR-LITERAL-C): two ordinals that may meet where
// one is expected - a case label and its selector, a `for` bound and its
// control variable, two elements of one set. Every integer kind and subrange
// meet each other; a char, a boolean and an enumeration meet only their own
// type. An error on either side has already been reported.
static bool ordinals_compatible(const ::bucle::sem::Type* expected,
                                const ::bucle::sem::Type* actual) {
  if (!expected || !actual) return true;
  using TK = ::bucle::sem::TypeKind;
  if (expected->kind == TK::Error || actual->kind == TK::Error) return true;
  if (!is_ordinal_type(expected) || !is_ordinal_type(actual)) return false;
  if (is_integer_storage_type(expected) && is_integer_storage_type(actual))
    return true;
  if (expected->kind == TK::Enum || actual->kind == TK::Enum)
    return ::bucle::sem::helpers::areTypesStructurallyEquivalent(expected,
                                                                 actual);
  return expected->kind == actual->kind;
}

// PASCALLI/CHAR-LITERAL (DG-CHAR-LITERAL-A): a one-character string literal is
// the `char` it spells wherever a `char` or an ordinal is expected, and a string
// everywhere else. It is retyped rather than converted, as BUCHAR's is: lowering
// reads the resolved type and emits the byte. A longer or empty literal keeps
// its string type, so the position that expected a char reports it.
static bool retype_char_literal(::bucle::sem::Context& sem,
                                const ::bucle::ast::BaseASTNode* node) {
  if (!node) return false;
  std::string nodeType;
  ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node->nodeTypeId(), nodeType);
  if (nodeType.find("StringASTNode") == std::string::npos) return false;
  std::string text;
  node->getFieldStr("text", text);
  if (text.size() != 1) return false;
  sem.resolvedType[node] = ::bucle::sem::helpers::ensureBuiltinType(sem, "char");
  return true;
}

static bool is_routine_type(const ::bucle::sem::Type* type) {
  return type && (type->kind == ::bucle::sem::TypeKind::Function ||
                  type->kind == ::bucle::sem::TypeKind::Procedure);
}

// PASCALLI/SEM-FIX-7 (DG-SEM-FIX-7-A): a routine named alone where a routine
// is expected is the routine itself when its own type is the one expected, and
// a call of it when it takes no parameters and its result is. No type is both:
// a function whose type were its own result would need a recursive type. Any
// other routine keeps its own type, so the place that expected one refuses it.
// Before, `other := PickVar` of a `function PickVar: TFunc` was refused, and
// `p := GetProc` of a `function GetProc: TProc` stored GetProc itself.
static const ::bucle::sem::Type* routine_value_type(
    const ::bucle::sem::Type* declared, const ::bucle::sem::Type* expected) {
  if (::bucle::sem::helpers::areTypesStructurallyEquivalent(expected, declared))
    return declared;
  const auto* result = declared && declared->kind == ::bucle::sem::TypeKind::Function &&
                               declared->params.size() == 1
                           ? declared->params.front()
                           : nullptr;
  if (is_routine_type(result) &&
      ::bucle::sem::helpers::areTypesStructurallyEquivalent(expected, result))
    return result;
  return declared;
}

// PASCALLI/VAR-FUNC-FIX-1: a function's bare name is its call's result
// everywhere but where a function value is expected (DG-SEM-FIX-2-A). Passed to
// a routine parameter it is the function itself, and lowering reads that type
// to take its address. Typed as the result, `Apply(Half, 10)` was lowered as a
// call of `Half` with no arguments, which BIR verification refused, and a
// parameterless `Apply0(Seven)` ran `Seven` once for nothing. It is still its
// call when only that call's result is the parameter's type (DG-SEM-FIX-7-A).
static void retype_function_name(::bucle::sem::Context& sem,
                                 const ::bucle::ast::BaseASTNode* node,
                                 const ::bucle::sem::Type* parameter) {
  if (!node) return;
  std::string nodeType;
  ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node->nodeTypeId(), nodeType);
  if (nodeType.find("IdentifierASTNode") == std::string::npos) return;
  auto symbolIt = sem.resolvedSymbol.find(node);
  if (symbolIt == sem.resolvedSymbol.end() || !symbolIt->second) return;
  const auto* symbol = symbolIt->second;
  if (symbol->kind != ::bucle::sem::SymbolKind::Function || !symbol->declaredType ||
      symbol->declaredType->kind != ::bucle::sem::TypeKind::Function)
    return;
  sem.resolvedType[node] = routine_value_type(symbol->declaredType, parameter);
}

static const ::bucle::sem::Type* assignment_type(
    const ::bucle::sem::Context& sem,
    const ::bucle::ast::BaseASTNode* node,
    bool destination,
    const ::bucle::sem::Type* destinationType = nullptr) {
  if (!node) return nullptr;
  auto symbolIt = sem.resolvedSymbol.find(node);
  if (symbolIt != sem.resolvedSymbol.end() && symbolIt->second) {
    const auto* symbol = symbolIt->second;
    const auto* declared = symbol->declaredType;
    if (destination && symbol->kind == ::bucle::sem::SymbolKind::Function &&
        declared && declared->kind == ::bucle::sem::TypeKind::Function &&
        !declared->params.empty())
      return declared->params.front();
    // PASCALLI/SEM-FIX-2: a function variable is typed as its call's result,
    // except where a function value is expected - `p := g`. A routine's name
    // there is the routine or its call (DG-SEM-FIX-7-A).
    if (!destination && is_routine_type(destinationType) &&
        is_routine_type(declared) &&
        (symbol->kind == ::bucle::sem::SymbolKind::Function ||
         symbol->kind == ::bucle::sem::SymbolKind::Procedure ||
         symbol->kind == ::bucle::sem::SymbolKind::Variable ||
         symbol->kind == ::bucle::sem::SymbolKind::Parameter))
      return routine_value_type(declared, destinationType);
  }
  // PASCALLI/LOWER-FIX-4: only a name is a call of its function value. A field
  // or an element of a function type stays the function, which lowering never
  // calls, so `i := holder.g` stored the function's address.
  const bool named =
      symbolIt != sem.resolvedSymbol.end() && symbolIt->second != nullptr;
  const auto* type = resolved_type(sem, node);
  if (!destination && named && type &&
      type->kind == ::bucle::sem::TypeKind::Function &&
      (!destinationType ||
       destinationType->kind != ::bucle::sem::TypeKind::Function) &&
      !type->params.empty())
    return type->params.front();
  return type;
}

static bool assignment_compatible(const ::bucle::sem::Type* destination,
                                  const ::bucle::sem::Type* source) {
  if (!destination || !source) return true;
  using TK = ::bucle::sem::TypeKind;
  if (destination->kind == TK::Error || source->kind == TK::Error) return true;
  if (::bucle::sem::helpers::areTypesStructurallyEquivalent(destination, source))
    return true;
  // PASCALLI/CHAR-LITERAL: a set assigns to a set of a compatible base, so a
  // `set of char` no longer takes `[1, 2]` or a `set of Color`.
  if (destination->kind == TK::Set && source->kind == TK::Set)
    return ordinals_compatible(destination->elementType, source->elementType);
  if (::bucle::sem::helpers::isStringLike(destination) &&
      ::bucle::sem::helpers::isStringLike(source))
    return true;
  if (is_integer_storage_type(destination) && is_integer_storage_type(source))
    return true;
  if (destination->kind == TK::Real && is_integer_storage_type(source))
    return true;
  if (destination->kind == TK::Pointer && source->kind == TK::Pointer &&
      source->pointeeType && source->pointeeType->kind == TK::Void)
    return true;
  return false;
}

static std::string type_name(const ::bucle::sem::Type* type) {
  if (!type) return "<unknown>";
  if (!type->name.empty()) return type->name;
  return "<unnamed>";
}

// Every set type is named `set`, so a diagnostic about sets names the base.
static std::string describe_type(const ::bucle::sem::Type* type) {
  if (type && type->kind == ::bucle::sem::TypeKind::Set)
    return "set of " + type_name(type->elementType);
  return type_name(type);
}

// A routine type as it is declared, `function(var integer; real): string`,
// with each parameter's mode and a routine parameter or result spelled alike.
static std::string describe_signature(const ::bucle::sem::Type* type) {
  if (!is_routine_type(type)) return describe_type(type);
  using PM = ::bucle::sem::ParamMode;
  const bool function = type->kind == ::bucle::sem::TypeKind::Function;
  const std::size_t offset = function ? 1U : 0U;
  std::string text = function ? "function" : "procedure";
  for (std::size_t i = offset; i < type->params.size(); ++i) {
    text += i == offset ? "(" : "; ";
    const std::size_t index = i - offset;
    const PM mode =
        index < type->paramModes.size() ? type->paramModes[index] : PM::Value;
    if (mode == PM::Reference) text += "var ";
    else if (mode == PM::Const) text += "const ";
    else if (mode == PM::Out) text += "out ";
    text += describe_signature(type->params[i]);
  }
  if (type->params.size() > offset) text += ")";
  if (function && !type->params.empty())
    text += ": " + describe_signature(type->params.front());
  return text;
}

// A reference Read can store through: a mutable variable or parameter, an
// element or field of one, or a pointer's target. Told apart by the node's own
// fields, so no node type name is consulted.
static bool is_assignable_reference(const ::bucle::sem::Context& sem,
                                    const ::bucle::ast::BaseASTNode* node) {
  if (!node) return false;
  const ::bucle::ast::BaseASTNode* inner = nullptr;
  if (node->getField("POINTER", inner)) return inner != nullptr;
  if (node->getField("ARRAY_VAR", inner) || node->getField("RECORD_VAR", inner))
    return is_assignable_reference(sem, inner);
  auto symbolIt = sem.resolvedSymbol.find(node);
  if (symbolIt == sem.resolvedSymbol.end() || !symbolIt->second) return false;
  const auto* symbol = symbolIt->second;
  // PASCALLI/SEM-FIX-2: a function variable named as a value is its call, so
  // neither it nor an element of its result stores anything.
  const auto* declared = symbol->declaredType;
  if (declared && declared->kind == ::bucle::sem::TypeKind::Function) return false;
  return (symbol->kind == ::bucle::sem::SymbolKind::Variable ||
          symbol->kind == ::bucle::sem::SymbolKind::Parameter) &&
         symbol->isMutable;
}

// PASCALLI/SEM-FIX-11: the name of the `const` parameter a reference is part
// of, bare or through fields and elements, as core's validate_assignment_lhs
// finds it; null when it is no such part or crosses a '^'.
static const ::bucle::ast::BaseASTNode* const_parameter_root(
    const ::bucle::sem::Context& sem, const ::bucle::ast::BaseASTNode* node) {
  while (node) {
    const ::bucle::ast::BaseASTNode* inner = nullptr;
    if (node->getField("POINTER", inner)) return nullptr;
    if (node->getField("ARRAY_VAR", inner) || node->getField("RECORD_VAR", inner)) {
      node = inner;
      continue;
    }
    auto symbolIt = sem.resolvedSymbol.find(node);
    if (symbolIt == sem.resolvedSymbol.end() || !symbolIt->second) return nullptr;
    return symbolIt->second->paramMode == ::bucle::sem::ParamMode::Const ? node
                                                                         : nullptr;
  }
  return nullptr;
}

// The kinds core has a reader for: every integer kind and subrange, real, char
// and both string kinds.
static bool is_readable_type(const ::bucle::sem::Type* type) {
  if (!type) return false;
  using TK = ::bucle::sem::TypeKind;
  return is_integer_storage_type(type) || type->kind == TK::Real ||
         type->kind == TK::Char || ::bucle::sem::helpers::isStringLike(type);
}

// PASCALLI/LOWER-FIX-4: the kinds the language has a writer for: every
// readable kind, boolean and an enumeration.
static bool is_writable_type(const ::bucle::sem::Type* type) {
  if (!type) return false;
  using TK = ::bucle::sem::TypeKind;
  return is_readable_type(type) || type->kind == TK::Boolean ||
         type->kind == TK::Enum;
}

// PASCALLI/LOWER-FIX-4: a function variable or parameter is a call of its value
// wherever no function value is expected, so one whose type takes parameters
// cannot be named alone there. It keeps its function type, which an assignment
// and Write took as the call's result, and lowering called it with no
// arguments. A function's own name is typed as its result and is refused by
// hook_pascalli_check_function_name_arguments.
static bool refuse_function_value_without_arguments(
    ::bucle::sem::SemOpState& s, const ::bucle::ast::BaseASTNode* node) {
  const auto* type = resolved_type(s.sem, node);
  if (!type || type->kind != ::bucle::sem::TypeKind::Function ||
      type->params.size() < 2)
    return false;
  auto symbolIt = s.sem.resolvedSymbol.find(node);
  if (symbolIt == s.sem.resolvedSymbol.end() || !symbolIt->second) return false;
  const auto* symbol = symbolIt->second;
  if (symbol->kind != ::bucle::sem::SymbolKind::Variable &&
      symbol->kind != ::bucle::sem::SymbolKind::Parameter)
    return false;
  ::bucle::sem::helpers::addDiagnostic(s.sem, node,
      "call to '" + symbol->name + "' expects " +
          std::to_string(type->params.size() - 1) +
          " argument(s), but 0 provided");
  s.sem.resolvedType[node] =
      ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
  return true;
}

static std::vector<const ::bucle::ast::BaseASTNode*> sequence_items(
    const ::bucle::ast::BaseASTNode* head) {
  std::vector<const ::bucle::ast::BaseASTNode*> result;
  std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
  while (head && seen.insert(head).second) {
    const ::bucle::ast::BaseASTNode* item = nullptr;
    const ::bucle::ast::BaseASTNode* next = nullptr;
    head->getField("ITEM", item);
    head->getField("NEXT", next);
    if (item) result.push_back(item);
    head = next;
  }
  return result;
}

static void validate_fixed_literal(
    ::bucle::sem::SemOpState& s,
    const ::bucle::sem::Type* destination,
    const ::bucle::ast::BaseASTNode* value) {
  if (!destination || destination->kind != ::bucle::sem::TypeKind::FixedString ||
      !value)
    return;
  std::string nodeType;
  ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(value->nodeTypeId(), nodeType);
  if (nodeType.find("StringASTNode") == std::string::npos) return;
  std::string text;
  value->getFieldStr("text", text);
  if (text.size() <= destination->fixedStringCapacity) return;
  ::bucle::sem::helpers::addDiagnostic(
      s.sem, value,
      "fixed-string capacity overflow: literal requires " +
          std::to_string(text.size()) + " bytes but destination capacity is " +
          std::to_string(destination->fixedStringCapacity) + " bytes");
}

// True when a procedure or function declaration carries a "forward" implementation.
// This is the same helper that was previously in passes.cpp; moved here so the
// forward-declaration hook functions can use it without passes.cpp depending on it.
static bool decl_is_forward(const ::bucle::ast::BaseASTNode& node) {
  const ::bucle::ast::BaseASTNode* implNode = nullptr;
  if (!node.getField("IMPLEMENTATION", implNode) || !implNode) return false;
  const ::bucle::ast::BaseASTNode* item = nullptr;
  if (!implNode->getField("ITEM", item) || !item) return false;
  std::string text;
  item->getFieldStr("text", text);
  return text == "forward";
}

// Shared forward-declaration validation logic for procedure and function declarations.
// Saves the current forward type before the routine type is built, then validates
// and clears the isForward flag.  Called from the two public hook functions.
static void forward_decl_validate_and_build(
    ::bucle::sem::SemOpState& _s,
    const std::string& routineKind,
    const std::string& returnTypeField)
{
  const ::bucle::sem::Type* forwardType = nullptr;
  const ::bucle::ast::BaseASTNode* identNode = nullptr;
  _s.currentNode->getField("IDENT", identNode);
  if (!decl_is_forward(*_s.currentNode) && identNode) {
    auto symIt = _s.sem.resolvedSymbol.find(identNode);
    if (symIt != _s.sem.resolvedSymbol.end() && symIt->second
        && symIt->second->isForward && symIt->second->declaredType)
      forwardType = symIt->second->declaredType;
  }
  ::bucle::sem::ops::impl_sem_build_routine_type(
      _s, routineKind, "PARAMETERS", "PARAMETERS", "IDENTIFIERS", "IDENT", returnTypeField);
  if (forwardType && identNode) {
    auto symIt = _s.sem.resolvedSymbol.find(identNode);
    if (symIt != _s.sem.resolvedSymbol.end() && symIt->second) {
      auto* sym = const_cast<::bucle::sem::Symbol*>(symIt->second);
      if (sym->declaredType != forwardType)
        ::bucle::sem::helpers::addDiagnostic(_s.sem, identNode,
            "forward declaration of '" + sym->name + "' does not match definition");
      sym->isForward = false;
    }
  }
}

// PASCALLI/SEM-FIX-3: the identifier roles that declare a name. Each such
// identifier is bound to the symbol its declaration produced.
static bool is_declaration_role(const std::string& role) {
  return role == "procedure_name" || role == "function_name" ||
         role == "variable_declaration" || role == "parameter" ||
         role == "const_declaration" || role == "label_declaration" ||
         role == "enum_value_declaration" || role == "type_name_declaration" ||
         role == "field_name_declaration";
}

// The identifier roles that name something no scope holds: a program, a unit,
// a used unit, and a record field, which its record type resolves.
static bool is_unscoped_name_role(const std::string& role) {
  return role == "program_name" || role == "unit_name" ||
         role == "uses_unit_name" || role == "field_name";
}

static std::string symbol_kind_word(::bucle::sem::SymbolKind kind) {
  using SK = ::bucle::sem::SymbolKind;
  switch (kind) {
    case SK::Variable:  return "variable";
    case SK::Parameter: return "parameter";
    case SK::Constant:  return "constant";
    case SK::Procedure: return "procedure";
    case SK::Function:  return "function";
    case SK::TypeName:  return "type";
    case SK::Label:     return "label";
    default:            return "name";
  }
}

// A heading declares a routine without defining it: an interface heading has
// no implementation, and a forward one says so.
static bool routine_is_heading(const ::bucle::ast::BaseASTNode& decl) {
  const ::bucle::ast::BaseASTNode* implNode = nullptr;
  return !decl.getField("IMPLEMENTATION", implNode) || !implNode ||
         decl_is_forward(decl);
}

// Whether `ident` is the definition completing the heading that declared `sym`.
// Every routine declaration owns a routine scope, created in source order, so
// the scopes list the declarations bound to `sym` in the order they were
// written. Only a heading followed by one definition of the same kind declares
// the name once; a second heading, a second definition, or a definition before
// its heading is a duplicate.
static bool completes_routine_heading(const ::bucle::sem::Context& sem,
                                      const ::bucle::sem::Symbol& sym,
                                      const ::bucle::ast::BaseASTNode& ident,
                                      const std::string& role) {
  using SK = ::bucle::sem::SymbolKind;
  const bool sameKind = (role == "procedure_name" && sym.kind == SK::Procedure) ||
                        (role == "function_name" && sym.kind == SK::Function);
  if (!sameKind) return false;
  std::vector<const ::bucle::ast::BaseASTNode*> decls;
  for (const auto& scope : sem.scopes) {
    if (!scope || scope->kind != ::bucle::sem::ScopeKind::Routine || !scope->owner)
      continue;
    const ::bucle::ast::BaseASTNode* owned = nullptr;
    scope->owner->getField("IDENT", owned);
    auto symIt = sem.resolvedSymbol.find(owned);
    if (symIt != sem.resolvedSymbol.end() && symIt->second == &sym)
      decls.push_back(scope->owner);
  }
  if (decls.size() < 2) return false;
  const ::bucle::ast::BaseASTNode* definitionIdent = nullptr;
  decls[1]->getField("IDENT", definitionIdent);
  return definitionIdent == &ident && routine_is_heading(*decls[0]) &&
         !routine_is_heading(*decls[1]);
}

// PASCALLI/LOWER-FIX-8: whether `node` was built as `expected`, read as nmatch
// in the generated passes reads it.
static bool node_is(const ::bucle::ast::BaseASTNode& node, const char* expected) {
  std::string typeName;
  ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node.nodeTypeId(), typeName);
  if (typeName == expected) return true;
  const std::string needle = std::string("::") + expected;
  return typeName.size() >= needle.size() &&
         typeName.compare(typeName.size() - needle.size(), needle.size(),
                          needle) == 0;
}

// The first node at or below `node`, in pre-order, that `match` accepts. A
// `match` that accepts none visits every node.
template <typename Match>
static const ::bucle::ast::BaseASTNode* find_node_below(
    const ::bucle::ast::BaseASTNode* node, const Match& match) {
  if (!node) return nullptr;
  if (match(*node)) return node;
  for (const auto& fd : node->getFieldDescriptors()) {
    ::bucle::ast::FieldRole role = fd.role;
    if (role == ::bucle::ast::FieldRole::Auto && fd.getterAny)
      role = ::bucle::ast::FieldRole::Child;
    if (role != ::bucle::ast::FieldRole::Child || !fd.getterAny) continue;
    void* raw = nullptr;
    if (!fd.getterAny(const_cast<::bucle::ast::BaseASTNode*>(node), raw) || !raw)
      continue;
    if (const auto* found = find_node_below(
            static_cast<const ::bucle::ast::BaseASTNode*>(raw), match))
      return found;
  }
  return nullptr;
}

// Whether the type section `section` declares the type whose name is `ident`.
static bool section_declares(const ::bucle::ast::BaseASTNode& section,
                             const ::bucle::ast::BaseASTNode* ident) {
  const ::bucle::ast::BaseASTNode* cur = nullptr;
  section.getField("ALIASES", cur);
  while (cur) {
    const ::bucle::ast::BaseASTNode* item = nullptr;
    const ::bucle::ast::BaseASTNode* next = nullptr;
    const ::bucle::ast::BaseASTNode* declared = nullptr;
    cur->getField("ITEM", item);
    cur->getField("NEXT", next);
    if (item && item->getField("IDENT", declared) && declared == ident) return true;
    cur = next;
  }
  return false;
}

// Pascal lets a pointer type name a type declared later in the same type
// section, and no other type: it is how a linked structure is declared. Whether
// `target`, a type name written before `symbol`'s type is resolved, is the
// target of a pointer type in the section declaring `symbol`.
// hook_pascalli_resolve_forward_pointers gives it its type once that section is
// resolved.
static bool is_forward_pointer_target(const ::bucle::ast::BaseASTNode& target,
                                      const ::bucle::sem::Symbol& symbol) {
  if (!symbol.scope || !symbol.scope->owner || !symbol.declNode) return false;
  const auto* section = find_node_below(
      symbol.scope->owner, [&symbol](const ::bucle::ast::BaseASTNode& node) {
        return node_is(node, "TypeAliasDeclarationBlockASTNode") &&
               section_declares(node, symbol.declNode);
      });
  return section &&
         find_node_below(section, [&target](const ::bucle::ast::BaseASTNode& node) {
           const ::bucle::ast::BaseASTNode* element = nullptr;
           return node_is(node, "PointerTypeASTNode") &&
                  node.getField("ELEMENT_TYPE", element) && element == &target;
         });
}

} // namespace

bool evaluateConstExpression(const ::bucle::ast::BaseASTNode* node,
                             const ::bucle::sem::Context& sem,
                             const ::bucle::sem::Scope* scope,
                             ::bucle::sem::ConstValue& result) {
  return evaluate_const_expression_impl(node, sem, scope, result);
}

void hook_fold_const_declaration(::bucle::sem::SemOpState& _s) {
  if (!_s.currentNode) return;
  const ::bucle::ast::BaseASTNode* value = nullptr;
  _s.currentNode->getField("VALUE", value);
  ::bucle::sem::ConstValue folded;
  if (evaluateConstExpression(value, _s.sem, nullptr, folded)) {
    _s.sem.constValue[value] = folded;
    return;
  }
  ::bucle::sem::helpers::addDiagnostic(
      _s.sem, value ? value : _s.currentNode,
      "constant initializer is not foldable; use literals, earlier constants, "
      "unary '+' or '-', and the '+', '-', or '*' operators");
}

void hook_resolve_set_type_for_decl(::bucle::sem::SemOpState& _s) {
  impl_resolve_set_type_if_needed(*_s.currentNode, _s.sem);
}

void hook_resolve_fixed_string_type(::bucle::sem::SemOpState& _s) {
  if (!_s.currentNode) return;
  const ::bucle::ast::BaseASTNode* capacityNode = nullptr;
  _s.currentNode->getField("CAPACITY", capacityNode);
  std::int64_t capacity = 0;
  if (!::bucle::sem::helpers::evaluateIntegerConstant(
          capacityNode, _s.sem, capacity)) {
    ::bucle::sem::helpers::addDiagnostic(
        _s.sem, capacityNode ? capacityNode : _s.currentNode,
        "fixed-string capacity must be a compile-time integer constant");
    _s.sem.resolvedType[_s.currentNode] =
        ::bucle::sem::helpers::ensureBuiltinType(_s.sem, "error");
    return;
  }
  std::string error;
  ::bucle::sem::Type* type =
      ::bucle::sem::helpers::ensureFixedStringType(_s.sem, capacity, &error);
  if (!type) {
    ::bucle::sem::helpers::addDiagnostic(
        _s.sem, capacityNode ? capacityNode : _s.currentNode, error);
    _s.sem.resolvedType[_s.currentNode] =
        ::bucle::sem::helpers::ensureBuiltinType(_s.sem, "error");
    return;
  }
  _s.sem.resolvedType[_s.currentNode] = type;
  ::bucle::sem::helpers::setValueCategory(
      _s.sem, _s.currentNode, ::bucle::sem::ValueCategory::RValue);
}

void hook_resolve_binary_operator_type(::bucle::sem::SemOpState& _s) {
  if (!_s.currentNode) return;
  using TK = ::bucle::sem::TypeKind;
  const ::bucle::ast::BaseASTNode* lhs = nullptr;
  const ::bucle::ast::BaseASTNode* rhs = nullptr;
  _s.currentNode->getField("LHS", lhs);
  _s.currentNode->getField("RHS", rhs);
  std::string spelled;
  _s.currentNode->getFieldStr("oper", spelled);
  const std::string oper = ::bucle::sem::canonicalize_name(spelled, false);
  const auto refuse = [&](const ::bucle::sem::Type* l,
                          const ::bucle::sem::Type* r) {
    ::bucle::sem::helpers::addDiagnostic(
        _s.sem, _s.currentNode,
        "operator '" + spelled + "' is not defined for '" + describe_type(l) +
            "' and '" + describe_type(r) + "'");
    _s.sem.resolvedType[_s.currentNode] =
        ::bucle::sem::helpers::ensureBuiltinType(_s.sem, "error");
  };

  // PASCALLI/CHAR-LITERAL (DG-CHAR-LITERAL-A): a one-character literal compared
  // with a char is a char, and so is the element `in` tests.
  const bool relational = oper == "=" || oper == "<>" || oper == "<" ||
                          oper == "<=" || oper == ">" || oper == ">=";
  const auto is_char = [](const ::bucle::sem::Type* t) {
    return t && t->kind == TK::Char;
  };
  if (relational && is_char(resolved_type(_s.sem, lhs)))
    retype_char_literal(_s.sem, rhs);
  if (relational && is_char(resolved_type(_s.sem, rhs)))
    retype_char_literal(_s.sem, lhs);
  if (oper == "in") retype_char_literal(_s.sem, lhs);

  if (try_set_operator_typing_impl(*_s.currentNode, _s.sem)) {
    // PASCALLI/CHAR-LITERAL (DG-CHAR-LITERAL-C): the element `in` tests is of
    // the set's base, and `+`, `-` and `*` combine sets of one base.
    const auto* l = resolved_type(_s.sem, lhs);
    const auto* r = resolved_type(_s.sem, rhs);
    if (!r || r->kind != TK::Set) return;
    if (oper == "in" ? !ordinals_compatible(r->elementType, l)
                     : (l && l->kind == TK::Set &&
                        !ordinals_compatible(l->elementType, r->elementType)))
      refuse(l, r);
    return;
  }
  const auto* lhsType = resolved_type(_s.sem, lhs);
  const auto* rhsType = resolved_type(_s.sem, rhs);
  // PASCALLI/CHAR-LITERAL (DG-CHAR-LITERAL-B): a char and an enumeration value
  // are no numbers. The ordinal typing rows admit both, because byte, word and
  // subrange arithmetic need those rows, so Pascal's refusal is made here;
  // `Ord` and `Chr` are the conversions. `char + char` and `char + string`
  // concatenate, and were typed above.
  const auto is_char_or_enum = [](const ::bucle::sem::Type* t) {
    return t && (t->kind == TK::Char || t->kind == TK::Enum);
  };
  // PASCALLI/SEM-FIX-6 (DG-SEM-FIX-6-A): so are `/` and the bitwise
  // operators, which the ordinal rows admit for the same reason, and a
  // comparison of either with a real.
  const auto is_real = [](const ::bucle::sem::Type* t) {
    return t && t->kind == TK::Real;
  };
  if ((oper == "+" || oper == "-" || oper == "*" || oper == "/" ||
       oper == "div" || oper == "mod" || oper == "and" || oper == "or" ||
       oper == "xor" || oper == "shl" || oper == "shr" || oper == "<<" ||
       oper == ">>") &&
      (is_char_or_enum(lhsType) || is_char_or_enum(rhsType))) {
    refuse(lhsType, rhsType);
    return;
  }
  if (relational && ((is_char_or_enum(lhsType) && is_real(rhsType)) ||
                     (is_real(lhsType) && is_char_or_enum(rhsType)))) {
    refuse(lhsType, rhsType);
    return;
  }
  ::bucle::sem::ops::impl_sem_apply_binary_operator_typing(
      _s, "oper", "LHS", "RHS", "binaryOperatorTyping");
  const auto* resultType = resolved_type(_s.sem, _s.currentNode);
  if (!resultType || resultType->kind != ::bucle::sem::TypeKind::Error ||
      !lhsType || !rhsType ||
      lhsType->kind == ::bucle::sem::TypeKind::Error ||
      rhsType->kind == ::bucle::sem::TypeKind::Error)
    return;
  refuse(lhsType, rhsType);
}

void hook_resolve_unary_operator_type(::bucle::sem::SemOpState& _s) {
  if (!_s.currentNode) return;
  const ::bucle::ast::BaseASTNode* operand = nullptr;
  _s.currentNode->getField("OPERAND", operand);
  const auto* operandType = resolved_type(_s.sem, operand);
  std::string oper;
  _s.currentNode->getFieldStr("oper", oper);
  // PASCALLI/SEM-FIX-6 (DG-SEM-FIX-6-A): the ordinal rows give a byte, a word
  // and a subrange their sign and bitwise `not`, and admit a char and an
  // enumeration value with them, which take neither.
  const bool charOrEnum =
      operandType && (operandType->kind == ::bucle::sem::TypeKind::Char ||
                      operandType->kind == ::bucle::sem::TypeKind::Enum);
  if (!charOrEnum)
    ::bucle::sem::ops::impl_sem_apply_unary_operator_typing(
        _s, "oper", "OPERAND", "unaryOperatorTyping");
  else
    _s.sem.resolvedType[_s.currentNode] =
        ::bucle::sem::helpers::ensureBuiltinType(_s.sem, "error");
  const auto* resultType = resolved_type(_s.sem, _s.currentNode);
  if (!resultType || resultType->kind != ::bucle::sem::TypeKind::Error ||
      !operandType || operandType->kind == ::bucle::sem::TypeKind::Error)
    return;
  ::bucle::sem::helpers::addDiagnostic(
      _s.sem, _s.currentNode,
      "operator '" + oper + "' is not defined for '" +
          type_name(operandType) + "'");
}

void hook_validate_assignment(::bucle::sem::SemOpState& _s) {
  if (!_s.currentNode) return;
  const ::bucle::ast::BaseASTNode* lhs = nullptr;
  const ::bucle::ast::BaseASTNode* rhs = nullptr;
  _s.currentNode->getField("LHS", lhs);
  _s.currentNode->getField("RHS", rhs);
  const auto* destination = assignment_type(_s.sem, lhs, true);
  // PASCALLI/CHAR-LITERAL: `c := 'q'`, `s[1] := 'x'` and `F := 'z'` of a
  // char function store the byte.
  if (destination && destination->kind == ::bucle::sem::TypeKind::Char)
    retype_char_literal(_s.sem, rhs);
  const auto* source = assignment_type(_s.sem, rhs, false, destination);
  if (!destination || !source ||
      destination->kind == ::bucle::sem::TypeKind::Error ||
      source->kind == ::bucle::sem::TypeKind::Error)
    return;
  if (destination->kind != ::bucle::sem::TypeKind::Function &&
      destination->kind != ::bucle::sem::TypeKind::Procedure &&
      refuse_function_value_without_arguments(_s, rhs))
    return;
  // PASCALLI/SEM-FIX-2: a function variable assigned to another is the value
  // itself, so it keeps its function type rather than its call's result.
  // PASCALLI/LOWER-FIX-2: so is a function's name, `g := Half`, which
  // hook_pascalli_check_function_name_arguments would otherwise refuse as a
  // call without its arguments. PASCALLI/SEM-FIX-7: and a routine's call whose
  // result is the routine assigned, which lowering reads to call it.
  if (is_routine_type(source) && is_routine_type(destination)) {
    auto sourceIt = _s.sem.resolvedSymbol.find(rhs);
    if (sourceIt != _s.sem.resolvedSymbol.end() && sourceIt->second)
      _s.sem.resolvedType[rhs] = source;
  }

  const bool hasFixedEndpoint =
      destination->kind == ::bucle::sem::TypeKind::FixedString ||
      source->kind == ::bucle::sem::TypeKind::FixedString;
  if (hasFixedEndpoint &&
      (::bucle::sem::helpers::isStringLike(destination) !=
       ::bucle::sem::helpers::isStringLike(source))) {
    ::bucle::sem::helpers::addDiagnostic(
        _s.sem, rhs,
        "type mismatch: fixed strings convert only to or from string values");
    _s.sem.resolvedType[rhs] =
        ::bucle::sem::helpers::ensureBuiltinType(_s.sem, "error");
    return;
  }
  if (!assignment_compatible(destination, source)) {
    // PASCALLI/SEM-FIX-7: two routine types are both named `function` or
    // `procedure`, so their signatures tell them apart.
    const bool routines =
        is_routine_type(source) && is_routine_type(destination);
    std::string message =
        "type mismatch: cannot assign '" +
        (routines ? describe_signature(source) : describe_type(source)) +
        "' to '" +
        (routines ? describe_signature(destination) : describe_type(destination)) +
        "'";
    if (is_integer_storage_type(destination) &&
        source->kind == ::bucle::sem::TypeKind::Real)
      message += " without explicit conversion";
    ::bucle::sem::helpers::addDiagnostic(_s.sem, rhs, message);
    _s.sem.resolvedType[rhs] =
        ::bucle::sem::helpers::ensureBuiltinType(_s.sem, "error");
    return;
  }
  // PASCALLI/ARRAY-BOUNDS: a value semantics knows, assigned to a subrange,
  // against its range; lowering checks every other value at the store.
  std::int64_t known = 0;
  if (destination->kind == ::bucle::sem::TypeKind::Subrange &&
      ::bucle::sem::helpers::evaluateIntegerConstant(rhs, _s.sem, known) &&
      (known < destination->subrangeLow || known > destination->subrangeHigh)) {
    ::bucle::sem::helpers::addDiagnostic(_s.sem, rhs,
        "subrange value " + std::to_string(known) + " out of range [" +
            std::to_string(destination->subrangeLow) + ", " +
            std::to_string(destination->subrangeHigh) + "]");
    return;
  }
  validate_fixed_literal(_s, destination, rhs);
}

void hook_validate_fixed_string_call(::bucle::sem::SemOpState& _s) {
  if (!_s.currentNode) return;
  const ::bucle::ast::BaseASTNode* argsHead = nullptr;
  _s.currentNode->getField("ARGUMENTS", argsHead);
  const auto args = sequence_items(argsHead);

  auto builtinIt = _s.sem.resolvedCall.find(_s.currentNode);
  if (builtinIt != _s.sem.resolvedCall.end()) {
    using Bk = ::bucle::sem::BuiltinKind;
    const Bk builtin = builtinIt->second.builtin;
    // PASCALLI/STR-PLUS: Read and ReadLn store into each argument, so each must
    // be a variable of a kind there is a reader for. Lowering skipped any other
    // argument without a word and without consuming input (SG1).
    if (builtin == Bk::Read || builtin == Bk::ReadLn) {
      const std::string name = builtin == Bk::Read ? "Read" : "ReadLn";
      for (const auto* arg : args) {
        const auto* type = resolved_type(_s.sem, arg);
        if (!type || type->kind == ::bucle::sem::TypeKind::Error) continue;
        if (!is_assignable_reference(_s.sem, arg)) {
          ::bucle::sem::helpers::addDiagnostic(
              _s.sem, arg, name + " requires a variable argument");
          continue;
        }
        if (!is_readable_type(type))
          ::bucle::sem::helpers::addDiagnostic(
              _s.sem, arg,
              name + " cannot read a value of type '" + type_name(type) + "'");
      }
      return;
    }
    // PASCALLI/LOWER-FIX-4: Write and WriteLn print each argument with the
    // writer for its kind, and lowering skipped an argument of any other kind
    // without a word: a routine, a record, an array, a set, a pointer and nil
    // printed nothing (SG1). A function variable named alone is its call, typed
    // as its result unless it takes arguments; a field or element of a function
    // type is not called, so it has no writer.
    if (builtin == Bk::Write || builtin == Bk::WriteLn) {
      const std::string name = builtin == Bk::Write ? "Write" : "WriteLn";
      for (const auto* arg : args) {
        const auto* type = resolved_type(_s.sem, arg);
        if (!type || type->kind == ::bucle::sem::TypeKind::Error ||
            refuse_function_value_without_arguments(_s, arg) ||
            is_writable_type(type))
          continue;
        ::bucle::sem::helpers::addDiagnostic(
            _s.sem, arg,
            name + " cannot write a value of type '" + describe_type(type) + "'");
        _s.sem.resolvedType[arg] =
            ::bucle::sem::helpers::ensureBuiltinType(_s.sem, "error");
      }
      return;
    }
    // PASCALLI/CHAR-LITERAL: Ord, Succ and Pred take one ordinal, and Chr one
    // integer. A string reached lowering as its pointer, so `Ord('ab')` failed
    // IR verification, a string's address was printed as its ordinal, and
    // `Chr('a')` was a byte of that address (SG1).
    if (builtin == Bk::Ord || builtin == Bk::Succ || builtin == Bk::Pred ||
        builtin == Bk::Chr) {
      const bool chr = builtin == Bk::Chr;
      const std::string name = chr                   ? "Chr"
                               : builtin == Bk::Ord  ? "Ord"
                               : builtin == Bk::Succ ? "Succ"
                                                     : "Pred";
      if (args.size() != 1) {
        ::bucle::sem::helpers::addDiagnostic(
            _s.sem, _s.currentNode, name + " expects 1 argument(s)");
        return;
      }
      const auto* type = resolved_type(_s.sem, args[0]);
      if (!type || type->kind == ::bucle::sem::TypeKind::Error ||
          (chr ? is_integer_storage_type(type) : is_ordinal_type(type)))
        return;
      ::bucle::sem::helpers::addDiagnostic(
          _s.sem, args[0],
          name + (chr ? " requires an integer argument, not '"
                      : " requires an ordinal argument, not '") +
              describe_type(type) + "'");
      // Succ and Pred are typed as their argument, so the refused call would
      // be reported again wherever its string result is used.
      _s.sem.resolvedType[_s.currentNode] =
          ::bucle::sem::helpers::ensureBuiltinType(_s.sem, "error");
      return;
    }
    // PASCALLI/SEM-FIX-6: Abs, Sqr, Trunc, Round and Sqrt take one integer or
    // real. Any other argument reached lowering as the wrong type, so a set,
    // a pointer and a function value failed IR verification, and a second
    // argument was dropped without a word (SG1).
    if (builtin == Bk::Abs || builtin == Bk::Sqr || builtin == Bk::Trunc ||
        builtin == Bk::Round || builtin == Bk::Sqrt) {
      const std::string name = builtin == Bk::Abs     ? "Abs"
                               : builtin == Bk::Sqr   ? "Sqr"
                               : builtin == Bk::Trunc ? "Trunc"
                               : builtin == Bk::Round ? "Round"
                                                      : "Sqrt";
      if (args.size() != 1) {
        ::bucle::sem::helpers::addDiagnostic(
            _s.sem, _s.currentNode, name + " expects 1 argument(s)");
        return;
      }
      const auto* type = resolved_type(_s.sem, args[0]);
      if (!type || type->kind == ::bucle::sem::TypeKind::Error ||
          is_integer_storage_type(type) ||
          type->kind == ::bucle::sem::TypeKind::Real)
        return;
      if (!refuse_function_value_without_arguments(_s, args[0]))
        ::bucle::sem::helpers::addDiagnostic(
            _s.sem, args[0],
            name + " requires a numeric argument, not '" +
                describe_type(type) + "'");
      // Abs and Sqr are typed as their argument, so the refused call would be
      // reported again wherever its result is used.
      _s.sem.resolvedType[_s.currentNode] =
          ::bucle::sem::helpers::ensureBuiltinType(_s.sem, "error");
      return;
    }
    if (builtin != Bk::Length && builtin != Bk::Concat && builtin != Bk::Copy &&
        builtin != Bk::Pos && builtin != Bk::Insert && builtin != Bk::Delete &&
        builtin != Bk::ArgumentString)
      return;
    // BUCLE/CMDLN-ARGS-1: ParamStr(i) takes exactly one integer. Checked here,
    // before lowering, because a real or string index would otherwise reach
    // the runtime call as the wrong type (SG1).
    if (builtin == Bk::ArgumentString) {
      if (args.size() != 1) {
        ::bucle::sem::helpers::addDiagnostic(
            _s.sem, _s.currentNode, "ParamStr expects 1 argument(s)");
        return;
      }
      const auto* type = resolved_type(_s.sem, args[0]);
      if (!type || type->kind != ::bucle::sem::TypeKind::Integer)
        ::bucle::sem::helpers::addDiagnostic(
            _s.sem, args[0], "ParamStr requires an integer argument");
      return;
    }
    const std::size_t expected = builtin == Bk::Length ? 1U
        : ((builtin == Bk::Concat || builtin == Bk::Pos) ? 2U : 3U);
    if (args.size() != expected) {
      ::bucle::sem::helpers::addDiagnostic(
          _s.sem, _s.currentNode,
          "string builtin expects " + std::to_string(expected) + " argument(s)");
      return;
    }
    const auto require_string = [&](std::size_t index) {
      if (!::bucle::sem::helpers::isStringLike(resolved_type(_s.sem, args[index])))
        ::bucle::sem::helpers::addDiagnostic(
            _s.sem, args[index], "string builtin requires a string argument");
    };
    const auto require_integer = [&](std::size_t index) {
      const auto* type = resolved_type(_s.sem, args[index]);
      if (!type || type->kind != ::bucle::sem::TypeKind::Integer)
        ::bucle::sem::helpers::addDiagnostic(
            _s.sem, args[index], "string builtin requires an integer argument");
    };
    require_string(0);
    if (builtin == Bk::Concat || builtin == Bk::Pos) require_string(1);
    if (builtin == Bk::Copy || builtin == Bk::Delete) {
      require_integer(1);
      require_integer(2);
    }
    if (builtin == Bk::Insert) {
      require_string(1);
      require_integer(2);
    }
    // PASCALLI/SEM-FIX-11: Insert stores into its second argument and Delete
    // into its first, so each target must be a variable Read could store
    // into. A literal, a constant, a call's result, an expression or a `const`
    // parameter, bare or selected, compiled and the store was lost. A `const`
    // parameter is reported at its name, as an assignment to it is.
    if (builtin == Bk::Insert || builtin == Bk::Delete) {
      const auto* target = args[builtin == Bk::Insert ? 1U : 0U];
      if (::bucle::sem::helpers::isStringLike(resolved_type(_s.sem, target)) &&
          !is_assignable_reference(_s.sem, target)) {
        if (const auto* root = const_parameter_root(_s.sem, target))
          ::bucle::sem::helpers::addDiagnostic(
              _s.sem, root,
              "cannot assign to 'const' parameter '" +
                  _s.sem.resolvedSymbol.find(root)->second->name + "'");
        else
          ::bucle::sem::helpers::addDiagnostic(
              _s.sem, target,
              std::string(builtin == Bk::Insert ? "Insert" : "Delete") +
                  " requires a variable argument");
      }
    }
    return;
  }

  const ::bucle::ast::BaseASTNode* callee = nullptr;
  _s.currentNode->getField("CALLEE", callee);
  auto symbolIt = _s.sem.resolvedSymbol.find(callee);
  if (symbolIt == _s.sem.resolvedSymbol.end() || !symbolIt->second ||
      !symbolIt->second->declaredType)
    return;
  const auto* routine = symbolIt->second->declaredType;
  const std::size_t offset =
      routine->kind == ::bucle::sem::TypeKind::Function ? 1U : 0U;
  for (std::size_t i = 0; i < args.size() && offset + i < routine->params.size(); ++i)
    validate_fixed_literal(_s, routine->params[offset + i], args[i]);
}

// PASCALLI/CHAR-LITERAL (DG-CHAR-LITERAL-A): a one-character literal passed to
// a char value parameter, or to Ord, Succ and Pred, is a char. Run in
// resolve_types, so `Succ('a')` takes its char result type from the argument,
// and again in validate_contracts, where every routine's signature is built.
// A function's name passed to a function value parameter is retyped there too
// (PASCALLI/VAR-FUNC-FIX-1), before the core check compares its signature.
void hook_pascalli_char_literal_arguments(::bucle::sem::SemOpState& _s) {
  if (!_s.currentNode) return;
  const ::bucle::ast::BaseASTNode* argsHead = nullptr;
  _s.currentNode->getField("ARGUMENTS", argsHead);
  const auto args = sequence_items(argsHead);

  auto builtinIt = _s.sem.resolvedCall.find(_s.currentNode);
  if (builtinIt != _s.sem.resolvedCall.end()) {
    using Bk = ::bucle::sem::BuiltinKind;
    const Bk builtin = builtinIt->second.builtin;
    if ((builtin == Bk::Ord || builtin == Bk::Succ || builtin == Bk::Pred) &&
        args.size() == 1)
      retype_char_literal(_s.sem, args[0]);
    return;
  }

  const ::bucle::ast::BaseASTNode* callee = nullptr;
  _s.currentNode->getField("CALLEE", callee);
  auto symbolIt = _s.sem.resolvedSymbol.find(callee);
  if (symbolIt == _s.sem.resolvedSymbol.end() || !symbolIt->second) return;
  const auto* routine = symbolIt->second->declaredType;
  using TK = ::bucle::sem::TypeKind;
  if (!routine || (routine->kind != TK::Function && routine->kind != TK::Procedure))
    return;
  // A `var` or `out` parameter takes a variable, never a literal; the call
  // check reports that.
  using PM = ::bucle::sem::ParamMode;
  const std::size_t offset = routine->kind == TK::Function ? 1U : 0U;
  for (std::size_t i = 0;
       i < args.size() && i < routine->paramModes.size() &&
       offset + i < routine->params.size();
       ++i) {
    const auto* param = routine->params[offset + i];
    const PM mode = routine->paramModes[i];
    if (param && param->kind == TK::Char && mode != PM::Reference &&
        mode != PM::Out)
      retype_char_literal(_s.sem, args[i]);
    if (is_routine_type(param) && mode != PM::Reference && mode != PM::Out)
      retype_function_name(_s.sem, args[i], param);
  }
}

// PASCALLI/CHAR-LITERAL (DG-CHAR-LITERAL-C): the bounds of `lo..hi` in a set
// constructor are two ordinals of one type. Runs before the range takes its
// low bound's type. A bound that fails is typed `error`, so the set it builds
// reports nothing further.
void hook_pascalli_set_range_bounds(::bucle::sem::SemOpState& _s) {
  if (!_s.currentNode) return;
  const ::bucle::ast::BaseASTNode* low = nullptr;
  const ::bucle::ast::BaseASTNode* high = nullptr;
  _s.currentNode->getField("LOW", low);
  _s.currentNode->getField("HIGH", high);
  retype_char_literal(_s.sem, low);
  retype_char_literal(_s.sem, high);
  const auto* error = ::bucle::sem::helpers::ensureBuiltinType(_s.sem, "error");
  for (const auto* bound : {low, high}) {
    const auto* type = resolved_type(_s.sem, bound);
    if (!bound || !type || type->kind == ::bucle::sem::TypeKind::Error ||
        is_ordinal_type(type))
      continue;
    ::bucle::sem::helpers::addDiagnostic(
        _s.sem, bound,
        "a set element must be an ordinal value, not '" +
            describe_type(type) + "'");
    _s.sem.resolvedType[bound] = error;
  }
  const auto* lowType = resolved_type(_s.sem, low);
  const auto* highType = resolved_type(_s.sem, high);
  if (!ordinals_compatible(lowType, highType)) {
    ::bucle::sem::helpers::addDiagnostic(
        _s.sem, high,
        "set range bound of type '" + describe_type(highType) +
            "' does not match low bound of type '" + describe_type(lowType) +
            "'");
    _s.sem.resolvedType[high] = error;
  }
}

// PASCALLI/CHAR-LITERAL (DG-CHAR-LITERAL-C): every element of a set
// constructor is an ordinal of the first element's type, which is the base the
// set takes. Before, the first element alone was read, so `['a', 1]` built a
// set and `['a']` built a set of string that lowering could not fill.
void hook_pascalli_set_literal_elements(::bucle::sem::SemOpState& _s) {
  if (!_s.currentNode) return;
  const ::bucle::ast::BaseASTNode* elementsHead = nullptr;
  _s.currentNode->getField("ELEMENTS", elementsHead);
  const auto* error = ::bucle::sem::helpers::ensureBuiltinType(_s.sem, "error");
  const ::bucle::sem::Type* base = nullptr;
  for (const auto* element : sequence_items(elementsHead)) {
    retype_char_literal(_s.sem, element);
    const auto* type = resolved_type(_s.sem, element);
    if (!type || type->kind == ::bucle::sem::TypeKind::Error) continue;
    if (!is_ordinal_type(type)) {
      ::bucle::sem::helpers::addDiagnostic(
          _s.sem, element,
          "a set element must be an ordinal value, not '" +
              describe_type(type) + "'");
      _s.sem.resolvedType[element] = error;
      continue;
    }
    if (!base) {
      base = type;
      continue;
    }
    if (ordinals_compatible(base, type)) continue;
    ::bucle::sem::helpers::addDiagnostic(
        _s.sem, element,
        "set element of type '" + describe_type(type) +
            "' does not match first element of type '" + describe_type(base) +
            "'");
    _s.sem.resolvedType[element] = error;
  }
}

// PASCALLI/CHAR-LITERAL (DG-CHAR-LITERAL-C): a case selector is an ordinal and
// each label is of its type. Before, nothing was checked: `case c of 1:`
// compiled and never matched, and a string label failed IR verification.
void hook_pascalli_validate_case_labels(::bucle::sem::SemOpState& _s) {
  if (!_s.currentNode) return;
  const ::bucle::ast::BaseASTNode* selector = nullptr;
  const ::bucle::ast::BaseASTNode* itemsHead = nullptr;
  _s.currentNode->getField("VALUE", selector);
  _s.currentNode->getField("CASE_ITEMS", itemsHead);
  const auto* selectorType = resolved_type(_s.sem, selector);
  if (!selectorType || selectorType->kind == ::bucle::sem::TypeKind::Error)
    return;
  if (!is_ordinal_type(selectorType)) {
    ::bucle::sem::helpers::addDiagnostic(
        _s.sem, selector,
        "case selector must be an ordinal value, not '" +
            describe_type(selectorType) + "'");
    return;
  }
  for (const auto* item : sequence_items(itemsHead)) {
    const ::bucle::ast::BaseASTNode* labelsHead = nullptr;
    item->getField("SELECTORS", labelsHead);
    for (const auto* label : sequence_items(labelsHead)) {
      retype_char_literal(_s.sem, label);
      const auto* labelType = resolved_type(_s.sem, label);
      if (ordinals_compatible(selectorType, labelType)) continue;
      ::bucle::sem::helpers::addDiagnostic(
          _s.sem, label,
          "case label of type '" + describe_type(labelType) +
              "' does not match selector of type '" +
              describe_type(selectorType) + "'");
    }
  }
}

// PASCALLI/CHAR-LITERAL (DG-CHAR-LITERAL-C): a `for` control variable is an
// ordinal and both bounds are of its type. Before, `for c := 'a' to 'c'`
// stored a string's address into the char and counted from there.
void hook_pascalli_validate_for_bounds(::bucle::sem::SemOpState& _s) {
  if (!_s.currentNode) return;
  const ::bucle::ast::BaseASTNode* variable = nullptr;
  _s.currentNode->getField("VARIABLE", variable);
  const auto* variableType = resolved_type(_s.sem, variable);
  if (!variableType || variableType->kind == ::bucle::sem::TypeKind::Error)
    return;
  if (!is_ordinal_type(variableType)) {
    ::bucle::sem::helpers::addDiagnostic(
        _s.sem, variable,
        "for-loop control variable must be an ordinal variable, not '" +
            describe_type(variableType) + "'");
    return;
  }
  for (const char* field : {"INITIALIZATION", "CONDITION"}) {
    const ::bucle::ast::BaseASTNode* bound = nullptr;
    _s.currentNode->getField(field, bound);
    retype_char_literal(_s.sem, bound);
    const auto* boundType = resolved_type(_s.sem, bound);
    if (!bound || ordinals_compatible(variableType, boundType)) continue;
    ::bucle::sem::helpers::addDiagnostic(
        _s.sem, bound,
        "for-loop bound of type '" + describe_type(boundType) +
            "' does not match control variable of type '" +
            describe_type(variableType) + "'");
  }
}

void hook_forward_decl_mark(::bucle::sem::SemOpState& _s) {
  if (!decl_is_forward(*_s.currentNode)) return;
  const ::bucle::ast::BaseASTNode* identNode = nullptr;
  _s.currentNode->getField("IDENT", identNode);
  if (!identNode) return;
  auto symIt = _s.sem.resolvedSymbol.find(identNode);
  if (symIt != _s.sem.resolvedSymbol.end() && symIt->second)
    const_cast<::bucle::sem::Symbol*>(symIt->second)->isForward = true;
}

// BUCHAR/1-43 - the child-process surface over BUCLE/SYSTEM, in PASCALLI.
//
// The surface is BUCLE's and the spelling is the language's, which is the rule
// the clocks and the argument readers already follow here: `ExecuteProcess` and
// `CaptureProcess` reach core's ProcessRun and ProcessCapture through
// `tables.builtins`, and core learns neither word (LA1). The names are FPC's,
// because a Pascal reader looking for "run a program" looks for
// `ExecuteProcess` before anything this repository could invent.
//
// `TProcStatus` restates BUCLE_PROC_* one for one and `TProcessResult` is the
// record `CaptureProcess` answers. Both are interned rather than declared in a
// unit, exactly as BUCHAR interns `proc_status` and `process_results`: a
// predeclared type needs no `uses` clause and cannot be shadowed by an
// incomplete copy of itself.
//
// HAND-SYNC OBLIGATION, in two directions. Sideways, to
// src/compiler/backend/runtime/fragments/bucle_rt_platform.h's BUCLE_PROC_*
// vocabulary, which tests/runtime/check_vocabulary_agreement.py enforces.
// Downwards, to the Tier-B lowering arm in
// src/compiler/lowering/ops/lower_ops.cpp, which writes the four fields
// POSITIONALLY - status, code, output, error - because core must learn no
// PASCALLI member name. That arm verifies the four KINDS before it writes, so a
// reordering here lowers to nothing rather than swapping two fields silently.
static const char* const kPascalliProcStatusNames[] = {
    "ProcOk",             // BUCLE_PROC_OK
    "ProcInvalid",        // BUCLE_PROC_INVALID
    "ProcNotFound",       // BUCLE_PROC_NOT_FOUND
    "ProcNotExecutable",  // BUCLE_PROC_NOT_EXECUTABLE
    "ProcDenied",         // BUCLE_PROC_DENIED
    "ProcUnavailable",    // BUCLE_PROC_UNAVAILABLE
    "ProcCapture",        // BUCLE_PROC_CAPTURE
    "ProcPlatform"        // BUCLE_PROC_PLATFORM
};
static const std::size_t kPascalliProcStatusCount =
    sizeof(kPascalliProcStatusNames) / sizeof(kPascalliProcStatusNames[0]);

static const char* const kPascalliProcessResultFields[] = {"status", "code",
                                                           "output", "error"};

static const ::bucle::sem::Type* pascalli_ensure_proc_status_type(
    ::bucle::sem::Context& sem) {
  for (const auto& ty : sem.types) {
    if (ty && ty->kind == ::bucle::sem::TypeKind::Enum
        && ty->name == "TProcStatus")
      return ty.get();
  }
  std::vector<std::string> names;
  names.reserve(kPascalliProcStatusCount);
  for (std::size_t i = 0; i < kPascalliProcStatusCount; ++i)
    names.emplace_back(kPascalliProcStatusNames[i]);
  return ::bucle::sem::helpers::createEnumType(sem, "TProcStatus", names);
}

static const ::bucle::sem::Type* pascalli_ensure_process_result_type(
    ::bucle::sem::Context& sem) {
  for (const auto& ty : sem.types) {
    if (ty && ty->kind == ::bucle::sem::TypeKind::Record
        && ty->name == "TProcessResult")
      return ty.get();
  }
  const ::bucle::sem::Type* statusTy = pascalli_ensure_proc_status_type(sem);
  const ::bucle::sem::Type* intTy =
      ::bucle::sem::helpers::ensureBuiltinType(sem, "integer");
  const ::bucle::sem::Type* strTy =
      ::bucle::sem::helpers::ensureBuiltinType(sem, "string");
  std::vector<std::string> names;
  names.reserve(4);
  for (std::size_t i = 0; i < 4; ++i)
    names.emplace_back(kPascalliProcessResultFields[i]);
  const std::vector<const ::bucle::sem::Type*> types = {statusTy, intTy, strTy,
                                                        strTy};
  return ::bucle::sem::helpers::createRecordType(sem, "TProcessResult", names,
                                                 types);
}

void hook_pascalli_declare_proc_names(::bucle::sem::SemOpState& _s) {
  if (!_s.currentNode) return;

  // The program or unit root's OWNING scope. Reading enclosingScope here yields
  // null at a root, and the hook would then declare nothing at all - which
  // presents as "unknown identifier ProcOk" a whole pass later rather than as a
  // missing declaration here.
  const ::bucle::sem::Scope* scope = _s.enclosingScope;
  auto owning = _s.sem.owningScope.find(_s.currentNode);
  if (owning != _s.sem.owningScope.end() && owning->second)
    scope = owning->second;
  if (!scope) return;

  const ::bucle::sem::Type* statusTy = pascalli_ensure_proc_status_type(_s.sem);
  const ::bucle::sem::Type* recordTy =
      pascalli_ensure_process_result_type(_s.sem);

  const struct {
    const char* name;
    const ::bucle::sem::Type* type;
  } typeNames[] = {{"TProcStatus", statusTy}, {"TProcessResult", recordTy}};
  for (const auto& entry : typeNames) {
    const auto* sym = ::bucle::sem::helpers::declareSymbol(
        _s.sem, scope, ::bucle::sem::SymbolKind::TypeName, entry.name,
        /*declNode=*/nullptr, /*isMutable=*/false, _s.package);
    if (sym) const_cast<::bucle::sem::Symbol*>(sym)->declaredType = entry.type;
  }

  for (std::size_t i = 0; i < kPascalliProcStatusCount; ++i) {
    const auto* sym = ::bucle::sem::helpers::declareSymbol(
        _s.sem, scope, ::bucle::sem::SymbolKind::Constant,
        kPascalliProcStatusNames[i], /*declNode=*/nullptr, /*isMutable=*/false,
        _s.package);
    if (sym) const_cast<::bucle::sem::Symbol*>(sym)->declaredType = statusTy;
  }
}

// `ExecuteProcess(path, arg...)` and `CaptureProcess(path, arg...)`.
//
// One implementation for two builtins because they differ only in what they
// answer. Both are variadic over strings and neither takes a collection, which
// is DG-1-43-D: BUCLE/SYSTEM takes a count and an array of C strings, and a
// PASCALLI `array of string` is a different shape from a BUCHAR `list[string]`
// and from BUBAS's nothing - so the vector is spelled at the call and core
// materialises it from the operands.
//
// TWO REGISTERED HOOKS OVER ONE BODY, and the reason is structural rather than
// stylistic. `set_type_from_callee_return_type` writes `error` for any call
// whose callee is not a resolved Function symbol, which every builtin call is,
// and the rule that repairs it - `set_type_from_builtin_call_table` - can only
// name a type core's builtin table knows. A RECORD is not such a type, so
// CaptureProcess's result has to be reinstated by hand, and it has to be
// reinstated in BOTH passes that run those two ops. Reporting from both would
// then report every diagnostic twice, so the validating spelling is the one
// registered in `validate_contracts` and the typing spelling is the one in
// `resolve_types`.
static void pascalli_proc_call_impl(::bucle::sem::SemOpState& _s,
                                    bool reportDiagnostics) {
  if (!_s.currentNode) return;
  auto callIt = _s.sem.resolvedCall.find(_s.currentNode);
  if (callIt == _s.sem.resolvedCall.end()) return;
  const auto builtin = callIt->second.builtin;
  const bool capturing = builtin == ::bucle::sem::BuiltinKind::ProcessCapture;
  if (builtin != ::bucle::sem::BuiltinKind::ProcessRun && !capturing) return;

  const std::string spelling = capturing ? "CaptureProcess" : "ExecuteProcess";

  // A definite type even on a bad call, so a later pass sees a usable type
  // rather than cascading and the diagnostic is produced at the call, with a
  // location (SG1).
  _s.sem.resolvedType[_s.currentNode] =
      capturing ? pascalli_ensure_process_result_type(_s.sem)
                : ::bucle::sem::helpers::ensureBuiltinType(_s.sem, "integer");
  if (!reportDiagnostics) return;

  const ::bucle::ast::BaseASTNode* argsHead = nullptr;
  _s.currentNode->getField("ARGUMENTS", argsHead);
  const auto args = sequence_items(argsHead);

  if (args.empty()) {
    ::bucle::sem::helpers::addDiagnostic(
        _s.sem, _s.currentNode,
        spelling + " expects at least 1 argument: the executable's own path, "
                   "which nothing searches for");
    return;
  }
  for (std::size_t i = 0; i < args.size(); ++i) {
    if (::bucle::sem::helpers::isStringLike(resolved_type(_s.sem, args[i])))
      continue;
    ::bucle::sem::helpers::addDiagnostic(
        _s.sem, args[i],
        i == 0 ? spelling + " requires a string path"
               : spelling + " requires string arguments");
  }
}

void hook_pascalli_proc_call_type(::bucle::sem::SemOpState& _s) {
  pascalli_proc_call_impl(_s, /*reportDiagnostics=*/false);
}

void hook_pascalli_proc_call_validate(::bucle::sem::SemOpState& _s) {
  pascalli_proc_call_impl(_s, /*reportDiagnostics=*/true);
}

void hook_procedure_decl_type(::bucle::sem::SemOpState& _s) {
  forward_decl_validate_and_build(_s, "Procedure", "");
}

void hook_function_decl_type(::bucle::sem::SemOpState& _s) {
  forward_decl_validate_and_build(_s, "Function", "RETURNTYPE");
}

// PASCALLI/SEM-FIX-3: a name used where no declaration reaches it. Unbound, a
// value read 0, a subscript or field base and an assignment target lowered to
// nothing, and a call failed in lowering (SG1).
void hook_pascalli_check_unknown_identifier(::bucle::sem::SemOpState& _s) {
  if (!_s.currentNode) return;
  std::string role;
  _s.currentNode->getFieldStr("role", role);
  if (is_declaration_role(role) || is_unscoped_name_role(role)) return;
  // A label needs no `label` declaration: `goto skip; ... skip: ...` is the
  // accepted form the language guide shows.
  if (role == "goto_label" || role == "label_entry_point") return;
  if (_s.sem.resolvedSymbol.count(_s.currentNode) ||
      _s.sem.resolvedCall.count(_s.currentNode))
    return;
  const auto* type = resolved_type(_s.sem, _s.currentNode);
  if (type && type->kind != ::bucle::sem::TypeKind::Error) return;
  std::string name;
  _s.currentNode->getFieldStr("identifier", name);
  if (name.empty()) return;
  ::bucle::sem::helpers::addDiagnostic(_s.sem, _s.currentNode,
                                       "unknown identifier '" + name + "'");
}

// PASCALLI/SEM-FIX-3: a name declared twice in one scope. The second
// declaration reused the first one's symbol, so `var r: R` beside `type R` made
// every `r` the type. Names are case-insensitive, so `r` and `R` are one name.
// A predeclared name, such as `ProcOk`, has no declaring node and shares the
// program's scope, so a declaration of it is a duplicate too.
void hook_pascalli_check_redeclaration(::bucle::sem::SemOpState& _s) {
  if (!_s.currentNode) return;
  std::string role;
  _s.currentNode->getFieldStr("role", role);
  if (!is_declaration_role(role)) return;
  auto symIt = _s.sem.resolvedSymbol.find(_s.currentNode);
  if (symIt == _s.sem.resolvedSymbol.end() || !symIt->second) return;
  const auto& sym = *symIt->second;
  if (sym.declNode == _s.currentNode ||
      sym.kind == ::bucle::sem::SymbolKind::Builtin)
    return;
  if (completes_routine_heading(_s.sem, sym, *_s.currentNode, role)) return;
  std::string name;
  _s.currentNode->getFieldStr("identifier", name);
  std::string message = "duplicate identifier '" + name + "': the " +
                        symbol_kind_word(sym.kind) + " '" + sym.name + "' is ";
  if (!sym.declNode)
    message += "predeclared";
  else
    message += "already declared in this scope";
  if (sym.declNode && sym.declNode->hasToken())
    message += " at line " + std::to_string(sym.declNode->getToken().loc.line);
  ::bucle::sem::helpers::addDiagnostic(_s.sem, _s.currentNode, message);
}

// PASCALLI/LOWER-FIX-2: a function's bare name is a call of it, so a function
// that takes arguments cannot be named alone as a value or a pointer base.
// Semantics typed `i := Half`, `1 + Half` and `writeln(Half)` as Half's result
// and lowering emitted a call with no arguments, which BIR verification
// refused. Run after validate_contracts, which types a name as the function
// itself where a function value is expected. Inside its own body the name is
// the result variable.
void hook_pascalli_check_function_name_arguments(::bucle::sem::SemOpState& _s) {
  if (!_s.currentNode) return;
  std::string role;
  _s.currentNode->getFieldStr("role", role);
  if (role != "variable_operand_rhs" && role != "pointer_base") return;
  auto symIt = _s.sem.resolvedSymbol.find(_s.currentNode);
  if (symIt == _s.sem.resolvedSymbol.end() || !symIt->second) return;
  const auto* symbol = symIt->second;
  const auto* declared = symbol->declaredType;
  if (symbol->kind != ::bucle::sem::SymbolKind::Function || !declared ||
      declared->kind != ::bucle::sem::TypeKind::Function ||
      declared->paramModes.empty())
    return;
  // A name typed `error` was refused already, as a routine argument of
  // another signature is.
  const auto* type = resolved_type(_s.sem, _s.currentNode);
  if (type == declared || (type && type->kind == ::bucle::sem::TypeKind::Error) ||
      ::bucle::sem::helpers::insideOwnRoutine(_s.sem, _s.currentNode, symbol))
    return;
  ::bucle::sem::helpers::addDiagnostic(_s.sem, _s.currentNode,
      "call to '" + symbol->name + "' expects " +
          std::to_string(declared->paramModes.size()) +
          " argument(s), but 0 provided");
  _s.sem.resolvedType[_s.currentNode] =
      ::bucle::sem::helpers::ensureBuiltinType(_s.sem, "error");
}

// PASCALLI/SEM-FIX-5: a type name that names no type. It was typed `error`,
// which every compatibility check admits, so `var q: foo` compiled and a later
// use reached lowering untyped. Runs after set_type_from_scalar_field, which
// leaves `error` for a name it cannot resolve and the builtin `void` for
// `void`, which PASCALLI cannot spell either. A type declared later is not yet
// resolved here and is reported, except as the target of a pointer type in its
// own section (PASCALLI/LOWER-FIX-8), which is left `error` for
// hook_pascalli_resolve_forward_pointers. An alias whose own type failed is
// typed `error` by resolve_type_alias and reported no further.
void hook_pascalli_check_type_name(::bucle::sem::SemOpState& _s) {
  if (!_s.currentNode) return;
  using TK = ::bucle::sem::TypeKind;
  const auto* type = resolved_type(_s.sem, _s.currentNode);
  if (type && type->kind != TK::Error && type->kind != TK::Void) return;
  std::string name;
  if (!_s.currentNode->getFieldStr("tname", name) || name.empty()) return;
  const ::bucle::sem::Symbol* symbol =
      _s.enclosingScope ? ::bucle::sem::helpers::lookupSymbol(
                              _s.enclosingScope, name, _s.package)
                        : nullptr;
  if (!symbol) {
    const std::string key = ::bucle::sem::canonicalize_name(
        name, _s.package.namePolicy.caseSensitive);
    for (const auto* unitScope : _s.sem.unitScopes) {
      if (!unitScope) continue;
      auto it = unitScope->names.find(key);
      if (it != unitScope->names.end() && it->second) {
        symbol = it->second;
        break;
      }
    }
  }
  std::string message;
  if (!symbol) {
    message = "unknown type '" + name + "'";
  } else if (symbol->kind != ::bucle::sem::SymbolKind::TypeName) {
    const std::string word = symbol_kind_word(symbol->kind);
    message = word == "name" ? "'" + name + "' is not a type"
                             : "'" + name + "' is a " + word + ", not a type";
  } else if (!symbol->declaredType) {
    if (!is_forward_pointer_target(*_s.currentNode, *symbol))
      message = "type '" + name + "' is used before its declaration";
  } else if (symbol->declaredType->kind != TK::Error) {
    // A type the program names `void` is its own, not the builtin.
    _s.sem.resolvedType[_s.currentNode] = symbol->declaredType;
    return;
  }
  if (!message.empty())
    ::bucle::sem::helpers::addDiagnostic(_s.sem, _s.currentNode, message);
  _s.sem.resolvedType[_s.currentNode] =
      ::bucle::sem::helpers::ensureBuiltinType(_s.sem, "error");
}

// PASCALLI/LOWER-FIX-8: once a type section is resolved, gives each pointer
// type in it the target hook_pascalli_check_type_name left `error` for want of
// a type. The pointer type is completed in place, so every alias, field and
// variable that already holds it sees the target, and a record whose field
// points at the record itself becomes the cycle record - pointer - record.
// A target whose own type failed was reported where it failed and stays
// `error`.
void hook_pascalli_resolve_forward_pointers(::bucle::sem::SemOpState& _s) {
  if (!_s.currentNode) return;
  using TK = ::bucle::sem::TypeKind;
  const ::bucle::ast::BaseASTNode& section = *_s.currentNode;
  find_node_below(&section, [&_s, &section](const ::bucle::ast::BaseASTNode& node) {
    const ::bucle::ast::BaseASTNode* target = nullptr;
    if (!node_is(node, "PointerTypeASTNode") ||
        !node.getField("ELEMENT_TYPE", target) || !target)
      return false;
    const auto* pointer = resolved_type(_s.sem, &node);
    const auto* left = resolved_type(_s.sem, target);
    std::string name;
    if (!pointer || pointer->kind != TK::Pointer || !left ||
        left->kind != TK::Error || !target->getFieldStr("tname", name) ||
        name.empty())
      return false;
    // The scope hook_pascalli_check_type_name looked the name up in.
    auto scopeIt = _s.sem.owningScope.find(target);
    const ::bucle::sem::Symbol* symbol =
        scopeIt != _s.sem.owningScope.end() && scopeIt->second
            ? ::bucle::sem::helpers::lookupSymbol(scopeIt->second, name, _s.package)
            : nullptr;
    if (!symbol || symbol->kind != ::bucle::sem::SymbolKind::TypeName ||
        !symbol->declaredType || symbol->declaredType->kind == TK::Error ||
        !section_declares(section, symbol->declNode))
      return false;
    _s.sem.resolvedType[target] = symbol->declaredType;
    const_cast<::bucle::sem::Type*>(pointer)->pointeeType = symbol->declaredType;
    return false;
  });
}

void registerPascalliSemExtensions() {
    ::bucle::sem::registerSemStateHook("pascalli",
        "hook_fold_const_declaration",
        &::bucle::langs::pascalli::sem::hook_fold_const_declaration);
    ::bucle::sem::registerSemStateHook("pascalli",
        "hook_resolve_set_type_for_decl",
        &::bucle::langs::pascalli::sem::hook_resolve_set_type_for_decl);
    ::bucle::sem::registerSemStateHook("pascalli",
        "hook_resolve_fixed_string_type",
        &::bucle::langs::pascalli::sem::hook_resolve_fixed_string_type);
    ::bucle::sem::registerSemStateHook("pascalli",
        "hook_resolve_binary_operator_type",
        &::bucle::langs::pascalli::sem::hook_resolve_binary_operator_type);
    ::bucle::sem::registerSemStateHook("pascalli",
        "hook_resolve_unary_operator_type",
        &::bucle::langs::pascalli::sem::hook_resolve_unary_operator_type);
    ::bucle::sem::registerSemStateHook("pascalli",
        "hook_validate_assignment",
        &::bucle::langs::pascalli::sem::hook_validate_assignment);
    ::bucle::sem::registerSemStateHook("pascalli",
        "hook_validate_fixed_string_call",
        &::bucle::langs::pascalli::sem::hook_validate_fixed_string_call);
    ::bucle::sem::registerSemStateHook("pascalli",
        "hook_forward_decl_mark",
        &::bucle::langs::pascalli::sem::hook_forward_decl_mark);
    ::bucle::sem::registerSemStateHook("pascalli",
        "hook_procedure_decl_type",
        &::bucle::langs::pascalli::sem::hook_procedure_decl_type);
    ::bucle::sem::registerSemStateHook("pascalli",
        "hook_function_decl_type",
        &::bucle::langs::pascalli::sem::hook_function_decl_type);
    // BUCHAR/1-43 - the child-process surface
    ::bucle::sem::registerSemStateHook("pascalli",
        "hook_pascalli_declare_proc_names",
        &::bucle::langs::pascalli::sem::hook_pascalli_declare_proc_names);
    ::bucle::sem::registerSemStateHook("pascalli",
        "hook_pascalli_proc_call_type",
        &::bucle::langs::pascalli::sem::hook_pascalli_proc_call_type);
    ::bucle::sem::registerSemStateHook("pascalli",
        "hook_pascalli_proc_call_validate",
        &::bucle::langs::pascalli::sem::hook_pascalli_proc_call_validate);
    // PASCALLI/CHAR-LITERAL - a one-character literal is a char where one is
    // expected, and ordinal positions are checked against their type
    ::bucle::sem::registerSemStateHook("pascalli",
        "hook_pascalli_char_literal_arguments",
        &::bucle::langs::pascalli::sem::hook_pascalli_char_literal_arguments);
    ::bucle::sem::registerSemStateHook("pascalli",
        "hook_pascalli_set_range_bounds",
        &::bucle::langs::pascalli::sem::hook_pascalli_set_range_bounds);
    ::bucle::sem::registerSemStateHook("pascalli",
        "hook_pascalli_set_literal_elements",
        &::bucle::langs::pascalli::sem::hook_pascalli_set_literal_elements);
    ::bucle::sem::registerSemStateHook("pascalli",
        "hook_pascalli_validate_case_labels",
        &::bucle::langs::pascalli::sem::hook_pascalli_validate_case_labels);
    ::bucle::sem::registerSemStateHook("pascalli",
        "hook_pascalli_validate_for_bounds",
        &::bucle::langs::pascalli::sem::hook_pascalli_validate_for_bounds);
    // PASCALLI/SEM-FIX-3 - unknown and duplicate identifiers
    ::bucle::sem::registerSemStateHook("pascalli",
        "hook_pascalli_check_unknown_identifier",
        &::bucle::langs::pascalli::sem::hook_pascalli_check_unknown_identifier);
    ::bucle::sem::registerSemStateHook("pascalli",
        "hook_pascalli_check_redeclaration",
        &::bucle::langs::pascalli::sem::hook_pascalli_check_redeclaration);
    // PASCALLI/LOWER-FIX-2 - a function that takes arguments named alone
    ::bucle::sem::registerSemStateHook("pascalli",
        "hook_pascalli_check_function_name_arguments",
        &::bucle::langs::pascalli::sem::hook_pascalli_check_function_name_arguments);
    // PASCALLI/SEM-FIX-5 - a type name that names no type
    ::bucle::sem::registerSemStateHook("pascalli",
        "hook_pascalli_check_type_name",
        &::bucle::langs::pascalli::sem::hook_pascalli_check_type_name);
    // PASCALLI/LOWER-FIX-8 - a pointer type naming a type declared after it
    ::bucle::sem::registerSemStateHook("pascalli",
        "hook_pascalli_resolve_forward_pointers",
        &::bucle::langs::pascalli::sem::hook_pascalli_resolve_forward_pointers);

}

} // namespace bucle::langs::pascalli::sem
