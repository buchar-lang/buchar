// =============================================
// File: include\buchar\lang\provider_registry.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_LANG_PROVIDER_REGISTRY_HPP
#define BUCHAR_LANG_PROVIDER_REGISTRY_HPP

#include <functional>
#include <memory>
#include <mutex>
#include <string>
#include <string_view>
#include <unordered_map>
#include <vector>
#include <buchar/lang/provider.hpp>

namespace buchar::lang {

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

#define BUCHAR_REGISTER_PROVIDER(KEY, TYPE) \
  namespace { \
    struct TYPE##_registrar_ { \
      TYPE##_registrar_(){ \
        ::buchar::lang::ProviderRegistry::instance().register_factory( \
          KEY, [](){ return std::make_unique<TYPE>(); } \
        ); \
      } \
    } TYPE##_registrar_instance_; \
  }

} // namespace buchar::lang

#endif // BUCHAR_LANG_PROVIDER_REGISTRY_HPP