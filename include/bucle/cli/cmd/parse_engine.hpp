// =============================================
// File: include\bucle\cli\cmd\parse_engine.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CLI_CMD_PARSE_ENGINE_HPP
#define BUCLE_CLI_CMD_PARSE_ENGINE_HPP

#include <string>
#include <vector>
#include <optional>
#include <filesystem>
#include <iosfwd> // std::ostream forward declaration

#include <bucle/compiler/frontend/lang/provider.hpp>

namespace bucle::cli::cmd {

enum class ParseMode { Dynamic, Hardcoded };

// Logging control for ASTComputer inside parse_engine
enum class ASTTraceLevel : unsigned char { Error = 0, Ops = 1, Verbose = 2 };

// Set/clear tracing for all parses done via parse_engine.
// Pass nullptr to disable.
void set_ast_engine_trace(std::ostream* os, ASTTraceLevel lvl);

struct ParseOptions {
  ParseMode mode = ParseMode::Hardcoded;

  // shared
  std::vector<std::string> files;
  bool print_ast        = true;
  bool print_specs      = false;
  bool print_flattened  = false;
  bool reference_output = false;
  int  verbosity        = 0;

  // hardcoded + dynamic (for nodes + manifest)
  std::optional<std::string> language;
  std::optional<std::filesystem::path> languages_dir;

  // hardcoded + dynamic: one `<rule> <file>:<line>:<col>` line per snippet run,
  // under a `-- <source> --` line per source. Both modes write the same lines
  // for the same grammar and source (CLI/BUCLE-LAB-4).
  std::optional<std::filesystem::path> trace_snippets;

  // dynamic only
  std::optional<std::string> syntax_file;
  bool syntax_check = false;
  bool print_syntax_rules = false;
  bool print_syntax_code  = false;
  bool log_lexer_engine = false;
  bool log_ast_engine = false;
};

/// Returns 0 on success; >0 on error (mirrors your current return codes).
int run_parse(const ParseOptions& opt);

} // namespace bucle::cli::cmd

#endif // BUCLE_CLI_CMD_PARSE_ENGINE_HPP