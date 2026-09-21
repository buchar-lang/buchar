// =============================================
// File: include\bucle\lang\provider_registry.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_LANG_PROVIDER_REGISTRY_HPP
#define BUCLE_LANG_PROVIDER_REGISTRY_HPP

#include <functional>
#include <memory>
#include <mutex>
#include <string>
#include <string_view>
#include <unordered_map>
#include <vector>
#include <bucle/compiler/frontend/lang/provider.hpp>

namespace bucle::lang {

class ProviderRegistry {
public:
  using Factory = std::function<std::unique_ptr<Provider>()>;

  static ProviderRegistry& instance();

  bool register_factory(std::string key, Factory f);
  std::unique_ptr<Provider> make(std::string_view key) const;
  std::vector<std::string> keys() const;

private:
  ProviderRegistry() = default;
  ProviderRegistry(const ProviderRegistry&) = delete;
  ProviderRegistry& operator=(const ProviderRegistry&) = delete;

  mutable std::mutex mu_;
  std::unordered_map<std::string, Factory> map_;
};

#define BUCLE_REGISTER_PROVIDER(KEY, TYPE) \
  namespace { \
    struct TYPE##_registrar_ { \
      TYPE##_registrar_(){ \
        ::bucle::lang::ProviderRegistry::instance().register_factory( \
          KEY, [](){ return std::make_unique<TYPE>(); } \
        ); \
      } \
    } TYPE##_registrar_instance_; \
  }

} // namespace bucle::lang

#endif // BUCLE_LANG_PROVIDER_REGISTRY_HPP