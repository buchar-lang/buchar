// =============================================
// File: src\compiler\backend\llvm\opt_pipeline.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/backend/llvm/opt_pipeline.hpp>

#include <llvm/Analysis/CGSCCPassManager.h>
#include <llvm/Analysis/LoopAnalysisManager.h>
#include <llvm/IR/Function.h>
#include <llvm/IR/Module.h>
#include <llvm/IR/PassManager.h>
#include <llvm/Pass.h>
#include <llvm/Passes/OptimizationLevel.h>
#include <llvm/Passes/PassBuilder.h>
#include <llvm/Support/CodeGen.h>
#include <llvm/Support/CommandLine.h>
#include <llvm/Transforms/Scalar/InductiveRangeCheckElimination.h>
#include <llvm/Transforms/Scalar/LoopPassManager.h>
#include <llvm/Transforms/Scalar/LoopRotation.h>

#include <cstdint>
#include <optional>

namespace bucle::llvmutil {

namespace {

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
      [](llvm::FunctionPassManager& FPM, llvm::OptimizationLevel level) {
        if (level.getSpeedupLevel() < 2) return;
        FPM.addPass(
            llvm::createFunctionToLoopPassAdaptor(llvm::LoopRotatePass()));
        FPM.addPass(llvm::IRCEPass());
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

} // namespace

void runMiddleEndPipeline(llvm::Module& M, OptLevel optLevel) {
  const std::optional<llvm::OptimizationLevel> level =
      mapMiddleEndOptLevel(optLevel);
  if (!level) return;

  // The four analysis managers and their cross-registration are the standard
  // new-pass-manager setup: each tier caches analyses at its own granularity,
  // and crossRegisterProxies lets a pass at one tier reach the others'
  // results (a function pass asking for a module analysis, say).
  llvm::LoopAnalysisManager LAM;
  llvm::FunctionAnalysisManager FAM;
  llvm::CGSCCAnalysisManager CGAM;
  llvm::ModuleAnalysisManager MAM;

  llvm::PassBuilder PB;
  PB.registerModuleAnalyses(MAM);
  PB.registerCGSCCAnalyses(CGAM);
  PB.registerFunctionAnalyses(FAM);
  PB.registerLoopAnalyses(LAM);
  PB.crossRegisterProxies(LAM, FAM, CGAM, MAM);

  // No TargetMachine is supplied, so target transform info stays generic. The
  // ahead-of-time and JIT paths therefore optimise identically, which keeps
  // `bucle run` and `bucle compile` equivalent; target-specific tuning belongs
  // to instruction selection, which does have the TargetMachine.
  registerRangeCheckElimination(PB);
  llvm::ModulePassManager MPM = PB.buildPerModuleDefaultPipeline(*level);
  MPM.run(M, MAM);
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

void runLtoPreLinkPipeline(llvm::Module& M, OptLevel optLevel, bool thin) {
  const std::optional<llvm::OptimizationLevel> level =
      mapMiddleEndOptLevel(optLevel);

  llvm::LoopAnalysisManager LAM;
  llvm::FunctionAnalysisManager FAM;
  llvm::CGSCCAnalysisManager CGAM;
  llvm::ModuleAnalysisManager MAM;

  llvm::PassBuilder PB;
  PB.registerModuleAnalyses(MAM);
  PB.registerCGSCCAnalyses(CGAM);
  PB.registerFunctionAnalyses(FAM);
  PB.registerLoopAnalyses(LAM);
  PB.crossRegisterProxies(LAM, FAM, CGAM, MAM);

  // No TargetMachine, for the reason runMiddleEndPipeline gives: the pre-link
  // half stays target-generic, and the link-time half - which LLD runs with the
  // target machine the stamped function attributes describe - is where target
  // tuning happens. Range checks are eliminated here, in the pre-link half,
  // because the link-time half is LLD's pipeline and takes no extension.
  registerRangeCheckElimination(PB);
  const llvm::ThinOrFullLTOPhase phase = thin
      ? llvm::ThinOrFullLTOPhase::ThinLTOPreLink
      : llvm::ThinOrFullLTOPhase::FullLTOPreLink;
  llvm::ModulePassManager MPM =
      !level ? PB.buildO0DefaultPipeline(llvm::OptimizationLevel::O0, phase)
      : thin ? PB.buildThinLTOPreLinkDefaultPipeline(*level)
             : PB.buildLTOPreLinkDefaultPipeline(*level);
  MPM.run(M, MAM);
}

} // namespace bucle::llvmutil
