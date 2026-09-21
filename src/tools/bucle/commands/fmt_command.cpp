// =============================================
// File: src/tools/bucle/commands/fmt_command.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include "fmt_command.hpp"
#include "../cli/args.hpp"
#include <bucle/cli/subcommand.hpp>
#include <bucle/cli/cmd/fmt_engine.hpp>
#include <bucle/fmt/fmt_options.hpp>
#include <bucle/fmt/fmt_registry.hpp>

#include <cxxopts.hpp>
#include <iostream>
#include <string>

namespace bucle::cli {

class FmtCmd final : public Subcommand {
public:
    const char* name() const override { return "fmt"; }
    const char* help() const override {
        return "Format source files using the registered language formatter.";
    }

    int run(const std::vector<std::string>& args) override {
        cxxopts::Options opts("bucle fmt",
            "Format source files with a compiled-in or dynamically-loaded language formatter.");
        opts.add_options()
            ("language",      "Language name (required)",
                cxxopts::value<std::string>()->default_value(""))
            ("i,in-place",    "Rewrite files in place (safe write via .fmt.tmp)",
                cxxopts::value<bool>()->default_value("false"))
            ("check",         "Exit 1 if any file would change; do not write",
                cxxopts::value<bool>()->default_value("false"))
            ("print-diff",    "Print unified diff of changes",
                cxxopts::value<bool>()->default_value("false"))
            ("indent-width",  "Spaces per indent level",
                cxxopts::value<int>()->default_value("-1"))
            ("use-tabs",      "Indent with tabs instead of spaces",
                cxxopts::value<bool>()->default_value("false"))
            ("keyword-case",  "Keyword case: lower | upper | preserve",
                cxxopts::value<std::string>()->default_value(""))
            ("max-line-width","Soft line length limit (0 = unlimited)",
                cxxopts::value<int>()->default_value("-1"))
            ("verbosity",     "Verbosity (0..2)",
                cxxopts::value<int>()->default_value("0"))
            ("files",         "Source files to format",
                cxxopts::value<std::vector<std::string>>())
            ("h,help",        "Show help");

        opts.parse_positional({"files"});
        opts.positional_help("<source_files>...");

        auto ap = make_argv("bucle fmt", args);
        cxxopts::ParseResult res;
        try {
            res = opts.parse(ap.argc, ap.argv.data());
        } catch (const std::exception& e) {
            std::cerr << "error parsing options: " << e.what() << "\n";
            std::cout << opts.help() << "\n";
            return 2;
        }
        if (res.count("help")) { std::cout << opts.help() << "\n"; return 0; }

        ::bucle::cli::cmd::FmtCmdOptions o;
        o.language   = res["language"].as<std::string>();
        o.in_place   = res["in-place"].as<bool>();
        o.check_only = res["check"].as<bool>();
        o.print_diff = res["print-diff"].as<bool>();
        o.verbosity  = res["verbosity"].as<int>();

        if (res.count("files"))
            o.files = res["files"].as<std::vector<std::string>>();

        // Style: start from compiled-in language defaults; apply CLI overrides on top.
        {
            const auto* defFn = ::bucle::fmt::getLanguageFormatterDefaults(o.language);
            o.style = defFn ? (*defFn)() : ::bucle::fmt::FmtOptions{};
        }

        const int indent = res["indent-width"].as<int>();
        if (indent >= 0) o.style.indent_width = indent;

        if (res["use-tabs"].as<bool>()) o.style.use_tabs = true;

        const std::string kc = res["keyword-case"].as<std::string>();
        if (kc == "lower")    o.style.keyword_case = ::bucle::fmt::KeywordCase::Lower;
        else if (kc == "upper")    o.style.keyword_case = ::bucle::fmt::KeywordCase::Upper;
        else if (kc == "preserve") o.style.keyword_case = ::bucle::fmt::KeywordCase::Preserve;
        else if (!kc.empty()) {
            std::cerr << "error: --keyword-case must be lower | upper | preserve\n";
            return 2;
        }

        const int mlw = res["max-line-width"].as<int>();
        if (mlw >= 0) o.style.max_line_width = mlw;

        return ::bucle::cli::cmd::run_fmt(o);
    }
};

std::unique_ptr<Subcommand> make_fmt_command() {
    return std::make_unique<FmtCmd>();
}

} // namespace bucle::cli
