// =============================================
// File: include\bucle\util\ini_wrapper.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_UTIL_INI_HPP
#define BUCLE_UTIL_INI_HPP

#include <string>
#include <string_view>
#include <vector>
#include <optional>

namespace bucle::util {

class Ini {
public:
  struct Entry { std::string key, value; };
  struct Section {
    std::string name;
    std::vector<Entry> items; // preserves insertion order
    // lookups are linear by design (sections are small); add an index if needed
  };

  // Load/save whole file
  bool loadFromFile(const std::string& path, std::string* err = nullptr);
  bool saveToFile(const std::string& path, std::string* err = nullptr) const;

  // Access
  bool hasSection(std::string_view sec) const;
  Section& addOrGetSection(std::string name);              // creates if missing
  const Section* findSection(std::string_view sec) const;  // nullptr if absent
  Section*       findSection(std::string_view sec);

  // Get/Set value in a section (insertion-order preserving)
  std::optional<std::string> get(std::string_view sec, std::string_view key) const;
  void set(std::string_view sec, std::string_view key, std::string value);

  // Convenience typed readers/writers (0/1 or true/false for bool)
  bool   getBool (std::string_view sec, std::string_view key, bool def = false) const;
  int    getInt  (std::string_view sec, std::string_view key, int  def = 0) const;
  size_t getSize (std::string_view sec, std::string_view key, size_t def = 0) const;
  void   setBool (std::string_view sec, std::string_view key, bool v);
  void   setInt  (std::string_view sec, std::string_view key, int  v);
  void   setSize (std::string_view sec, std::string_view key, size_t v);

  const std::vector<Section>& sections() const { return sections_; }
  void clear() { sections_.clear(); }

private:
  static std::string trim(std::string s);
  static bool toBool(std::string v);
  static std::string quoteIfNeeded(std::string_view v); // writes "..." when needed
  std::vector<Section> sections_;
};

} // namespace bucle::util

#endif // BUCLE_UTIL_INI_HPP