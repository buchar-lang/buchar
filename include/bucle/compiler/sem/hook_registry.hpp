// =============================================
// File: include\bucle\sem\hook_registry.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SEM_HOOK_REGISTRY_HPP
#define BUCLE_SEM_HOOK_REGISTRY_HPP

#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/sem/ops/sem_op_state.hpp>

#include <string>

#include <nlohmann/json.hpp>

namespace bucle { namespace ast { class BaseASTNode; } }

namespace bucle::sem {

// Legacy hook type — used by the invoke_hook opcode.
using SemanticHookFn =
  bool (*)(Context& sem,
           const ::bucle::ast::BaseASTNode& node,
           const nlohmann::json& package,
           std::string& err);

void registerSemanticHook(const std::string& name, SemanticHookFn fn);
SemanticHookFn findSemanticHook(const std::string& name);

// State hook type — used by the hook_call opcode (emitted by bucle gen sem).
// fn is keyed by (language, hookName) to avoid name collisions across languages.
using SemStateHookFn = void(*)(SemOpState&);

void registerSemStateHook(const std::string& language,
                           const std::string& name,
                           SemStateHookFn fn);
SemStateHookFn findSemStateHook(const std::string& language,
                                 const std::string& name);

} // namespace bucle::sem

#endif // BUCLE_SEM_HOOK_REGISTRY_HPP
