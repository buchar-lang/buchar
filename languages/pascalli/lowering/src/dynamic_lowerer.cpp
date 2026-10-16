// =============================================
// File: languages\pascalli\lowering\src\dynamic_lowerer.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/lowering/dynamic_lowerer.hpp>

#include <bucle/compiler/dyn-lower/interpreter.hpp>
#include <bucle/compiler/dyn-lower/context.hpp>
#include <bucle/compiler/dyn-lower/execution.hpp>
#include <bucle/compiler/dyn-lower/package.hpp>
#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/bir/module.hpp>

namespace bucle::langs::pascalli::lowering {

bool pascalli_dynamic_lower(const ::bucle::ast::BaseASTNode& root,
                             const ::bucle::sem::Context& sem,
                             ::bucle::bir::Module& out,
                             const ::bucle::lower::LoweringPackage& package,
                             std::string& err) {
  ::bucle::lower::LoweringContext C(out, &sem);
  C.sourcePath = package.sourcePath;
  ::bucle::lower::LoweringInterpreter interp(C, package);
  return interp.lower(root, err);
}

} // namespace bucle::langs::pascalli::lowering
