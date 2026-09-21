// =============================================
// File: src\tools\bucle\cli\registry.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CLI_REGISTRY_HPP
#define BUCLE_CLI_REGISTRY_HPP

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

#endif // BUCLE_CLI_REGISTRY_HPP