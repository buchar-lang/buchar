// src/tools/buchar/cli/registry.hpp
#pragma once
#include <memory>
#include <string>
#include <unordered_map>
#include <vector>
#include <functional>
#include <string_view>

namespace buchar::cli {

class Registry {
public:
  using Factory = std::function<std::unique_ptr<class Subcommand>()>;

  void add(std::string name, Factory f);               // register
  std::unique_ptr<Subcommand> make(std::string_view);  // construct by name
  std::vector<std::string> names() const;              // for help listing
private:
  std::unordered_map<std::string, Factory> map_;
};

} // namespace buchar::cli
