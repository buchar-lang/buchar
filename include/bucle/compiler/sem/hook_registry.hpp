// =============================================
// File: include\bucle\sem\hook_registry.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SEM_HOOK_REGISTRY_HPP
#define BUCLE_SEM_HOOK_REGISTRY_HPP

#include <bucle/compiler/sem/context.hpp>

#include <string>

#include <nlohmann/json.hpp>

namespace bucle { namespace ast { class BaseASTNode; } }

namespace bucle::sem {

using SemanticHookFn =
  bool (*)(Context& sem,
           const ::bucle::ast::BaseASTNode& node,
           const nlohmann::json& package,
           std::string& err);

void registerSemanticHook(const std::string& name, SemanticHookFn fn);
SemanticHookFn findSemanticHook(const std::string& name);

} // namespace bucle::sem

#endif // BUCLE_SEM_HOOK_REGISTRY_HPP
