// =============================================
// File: src/tools/bucle/commands/compile_command.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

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
    cxxopts::Options opts("bucle compile", "Compile source via BUCLE's pipeline.");
    opts.add_options()
      ("language", "Language name", cxxopts::value<std::string>()->default_value("none"))
      ("mode",     "Mode: dynamic | hardcoded", cxxopts::value<std::string>()->default_value("hardcoded"))
      ("syntax",   "Syntax grammar file (dynamic)", cxxopts::value<std::string>())
      ("L,languages-dir", "Root of language folders", cxxopts::value<std::string>())
      ("I,module-path", "Module search root (repeatable, in order; a path-separator list also works)", cxxopts::value<std::vector<std::string>>()->default_value({}))
      ("syntax-check","Check syntax only", cxxopts::value<bool>()->default_value("false"))

      ("emit", "Emit kind: bir|ll|bc|obj|exe", cxxopts::value<std::string>()->default_value("ll"))
      ("O",    "Opt level: 0|1|2|3",       cxxopts::value<int>()->default_value("2"))
      ("o,output-dir", "Output directory", cxxopts::value<std::string>())
      ("unit-cache-dir", "Content-addressed dependency-object cache directory", cxxopts::value<std::string>())

      ("ast-pass", "AST pass (repeatable, in order)", cxxopts::value<std::vector<std::string>>()->default_value({}))
      ("bir-pass", "BIR pass (repeatable, in order)", cxxopts::value<std::vector<std::string>>()->default_value({}))

      ("print-ast", "Print AST", cxxopts::value<bool>()->default_value("false"))
      ("print-flattened","Print flattened AST.", cxxopts::value<bool>()->default_value("true"))
      ("print-sem", "Print semantic tables", cxxopts::value<bool>()->default_value("false"))
      ("print-bir", "Print BIR", cxxopts::value<bool>()->default_value("false"))
      ("verify-bir",  "Verify BIR", cxxopts::value<bool>()->default_value("true"))
      ("verify-llvm", "Verify LLVM", cxxopts::value<bool>()->default_value("true"))
      ("heaptrc", "Heap-balance leak check at exit (diagnostic; -gh analogue)", cxxopts::value<bool>()->default_value("false"))
      ("heaptrc-trace", "Leak backtraces at exit (diagnostic Tier B; implies --heaptrc)", cxxopts::value<bool>()->default_value("false"))
      ("fault-alloc", "Fail the Nth heap allocation (diagnostic; 0 counts without failing)", cxxopts::value<int64_t>()->default_value("-1"))
      ("cpu", "Program CPU baseline: x86-64-v3 (default) | native", cxxopts::value<std::string>()->default_value("x86-64-v3"))
      ("lto", "Link-time optimization of an --emit exe program: --lto (thin) | --lto=full", cxxopts::value<std::string>()->implicit_value("thin"))

      ("log-lexer-engine", "Log lexer", cxxopts::value<bool>()->default_value("false"))
      ("log-ast-engine",   "Log AST engine", cxxopts::value<bool>()->default_value("false"))
      ("verbosity", "Verbosity 0..2", cxxopts::value<int>()->default_value("0"))

      ("files", "Input program files", cxxopts::value<std::vector<std::string>>())
      ("h,help", "Show help");

    opts.parse_positional({"files"});
    opts.positional_help("<files>...");

    auto ap = make_argv("bucle compile", args);
    cxxopts::ParseResult res;
    try { res = opts.parse(ap.argc, ap.argv.data()); }
    catch (const std::exception& e) { std::cerr << "Option parse error: " << e.what() << "\n" << opts.help() << "\n"; return 2; }
    if (res.count("help")) { std::cout << opts.help() << "\n"; return 0; }

    bucle::cli::cmd::CompileOptions o;
    const auto mode = res["mode"].as<std::string>();
    if      (mode == "dynamic")   o.mode = bucle::cli::cmd::CompileMode::Dynamic;
    else if (mode == "hardcoded") o.mode = bucle::cli::cmd::CompileMode::Hardcoded;
    else { std::cerr << "Unknown --mode\n"; return 2; }

    o.language = res["language"].as<std::string>();
    if (res.count("languages-dir")) o.languages_dir = res["languages-dir"].as<std::string>();
    o.module_paths = res["module-path"].as<std::vector<std::string>>();
    if (res.count("syntax"))        o.syntax_file   = res["syntax"].as<std::string>();
    if (res.count("files"))         o.files         = res["files"].as<std::vector<std::string>>();
    o.syntax_check    = res["syntax-check"].as<bool>();

    const auto emit = res["emit"].as<std::string>();
    if      (emit=="bir") o.emit = bucle::cli::cmd::EmitKind::BIR;
    else if (emit=="ll")  o.emit = bucle::cli::cmd::EmitKind::LL;
    else if (emit=="bc")  o.emit = bucle::cli::cmd::EmitKind::BC;
    else if (emit=="obj") o.emit = bucle::cli::cmd::EmitKind::OBJ;
    else if (emit=="exe") o.emit = bucle::cli::cmd::EmitKind::EXE;
    else { std::cerr << "Unknown --emit\n"; return 2; }

    const int O = res["O"].as<int>();
    switch (O) { case 0: o.opt=cmd::OptLevel::O0; break; case 1: o.opt=cmd::OptLevel::O1; break;
                 case 2: o.opt=cmd::OptLevel::O2; break; case 3: o.opt=cmd::OptLevel::O3; break;
                 default: std::cerr<<"Unknown -O\n"; return 2; }

    if (res.count("output-dir")) o.output_dir = res["output-dir"].as<std::string>();
    if (res.count("unit-cache-dir")) {
      const auto cacheDir = res["unit-cache-dir"].as<std::string>();
      if (cacheDir.empty()) {
        std::cerr << "--unit-cache-dir requires a non-empty path\n";
        return 2;
      }
      o.unit_cache_dir = cacheDir;
    }
    o.ast_passes = res["ast-pass"].as<std::vector<std::string>>();
    o.bir_passes = res["bir-pass"].as<std::vector<std::string>>();

    o.print_ast = res["print-ast"].as<bool>();
    o.print_flattened = res["print-flattened"].as<bool>();
    o.print_sem = res["print-sem"].as<bool>();
    o.print_bir = res["print-bir"].as<bool>();
    o.verify_bir = res["verify-bir"].as<bool>();
    o.verify_llvm = res["verify-llvm"].as<bool>();
    o.heaptrc = res["heaptrc"].as<bool>();
    o.heaptrc_trace = res["heaptrc-trace"].as<bool>();
    if (o.heaptrc_trace) o.heaptrc = true;
    o.fault_alloc = res["fault-alloc"].as<int64_t>();

    const auto cpu = res["cpu"].as<std::string>();
    if      (cpu == "x86-64-v3") o.cpu_native = false;
    else if (cpu == "native")    o.cpu_native = true;
    else { std::cerr << "Unknown --cpu (expected x86-64-v3 or native)\n"; return 2; }

    if (res.count("lto")) {
      const auto lto = res["lto"].as<std::string>();
      if      (lto == "thin") o.lto = bucle::cli::cmd::LtoMode::Thin;
      else if (lto == "full") o.lto = bucle::cli::cmd::LtoMode::Full;
      else { std::cerr << "Unknown --lto (expected thin or full)\n"; return 2; }
    }

    o.log_lexer_engine = res["log-lexer-engine"].as<bool>();
    o.log_ast_engine   = res["log-ast-engine"].as<bool>();
    o.verbosity        = res["verbosity"].as<int>();

    // Convenience: keep --language none => syntax-check
    if (o.language && *o.language == "none") o.syntax_check = true;

    return bucle::cli::cmd::run_compile(o);
  }
};

std::unique_ptr<Subcommand> make_compile_command() { return std::make_unique<CompileCmd>(); }

} // namespace bucle::cli
