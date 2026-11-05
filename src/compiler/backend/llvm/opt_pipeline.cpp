// =============================================
// File: src\compiler\backend\llvm\opt_pipeline.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/backend/llvm/opt_pipeline.hpp>

#include <bucle/compiler/backend/llvm/libm_fold.hpp>

#include <llvm/ADT/STLFunctionalExtras.h>
#include <llvm/Analysis/CGSCCPassManager.h>
#include <llvm/Analysis/LoopAnalysisManager.h>
#include <llvm/IR/Function.h>
#include <llvm/IR/Module.h>
#include <llvm/IR/PassManager.h>
#include <llvm/MC/TargetRegistry.h>
#include <llvm/Pass.h>
#include <llvm/Passes/OptimizationLevel.h>
#include <llvm/Passes/PassBuilder.h>
#include <llvm/Support/CodeGen.h>
#include <llvm/Support/CommandLine.h>
#include <llvm/Support/raw_ostream.h>
#include <llvm/Target/TargetMachine.h>
#include <llvm/Target/TargetOptions.h>
#include <llvm/TargetParser/Host.h>
#include <llvm/Transforms/Scalar/EarlyCSE.h>
#include <llvm/Transforms/Scalar/InductiveRangeCheckElimination.h>
#include <llvm/Transforms/Scalar/LICM.h>
#include <llvm/Transforms/Scalar/LoopPassManager.h>
#include <llvm/Transforms/Scalar/LoopRotation.h>

#include <cstdint>
#include <memory>
#include <optional>
#include <string>
#include <utility>

namespace bucle::llvmutil {

namespace {

// Portable default CPU baseline (BUCLE/TOOLCHAIN DG-TC-B), matching the
// AVX2+FMA baseline BUCLE/RUNTIME-7H already builds the numeric fragments at
// (DG-RT-G). `--cpu native` opts into `getHostCPUName()` instead. It lives here
// rather than beside instruction selection in pipeline.cpp because the middle
// end tunes for it on the JIT path too (BUCLE/OPT-2), and the JIT must not
// link the LLD driver pipeline.cpp pulls in.
constexpr const char* kProgramCpuBaseline = "x86-64-v3";

// BUCHAR/6-8 (DG-6-8-A): inductive range check elimination at -O2 and above.
// A bounds check against an extent the loop bound does not determine - the
// second axis of a 2-D stencil - survives LLVM's default pipeline and keeps the
// loop scalar. IRCE splits such a loop into a main loop whose iterations
// provably pass every check, run without them, and checked pre- and post-loops
// for the rest, so a failing access still fails at the same iteration.
//
// It runs at the peephole extension point because that is the only one where
// the checks still read `i < extent`: later, IndVarSimplify has rewritten them
// to `i == bound`, which IRCE does not recognise. The early loops are not yet
// rotated there, and IRCE parses only a rotated loop, hence LoopRotate first.
//
// IRCE's profitability estimate is static, and it refuses the outer loop of a
// nest whose checks sit in the inner one; the outer index's checks then stay in
// the inner loop and keep it scalar. The estimate is a process-wide option
// only, so it is switched off once, here, for every pipeline this process runs.
//
// BUCLE/OPT-5: IRCE skips the first peephole round of each pipeline. That round
// is the module's global cleanup, which runs before the inliner: the checks
// still sit in the runtime's accessor calls, and IRCE takes an inner loop's
// entry guard for the outer loop's only check. In a triangular nest,
// `for k: for j in range(k + 1, n)`, the guard `k + 1 < n` is one, so the outer
// loop is split by it and loses it, and once the checks are inlined the inner
// loop's start can no longer be proved below its bound. The rounds after
// inlining see every check and split the inner loop first.
//
// Those rounds come before the pipeline's own LICM, so a bound read from an
// array's header, `range(a.dimensions(0))`, is still reloaded in the latch and
// is not invariant to IRCE. LICM hoists it and EarlyCSE merges it with the
// entry guard's read of the same field, which is what lets IRCE prove the loop
// is entered below its bound.
void skipRangeCheckProfitability() {
  static const bool skipped = [] {
    auto& options = llvm::cl::getRegisteredOptions();
    auto it = options.find("irce-skip-profitability-checks");
    if (it == options.end()) return false;
    return !it->second->addOccurrence(0, it->first, "true");
  }();
  (void)skipped;
}

void registerRangeCheckElimination(llvm::PassBuilder& PB) {
  skipRangeCheckProfitability();
  PB.registerPeepholeEPCallback(
      [beforeInlining = true](llvm::FunctionPassManager& FPM,
                              llvm::OptimizationLevel level) mutable {
        if (level.getSpeedupLevel() < 2) return;
        if (beforeInlining) {
          beforeInlining = false;
          return;
        }
        llvm::LoopPassManager LPM;
        LPM.addPass(llvm::LoopRotatePass());
        LPM.addPass(llvm::LICMPass(llvm::LICMOptions()));
        FPM.addPass(llvm::createFunctionToLoopPassAdaptor(
            std::move(LPM), /*UseMemorySSA=*/true));
        FPM.addPass(llvm::EarlyCSEPass(/*UseMemorySSA=*/true));
        FPM.addPass(llvm::IRCEPass());
      });
}

// BUCLE/LIBM-FOLD: fold a bucle_libm_* call on constant arguments with the
// program's own library (libm_fold.hpp). The peephole extension point runs
// after every InstCombine of the function simplification pipeline, which is
// inside the CGSCC inliner's walk: a constant that only reaches the call once
// its caller is inlined - `trig(0.7)` - is there when the pass runs, and the
// InstCombine that follows propagates the folded value onwards. Every pipeline
// this file builds registers it, so the emission path, the JIT and the LTO
// pre-link agree; -O 0 folds nothing, as it optimizes nothing.
void registerLibmFold(llvm::PassBuilder& PB) {
  PB.registerPeepholeEPCallback(
      [](llvm::FunctionPassManager& FPM, llvm::OptimizationLevel level) {
        if (level == llvm::OptimizationLevel::O0) return;
        FPM.addPass(LibmFoldPass());
      });
}

// std::nullopt means "run no middle end at all". LLVM's
// buildPerModuleDefaultPipeline rejects OptimizationLevel::O0, so O0 must be
// answered by skipping the run rather than by requesting an empty pipeline.
std::optional<llvm::OptimizationLevel> mapMiddleEndOptLevel(OptLevel optLevel) {
  switch (optLevel) {
    case OptLevel::O0: return std::nullopt;
    case OptLevel::O1: return llvm::OptimizationLevel::O1;
    case OptLevel::O2: return llvm::OptimizationLevel::O2;
    case OptLevel::O3: return llvm::OptimizationLevel::O3;
  }
  return llvm::OptimizationLevel::O2;
}

// BUCLE/OPT-2 (DG-OPT-2-A): the middle end's cost model. Without a
// TargetMachine, PassBuilder answers every target query generically - no
// vector registers worth using - so both vectorizers decline almost every
// candidate. Only target transform info reads this machine; the module's data
// layout is already stamped, and instruction selection builds its own.
std::unique_ptr<llvm::TargetMachine> createMiddleEndTargetMachine(
    const llvm::Module& M, const std::string& cpu) {
  std::string err;
  const llvm::Target* T =
      llvm::TargetRegistry::lookupTarget(M.getTargetTriple(), err);
  if (!T) {
    llvm::errs() << "middle end: lookupTarget: " << err << "\n";
    return nullptr;
  }
  std::unique_ptr<llvm::TargetMachine> TM(T->createTargetMachine(
      M.getTargetTriple(), cpu, "", llvm::TargetOptions(), std::nullopt));
  if (!TM) llvm::errs() << "middle end: createTargetMachine failed\n";
  return TM;
}

// Every pipeline this file runs is built here, so that the per-module, JIT and
// LTO pre-link pipelines see one target and one set of tuning options.
//
// The four analysis managers and their cross-registration are the standard
// new-pass-manager setup: each tier caches analyses at its own granularity,
// and crossRegisterProxies lets a pass at one tier reach the others' results
// (a function pass asking for a module analysis, say).
bool runPipeline(
    llvm::Module& M, const std::string& cpu,
    std::optional<llvm::OptimizationLevel> level,
    llvm::function_ref<llvm::ModulePassManager(llvm::PassBuilder&)> build) {
  std::unique_ptr<llvm::TargetMachine> TM = createMiddleEndTargetMachine(M, cpu);
  if (!TM) return false;

  // Loop and SLP vectorization at -O2 and above, as clang enables them.
  // PassBuilder's own default leaves SLP off, which kept `nbody`'s x/y/z
  // arithmetic scalar whatever the target.
  const bool vectorize = level && level->getSpeedupLevel() >= 2;
  llvm::PipelineTuningOptions PTO;
  PTO.LoopVectorization = vectorize;
  PTO.SLPVectorization = vectorize;

  llvm::LoopAnalysisManager LAM;
  llvm::FunctionAnalysisManager FAM;
  llvm::CGSCCAnalysisManager CGAM;
  llvm::ModuleAnalysisManager MAM;

  llvm::PassBuilder PB(TM.get(), PTO);
  PB.registerModuleAnalyses(MAM);
  PB.registerCGSCCAnalyses(CGAM);
  PB.registerFunctionAnalyses(FAM);
  PB.registerLoopAnalyses(LAM);
  PB.crossRegisterProxies(LAM, FAM, CGAM, MAM);

  registerRangeCheckElimination(PB);
  registerLibmFold(PB);
  llvm::ModulePassManager MPM = build(PB);
  MPM.run(M, MAM);
  return true;
}

} // namespace

std::string programCpuName(bool cpuNative) {
  return cpuNative ? llvm::sys::getHostCPUName().str() : kProgramCpuBaseline;
}

bool runMiddleEndPipeline(llvm::Module& M, OptLevel optLevel,
                          const std::string& cpu) {
  const std::optional<llvm::OptimizationLevel> level =
      mapMiddleEndOptLevel(optLevel);
  if (!level) return true;

  return runPipeline(M, cpu, level, [&](llvm::PassBuilder& PB) {
    return PB.buildPerModuleDefaultPipeline(*level);
  });
}

void requireUnwindTables(llvm::Module& M) {
  // The module flag is what Function::createWithDefaultAttr reads, so a
  // function a pass creates after this point carries the attribute too. Set
  // rather than added: Module::setUwtable adds, and a module that linked a
  // clang fragment already carries the flag, which a second copy makes invalid.
  M.setModuleFlag(llvm::Module::Max, "uwtable",
                  static_cast<uint32_t>(llvm::UWTableKind::Async));
  for (llvm::Function& F : M) {
    if (F.isDeclaration()) continue;
    F.setUWTableKind(llvm::UWTableKind::Async);
  }
}

bool runLtoPreLinkPipeline(llvm::Module& M, OptLevel optLevel, bool thin,
                           const std::string& cpu) {
  const std::optional<llvm::OptimizationLevel> level =
      mapMiddleEndOptLevel(optLevel);

  // The pre-link half tunes for the CPU the stamped function attributes name,
  // as clang's does; the vectorizers themselves wait for the link-time half,
  // which LLD runs with that target. Range checks are eliminated here, in the
  // pre-link half, because the link-time half is LLD's pipeline and takes no
  // extension.
  const llvm::ThinOrFullLTOPhase phase = thin
      ? llvm::ThinOrFullLTOPhase::ThinLTOPreLink
      : llvm::ThinOrFullLTOPhase::FullLTOPreLink;
  return runPipeline(M, cpu, level, [&](llvm::PassBuilder& PB) {
    return !level ? PB.buildO0DefaultPipeline(llvm::OptimizationLevel::O0, phase)
           : thin ? PB.buildThinLTOPreLinkDefaultPipeline(*level)
                  : PB.buildLTOPreLinkDefaultPipeline(*level);
  });
}

} // namespace bucle::llvmutil
