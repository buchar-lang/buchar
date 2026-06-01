// =============================================
// File: languages\bubas\sem\include\bucle\langs\bubas\sem\json_hooks.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUBAS’s Ultrasimple BUCLE Applied Syntax

#ifndef BUCLE_LANGS_BUBAS_SEM_JSON_HOOKS_HPP
#define BUCLE_LANGS_BUBAS_SEM_JSON_HOOKS_HPP

#include <bucle/compiler/sem/ops/sem_op_state.hpp>

namespace bucle::langs::bubas::sem {

void registerBubasSemExtensions();

// Declare language-specific semantic hook functions here.
// Each hook called from generated passes.cpp via the hook_call opcode must
// be listed.  Implement hooks in json_hooks.cpp and register each one with
// registerSemStateHook in registerBubasSemExtensions().

} // namespace bucle::langs::bubas::sem
#endif // BUCLE_LANGS_BUBAS_SEM_JSON_HOOKS_HPP
