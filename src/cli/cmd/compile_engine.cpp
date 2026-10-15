// =============================================
// File: src/cli/cmd/compile_engine.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/cli/cmd/compile_engine.hpp>

#include <bucle/cli/cmd/parse_engine.hpp>  // reuse dynamic/hardcoded setup patterns

#include <bucle/compiler/frontend/lang/provider_registry.hpp>
#include <bucle/compiler/frontend/lang/language_init.hpp>

#include <bucle/compiler/frontend/ast/ast_node_print.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>

#include <bucle/util/manifest_utils.hpp>
#include <bucle/util/fs_utils.hpp>
#include <bucle/util/json_wrapper.hpp>

#include <bucle/compiler/frontend/lexer/lexer_source_stack.hpp> // SourceFileRegistry (diagnostic file identity)
#include <bucle/compiler/frontend/lexer/token_names.hpp>
#include <bucle/compiler/frontend/lexer/lexer_specs_print.hpp> // (optional; only if you'll expose --print-specs later)

#include <bucle/compiler/frontend/syntax/syntax_parser.hpp>
#include <bucle/compiler/frontend/syntax/terminal_catalog.hpp>

#include <bucle/compiler/frontend/parser/code_parser.hpp>

#include <bucle/compiler/sem/passes/pass_manager.hpp>          
#include <bucle/compiler/sem/passes/ast_pass.hpp>              
#include <bucle/compiler/sem/passes/bir_pass.hpp>              

#include <bucle/compiler/bir/module.hpp>                   
#include <bucle/compiler/bir/printer.hpp>                  
#include <bucle/compiler/bir/verifier.hpp>                 

#include <bucle/compiler/lowering/ast_to_bir.hpp>          
#include <bucle/compiler/lowering/bir_to_llvm.hpp>         
#include <bucle/compiler/sem/diagnostic_codes.hpp>
#include <bucle/compiler/sem/execution.hpp>
#include <bucle/compiler/sem/printer.hpp>
#include <bucle/compiler/dyn-lower/execution.hpp>
#include <bucle/compiler/backend/runtime/llvm_runtime.hpp>
#include <bucle/compiler/backend/runtime/runtime_fragment.hpp>
#include <bucle/compiler/backend/runtime/runtime_module.hpp>

#include <bucle/compiler/backend/llvm/pipeline.hpp>                

// Need complete types for std::unique_ptr<llvm::LLVMContext/Module> in this TU
#include <llvm/IR/LLVMContext.h>
#include <llvm/IR/Module.h>
#include <llvm/IR/Verifier.h>
#include <llvm/ADT/ArrayRef.h>
#include <llvm/ADT/StringExtras.h>
#include <llvm/ADT/StringRef.h>
#include <llvm/Support/SHA256.h>

#include <algorithm>
#include <array>
#include <chrono>
#include <cstdlib>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <memory>
#include <sstream>
#include <system_error>

namespace fs = std::filesystem;

#if defined(_WIN32)
#include <windows.h>
#endif

namespace {

static fs::path current_executable_path() {
#if defined(_WIN32)
  wchar_t buf[MAX_PATH];
  const DWORD n = GetModuleFileNameW(nullptr, buf, MAX_PATH);
  if (n > 0 && n < MAX_PATH) return fs::path(buf);
#else
  std::error_code ec;
  fs::path self = fs::read_symlink("/proc/self/exe", ec);
  if (!ec) return self;
#endif
  return {};
}

// Locate the HEAPTRC Tier B native runtime object (`bucle_heaptrc_rt.obj`) that
// must be linked into a program built with --heaptrc-trace. Honours the
// `BUCLE_HEAPTRC_RT` override, else looks next to the running compiler exe
// (CMake copies it into the CLI bin dir). Returns "" if not found.
static std::string locate_heaptrc_runtime_obj() {
  if (const char* env = std::getenv("BUCLE_HEAPTRC_RT")) {
    if (env[0] && fs::exists(env)) return env;
  }
#if defined(_WIN32)
  const fs::path self = current_executable_path();
  if (!self.empty()) {
    fs::path cand = self.parent_path() / "bucle_heaptrc_rt.lib";
    if (fs::exists(cand)) return cand.string();
  }
#else
  const fs::path self = current_executable_path();
  if (!self.empty()) {
    fs::path cand = self.parent_path() / "bucle_heaptrc_rt.o";
    if (fs::exists(cand)) return cand.string();
  }
#endif
  return {};
}

// Link the compiled objects into the program exe, adding the HEAPTRC Tier B
// native runtime (+ its capture lib) when --heaptrc-trace is set. Shared by the
// dynamic and hardcoded EXE paths. Returns a run_compile status code.
static int link_program(const std::vector<std::string>& objs,
                        const std::string& exePath,
                        const ::bucle::cli::cmd::CompileOptions& opt,
                        bucle::llvmutil::LtoMode lto,
                        bucle::llvmutil::OptLevel ltoOpt,
                        const std::vector<std::string>& hostLibraries = {}) {
  std::vector<std::string> extraObjs, extraLibs;
  // BUCLE/NETWORKING, DG-NET-C: what the program's own runtime module requires
  // because of the fragments that were linked into it. Empty for every program
  // that opened no socket, which is every program in the suite today.
  //
  // It joins the same `extraDefaultLibs` channel --heaptrc-trace has used for
  // kernel32 since HEAPTRC's Tier B landed, so this phase adds a SUPPLIER to an
  // existing seam rather than a mechanism: what was new is that fragment
  // selection can now reach it, not that the link recipe can take a library.
  extraLibs.insert(extraLibs.end(), hostLibraries.begin(), hostLibraries.end());
  if (opt.heaptrc_trace) {
    std::string rt = locate_heaptrc_runtime_obj();
    if (rt.empty()) {
      std::cerr << "--heaptrc-trace: could not locate the HEAPTRC runtime library "
                   "'bucle_heaptrc_rt.lib' (set BUCLE_HEAPTRC_RT, or ensure it "
                   "sits next to the compiler executable)\n";
      return 9;
    }
    extraObjs.push_back(rt);
    extraLibs.push_back("kernel32");   // RtlCaptureStackBackTrace
  }
  if (!bucle::llvmutil::linkObjects(objs, exePath, extraObjs, extraLibs,
                                    opt.verbosity > 0, lto, ltoOpt)) return 9;
  std::cout << "wrote " << exePath << "\n";
  return 0;
}

using Json = nlohmann::json;
static const Json& J (const Json& M, const char* key){ static Json e; return M.contains(key) ? M.at(key) : e; }
static const Json& JG(const Json& o, const char* key){ static Json e; return o.contains(key) ? o.at(key) : e; }
static bool B(const Json& v, bool def=false){ return v.is_boolean() ? v.get<bool>() : def; }

// BUCLE/HARN-12B: immutable dependency-object cache entries are published as
// whole directories. A reader therefore sees both `unit.obj` and
// `metadata.json`, or neither; two workers may compute the same miss, but the
// first directory rename wins and the loser verifies that completed entry.
enum class UnitCacheProbe { Miss, Hit, Error };

struct UnitCacheKey {
  std::string digest;
  Json inputs;
};

static Json type_desc_to_json(const ::bucle::runtime::TypeDesc& type) {
  Json elements = Json::array();
  for (const auto& element : type.elements)
    elements.push_back(type_desc_to_json(element));
  return Json{
      {"kind", static_cast<unsigned>(type.kind)},
      {"width", type.width},
      {"count", type.count},
      {"var_arg", type.varArg},
      {"packed", type.packed},
      {"literal", type.literal},
      {"name", type.name},
      {"elements", std::move(elements)},
  };
}

static bool type_desc_from_json(const Json& value,
                                ::bucle::runtime::TypeDesc& type,
                                std::string& err) {
  if (!value.is_object()
      || !value.contains("kind") || !value["kind"].is_number_unsigned()
      || !value.contains("width") || !value["width"].is_number_unsigned()
      || !value.contains("count") || !value["count"].is_number_unsigned()
      || !value.contains("var_arg") || !value["var_arg"].is_boolean()
      || !value.contains("packed") || !value["packed"].is_boolean()
      || !value.contains("literal") || !value["literal"].is_boolean()
      || !value.contains("name") || !value["name"].is_string()
      || !value.contains("elements") || !value["elements"].is_array()) {
    err = "invalid runtime requirement type description";
    return false;
  }
  const unsigned kind = value["kind"].get<unsigned>();
  if (kind > static_cast<unsigned>(::bucle::runtime::TypeDesc::Kind::Unsupported)) {
    err = "unknown runtime requirement type kind";
    return false;
  }
  type.kind = static_cast<::bucle::runtime::TypeDesc::Kind>(kind);
  type.width = value["width"].get<unsigned>();
  type.count = value["count"].get<std::uint64_t>();
  type.varArg = value["var_arg"].get<bool>();
  type.packed = value["packed"].get<bool>();
  type.literal = value["literal"].get<bool>();
  type.name = value["name"].get<std::string>();
  for (const Json& encoded : value["elements"]) {
    ::bucle::runtime::TypeDesc element;
    if (!type_desc_from_json(encoded, element, err)) return false;
    type.elements.push_back(std::move(element));
  }
  return true;
}

static Json runtime_requirements_to_json(
    const ::bucle::runtime::ProgramRuntimeRequirements& requirements) {
  Json encoded = Json::object();
  for (const auto& entry : requirements.functions())
    encoded[entry.first] = type_desc_to_json(entry.second);
  return encoded;
}

static bool runtime_requirements_from_json(
    const Json& value,
    ::bucle::runtime::ProgramRuntimeRequirements& requirements,
    std::string& err) {
  if (!value.is_object()) {
    err = "runtime requirements are not an object";
    return false;
  }
  for (auto it = value.begin(); it != value.end(); ++it) {
    ::bucle::runtime::TypeDesc type;
    if (!type_desc_from_json(it.value(), type, err)) {
      err += " for '" + it.key() + "'";
      return false;
    }
    requirements.add(it.key(), std::move(type));
  }
  return true;
}

static bool sha256_file(const fs::path& path, std::string& digest,
                        std::string& err) {
  std::ifstream input(path, std::ios::binary);
  if (!input) {
    err = "cannot read cache identity input: " + path.string();
    return false;
  }

  llvm::SHA256 hash;
  std::array<char, 64 * 1024> buffer{};
  while (input) {
    input.read(buffer.data(), static_cast<std::streamsize>(buffer.size()));
    const std::streamsize count = input.gcount();
    if (count > 0) {
      hash.update(llvm::ArrayRef<std::uint8_t>(
          reinterpret_cast<const std::uint8_t*>(buffer.data()),
          static_cast<std::size_t>(count)));
    }
  }
  if (!input.eof()) {
    err = "failed while reading cache identity input: " + path.string();
    return false;
  }
  digest = llvm::toHex(hash.final(), true);
  return true;
}

static std::string sha256_text(const std::string& text) {
  llvm::SHA256 hash;
  hash.update(llvm::StringRef(text));
  return llvm::toHex(hash.final(), true);
}

static bool compiler_executable_identity(std::string& identity,
                                         std::string& err) {
  static const auto cached = [] {
    std::pair<std::string, std::string> result;
    const fs::path executable = current_executable_path();
    if (executable.empty()) {
      result.second = "cannot locate the running compiler executable";
      return result;
    }
#if defined(_WIN32)
    const HANDLE handle = CreateFileW(
        executable.c_str(), FILE_READ_ATTRIBUTES,
        FILE_SHARE_READ | FILE_SHARE_WRITE | FILE_SHARE_DELETE, nullptr,
        OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, nullptr);
    if (handle == INVALID_HANDLE_VALUE) {
      result.second = "cannot open the running compiler executable";
      return result;
    }
    BY_HANDLE_FILE_INFORMATION info{};
    const BOOL haveInfo = GetFileInformationByHandle(handle, &info);
    CloseHandle(handle);
    if (!haveInfo) {
      result.second = "cannot identify the running compiler executable";
      return result;
    }
    std::ostringstream encoded;
    encoded << std::hex
            << info.dwVolumeSerialNumber << ':'
            << info.nFileIndexHigh << ':' << info.nFileIndexLow << ':'
            << info.nFileSizeHigh << ':' << info.nFileSizeLow << ':'
            << info.ftLastWriteTime.dwHighDateTime << ':'
            << info.ftLastWriteTime.dwLowDateTime;
    result.first = encoded.str();
#else
    std::error_code ec;
    const std::uintmax_t size = fs::file_size(executable, ec);
    if (ec) {
      result.second = "cannot inspect the running compiler executable: "
          + ec.message();
      return result;
    }
    const auto modified = fs::last_write_time(executable, ec);
    if (ec) {
      result.second = "cannot timestamp the running compiler executable: "
          + ec.message();
      return result;
    }
    result.first = fs::absolute(executable).lexically_normal().string() + ':'
        + std::to_string(size) + ':'
        + std::to_string(modified.time_since_epoch().count());
#endif
    return result;
  }();
  identity = cached.first;
  err = cached.second;
  return err.empty();
}

static bool make_unit_cache_key(
    const ::bucle::cli::cmd::CompileOptions& opt,
    const fs::path& unitPath,
    const std::vector<std::string>& transitiveUnitPaths,
    UnitCacheKey& key,
    std::string& err) {
  std::string compilerIdentity;
  std::string unitDigest;
  if (!compiler_executable_identity(compilerIdentity, err)
      || !sha256_file(unitPath, unitDigest, err))
    return false;

  std::vector<std::string> transitiveDigests;
  transitiveDigests.reserve(transitiveUnitPaths.size());
  for (const std::string& path : transitiveUnitPaths) {
    std::string digest;
    if (!sha256_file(path, digest, err)) return false;
    transitiveDigests.push_back(std::move(digest));
  }
  std::sort(transitiveDigests.begin(), transitiveDigests.end());
  transitiveDigests.erase(
      std::unique(transitiveDigests.begin(), transitiveDigests.end()),
      transitiveDigests.end());

  const std::string dataLayout = ::bucle::llvmutil::hostDataLayoutString();
  if (dataLayout.empty()) {
    err = "cannot determine the program target data layout";
    return false;
  }

  key.inputs = Json{
      {"schema", 1},
      {"unit_source_sha256", unitDigest},
      {"transitive_source_sha256", transitiveDigests},
      {"language", opt.language.value_or("")},
      {"dependency_mode", "hardcoded"},
      {"compiler_file_identity", compilerIdentity},
      {"target_triple", ::bucle::llvmutil::programTargetTriple()},
      {"target_data_layout", dataLayout},
      {"target_cpu", ::bucle::llvmutil::programCpuName(opt.cpu_native)},
      {"optimization_level", static_cast<int>(opt.opt)},
      {"ast_passes", opt.ast_passes},
      {"bir_passes", opt.bir_passes},
      {"verify_bir", opt.verify_bir},
      {"verify_llvm", opt.verify_llvm},
      {"heaptrc", opt.heaptrc},
      {"heaptrc_trace", opt.heaptrc_trace},
      {"fault_alloc", opt.fault_alloc},
      // BUCLE/RUNTIME-14: an --lto entry is bitcode and every other is machine
      // code, so neither may ever answer the other.
      {"lto", opt.lto == ::bucle::cli::cmd::LtoMode::Thin   ? "thin"
            : opt.lto == ::bucle::cli::cmd::LtoMode::Full ? "full" : "none"},
  };
  key.digest = sha256_text(key.inputs.dump());
  return true;
}

static fs::path unit_cache_entry_path(const fs::path& root,
                                      const UnitCacheKey& key) {
  return root / "v1" / key.digest.substr(0, 2) / key.digest;
}

static UnitCacheProbe probe_unit_cache(const fs::path& root,
                                       const UnitCacheKey& key,
                                       fs::path& objectPath,
                                       ::bucle::runtime::ProgramRuntimeRequirements*
                                           runtimeRequirements,
                                       std::string& err) {
  const fs::path entry = unit_cache_entry_path(root, key);
  std::error_code ec;
  if (!fs::exists(entry, ec)) {
    if (ec) {
      err = "cannot inspect unit cache entry: " + entry.string()
          + " (" + ec.message() + ")";
      return UnitCacheProbe::Error;
    }
    return UnitCacheProbe::Miss;
  }
  if (!fs::is_directory(entry, ec) || ec) {
    err = "unit cache entry is not a directory: " + entry.string();
    return UnitCacheProbe::Error;
  }

  const fs::path metadataPath = entry / "metadata.json";
  objectPath = entry / "unit.obj";
  if (!fs::is_regular_file(metadataPath, ec) || ec
      || !fs::is_regular_file(objectPath, ec) || ec) {
    err = "unit cache entry is incomplete: " + entry.string();
    return UnitCacheProbe::Error;
  }

  Json metadata;
  std::string loadError;
  if (!::bucle::util::json::load_file(metadataPath.string(), metadata,
                                      &loadError)) {
    err = "cannot read unit cache metadata: " + metadataPath.string()
        + " (" + loadError + ")";
    return UnitCacheProbe::Error;
  }
  if (!metadata.is_object()
      || metadata.value("schema", 0) != 1
      || metadata.value("key", std::string()) != key.digest
      || !metadata.contains("inputs")
      || metadata["inputs"] != key.inputs) {
    err = "unit cache metadata does not match its identity: "
        + metadataPath.string();
    return UnitCacheProbe::Error;
  }

  std::string objectDigest;
  if (!sha256_file(objectPath, objectDigest, err)) return UnitCacheProbe::Error;
  if (metadata.value("object_sha256", std::string()) != objectDigest) {
    err = "unit cache object digest does not match metadata: "
        + objectPath.string();
    return UnitCacheProbe::Error;
  }
  if (!metadata.contains("runtime_requirements")) {
    err = "unit cache metadata has no runtime requirements: "
        + metadataPath.string();
    return UnitCacheProbe::Error;
  }
  if (runtimeRequirements
      && !runtime_requirements_from_json(metadata["runtime_requirements"],
                                         *runtimeRequirements, err)) {
    err = "invalid unit cache runtime requirements: " + err + ": "
        + metadataPath.string();
    return UnitCacheProbe::Error;
  }
  return UnitCacheProbe::Hit;
}

static bool restore_unit_cache_object(const fs::path& cachedObject,
                                      const fs::path& outputObject,
                                      std::string& err) {
  std::error_code ec;
  if (!outputObject.parent_path().empty())
    fs::create_directories(outputObject.parent_path(), ec);
  if (ec) {
    err = "cannot create unit object output directory: "
        + outputObject.parent_path().string() + " (" + ec.message() + ")";
    return false;
  }
  fs::copy_file(cachedObject, outputObject,
                fs::copy_options::overwrite_existing, ec);
  if (ec) {
    err = "cannot restore cached unit object: " + outputObject.string()
        + " (" + ec.message() + ")";
    return false;
  }
  return true;
}

static std::string unit_cache_temporary_name(const UnitCacheKey& key) {
  const auto stamp = std::chrono::steady_clock::now().time_since_epoch().count();
#if defined(_WIN32)
  const unsigned long processId = GetCurrentProcessId();
#else
  const unsigned long processId = 0;
#endif
  return ".tmp-" + key.digest + "-" + std::to_string(processId) + "-"
      + std::to_string(stamp);
}

static bool publish_unit_cache_object(const fs::path& root,
                                      const UnitCacheKey& key,
                                      const fs::path& outputObject,
                                      const ::bucle::runtime::ProgramRuntimeRequirements&
                                          runtimeRequirements,
                                      std::string& err) {
  const fs::path entry = unit_cache_entry_path(root, key);
  const fs::path parent = entry.parent_path();
  std::error_code ec;
  fs::create_directories(parent, ec);
  if (ec) {
    err = "cannot create unit cache directory: " + parent.string()
        + " (" + ec.message() + ")";
    return false;
  }

  // Another worker may have published while this worker emitted its object.
  fs::path existingObject;
  const UnitCacheProbe existing = probe_unit_cache(
      root, key, existingObject, nullptr, err);
  if (existing == UnitCacheProbe::Hit) return true;
  if (existing == UnitCacheProbe::Error) return false;

  const fs::path temporary = parent / unit_cache_temporary_name(key);
  fs::create_directory(temporary, ec);
  if (ec) {
    err = "cannot create temporary unit cache entry: " + temporary.string()
        + " (" + ec.message() + ")";
    return false;
  }

  const fs::path temporaryObject = temporary / "unit.obj";
  fs::copy_file(outputObject, temporaryObject, fs::copy_options::none, ec);
  if (ec) {
    std::error_code cleanup;
    fs::remove_all(temporary, cleanup);
    err = "cannot stage unit cache object: " + temporaryObject.string()
        + " (" + ec.message() + ")";
    return false;
  }

  std::string objectDigest;
  if (!sha256_file(temporaryObject, objectDigest, err)) {
    std::error_code cleanup;
    fs::remove_all(temporary, cleanup);
    return false;
  }
  Json metadata{
      {"schema", 1},
      {"key", key.digest},
      {"inputs", key.inputs},
      {"object_sha256", objectDigest},
      {"runtime_requirements",
       runtime_requirements_to_json(runtimeRequirements)},
  };
  const fs::path metadataPath = temporary / "metadata.json";
  {
    std::ofstream output(metadataPath, std::ios::binary | std::ios::trunc);
    output << metadata.dump(2) << '\n';
    if (!output) {
      std::error_code cleanup;
      fs::remove_all(temporary, cleanup);
      err = "cannot write unit cache metadata: " + metadataPath.string();
      return false;
    }
  }

  fs::rename(temporary, entry, ec);
  if (!ec) return true;

  // A failed rename is expected when a concurrent publisher won. Remove only
  // this process's private staging directory, then accept the winner only after
  // the same completeness and digest checks a normal reader performs.
  std::error_code cleanup;
  fs::remove_all(temporary, cleanup);
  err.clear();
  existingObject.clear();
  const UnitCacheProbe winner = probe_unit_cache(
      root, key, existingObject, nullptr, err);
  if (winner == UnitCacheProbe::Hit) return true;
  if (winner == UnitCacheProbe::Miss) {
    err = "cannot publish unit cache entry: " + entry.string()
        + " (" + ec.message() + ")";
  }
  return false;
}

static bool map_builtin_token(const std::string& s, ::bucle::lex::TokenId& out) {
  using namespace bucle::lex;
  if (s == "TK_STRING")    { out = TK_STRING;    return true; }
  if (s == "TK_BLOCKTEXT") { out = TK_BLOCKTEXT; return true; }
  // BUCHAR/1-38. A delimiter whose id is not named here is SKIPPED rather
  // than refused, so a language that spells a character literal simply had
  // none in dynamic mode - and parity failed at the first source line that
  // used one, in the lexer, where nothing points at this table.
  if (s == "TK_CHARLIT")   { out = TK_CHARLIT;   return true; }
  if (s == "TK_IDENTIFIER"){ out = TK_IDENTIFIER;return true; }
  if (s == "TK_NUMBER")    { out = TK_NUMBER;    return true; }
  if (s == "TK_EOF")       { out = TK_EOF;       return true; }
  if (s == "TK_INVALID")   { out = TK_INVALID;   return true; }
  return false;
}

static bool load_manifest_for_language(const bucle::cli::cmd::CompileOptions& opt,
                                       fs::path& manifestPath,
                                       Json& manifest,
                                       std::string& err) {
  if (!opt.language || *opt.language == "none") {
    err = "No language selected for manifest-driven compilation.";
    return false;
  }

  auto resolved = bucle::cli::paths::resolve_manifest_path(
    *opt.language,
    opt.languages_dir ? std::optional<fs::path>(*opt.languages_dir) : std::optional<fs::path>{});
  if (!resolved) {
    err = "Could not locate manifest for '" + *opt.language + "'";
    return false;
  }
  manifestPath = *resolved;
  if (!bucle::util::json::load_file(manifestPath.string(), manifest, &err)) {
    return false;
  }
  return true;
}

static bool resolve_manifest_link(const fs::path& manifestPath,
                                  const Json& manifest,
                                  const char* section,
                                  const char* key,
                                  fs::path& out,
                                  std::string& err) {
  const Json& sec = J(manifest, section);
  if (sec.is_null() || !sec.is_object()) {
    err = std::string("Manifest missing '") + section + "' section.";
    return false;
  }
  const Json& val = JG(sec, key);
  if (val.is_null() || !val.is_string()) {
    err = std::string("Manifest missing string '") + section + "." + key + "'.";
    return false;
  }
  // BUCLE/HARN-13: a relative link names a file INSIDE the language tree, so it
  // is relative to the manifest that names it and to nothing else. It used to be
  // probed against the current directory first, which worked only because every
  // caller happened to run from the repository root - the manifests spelled the
  // same files root-relative - and produced `.../languages/buchar/languages/
  // buchar/sem/...` from anywhere else, since the fallback below joined a
  // root-relative link onto the manifest's own directory. `ownership.resources`
  // already listed these files manifest-relative, so the two halves of one file
  // disagreed; they now agree, and resolution no longer depends on where the
  // compiler was started.
  fs::path link = fs::path(val.get<std::string>());
  if (link.is_absolute()) {
    out = link;
    return true;
  }
  out = manifestPath.parent_path() / link;
  return true;
}

static ::bucle::sem::SemanticExecutionMode to_sem_mode(bucle::cli::cmd::CompileMode mode) {
  switch (mode) {
    case bucle::cli::cmd::CompileMode::Dynamic:
      return ::bucle::sem::SemanticExecutionMode::Dynamic;
    case bucle::cli::cmd::CompileMode::Hardcoded:
      return ::bucle::sem::SemanticExecutionMode::Hardcoded;
  }
  return ::bucle::sem::SemanticExecutionMode::Hardcoded;
}

static ::bucle::lower::LoweringExecutionMode to_lower_mode(bucle::cli::cmd::CompileMode mode) {
  switch (mode) {
    case bucle::cli::cmd::CompileMode::Dynamic:
      return ::bucle::lower::LoweringExecutionMode::Dynamic;
    case bucle::cli::cmd::CompileMode::Hardcoded:
      return ::bucle::lower::LoweringExecutionMode::Hardcoded;
  }
  return ::bucle::lower::LoweringExecutionMode::Hardcoded;
}
} // namespace

namespace bucle::cli::cmd {

// -------------------------------------------------------------------------------
// ---- Local helpers to map CLI enums -> llvmutil enums ----
// -------------------------------------------------------------------------------
static inline bucle::llvmutil::EmitKind toLlEmit(bucle::cli::cmd::EmitKind k) {
  using C = bucle::cli::cmd::EmitKind;
  using L = bucle::llvmutil::EmitKind;
  switch (k) {
    case C::BIR: return L::BIR;
    case C::LL:  return L::LL;
    case C::BC:  return L::BC;
    case C::OBJ: return L::OBJ;
    case C::EXE: return L::EXE;
  }
  return L::LL; // fallback
}

static inline bucle::llvmutil::OptLevel toLlOpt(bucle::cli::cmd::OptLevel o) {
  using C = bucle::cli::cmd::OptLevel;
  using L = bucle::llvmutil::OptLevel;
  switch (o) {
    case C::O0: return L::O0;
    case C::O1: return L::O1;
    case C::O2: return L::O2;
    case C::O3: return L::O3;
  }
  return L::O2; // fallback
}

static inline bucle::llvmutil::LtoMode toLlLto(bucle::cli::cmd::LtoMode m) {
  using C = bucle::cli::cmd::LtoMode;
  using L = bucle::llvmutil::LtoMode;
  switch (m) {
    case C::None: return L::None;
    case C::Thin: return L::Thin;
    case C::Full: return L::Full;
  }
  return L::None;
}

// -------------------------------------------------------------------------------
// BUCLE/RUNTIME-1 (DG-RT-A): materialize the program's runtime exactly once and
// hand it to the program - as `program_runtime.obj` on the link line, or as one
// more module in the JIT domain. Shared by the hardcoded and dynamic EXE paths.
// Returns a run_compile status code.
// -------------------------------------------------------------------------------
static int finalize_program_runtime(
    const CompileOptions& opt,
    const ::bucle::runtime::ProgramRuntimeRequirements& requirements,
    std::vector<std::string>& objPaths,
    CompiledProgram* inMemoryProgram,
    std::vector<std::string>* hostLibraries = nullptr)
{
  if (requirements.empty()) return 0;

  auto context = std::make_unique<llvm::LLVMContext>();
  auto module  = ::bucle::runtime::buildProgramRuntimeModule(
      *context, requirements, bucle::llvmutil::hostDataLayoutString());
  if (!module) return 9;

  // BUCLE/NETWORKING, DG-NET-C. Asked here because this is the one place a
  // program's whole runtime exists as a module: RUNTIME-1 made that module
  // per-program, so the union of what its fragments require IS what the program
  // requires. Asked BEFORE optimizeAndEmit for the same reason - the query reads
  // fragment bodies, and at -O 2 the optimizer is entitled to remove one the
  // program does not call.
  //
  // The JIT path needs no answer: it links no program, and jit.cpp names the
  // library it resolves against directly (BUCLE/RUNTIME-11).
  if (hostLibraries)
    *hostLibraries = ::bucle::runtime::runtimeModuleRequiredLibraries(*module);

  // The runtime holds nearly every malloc/free the program performs, so the
  // diagnostic regime has to reach it here rather than only in the user modules.
  // The wrappers and their counters are LinkOnceODR, so a user module that also
  // installs them folds with this one instead of colliding; the exit report is
  // emitted only where `main` is, which is never this module.
  if (opt.heaptrc || opt.heaptrc_trace)
    ::bucle::runtime::installHeapTracking(
        *module, opt.heaptrc_trace ? ::bucle::runtime::HeapTrackMode::Trace
                                   : ::bucle::runtime::HeapTrackMode::Balance);

  // FAULTALLOC (BUCLE/HARN-7): the same argument applies with more force. The
  // allocation-failure paths this regime exists to execute - the workspace abort
  // in bucle_rt_workspace.h and every ALLOCATION_FAILED status above it - live in
  // runtime fragments, so they are reachable only from this module. Installed
  // after HEAPTRC so an injected NULL is not counted as a live block.
  if (opt.fault_alloc >= 0)
    ::bucle::runtime::installAllocationFaultInjection(*module, opt.fault_alloc);

  // A program that calls no runtime function at all needs no runtime object.
  if (!::bucle::runtime::runtimeModuleHasDefinitions(*module)) return 0;

  if (inMemoryProgram) {
    if (opt.verify_llvm && llvm::verifyModule(*module, &llvm::errs())) {
      llvm::errs() << "IR verification failed for the program runtime module.\n";
      return 9;
    }
    inMemoryProgram->modules.push_back(
        bucle::llvmutil::InMemoryModule(std::move(context), std::move(module)));
    return 0;
  }

  bucle::llvmutil::EmitOptions eo;
  eo.kind        = bucle::llvmutil::EmitKind::OBJ;
  eo.opt         = toLlOpt(opt.opt);
  eo.outDir      = opt.output_dir;
  eo.baseInput   = "program_runtime";
  eo.verify      = opt.verify_llvm;
  eo.cpuNative   = opt.cpu_native;
  eo.verboseLink = opt.verbosity > 0;
  eo.lto         = toLlLto(opt.lto);
  if (!bucle::llvmutil::optimizeAndEmit(*context, *module, eo)) return 9;

  objPaths.push_back(bucle::cli::fsutil::deriveOutputPath(
      "program_runtime", opt.output_dir, ".obj"));
  return 0;
}

// BUCLE/MODPATH-1: where an imported module is looked for, highest precedence
// first - every -I/--module-path occurrence, then BUCLE_MODULE_PATH, then
// --languages-dir, then the running compiler's installation, then the working
// directory. The first two name module roots; the last three are directories of
// language folders, from which a language derives its own library subpath.
// Entries are made absolute so a diagnostic that names one is unambiguous.
static std::vector<::bucle::sem::ModuleSearchRoot>
module_search_roots(const bucle::cli::cmd::CompileOptions& opt) {
  std::vector<::bucle::sem::ModuleSearchRoot> roots;
  const auto add = [&roots](::bucle::sem::ModuleSearchRootKind kind,
                            const fs::path& path) {
    if (path.empty()) return;
    std::error_code ec;
    fs::path absolute = fs::absolute(path, ec);
    if (ec) absolute = path;
    roots.push_back({kind, absolute.lexically_normal().make_preferred().string()});
  };
  for (const auto& occurrence : opt.module_paths)
    for (const fs::path& root : bucle::cli::paths::split_path_list(occurrence))
      add(::bucle::sem::ModuleSearchRootKind::ModuleRoot, root);
  for (const fs::path& root : bucle::cli::paths::split_path_list_env("BUCLE_MODULE_PATH"))
    add(::bucle::sem::ModuleSearchRootKind::ModuleRoot, root);
  if (opt.languages_dir)
    add(::bucle::sem::ModuleSearchRootKind::LanguagesBase, *opt.languages_dir);
  // Inert until something installs a language tree beside the executable.
  const fs::path self = current_executable_path();
  if (!self.empty())
    add(::bucle::sem::ModuleSearchRootKind::LanguagesBase, self.parent_path() / "languages");
  std::error_code ec;
  const fs::path cwd = fs::current_path(ec);
  if (!ec)
    add(::bucle::sem::ModuleSearchRootKind::LanguagesBase, cwd / "languages");
  return roots;
}

// -------------------------------------------------------------------------------
// Unified pipeline for both dynamic & hardcoded paths.
// Returns 0 on success; non-zero on failure (mirrors your existing codes).
// -------------------------------------------------------------------------------
static int run_pipeline_on_ast(const bucle::ast::BaseASTNode& root,
                               const std::string&             languageKey,
                               const bucle::cli::cmd::CompileOptions& opt,
                               const std::string&             baseInputPath,
                               const std::filesystem::path&   semanticContractPath = {},
                               const std::filesystem::path&   loweringContractPath = {},
                               std::vector<std::string>*      outUnitFilePaths = nullptr,
                               bucle::llvmutil::InMemoryModule* outModule = nullptr,
                               ::bucle::runtime::ProgramRuntimeRequirements*
                                   programRuntime = nullptr)
{
  // 1) AST passes
  ::bucle::sem::SemanticExecutionOptions semOpt;
  semOpt.languageKey = languageKey;
  semOpt.mode = to_sem_mode(opt.mode);
  semOpt.astPasses = opt.ast_passes;
  semOpt.semanticContractPath = semanticContractPath;
  semOpt.sourceFilePath = baseInputPath;
  semOpt.moduleSearchRoots = module_search_roots(opt);
  ::bucle::sem::SemanticExecutionResult semResult;
  if (!::bucle::sem::runSemanticPipeline(root, semOpt, semResult)) {
    // Print positioned semantic diagnostics (file:line:col format with source caret).
    if (!semResult.sem.errors.empty()) {
      // A diagnostic is rendered against the file its LOCATION belongs to, which
      // is not always the primary input: an error inside an imported module
      // carries that module's fileId. The compile-wide `SourceFileRegistry`
      // keeps every parsed file's path and normalized lines for the whole run,
      // so both remain answerable here - long after the parser that read the
      // module has been destroyed.
      //
      // fileId 0 means unknown/virtual: a location a pass synthesised rather
      // than copied from a token. Those keep pointing at the primary input,
      // which is exactly the behaviour every non-module diagnostic had before.
      const auto& files = ::bucle::lex::SourceFileRegistry::instance();

      // Primary input lines, read once, for the fileId-0 fallback only.
      std::vector<std::string> srcLines;
      {
        std::ifstream sf(baseInputPath);
        std::string ln;
        while (std::getline(sf, ln)) srcLines.push_back(ln);
      }
      for (const auto& d : semResult.sem.errors) {
        std::string path =
            (d.loc.fileId != 0) ? files.nameById(d.loc.fileId) : std::string();
        if (path.empty()) path = baseInputPath;
        // A coded diagnostic prints `error[<code>]:`; an uncoded one prints
        // `error:` exactly as before (BUCLE/DIAG-CODE-1, DG-DIAG-CODE-A).
        const std::string code = ::bucle::sem::diagnosticCode(languageKey, d);
        std::cerr << path << ":" << d.loc.line << ":" << d.loc.column
                  << ": error" << (code.empty() ? std::string() : "[" + code + "]")
                  << ": " << d.message << "\n";

        const auto row = static_cast<std::size_t>(d.loc.line);
        std::string lineText;
        bool haveLine = false;
        if (d.loc.fileId != 0) {
          lineText = files.lineTextAt(d.loc.fileId, d.loc.line);
          haveLine = !lineText.empty();
        } else if (row >= 1 && row <= srcLines.size()) {
          lineText  = srcLines[row - 1];
          haveLine  = true;
        }
        if (haveLine) {
          std::cerr << lineText << "\n";
          const int col = std::max(1, static_cast<int>(d.loc.column));
          std::cerr << std::string(static_cast<std::size_t>(col - 1), '-')
                    << '^' << std::string(static_cast<std::size_t>(std::max(0, d.width - 1)), '~')
                    << "\n";
        }
      }
    } else {
      std::cerr << "AST pass pipeline failed";
      if (!semResult.error.empty()) std::cerr << ": " << semResult.error;
      std::cerr << "\n";
    }
    return 5;
  }
  if (outUnitFilePaths) *outUnitFilePaths = semResult.sem.unitFilePaths;

  if (opt.print_sem) {
    std::cout << "-- SEM --\n";
    ::bucle::sem::print(semResult.sem, root, std::cout);
  }

  // 2) AST -> BIR
  bucle::bir::Module birMod;
  {
    ::bucle::lower::LoweringExecutionOptions lowerOpts;
    lowerOpts.languageKey          = languageKey;
    lowerOpts.mode                 = to_lower_mode(opt.mode);
    lowerOpts.loweringContractPath = loweringContractPath;
    lowerOpts.sem                  = &semResult.sem;
    lowerOpts.sourcePath           = baseInputPath;

    std::string lowerErr;
    if (!::bucle::lower::runLoweringPipeline(root, lowerOpts, birMod, lowerErr)) {
      if (lowerErr.empty()) {
        std::cerr << "AST -> BIR lowering failed\n";
      } else {
        // lowerErr format (when positioned): "path:line:col: error: message"
        // Parse line number to show source caret, mirroring the sem error display.
        std::cerr << lowerErr << "\n";
        // Try to extract line/col by splitting from the right (robust on Windows paths).
        uint32_t diagLine = 0;
        uint32_t diagCol  = 0;
        {
          // Remove the ": error: message" suffix to isolate "path:line:col"
          const std::string marker = ": error: ";
          const auto mpos = lowerErr.find(marker);
          if (mpos != std::string::npos) {
            const std::string prefix = lowerErr.substr(0, mpos);  // "path:line:col"
            const auto c2 = prefix.rfind(':');
            if (c2 != std::string::npos) {
              const auto c1 = prefix.rfind(':', c2 - 1);
              if (c1 != std::string::npos) {
                try {
                  diagLine = static_cast<uint32_t>(std::stoul(prefix.substr(c1 + 1, c2 - c1 - 1)));
                  diagCol  = static_cast<uint32_t>(std::stoul(prefix.substr(c2 + 1)));
                } catch (...) {}
              }
            }
          }
        }
        if (diagLine > 0 && !baseInputPath.empty()) {
          std::ifstream sf(baseInputPath);
          std::vector<std::string> srcLines;
          std::string ln;
          while (std::getline(sf, ln)) srcLines.push_back(ln);
          const std::size_t row = static_cast<std::size_t>(diagLine);
          if (row >= 1 && row <= srcLines.size()) {
            std::cerr << srcLines[row - 1] << "\n";
            const int col = std::max(1, static_cast<int>(diagCol));
            std::cerr << std::string(static_cast<std::size_t>(col - 1), '-')
                      << "^\n";
          }
        }
      }
      return 6;
    }
  }

  // 3) BIR verify/print
  if (opt.verify_bir) {
    auto vr = bucle::bir::verify(birMod);
    if (!vr.ok) {
      std::cerr << "BIR verification failed: " << vr.message << "\n";
      return 6;
    }
  }
  if (opt.print_bir) {
    std::cout << "-- BIR --\n";
    bucle::bir::print(birMod, std::cout);
  }

  // 4) BIR passes
  bucle::passes::PassManager pm;
  pm.configureForLanguage(languageKey);
  for (const auto& name : opt.bir_passes) {
    if (name.empty()) continue;
    pm.addBIRByName(name);
  }
  if (!pm.runOnBIR(birMod)) {
    std::cerr << "BIR pass pipeline failed.\n";
    return 7;
  }

  if (opt.emit == EmitKind::BIR) {
    // Emit BIR module and return
    const std::string outPath = bucle::cli::fsutil::deriveOutputPath(baseInputPath, opt.output_dir, ".bir");
    std::ofstream ofs(outPath, std::ios::out);
    if (!ofs) {
      std::cerr << "Failed to open output file for BIR: " << outPath << "\n";
      return 0; // non-fatal
    }
    bucle::bir::print(birMod, ofs);
    std::cout << "Emitted BIR to " << outPath << "\n";
    return 0;
  }

  // 5) BIR -> LLVM IR
  std::unique_ptr<llvm::LLVMContext> llctx;
  std::unique_ptr<llvm::Module>      llmod;
  {
    bucle::lowering::BIRToLLVMOptions ko;
    ko.optLevel = (int)opt.opt;
    // Sizes are measured while the module is built (Op::SizeOf folds there), so
    // the target layout has to arrive before lowering rather than at codegen.
    ko.dataLayout = bucle::llvmutil::hostDataLayoutString();
    auto out = bucle::lowering::lowerBIRtoLLVM(birMod, ko);
    if (!out) {
      std::cerr << "Lowering to LLVM failed.\n";
      return 8;
    }
    llctx = std::move(out->ctx);
    llmod = std::move(out->mod);
  }

  // BUCLE/RUNTIME-1: who owns the runtime bodies depends on what is being built.
  //
  //   Program build (--emit exe, `bucle run`, in-memory): every module of the
  //     program - main and each used unit - carries runtime declarations only,
  //     and the collected union is materialized once into the program's single
  //     runtime module. Retires P5: a unit no longer holds a private copy of
  //     anything, so there is nothing left to demote to InternalLinkage.
  //
  //   Standalone emission of a non-unit file: no link step follows, so the
  //     module materializes its own runtime and stays independently linkable.
  //     This is also the artifact the runtime ABI audit harvests.
  //
  //   Standalone emission of a unit file: a unit is never a program. It is
  //     always linked against a module that owns the runtime, so it never
  //     materializes one.
  //
  // BUCLE/RUNTIME-14 (option B): a program-build module also receives an
  // inlinable copy of the runtime bodies it requires. The runtime module stays
  // their only definition and the only owner of runtime state; the copy only
  // gives the optimizer something to inline. Requirements are collected first,
  // so the union and the unit cache record what the module asked for. At -O 0
  // no middle end runs to inline anything, so no copy is injected and the
  // module is exactly the declarations-only module RUNTIME-1 defined.
  if (programRuntime) {
    ::bucle::runtime::ProgramRuntimeRequirements moduleRuntime;
    moduleRuntime.collectFrom(*llmod);
    programRuntime->mergeFrom(moduleRuntime);
    if (opt.opt != OptLevel::O0
        && !::bucle::runtime::injectInlinableRuntime(*llmod, moduleRuntime))
      return 9;
  } else if (!birMod.isUnit) {
    ::bucle::runtime::materializeBuiltinRuntime(*llmod);
  }

  // HEAPTRC diagnostic regime: redirect CRT allocators to tracking wrappers and
  // emit the exit report. Off by default, so release builds are unaffected. Runs
  // after materialization so ARC/runtime malloc/free calls are present to
  // redirect. Trace mode (leak backtraces) implies balance; it additionally
  // needs the native runtime object on the program link (handled at the EXE
  // link step).
  if (opt.heaptrc || opt.heaptrc_trace)
    ::bucle::runtime::installHeapTracking(
        *llmod, opt.heaptrc_trace ? ::bucle::runtime::HeapTrackMode::Trace
                                  : ::bucle::runtime::HeapTrackMode::Balance);

  // FAULTALLOC diagnostic regime: make one chosen allocation fail so the
  // runtime's failure paths execute instead of being argued from the code. Off
  // by default (negative), so release builds are unaffected. Runs after
  // materialization for the same reason HEAPTRC does, and after HEAPTRC itself
  // so the injected NULL reaches the heaptrc wrapper's own non-null test.
  if (opt.fault_alloc >= 0)
    ::bucle::runtime::installAllocationFaultInjection(*llmod, opt.fault_alloc);

  if (outModule) {
    if (opt.verify_llvm && llvm::verifyModule(*llmod, &llvm::errs())) {
      llvm::errs() << "IR verification failed.\n";
      return 9;
    }
    *outModule = bucle::llvmutil::InMemoryModule(std::move(llctx),
                                                 std::move(llmod));
    return 0;
  }

  // 6) LLVM pipeline + emission
  bucle::llvmutil::EmitOptions eo;
  eo.kind        = toLlEmit(opt.emit);
  eo.opt         = toLlOpt(opt.opt);
  eo.outDir      = opt.output_dir;
  eo.baseInput   = baseInputPath;
  eo.verify      = opt.verify_llvm;
  eo.cpuNative   = opt.cpu_native;
  eo.verboseLink = opt.verbosity > 0;
  eo.lto         = toLlLto(opt.lto);

  if (!bucle::llvmutil::optimizeAndEmit(*llctx, *llmod, eo))
    return 9;

  return 0;
}

// BUCLE/UNIT-FAIL-1: a program build writes no object until every module of the
// program has compiled. Main runs first, because its ModuleResolutionPass is
// what names the units, so an object written as soon as main lowered would
// outlive a unit that then fails in its own pipeline - and so would the object
// of every unit compiled or restored before it. Each module is therefore held
// with what its object needs, and the whole set is written only once nothing
// failed.
struct PendingProgramObject {
  bucle::llvmutil::InMemoryModule module;
  std::string sourcePath;
  // A unit-cache hit: the entry's object, copied into place instead of
  // emitting `module`, which stays empty.
  fs::path cachedObject;
  // A unit-cache miss: once its object is written it is published under this
  // key, with the requirements the unit itself asked for.
  bool publish = false;
  UnitCacheKey cacheKey;
  ::bucle::runtime::ProgramRuntimeRequirements unitRuntime;
};

// Ask the content-addressed cache before parsing a dependency. The importing
// main module has already run ModuleResolutionPass, so its semantic scope
// injection remains normal. Runtime requirements collected on the miss are
// restored from the entry metadata and merged into the same program-wide union.
// A hit is only recorded in `pending`; its object is restored with the rest of
// the program's objects.
static UnitCacheProbe probe_cached_unit_object(
    const CompileOptions& objOpt,
    const std::string& unitPath,
    const std::vector<std::string>& dependencyPaths,
    UnitCacheKey& key,
    ::bucle::runtime::ProgramRuntimeRequirements& programRuntime,
    PendingProgramObject& pending) {
  std::string error;
  if (!objOpt.unit_cache_dir
      || !make_unit_cache_key(objOpt, unitPath, dependencyPaths, key, error)) {
    std::cerr << "--unit-cache-dir: "
              << (error.empty() ? "cache directory is not configured" : error)
              << "\n";
    return UnitCacheProbe::Error;
  }

  fs::path cachedObject;
  ::bucle::runtime::ProgramRuntimeRequirements cachedRuntime;
  const UnitCacheProbe probe = probe_unit_cache(
      *objOpt.unit_cache_dir, key, cachedObject, &cachedRuntime, error);
  if (probe == UnitCacheProbe::Error) {
    std::cerr << "--unit-cache-dir: " << error << "\n";
    return probe;
  }
  if (probe == UnitCacheProbe::Miss) {
    if (objOpt.verbosity > 0)
      std::cout << "unit object cache miss: "
                << fs::path(unitPath).filename().string() << "\n";
    return probe;
  }

  pending.sourcePath = unitPath;
  pending.cachedObject = cachedObject;
  programRuntime.mergeFrom(cachedRuntime);
  if (objOpt.verbosity > 0)
    std::cout << "unit object cache hit: "
              << fs::path(unitPath).filename().string() << "\n";
  return UnitCacheProbe::Hit;
}

// Compile one module of a program build into memory. A miss follows the
// original hardcoded unit path exactly through LLVM lowering; its requirements
// are collected into a per-unit set for publication and then merged into the
// program union before the usual runtime module and link.
static bool compile_program_module(
    const bucle::ast::BaseASTNode& root,
    const std::string& languageKey,
    const CompileOptions& objOpt,
    const std::string& path,
    const std::filesystem::path& semanticContractPath,
    const std::filesystem::path& loweringContractPath,
    std::vector<std::string>* outUnitFilePaths,
    const UnitCacheKey* cacheKey,
    ::bucle::runtime::ProgramRuntimeRequirements& programRuntime,
    PendingProgramObject& pending) {
  pending.sourcePath = path;
  pending.publish = (cacheKey != nullptr);
  if (cacheKey) pending.cacheKey = *cacheKey;
  ::bucle::runtime::ProgramRuntimeRequirements& runtime =
      cacheKey ? pending.unitRuntime : programRuntime;
  const int status = run_pipeline_on_ast(
      root, languageKey, objOpt, path, semanticContractPath,
      loweringContractPath, outUnitFilePaths, &pending.module, &runtime);
  if (status != 0) return false;
  if (cacheKey) programRuntime.mergeFrom(pending.unitRuntime);
  return true;
}

// Write every held object of a program build, in compile order: restore each
// unit-cache hit, emit every compiled module, and publish each unit-cache miss
// once its object exists.
static bool write_program_objects(const CompileOptions& objOpt,
                                  std::vector<PendingProgramObject>& pending) {
  for (PendingProgramObject& object : pending) {
    if (!object.cachedObject.empty()) {
      const fs::path outputObject = bucle::cli::fsutil::deriveOutputPath(
          object.sourcePath, objOpt.output_dir, ".obj");
      std::string error;
      if (!restore_unit_cache_object(object.cachedObject, outputObject, error)) {
        std::cerr << "--unit-cache-dir: " << error << "\n";
        return false;
      }
      continue;
    }

    bucle::llvmutil::EmitOptions emit;
    emit.kind        = bucle::llvmutil::EmitKind::OBJ;
    emit.opt         = toLlOpt(objOpt.opt);
    emit.outDir      = objOpt.output_dir;
    emit.baseInput   = object.sourcePath;
    emit.verify      = objOpt.verify_llvm;
    emit.cpuNative   = objOpt.cpu_native;
    emit.verboseLink = objOpt.verbosity > 0;
    emit.lto         = toLlLto(objOpt.lto);
    if (!bucle::llvmutil::optimizeAndEmit(*object.module.context,
                                          *object.module.module, emit))
      return false;
    if (!object.publish) continue;

    if (!objOpt.unit_cache_dir) {
      std::cerr << "--unit-cache-dir: internal unit cache state is incomplete\n";
      return false;
    }
    const fs::path outputObject = bucle::cli::fsutil::deriveOutputPath(
        object.sourcePath, objOpt.output_dir, ".obj");
    std::string error;
    if (!publish_unit_cache_object(*objOpt.unit_cache_dir, object.cacheKey,
                                   outputObject, object.unitRuntime, error)) {
      std::cerr << "--unit-cache-dir: " << error << "\n";
      return false;
    }
  }
  return true;
}

// -------------------------------------------------------------------------------
// Compile one file in dynamic mode: parse -> AST -> passes -> BIR -> LLVM
// -------------------------------------------------------------------------------
static int compile_one_dynamic(const CompileOptions& opt,
                               bucle::parser::CodeParser& codeParser,
                               const std::string& path,
                               const std::filesystem::path& semanticContractPath = {},
                               const std::filesystem::path& loweringContractPath = {})
{
  // 1) Parse -> AST
  if (!codeParser.parseCode(path)) {
    std::cerr << "Failed to parse: " << path << "\n";
    return 4;
  }
  const auto* root = codeParser.root();
  if (!root) {
    std::cerr << "Note: parse succeeded but no AST root was produced.\n";
    return 4;
  }

  // Optional: print AST
  if (opt.print_ast) {
    bucle::lex::TokenNameIndex tnames(codeParser.spec());
    bucle::ast::ASTPrintOptions p;
    p.tokenNames = &tnames;
    p.print = [](std::string_view line){ std::printf("%.*s\n",(int)line.size(),line.data()); };
    p.flattenSequenceChains = opt.print_flattened;
    std::cout << "-- AST --\n";
    printAST(*root, p);
  }

  {
    const std::string langKey = opt.language.value_or("");
    if (langKey.empty()) {
      std::cerr << "Error: --language is required to select AST/BIR/LLVM pipelines in dynamic mode.\n";
      return 2;
    }
    return run_pipeline_on_ast(*root, langKey, opt, path, semanticContractPath, loweringContractPath);
  }
  return 0;
}

// -------------------------------------------------------------------------------
// Main compile function: dynamic or hardcoded path
// -------------------------------------------------------------------------------
static int run_compile_impl(const CompileOptions& opt,
                            CompiledProgram* inMemoryProgram) {
  if (opt.files.empty()) {
    std::cerr << "No input files.\n";
    return 1;
  }

  // BUCLE/RUNTIME-14. Link-time optimization is a property of a whole program,
  // so it applies where a program is built (DG-RT14-B), and it may delete an
  // allocation it proves unused, which would move the counts the diagnostic
  // regimes are read against (DG-RT14-C).
  if (opt.lto != LtoMode::None) {
    if (!inMemoryProgram && opt.emit != EmitKind::EXE) {
      std::cerr << "--lto applies to a program build: use it with --emit exe "
                   "or with bucle run\n";
      return 2;
    }
    std::string regimes;
    if (opt.heaptrc_trace)        regimes += " --heaptrc-trace";
    else if (opt.heaptrc)         regimes += " --heaptrc";
    if (opt.fault_alloc >= 0)     regimes += " --fault-alloc";
    if (!regimes.empty()) {
      std::cerr << "--lto cannot be combined with" << regimes
                << ": link-time optimization may remove allocations those "
                   "diagnostics count; build the diagnostic run without --lto\n";
      return 2;
    }
  }

  // ---------------- Hardcoded path ----------------
  if (opt.mode == CompileMode::Hardcoded) {
    if (!opt.language || *opt.language == "none") {
      std::cerr << "Hardcoded mode requires --language of a compiled-in provider.\n";
      return 2;
    }

    // Ensure the language control panel wiring (lowerers, passes) is registered.
    bucle::lang::initLanguage(*opt.language);

    auto provider = bucle::lang::ProviderRegistry::instance().make(*opt.language);
    if (!provider) {
      std::cerr << "Unknown language '" << *opt.language << "' (no provider).\n";
      return 2;
    }
    // For each file: provider->parse_file_with_spec(...) -> AST -> passes -> BIR -> LLVM
    const auto& spec = provider->lexer_spec();

    // --- EXE path: compile main + all used units to .obj, then link together ---
    if (opt.emit == EmitKind::EXE || inMemoryProgram) {
      CompileOptions objOpt = opt;
      objOpt.emit = EmitKind::OBJ;

      std::vector<std::string> allObjPaths;
      std::vector<PendingProgramObject> pendingObjects;
      bool anyFailed = false;
      ::bucle::runtime::ProgramRuntimeRequirements programRuntime;

      auto parseAndCompile = [&](const std::string& path,
                                 std::vector<std::string>* outUnitPaths,
                                 const UnitCacheKey* cacheKey) -> bool {
        std::unique_ptr<bucle::ast::BaseASTNode> root;
        if (!provider->parse_file_with_spec(path, root, spec)) {
          std::cerr << "Failed to parse: " << path << "\n";
          return false;
        }
        if (opt.print_ast && root) {
          bucle::lex::TokenNameIndex tnames(spec);
          bucle::ast::ASTPrintOptions p;
          p.tokenNames = &tnames;
          p.print = [](std::string_view line){ std::printf("%.*s\n",(int)line.size(),line.data()); };
          p.flattenSequenceChains = opt.print_flattened;
          std::cout << "-- AST --\n";
          printAST(*root, p);
        }
        PendingProgramObject pending;
        if (!compile_program_module(*root, *opt.language, objOpt, path, {}, {},
                                    outUnitPaths, cacheKey, programRuntime,
                                    pending))
          return false;
        if (inMemoryProgram)
          inMemoryProgram->modules.push_back(std::move(pending.module));
        else
          pendingObjects.push_back(std::move(pending));
        return true;
      };

      for (const auto& path : opt.files) {
        std::vector<std::string> unitFilePaths;
        if (!parseAndCompile(path, &unitFilePaths, nullptr)) {
          anyFailed = true;
          continue;
        }
        if (!inMemoryProgram)
          allObjPaths.push_back(bucle::cli::fsutil::deriveOutputPath(path, objOpt.output_dir, ".obj"));

        std::vector<std::string> dependencyPaths;
        for (const auto& unitPath : unitFilePaths) {
          UnitCacheKey cacheKey;
          const UnitCacheKey* missKey = nullptr;
          const bool cacheEligible = !inMemoryProgram && objOpt.unit_cache_dir
              && !objOpt.print_ast && !objOpt.print_sem && !objOpt.print_bir;
          if (cacheEligible) {
            PendingProgramObject cached;
            const UnitCacheProbe probe = probe_cached_unit_object(
                objOpt, unitPath, dependencyPaths, cacheKey, programRuntime,
                cached);
            if (probe == UnitCacheProbe::Error) {
              anyFailed = true;
              dependencyPaths.push_back(unitPath);
              continue;
            }
            if (probe == UnitCacheProbe::Hit) {
              pendingObjects.push_back(std::move(cached));
              allObjPaths.push_back(bucle::cli::fsutil::deriveOutputPath(
                  unitPath, objOpt.output_dir, ".obj"));
              dependencyPaths.push_back(unitPath);
              continue;
            }
            missKey = &cacheKey;
          }
          if (!parseAndCompile(unitPath, nullptr, missKey)) {
            anyFailed = true;
            dependencyPaths.push_back(unitPath);
            continue;
          }
          if (!inMemoryProgram)
            allObjPaths.push_back(bucle::cli::fsutil::deriveOutputPath(unitPath, objOpt.output_dir, ".obj"));
          dependencyPaths.push_back(unitPath);
        }
      }

      if (inMemoryProgram) {
        if (anyFailed || inMemoryProgram->modules.empty())
          return anyFailed ? 4 : 1;
        return finalize_program_runtime(opt, programRuntime, allObjPaths,
                                        inMemoryProgram);
      }
      if (anyFailed || allObjPaths.empty()) return anyFailed ? 4 : 1;
      if (!write_program_objects(objOpt, pendingObjects)) return 4;

      std::vector<std::string> hostLibraries;
      if (const int rt = finalize_program_runtime(opt, programRuntime,
                                                  allObjPaths, nullptr,
                                                  &hostLibraries))
        return rt;

      const std::string exePath =
          bucle::cli::fsutil::deriveOutputPath(opt.files[0], opt.output_dir, ".exe");
      return link_program(allObjPaths, exePath, opt, toLlLto(opt.lto),
                          toLlOpt(opt.opt), hostLibraries);
    }

    // --- Non-EXE path (ll / bc / obj / bir): single-file pipeline per input ---
    int rc = 0;
    for (const auto& path : opt.files) {
      std::unique_ptr<bucle::ast::BaseASTNode> root;
      if (!provider->parse_file_with_spec(path, root, spec)) {
        std::cerr << "Failed to parse: " << path << "\n";
        rc = 4; continue;
      }
      // AST print (optional)
      if (opt.print_ast && root) {
        bucle::lex::TokenNameIndex tnames(spec);
        bucle::ast::ASTPrintOptions p;
        p.tokenNames = &tnames;
        p.print = [](std::string_view line){ std::printf("%.*s\n",(int)line.size(),line.data()); };
        p.flattenSequenceChains = opt.print_flattened;
        std::cout << "-- AST --\n";
        printAST(*root, p);
      }

      // Unified pipeline call
      int one = run_pipeline_on_ast(*root, *opt.language, opt, path);
      if (one != 0) rc = one;
    }
    return rc;
  }

  // ---------------- Dynamic path ----------------
  if (!opt.syntax_file) {
    std::cerr << "Error: --syntax <file> is required for dynamic mode.\n";
    return 2;
  }

  fs::path manifestPath;
  Json manifest;
  fs::path semanticContractPath;
  fs::path loweringContractPath;
  if (opt.language && *opt.language != "none") {
    std::string merr;
    if (!load_manifest_for_language(opt, manifestPath, manifest, merr)) {
      std::cerr << "Error: " << merr << "\n";
      return 2;
    }
    if (!resolve_manifest_link(manifestPath, manifest, "sem", "main", semanticContractPath, merr)) {
      std::cerr << "Error: " << merr << "\n";
      return 2;
    }
    // Lowering contract is optional — if absent the dynamic lowerer falls back gracefully
    std::string lowerErr;
    if (!resolve_manifest_link(manifestPath, manifest, "lower", "main", loweringContractPath, lowerErr)) {
      loweringContractPath.clear();
    }
  }

  bucle::syntax::TerminalCatalog termCatalog("TOK_");
  bucle::syntax::SyntaxParser syn; syn.setTerminalCatalog(&termCatalog);
  if (!syn.parseSyntaxFile(*opt.syntax_file) || syn.getError() != 0) {
    std::cerr << "Failed to compile syntax grammar: " << *opt.syntax_file << "\n";
    return 3;
  }
  bucle::parser::CodeParser codeParser(syn.getStartRule(), &termCatalog);
  codeParser.setVerbosity(opt.verbosity);
  codeParser.setLogLexer(opt.log_lexer_engine);

  // ---------------- Manifest-driven lexer presets (match parse_engine) ----------------
  if (opt.language) {
    if (manifest.is_null()) {
      std::string merr;
      auto mj = bucle::cli::paths::load_manifest_resolved(*opt.language,
                opt.languages_dir ? std::optional<fs::path>(*opt.languages_dir) : std::optional<fs::path>{},
                merr);
      if (!mj) {
        std::cerr << "Warning: " << merr << " (continuing with default dynamic presets)\n";
      }
    }
    if (!manifest.is_null()) {
      const auto& M     = manifest;
      const auto& Jgen  = J(M, "generator");
      const auto& Jlex  = JG(Jgen, "lexer");
      const auto& Jspec = JG(Jlex, "spec");

      if (!Jspec.is_null()) {
        bucle::parser::CodeParser::SpecPresets presets;

        if (Jspec.contains("identifiersCaseSensitive"))
          presets.identifiersCaseSensitive = B(JG(Jspec, "identifiersCaseSensitive"), true);
        presets.skipCommentsToWhitespace = B(JG(Jspec, "skipCommentsToWhitespace"), true);
        presets.handleDirectives         = B(JG(Jspec, "handleDirectives"), true);
        presets.emitNewline              = B(JG(Jspec, "emitNewline"), false);

        if (Jspec.contains("includePaths")) {
          const auto& arr = JG(Jspec, "includePaths");
          if (arr.is_array()) {
            for (const auto& e : arr) if (e.is_string())
              presets.includePaths.push_back(e.get<std::string>());
          }
        }

        if (Jspec.contains("delimiters")) {
          const auto& arr = JG(Jspec, "delimiters");
          if (arr.is_array()) for (const auto& d : arr) if (d.is_object()) {
            bucle::lex::DelimiterDef dd;

            if (d.contains("id")) {
              if (d["id"].is_number_integer()) {
                dd.id = static_cast<bucle::lex::TokenId>(d["id"].get<int>());
              } else if (d["id"].is_string()) {
                const std::string sym = d["id"].get<std::string>();
                if (!map_builtin_token(sym, dd.id)) continue; // skip unknown symbolic id
              }
            }
            if (d.contains("name")  && d["name"].is_string())  dd.name  = d["name"].get<std::string>();
            if (d.contains("open")  && d["open"].is_string())  dd.open  = d["open"].get<std::string>();
            if (d.contains("close") && d["close"].is_string()) dd.close = d["close"].get<std::string>();

            if (d.contains("isComment"))     dd.isComment     = B(d["isComment"],     dd.isComment);
            if (d.contains("allowNesting"))  dd.allowNesting  = B(d["allowNesting"],  dd.allowNesting);
            if (d.contains("includeDelims")) dd.includeDelims = B(d["includeDelims"], dd.includeDelims);
            if (d.contains("allowEscapes"))  dd.allowEscapes  = B(d["allowEscapes"],  dd.allowEscapes);

            presets.delimiters.push_back(std::move(dd));
          }
        }

        codeParser.applyLexerPresets(presets);
      }
    }
  }

  // ---- Register AST node classes for the selected language (dynamic path) ----
  // This mirrors parse_engine: we must register node constructors under the
  // language prefix so that CREATE "pascalli::Foo" resolves during AST assembly.
  if (opt.language && *opt.language != "none") {

    // Ensure the language control panel wiring (lowerers, passes) is registered.
    bucle::lang::initLanguage(*opt.language);

    auto prov = bucle::lang::ProviderRegistry::instance().make(*opt.language);
    if (!prov) {
      std::cerr << "Unknown language '" << *opt.language << "' (no provider loaded).\n";
      return 2;
    }
    // Register prefixed nodes: "pascalli::*", "buchar::*", ...
    bucle::ast::LangRegistrar reg(*opt.language);
    prov->register_ast_nodes(reg);
    // Tell the ASTComputer which prefix to use for CREATE
    codeParser.setAstLanguageKey(*opt.language);
  }
  // ---------------------------------------------------------------------------

  codeParser.setSyntaxCheck(opt.syntax_check);
  codeParser.setLogLexer(opt.log_lexer_engine);
  if (opt.log_ast_engine) codeParser.setAstEngineLogger(&std::cout, bucle::ast::ASTComputer::LogLevel::Ops);

  // --- EXE path: compile main + all used units to .obj, then link together ---
  if (opt.emit == EmitKind::EXE || inMemoryProgram) {
    const std::string& langKey = opt.language.value_or("");
    if (langKey.empty()) {
      std::cerr << "Error: --language required for exe emit in dynamic mode.\n";
      return 2;
    }

    CompileOptions objOpt = opt;
    objOpt.emit = EmitKind::OBJ;
    std::vector<std::string> allObjPaths;
    std::vector<PendingProgramObject> pendingObjects;
    bool anyFailed = false;
    ::bucle::runtime::ProgramRuntimeRequirements programRuntime;

    auto parseAndCompileDyn = [&](const std::string& path,
                                   std::vector<std::string>* outUnitPaths) -> bool {
      if (!codeParser.parseCode(path)) {
        std::cerr << "Failed to parse: " << path << "\n";
        return false;
      }
      const auto* root = codeParser.root();
      if (!root) { std::cerr << "No AST root for: " << path << "\n"; return false; }
      if (opt.print_ast) {
        bucle::ast::ASTPrintOptions p;
        p.print = [](std::string_view line){ std::printf("%.*s\n",(int)line.size(),line.data()); };
        p.flattenSequenceChains = opt.print_flattened;
        std::cout << "-- AST --\n";
        printAST(*root, p);
      }
      PendingProgramObject pending;
      if (!compile_program_module(*root, langKey, objOpt, path,
                                  semanticContractPath, loweringContractPath,
                                  outUnitPaths, nullptr, programRuntime,
                                  pending))
        return false;
      if (inMemoryProgram)
        inMemoryProgram->modules.push_back(std::move(pending.module));
      else
        pendingObjects.push_back(std::move(pending));
      return true;
    };

    // Unit files need the hardcoded pipeline: the dynamic JSON sem passes don't
    // handle UnitDeclarationASTNode. Compile them via the provider regardless of mode.
    auto unitProvider = bucle::lang::ProviderRegistry::instance().make(langKey);
    const bool haveUnitProvider = (unitProvider != nullptr);

    for (const auto& path : opt.files) {
      std::vector<std::string> unitFilePaths;
      if (!parseAndCompileDyn(path, &unitFilePaths)) { anyFailed = true; continue; }
      if (!inMemoryProgram)
        allObjPaths.push_back(bucle::cli::fsutil::deriveOutputPath(path, objOpt.output_dir, ".obj"));

      std::vector<std::string> dependencyPaths;
      for (const auto& unitPath : unitFilePaths) {
        if (!haveUnitProvider) {
          std::cerr << "No provider for unit: " << unitPath << "\n";
          anyFailed = true;
          dependencyPaths.push_back(unitPath);
          continue;
        }
        CompileOptions hcOpt = objOpt;
        hcOpt.mode = CompileMode::Hardcoded;  // unit files always via hardcoded sem
        UnitCacheKey cacheKey;
        const UnitCacheKey* missKey = nullptr;
        const bool cacheEligible = !inMemoryProgram && hcOpt.unit_cache_dir
            && !hcOpt.print_ast && !hcOpt.print_sem && !hcOpt.print_bir;
        if (cacheEligible) {
          PendingProgramObject cached;
          const UnitCacheProbe probe = probe_cached_unit_object(
              hcOpt, unitPath, dependencyPaths, cacheKey, programRuntime,
              cached);
          if (probe == UnitCacheProbe::Error) {
            anyFailed = true;
            dependencyPaths.push_back(unitPath);
            continue;
          }
          if (probe == UnitCacheProbe::Hit) {
            pendingObjects.push_back(std::move(cached));
            allObjPaths.push_back(bucle::cli::fsutil::deriveOutputPath(
                unitPath, objOpt.output_dir, ".obj"));
            dependencyPaths.push_back(unitPath);
            continue;
          }
          missKey = &cacheKey;
        }
        std::unique_ptr<bucle::ast::BaseASTNode> unitRoot;
        if (!unitProvider->parse_file_with_spec(unitPath, unitRoot, unitProvider->lexer_spec())) {
          std::cerr << "Failed to parse unit: " << unitPath << "\n";
          anyFailed = true;
          dependencyPaths.push_back(unitPath);
          continue;
        }
        PendingProgramObject pending;
        if (!compile_program_module(*unitRoot, langKey, hcOpt, unitPath, {}, {},
                                    nullptr, missKey, programRuntime,
                                    pending)) {
          anyFailed = true;
          dependencyPaths.push_back(unitPath);
          continue;
        }
        if (inMemoryProgram) {
          inMemoryProgram->modules.push_back(std::move(pending.module));
        } else {
          pendingObjects.push_back(std::move(pending));
          allObjPaths.push_back(bucle::cli::fsutil::deriveOutputPath(unitPath, objOpt.output_dir, ".obj"));
        }
        dependencyPaths.push_back(unitPath);
      }
    }

    if (inMemoryProgram) {
      if (anyFailed || inMemoryProgram->modules.empty())
        return anyFailed ? 4 : 1;
      return finalize_program_runtime(opt, programRuntime, allObjPaths,
                                      inMemoryProgram);
    }
    if (anyFailed || allObjPaths.empty()) return anyFailed ? 4 : 1;
    if (!write_program_objects(objOpt, pendingObjects)) return 4;

    std::vector<std::string> hostLibraries;
    if (const int rt = finalize_program_runtime(opt, programRuntime,
                                                allObjPaths, nullptr,
                                                &hostLibraries))
      return rt;

    const std::string exePath =
        bucle::cli::fsutil::deriveOutputPath(opt.files[0], opt.output_dir, ".exe");
    return link_program(allObjPaths, exePath, opt, toLlLto(opt.lto),
                        toLlOpt(opt.opt), hostLibraries);
  }

  // --- Non-EXE path: single-file pipeline per input ---
  int rc = 0;
  for (const auto& path : opt.files) {
    rc |= compile_one_dynamic(opt, codeParser, path, semanticContractPath, loweringContractPath);
  }
  return rc;
}

int run_compile(const CompileOptions& opt) {
  return run_compile_impl(opt, nullptr);
}

int compile_to_memory(const CompileOptions& opt, CompiledProgram& out) {
  out.modules.clear();
  if (opt.files.size() != 1) {
    std::cerr << "Run requires exactly one input file.\n";
    return opt.files.empty() ? 1 : 2;
  }
  const int status = run_compile_impl(opt, &out);
  if (status != 0) out.modules.clear();
  return status;
}

} // namespace bucle::cli::cmd
