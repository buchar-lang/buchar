// =============================================
// File: src\compiler\backend\llvm\pipeline.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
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

#include <cstdlib>
#include <memory>
#include <system_error>
#include <string>
#include <vector>
#include <optional>

// --- LLD public API (must define driver set before including) ---
#define LLD_HAS_DRIVERS
#include "lld/Common/Driver.h"
#include "lld/Common/ErrorHandler.h"

// register only the COFF (Windows) driver
LLD_HAS_DRIVER(coff)

namespace bucle::llvmutil {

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

// Create a TargetMachine for the host. `O` selects the instruction-selection
// optimisation level only; the middle end is chosen separately in
// runMiddleEndPipeline.
static std::unique_ptr<llvm::TargetMachine> createHostTargetMachine(OptLevel O) {
  initTargetOnce(); // InitializeNativeTarget/AsmPrinter/AsmParser

  std::string triple = llvm::sys::getDefaultTargetTriple();

  std::string err;
  const llvm::Target* T = llvm::TargetRegistry::lookupTarget(triple, err);
  if (!T) { llvm::errs() << "lookupTarget: " << err << "\n"; return nullptr; }

  llvm::TargetOptions topts;
  auto RM = std::optional<llvm::Reloc::Model>(); // use default
  auto CGOpt = mapOptLevel(O);
  std::unique_ptr<llvm::TargetMachine> TM(
      T->createTargetMachine(llvm::Triple(triple),
                             llvm::sys::getHostCPUName().str(), // CPU
                             "",                                // features
                             topts, RM, std::nullopt, CGOpt));

  if (!TM) { llvm::errs() << "createTargetMachine failed\n"; return nullptr; }
  return TM;
}

// Stamp the host triple and data layout onto the module. Middle-end passes read
// pointer sizes and alignments off the module's data layout, so this must
// happen before any pass runs — not just before object emission, which is where
// it used to live. A side effect is that emitted .ll and .bc now carry the
// `target datalayout` / `target triple` header a real compiler emits.
std::string hostDataLayoutString() {
  std::unique_ptr<llvm::TargetMachine> TM = createHostTargetMachine(OptLevel::O0);
  if (!TM) return {};
  return TM->createDataLayout().getStringRepresentation();
}

static bool setHostModuleLayout(llvm::Module& M, OptLevel O) {
  std::unique_ptr<llvm::TargetMachine> TM = createHostTargetMachine(O);
  if (!TM) return false;
  M.setTargetTriple(llvm::Triple(llvm::sys::getDefaultTargetTriple()));
  M.setDataLayout(TM->createDataLayout());
  return true;
}

static bool emitOBJ(llvm::Module& M, const std::string& path, OptLevel O) {
  std::unique_ptr<llvm::TargetMachine> TM = createHostTargetMachine(O);
  if (!TM) return false;

  M.setTargetTriple(llvm::Triple(llvm::sys::getDefaultTargetTriple()));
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

bool linkObjects(const std::vector<std::string>& objPaths, const std::string& exePath,
                 const std::vector<std::string>& extraObjs,
                 const std::vector<std::string>& extraDefaultLibs) {
#if defined(_WIN32)
  using namespace llvm;

  // Build LLD argument vector
  llvm::SmallVector<const char*, 32> args;
  std::string outFlag = std::string("-out:") + exePath;

  args.push_back("lld-link");                 // argv[0] (ignored but required)
  args.push_back(outFlag.c_str());
  for (const auto& p : objPaths)
    args.push_back(p.c_str());               // stable: objPaths outlives args
  for (const auto& p : extraObjs)
    args.push_back(p.c_str());               // stable: extraObjs outlives args

  // Extra default libs requested by the caller (e.g. kernel32 for HEAPTRC trace).
  std::vector<std::string> callerLibFlags;
  callerLibFlags.reserve(extraDefaultLibs.size());
  for (const auto& s : extraDefaultLibs)
    if (!s.empty()) callerLibFlags.push_back(std::string("-defaultlib:") + s);
  for (const auto& f : callerLibFlags)
    args.push_back(f.c_str());               // stable: callerLibFlags outlives args

  // Basic console app + CRT for printf-family
  args.push_back("-defaultlib:msvcrt");
  args.push_back("-defaultlib:legacy_stdio_definitions");
  args.push_back("-subsystem:console");

  // Entry via C runtime (ok even if your 'main' is i32(), it just ignores argc/argv)
  // If you ever switch to a freestanding program, use "-entry:main" instead.
  args.push_back("-entry:mainCRTStartup");

  // Optional: add library search paths from env BUCLE_LIBPATHS (semicolon-separated)
  if (const char* envLibPaths = std::getenv("BUCLE_LIBPATHS")) {
    std::string paths = envLibPaths;
    llvm::SmallVector<llvm::StringRef, 8> splits;
    llvm::StringRef(paths).split(splits, ';', /*MaxSplit*/-1, /*KeepEmpty*/false);
    for (auto s : splits) {
      static thread_local std::string buf; // okay since we immediately use c_str()
      buf = std::string("-libpath:") + s.str();
      args.push_back(buf.c_str());
    }
  }

  // Optional: extra default libs via env BUCLE_DEFAULTLIBS (semicolon-separated)
  if (const char* envLibs = std::getenv("BUCLE_DEFAULTLIBS")) {
    std::string libs = envLibs;
    llvm::SmallVector<llvm::StringRef, 8> splits;
    llvm::StringRef(libs).split(splits, ';', /*MaxSplit*/-1, /*KeepEmpty*/false);
    // keep stable storage for c_str()
    static thread_local std::vector<std::string> libFlags;
    libFlags.clear();
    for (auto s : splits) {
      if (s.empty()) continue;
      libFlags.push_back(std::string("-defaultlib:") + s.str());
    }
    for (auto& f : libFlags) args.push_back(f.c_str());
  }

  // Driver table: COFF only (faster + avoids pulling other drivers)
  static const lld::DriverDef drivers[] = {
    { lld::WinLink, &lld::coff::link }
  };

  // Call LLD
  lld::Result res = lld::lldMain(args, llvm::outs(), llvm::errs(), drivers);

  if (res.retCode != 0) {
    if (!res.canRunAgain) {
      // Fatal/unrecoverable: let LLD cleanup and exit; we mirror behaviour by returning false
      // (If you prefer, you can call lld::exitLld(res.retCode); but returning false is cleaner here)
    }
    llvm::errs() << "lld-link failed with code " << res.retCode << "\n";
    return false;
  }

  //llvm::outs() << "wrote " << exePath << "\n";
  return true;
#else
  (void)objPaths; (void)exePath; (void)extraObjs; (void)extraDefaultLibs;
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

  // Middle-end optimisation runs ahead of the emission switch so that every
  // kind observes the same IR: `--emit ll` and `--emit bc` show what the object
  // is actually built from rather than the unoptimised lowering. O0 skips it.
  if (!setHostModuleLayout(M, opt.opt)) return false;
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
      if (!emitOBJ(M, out, opt.opt)) return false;
      llvm::outs() << "wrote " << out << "\n";
      return true;
    }
    case EmitKind::EXE: {
      // Compile to object first, then link via linkObjects (single-file path).
      auto obj = deriveOutputPath(opt.baseInput, opt.outDir, ".obj");
      if (!emitOBJ(M, obj, opt.opt)) return false;

#if defined(_WIN32)
      auto exe = deriveOutputPath(opt.baseInput, opt.outDir, ".exe");
      if (linkObjects({obj}, exe)) {
        llvm::outs() << "wrote " << exe << "\n";
        return true;
      } else {
        llvm::outs() << "left object at " << obj
                     << " (set LLD_LINK to lld-link.exe to auto-link)\n";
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