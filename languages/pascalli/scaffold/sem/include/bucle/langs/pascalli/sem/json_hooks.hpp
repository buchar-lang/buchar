// =============================================
// File: languages\pascalli\sem\include\bucle\langs\pascalli\sem\json_hooks.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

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
