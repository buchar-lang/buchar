// =============================================
// File: src\tools\bucle\commands\run_command.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include "run_command.hpp"
#include "../cli/args.hpp"

#include <bucle/cli/cmd/run_engine.hpp>
#include <bucle/cli/subcommand.hpp>
#include <bucle/compiler/backend/llvm/jit.hpp>
#include <bucle/compiler/backend/runtime/runtime_fragment.hpp>
#include <bucle/compiler/frontend/lang/language_init.hpp>
#include <bucle/compiler/frontend/lang/provider_registry.hpp>

#include <cxxopts.hpp>

#include <iostream>
#include <string>
#include <vector>

namespace bucle::cli {

namespace {

// BUCLE/RUNTIME-2. A runtime fragment is C, so it reaches a materially larger
// CRT surface than the three symbols jit.cpp used to define by hand - and an
// external a program never calls is never materialized, so running programs
// proves nothing about it. This enumerates what every registered fragment
// leaves undefined and asks the JIT to resolve each one, which is the check the
// slice's sharp risk deserves.
//
// It lives on `run` because the fragment registry is populated by the language
// composition adapters, which only this binary links, and because JIT symbol
// resolution is exactly what `run` owns.
int check_runtime_fragments() {
  // Fragments register during language initialization, which is lazy and
  // per-language; the check is about all of them.
  for (const std::string& key : lang::ProviderRegistry::instance().keys())
    lang::initLanguage(key);

  const auto fragments = runtime::runtimeFragments();
  if (fragments.empty()) {
    std::cerr << "No runtime fragments are registered.\n";
    return 1;
  }

  runtime::RuntimeFragmentSurface surface;
  std::string error;
  if (!runtime::collectRuntimeFragmentSurface(surface, error)) {
    std::cerr << error << "\n";
    return 1;
  }

  int defects = 0;
  for (const auto& fragment : surface.fragments) {
    std::cout << fragment.fragment << ": " << fragment.undefined.size()
              << " undefined external(s)\n";
    for (const std::string& symbol : fragment.undefined)
      std::cout << "    " << symbol << "\n";
    // BUCLE/NETWORKING, DG-NET-C: what selecting this fragment puts on a
    // program's link line. Empty for every fragment but the socket one, and
    // printed per fragment rather than only as a union so the audit can say
    // WHICH fragment's claim went missing.
    for (const std::string& library : fragment.requiresLibraries)
      std::cout << "    requires-library " << library << "\n";
    for (const std::string& symbol : fragment.missing) {
      std::cerr << "    MISSING: " << symbol
                << " is declared provided but is not defined by the bitcode\n";
      ++defects;
    }
  }

  // BUCLE/RUNTIME-3A: an external is not automatically the host's problem. The
  // PASCALLI string fragment calls bucle_arc_alloc and three siblings, which no
  // fragment provides and no process exports - they are filled by the IRBuilder
  // ARC definers into the same runtime module the fragment was linked into.
  // Asking the JIT for them would fail and would mean nothing.
  std::cout << "runtime-supplied (" << surface.runtimeSupplied.size() << "):";
  for (const std::string& symbol : surface.runtimeSupplied)
    std::cout << " " << symbol;
  std::cout << "\n";

  // BUCLE/NETWORKING, DG-NET-C. What runtimeModuleRequiredLibraries answers for
  // the probe module, which by construction has linked every registered
  // fragment. This is the query's only positive exercise anywhere: a real
  // compile reaches it through finalize_program_runtime, but no program in the
  // corpus selects a fragment with a library requirement, so every real answer
  // is empty and would agree with a query that had stopped working.
  //
  // The audit compares this against the per-fragment claims above. They are
  // produced by different code - one reads the registry, the other reads a
  // materialized module - so agreement means the link between them holds.
  std::cout << "required-libraries (" << surface.requiredLibraries.size()
            << "):";
  for (const std::string& library : surface.requiredLibraries)
    std::cout << " " << library;
  std::cout << "\n";

  const llvmutil::JITSymbolResolution resolution =
      llvmutil::resolveSymbolsInJIT(surface.hostSupplied);
  if (!resolution.ok) {
    std::cerr << "JIT construction failed: " << resolution.error << "\n";
    return 1;
  }
  for (const std::string& symbol : resolution.unresolved) {
    std::cerr << "UNRESOLVED under JIT: " << symbol << "\n";
    ++defects;
  }

  std::cout << surface.hostSupplied.size() - resolution.unresolved.size() << "/"
            << surface.hostSupplied.size()
            << " fragment externals resolve under JIT\n";
  return defects == 0 ? 0 : 1;
}

} // namespace

class RunCmd final : public Subcommand {
public:
  const char* name() const override { return "run"; }
  const char* help() const override {
    return "Compile one program and execute it in memory with LLVM ORC/LLJIT.";
  }

  int run(const std::vector<std::string>& args) override {
    cxxopts::Options opts("bucle run", "Compile and execute one source program in memory.");
    opts.add_options()
      ("language", "Language name", cxxopts::value<std::string>())
      ("mode", "Mode: dynamic | hardcoded", cxxopts::value<std::string>()->default_value("hardcoded"))
      ("syntax", "Syntax grammar file (dynamic)", cxxopts::value<std::string>())
      ("L,languages-dir", "Root of language folders", cxxopts::value<std::string>())
      ("I,module-path", "Module search root (repeatable, in order; a path-separator list also works)", cxxopts::value<std::vector<std::string>>()->default_value({}))
      ("O", "Code generation optimization level: 0|1|2|3", cxxopts::value<int>()->default_value("2"))
      ("ast-pass", "AST pass (repeatable, in order)", cxxopts::value<std::vector<std::string>>()->default_value({}))
      ("bir-pass", "BIR pass (repeatable, in order)", cxxopts::value<std::vector<std::string>>()->default_value({}))
      ("verify-bir", "Verify BIR", cxxopts::value<bool>()->default_value("true"))
      ("verify-llvm", "Verify LLVM IR", cxxopts::value<bool>()->default_value("true"))
      ("heaptrc", "Heap-balance leak check at exit (diagnostic; -gh analogue)", cxxopts::value<bool>()->default_value("false"))
      ("fault-alloc", "Fail the Nth heap allocation (diagnostic; 0 counts without failing)", cxxopts::value<int64_t>()->default_value("-1"))
      ("lto", "Optimize the whole program as one module: --lto (thin) | --lto=full", cxxopts::value<std::string>()->implicit_value("thin"))
      ("verbosity", "Verbosity 0..2", cxxopts::value<int>()->default_value("0"))
      ("check-runtime-fragments",
       "Diagnostic: list every runtime fragment's undefined externals and prove "
       "each resolves under the JIT. Takes no input file.",
       cxxopts::value<bool>()->default_value("false"))
      ("files", "Input program file", cxxopts::value<std::vector<std::string>>())
      ("h,help", "Show help");

    opts.parse_positional({"files"});
    opts.positional_help("<file> [-- <program arguments>...]");

    // BUCLE/CMDLN-ARGS-1: everything after the first `--` is the program's own
    // command line, handed over untouched rather than read as options, so
    // "exactly one input file" keeps meaning exactly that.
    std::vector<std::string> ownArgs;
    std::vector<std::string> programArgs;
    bool forProgram = false;
    for (const std::string& arg : args) {
      if (forProgram) programArgs.push_back(arg);
      else if (arg == "--") forProgram = true;
      else ownArgs.push_back(arg);
    }

    auto argv = make_argv("bucle run", ownArgs);
    cxxopts::ParseResult parsed;
    try {
      parsed = opts.parse(argv.argc, argv.argv.data());
    } catch (const std::exception& error) {
      std::cerr << "Option parse error: " << error.what() << "\n"
                << opts.help() << "\n";
      return 2;
    }
    if (parsed.count("help")) {
      std::cout << opts.help() << "\n";
      return 0;
    }

    if (parsed["check-runtime-fragments"].as<bool>())
      return check_runtime_fragments();

    const auto files = parsed.count("files")
        ? parsed["files"].as<std::vector<std::string>>()
        : std::vector<std::string>{};
    if (files.size() != 1) {
      std::cerr << "Run requires exactly one input file.\n";
      return files.empty() ? 1 : 2;
    }
    if (!parsed.count("language")) {
      std::cerr << "--language is required.\n";
      return 2;
    }

    cmd::RunOptions runOptions;
    runOptions.file = files.front();
    runOptions.program_args = std::move(programArgs);
    runOptions.language = parsed["language"].as<std::string>();
    if (parsed.count("languages-dir"))
      runOptions.languages_dir = parsed["languages-dir"].as<std::string>();
    runOptions.module_paths = parsed["module-path"].as<std::vector<std::string>>();
    if (parsed.count("syntax"))
      runOptions.syntax_file = parsed["syntax"].as<std::string>();

    const std::string mode = parsed["mode"].as<std::string>();
    if (mode == "dynamic") runOptions.mode = cmd::CompileMode::Dynamic;
    else if (mode == "hardcoded") runOptions.mode = cmd::CompileMode::Hardcoded;
    else {
      std::cerr << "Unknown --mode\n";
      return 2;
    }

    const int optLevel = parsed["O"].as<int>();
    switch (optLevel) {
      case 0: runOptions.opt = cmd::OptLevel::O0; break;
      case 1: runOptions.opt = cmd::OptLevel::O1; break;
      case 2: runOptions.opt = cmd::OptLevel::O2; break;
      case 3: runOptions.opt = cmd::OptLevel::O3; break;
      default:
        std::cerr << "Unknown -O\n";
        return 2;
    }

    runOptions.ast_passes = parsed["ast-pass"].as<std::vector<std::string>>();
    runOptions.bir_passes = parsed["bir-pass"].as<std::vector<std::string>>();
    runOptions.verify_bir = parsed["verify-bir"].as<bool>();
    runOptions.verify_llvm = parsed["verify-llvm"].as<bool>();
    runOptions.heaptrc = parsed["heaptrc"].as<bool>();
    runOptions.fault_alloc = parsed["fault-alloc"].as<int64_t>();
    if (parsed.count("lto")) {
      const std::string lto = parsed["lto"].as<std::string>();
      if (lto == "thin") runOptions.lto = cmd::LtoMode::Thin;
      else if (lto == "full") runOptions.lto = cmd::LtoMode::Full;
      else {
        std::cerr << "Unknown --lto (expected thin or full)\n";
        return 2;
      }
    }
    runOptions.verbosity = parsed["verbosity"].as<int>();
    return cmd::run_program(runOptions);
  }
};

std::unique_ptr<Subcommand> make_run_command() {
  return std::make_unique<RunCmd>();
}

} // namespace bucle::cli
