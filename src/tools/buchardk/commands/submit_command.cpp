// =============================================
// File: src\tools\buchardk\commands\submit_command.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include "submit_command.hpp"
#include "../cli/args.hpp"
#include <buchar/cli/subcommand.hpp>
#include <buchar/cli/manifest_utils.hpp>
#include <buchar/cli/fs_utils.hpp>
#include <buchar/util/buchar_json_wrapper.hpp> // nlohmann::json wrapper

#include <cxxopts.hpp>
#include <filesystem>
#include <iostream>
#include <fstream>
#include <string>
#include <vector>
#include <chrono>
#include <iomanip>
#include <sstream>
#include <optional>
#include <unordered_map>

namespace fs = std::filesystem;

namespace buchar::cli {

using buchar::cli::fsutil::file_exists;
using buchar::cli::fsutil::dir_exists;
using buchar::cli::fsutil::rm_tree_quiet;
using buchar::cli::fsutil::copy_tree_overwrite;
using buchar::cli::fsutil::timestamp_yyyymmdd_hhmmss;
using buchar::cli::fsutil::expand_vars;

// ----------------- small helpers -----------------

static int print_usage_and_exit(const cxxopts::Options& opts, int code = 0) {
  std::cout << opts.help() << "\n";
  return code;
}

static std::string yesno_lower(std::string s) {
  for (auto& c : s) c = static_cast<char>(::tolower(static_cast<unsigned char>(c)));
  return s;
}

static std::optional<bool> parse_yes_no(const std::string& s) {
  auto v = yesno_lower(s);
  if (v == "yes" || v == "y" || v == "true"  || v == "1") return true;
  if (v == "no"  || v == "n" || v == "false" || v == "0") return false;
  return std::nullopt;
}

// ----------------- command -----------------

class SubmitCmd final : public Subcommand {
public:
  const char* name() const override { return "submit"; }
  const char* help() const override { return "Submit (promote) generated lexer/parser from out/ to languages/."; }

  int run(const std::vector<std::string>& args) override {
    cxxopts::Options opts("buchar submit",
                          "Submit development lexer/parser from out/generated/languages/<lang>/... "
                          "into languages/<lang>/... (overridable by manifest or CLI).");

    opts.add_options()
        ("l,language", "Language id, e.g. 'buchar'. If omitted, try to read from manifest.",
            cxxopts::value<std::string>()->default_value(""))
        ("m,manifest", "Path to language manifest.json. Defaults to languages/<lang>/manifest.json.",
            cxxopts::value<std::string>()->default_value(""))
        ("from", "Override source root. Default: out/generated/languages/<lang> or manifest.submit.sourceRoot.",
            cxxopts::value<std::string>()->default_value(""))
        ("to", "Override destination root. Default: languages/<lang> or manifest.submit.destRoot.",
            cxxopts::value<std::string>()->default_value(""))
        ("w,what", "Which artifacts to submit: all|lexer|parser. Default: all.",
            cxxopts::value<std::string>()->default_value("all"))
        // booleans: presence => true; allow explicit --backup=false, --clean=false
        ("backup", "Make a backup of destination subtree before overwriting",
            cxxopts::value<bool>()->default_value("false")->implicit_value("true"))
        ("clean", "Completely erase destination 'lexer'/'parser' before copying.",
            cxxopts::value<bool>()->default_value("true")->implicit_value("true"))
        ("h,help", "Show help");

    auto ap = make_argv("buchar submit", args);

    cxxopts::ParseResult res;
    try {
      res = opts.parse(ap.argc, ap.argv.data());
    } catch (const std::exception& e) {
      std::cerr << "Error parsing options: " << e.what() << "\n";
      return print_usage_and_exit(opts, 2);
    }
    if (res.count("help")) return print_usage_and_exit(opts, 0);

    // ---- Gather CLI values
    std::string lang   = res["language"].as<std::string>();
    std::string manIn  = res["manifest"].as<std::string>();
    std::string fromOv = res["from"].as<std::string>();
    std::string toOv   = res["to"].as<std::string>();
    std::string what   = yesno_lower(res["what"].as<std::string>());

    
    if (what != "all" && what != "lexer" && what != "parser") {
      std::cerr << "Invalid --what value: " << what << " (expected all|lexer|parser)\n";
      return 2;
    }

    // ---- Resolve manifest path + load JSON
    // If lang missing but manifest provided, we try to read lang from manifest.
    fs::path manifest_path;
    if (!manIn.empty()) {
      manifest_path = manIn;
    }

    // If manifest not provided, infer from lang (required for inference).
    if (manifest_path.empty() && lang.empty()) {
      std::cerr << "Either --language or --manifest must be provided.\n";
      return 2;
    }
    if (manifest_path.empty()) {
      manifest_path = fs::path("languages") / lang / "manifest.json";
    }

    if (!file_exists(manifest_path)) {
      std::cerr << "Manifest not found: " << manifest_path.string() << "\n";
      return 2;
    }

    nlohmann::json j;
    try {
      std::ifstream is(manifest_path);
      is >> j;
    } catch (const std::exception& e) {
      std::cerr << "Failed to parse manifest: " << e.what() << "\n";
      return 2;
    }

    // If lang still empty, try to read from manifest.language
    if (lang.empty()) {
      if (j.contains("language") && j["language"].is_string()) {
        lang = j["language"].get<std::string>();
      } else {
        std::cerr << "Missing --lang and manifest.language.\n";
        return 2;
      }
    }

    // Vars for ${...} expansion
    std::unordered_map<std::string, std::string> vars = {
      {"language", lang}
    };
    // Wire generator.outRoot into vars if present
    std::string genOutRoot;
    if (j.contains("generator") && j["generator"].contains("outRoot") && j["generator"]["outRoot"].is_string()) {
      genOutRoot = j["generator"]["outRoot"].get<std::string>();
      genOutRoot = expand_vars(genOutRoot, {{"outRoot", genOutRoot}, {"language", lang}});
      vars["generator.outRoot"] = genOutRoot; // in case someone uses ${generator.outRoot}
      vars["outRoot"] = genOutRoot;           // maintain your existing convention
    }

    // Read submit defaults from manifest if present
    std::string srcRoot, dstRoot;
    std::string lex_from = "lexer", lex_to = "lexer";
    std::string par_from = "parser", par_to = "parser";
    bool mf_backup = false, mf_clean = true;

    if (j.contains("submit") && j["submit"].is_object()) {
      const auto& s = j["submit"];
      if (s.contains("sourceRoot") && s["sourceRoot"].is_string())
        srcRoot = expand_vars(s["sourceRoot"].get<std::string>(), vars);
      if (s.contains("destRoot") && s["destRoot"].is_string())
        dstRoot = expand_vars(s["destRoot"].get<std::string>(), vars);

      if (s.contains("backup")) mf_backup = s["backup"].is_boolean() ? s["backup"].get<bool>() : mf_backup;
      if (s.contains("clean"))  mf_clean  = s["clean"].is_boolean()  ? s["clean"].get<bool>()  : mf_clean;

      if (s.contains("artifacts") && s["artifacts"].is_object()) {
        const auto& a = s["artifacts"];
        if (a.contains("lexer") && a["lexer"].is_object()) {
          const auto& L = a["lexer"];
          if (L.contains("from") && L["from"].is_string()) lex_from = L["from"].get<std::string>();
          if (L.contains("to")   && L["to"].is_string())   lex_to   = L["to"].get<std::string>();
        }
        if (a.contains("parser") && a["parser"].is_object()) {
          const auto& P = a["parser"];
          if (P.contains("from") && P["from"].is_string()) par_from = P["from"].get<std::string>();
          if (P.contains("to")   && P["to"].is_string())   par_to   = P["to"].get<std::string>();
        }
      }
    }

    // Fill defaults when submit section is absent/partial
    if (srcRoot.empty()) {
      srcRoot = !genOutRoot.empty()
                  ? genOutRoot
                  : (fs::path("out") / "generated" / "languages" / lang).string();
    }
    if (dstRoot.empty()) {
      dstRoot = (fs::path("languages") / lang).string();
    }

    // Apply CLI overrides
    if (!fromOv.empty()) srcRoot = fromOv;
    if (!toOv.empty())   dstRoot = toOv;

    // --- backup / clean precedence resolution ---
    // 1) hard defaults
    bool do_backup = false; // default: no
    bool do_clean  = true;  // default: yes

    // 2) manifest overrides defaults (if present)
    if (j.contains("submit") && j["submit"].is_object()) {
    const auto& s = j["submit"];
    if (s.contains("backup") && s["backup"].is_boolean())
        do_backup = s["backup"].get<bool>();
    if (s.contains("clean") && s["clean"].is_boolean())
        do_clean = s["clean"].get<bool>();
    }

    // 3) CLI overrides manifest *only if the user actually passed the flag*
    if (res.count("backup") > 0) do_backup = res["backup"].as<bool>();
    if (res.count("clean")  > 0) do_clean  = res["clean"].as<bool>();

    // Build final plan
    struct ArtifactPlan { std::string name; fs::path src; fs::path dst; };
    std::vector<ArtifactPlan> plan;

    auto add_if = [&](const std::string& name, const std::string& from_sub, const std::string& to_sub) {
      ArtifactPlan p{ name, fs::path(srcRoot) / from_sub, fs::path(dstRoot) / to_sub };
      plan.push_back(std::move(p));
    };

    if (what == "all" || what == "lexer")  add_if("lexer",  lex_from, lex_to);
    if (what == "all" || what == "parser") add_if("parser", par_from, par_to);

    // Validate sources exist
    for (const auto& p : plan) {
      if (!dir_exists(p.src)) {
        std::cerr << "Source directory does not exist: " << p.src.string() << "\n";
        return 3;
      }
    }

    // Optional backup
    if (do_backup) {
      const fs::path backup_root = fs::path(dstRoot) / ".backup" / timestamp_yyyymmdd_hhmmss();
      std::cout << "[submit] Creating backup at: " << backup_root.string() << "\n";
      for (const auto& p : plan) {
        if (dir_exists(p.dst)) {
          const fs::path bdst = backup_root / p.name;
          std::cout << "  - backup " << p.dst.string() << " -> " << bdst.string() << "\n";
          try {
            copy_tree_overwrite(p.dst, bdst);
          } catch (const std::exception& e) {
            std::cerr << "Backup failed: " << e.what() << "\n";
            return 4;
          }
        }
      }
    }

    // Clean destination subtrees (only the declared subfolders)
    if (do_clean) {
      std::cout << "[submit] Cleaning destination subfolders:\n";
      for (const auto& p : plan) {
        std::cout << "  - erase " << p.dst.string() << "\n";
        rm_tree_quiet(p.dst);
      }
    }

    // Copy artifacts
    std::cout << "[submit] Submitting artifacts:\n";
    for (const auto& p : plan) {
      std::cout << "  - " << p.name << ": " << p.src.string() << " -> " << p.dst.string() << "\n";
      try {
        copy_tree_overwrite(p.src, p.dst);
      } catch (const std::exception& e) {
        std::cerr << "Copy failed: " << e.what() << "\n";
        return 5;
      }
    }

    std::cout << "[submit] Done.\n";
    return 0;
  }
};

std::unique_ptr<Subcommand> make_submit_command() {
  return std::make_unique<SubmitCmd>();
}

} // namespace buchar::cli
