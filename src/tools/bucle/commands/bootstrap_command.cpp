// =============================================
// File: src\tools\bucle\commands\bootstrap_command.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include "bootstrap_command.hpp"
#include "../cli/args.hpp"
#include <bucle/cli/subcommand.hpp>

#include <bucle/util/manifest_utils.hpp>
#include <bucle/util/fs_utils.hpp>
#include <bucle/util/json_wrapper.hpp>

#include <cxxopts.hpp>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>

namespace fs = std::filesystem;

namespace bucle::cli {

using bucle::cli::fsutil::file_exists;
using bucle::cli::fsutil::ensure_parent_dir;

static int print_usage_and_exit(const cxxopts::Options& opts, int code = 0) {
  std::cout << opts.help() << "\n";
  return code;
}

// Copies files from src_dir into dst_dir recursively.
// Skips files whose destination already exists, unless force == true.
// Returns the number of files actually copied.
static int copy_bootstrap_tree(const fs::path& src_dir, const fs::path& dst_dir,
                                bool force, bool verbose)
{
  int copied = 0;
  std::error_code ec;
  for (const auto& entry : fs::recursive_directory_iterator(src_dir, ec)) {
    if (!entry.is_regular_file()) continue;
    const fs::path rel = fs::relative(entry.path(), src_dir);
    const fs::path dst = dst_dir / rel;

    if (!force && fs::exists(dst)) {
      if (verbose)
        std::cout << "  skip (exists): " << dst.string() << "\n";
      continue;
    }

    std::string pe;
    if (!ensure_parent_dir(dst, &pe)) {
      std::cerr << "  Error: cannot create parent dir for " << dst.string()
                << ": " << pe << "\n";
      continue;
    }

    fs::copy_file(entry.path(), dst, fs::copy_options::overwrite_existing, ec);
    if (ec) {
      std::cerr << "  Error: copy failed " << entry.path().string()
                << " -> " << dst.string() << ": " << ec.message() << "\n";
    } else {
      if (verbose)
        std::cout << "  " << entry.path().string() << "\n    -> " << dst.string() << "\n";
      ++copied;
    }
  }
  return copied;
}

class BootstrapCmd final : public Subcommand {
public:
  const char* name() const override { return "bootstrap"; }
  const char* help() const override {
    return "Copy bootstrap scaffold artifacts for a language (safe: skips existing files).";
  }

  int run(const std::vector<std::string>& args) override {
    cxxopts::Options opts("bucle bootstrap",
        "Copy artifacts marked 'bootstrapOnly' in the manifest into the stable\n"
        "language tree.  Files that already exist are skipped unless --force is\n"
        "specified.  This command is intended for first-time language setup only;\n"
        "do not use it on an established language tree without --force --dry-run review.");

    opts.add_options()
        ("l,language", "Language id",
            cxxopts::value<std::string>()->default_value(""))
        ("force", "Overwrite existing files",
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

    std::string lang    = res["language"].as<std::string>();
    bool force          = res["force"].as<bool>();
    bool verbose        = res["verbose"].as<bool>();

    if (lang.empty()) {
      std::cerr << "Missing required option: --language <name>\n";
      return print_usage_and_exit(opts, 2);
    }

    // ---- Load manifest ----
    const fs::path manifest_path = fs::path("languages") / lang / "manifest.json";
    if (!file_exists(manifest_path)) {
      std::cerr << "Manifest not found: " << manifest_path.string() << "\n";
      return 2;
    }

    nlohmann::json manifest;
    try {
      std::ifstream is(manifest_path, std::ios::binary);
      is >> manifest;
    } catch (const std::exception& e) {
      std::cerr << "Failed to parse manifest: " << e.what() << "\n";
      return 2;
    }

    if (!manifest.contains("submit") || !manifest.at("submit").is_object()) {
      std::cerr << "Manifest has no 'submit' section; nothing to bootstrap.\n";
      return 0;
    }

    const auto& Jsub = manifest.at("submit");

    auto expand_lang = [&](std::string s) {
      const std::string tok = "${language}";
      for (std::size_t p; (p = s.find(tok)) != std::string::npos;)
        s.replace(p, tok.size(), lang);
      return s;
    };

    const std::string src_root_str = Jsub.contains("sourceRoot") && Jsub.at("sourceRoot").is_string()
        ? expand_lang(Jsub.at("sourceRoot").get<std::string>())
        : ("out/generated/languages/" + lang);
    const std::string dst_root_str = Jsub.contains("destRoot") && Jsub.at("destRoot").is_string()
        ? expand_lang(Jsub.at("destRoot").get<std::string>())
        : ("languages/" + lang);

    const fs::path src_root(src_root_str);
    const fs::path dst_root(dst_root_str);

    if (!Jsub.contains("artifacts") || !Jsub.at("artifacts").is_object()) {
      std::cerr << "Manifest submit.artifacts missing; nothing to bootstrap.\n";
      return 0;
    }

    // ---- Copy only bootstrapOnly artifacts ----
    int total_copied = 0;
    bool any_bootstrap = false;

    for (auto it = Jsub.at("artifacts").begin(); it != Jsub.at("artifacts").end(); ++it) {
      const auto& art_val = it.value();
      if (!art_val.is_object()) continue;
      if (!art_val.contains("bootstrapOnly") || !art_val.at("bootstrapOnly").is_boolean()
          || !art_val.at("bootstrapOnly").get<bool>())
        continue;

      any_bootstrap = true;
      const std::string art_key = it.key();
      const std::string art_from = art_val.contains("from") && art_val.at("from").is_string()
                                   ? art_val.at("from").get<std::string>() : art_key;
      const std::string art_to   = art_val.contains("to")   && art_val.at("to").is_string()
                                   ? art_val.at("to").get<std::string>()   : art_key;

      const fs::path src_dir = src_root / art_from;
      const fs::path dst_dir = (art_to == "." || art_to.empty()) ? dst_root : dst_root / art_to;

      if (!fs::exists(src_dir) || !fs::is_directory(src_dir)) {
        std::cerr << "[bootstrap] Source not found for artifact '" << art_key
                  << "': " << src_dir.string() << "\n"
                  << "  Run 'bucle gen --language " << lang << "' first.\n";
        continue;
      }

      std::cout << "[bootstrap] Artifact '" << art_key << "': "
                << src_dir.string() << " -> " << dst_dir.string() << "\n";
      const int n = copy_bootstrap_tree(src_dir, dst_dir, force, verbose);
      std::cout << "  " << n << " file(s) copied.\n";
      total_copied += n;
    }

    if (!any_bootstrap) {
      std::cout << "[bootstrap] No bootstrap-only artifacts defined in manifest.\n";
    } else {
      std::cout << "[bootstrap] Done. " << total_copied << " file(s) total.\n";
      if (!force)
        std::cout << "[bootstrap] Existing files were skipped. "
                     "Use --force to overwrite.\n";
    }
    return 0;
  }
};

std::unique_ptr<Subcommand> make_bootstrap_command() {
  return std::make_unique<BootstrapCmd>();
}

} // namespace bucle::cli
