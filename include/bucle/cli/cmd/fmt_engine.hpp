// =============================================
// File: include/bucle/cli/cmd/fmt_engine.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CLI_CMD_FMT_ENGINE_HPP
#define BUCLE_CLI_CMD_FMT_ENGINE_HPP

#include <filesystem>
#include <optional>
#include <string>
#include <vector>

#include <bucle/fmt/fmt_options.hpp>

namespace bucle::cli::cmd {

struct FmtCmdOptions {
    std::string              language;
    std::vector<std::string> files;

    // Merged style: manifest defaults overridden by any CLI-supplied values.
    ::bucle::fmt::FmtOptions style;

    bool in_place   = false;  // rewrite source file in place (safe write via .fmt.tmp)
    bool check_only = false;  // exit 1 if any file would change; do not write
    bool print_diff = false;  // print unified diff for each changed file

    int  verbosity  = 0;

    std::optional<std::filesystem::path> languages_dir;
};

// Returns:
//   0  all files formatted (or already formatted in --check mode)
//   1  --check mode: at least one file would change
//   2  usage / configuration error
//   3  parse failure on at least one file
//   4  formatter internal error
int run_fmt(const FmtCmdOptions& opt);

} // namespace bucle::cli::cmd

#endif // BUCLE_CLI_CMD_FMT_ENGINE_HPP
