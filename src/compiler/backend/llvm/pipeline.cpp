// =============================================
// File: src\compiler\backend\llvm\pipeline.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/backend/llvm/pipeline.hpp>

#include <bucle/compiler/backend/llvm/opt_pipeline.hpp>

/*
#include <llvm/Support/InitLLVM.h>
#include <llvm/Support/TargetSelect.h>
#include <llvm/Support/FileSystem.h>
#include <llvm/Support/Path.h>
#include <llvm/Support/Program.h>
#include <llvm/Support/FormattedStream.h>
#include <llvm/Support/raw_ostream.h>
#include <llvm/IR/LegacyPassManager.h>
#include <llvm/IR/Verifier.h>
#include <llvm/IR/Module.h>
#include <llvm/IR/LLVMContext.h>
#include <llvm/Bitcode/BitcodeWriter.h>
#include <llvm/Target/TargetMachine.h>
#include <llvm/Target/TargetOptions.h>
#include <llvm/TargetParser/Host.h>
*/

#include <llvm/ADT/ArrayRef.h>
#include <llvm/ADT/SmallVector.h>
#include <llvm/Analysis/ModuleSummaryAnalysis.h>
#include <llvm/Analysis/ProfileSummaryInfo.h>
#include <llvm/Bitcode/BitcodeWriter.h>
#include <llvm/IR/BasicBlock.h>
#include <llvm/IR/Constants.h>
#include <llvm/IR/DerivedTypes.h>
#include <llvm/IR/Function.h>
#include <llvm/IR/GlobalVariable.h>
#include <llvm/IR/IRBuilder.h>
#include <llvm/IR/LLVMContext.h>
#include <llvm/IR/Module.h>
#include <llvm/IR/Verifier.h>
#include <llvm/IR/LegacyPassManager.h>
#include <llvm/Support/FileSystem.h>
#include <llvm/Support/Path.h>
#include <llvm/Support/FileSystem.h>
#include <llvm/Support/raw_ostream.h>
#include <llvm/Support/TargetSelect.h>
#include <llvm/Target/TargetMachine.h>
#include <llvm/MC/TargetRegistry.h>
#include <llvm/TargetParser/Host.h>

#include <bucle/util/json_wrapper.hpp>

#include <cstdlib>
#include <filesystem>
#include <memory>
#include <system_error>
#include <string>
#include <vector>
#include <optional>

#if defined(_WIN32)
#include <windows.h>
#endif

// --- LLD public API (must define driver set before including) ---
#define LLD_HAS_DRIVERS
#include "lld/Common/Driver.h"
#include "lld/Common/ErrorHandler.h"

// Register only the GNU-flavour MinGW driver. BUCLE/TOOLCHAIN DG-TC-A makes
// the private LLVM-MinGW UCRT sysroot the only program target; the MSVC-style
// WinLink driver is not linked in, so a regression in the deleted path is
// caught by the suite rather than silently kept alive behind it.
LLD_HAS_DRIVER(mingw)

namespace bucle::llvmutil {

// The one program target (BUCLE/TOOLCHAIN DG-TC-A). Generated-program target
// selection must not be inferred from the host that built the compiler
// (concept 3.2) — every BUCHAR/PASCALLI/BUBAS program targets this triple
// regardless of which toolchain built bucle.exe/buchar.exe itself.
static constexpr const char* kProgramTargetTriple = "x86_64-w64-windows-gnu";

// Portable default CPU baseline (BUCLE/TOOLCHAIN DG-TC-B), matching the
// AVX2+FMA baseline BUCLE/RUNTIME-7H already builds the numeric fragments at
// (DG-RT-G). `--cpu native` opts into `getHostCPUName()` instead.
static constexpr const char* kProgramCpuBaseline = "x86-64-v3";

// The private target sysroot ships as `<exe dir>/lib/targets/x86_64-windows-ucrt/`
// (see CMakeLists.txt's target-sysroot packaging step). Never an environment
// variable or a build-machine absolute path (concept 4.2/4.3).
static constexpr const char* kTargetSysrootRelDir = "lib/targets/x86_64-windows-ucrt";

#if defined(_WIN32)
// Directory containing the running executable, or empty on failure. Mirrors
// compile_engine.cpp's locate_heaptrc_runtime_obj(), which resolves the
// HEAPTRC runtime the same way.
static std::filesystem::path thisExecutableDir() {
  wchar_t buf[MAX_PATH];
  DWORD n = GetModuleFileNameW(nullptr, buf, MAX_PATH);
  if (n == 0 || n >= MAX_PATH) return {};
  return std::filesystem::path(buf).parent_path();
}
#endif

static std::string changeExtension(const std::string& base, const char* newExt) {
  llvm::SmallString<256> P(base);
  llvm::sys::path::replace_extension(P, newExt);
  return std::string(P.str());
}

static std::string deriveOutputPath(const std::string& baseInput,
                                    const std::optional<std::string>& outDir,
                                    const char* newExt)
{
  std::string filename = baseInput;
  {
    llvm::SmallString<256> S(baseInput);
    filename = std::string(llvm::sys::path::filename(S).str());
  }
  std::string withExt = changeExtension(filename, newExt);
  if (outDir && !outDir->empty()) {
    llvm::SmallString<256> D(*outDir);
    llvm::sys::fs::create_directories(D);
    llvm::sys::path::append(D, withExt);
    return std::string(D.str());
  }
  return withExt;
}

// map your CLI OptLevel to LLVM’s codegen opt level
static llvm::CodeGenOptLevel mapOptLevel(OptLevel O) {
  switch (O) {
    case OptLevel::O0: return llvm::CodeGenOptLevel::None;
    case OptLevel::O1: return llvm::CodeGenOptLevel::Less;
    case OptLevel::O2: return llvm::CodeGenOptLevel::Default;
    case OptLevel::O3: return llvm::CodeGenOptLevel::Aggressive;
  }
  return llvm::CodeGenOptLevel::Default;
}

// CodeGenOpt::Level is not available in some LLVM versions; rely on TargetMachine's default
// optimization level instead of explicitly mapping OptLevel here.

static bool emitLL(llvm::Module& M, const std::string& path) {
  std::error_code EC;
  llvm::raw_fd_ostream OS(path, EC, llvm::sys::fs::OF_Text);
  if (EC) { llvm::errs() << "emitLL: " << EC.message() << "\n"; return false; }
  M.print(OS, nullptr);
  return true;
}

static bool emitBC(llvm::Module& M, const std::string& path) {
  std::error_code EC;
  llvm::raw_fd_ostream OS(path, EC, llvm::sys::fs::OF_None);
  if (EC) { llvm::errs() << "emitBC: " << EC.message() << "\n"; return false; }
  llvm::WriteBitcodeToFile(M, OS);
  return true;
}

static bool initTargetOnce() {
  static bool inited = false;
  if (inited) return true;
  llvm::InitializeNativeTarget();
  llvm::InitializeNativeTargetAsmPrinter();
  llvm::InitializeNativeTargetAsmParser();
  inited = true;
  return true;
}

// Create a TargetMachine for the one program target (kProgramTargetTriple),
// never for whatever ABI happens to have built this compiler (concept 3.2).
// `O` selects the instruction-selection optimisation level only; the middle
// end is chosen separately in runMiddleEndPipeline. `cpuNative` is the
// `--cpu native` opt-in (DG-TC-B); the default is the portable baseline.
static std::unique_ptr<llvm::TargetMachine> createHostTargetMachine(OptLevel O, bool cpuNative) {
  initTargetOnce(); // InitializeNativeTarget/AsmPrinter/AsmParser

  std::string triple = kProgramTargetTriple;

  std::string err;
  const llvm::Target* T = llvm::TargetRegistry::lookupTarget(triple, err);
  if (!T) { llvm::errs() << "lookupTarget: " << err << "\n"; return nullptr; }

  std::string cpu = cpuNative ? llvm::sys::getHostCPUName().str() : kProgramCpuBaseline;

  llvm::TargetOptions topts;
  auto RM = std::optional<llvm::Reloc::Model>(); // use default
  auto CGOpt = mapOptLevel(O);
  std::unique_ptr<llvm::TargetMachine> TM(
      T->createTargetMachine(llvm::Triple(triple),
                             cpu,
                             "",                                // features
                             topts, RM, std::nullopt, CGOpt));

  if (!TM) { llvm::errs() << "createTargetMachine failed\n"; return nullptr; }
  return TM;
}

// Stamp the program triple and data layout onto the module. Middle-end passes
// read pointer sizes and alignments off the module's data layout, so this
// must happen before any pass runs — not just before object emission, which
// is where it used to live. A side effect is that emitted .ll and .bc now
// carry the `target datalayout` / `target triple` header a real compiler
// emits. The CPU baseline does not affect data layout, so the caller need not
// supply `cpuNative` here.
std::string hostDataLayoutString() {
  std::unique_ptr<llvm::TargetMachine> TM = createHostTargetMachine(OptLevel::O0, /*cpuNative=*/false);
  if (!TM) return {};
  return TM->createDataLayout().getStringRepresentation();
}

std::string programTargetTriple() {
  return kProgramTargetTriple;
}

std::string programCpuName(bool cpuNative) {
  return cpuNative ? llvm::sys::getHostCPUName().str() : kProgramCpuBaseline;
}

static bool setHostModuleLayout(llvm::Module& M, OptLevel O, bool cpuNative) {
  std::unique_ptr<llvm::TargetMachine> TM = createHostTargetMachine(O, cpuNative);
  if (!TM) return false;
  M.setTargetTriple(llvm::Triple(kProgramTargetTriple));
  M.setDataLayout(TM->createDataLayout());
  return true;
}

// BUCLE/RUNTIME-14. An LTO link generates code long after this module's target
// machine is gone, and LLD's MinGW driver has no option naming a CPU; what it
// does honour is the per-function target attributes. Stamping them here is how
// the program CPU baseline (DG-TC-B) - or --cpu native - survives the link.
static bool stampProgramTarget(llvm::Module& M, OptLevel O, bool cpuNative) {
  std::unique_ptr<llvm::TargetMachine> TM = createHostTargetMachine(O, cpuNative);
  if (!TM) return false;
  const std::string cpu = TM->getTargetCPU().str();
  const std::string features = TM->getTargetFeatureString().str();
  for (llvm::Function& F : M) {
    if (F.isDeclaration()) continue;
    F.addFnAttr("target-cpu", cpu);
    if (!features.empty()) F.addFnAttr("target-features", features);
  }
  return true;
}

// Write a program object for an LTO link. ThinLTO bitcode carries the module
// summary its thin link needs; full-LTO bitcode carries none, which is how LLD
// tells the two apart.
//
// The module hash is not optional. When the thin link lets one module reach a
// private symbol of another, it promotes that symbol to `<name>.llvm.<hash>`, and
// the hash is what keeps two units' `.str.2` apart - without one every module
// hashes to 0 and two units with the same private name fail the link as
// duplicate symbols (measured on PASCALLI uses_transitive).
static bool emitLtoBitcode(llvm::Module& M, const std::string& path, bool thin) {
  std::error_code EC;
  llvm::raw_fd_ostream OS(path, EC, llvm::sys::fs::OF_None);
  if (EC) { llvm::errs() << "emitLtoBitcode: " << EC.message() << "\n"; return false; }
  if (thin) {
    // The summary builder reads the profile summary unconditionally; a module
    // with no profile simply answers "no profile" through it.
    llvm::ProfileSummaryInfo profile(M);
    llvm::ModuleSummaryIndex index =
        llvm::buildModuleSummaryIndex(M, nullptr, &profile);
    llvm::WriteBitcodeToFile(M, OS, /*ShouldPreserveUseListOrder=*/false, &index,
                             /*GenerateHash=*/true);
  } else {
    llvm::WriteBitcodeToFile(M, OS);
  }
  return true;
}

static bool emitOBJ(llvm::Module& M, const std::string& path, OptLevel O, bool cpuNative) {
  std::unique_ptr<llvm::TargetMachine> TM = createHostTargetMachine(O, cpuNative);
  if (!TM) return false;

  M.setTargetTriple(llvm::Triple(kProgramTargetTriple));
  M.setDataLayout(TM->createDataLayout());

  // open output
  std::error_code EC;
  llvm::raw_fd_ostream dest(path, EC, llvm::sys::fs::OF_None);
  if (EC) { 
    llvm::errs() << "emitOBJ: " << EC.message() << "\n"; 
    return false; 
  }

  // legacy PM + emit object
  llvm::legacy::PassManager PM;
  if (TM->addPassesToEmitFile(PM, dest, nullptr, llvm::CodeGenFileType::ObjectFile)) {
    llvm::errs() << "TargetMachine can’t emit object files\n";
    return false;
  }

  PM.run(M);
  dest.flush();
  return true;
}

#if defined(_WIN32)
// The subset of toolchain.json (concept 4.3) that the GNU-flavour link
// recipe needs. Everything is stored as an absolute path already joined to
// the sysroot root, so linkObjects never re-derives one.
struct TargetSysroot {
  std::string machine;                 // e.g. "i386pep", for `-m`
  std::vector<std::string> startupObjects;  // in link order, before the objects
  std::string crtEndObject;
  std::vector<std::string> libraryDirs;     // for `-L`
  // Each entry is either a bare library name (becomes `-l<name>`) or an
  // archive path ending in ".a" (linked by its full sysroot-relative path,
  // e.g. the compiler-rt builtins archive).
  std::vector<std::string> defaultLibs;
};

// Locate and parse the private target sysroot's manifest, relative to this
// running executable (concept 4.2: never an environment variable, never a
// build-machine absolute path). Returns std::nullopt with `*err` set to a
// diagnostic when the sysroot is missing or malformed (concept 16.1).
static std::optional<TargetSysroot> loadTargetSysroot(std::string& err) {
  std::filesystem::path exeDir = thisExecutableDir();
  if (exeDir.empty()) { err = "could not determine the compiler's own executable path"; return std::nullopt; }

  std::filesystem::path sysrootDir = exeDir / kTargetSysrootRelDir;
  std::filesystem::path manifestPath = sysrootDir / "toolchain.json";
  if (!std::filesystem::exists(manifestPath)) {
    err = "target sysroot not found at '" + sysrootDir.string() +
          "' (toolchain.json missing) - configure BUCLE_TARGET_SYSROOT_SOURCE and rebuild";
    return std::nullopt;
  }

  bucle::util::json::Json j;
  std::string loadErr;
  if (!bucle::util::json::load_file(manifestPath.string(), j, &loadErr)) {
    err = "target sysroot manifest '" + manifestPath.string() + "' is corrupt: " + loadErr;
    return std::nullopt;
  }

  TargetSysroot sr;
  try {
    sr.machine = j.at("machine").get<std::string>();
    for (const auto& s : j.at("startupObjects"))
      sr.startupObjects.push_back((sysrootDir / s.get<std::string>()).string());
    sr.crtEndObject = (sysrootDir / j.at("crtEndObject").get<std::string>()).string();
    for (const auto& s : j.at("libraryDirs"))
      sr.libraryDirs.push_back((sysrootDir / s.get<std::string>()).string());
    for (const auto& s : j.at("defaultLibs"))
      sr.defaultLibs.push_back(s.get<std::string>());
  } catch (const std::exception& e) {
    err = "target sysroot manifest '" + manifestPath.string() + "' is missing a required field: " + e.what();
    return std::nullopt;
  }

  for (const auto& o : sr.startupObjects)
    if (!std::filesystem::exists(o)) { err = "target sysroot startup object missing: " + o; return std::nullopt; }
  if (!std::filesystem::exists(sr.crtEndObject)) { err = "target sysroot startup object missing: " + sr.crtEndObject; return std::nullopt; }

  return sr;
}
#endif

bool linkObjects(const std::vector<std::string>& objPaths, const std::string& exePath,
                 const std::vector<std::string>& extraObjs,
                 const std::vector<std::string>& extraDefaultLibs,
                 bool verboseLink,
                 LtoMode lto,
                 OptLevel ltoOpt) {
#if defined(_WIN32)
  using namespace llvm;

  std::string sysrootErr;
  std::optional<TargetSysroot> sysroot = loadTargetSysroot(sysrootErr);
  if (!sysroot) {
    llvm::errs() << "linkObjects: " << sysrootErr << "\n";
    return false;
  }

  // Every argument string is built into stable storage up front (T1: the
  // previous BUCLE_LIBPATHS loop reused one thread_local std::string across
  // iterations and pushed pointers into it, so every `-L` beyond the first
  // aliased the last one) and only then turned into `const char*` for LLD.
  std::vector<std::string> argStrings;
  argStrings.push_back("ld.lld");                       // argv[0] (ignored but required)
  argStrings.push_back(std::string("-m"));
  argStrings.push_back(sysroot->machine);
  argStrings.push_back("-Bdynamic");
  // Concept 4.4's "-lldignoreenv" targets the WinLink (COFF) driver's %LIB%
  // lookup. It does not exist as a GNU-flavour option — `-l` there is the
  // "link library" prefix, so passing it searches for a nonexistent
  // "libldignoreenv". The MinGW driver never consults %LIB% in the first
  // place, so the deterministic-linking requirement is satisfied by driver
  // choice (DG-TC-A) rather than by an explicit flag.
  argStrings.push_back("-o");
  argStrings.push_back(exePath);

  // BUCLE/RUNTIME-14: the program objects are bitcode, so LLD runs the middle
  // end and code generation itself - at the level the compile was asked for,
  // rather than at LLD's own defaults. Whether the link is thin or full is
  // carried by the bitcode (a module summary or none), not by an option.
  if (lto != LtoMode::None) {
    const std::string level(1, static_cast<char>('0' + static_cast<int>(ltoOpt)));
    argStrings.push_back("--lto-O" + level);
    argStrings.push_back("--lto-CGO" + level);
  }

  for (const auto& o : sysroot->startupObjects) argStrings.push_back(o);

  for (const auto& d : sysroot->libraryDirs) argStrings.push_back(std::string("-L") + d);

  // Optional: extra library search paths from env BUCLE_LIBPATHS (semicolon-separated).
  // Concept 4.2: not the normal deployment path, but kept available for developers.
  if (const char* envLibPaths = std::getenv("BUCLE_LIBPATHS")) {
    llvm::SmallVector<llvm::StringRef, 8> splits;
    llvm::StringRef(envLibPaths).split(splits, ';', /*MaxSplit*/-1, /*KeepEmpty*/false);
    for (auto s : splits) argStrings.push_back(std::string("-L") + s.str());
  }

  for (const auto& p : objPaths)   argStrings.push_back(p);
  for (const auto& p : extraObjs)  argStrings.push_back(p);

  std::filesystem::path sysrootDir = std::filesystem::path(thisExecutableDir()) / kTargetSysrootRelDir;
  for (const auto& lib : sysroot->defaultLibs) {
    if (lib.size() > 2 && lib.compare(lib.size() - 2, 2, ".a") == 0)
      argStrings.push_back((sysrootDir / lib).string());
    else
      argStrings.push_back(std::string("-l") + lib);
  }

  // Extra default libs requested by the caller (e.g. kernel32 for HEAPTRC trace).
  for (const auto& s : extraDefaultLibs)
    if (!s.empty()) argStrings.push_back(std::string("-l") + s);

  // Optional: extra default libs via env BUCLE_DEFAULTLIBS (semicolon-separated)
  if (const char* envLibs = std::getenv("BUCLE_DEFAULTLIBS")) {
    llvm::SmallVector<llvm::StringRef, 8> splits;
    llvm::StringRef(envLibs).split(splits, ';', /*MaxSplit*/-1, /*KeepEmpty*/false);
    for (auto s : splits)
      if (!s.empty()) argStrings.push_back(std::string("-l") + s.str());
  }

  argStrings.push_back(sysroot->crtEndObject);

  llvm::SmallVector<const char*, 48> args;
  args.reserve(argStrings.size());
  for (const auto& s : argStrings) args.push_back(s.c_str()); // stable: argStrings outlives args

  if (verboseLink) {
    llvm::errs() << "bucle: link recipe:\n";
    for (const auto& s : argStrings) llvm::errs() << "  " << s << "\n";
  }

  // Driver table: MinGW (GNU-flavour) only, per DG-TC-A.
  static const lld::DriverDef drivers[] = {
    { lld::MinGW, &lld::mingw::link }
  };

  // Call LLD
  lld::Result res = lld::lldMain(args, llvm::outs(), llvm::errs(), drivers);

  if (res.retCode != 0) {
    if (!res.canRunAgain) {
      // Fatal/unrecoverable: let LLD cleanup and exit; we mirror behaviour by returning false
      // (If you prefer, you can call lld::exitLld(res.retCode); but returning false is cleaner here)
    }
    llvm::errs() << "ld.lld failed with code " << res.retCode << "\n";
    return false;
  }

  //llvm::outs() << "wrote " << exePath << "\n";
  return true;
#else
  (void)objPaths; (void)exePath; (void)extraObjs; (void)extraDefaultLibs; (void)verboseLink;
  (void)lto; (void)ltoOpt;
  return false;
#endif
}

bool optimizeAndEmit(llvm::LLVMContext& C, llvm::Module& M, const EmitOptions& opt) {
  (void)C;

  if (opt.verify) {
    if (llvm::verifyModule(M, &llvm::errs())) {
      llvm::errs() << "IR verification failed.\n";
      return false;
    }
  }

  if (!setHostModuleLayout(M, opt.opt, opt.cpuNative)) return false;
  requireUnwindTables(M);

  // BUCLE/RUNTIME-14: a program object for an LTO link. It runs the pre-link
  // pipeline rather than the per-module one - which defers the work the link
  // will do with the whole program in view - and is written as bitcode under
  // the object name the link line already expects.
  if (opt.lto != LtoMode::None) {
    if (opt.kind != EmitKind::OBJ) {
      llvm::errs() << "link-time optimization emits program objects only\n";
      return false;
    }
    const bool thin = (opt.lto == LtoMode::Thin);
    if (!stampProgramTarget(M, opt.opt, opt.cpuNative)) return false;
    runLtoPreLinkPipeline(M, opt.opt, thin);
    if (opt.verify && llvm::verifyModule(M, &llvm::errs())) {
      llvm::errs() << "IR verification failed after optimisation.\n";
      return false;
    }
    auto out = deriveOutputPath(opt.baseInput, opt.outDir, ".obj");
    if (!emitLtoBitcode(M, out, thin)) return false;
    llvm::outs() << "wrote " << out << "\n";
    return true;
  }

  // Middle-end optimisation runs ahead of the emission switch so that every
  // kind observes the same IR: `--emit ll` and `--emit bc` show what the object
  // is actually built from rather than the unoptimised lowering. O0 skips it.
  runMiddleEndPipeline(M, opt.opt);

  if (opt.verify) {
    if (llvm::verifyModule(M, &llvm::errs())) {
      llvm::errs() << "IR verification failed after optimisation.\n";
      return false;
    }
  }

  switch (opt.kind) {
    case EmitKind::LL: {
      auto out = deriveOutputPath(opt.baseInput, opt.outDir, ".ll");
      if (!emitLL(M, out)) return false;
      llvm::outs() << "wrote " << out << "\n";
      return true;
    }
    case EmitKind::BC: {
      auto out = deriveOutputPath(opt.baseInput, opt.outDir, ".bc");
      if (!emitBC(M, out)) return false;
      llvm::outs() << "wrote " << out << "\n";
      return true;
    }
    case EmitKind::OBJ: {
      auto out = deriveOutputPath(opt.baseInput, opt.outDir, ".obj");
      if (!emitOBJ(M, out, opt.opt, opt.cpuNative)) return false;
      llvm::outs() << "wrote " << out << "\n";
      return true;
    }
    case EmitKind::EXE: {
      // Compile to object first, then link via linkObjects (single-file path).
      auto obj = deriveOutputPath(opt.baseInput, opt.outDir, ".obj");
      if (!emitOBJ(M, obj, opt.opt, opt.cpuNative)) return false;

#if defined(_WIN32)
      auto exe = deriveOutputPath(opt.baseInput, opt.outDir, ".exe");
      if (linkObjects({obj}, exe, {}, {}, opt.verboseLink)) {
        llvm::outs() << "wrote " << exe << "\n";
        return true;
      } else {
        llvm::outs() << "left object at " << obj << "\n";
        return true;
      }
#else
      llvm::outs() << "EXE emission not implemented on this platform; left object at " << obj << "\n";
      return true;
#endif
    }
  }
  return false;
}

} // namespace bucle::llvmutil
