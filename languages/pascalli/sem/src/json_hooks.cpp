// =============================================
// File: languages\pascalli\sem\src\json_hooks.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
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
#include <bucle/compiler/sem/symbol.hpp>
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>
#include <bucle/langs/pascalli/sem/package.hpp>

#include <string>

namespace bucle::langs::pascalli::sem {
namespace {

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

// Returns true when the binary operator is a set-specific op and the result type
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

} // namespace

void hook_resolve_set_type_for_decl(::bucle::sem::SemOpState& _s) {
  impl_resolve_set_type_if_needed(*_s.currentNode, _s.sem);
}

void hook_resolve_binary_operator_type(::bucle::sem::SemOpState& _s) {
  if (!try_set_operator_typing_impl(*_s.currentNode, _s.sem))
    ::bucle::sem::ops::impl_sem_apply_binary_operator_typing(
        _s, "oper", "LHS", "RHS", "binaryOperatorTyping");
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

void hook_procedure_decl_type(::bucle::sem::SemOpState& _s) {
  forward_decl_validate_and_build(_s, "Procedure", "");
}

void hook_function_decl_type(::bucle::sem::SemOpState& _s) {
  forward_decl_validate_and_build(_s, "Function", "RETURNTYPE");
}

void registerPascalliSemExtensions() {
    ::bucle::sem::registerSemStateHook("pascalli",
        "hook_resolve_set_type_for_decl",
        &::bucle::langs::pascalli::sem::hook_resolve_set_type_for_decl);
    ::bucle::sem::registerSemStateHook("pascalli",
        "hook_resolve_binary_operator_type",
        &::bucle::langs::pascalli::sem::hook_resolve_binary_operator_type);
    ::bucle::sem::registerSemStateHook("pascalli",
        "hook_forward_decl_mark",
        &::bucle::langs::pascalli::sem::hook_forward_decl_mark);
    ::bucle::sem::registerSemStateHook("pascalli",
        "hook_procedure_decl_type",
        &::bucle::langs::pascalli::sem::hook_procedure_decl_type);
    ::bucle::sem::registerSemStateHook("pascalli",
        "hook_function_decl_type",
        &::bucle::langs::pascalli::sem::hook_function_decl_type);

    // Hardcoded mode reads the name policy from this registry rather than the
    // JSON contract, so it stays free of semantic-contract I/O at runtime. The
    // generated SemanticPackage (sourced from pascalli_sem.json) is the single
    // source of truth; this just makes it reachable by language key.
    ::bucle::sem::registerLanguageNamePolicy("pascalli",
        get_pascalli_semantic_package().namePolicy);
}

} // namespace bucle::langs::pascalli::sem
