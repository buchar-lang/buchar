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

std::unordered_map<std::string, SemStateHookFn>& state_hook_registry() {
  static std::unordered_map<std::string, SemStateHookFn> reg;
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

void registerSemStateHook(const std::string& language,
                           const std::string& name,
                           SemStateHookFn fn) {
  state_hook_registry()[language + ":" + name] = fn;
}

SemStateHookFn findSemStateHook(const std::string& language,
                                 const std::string& name) {
  auto it = state_hook_registry().find(language + ":" + name);
  if (it == state_hook_registry().end()) return nullptr;
  return it->second;
}

} // namespace bucle::sem
