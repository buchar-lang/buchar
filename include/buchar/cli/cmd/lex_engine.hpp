// =============================================
// File: include\buchar\cli\cmd\lex_engine.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_CLI_CMD_LEX_ENGINE_HPP
#define BUCHAR_CLI_CMD_LEX_ENGINE_HPP

#include <string>
#include <vector>
#include <optional>
#include <filesystem>
#include <buchar/lang/provider.hpp>

namespace buchar::cli::cmd {

enum class LexMode { Syntax, Dynamic, Hardcoded };

struct LexOptions {
  LexMode mode = LexMode::Syntax;

  // shared
  std::vector<std::string> files;
  std::vector<std::string> include_dirs;
  bool print_specs = false;
  int  verbosity   = 0;

  // hardcoded + dynamic (for manifest discovery)
  std::optional<std::string> language;
  std::optional<std::filesystem::path> languages_dir;

  // dynamic only
  std::optional<std::string> syntax_file;
};

/// Returns 0 on success; >0 on error (mirrors your current return codes).
int run_lex(const LexOptions& opt);

} // namespace buchar::cli::cmd

#endif // BUCHAR_CLI_CMD_LEX_ENGINE_HPP