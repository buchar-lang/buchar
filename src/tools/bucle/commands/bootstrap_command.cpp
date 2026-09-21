// =============================================
// File: src\tools\bucle\commands\bootstrap_command.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include "bootstrap_command.hpp"
#include "../cli/args.hpp"
#include <bucle/cli/subcommand.hpp>

#include <bucle/gen/emit_init_wiring.hpp>
#include <bucle/util/fs_utils.hpp>
#include <bucle/util/json_wrapper.hpp>

#include <cxxopts.hpp>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <string>
#include <unordered_set>
#include <vector>

namespace fs = std::filesystem;

namespace bucle::cli {

using bucle::cli::fsutil::ensure_parent_dir;
using bucle::cli::fsutil::file_exists;

namespace {

struct BootstrapOp {
  fs::path src;
  fs::path dst;
};

static int print_usage_and_exit(const cxxopts::Options& opts, int code = 0) {
  std::cout << opts.help() << "\n";
  return code;
}

static fs::path canonical_for_preflight(const fs::path& path) {
  std::error_code ec;
  const fs::path result = fs::weakly_canonical(path, ec);
  return ec ? path.lexically_normal() : result;
}

static bool path_is_within(const fs::path& path, const fs::path& root) {
  auto pathIt = path.begin();
  auto rootIt = root.begin();
  for (; rootIt != root.end(); ++rootIt, ++pathIt) {
    if (pathIt == path.end() || *pathIt != *rootIt) return false;
  }
  return true;
}

static std::string expand_language(std::string text, const std::string& lang) {
  const std::string token = "${language}";
  for (std::size_t pos; (pos = text.find(token)) != std::string::npos;)
    text.replace(pos, token.size(), lang);
  return text;
}

static std::string string_value(const nlohmann::json& object, const char* key,
                                const std::string& fallback = {}) {
  if (!object.is_object() || !object.contains(key) || !object.at(key).is_string())
    return fallback;
  return object.at(key).get<std::string>();
}

static bool bool_value(const nlohmann::json& object, const char* key,
                       bool fallback = false) {
  if (!object.is_object() || !object.contains(key) || !object.at(key).is_boolean())
    return fallback;
  return object.at(key).get<bool>();
}

static std::vector<std::string> string_array(const nlohmann::json& value) {
  std::vector<std::string> result;
  if (!value.is_array()) return result;
  for (const auto& entry : value)
    if (entry.is_string()) result.push_back(entry.get<std::string>());
  return result;
}

static bool write_inventory(const fs::path& path, const std::string& lang,
                            const std::vector<BootstrapOp>& ops,
                            const fs::path& repoRoot, std::string& err) {
  nlohmann::json index;
  index["schemaVersion"] = 1;
  index["language"] = lang;
  index["generated"] = nlohmann::json::array();
  for (const auto& op : ops) {
    index["generated"].push_back({
      {"artifact", "bootstrap"},
      {"src", fs::relative(op.src, repoRoot).generic_string()},
      {"dst", fs::relative(op.dst, repoRoot).generic_string()}
    });
  }

  if (!ensure_parent_dir(path, &err)) return false;
  std::ofstream os(path, std::ios::binary | std::ios::trunc);
  if (!os) {
    err = "cannot open " + path.string() + " for writing";
    return false;
  }
  os << index.dump(2) << '\n';
  if (!os) {
    err = "cannot write " + path.string();
    return false;
  }
  return true;
}

} // namespace

class BootstrapCmd final : public Subcommand {
public:
  const char* name() const override { return "bootstrap"; }
  const char* help() const override {
    return "Generate and copy one-time language scaffold files.";
  }

  int run(const std::vector<std::string>& args) override {
    cxxopts::Options opts("bucle bootstrap",
        "Generate a dedicated bootstrap scaffold and copy it into a language\n"
        "tree. Existing files are skipped unless --force is specified.");

    opts.add_options()
        ("l,language", "Language id",
            cxxopts::value<std::string>()->default_value(""))
        ("force", "Overwrite existing files",
            cxxopts::value<bool>()->default_value("false")->implicit_value("true"))
        ("dry-run", "Report intended stable-tree changes without copying",
            cxxopts::value<bool>()->default_value("false")->implicit_value("true"))
        ("verbose", "Print each file operation",
            cxxopts::value<bool>()->default_value("false")->implicit_value("true"))
        ("h,help", "Show help");

    auto ap = make_argv("bucle bootstrap", args);
    cxxopts::ParseResult res;
    try {
      res = opts.parse(ap.argc, ap.argv.data());
    } catch (const std::exception& e) {
      std::cerr << "Error parsing options: " << e.what() << "\n";
      return print_usage_and_exit(opts, 2);
    }
    if (res.count("help")) return print_usage_and_exit(opts, 0);

    const std::string lang = res["language"].as<std::string>();
    const bool force = res["force"].as<bool>();
    const bool dryRun = res["dry-run"].as<bool>();
    const bool verbose = res["verbose"].as<bool>();
    if (lang.empty()) {
      std::cerr << "Missing required option: --language <name>\n";
      return print_usage_and_exit(opts, 2);
    }

    const fs::path repoRoot = canonical_for_preflight(fs::current_path());
    const fs::path stableRoot = canonical_for_preflight(repoRoot / "languages" / lang);
    const fs::path manifestPath = stableRoot / "manifest.json";
    if (!file_exists(manifestPath)) {
      std::cerr << "Manifest not found: " << manifestPath.string() << "\n";
      return 2;
    }

    nlohmann::json manifest;
    try {
      std::ifstream is(manifestPath, std::ios::binary);
      is >> manifest;
    } catch (const std::exception& e) {
      std::cerr << "Failed to parse manifest: " << e.what() << "\n";
      return 2;
    }
    if (!manifest.contains("language") || !manifest.at("language").is_string()
        || manifest.at("language").get<std::string>() != lang) {
      std::cerr << "BOOTSTRAP: manifest.language does not match --language "
                << lang << ".\n";
      return 2;
    }

    const auto& bootstrap = manifest.contains("bootstrap")
        ? manifest.at("bootstrap") : nlohmann::json();
    const auto& scaffold = manifest.contains("scaffold")
        ? manifest.at("scaffold") : nlohmann::json();
    if (!bool_value(bootstrap, "enabled", false)
        || !bool_value(scaffold, "enabled", false)) {
      std::cout << "[bootstrap] Bootstrap scaffold is disabled for " << lang << ".\n";
      return 0;
    }

    const fs::path bootstrapRoot = canonical_for_preflight(
        repoRoot / expand_language(
            string_value(bootstrap, "root",
                         "out/generated/languages/${language}/bootstrap"),
            lang));
    const fs::path expectedRoot = canonical_for_preflight(
        repoRoot / "out" / "generated" / "languages" / lang / "bootstrap");
    if (bootstrapRoot != expectedRoot) {
      std::cerr << "BOOTSTRAP: bootstrap.root must resolve to "
                << expectedRoot.string() << ".\n";
      return 2;
    }

    const auto& init = manifest.contains("init") ? manifest.at("init") : nlohmann::json();
    const auto& generator = manifest.contains("generator")
        ? manifest.at("generator") : nlohmann::json();
    const auto& lexer = generator.contains("lexer")
        ? generator.at("lexer") : nlohmann::json();
    const auto& parser = generator.contains("parser")
        ? generator.at("parser") : nlohmann::json();

    bucle::cppgen::initgen::InitEmitOptions emitOpt;
    emitOpt.outRoot = bootstrapRoot.string();
    emitOpt.acronym = string_value(
        manifest, "acronym", "BUCLE's Unified Chassis for Language Engineering");
    emitOpt.language = lang;
    emitOpt.manifest = manifest;
    if (init.is_object() && init.contains("passAliases"))
      emitOpt.passAliases = init.at("passAliases");
    if (init.is_object() && init.contains("defaultPassPlan"))
      emitOpt.defaultPlan = string_array(init.at("defaultPassPlan"));
    emitOpt.lexerFunc = string_value(lexer, "func", "make" + lang + "LexerSpec");
    emitOpt.lexerNs = string_value(lexer, "ns", "bucle::langs::" + lang + "::lexer");
    emitOpt.parserClass = string_value(parser, "class", lang + "Parser");
    emitOpt.parserNs = string_value(parser, "ns", "bucle::langs::" + lang + "::parser");
    emitOpt.scaffoldEnabled = true;
    emitOpt.lowerContextComment = string_value(
        scaffold, "lowerContextComment",
        "Add language-specific runtime shim handles here.");

    bucle::cppgen::initgen::InitEmitResult emitResult;
    std::string err;
    if (!bucle::cppgen::initgen::emit_bootstrap_scaffold(
            emitOpt, &emitResult, &err)) {
      std::cerr << "BOOTSTRAP: scaffold generation failed: " << err << "\n";
      return 3;
    }

    std::vector<BootstrapOp> ops;
    std::unordered_set<std::string> sources;
    std::unordered_set<std::string> destinations;
    for (const auto& output : emitResult.outputs) {
      const fs::path src = canonical_for_preflight(output);
      if (!path_is_within(src, bootstrapRoot)
          || !fs::exists(src) || !fs::is_regular_file(src)) {
        std::cerr << "BOOTSTRAP: invalid emitted source: " << output << "\n";
        return 3;
      }
      const fs::path rel = fs::relative(src, bootstrapRoot);
      const fs::path dst = canonical_for_preflight(stableRoot / rel);
      if (dst == stableRoot || !path_is_within(dst, stableRoot)) {
        std::cerr << "BOOTSTRAP: emitted destination escapes language root: "
                  << dst.string() << "\n";
        return 3;
      }
      if (!sources.insert(src.generic_string()).second
          || !destinations.insert(dst.generic_string()).second) {
        std::cerr << "BOOTSTRAP: duplicate emitted scaffold path: "
                  << rel.generic_string() << "\n";
        return 3;
      }
      ops.push_back({src, dst});
    }

    const fs::path inventoryPath = bootstrapRoot / "bootstrap_files.json";
    if (!write_inventory(inventoryPath, lang, ops, repoRoot, err)) {
      std::cerr << "BOOTSTRAP: cannot write inventory: " << err << "\n";
      return 3;
    }

    std::size_t copied = 0;
    std::size_t skipped = 0;
    for (const auto& op : ops) {
      const bool exists = fs::exists(op.dst);
      if (exists && !force) {
        if (verbose) std::cout << "  skip (exists): " << op.dst.string() << "\n";
        ++skipped;
        continue;
      }
      if (dryRun) {
        std::cout << "  would " << (exists ? "overwrite " : "create ")
                  << fs::relative(op.dst, repoRoot).generic_string() << "\n";
        ++copied;
        continue;
      }
      if (!ensure_parent_dir(op.dst, &err)) {
        std::cerr << "BOOTSTRAP: cannot create parent directory for "
                  << op.dst.string() << ": " << err << "\n";
        return 5;
      }
      std::error_code ec;
      fs::copy_file(op.src, op.dst, fs::copy_options::overwrite_existing, ec);
      if (ec) {
        std::cerr << "BOOTSTRAP: copy failed " << op.src.string() << " -> "
                  << op.dst.string() << ": " << ec.message() << "\n";
        return 5;
      }
      if (verbose) {
        std::cout << "  " << op.src.string() << "\n    -> "
                  << op.dst.string() << "\n";
      }
      ++copied;
    }

    std::cout << "[bootstrap] " << (dryRun ? "Dry run. " : "Done. ")
              << copied << " file(s) " << (dryRun ? "planned" : "copied")
              << ", " << skipped << " existing file(s) skipped.\n";
    return 0;
  }
};

std::unique_ptr<Subcommand> make_bootstrap_command() {
  return std::make_unique<BootstrapCmd>();
}

} // namespace bucle::cli
