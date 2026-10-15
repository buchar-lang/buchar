// =============================================
// File: languages\pascalli\fmt\src\pascalli_fmt_defaults.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/fmt/pascalli_fmt_defaults.hpp>

namespace bucle { namespace langs { namespace pascalli { namespace fmt { 
::bucle::fmt::FmtOptions getPascalliFmtDefaults() {
    ::bucle::fmt::FmtOptions opts;
    opts.indent_width     = 2;
    opts.use_tabs         = false;
    opts.keyword_case     = ::bucle::fmt::KeywordCase::Lower;
    opts.max_line_width   = 100;
    opts.trailing_newline = false;
    return opts;
}

} } } } 