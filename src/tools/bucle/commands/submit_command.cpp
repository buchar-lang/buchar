// =============================================
// File: src\tools\bucle\commands\submit_command.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include "submit_command.hpp"
#include "../cli/args.hpp"
#include <bucle/cli/subcommand.hpp>

#include <bucle/util/fs_utils.hpp>
#include <bucle/util/json_wrapper.hpp>

#include <cxxopts.hpp>
#include <algorithm>
#include <cctype>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <optional>
#include <string>
#include <unordered_set>
#include <utility>
#include <vector>

namespace fs = std::filesystem;

namespace bucle::cli {

using bucle::cli::fsutil::copy_file_if_changed;
using bucle::cli::fsutil::ensure_parent_dir;
using bucle::cli::fsutil::file_exists;

namespace {

struct FileOp {
  std::string artifact;
  fs::path src;
  fs::path dst;
  std::optional<std::string> sha256;
};

static int print_usage_and_exit(const cxxopts::Options& opts, int code = 0) {
  std::cout << opts.help() << "\n";
  return code;
}

static std::string lower_str(std::string s) {
  for (auto& c : s) c = static_cast<char>(::tolower(static_cast<unsigned char>(c)));
  return s;
}

static bool path_is_within(const fs::path& path, const fs::path& root) {
  auto pathIt = path.begin();
  auto rootIt = root.begin();
  for (; rootIt != root.end(); ++rootIt, ++pathIt) {
    if (pathIt == path.end() || *pathIt != *rootIt) return false;
  }
  return true;
}

static fs::path canonical_for_preflight(const fs::path& path) {
  std::error_code ec;
  fs::path result = fs::weakly_canonical(path, ec);
  if (ec) return path.lexically_normal();
  return result;
}

static bool read_json_file(const fs::path& path, nlohmann::json& result,
                           std::string& err) {
  try {
    std::ifstream is(path, std::ios::binary);
    if (!is) {
      err = "cannot open " + path.string();
      return false;
    }
    is >> result;
  } catch (const std::exception& e) {
    err = e.what();
    return false;
  }
  return true;
}

static bool write_json_file(const fs::path& path, const nlohmann::json& value,
                            std::string& err) {
  if (!ensure_parent_dir(path, &err)) return false;
  std::ofstream os(path, std::ios::binary | std::ios::trunc);
  if (!os) {
    err = "cannot open " + path.string() + " for writing";
    return false;
  }
  os << value.dump(2) << '\n';
  if (!os) {
    err = "cannot write " + path.string();
    return false;
  }
  return true;
}

static bool load_handwritten_set(
    const std::string& lang, const nlohmann::json& manifest,
    const fs::path& repoRoot, const fs::path& stableRoot,
    std::unordered_set<std::string>& result, std::string& err) {
  std::vector<std::string> paths;
  auto append_strings = [&](const nlohmann::json& owner, const char* key) {
    if (!owner.contains(key)) return true;
    if (!owner.at(key).is_array()) {
      err = std::string(key) + " must be an array";
      return false;
    }
    for (const auto& source : owner.at(key)) {
      if (!source.is_string() || source.get<std::string>().empty()) {
        err = std::string(key) + " entries must be non-empty strings";
        return false;
      }
      paths.push_back(source.get<std::string>());
    }
    return true;
  };

  if (manifest.value("schemaVersion", 1) == 2) {
    if (!manifest.contains("ownership") || !manifest.at("ownership").is_object()
        || !manifest.at("ownership").contains("handwritten")
        || !manifest.at("ownership").at("handwritten").is_object()) {
      err = "schemaVersion 2 requires ownership.handwritten";
      return false;
    }
    const auto& handwritten = manifest.at("ownership").at("handwritten");
    if (!append_strings(handwritten, "sources")
        || !append_strings(handwritten, "headers")
        || !append_strings(handwritten, "resources")) {
      return false;
    }
  } else if (manifest.contains("integration")) {
    const auto& integration = manifest.at("integration");
    if (!integration.is_object()) {
      err = "manifest.integration must be an object";
      return false;
    }
    if (!append_strings(integration, "handwrittenSources")) return false;
  }

  for (const auto& source : paths) {
    const fs::path path = canonical_for_preflight(
        repoRoot / "languages" / lang / source);
    if (!path_is_within(path, stableRoot)) {
      err = "handwritten source escapes languages/" + lang + ": " + source;
      return false;
    }
    result.insert(path.generic_string());
  }
  return true;
}

static bool parse_lock(
    const nlohmann::json& index, const std::string& lang,
    const fs::path& repoRoot, const fs::path& generatedRoot,
    const fs::path& stableRoot, bool requireSources,
    std::vector<FileOp>& ops, std::string& err) {
  if (!index.is_object() || !index.contains("schemaVersion")
      || !index.at("schemaVersion").is_number_integer()
      || index.at("schemaVersion").get<int>() != 1) {
    err = "lock must declare supported schemaVersion 1";
    return false;
  }
  if (!index.contains("language") || !index.at("language").is_string()
      || index.at("language").get<std::string>() != lang) {
    err = "lock language does not match --language " + lang;
    return false;
  }
  if (!index.contains("generated") || !index.at("generated").is_array()) {
    err = "lock must contain a 'generated' array";
    return false;
  }

  std::unordered_set<std::string> sources;
  std::unordered_set<std::string> destinations;
  for (const auto& entry : index.at("generated")) {
    if (!entry.is_object() || !entry.contains("artifact")
        || !entry.contains("src") || !entry.contains("dst")
        || !entry.at("artifact").is_string() || !entry.at("src").is_string()
        || !entry.at("dst").is_string()) {
      err = "lock entries must contain string artifact, src, and dst fields";
      return false;
    }
    if (entry.contains("sha256") && !entry.at("sha256").is_string()) {
      err = "lock entry sha256 must be a string when present";
      return false;
    }

    const std::string artifact = entry.at("artifact").get<std::string>();
    const std::string source = entry.at("src").get<std::string>();
    const std::string destination = entry.at("dst").get<std::string>();
    if (artifact.empty() || source.empty() || destination.empty()) {
      err = "lock artifact, src, and dst fields must be non-empty";
      return false;
    }

    const fs::path src = canonical_for_preflight(repoRoot / source);
    const fs::path dst = canonical_for_preflight(repoRoot / destination);
    if (!path_is_within(src, generatedRoot)) {
      err = "indexed source escapes out/generated/languages/" + lang + ": " + source;
      return false;
    }
    if (dst == stableRoot || !path_is_within(dst, stableRoot)) {
      err = "indexed destination escapes languages/" + lang + ": " + destination;
      return false;
    }
    if (requireSources && (!fs::exists(src) || !fs::is_regular_file(src))) {
      err = "indexed source is missing or is not a regular file: " + source;
      return false;
    }
    if (!sources.insert(src.generic_string()).second) {
      err = "duplicate indexed source: " + source;
      return false;
    }
    if (!destinations.insert(dst.generic_string()).second) {
      err = "duplicate indexed destination: " + destination;
      return false;
    }

    FileOp op{artifact, src, dst, std::nullopt};
    if (entry.contains("sha256")) op.sha256 = entry.at("sha256").get<std::string>();
    ops.push_back(std::move(op));
  }
  return true;
}

static nlohmann::json make_lock(const std::string& lang,
                                std::vector<FileOp> ops,
                                const fs::path& repoRoot) {
  std::sort(ops.begin(), ops.end(), [](const FileOp& lhs, const FileOp& rhs) {
    if (lhs.artifact != rhs.artifact) return lhs.artifact < rhs.artifact;
    return lhs.dst.generic_string() < rhs.dst.generic_string();
  });

  nlohmann::json lock;
  lock["schemaVersion"] = 1;
  lock["language"] = lang;
  lock["generated"] = nlohmann::json::array();
  for (const auto& op : ops) {
    nlohmann::json entry;
    entry["artifact"] = op.artifact;
    entry["src"] = fs::relative(op.src, repoRoot).generic_string();
    entry["dst"] = fs::relative(op.dst, repoRoot).generic_string();
    if (op.sha256.has_value()) entry["sha256"] = *op.sha256;
    lock["generated"].push_back(std::move(entry));
  }
  return lock;
}

} // namespace

class SubmitCmd final : public Subcommand {
public:
  const char* name() const override { return "submit"; }
  const char* help() const override {
    return "Submit indexed generated artifacts into the stable language tree.";
  }

  int run(const std::vector<std::string>& args) override {
    cxxopts::Options opts("bucle submit",
        "Promote exact generated files from out/generated/languages/<lang>/ into\n"
        "languages/<lang>/. Every selected operation is validated before any\n"
        "stable-tree file is modified.");

    opts.add_options()
        ("l,language", "Language id",
            cxxopts::value<std::string>()->default_value(""))
        ("m,manifest", "Path to manifest.json (default: languages/<lang>/manifest.json)",
            cxxopts::value<std::string>()->default_value(""))
        ("w,what", "Artifact to submit: all | <artifact-name> (default: all)",
            cxxopts::value<std::string>()->default_value("all"))
        ("clean", "Remove obsolete files listed by the previous submitted lock",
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

    std::string lang = res["language"].as<std::string>();
    const std::string manIn = res["manifest"].as<std::string>();
    const std::string what = lower_str(res["what"].as<std::string>());
    const bool doClean = res["clean"].as<bool>();
    const fs::path repoRoot = canonical_for_preflight(fs::current_path());

    fs::path manifestPath = manIn.empty()
        ? (fs::path("languages") / lang / "manifest.json")
        : fs::path(manIn);
    if (!file_exists(manifestPath)) {
      std::cerr << "Manifest not found: " << manifestPath.string() << "\n";
      return 2;
    }

    nlohmann::json manifest;
    std::string err;
    if (!read_json_file(manifestPath, manifest, err)) {
      std::cerr << "Failed to parse manifest: " << err << "\n";
      return 2;
    }
    if (lang.empty()) {
      if (manifest.contains("language") && manifest.at("language").is_string()) {
        lang = manifest.at("language").get<std::string>();
      } else {
        std::cerr << "Missing --language and manifest.language is absent.\n";
        return 2;
      }
    }
    if (!manifest.contains("language") || !manifest.at("language").is_string()
        || manifest.at("language").get<std::string>() != lang) {
      std::cerr << "SUBMIT: manifest.language does not match --language " << lang << ".\n";
      return 2;
    }

    const fs::path generatedRoot = canonical_for_preflight(
        repoRoot / "out" / "generated" / "languages" / lang);
    const fs::path stableRoot = canonical_for_preflight(repoRoot / "languages" / lang);
    const fs::path indexPath = generatedRoot / "generated_files.json";
    const fs::path submittedLockPath =
        stableRoot / ".bucle" / "generated_files.lock.json";

    if (!file_exists(indexPath)) {
      std::cerr << "SUBMIT: index not found: " << indexPath.string() << "\n"
                << "  Run 'bucle gen --language " << lang << "' first.\n";
      return 3;
    }

    nlohmann::json index;
    if (!read_json_file(indexPath, index, err)) {
      std::cerr << "Failed to parse generated_files.json: " << err << "\n";
      return 3;
    }

    std::vector<FileOp> indexedOps;
    if (!parse_lock(index, lang, repoRoot, generatedRoot, stableRoot,
                    true, indexedOps, err)) {
      std::cerr << "SUBMIT: malformed generated_files.json: " << err << "\n";
      return 3;
    }

    std::unordered_set<std::string> handwritten;
    if (!load_handwritten_set(lang, manifest, repoRoot, stableRoot,
                              handwritten, err)) {
      std::cerr << "SUBMIT: malformed manifest: " << err << "\n";
      return 2;
    }

    std::vector<FileOp> selected;
    for (const auto& op : indexedOps) {
      if (what == "all" || op.artifact == what) selected.push_back(op);
    }
    if (what != "all" && selected.empty()) {
      std::cerr << "SUBMIT: artifact '" << what
                << "' not found in generated_files.json.\n";
      return 2;
    }
    if (selected.empty()) {
      std::cout << "[submit] Nothing to submit for --what " << what << ".\n";
      return 0;
    }
    for (const auto& op : selected) {
      if (handwritten.count(op.dst.generic_string())) {
        std::cerr << "SUBMIT: collision - destination is declared handwritten:\n"
                  << "  dst: " << fs::relative(op.dst, repoRoot).generic_string() << "\n"
                  << "  This file must not be overwritten by 'bucle submit'.\n";
        return 4;
      }
    }

    std::vector<FileOp> previousOps;
    if (file_exists(submittedLockPath)) {
      nlohmann::json submittedLock;
      if (!read_json_file(submittedLockPath, submittedLock, err)
          || !parse_lock(submittedLock, lang, repoRoot, generatedRoot, stableRoot,
                         false, previousOps, err)) {
        std::cerr << "SUBMIT: malformed previous submitted lock: " << err << "\n";
        return 3;
      }
    }

    std::unordered_set<std::string> selectedArtifacts;
    for (const auto& op : selected) selectedArtifacts.insert(op.artifact);
    std::unordered_set<std::string> selectedDestinations;
    for (const auto& op : selected) selectedDestinations.insert(op.dst.generic_string());

    std::vector<fs::path> obsolete;
    if (doClean) {
      for (const auto& op : previousOps) {
        if (selectedArtifacts.count(op.artifact)
            && !selectedDestinations.count(op.dst.generic_string())) {
          obsolete.push_back(op.dst);
        }
      }
    }

    std::cout << "[submit] Submitting " << selected.size()
              << " file(s) (--what " << what << "):\n";
    // A destination that already holds the generated bytes is left untouched,
    // timestamp included. Re-submitting an unchanged language - which the
    // idempotence and submit-baseline checks do - would otherwise make every
    // submitted source look new and recompile all of them (DG-INSTALL-8-B).
    std::size_t unchanged = 0;
    for (const auto& op : selected) {
      bool copied = false;
      if (!copy_file_if_changed(op.src, op.dst, &err, &copied)) {
        std::cerr << "  Error: copy failed " << op.src.string() << " -> "
                  << op.dst.string() << ": " << err << "\n";
        return 5;
      }
      if (!copied) ++unchanged;
      std::cout << "  " << fs::relative(op.src, repoRoot).generic_string()
                << "\n    -> "
                << fs::relative(op.dst, repoRoot).generic_string()
                << (copied ? "" : " (unchanged)") << "\n";
    }
    std::cout << "[submit] " << (selected.size() - unchanged) << " written, "
              << unchanged << " unchanged\n";

    for (const auto& path : obsolete) {
      if (!fs::exists(path)) continue;
      std::error_code ec;
      if (!fs::remove(path, ec) || ec) {
        std::cerr << "SUBMIT: cannot remove obsolete indexed file "
                  << path.string() << ": " << ec.message() << "\n";
        return 5;
      }
      std::cout << "  removed obsolete "
                << fs::relative(path, repoRoot).generic_string() << "\n";
    }

    std::vector<FileOp> promoted;
    for (const auto& op : previousOps) {
      if (!selectedArtifacts.count(op.artifact)) promoted.push_back(op);
    }
    promoted.insert(promoted.end(), selected.begin(), selected.end());
    const nlohmann::json submittedLock = make_lock(lang, std::move(promoted), repoRoot);
    if (!write_json_file(submittedLockPath, submittedLock, err)) {
      std::cerr << "SUBMIT: cannot persist submitted lock: " << err << "\n";
      return 5;
    }

    std::cout << "[submit] Done. " << selected.size() << " file(s) promoted.\n";
    return 0;
  }
};

std::unique_ptr<Subcommand> make_submit_command() {
  return std::make_unique<SubmitCmd>();
}

} // namespace bucle::cli
