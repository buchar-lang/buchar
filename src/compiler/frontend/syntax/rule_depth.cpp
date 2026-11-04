// =============================================
// File: src\compiler\frontend\syntax\rule_depth.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/frontend/syntax/rule_depth.hpp>

namespace bucle::syntax {

std::string rule_depth_message() {
    return "Nesting too deep: the parser reached its limit of " +
           std::to_string(kRuleDepthLimit) + " nested rules.";
}

} // namespace bucle::syntax
