// =============================================
// File: languages\bubas\fmt\src\bubas_fmt_defaults.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS's Ultrasimple BUCLE Applied Syntax

#include <bucle/langs/bubas/fmt/bubas_fmt_defaults.hpp>

namespace bucle { namespace langs { namespace bubas { namespace fmt { 
::bucle::fmt::FmtOptions getBubasFmtDefaults() {
    ::bucle::fmt::FmtOptions opts;
    opts.indent_width     = 2;
    opts.use_tabs         = false;
    opts.keyword_case     = ::bucle::fmt::KeywordCase::Upper;
    opts.max_line_width   = 100;
    opts.trailing_newline = false;
    return opts;
}

} } } } 