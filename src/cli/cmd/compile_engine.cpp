// =============================================
// File: src/cli/cmd/compile_engine.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/cli/cmd/compile_engine.hpp>

#include <fstream>
#include <iostream>
#include <filesystem>
#include <memory>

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
#include <bucle/compiler/sem/execution.hpp>
#include <bucle/compiler/sem/printer.hpp>
#include <bucle/compiler/dyn-lower/execution.hpp>
#include <bucle/compiler/backend/runtime/llvm_runtime.hpp>
#include <bucle/compiler/backend/runtime/runtime_module.hpp>

#include <bucle/compiler/backend/llvm/pipeline.hpp>                

// Need complete types for std::unique_ptr<llvm::LLVMContext/Module> in this TU
#include <llvm/IR/LLVMContext.h>
#include <llvm/IR/Module.h>
#include <llvm/IR/Verifier.h>


namespace fs = std::filesystem;

#if defined(_WIN32)
#include <windows.h>
#endif

namespace {

// Locate the HEAPTRC Tier B native runtime object (`bucle_heaptrc_rt.obj`) that
// must be linked into a program built with --heaptrc-trace. Honours the
// `BUCLE_HEAPTRC_RT` override, else looks next to the running compiler exe
// (CMake copies it into the CLI bin dir). Returns "" if not found.
static std::string locate_heaptrc_runtime_obj() {
  if (const char* env = std::getenv("BUCLE_HEAPTRC_RT")) {
    if (env[0] && fs::exists(env)) return env;
  }
#if defined(_WIN32)
  wchar_t buf[MAX_PATH];
  DWORD n = GetModuleFileNameW(nullptr, buf, MAX_PATH);
  if (n > 0 && n < MAX_PATH) {
    fs::path cand = fs::path(buf).parent_path() / "bucle_heaptrc_rt.lib";
    if (fs::exists(cand)) return cand.string();
  }
#else
  std::error_code ec;
  fs::path self = fs::read_symlink("/proc/self/exe", ec);
  if (!ec) {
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
                        const ::bucle::cli::cmd::CompileOptions& opt) {
  std::vector<std::string> extraObjs, extraLibs;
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
  if (!bucle::llvmutil::linkObjects(objs, exePath, extraObjs, extraLibs, opt.verbosity > 0)) return 9;
  std::cout << "wrote " << exePath << "\n";
  return 0;
}

using Json = nlohmann::json;
static const Json& J (const Json& M, const char* key){ static Json e; return M.contains(key) ? M.at(key) : e; }
static const Json& JG(const Json& o, const char* key){ static Json e; return o.contains(key) ? o.at(key) : e; }
static bool B(const Json& v, bool def=false){ return v.is_boolean() ? v.get<bool>() : def; }

static bool map_builtin_token(const std::string& s, ::bucle::lex::TokenId& out) {
  using namespace bucle::lex;
  if (s == "TK_STRING")    { out = TK_STRING;    return true; }
  if (s == "TK_BLOCKTEXT") { out = TK_BLOCKTEXT; return true; }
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
  fs::path link = fs::path(val.get<std::string>());
  if (link.is_absolute()) {
    out = link;
    return true;
  }
  if (fs::exists(link)) {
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
    CompiledProgram* inMemoryProgram)
{
  if (requirements.empty()) return 0;

  auto context = std::make_unique<llvm::LLVMContext>();
  auto module  = ::bucle::runtime::buildProgramRuntimeModule(
      *context, requirements, bucle::llvmutil::hostDataLayoutString());
  if (!module) return 9;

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
  if (!bucle::llvmutil::optimizeAndEmit(*context, *module, eo)) return 9;

  objPaths.push_back(bucle::cli::fsutil::deriveOutputPath(
      "program_runtime", opt.output_dir, ".obj"));
  return 0;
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
        std::cerr << path << ":" << d.loc.line << ":" << d.loc.column
                  << ": error: " << d.message << "\n";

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
  if (programRuntime)
    programRuntime->collectFrom(*llmod);
  else if (!birMod.isUnit)
    ::bucle::runtime::materializeBuiltinRuntime(*llmod);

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

  if (!bucle::llvmutil::optimizeAndEmit(*llctx, *llmod, eo))
    return 9;

  return 0;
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
      bool anyFailed = false;
      ::bucle::runtime::ProgramRuntimeRequirements programRuntime;

      auto parseAndCompile = [&](const std::string& path,
                                 std::vector<std::string>* outUnitPaths) -> bool {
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
        bucle::llvmutil::InMemoryModule module;
        const int status = run_pipeline_on_ast(
            *root, *opt.language, objOpt, path, {}, {}, outUnitPaths,
            inMemoryProgram ? &module : nullptr, &programRuntime);
        if (status != 0) return false;
        if (inMemoryProgram)
          inMemoryProgram->modules.push_back(std::move(module));
        return true;
      };

      for (const auto& path : opt.files) {
        std::vector<std::string> unitFilePaths;
        if (!parseAndCompile(path, &unitFilePaths)) { anyFailed = true; continue; }
        if (!inMemoryProgram)
          allObjPaths.push_back(bucle::cli::fsutil::deriveOutputPath(path, objOpt.output_dir, ".obj"));

        for (const auto& unitPath : unitFilePaths) {
          if (!parseAndCompile(unitPath, nullptr)) { anyFailed = true; continue; }
          if (!inMemoryProgram)
            allObjPaths.push_back(bucle::cli::fsutil::deriveOutputPath(unitPath, objOpt.output_dir, ".obj"));
        }
      }

      if (inMemoryProgram) {
        if (anyFailed || inMemoryProgram->modules.empty())
          return anyFailed ? 4 : 1;
        return finalize_program_runtime(opt, programRuntime, allObjPaths,
                                        inMemoryProgram);
      }
      if (anyFailed || allObjPaths.empty()) return anyFailed ? 4 : 1;

      if (const int rt = finalize_program_runtime(opt, programRuntime,
                                                  allObjPaths, nullptr))
        return rt;

      const std::string exePath =
          bucle::cli::fsutil::deriveOutputPath(opt.files[0], opt.output_dir, ".exe");
      return link_program(allObjPaths, exePath, opt);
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
      bucle::llvmutil::InMemoryModule module;
      const int status = run_pipeline_on_ast(
          *root, langKey, objOpt, path, semanticContractPath,
          loweringContractPath, outUnitPaths,
          inMemoryProgram ? &module : nullptr, &programRuntime);
      if (status != 0) return false;
      if (inMemoryProgram)
        inMemoryProgram->modules.push_back(std::move(module));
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

      for (const auto& unitPath : unitFilePaths) {
        if (!haveUnitProvider) {
          std::cerr << "No provider for unit: " << unitPath << "\n";
          anyFailed = true; continue;
        }
        std::unique_ptr<bucle::ast::BaseASTNode> unitRoot;
        if (!unitProvider->parse_file_with_spec(unitPath, unitRoot, unitProvider->lexer_spec())) {
          std::cerr << "Failed to parse unit: " << unitPath << "\n";
          anyFailed = true; continue;
        }
        CompileOptions hcOpt = objOpt;
        hcOpt.mode = CompileMode::Hardcoded;  // unit files always via hardcoded sem
        bucle::llvmutil::InMemoryModule module;
        if (run_pipeline_on_ast(*unitRoot, langKey, hcOpt, unitPath, {}, {},
                                nullptr,
                                inMemoryProgram ? &module : nullptr,
                                &programRuntime) != 0) {
          anyFailed = true; continue;
        }
        if (inMemoryProgram)
          inMemoryProgram->modules.push_back(std::move(module));
        else
          allObjPaths.push_back(bucle::cli::fsutil::deriveOutputPath(unitPath, objOpt.output_dir, ".obj"));
      }
    }

    if (inMemoryProgram) {
      if (anyFailed || inMemoryProgram->modules.empty())
        return anyFailed ? 4 : 1;
      return finalize_program_runtime(opt, programRuntime, allObjPaths,
                                      inMemoryProgram);
    }
    if (anyFailed || allObjPaths.empty()) return anyFailed ? 4 : 1;

    if (const int rt = finalize_program_runtime(opt, programRuntime,
                                                allObjPaths, nullptr))
      return rt;

    const std::string exePath =
        bucle::cli::fsutil::deriveOutputPath(opt.files[0], opt.output_dir, ".exe");
    return link_program(allObjPaths, exePath, opt);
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
