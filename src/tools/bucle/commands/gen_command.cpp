// =============================================
// File: src\tools\bucle\commands\gen_command.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// Bucle's Unified Chassis for Language Engineering

#include "gen_command.hpp"
#include "../cli/args.hpp"

#include <cxxopts.hpp>
#include <iostream>
#include <fstream>
#include <string>
#include <vector>
#include <optional>
#include <filesystem>
#include <cctype>
#include <memory>
#include <unordered_map>
#include <unordered_set>
#include <algorithm>

#include <bucle/util/json_wrapper.hpp>   // nlohmann::json wrapper
#include <bucle/util/manifest_utils.hpp>
#include <bucle/util/fs_utils.hpp>

#include <bucle/compiler/frontend/syntax/syntax_parser.hpp>
#include <bucle/compiler/frontend/syntax/terminal_catalog.hpp>
#include <bucle/compiler/frontend/syntax/catalog_to_lexerspec.hpp>
#include <bucle/compiler/frontend/syntax/lexerspec_export.hpp>
#include <bucle/compiler/frontend/syntax/lexer_directives.hpp>
#include <bucle/compiler/frontend/parser/lexer_presets.hpp>
#include <bucle/compiler/frontend/lexer/token_names.hpp>

#include <bucle/gen/emit_lexer_spec.hpp>
#include <bucle/gen/emit_ast_nodes.hpp>
#include <bucle/gen/emit_code_parser.hpp>
#include <bucle/gen/emit_parser_rules.hpp>
#include <bucle/gen/emit_sem_passes.hpp>
#include <bucle/gen/emit_lower_package.hpp>
#include <bucle/gen/emit_init_wiring.hpp>
#include <bucle/gen/emit_tools.hpp>
#include <bucle/gen/emit_fmt_package.hpp>
#include <bucle/gen/generated_output.hpp>
#include <bucle/fmt/fmt_package.hpp>
#include <bucle/fmt/fmt_validator.hpp>
#include <bucle/compiler/dyn-lower/package.hpp>
#include <bucle/compiler/dyn-lower/validator.hpp>
#include <bucle/gen/parser_ir.hpp>
#include <bucle/gen/parser_ir_dump.hpp>

#include <bucle/compiler/sem/package.hpp>
#include <bucle/compiler/sem/validator.hpp>

namespace fs = std::filesystem;

namespace bucle::cli {

using bucle::cli::fsutil::ensure_parent_dir;
using bucle::cli::fsutil::substitute_outroot;
using bucle::cli::fsutil::ensure_dir;

static int print_usage_and_exit(const cxxopts::Options& opts, int code = 0) {
  std::cout << opts.help() << "\n";
  return code;
}

static std::optional<nlohmann::json> load_manifest(const std::string& lang, std::string& err) {
  fs::path manifest = fs::path("languages") / lang / "manifest.json";
  std::ifstream in(manifest, std::ios::binary);
  if (!in) { err = "Cannot open manifest: " + manifest.string(); return std::nullopt; }
  try {
    nlohmann::json j; in >> j; return j;
  } catch (const std::exception& e) {
    err = std::string("Invalid JSON in manifest: ") + e.what();
    return std::nullopt;
  }
}

// BUCLE/HARN-13: an input link is relative to the manifest that names it, so it
// must be joined to the manifest's own directory before anything opens it. These
// were opened as bare strings, which resolved against the current directory and
// so required `bucle gen` to be run from the repository root - unannounced, and
// silent when it failed: emit_init_wiring degrades to a stub when its
// `load_json_file` returns false, so a mis-resolved lowering link produced a
// registry with no wiring in it rather than an error.
//
// Rewriting the links in the loaded manifest, once, is what keeps that from
// being a per-consumer obligation: three emitters read `lower.main` and
// `sem.main` straight out of this object, and only to load them - no manifest
// link reaches generated output, so making them absolute changes nothing a
// generated file can see.
static void normalize_manifest_links(nlohmann::json& manifest,
                                     const fs::path& manifestDir) {
  if (manifestDir.empty()) return;
  const auto absolutize = [&](nlohmann::json& slot) {
    if (!slot.is_string()) return;
    const std::string link = slot.get<std::string>();
    if (link.empty()) return;
    const fs::path p(link);
    if (p.is_absolute()) return;
    slot = (manifestDir / p).lexically_normal().string();
  };
  for (const char* section : {"grammar", "ast", "sem", "lower", "fmt"}) {
    if (!manifest.contains(section) || !manifest.at(section).is_object()) continue;
    auto& sec = manifest.at(section);
    if (sec.contains("main")) absolutize(sec.at("main"));
    if (sec.contains("includePaths") && sec.at("includePaths").is_array())
      for (auto& dir : sec.at("includePaths")) absolutize(dir);
  }
  if (manifest.contains("inputs") && manifest.at("inputs").is_object())
    for (auto& entry : manifest.at("inputs")) absolutize(entry);
}

static bool to_bool_onoff(const std::string& s, bool& out) {
  std::string v; v.reserve(s.size());
  for (char c : s) v.push_back((char)std::tolower((unsigned char)c));
  if (v=="on" || v=="1" || v=="true" ) { out = true;  return true; }
  if (v=="off"|| v=="0" || v=="false") { out = false; return true; }
  return false;
}

// ---- GEN-1 / GR-6: language ownership contract validation ----
// Schema-v1 manifests use integration.{handwrittenSources,generatedSources}.
// Schema-v2 manifests split protected ownership by kind and declare generated
// CMake inputs separately.
static bool validate_integration_contract(
    const std::string& lang,
    const nlohmann::json& manifest,
    std::string& err)
{
  std::vector<std::string> hw_paths, hw_build_paths, gen_paths;
  auto append_strings = [&](const nlohmann::json& owner, const char* key,
                            std::vector<std::string>& paths) {
    if (!owner.contains(key)) return true;
    if (!owner.at(key).is_array()) {
      err = std::string(key) + " must be an array";
      return false;
    }
    for (const auto& f : owner.at(key)) {
      if (!f.is_string() || f.get<std::string>().empty()) {
        err = std::string(key) + " entries must be non-empty strings";
        return false;
      }
      paths.push_back(f.get<std::string>());
    }
    return true;
  };

  const int schemaVersion = manifest.value("schemaVersion", 1);
  if (schemaVersion == 2) {
    if (!manifest.contains("ownership") || !manifest.at("ownership").is_object()) {
      err = "schemaVersion 2 requires an ownership object";
      return false;
    }
    const auto& ownership = manifest.at("ownership");
    if (!ownership.contains("handwritten")
        || !ownership.at("handwritten").is_object()) {
      err = "schemaVersion 2 requires ownership.handwritten";
      return false;
    }
    const auto& handwritten = ownership.at("handwritten");
    if (!append_strings(handwritten, "sources", hw_paths)
        || !append_strings(handwritten, "headers", hw_paths)
        || !append_strings(handwritten, "resources", hw_paths)
        || !append_strings(ownership, "handwrittenBuildFiles", hw_build_paths)
        || !append_strings(ownership, "generatedBuildFiles", gen_paths)) {
      return false;
    }
    const std::unordered_set<std::string> hw_set(hw_paths.begin(), hw_paths.end());
    for (const auto& path : hw_build_paths) {
      if (!hw_set.count(path)) {
        err = "ownership.handwrittenBuildFiles entry is not declared handwritten: "
            + path;
        return false;
      }
    }
    if (!manifest.contains("artifacts") || !manifest.at("artifacts").is_object()) {
      err = "schemaVersion 2 requires an artifacts object";
      return false;
    }
    if (!manifest.contains("submit") || !manifest.at("submit").is_object()
        || manifest.at("submit").value("cleanup", "")
               != "previous-index-only") {
      err = "schemaVersion 2 requires submit.cleanup = previous-index-only";
      return false;
    }
  } else if (schemaVersion == 1 && manifest.contains("integration")) {
    const auto& integ = manifest.at("integration");
    if (!integ.is_object()) {
      err = "integration must be an object";
      return false;
    }
    if (!append_strings(integ, "handwrittenSources", hw_paths)
        || !append_strings(integ, "generatedSources", gen_paths)) {
      return false;
    }
  } else if (schemaVersion != 1) {
    err = "unsupported manifest schemaVersion " + std::to_string(schemaVersion);
    return false;
  }

  std::unordered_set<std::string> gen_set(gen_paths.begin(), gen_paths.end());
  const fs::path lang_root = fs::path("languages") / lang;

  // Check 1: no path in both lists
  for (const auto& f : hw_paths) {
    if (gen_set.count(f)) {
      err = "'" + f + "' appears in both handwrittenSources and generatedSources";
      return false;
    }
  }

  // Check 2: every declared handwritten file must exist on disk
  for (const auto& f : hw_paths) {
    if (!fs::exists(lang_root / f)) {
      err = "declared handwritten file does not exist: " + (lang_root / f).string();
      return false;
    }
  }

  return true;
}

static void append_outputs(std::vector<std::string>& outputs,
                           const std::vector<std::string>& added)
{
  outputs.insert(outputs.end(), added.begin(), added.end());
}

// A manifest's `clean` once emptied a root before generating into it. That
// rewrote every file, so every file looked new to the build and was recompiled
// even when its bytes were the same. It now runs after generation and removes
// only the files this run did not report: the root ends up holding exactly
// what it held before, and an unchanged file keeps its timestamp
// (DG-INSTALL-8-B). It relies on the emitters reporting every path they
// write, which the generated_files.json inventory below already requires.
static bool sweep_unreported_outputs(const std::vector<fs::path>& roots,
                                     const std::vector<std::string>& reported,
                                     std::string& err)
{
  auto key = [](const fs::path& path) {
    std::string k = fs::absolute(path).lexically_normal().generic_string();
#ifdef _WIN32
    // An overwritten file keeps the case it was first created with, so the
    // name on disk may differ in case from the path the emitter reported.
    for (char& ch : k) ch = static_cast<char>(std::tolower(static_cast<unsigned char>(ch)));
#endif
    return k;
  };
  std::unordered_set<std::string> keep;
  for (const auto& output : reported) keep.insert(key(output));

  for (const auto& root : roots) {
    std::error_code ec;
    if (!fs::is_directory(root, ec)) continue;
    std::vector<fs::path> stale;
    std::vector<fs::path> dirs;
    for (fs::recursive_directory_iterator it(root, ec), end; !ec && it != end;
         it.increment(ec)) {
      if (it->is_directory(ec)) dirs.push_back(it->path());
      else if (!keep.count(key(it->path()))) stale.push_back(it->path());
    }
    if (ec) {
      err = "cannot scan " + root.string() + ": " + ec.message();
      return false;
    }
    for (const auto& path : stale) {
      fs::remove(path, ec);
      if (ec) {
        err = "cannot remove stale generated file " + path.string() + ": " + ec.message();
        return false;
      }
      std::cout << "Removed stale generated file: " << path.generic_string() << '\n';
    }
    // Deepest first, so a directory the sweep emptied goes too, as it did when
    // the whole root was emptied.
    std::sort(dirs.rbegin(), dirs.rend());
    for (const auto& dir : dirs) {
      if (fs::is_empty(dir, ec) && !ec) fs::remove(dir, ec);
      ec.clear();
    }
  }
  return true;
}

static bool path_is_within(const fs::path& path,
                           const fs::path& root,
                           fs::path& relative)
{
  relative = fs::relative(fs::absolute(path).lexically_normal(),
                          fs::absolute(root).lexically_normal());
  if (relative.empty() || relative == ".") return false;
  for (const auto& component : relative)
    if (component == "..") return false;
  return true;
}

static bool build_generated_output_records(
    const std::string& lang,
    const nlohmann::json& manifest,
    const std::vector<std::string>& emittedOutputs,
    std::vector<::bucle::gen::GeneratedOutputRecord>& records,
    std::string& err)
{
  if (!manifest.contains("submit") || !manifest.at("submit").is_object()
      || !manifest.at("submit").contains("artifacts")
      || !manifest.at("submit").at("artifacts").is_object()) {
    err = "manifest submit.artifacts is required for generated output indexing";
    return false;
  }

  const auto& submit = manifest.at("submit");
  auto expand_lang = [&](std::string s) {
    const std::string token = "${language}";
    for (std::size_t pos; (pos = s.find(token)) != std::string::npos;)
      s.replace(pos, token.size(), lang);
    return s;
  };
  auto string_field = [](const nlohmann::json& obj,
                         const char* key,
                         const std::string& fallback) {
    return obj.contains(key) && obj.at(key).is_string()
        ? obj.at(key).get<std::string>() : fallback;
  };

  const fs::path generatedRoot(expand_lang(string_field(
      submit, "sourceRoot", "out/generated/languages/" + lang)));
  const fs::path stableRoot(expand_lang(string_field(
      submit, "destRoot", "languages/" + lang)));

  struct Mapping {
    std::string artifact;
    fs::path sourceRoot;
    fs::path destinationRoot;
    bool bootstrapOnly = false;
  };
  std::vector<Mapping> mappings;
  for (auto it = submit.at("artifacts").begin();
       it != submit.at("artifacts").end(); ++it) {
    if (!it.value().is_object()) {
      err = "submit.artifacts." + it.key() + " must be an object";
      return false;
    }
    const auto& value = it.value();
    if ((value.contains("from") && !value.at("from").is_string())
        || (value.contains("to") && !value.at("to").is_string())
        || (value.contains("bootstrapOnly")
            && !value.at("bootstrapOnly").is_boolean())) {
      err = "submit.artifacts." + it.key() + " has invalid field types";
      return false;
    }
    const std::string from = string_field(value, "from", it.key());
    const std::string to = string_field(value, "to", it.key());
    mappings.push_back({
        it.key(),
        generatedRoot / from,
        (to.empty() || to == ".") ? stableRoot : stableRoot / to,
        value.contains("bootstrapOnly") && value.at("bootstrapOnly").is_boolean()
            && value.at("bootstrapOnly").get<bool>(),
    });
  }
  if (emittedOutputs.empty()) {
    err = "generation completed without reported outputs";
    return false;
  }

  std::unordered_set<std::string> seenSources;
  std::unordered_set<std::string> seenDestinations;
  for (const auto& output : emittedOutputs) {
    const fs::path outputPath = fs::path(output).lexically_normal();
    if (!fs::exists(outputPath) || !fs::is_regular_file(outputPath)) {
      err = "emitter reported missing output: " + outputPath.string();
      return false;
    }

    const Mapping* best = nullptr;
    fs::path bestRelative;
    for (const auto& mapping : mappings) {
      fs::path relative;
      if (!path_is_within(outputPath, mapping.sourceRoot, relative)) continue;
      if (!best || mapping.sourceRoot.generic_string().size()
                       > best->sourceRoot.generic_string().size()) {
        best = &mapping;
        bestRelative = std::move(relative);
      }
    }
    if (!best) {
      err = "emitted output has no submit.artifacts mapping: " + outputPath.string();
      return false;
    }
    if (best->bootstrapOnly) continue;

    ::bucle::gen::GeneratedOutputRecord record;
    record.artifact = best->artifact;
    record.source = outputPath.generic_string();
    record.destination = (best->destinationRoot / bestRelative).generic_string();
    if (!seenSources.insert(record.source).second) {
      err = "duplicate emitted output path: " + record.source;
      return false;
    }
    if (!seenDestinations.insert(record.destination).second) {
      err = "duplicate generated destination path: " + record.destination;
      return false;
    }
    records.push_back(std::move(record));
  }

  std::sort(records.begin(), records.end(),
            [](const auto& lhs, const auto& rhs) {
              if (lhs.artifact != rhs.artifact) return lhs.artifact < rhs.artifact;
              if (lhs.destination != rhs.destination)
                return lhs.destination < rhs.destination;
              return lhs.source < rhs.source;
            });
  return true;
}

class GenCmd final : public Subcommand {
public:
  const char* name() const override { return "gen"; }
  const char* help() const override { return "Generate lexer/parser/ast code for a language (driven by manifest.json)"; }

  int run(const std::vector<std::string>& args) override {
    // Back-compat: optional subcommand ["lexer"|"parser"]
    std::string sub;
    std::vector<std::string> rest = args;
    if (!rest.empty() && (rest[0] == "lexer" || rest[0] == "parser" || rest[0] == "ast" || rest[0] == "sem" || rest[0] == "lower" || rest[0] == "init" || rest[0] == "tools" || rest[0] == "fmt")) {
      sub = rest[0];
      rest.erase(rest.begin());
    }

    cxxopts::Options opts("bucle gen", "Generate artifacts from language manifest");
    opts.add_options()
      ("language", "Language name (under languages/<lang>)", cxxopts::value<std::string>())
      ("ast",      "Override manifest: ON|OFF",              cxxopts::value<std::string>()->default_value(""))
      ("sem",      "Override manifest: ON|OFF",              cxxopts::value<std::string>()->default_value(""))
      ("lower",    "Override manifest: ON|OFF",              cxxopts::value<std::string>()->default_value(""))
      ("lexer",    "Override manifest: ON|OFF",              cxxopts::value<std::string>()->default_value(""))
      ("parser",   "Override manifest: ON|OFF",              cxxopts::value<std::string>()->default_value(""))
      ("init",     "Override manifest: ON|OFF",              cxxopts::value<std::string>()->default_value(""))
      ("tools",    "Override manifest: ON|OFF",              cxxopts::value<std::string>()->default_value(""))
      ("fmt",      "Override manifest: ON|OFF",              cxxopts::value<std::string>()->default_value(""))
      ("L,languages-dir", "Root directory containing language folders", cxxopts::value<std::string>())
      // Optional diagnostics identical to old parser generator (manifest holds defaults)
      ("print",            "Print compiled syntax rules",               cxxopts::value<bool>()->default_value("false"))
      ("printcode",        "Print inline assembler snippets",           cxxopts::value<bool>()->default_value("false"))
      ("dump-ir",          "Dump IR to stdout (before codegen)",        cxxopts::value<bool>()->default_value("false"))
      ("dump-only",        "Dump IR and exit (skip code emission)",     cxxopts::value<bool>()->default_value("false"))
      ("verbosity",        "Verbosity (0-2)",                           cxxopts::value<int>()->default_value("0"))
      ("h,help", "Show help");

    auto ap = make_argv("bucle gen", rest);

    cxxopts::ParseResult res;
    try {
      res = opts.parse(ap.argc, ap.argv.data());
    } catch (const std::exception& e) {
      std::cerr << "Error parsing options: " << e.what() << "\n";
      return print_usage_and_exit(opts, 2);
    }
    if (res.count("help")) return print_usage_and_exit(opts, 0);

    // Resolve language
    std::string lang;
    if (res.count("language")) lang = res["language"].as<std::string>();
#if defined(CXXOPTS__VERSION_MAJOR) && CXXOPTS__VERSION_MAJOR >= 3
    auto unmatched = res.unmatched();
    if (lang.empty() && !unmatched.empty()) lang = unmatched.front(); // allow positional
#endif
    if (lang.empty()) {
      std::cerr << "Missing required option: --language <name>\n";
      return print_usage_and_exit(opts, 1);
    }

    // Load manifest
    std::optional<std::filesystem::path> langRootOpt;
    if (res.count("languages-dir")) langRootOpt = res["languages-dir"].as<std::string>();

    std::string merr;
    auto j = bucle::cli::paths::load_manifest_resolved(lang /* or languageArg */,
                                                        langRootOpt, merr);
    if (!j) { std::cerr << merr << "\n"; return 2; }

    // BUCLE/HARN-13: resolve every input link against the manifest's own
    // directory before any emitter or loader below sees this object.
    if (auto mp = bucle::cli::paths::resolve_manifest_path(lang, langRootOpt))
      normalize_manifest_links(*j, mp->parent_path());

    // Read manifest pieces (with defaults)
    const auto& M = *j;

    // Validate integration ownership contract (GEN-1)
    {
      std::string verr;
      if (!validate_integration_contract(lang, M, verr)) {
        std::cerr << "GEN: integration contract error [" << lang << "]: " << verr << "\n";
        return 2;
      }
    }

    auto J = [&](const char* key) -> const nlohmann::json& {
      static nlohmann::json empty;
      if (!M.contains(key)) return empty; return M.at(key);
    };
    auto JG = [&](const nlohmann::json& obj, const char* key) -> const nlohmann::json& {
      static nlohmann::json empty;
      if (!obj.contains(key)) return empty; return obj.at(key);
    };
    auto S = [](const nlohmann::json& v, const char* def="")->std::string {
      return v.is_string() ? v.get<std::string>() : std::string(def);
    };
    auto B = [](const nlohmann::json& v, bool def=false)->bool {
      return v.is_boolean() ? v.get<bool>() : def;
    };
    auto I = [](const nlohmann::json& v, int def=0)->int {
      return v.is_number_integer() ? v.get<int>() : def;
    };
    auto STRVEC = [](const nlohmann::json& v)->std::vector<std::string> {
      std::vector<std::string> r;
      if (v.is_array()) for (auto& e : v) if (e.is_string()) r.push_back(e.get<std::string>());
      return r;
    };

    const auto& Jgrammar   = J("grammar");
    const auto& Jast       = J("ast");
    const auto& Jgen       = J("generator");
    //const auto& Jacronym   = J("acronym");
    const auto& Jenabled   = JG(Jgen, "enabled");
    const auto& Jlexer     = JG(Jgen, "lexer");
    const auto& Jparser    = JG(Jgen, "parser");
    const auto& Jdump      = JG(Jparser, "dump");
    const auto& Jscaffold  = JG(Jparser, "scaffold");
    const auto& Jrules     = JG(Jparser, "rules");

    const std::string grammarFile = S(JG(Jgrammar, "main"));
    const auto includePaths = STRVEC(JG(Jgrammar, "includePaths"));

    const std::string outRoot = S(JG(Jgen, "outRoot"), ("out/generated/languages/" + lang).c_str());

    // Enabled flags (manifest defaults)
    bool wantAst    = B(JG(Jast, "enabled"), false);
    bool wantSem    = B(JG(J("sem"), "enabled"), false);
    bool wantLower  = B(JG(J("lower"), "enabled"), false);
    bool wantLexer  = B(JG(Jenabled, "lexer"), true);
    bool wantParser = B(JG(Jenabled, "parser"), true);
    bool wantInit   = B(JG(J("init"),   "enabled"), false);
    bool wantTools  = B(JG(J("tools"),  "enabled"), false);
    bool wantFmt    = B(JG(J("fmt"),    "enabled"), false);

    // Subcommand defaults (if used)
    if (sub == "ast")    { wantAst = true;    wantSem = false; wantLower = false; wantLexer = false; wantParser = false; wantInit = false; }
    if (sub == "sem")    { wantSem = true;    wantAst = false; wantLower = false; wantLexer = false; wantParser = false; wantInit = false; }
    if (sub == "lower")  { wantLower = true;  wantAst = false; wantSem = false;   wantLexer = false; wantParser = false; wantInit = false; }
    if (sub == "init")   { wantInit = true;   wantAst = false; wantSem = false;   wantLower = false; wantLexer = false; wantParser = false; wantTools = false; wantFmt = false; }
    if (sub == "tools")  { wantTools = true;  wantAst = false; wantSem = false;   wantLower = false; wantLexer = false; wantParser = false; wantInit = false;  wantFmt = false; }
    if (sub == "fmt")    { wantFmt = true;    wantAst = false; wantSem = false;   wantLower = false; wantLexer = false; wantParser = false; wantInit = false;  wantTools = false; }
    if (sub == "lexer")  { wantLexer = true;  wantParser = false; }
    if (sub == "parser") { wantLexer = false; wantParser = true;  }

    // CLI overrides (if present)
    const std::string ovAst   = res["ast"].as<std::string>();
    const std::string ovSem   = res["sem"].as<std::string>();
    const std::string ovLower = res["lower"].as<std::string>();
    const std::string ovLex   = res["lexer"].as<std::string>();
    const std::string ovPar   = res["parser"].as<std::string>();
    const std::string ovInit  = res["init"].as<std::string>();
    const std::string ovTools = res["tools"].as<std::string>();
    const std::string ovFmt   = res["fmt"].as<std::string>();
    if (!ovAst.empty())   { bool v; if (!to_bool_onoff(ovAst,   v)) { std::cerr << "--ast expects ON|OFF\n";   return 2; } wantAst=v; }
    if (!ovSem.empty())   { bool v; if (!to_bool_onoff(ovSem,   v)) { std::cerr << "--sem expects ON|OFF\n";   return 2; } wantSem=v; }
    if (!ovLower.empty()) { bool v; if (!to_bool_onoff(ovLower, v)) { std::cerr << "--lower expects ON|OFF\n"; return 2; } wantLower=v; }
    if (!ovLex.empty())   { bool v; if (!to_bool_onoff(ovLex,   v)) { std::cerr << "--lexer expects ON|OFF\n"; return 2; } wantLexer=v; }
    if (!ovPar.empty())   { bool v; if (!to_bool_onoff(ovPar,   v)) { std::cerr << "--parser expects ON|OFF\n";return 2; } wantParser=v; }
    if (!ovInit.empty())  { bool v; if (!to_bool_onoff(ovInit,  v)) { std::cerr << "--init expects ON|OFF\n";   return 2; } wantInit=v; }
    if (!ovTools.empty()) { bool v; if (!to_bool_onoff(ovTools, v)) { std::cerr << "--tools expects ON|OFF\n"; return 2; } wantTools=v; }
    if (!ovFmt.empty())   { bool v; if (!to_bool_onoff(ovFmt,   v)) { std::cerr << "--fmt expects ON|OFF\n";   return 2; } wantFmt=v; }

    const bool print_rules = res["print"].as<bool>();
    const bool print_code  = res["printcode"].as<bool>();
    const bool dumpIR_cli  = res["dump-ir"].as<bool>();
    const bool dumpOnly    = res["dump-only"].as<bool>();
    const int  verbosity   = res["verbosity"].as<int>();

    const bool dumpIR_manifest = B(JG(Jdump, "ir"), false);
    const bool dumpOnlyManifest = B(JG(Jdump, "only"), false);
    const bool needSyntax = wantLexer || wantParser || print_rules || dumpIR_cli || dumpOnly || dumpIR_manifest || dumpOnlyManifest;

    std::unique_ptr<bucle::syntax::TerminalCatalog> catalog;
    bucle::syntax::SyntaxParser parser;
    const bucle::syntax::PRule* startRule = nullptr;
    if (needSyntax) {
      if (grammarFile.empty()) {
        std::cerr << "manifest.json: grammar.main is required for lexer/parser generation.\n";
        return 2;
      }

      catalog = std::make_unique<bucle::syntax::TerminalCatalog>();
      catalog->setTokenNamePrefix(S(JG(Jparser, "token_prefix"), "TOK_"));

      parser.setTerminalCatalog(catalog.get());
      for (const auto& dir : includePaths) parser.addIncludePath(dir);
      parser.setVerbosity(verbosity);
      parser.setPrintCode(print_code);

      if (!parser.parseSyntaxFile(grammarFile)) {
        std::cerr << "Failed to parse grammar '" << grammarFile << "': " << parser.getError() << "\n";
        return 1;
      }
      if (print_rules) parser.printSyntax();

      startRule = &parser.getStartRule();
      if (!(*startRule)) {
        std::cerr << "Internal: start rule is null.\n";
        return 1;
      }
    }

    // ----------------- Optional IR dump knobs -----------------
    const bool dumpIR = dumpIR_cli || dumpIR_manifest;
    const bool dumpBySource = B(JG(Jdump, "by_source"), true);
    const bool dumpShowCode = B(JG(Jdump, "show_code"), false);
    const int  dumpMaxLen = I(JG(Jdump, "snippet_max"), 80);
    const bool dumpJustIR = dumpOnly || dumpOnlyManifest;
    std::vector<std::string> emittedOutputs;
    std::vector<fs::path> sweepRoots;  // roots whose manifest asks for `clean`

    bucle::cppgen::parserir::IRProgram irProg;
    if (needSyntax && (dumpIR || dumpJustIR || wantParser)) {
      irProg = bucle::cppgen::parserir::build_ir_program((*startRule).get());
    }
    if (needSyntax && (dumpIR || dumpJustIR)) {
      bucle::cppgen::parserir::DumpOptions dopt;
      dopt.groupBySource = dumpBySource;
      dopt.showCode      = dumpShowCode;
      dopt.codeSnippetMax= dumpMaxLen > 0 ? static_cast<std::size_t>(dumpMaxLen) : 80;
      bucle::cppgen::parserir::dump_program(irProg, std::cout, dopt);
      std::cout.flush();
      if (dumpJustIR) return 0;
    }

    // ----------------- AST GENERATION (if enabled / selected) -----------------
    if (wantAst) {
      const std::string astMain = S(JG(Jast, "main"));
      if (astMain.empty()) {
        std::cerr << "manifest.json: ast.main is required when AST generation is enabled.\n";
        return 2;
      }

      std::ifstream astIn(astMain, std::ios::binary);
      if (!astIn) {
        std::cerr << "Cannot open AST spec: " << astMain << "\n";
        return 2;
      }

      nlohmann::json astSpec;
      try {
        astIn >> astSpec;
      } catch (const std::exception& e) {
        std::cerr << "Invalid JSON in AST spec '" << astMain << "': " << e.what() << "\n";
        return 2;
      }

      bucle::cppgen::astgen::ASTEmitOptions astOpt;
      astOpt.outRoot = S(JG(Jast, "outRoot"), ("out/generated/languages/" + lang + "/ast").c_str());
      astOpt.acronym = S(J("acronym"), "BUCLE's Unified Chassis for Language Engineering");

      bucle::cppgen::astgen::ASTEmitResult astResult;
      std::string astErr;
      if (!bucle::cppgen::astgen::emit_ast_from_json(astSpec, astOpt, &astResult, &astErr)) {
        std::cerr << "ast codegen error: " << astErr << "\n";
        return 3;
      }

      std::cout << "Generated AST artifacts:\n";
      for (const auto& out : astResult.outputs) {
        std::cout << "  " << out << "\n";
      }
      append_outputs(emittedOutputs, astResult.outputs);
    }

    // ----------------- SEM GENERATION (if enabled / selected) -----------------
    if (wantSem) {
      const auto& Jsem = J("sem");
      const std::string semMain = S(JG(Jsem, "main"));
      if (semMain.empty()) {
        std::cerr << "manifest.json: sem.main is required when SEM generation is enabled.\n";
        return 2;
      }

      ::bucle::sem::SemanticPackage package;
      std::string semErr;
      if (!::bucle::sem::loadSemanticPackageFromFile(semMain, package, &semErr)) {
        std::cerr << "sem package load error: " << semErr << "\n";
        return 3;
      }
      if (!::bucle::sem::validateSemanticPackage(package, &semErr)) {
        std::cerr << "sem package validation error: " << semErr << "\n";
        return 3;
      }

      bucle::cppgen::semgen::SemEmitOptions semOpt;
      semOpt.outRoot = S(JG(Jsem, "outRoot"), ("out/generated/languages/" + lang + "/sem").c_str());
      semOpt.acronym = S(J("acronym"), "BUCLE's Unified Chassis for Language Engineering");

      bucle::cppgen::semgen::SemEmitResult semResult;
      if (!bucle::cppgen::semgen::emit_sem_from_package(package, semOpt, &semResult, &semErr)) {
        std::cerr << "sem codegen error: " << semErr << "\n";
        return 3;
      }

      std::cout << "Generated SEM artifacts:\n";
      for (const auto& out : semResult.outputs) {
        std::cout << "  " << out << "\n";
      }
      append_outputs(emittedOutputs, semResult.outputs);
    }

    // ----------------- LOWER GENERATION (if enabled / selected) -----------------
    if (wantLower) {
      const auto& Jlower = J("lower");
      const std::string lowerMain = S(JG(Jlower, "main"));
      if (lowerMain.empty()) {
        std::cerr << "manifest.json: lower.main is required when lowering generation is enabled.\n";
        return 2;
      }

      ::bucle::lower::LoweringPackage package;
      std::string lowerErr;
      if (!::bucle::lower::loadLoweringPackageFromFile(lowerMain, package, &lowerErr)) {
        std::cerr << "lower package load error: " << lowerErr << "\n";
        return 3;
      }
      if (!::bucle::lower::validateLoweringPackage(package, &lowerErr)) {
        std::cerr << "lower package validation error: " << lowerErr << "\n";
        return 3;
      }

      bucle::cppgen::lowergen::LowerEmitOptions lowerOpt;
      lowerOpt.outRoot = S(JG(Jlower, "outRoot"),
                           ("out/generated/languages/" + lang + "/lowering").c_str());
      lowerOpt.acronym = S(J("acronym"), "BUCLE's Unified Chassis for Language Engineering");

      bucle::cppgen::lowergen::LowerEmitResult lowerResult;
      if (!bucle::cppgen::lowergen::emit_lower_from_package(package, lowerOpt, &lowerResult, &lowerErr)) {
        std::cerr << "lower codegen error: " << lowerErr << "\n";
        return 3;
      }

      std::cout << "Generated LOWER artifacts:\n";
      for (const auto& out : lowerResult.outputs) {
        std::cout << "  " << out << "\n";
      }
      append_outputs(emittedOutputs, lowerResult.outputs);
    }

    // ----------------- INIT GENERATION (if enabled / selected) -----------------
    if (wantInit) {
      const auto& Jinit = J("init");
      if (!Jinit.is_object()) {
        std::cerr << "manifest.json: 'init' section required for init generation.\n";
        return 2;
      }

      bucle::cppgen::initgen::InitEmitOptions initOpt;
      initOpt.outRoot   = S(JG(Jinit, "outRoot"),
                             ("out/generated/languages/" + lang + "/init").c_str());
      initOpt.acronym   = S(J("acronym"), "BUCLE's Unified Chassis for Language Engineering");
      initOpt.language  = lang;
      initOpt.manifest  = M;
      initOpt.passAliases = JG(Jinit, "passAliases");
      initOpt.defaultPlan = STRVEC(JG(Jinit, "defaultPassPlan"));
      initOpt.lexerFunc   = S(JG(Jlexer, "func"), ("make" + lang + "LexerSpec").c_str());
      initOpt.lexerNs     = S(JG(Jlexer, "ns"),   ("bucle::langs::" + lang + "::lexer").c_str());
      initOpt.parserClass = S(JG(Jparser, "class"), (lang + "Parser").c_str());
      initOpt.parserNs    = S(JG(Jparser, "ns"),    ("bucle::langs::" + lang + "::parser").c_str());

      const auto& Jscaffoldsec = J("scaffold");
      initOpt.scaffoldEnabled     = B(JG(Jscaffoldsec, "enabled"), false);
      initOpt.lowerContextComment = S(JG(Jscaffoldsec, "lowerContextComment"),
                                      "Add language-specific runtime shim handles here.");

      bucle::cppgen::initgen::InitEmitResult initResult;
      std::string initErr;
      if (!bucle::cppgen::initgen::emit_init_wiring(initOpt, &initResult, &initErr)) {
        std::cerr << "init codegen error: " << initErr << "\n";
        return 3;
      }
      std::cout << "Generated INIT artifacts:\n";
      for (const auto& out : initResult.outputs)
        std::cout << "  " << out << "\n";
      append_outputs(emittedOutputs, initResult.outputs);
    }

    // ----------------- TOOLS GENERATION (if enabled / selected) -----------------
    if (wantTools) {
      const auto& Jtools = J("tools");
      if (!Jtools.is_object()) {
        std::cerr << "manifest.json: 'tools' section required for tools generation.\n";
        return 2;
      }

      bucle::cppgen::toolsgen::ToolsEmitOptions toolsOpt;
      toolsOpt.outRoot    = S(JG(Jtools, "outRoot"),
                              ("out/generated/languages/" + lang + "/tools").c_str());
      toolsOpt.language   = lang;
      toolsOpt.acronym    = S(J("acronym"), "BUCLE's Unified Chassis for Language Engineering");
      toolsOpt.binaryName = S(JG(Jtools, "binaryName"), lang.c_str());
      toolsOpt.enableFmt  = B(JG(J("fmt"), "enabled"), false);
      toolsOpt.enableExplain = B(JG(Jtools, "explain"), false);

      bucle::cppgen::toolsgen::ToolsEmitResult toolsResult;
      std::string toolsErr;
      if (!bucle::cppgen::toolsgen::emit_tools(toolsOpt, &toolsResult, &toolsErr)) {
        std::cerr << "tools codegen error: " << toolsErr << "\n";
        return 3;
      }
      std::cout << "Generated TOOLS artifacts:\n";
      for (const auto& out : toolsResult.outputs)
        std::cout << "  " << out << "\n";
      append_outputs(emittedOutputs, toolsResult.outputs);
      if (toolsResult.outputs.empty())
        std::cout << "  (none — templates not yet wired)\n";
    }

    // ----------------- FMT GENERATION (if enabled / selected) -----------------
    if (wantFmt) {
      const auto& Jfmt = J("fmt");
      if (!Jfmt.is_object()) {
        std::cerr << "manifest.json: 'fmt' section required for formatter generation.\n";
        return 2;
      }
      const std::string fmtMain = S(JG(Jfmt, "main"));
      if (fmtMain.empty()) {
        std::cerr << "manifest.json: fmt.main is required when fmt generation is enabled.\n";
        return 2;
      }

      ::bucle::fmt::FmtPackage fmtPackage;
      std::string fmtErr;
      if (!::bucle::fmt::loadFmtPackageFromFile(fmtMain, fmtPackage, &fmtErr)) {
        std::cerr << "fmt package load error: " << fmtErr << "\n";
        return 3;
      }

      // Apply manifest fmt.defaults into the package (overrides fmt.json defaults).
      const auto& Jdefaults = JG(Jfmt, "defaults");
      if (Jdefaults.is_object()) {
        if (Jdefaults.contains("indentWidth")   && Jdefaults.at("indentWidth").is_number_integer())
          fmtPackage.defaults.indent_width = Jdefaults.at("indentWidth").get<int>();
        if (Jdefaults.contains("useTabs")       && Jdefaults.at("useTabs").is_boolean())
          fmtPackage.defaults.use_tabs = Jdefaults.at("useTabs").get<bool>();
        if (Jdefaults.contains("maxLineWidth")  && Jdefaults.at("maxLineWidth").is_number_integer())
          fmtPackage.defaults.max_line_width = Jdefaults.at("maxLineWidth").get<int>();
        if (Jdefaults.contains("trailingNewline") && Jdefaults.at("trailingNewline").is_boolean())
          fmtPackage.defaults.trailing_newline = Jdefaults.at("trailingNewline").get<bool>();
        if (Jdefaults.contains("keywordCase")   && Jdefaults.at("keywordCase").is_string()) {
          const std::string kc = Jdefaults.at("keywordCase").get<std::string>();
          if      (kc == "lower")    fmtPackage.defaults.keyword_case = ::bucle::fmt::KeywordCase::Lower;
          else if (kc == "upper")    fmtPackage.defaults.keyword_case = ::bucle::fmt::KeywordCase::Upper;
          else if (kc == "preserve") fmtPackage.defaults.keyword_case = ::bucle::fmt::KeywordCase::Preserve;
        }
      }

      // Fill in namespace and outRoot from manifest if not set in fmt.json.
      if (fmtPackage.cppNamespace.empty())
        fmtPackage.cppNamespace = "bucle::langs::" + lang + "::fmt";
      if (fmtPackage.generatedOutRoot.empty())
        fmtPackage.generatedOutRoot = S(JG(Jfmt, "outRoot"),
                                        ("out/generated/languages/" + lang + "/fmt").c_str());

      if (!::bucle::fmt::validateFmtPackage(fmtPackage, &fmtErr)) {
        std::cerr << "fmt package validation error: " << fmtErr << "\n";
        return 3;
      }

      // BUCLE/FMT-8: an AST node without a print hook prints nothing, so every
      // node the language's AST spec declares must have one.
      const std::string fmtAstMain = S(JG(Jast, "main"));
      if (fmtAstMain.empty()) {
        std::cerr << "manifest.json: ast.main is required to check formatter coverage.\n";
        return 2;
      }
      std::ifstream fmtAstIn(fmtAstMain, std::ios::binary);
      if (!fmtAstIn) {
        std::cerr << "Cannot open AST spec: " << fmtAstMain << "\n";
        return 2;
      }
      std::vector<std::string> fmtAstNodes;
      try {
        nlohmann::json fmtAstSpec;
        fmtAstIn >> fmtAstSpec;
        for (const auto& batch : fmtAstSpec.at("batches"))
          for (const auto& node : batch.at("nodes"))
            fmtAstNodes.push_back(node.at("name").get<std::string>());
      } catch (const std::exception& e) {
        std::cerr << "Invalid AST spec '" << fmtAstMain << "': " << e.what() << "\n";
        return 2;
      }
      if (!::bucle::fmt::validateFmtCoverage(fmtPackage, fmtAstNodes, &fmtErr)) {
        std::cerr << "fmt package validation error: " << fmtErr << "\n";
        return 3;
      }

      ::bucle::cppgen::fmtgen::FmtEmitOptions fmtOpt;
      fmtOpt.outRoot = fmtPackage.generatedOutRoot;
      fmtOpt.acronym = S(J("acronym"), "BUCLE's Unified Chassis for Language Engineering");

      ::bucle::cppgen::fmtgen::FmtEmitResult fmtResult;
      if (!::bucle::cppgen::fmtgen::emit_fmt_from_package(fmtPackage, fmtOpt, &fmtResult, &fmtErr)) {
        std::cerr << "fmt codegen error: " << fmtErr << "\n";
        return 3;
      }

      std::cout << "Generated FMT artifacts:\n";
      for (const auto& out : fmtResult.outputs)
        std::cout << "  " << out << "\n";
      append_outputs(emittedOutputs, fmtResult.outputs);
    }

    // ----------------- LEXER GENERATION (if enabled) -----------------
    if (wantLexer) {
      // Optional cleanup of the whole lexer outRoot (opt-in)
      const bool cleanLexer = B(JG(Jlexer, "clean"), false) || B(JG(Jgen, "clean"), false);
      if (cleanLexer) {
        sweepRoots.push_back(fs::path(outRoot) / "lexer");
      }else{
        std::cout << "Skipping lexer cleanup (disabled).\n";
      }

      bucle::cppgen::lexspec::GenOptions opt;
      opt.acronym                  = S(J("acronym"), "Bucle's Unified Chassis for Language Engineering");
      opt.ns                       = S(JG(Jlexer, "ns"), "bucle::langs::X::lexer");
      opt.func_name                = S(JG(Jlexer, "func"), "makeCodeLexerSpec");
      opt.header_guard             = S(JG(Jlexer, "header_guard"), "BUCHAR_LANG_LEXER_HPP");
      opt.enum_prefix              = S(JG(Jlexer, "enum_prefix"), "TK_");
      opt.ids_base                 = I(JG(Jlexer, "ids_base"), 1000);
      opt.emit_banner              = B(JG(Jlexer, "emit_banner"), true);
      opt.fail_on_warnings         = false; // keep simple here; validation prints below

      // Re-validate catalog for lexer (use the lexer enum prefix)
      bucle::syntax::TerminalCatalog lexCatalog = *catalog;
      lexCatalog.setTokenNamePrefix(opt.enum_prefix);

      const auto& Jout = JG(Jlexer, "out");
      std::string out_cpp = substitute_outroot(S(JG(Jout, "cpp"), "${outRoot}/lexer/src/lexspec.cpp"), outRoot);
      std::string out_hpp = substitute_outroot(S(JG(Jout, "hpp"), ("${outRoot}/lexer/include/buchar/langs/"+lang+"/lexer/tokens.hpp").c_str()), outRoot);
      std::string out_ini = substitute_outroot(S(JG(Jout, "ini"), ""), outRoot);

      // -------- Read lexer.spec (flags, includePaths, delimiters) -----
      // The grammar's own `#lexer` lines win over the manifest, exactly as the
      // dynamic readers apply them, so both lexers see one specification
      // (CLI/BUCLE-LAB-1, DG-BUCLE-LAB-1-A).
      nlohmann::json Jspec = JG(Jlexer, "spec");
      {
        std::string derr;
        if (!bucle::syntax::apply_lexer_directives(Jspec, parser.lexerDirectives(), &derr)) {
          std::cerr << derr << "\n";
          return 1;
        }
      }
      // The one reading of the specification, the dynamic readers' own: an
      // absent key keeps the engine's default, an unknown delimiter token is
      // refused (BUCLE/LEXER-1).
      bucle::parser::CodeParser::SpecPresets presets;
      {
        std::string perr;
        if (!bucle::parser::lexer_presets_from_spec(Jspec, presets, &perr)) {
          std::cerr << perr << "\n";
          return 1;
        }
      }
      // The specification's case rule is the one every mode lexes with; the
      // top-level key the generator once fell back to may only restate it.
      if (const auto& top = JG(Jlexer, "identifiersCaseSensitive");
          top.is_boolean() && top.get<bool>() != presets.identifiersCaseSensitive) {
        std::cerr << "generator.lexer.identifiersCaseSensitive is "
                  << (top.get<bool>() ? "true" : "false")
                  << ", but the lexer specification makes identifiers case-"
                  << (presets.identifiersCaseSensitive ? "sensitive" : "insensitive")
                  << "; state it once, in generator.lexer.spec\n";
        return 1;
      }
      opt.identifiersCaseSensitive      = presets.identifiersCaseSensitive;
      opt.spec_skipCommentsToWhitespace = presets.skipCommentsToWhitespace;
      opt.spec_handleDirectives         = presets.handleDirectives;
      opt.spec_emitNewline              = presets.emitNewline;
      opt.spec_includePaths             = presets.includePaths;
      for (const auto& d : presets.delimiters) {
        bucle::cppgen::lexspec::GenOptions::DelimiterEmit de;
        // A builtin token keeps its name in the generated source.
        const std::string_view token = bucle::lex::builtin_token_name(d.id);
        de.id_expr       = token.empty() ? std::to_string(d.id) : std::string(token);
        de.name          = d.name;
        de.open          = d.open;
        de.close         = d.close;
        de.isComment     = d.isComment;
        de.allowNesting  = d.allowNesting;
        de.includeDelims = d.includeDelims;
        de.allowEscapes  = d.allowEscapes;
        de.singleLine    = d.singleLine;
        opt.spec_delimiters.push_back(std::move(de));
      }

      std::string e1, e2, e3;
      if (!ensure_parent_dir(out_cpp, &e1)) { std::cerr << e1 << "\n"; return 3; }
      if (!out_hpp.empty() && !ensure_parent_dir(out_hpp, &e2)) { std::cerr << e2 << "\n"; return 3; }
      if (!out_ini.empty() && !ensure_parent_dir(out_ini, &e3)) { std::cerr << e3 << "\n"; return 3; }

      std::string genErr;
      bucle::cppgen::lexspec::LexspecEmitResult lexResult;
      if (!bucle::cppgen::lexspec::emit_lexer_spec_cpp(
              lexCatalog, opt, out_cpp, out_hpp, &lexResult, &genErr)) {
        std::cerr << "lexer codegen error: " << genErr << "\n"; return 3;
      }
      if (!out_ini.empty()) {
        std::string perr;
        if (!bucle::syntax::exportLexerSpecIni(lexCatalog, out_ini, opt.ids_base, opt.identifiersCaseSensitive, &perr)) {
          std::cerr << "Failed to write INI '" << out_ini << "': " << perr << "\n";
          return 3;
        }
      }
      std::cout << "Generated lexer:\n  " << out_cpp << (out_hpp.empty() ? "" : ("\n  " + out_hpp)) << (out_ini.empty() ? "" : ("\n  " + out_ini)) << "\n";
      append_outputs(emittedOutputs, lexResult.outputs);
      if (!out_ini.empty()) emittedOutputs.push_back(out_ini);
    }

    // ----------------- PARSER GENERATION (if enabled) -----------------
    if (wantParser) {
      const std::string ns             = S(JG(Jparser, "ns"), "bucle::generated");
      const std::string cls            = S(JG(Jparser, "class"), "");
      const std::string tokenPrefix    = S(JG(Jparser, "token_prefix"), "TOK_");
      const bool deterministic         = B(JG(Jparser, "deterministic"), true);

      // Optional cleanup of the whole parser outRoot (opt-in)
      const bool cleanParser = B(JG(Jparser, "clean"), false) || B(JG(Jgen, "clean"), false);
      if (cleanParser) {
        sweepRoots.push_back(fs::path(outRoot) / "parser");
      }else{
        std::cout << "Skipping parser cleanup (disabled).\n";
      }

      // Derive class name if empty from grammar stem
      const std::string stem = fs::path(grammarFile).stem().string();
      auto to_pascal = [](const std::string& s)->std::string {
        std::string out; out.reserve(s.size()+8); bool up=true;
        for (unsigned char c : s) { if (!std::isalnum(c)) { up=true; continue; } out.push_back(up ? (char)std::toupper(c) : (char)std::tolower(c)); up=false; }
        if (out.empty()) return "Grammar"; return out + "Parser";
      };
      const std::string className = cls.empty() ? to_pascal(stem) : cls;
      const std::string acronym = S(J("acronym"), "Bucle's Unified Chassis for Language Engineering");

      // Scaffold outputs
      std::string out_parser_hpp = substitute_outroot(
        S(JG(Jscaffold,"out_hpp"), "${outRoot}/parser/include/buchar/langs/<lang>/parser/GeneratedParser.hpp"), outRoot);
      std::string out_parser_cpp = substitute_outroot(
        S(JG(Jscaffold,"out_cpp"), "${outRoot}/parser/src/GeneratedParser.cpp"), outRoot);
      std::string out_tokens_hpp = substitute_outroot(
        S(JG(Jscaffold,"out_tokens_hpp"), "${outRoot}/lexer/include/buchar/langs/<lang>/lexer/tokens.hpp"), outRoot);

      // Replace <lang> placeholder with actual language name if present
      auto replace_lang = [&](std::string& s) {
        const std::string key = "<lang>";
        std::size_t pos = 0;
        while ((pos = s.find(key, pos)) != std::string::npos) {
          s.replace(pos, key.size(), lang);
          pos += lang.size();
        }
      };
      replace_lang(out_parser_hpp);
      replace_lang(out_parser_cpp);
      replace_lang(out_tokens_hpp);

      // Ensure scaffold dirs
      std::string e;
      if (!ensure_parent_dir(out_parser_hpp, &e)) { std::cerr << e << "\n"; return 3; }
      if (!ensure_parent_dir(out_parser_cpp, &e)) { std::cerr << e << "\n"; return 3; }
      if (!out_tokens_hpp.empty() && !ensure_parent_dir(out_tokens_hpp, &e)) { std::cerr << e << "\n"; return 3; }

      try {
        bucle::cppgen::CodeParserGenOptions opt;
        opt.acronym            = acronym;
        opt.grammarName        = stem;
        opt.className          = className;
        opt.targetNamespace    = ns;
        opt.tokensHeaderPath   = out_tokens_hpp;
        opt.parserHeaderPath   = out_parser_hpp;
        opt.parserSourcePath   = out_parser_cpp;
        opt.tokenNamePrefix    = tokenPrefix;
        opt.deterministicOrder = deterministic;
        bucle::cppgen::CodeParserEmitResult parserScaffoldResult;
        bucle::cppgen::emit_code_parser_scaffold(
            *startRule, *catalog, opt, &parserScaffoldResult);
        append_outputs(emittedOutputs, parserScaffoldResult.outputs);
      } catch (const std::exception& ex) {
        std::cerr << "parser scaffold generation failed: " << ex.what() << "\n";
        return 3;
      }

      // Rule emission
      bucle::cppgen::parsergen::ParserRuleGenOptions popt;
      popt.acronym            = acronym;
      popt.out_dir            = substitute_outroot(S(JG(Jrules, "out_dir"), "${outRoot}/parser/src"), outRoot);
      popt.rules_subdir       = S(JG(Jrules, "rules_subdir"), "rules");
      popt.ns                 = ns;
      popt.cls                = className;
      // Ensure ${outRoot} is expanded so the emitter can compute a proper public include path
      popt.header_name        = substitute_outroot(S(JG(Jrules, "header"), "GeneratedParser.hpp"), outRoot);
      popt.common_header_name = S(JG(Jrules, "common_header"), "GeneratedParser_common.hpp");
      popt.split              = (S(JG(Jrules, "split"), "per-source") == "single")
                                ? bucle::cppgen::parsergen::ParserRuleGenOptions::SplitMode::SingleTU
                                : bucle::cppgen::parsergen::ParserRuleGenOptions::SplitMode::PerSource;
      popt.emit_banner        = B(JG(Jrules, "emit_banner"), true);

      // Ensure parent dir exists for the common header/TUs when not cleaned
      std::cout << "Generated parser:\n"
                << "  " << out_parser_hpp << "\n"
                << "  " << out_parser_cpp << "\n"
                << "  (rules under) " << popt.out_dir << '/' << popt.rules_subdir << "\n";

      if (!ensure_dir(popt.out_dir, &e)) { std::cerr << e << "\n"; return 3; }
      if (!popt.rules_subdir.empty() && popt.rules_subdir != ".") {
        const std::string rulesDir = (fs::path(popt.out_dir) / popt.rules_subdir).string();
        if (!ensure_dir(rulesDir, &e)) { std::cerr << e << "\n"; return 3; }
      }

      std::string genErr;
      bucle::cppgen::parsergen::ParserRuleEmitResult parserRuleResult;
      if (!bucle::cppgen::parsergen::emit_parser_rules(
              irProg, popt, &parserRuleResult, &genErr)) {
        std::cerr << "parser rule codegen error: " << genErr << "\n";
        return 3;
      }
      append_outputs(emittedOutputs, parserRuleResult.outputs);

      if (!out_tokens_hpp.empty()) std::cout << "  " << out_tokens_hpp << "\n";
    }

    const bool anyGenStep = wantAst || wantSem || wantLower || wantLexer
                          || wantParser || wantInit || wantTools || wantFmt;
    if (!anyGenStep) {
      std::cout << "Nothing to generate (all modes disabled).\n";
    }

    {
      std::string sweepErr;
      if (!sweep_unreported_outputs(sweepRoots, emittedOutputs, sweepErr)) {
        std::cerr << "generated output cleanup error: " << sweepErr << "\n";
        return 3;
      }
    }

    // ---- GR-1: Emit exact generated_files.json inventory ----
    // Emitters report every path written during this run. Classify those paths
    // through the manifest's most-specific submit mapping; do not scan output
    // directories, because stale files are not generated outputs.
    if (anyGenStep) {
      std::vector<::bucle::gen::GeneratedOutputRecord> records;
      std::string indexErr;
      if (!build_generated_output_records(lang, M, emittedOutputs, records, indexErr)) {
        std::cerr << "generated output index error: " << indexErr << "\n";
        return 3;
      }

      nlohmann::json index;
      index["schemaVersion"] = 1;
      index["language"] = lang;
      index["generated"] = nlohmann::json::array();
      for (const auto& record : records) {
        nlohmann::json entry;
        entry["artifact"] = record.artifact;
        entry["src"] = record.source;
        entry["dst"] = record.destination;
        if (record.sha256) entry["sha256"] = *record.sha256;
        index["generated"].push_back(std::move(entry));
      }

      const fs::path indexPath = fs::path("out") / "generated" / "languages"
                               / lang / "generated_files.json";
      std::string writeErr;
      if (!::bucle::cli::fsutil::write_file_if_changed(
              indexPath, index.dump(2) + '\n', &writeErr)) {
        std::cerr << "generated output index error: " << writeErr << "\n";
        return 3;
      }
      std::cout << "Generated index: " << indexPath.string() << '\n';
    }

    return 0;
  }
};

std::unique_ptr<Subcommand> make_gen_command() { return std::make_unique<GenCmd>(); }

} // namespace bucle::cli
