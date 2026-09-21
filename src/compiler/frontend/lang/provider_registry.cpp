// =============================================
// File: src\core\lang\provider_registry.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/frontend/lang/provider_registry.hpp>

namespace bucle::lang {

ProviderRegistry& ProviderRegistry::instance() {
  static ProviderRegistry inst;
  return inst;
}

bool ProviderRegistry::register_factory(std::string key, Factory f) {
  std::lock_guard<std::mutex> lk(mu_);
  return map_.emplace(std::move(key), std::move(f)).second;
}

std::unique_ptr<Provider> ProviderRegistry::make(std::string_view key) const {
  std::lock_guard<std::mutex> lk(mu_);
  auto it = map_.find(std::string(key));
  if (it == map_.end()) return nullptr;
  return (it->second)();
}

std::vector<std::string> ProviderRegistry::keys() const {
  std::lock_guard<std::mutex> lk(mu_);
  std::vector<std::string> out;
  out.reserve(map_.size());
  for (auto& kv : map_) out.push_back(kv.first);
  return out;
}

} // namespace bucle::lang
