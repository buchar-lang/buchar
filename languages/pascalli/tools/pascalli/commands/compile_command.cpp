// =============================================
// File: languages\pascalli\tools\pascalli\commands\compile_command.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include "compile_command.hpp"
#include "../cli/args.hpp"
#include <bucle/cli/subcommand.hpp>
#include <bucle/cli/cmd/compile_engine.hpp>

#include <cxxopts.hpp>
#include <iostream>

namespace bucle::cli {

class CompileCmd final : public Subcommand {
public:
  const char* name() const override { return "compile"; }
  const char* help() const override { return "Parse, run AST/BIR passes, lower to LLVM IR, and emit ll/bc/obj/exe."; }

  int run(const std::vector<std::string>& args) override {
    cxxopts::Options opts("pascalli compile", "Compile source via Pascalli's pipeline.");
    opts.add_options()
      ("emit",         "Emit kind: ll|bc|obj|exe",          cxxopts::value<std::string>()->default_value("ll"))
      ("O",            "Opt level: 0|1|2|3",                cxxopts::value<int>()->default_value("2"))
      ("lto",          "Link-time optimization of an --emit exe program: --lto (thin) | --lto=full", cxxopts::value<std::string>()->implicit_value("thin"))
      ("o,output-dir", "Output directory",                  cxxopts::value<std::string>())
      ("I,module-path", "Module search root (repeatable, in order; a path-separator list also works)", cxxopts::value<std::vector<std::string>>()->default_value({}))
      ("ast-pass",     "AST pass (repeatable, in order)",   cxxopts::value<std::vector<std::string>>()->default_value({}))
      ("bir-pass",     "BIR pass (repeatable, in order)",   cxxopts::value<std::vector<std::string>>()->default_value({}))
      ("print-sem",    "Print semantic tables",             cxxopts::value<bool>()->default_value("false"))
      ("verify-bir",   "Verify BIR",                        cxxopts::value<bool>()->default_value("true"))
      ("verify-llvm",  "Verify LLVM",                       cxxopts::value<bool>()->default_value("true"))
      ("verbosity",    "Verbosity 0..2",                    cxxopts::value<int>()->default_value("0"))
      ("files",        "Input program files",               cxxopts::value<std::vector<std::string>>())
      ("h,help",       "Show help");

    opts.parse_positional({"files"});
    opts.positional_help("<files>...");

    auto ap = make_argv("pascalli compile", args);
    cxxopts::ParseResult res;
    try { res = opts.parse(ap.argc, ap.argv.data()); }
    catch (const std::exception& e) {
      std::cerr << "Option parse error: " << e.what() << "\n" << opts.help() << "\n"; return 2;
    }
    if (res.count("help")) { std::cout << opts.help() << "\n"; return 0; }

    bucle::cli::cmd::CompileOptions o;
    o.mode     = bucle::cli::cmd::CompileMode::Hardcoded;
    o.language = "pascalli";

    const auto emit = res["emit"].as<std::string>();
    if      (emit == "ll")  o.emit = bucle::cli::cmd::EmitKind::LL;
    else if (emit == "bc")  o.emit = bucle::cli::cmd::EmitKind::BC;
    else if (emit == "obj") o.emit = bucle::cli::cmd::EmitKind::OBJ;
    else if (emit == "exe") o.emit = bucle::cli::cmd::EmitKind::EXE;
    else { std::cerr << "Unknown --emit\n"; return 2; }

    const int O = res["O"].as<int>();
    switch (O) {
      case 0: o.opt = cmd::OptLevel::O0; break;
      case 1: o.opt = cmd::OptLevel::O1; break;
      case 2: o.opt = cmd::OptLevel::O2; break;
      case 3: o.opt = cmd::OptLevel::O3; break;
      default: std::cerr << "Unknown -O\n"; return 2;
    }

    if (res.count("lto")) {
      const auto lto = res["lto"].as<std::string>();
      if      (lto == "thin") o.lto = bucle::cli::cmd::LtoMode::Thin;
      else if (lto == "full") o.lto = bucle::cli::cmd::LtoMode::Full;
      else { std::cerr << "Unknown --lto (expected thin or full)\n"; return 2; }
    }

    if (res.count("output-dir")) o.output_dir = res["output-dir"].as<std::string>();
    o.module_paths = res["module-path"].as<std::vector<std::string>>();
    o.ast_passes = res["ast-pass"].as<std::vector<std::string>>();
    o.bir_passes = res["bir-pass"].as<std::vector<std::string>>();

    o.print_ast       = false;
    o.print_flattened = true;
    o.print_sem       = res["print-sem"].as<bool>();
    o.print_bir       = false;
    o.verify_bir      = res["verify-bir"].as<bool>();
    o.verify_llvm     = res["verify-llvm"].as<bool>();
    o.log_lexer_engine = false;
    o.log_ast_engine   = false;
    o.verbosity        = res["verbosity"].as<int>();

    if (res.count("files")) o.files = res["files"].as<std::vector<std::string>>();

    return bucle::cli::cmd::run_compile(o);
  }
};

std::unique_ptr<Subcommand> make_compile_command() { return std::make_unique<CompileCmd>(); }

} // namespace bucle::cli
