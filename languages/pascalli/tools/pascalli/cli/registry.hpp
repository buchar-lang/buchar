// =============================================
// File: languages\pascalli\tools\pascalli\cli\registry.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef PASCALLI_CLI_REGISTRY_HPP
#define PASCALLI_CLI_REGISTRY_HPP

#include <memory>
#include <string>
#include <unordered_map>
#include <vector>
#include <functional>
#include <string_view>

namespace bucle::cli {

class Registry {
public:
  using Factory = std::function<std::unique_ptr<class Subcommand>()>;

  void add(std::string name, Factory f);               // register
  std::unique_ptr<Subcommand> make(std::string_view);  // construct by name
  std::vector<std::string> names() const;              // for help listing
private:
  std::unordered_map<std::string, Factory> map_;
};

} // namespace bucle::cli

#endif // PASCALLI_CLI_REGISTRY_HPP