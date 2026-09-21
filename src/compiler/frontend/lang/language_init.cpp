// =============================================
// File: src\core\lang\language_init.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/frontend/lang/language_init.hpp>
#include <bucle/compiler/frontend/lang/provider_registry.hpp>
#include <bucle/compiler/frontend/lang/provider.hpp>
#include <mutex>
#include <unordered_map>
#include <unordered_set>

namespace bucle::lang {

namespace {
  using MapT = std::unordered_map<std::string, LanguageInitFn>;
  MapT& map_ref() { static MapT m; return m; }
  std::mutex& mu_ref() { static std::mutex mu; return mu; }
  std::unordered_set<std::string>& inited_ref() { static std::unordered_set<std::string> s; return s; }
}

bool register_language_init(const std::string& key, LanguageInitFn fn) {
  std::lock_guard<std::mutex> lk(mu_ref());
  map_ref()[key] = fn; // last-one-wins, mirrors other registries
  return true;
}

bool has_language_init(std::string_view key) {
  std::lock_guard<std::mutex> lk(mu_ref());
  return map_ref().count(std::string(key)) != 0;
}

void initLanguage(std::string_view key) {
  const std::string k(key);
  {
    std::lock_guard<std::mutex> lk(mu_ref());
    if (inited_ref().count(k)) return; // idempotent
  }

  LanguageInitFn fn = nullptr;
  {
    std::lock_guard<std::mutex> lk(mu_ref());
    auto it = map_ref().find(k);
    if (it != map_ref().end()) fn = it->second;
  }
  if (fn) {
    fn();
    std::lock_guard<std::mutex> lk(mu_ref());
    inited_ref().insert(k);
    return;
  }

  // Fallback path: if a Provider exists, allow it to perform language init.
  // (This lets providers act as anchors and avoids dead-stripping issues.)
  if (auto prov = ProviderRegistry::instance().make(k)) {
    prov->init_language(); // default no-op unless overridden by the language
    std::lock_guard<std::mutex> lk(mu_ref());
    inited_ref().insert(k);
  }
}

} // namespace bucle::lang
    