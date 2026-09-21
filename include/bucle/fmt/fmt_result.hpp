// =============================================
// File: include/bucle/fmt/fmt_result.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_FMT_RESULT_HPP
#define BUCLE_FMT_RESULT_HPP

#include <string>
#include <vector>

namespace bucle::fmt {

struct FmtResult {
    bool ok = true;
    std::vector<std::string> diagnostics;

    void error(std::string msg) {
        ok = false;
        diagnostics.push_back(std::move(msg));
    }
};

} // namespace bucle::fmt

#endif // BUCLE_FMT_RESULT_HPP
