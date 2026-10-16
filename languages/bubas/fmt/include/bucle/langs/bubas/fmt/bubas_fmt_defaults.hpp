// =============================================
// File: languages\bubas\fmt\include\bucle\langs\bubas\fmt\bubas_fmt_defaults.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS's Ultrasimple BUCLE Applied Syntax

#ifndef LANGUAGES_BUBAS_FMT_INCLUDE_BUCLE_LANGS_BUBAS_FMT_BUBAS_FMT_DEFAULTS_HPP
#define LANGUAGES_BUBAS_FMT_INCLUDE_BUCLE_LANGS_BUBAS_FMT_BUBAS_FMT_DEFAULTS_HPP

#include <bucle/fmt/fmt_options.hpp>

namespace bucle { namespace langs { namespace bubas { namespace fmt { 
// Returns the compiled-in default FmtOptions for bubas.
// Sourced from manifest fmt.defaults at code-generation time.
::bucle::fmt::FmtOptions getBubasFmtDefaults();

} } } } 
#endif // LANGUAGES_BUBAS_FMT_INCLUDE_BUCLE_LANGS_BUBAS_FMT_BUBAS_FMT_DEFAULTS_HPP
