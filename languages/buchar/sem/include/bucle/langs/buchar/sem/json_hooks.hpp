// =============================================
// File: languages\buchar\sem\include\bucle\langs\buchar\sem\json_hooks.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SEM_JSON_HOOKS_HPP
#define LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SEM_JSON_HOOKS_HPP

#include <bucle/compiler/sem/ops/sem_ops.hpp>

namespace bucle::langs::buchar::sem {

void registerBucharSemExtensions();

// Propagate the resolved type of the TYPE child to the single NAME identifier
// and to the NAME identifier's declared symbol.
// Called for LetValueDeclASTNode, VarValueDeclASTNode, and DefParamASTNode.
void hook_buchar_propagate_name_type(::bucle::sem::SemOpState& s);

// Build a Function type for DefFunctionDeclASTNode.
// BUCHAR params are linked via NEXT directly on DefParamASTNode.
void hook_buchar_resolve_def_fn_type(::bucle::sem::SemOpState& s);

// Emit a compiler warning when integer operands of different widths are mixed.
// D4=C: result type is always "int" (i64) regardless; this hook adds the diagnostic.
void hook_buchar_integer_promotion_warn(::bucle::sem::SemOpState& s);

} // namespace bucle::langs::buchar::sem

#endif // LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SEM_JSON_HOOKS_HPP
