// =============================================
// File: languages\pascalli\fmt\include\bucle\langs\pascalli\fmt\pascalli_fmt_defaults.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef LANGUAGES_PASCALLI_FMT_INCLUDE_BUCLE_LANGS_PASCALLI_FMT_PASCALLI_FMT_DEFAULTS_HPP
#define LANGUAGES_PASCALLI_FMT_INCLUDE_BUCLE_LANGS_PASCALLI_FMT_PASCALLI_FMT_DEFAULTS_HPP

#include <bucle/fmt/fmt_options.hpp>

namespace bucle { namespace langs { namespace pascalli { namespace fmt { 
// Returns the compiled-in default FmtOptions for pascalli.
// Sourced from manifest fmt.defaults at code-generation time.
::bucle::fmt::FmtOptions getPascalliFmtDefaults();

} } } } 
#endif // LANGUAGES_PASCALLI_FMT_INCLUDE_BUCLE_LANGS_PASCALLI_FMT_PASCALLI_FMT_DEFAULTS_HPP
