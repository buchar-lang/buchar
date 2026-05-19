// =============================================
// File: languages\pascalli\sem\include\bucle\langs\pascalli\sem\json_hooks.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation
//
// Language-specific semantic hook functions called from generated passes.cpp.
// These hooks express logic that cannot be captured by parametric sem opcodes alone.

#ifndef BUCLE_LANGS_PASCALLI_SEM_JSON_HOOKS_HPP
#define BUCLE_LANGS_PASCALLI_SEM_JSON_HOOKS_HPP

#include <bucle/compiler/sem/ops/sem_op_state.hpp>

namespace bucle::langs::pascalli::sem {

// Pre-resolves set type for declaration items whose TYPE child is a set-type
// specification. Called before propagate_child_type_to_declaration so that the
// resolved set type is available for propagation.
void hook_resolve_set_type_for_decl(::bucle::sem::SemOpState& _s);

// Resolves binary operator type: checks set-specific operators first (in, +, *, -
// on set operands) and falls back to the general binaryOperatorTyping table when
// no set rule matches.
void hook_resolve_binary_operator_type(::bucle::sem::SemOpState& _s);

} // namespace bucle::langs::pascalli::sem

#endif // BUCLE_LANGS_PASCALLI_SEM_JSON_HOOKS_HPP
