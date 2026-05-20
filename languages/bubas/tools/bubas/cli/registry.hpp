// =============================================
// File: languages\bubas\tools\bubas\cli\registry.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUBAS’s Ultrasimple BUCLE Applied Syntax

#ifndef BUCLE_LANGS_BUBAS_TOOLS_REGISTRY_HPP
#define BUCLE_LANGS_BUBAS_TOOLS_REGISTRY_HPP

#include <functional>
#include <memory>
#include <string>
#include <string_view>
#include <unordered_map>
#include <vector>

namespace bucle::cli {

class Registry {
public:
  using Factory = std::function<std::unique_ptr<class Subcommand>()>;

  void add(std::string name, Factory f);
  std::unique_ptr<Subcommand> make(std::string_view name);
  std::vector<std::string> names() const;

private:
  std::unordered_map<std::string, Factory> map_;
};

} // namespace bucle::cli
#endif // BUCLE_LANGS_BUBAS_TOOLS_REGISTRY_HPP
