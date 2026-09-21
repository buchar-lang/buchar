// =============================================
// File: languages\buchar\fmt\include\bucle\langs\buchar\fmt\buchar_fmt_defaults.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_FMT_INCLUDE_BUCLE_LANGS_BUCHAR_FMT_BUCHAR_FMT_DEFAULTS_HPP
#define LANGUAGES_BUCHAR_FMT_INCLUDE_BUCLE_LANGS_BUCHAR_FMT_BUCHAR_FMT_DEFAULTS_HPP

#include <bucle/fmt/fmt_options.hpp>

namespace bucle { namespace langs { namespace buchar { namespace fmt { 
// Returns the compiled-in default FmtOptions for buchar.
// Sourced from manifest fmt.defaults at code-generation time.
::bucle::fmt::FmtOptions getBucharFmtDefaults();

} } } } 
#endif // LANGUAGES_BUCHAR_FMT_INCLUDE_BUCLE_LANGS_BUCHAR_FMT_BUCHAR_FMT_DEFAULTS_HPP
