// =============================================
// File: languages\buchar\tools\buchar\cli\registry.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include "registry.hpp"
#include "buchar/cli/subcommand.hpp"

using namespace buchar::cli;

void Registry::add(std::string name, Factory f) { map_.emplace(std::move(name), std::move(f)); }

std::unique_ptr<Subcommand> Registry::make(std::string_view n) {
  auto it = map_.find(std::string(n));
  return it == map_.end() ? nullptr : (it->second)();
}

std::vector<std::string> Registry::names() const {
  std::vector<std::string> out; out.reserve(map_.size());
  for (auto& [k,_] : map_) out.push_back(k);
  return out;
}
