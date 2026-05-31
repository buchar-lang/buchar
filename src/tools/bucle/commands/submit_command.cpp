// =============================================
// File: src\tools\bucle\commands\submit_command.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include "submit_command.hpp"
#include "../cli/args.hpp"
#include <bucle/cli/subcommand.hpp>

#include <bucle/util/manifest_utils.hpp>
#include <bucle/util/fs_utils.hpp>
#include <bucle/util/json_wrapper.hpp>

#include <cxxopts.hpp>
#include <filesystem>
#include <iostream>
#include <fstream>
#include <string>
#include <vector>
#include <unordered_set>
#include <optional>

namespace fs = std::filesystem;

namespace bucle::cli {

using bucle::cli::fsutil::file_exists;
using bucle::cli::fsutil::dir_exists;
using bucle::cli::fsutil::ensure_parent_dir;

// ---- helpers ----

static int print_usage_and_exit(const cxxopts::Options& opts, int code = 0) {
  std::cout << opts.help() << "\n";
  return code;
}

static std::string lower_str(std::string s) {
  for (auto& c : s) c = static_cast<char>(::tolower(static_cast<unsigned char>(c)));
  return s;
}

// Build the set of handwritten destination paths (repo-relative) from the
// manifest integration block.  Used for collision detection.
static std::unordered_set<std::string> load_handwritten_set(
    const std::string& lang, const nlohmann::json& manifest)
{
  std::unordered_set<std::string> result;
  if (!manifest.contains("integration")) return result;
  const auto& integ = manifest.at("integration");
  if (!integ.contains("handwrittenSources")) return result;
  for (const auto& f : integ.at("handwrittenSources")) {
    if (f.is_string()) {
      // Convert language-relative path to repo-relative.
      result.insert((fs::path("languages") / lang / f.get<std::string>()).generic_string());
    }
  }
  return result;
}

// ---- SubmitCmd ----

class SubmitCmd final : public Subcommand {
public:
  const char* name() const override { return "submit"; }
  const char* help() const override {
    return "Submit (promote) generated artifacts from the generated_files.json index "
           "into the stable language tree.";
  }

  int run(const std::vector<std::string>& args) override {
    cxxopts::Options opts("bucle submit",
        "Promote generated files from out/generated/languages/<lang>/ into\n"
        "languages/<lang>/ using the generated_files.json index emitted by\n"
        "'bucle gen'.  Only files listed in the index are touched; handwritten\n"
        "sources declared in manifest.integration.handwrittenSources are never\n"
        "overwritten.");

    opts.add_options()
        ("l,language", "Language id",
            cxxopts::value<std::string>()->default_value(""))
        ("m,manifest", "Path to manifest.json (default: languages/<lang>/manifest.json)",
            cxxopts::value<std::string>()->default_value(""))
        ("w,what", "Artifact to submit: all | <artifact-name> (default: all)",
            cxxopts::value<std::string>()->default_value("all"))
        ("clean",  "Delete each indexed destination file before copying",
            cxxopts::value<bool>()->default_value("false")->implicit_value("true"))
        ("h,help", "Show help");

    auto ap = make_argv("bucle submit", args);
    cxxopts::ParseResult res;
    try {
      res = opts.parse(ap.argc, ap.argv.data());
    } catch (const std::exception& e) {
      std::cerr << "Error parsing options: " << e.what() << "\n";
      return print_usage_and_exit(opts, 2);
    }
    if (res.count("help")) return print_usage_and_exit(opts, 0);

    std::string lang   = res["language"].as<std::string>();
    std::string manIn  = res["manifest"].as<std::string>();
    std::string what   = lower_str(res["what"].as<std::string>());
    bool do_clean      = res["clean"].as<bool>();

    // Hard error: --clean --what all is still explicitly rejected to prevent
    // accidental bulk deletion.
    if (do_clean && what == "all") {
      std::cerr << "SUBMIT: --clean --what all is not allowed.\n"
                << "  Use a specific artifact name with --clean, "
                << "or omit --clean for a safe copy-only run.\n";
      return 2;
    }

    // ---- Load manifest ----
    fs::path manifest_path = manIn.empty()
        ? (fs::path("languages") / lang / "manifest.json")
        : fs::path(manIn);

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

    if (lang.empty()) {
      if (manifest.contains("language") && manifest.at("language").is_string())
        lang = manifest.at("language").get<std::string>();
      else {
        std::cerr << "Missing --language and manifest.language is absent.\n";
        return 2;
      }
    }

    // ---- Load generated_files.json ----
    const fs::path index_path =
        fs::path("out") / "generated" / "languages" / lang / "generated_files.json";

    if (!file_exists(index_path)) {
      std::cerr << "SUBMIT: index not found: " << index_path.string() << "\n"
                << "  Run 'bucle gen --language " << lang << "' first.\n";
      return 3;
    }

    nlohmann::json index;
    try {
      std::ifstream is(index_path, std::ios::binary);
      is >> index;
    } catch (const std::exception& e) {
      std::cerr << "Failed to parse generated_files.json: " << e.what() << "\n";
      return 3;
    }

    if (!index.contains("generated") || !index.at("generated").is_array()) {
      std::cerr << "SUBMIT: malformed generated_files.json (missing 'generated' array).\n";
      return 3;
    }

    // ---- Validate --what against known artifact names ----
    if (what != "all") {
      bool found = false;
      for (const auto& entry : index.at("generated")) {
        if (entry.contains("artifact") && entry.at("artifact").is_string()
            && entry.at("artifact").get<std::string>() == what) {
          found = true; break;
        }
      }
      if (!found) {
        std::cerr << "SUBMIT: artifact '" << what << "' not found in generated_files.json.\n"
                  << "  Available: run 'bucle gen --language " << lang
                  << "' and check the index.\n";
        return 2;
      }
    }

    // ---- Build filtered list ----
    struct FileOp { std::string src; std::string dst; };
    std::vector<FileOp> ops;

    for (const auto& entry : index.at("generated")) {
      if (!entry.contains("artifact") || !entry.contains("src") || !entry.contains("dst"))
        continue;
      if (!entry.at("artifact").is_string() || !entry.at("src").is_string()
          || !entry.at("dst").is_string())
        continue;

      if (what != "all" && entry.at("artifact").get<std::string>() != what) continue;

      ops.push_back({ entry.at("src").get<std::string>(),
                      entry.at("dst").get<std::string>() });
    }

    if (ops.empty()) {
      std::cout << "[submit] Nothing to submit for --what " << what << ".\n";
      return 0;
    }

    // ---- Collision check against handwritten sources ----
    const auto hw_set = load_handwritten_set(lang, manifest);
    for (const auto& op : ops) {
      const std::string dst_generic = fs::path(op.dst).generic_string();
      if (hw_set.count(dst_generic)) {
        std::cerr << "SUBMIT: collision — destination is declared handwritten:\n"
                  << "  dst:  " << op.dst << "\n"
                  << "  This file must not be overwritten by 'bucle submit'.\n"
                  << "  Either fix the generator to not produce this path, or\n"
                  << "  remove it from manifest.integration.handwrittenSources.\n";
        return 4;
      }
    }

    // ---- Optional clean: delete indexed destination files only ----
    if (do_clean) {
      std::cout << "[submit] Cleaning indexed destination files:\n";
      for (const auto& op : ops) {
        const fs::path dst(op.dst);
        if (fs::exists(dst)) {
          std::error_code ec;
          fs::remove(dst, ec);
          if (ec) {
            std::cerr << "  Warning: cannot remove " << op.dst << ": " << ec.message() << "\n";
          } else {
            std::cout << "  - removed " << op.dst << "\n";
          }
        }
      }
    }

    // ---- Copy files one by one ----
    std::cout << "[submit] Submitting " << ops.size() << " file(s) (--what " << what << "):\n";
    int copied = 0;
    for (const auto& op : ops) {
      const fs::path src(op.src);
      const fs::path dst(op.dst);

      if (!fs::exists(src)) {
        std::cerr << "  Warning: source not found, skipping: " << op.src << "\n";
        continue;
      }

      std::string pe;
      if (!ensure_parent_dir(dst, &pe)) {
        std::cerr << "  Error: cannot create parent dir for " << op.dst << ": " << pe << "\n";
        return 5;
      }

      std::error_code ec;
      fs::copy_file(src, dst, fs::copy_options::overwrite_existing, ec);
      if (ec) {
        std::cerr << "  Error: copy failed " << op.src << " -> " << op.dst
                  << ": " << ec.message() << "\n";
        return 5;
      }

      std::cout << "  " << op.src << "\n    -> " << op.dst << "\n";
      ++copied;
    }

    std::cout << "[submit] Done. " << copied << " file(s) promoted.\n";
    return 0;
  }
};

std::unique_ptr<Subcommand> make_submit_command() {
  return std::make_unique<SubmitCmd>();
}

} // namespace bucle::cli
