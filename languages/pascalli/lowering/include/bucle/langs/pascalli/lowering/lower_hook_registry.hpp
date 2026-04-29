// =============================================
// File: languages/pascalli/lowering/include/bucle/langs/pascalli/lowering/lower_hook_registry.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGUAGES_PASCALLI_LOWER_HOOK_REGISTRY_HPP
#define BUCLE_LANGUAGES_PASCALLI_LOWER_HOOK_REGISTRY_HPP

#include <bucle/langs/pascalli/lowering/context.hpp>

#include <string>

namespace bucle { namespace ast { class BaseASTNode; } }

namespace bucle::langs::pascalli::lowering {

// Signature for a C++ escape hook in the Pascalli lowering contract.
// Hooks are called only from the dynamic lowering interpreter.
// They use C.lowerExprCallback / C.lowerStmtCallback for child traversal.
using LoweringHookFn =
    bool (*)(Context& C,
             const ::bucle::ast::BaseASTNode& node,
             std::string& err);

void registerLoweringHook(const std::string& name, LoweringHookFn fn);
LoweringHookFn findLoweringHook(const std::string& name);

// Registers all Pascalli C++ escape lowering hooks. Called from the control panel.
void register_pascalli_lowering_hooks();

} // namespace bucle::langs::pascalli::lowering

#endif // BUCLE_LANGUAGES_PASCALLI_LOWER_HOOK_REGISTRY_HPP
