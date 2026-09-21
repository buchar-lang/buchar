// =============================================
// File: include/bucle/fmt/fmt_options.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_FMT_OPTIONS_HPP
#define BUCLE_FMT_OPTIONS_HPP

namespace bucle::fmt {

enum class KeywordCase { Lower, Upper, Preserve };

struct FmtOptions {
    int         indent_width     = 2;
    bool        use_tabs         = false;
    KeywordCase keyword_case     = KeywordCase::Lower;
    int         max_line_width   = 0;    // 0 = no limit
    bool        trailing_newline = true;
};

} // namespace bucle::fmt

#endif // BUCLE_FMT_OPTIONS_HPP
