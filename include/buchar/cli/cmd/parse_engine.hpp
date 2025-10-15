// =============================================
// File: include\buchar\cli\cmd\parse_engine.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_CLI_CMD_PARSE_ENGINE_HPP
#define BUCHAR_CLI_CMD_PARSE_ENGINE_HPP

#include <string>
#include <vector>
#include <optional>
#include <filesystem>
#include <buchar/lang/provider.hpp>

namespace buchar::cli::cmd {

enum class ParseMode { Dynamic, Hardcoded };

struct ParseOptions {
  ParseMode mode = ParseMode::Hardcoded;

  // shared
  std::vector<std::string> files;
  bool print_ast   = true;
  bool print_specs = false;
  int  verbosity   = 0;

  // hardcoded + dynamic (for nodes + manifest)
  std::optional<std::string> language;
  std::optional<std::filesystem::path> languages_dir;

  // dynamic only
  std::optional<std::string> syntax_file;
  bool print_syntax_rules = false;
  bool print_syntax_code  = false;
};

/// Returns 0 on success; >0 on error (mirrors your current return codes).
int run_parse(const ParseOptions& opt);

} // namespace buchar::cli::cmd

#endif // BUCHAR_CLI_CMD_PARSE_ENGINE_HPP