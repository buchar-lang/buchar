// =============================================
// File: languages\buchar\fmt\src\buchar_fmt_defaults.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/fmt/buchar_fmt_defaults.hpp>

namespace bucle { namespace langs { namespace buchar { namespace fmt { 
::bucle::fmt::FmtOptions getBucharFmtDefaults() {
    ::bucle::fmt::FmtOptions opts;
    opts.indent_width     = 4;
    opts.use_tabs         = false;
    opts.keyword_case     = ::bucle::fmt::KeywordCase::Lower;
    opts.max_line_width   = 100;
    opts.trailing_newline = false;
    return opts;
}

} } } } 