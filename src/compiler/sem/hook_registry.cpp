// =============================================
// File: src\sem\hook_registry.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/sem/hook_registry.hpp>

#include <unordered_map>

namespace bucle::sem {
namespace {

std::unordered_map<std::string, SemanticHookFn>& hook_registry() {
  static std::unordered_map<std::string, SemanticHookFn> reg;
  return reg;
}

} // namespace

void registerSemanticHook(const std::string& name, SemanticHookFn fn) {
  hook_registry()[name] = fn;
}

SemanticHookFn findSemanticHook(const std::string& name) {
  auto it = hook_registry().find(name);
  if (it == hook_registry().end()) return nullptr;
  return it->second;
}

} // namespace bucle::sem
