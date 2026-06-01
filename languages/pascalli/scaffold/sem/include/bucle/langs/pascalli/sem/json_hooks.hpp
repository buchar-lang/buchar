// =============================================
// File: languages\pascalli\sem\include\bucle\langs\pascalli\sem\json_hooks.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGS_PASCALLI_SEM_JSON_HOOKS_HPP
#define BUCLE_LANGS_PASCALLI_SEM_JSON_HOOKS_HPP

#include <bucle/compiler/sem/ops/sem_op_state.hpp>

namespace bucle::langs::pascalli::sem {

void registerPascalliSemExtensions();

// Declare language-specific semantic hook functions here.
// Each hook called from generated passes.cpp via the hook_call opcode must
// be listed.  Implement hooks in json_hooks.cpp and register each one with
// registerSemStateHook in registerPascalliSemExtensions().

} // namespace bucle::langs::pascalli::sem
#endif // BUCLE_LANGS_PASCALLI_SEM_JSON_HOOKS_HPP
