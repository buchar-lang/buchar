// =============================================
// File: languages\buchar\sem\src\json_hooks.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/sem/json_hooks.hpp>
#include <bucle/langs/buchar/sem/package.hpp>

#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/sem/helpers.hpp>
#include <bucle/compiler/sem/hook_registry.hpp>
#include <bucle/compiler/sem/ops/sem_ops.hpp>
#include <bucle/compiler/sem/symbol.hpp>
#include <bucle/compiler/sem/type.hpp>
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>

#include <iostream>
#include <string>
#include <unordered_set>

namespace bucle::langs::buchar::sem {

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_propagate_name_type
//
// Propagates the resolved type of the TYPE child to the single NAME identifier
// and to the NAME identifier's declared symbol.
//
// BUCHAR declarations use a single NAME child (IdentifierASTNode) rather than
// a IDENTIFIERS sequence, so impl_sem_propagate_child_type_to_declaration
// cannot be used directly.
//
// Called for: LetValueDeclASTNode, VarValueDeclASTNode, DefParamASTNode.
// ─────────────────────────────────────────────────────────────────────────────
void hook_buchar_propagate_name_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* nameNode = nullptr;
    s.currentNode->getField("NAME", nameNode);
    if (!nameNode) return;
    const ::bucle::ast::BaseASTNode* typeNode = nullptr;
    s.currentNode->getField("TYPE", typeNode);
    if (!typeNode) return;
    auto tit = s.sem.resolvedType.find(typeNode);
    if (tit == s.sem.resolvedType.end() || !tit->second) return;
    const ::bucle::sem::Type* t = tit->second;
    s.sem.resolvedType[s.currentNode] = t;
    s.sem.resolvedType[nameNode]       = t;
    s.sem.valueCategory[nameNode]      = ::bucle::sem::ValueCategory::LValue;
    auto symIt = s.sem.resolvedSymbol.find(nameNode);
    if (symIt != s.sem.resolvedSymbol.end() && symIt->second)
        const_cast<::bucle::sem::Symbol*>(symIt->second)->declaredType = t;
}

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_resolve_def_fn_type
//
// Builds a Function type for DefFunctionDeclASTNode and assigns it to the
// NAME identifier's declared symbol.
//
// BUCHAR parameters are linked via NEXT directly on DefParamASTNode, not
// wrapped in SequenceItemASTNode, so impl_sem_build_routine_type cannot be
// used directly.
// ─────────────────────────────────────────────────────────────────────────────
void hook_buchar_resolve_def_fn_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const auto& node = *s.currentNode;

    std::vector<const ::bucle::sem::Type*> paramTypes;
    std::vector<::bucle::sem::ParamMode>   paramModes;

    // Return type is the first entry (or void if absent)
    const ::bucle::ast::BaseASTNode* retTypeNode = nullptr;
    node.getField("RETURN_TYPE", retTypeNode);
    const ::bucle::sem::Type* retType = nullptr;
    if (retTypeNode) {
        auto it = s.sem.resolvedType.find(retTypeNode);
        if (it != s.sem.resolvedType.end()) retType = it->second;
    }
    if (!retType) retType = ::bucle::sem::helpers::ensureBuiltinType(s.sem, "void");
    paramTypes.push_back(retType);

    // Walk the PARAMS NEXT chain (DefParamASTNode linked list)
    const ::bucle::ast::BaseASTNode* param = nullptr;
    node.getField("PARAMS", param);
    std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
    while (param && seen.insert(param).second) {
        // The param's type was set by hook_buchar_propagate_name_type (called
        // for DefParamASTNode in postorder before DefFunctionDeclASTNode).
        auto tit = s.sem.resolvedType.find(param);
        const ::bucle::sem::Type* pt =
            (tit != s.sem.resolvedType.end()) ? tit->second
                                              : ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        paramTypes.push_back(pt);
        paramModes.push_back(::bucle::sem::ParamMode::Value);
        const ::bucle::ast::BaseASTNode* next = nullptr;
        param->getField("NEXT", next);
        param = next;
    }

    ::bucle::sem::Type* fnType = ::bucle::sem::helpers::ensureRoutineType(
        s.sem, ::bucle::sem::TypeKind::Function, paramTypes, paramModes);
    s.sem.resolvedType[&node] = fnType;

    const ::bucle::ast::BaseASTNode* nameNode = nullptr;
    node.getField("NAME", nameNode);
    if (nameNode) {
        s.sem.resolvedType[nameNode] = fnType;
        auto symIt = s.sem.resolvedSymbol.find(nameNode);
        if (symIt != s.sem.resolvedSymbol.end() && symIt->second)
            const_cast<::bucle::sem::Symbol*>(symIt->second)->declaredType = fnType;
    }
}

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_integer_promotion_warn
//
// D4=C: All integer arithmetic promotes to "int" (i64). This hook emits a
// compiler warning to stderr when two different integer-width types are mixed,
// so the user knows promotion is happening.
// ─────────────────────────────────────────────────────────────────────────────
static const std::unordered_set<std::string> kNarrowIntTypes{
    "int8", "int16", "int32", "uint8", "uint16", "uint32", "uint64"
};

void hook_buchar_integer_promotion_warn(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* lhs = nullptr;
    const ::bucle::ast::BaseASTNode* rhs = nullptr;
    s.currentNode->getField("LHS", lhs);
    s.currentNode->getField("RHS", rhs);
    if (!lhs || !rhs) return;
    auto lit = s.sem.resolvedType.find(lhs);
    auto rit = s.sem.resolvedType.find(rhs);
    if (lit == s.sem.resolvedType.end() || rit == s.sem.resolvedType.end()) return;
    if (!lit->second || !rit->second) return;
    const std::string& lt = lit->second->name;
    const std::string& rt = rit->second->name;
    if (lt == rt) return;
    if (kNarrowIntTypes.count(lt) && (rt == "int" || kNarrowIntTypes.count(rt)))
        std::cerr << "BUCHAR warning: integer width mismatch (" << lt << " and "
                  << rt << ") — result promoted to int\n";
}

namespace {
struct BucharSemHookRegistrar {
  BucharSemHookRegistrar() {
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_propagate_name_type",
        &hook_buchar_propagate_name_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_def_fn_type",
        &hook_buchar_resolve_def_fn_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_integer_promotion_warn",
        &hook_buchar_integer_promotion_warn);
  }
} g_buchar_sem_hook_registrar;
} // namespace

} // namespace bucle::langs::buchar::sem
