// =============================================
// File: languages\pascalli\lowering\src\lowering_registry.generated.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

// Generated composition wrapper — lowering extension registry.
// Wires the handwritten dynamic lowerer, optional Tier C dispatcher, and
// runtime registrar into the BUCLE lowering pipeline. Driven by pascalli_lower.json.
// Regenerate: bucle gen init --language pascalli

#include <bucle/langs/pascalli/lowering/lowering_registry.generated.hpp>
#include "bucle/langs/pascalli/lowering/dynamic_lowerer.hpp"
#include "bucle/langs/pascalli/lowering/runtime.hpp"
#include <bucle/compiler/dyn-lower/execution.hpp>

namespace bucle::langs::pascalli::lowering {

void registerPascalliLoweringExtensions() {
    ::bucle::lower::registerDynamicLowerer("pascalli", &pascalli_dynamic_lower);
    ::bucle::runtime::registerPascalliRuntime();
}

} // namespace bucle::langs::pascalli::lowering
