// =============================================
// File: include/bucle/fmt/fmt_registry.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_FMT_REGISTRY_HPP
#define BUCLE_FMT_REGISTRY_HPP

#include <functional>
#include <iosfwd>
#include <string>
#include <string_view>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/fmt/comment_map.hpp>
#include <bucle/fmt/fmt_options.hpp>
#include <bucle/fmt/fmt_result.hpp>

namespace bucle::fmt {

// Signature of a language formatter function.
// The generated <lang>_fmt_init.cpp registers a lambda that delegates to
// Generated<Lang>Formatter::format(), which owns the per-node dispatch.
using FormatterFn = std::function<bool(
    const ::bucle::ast::BaseASTNode& root,
    const CommentMap&                comments,
    const FmtOptions&                opts,
    std::ostream&                    out,
    FmtResult&                       result)>;

// Signature of a language defaults function.
// Returns compiled-in style defaults for the language (e.g. keywordCase Upper for BUBAS).
using DefaultsFn = std::function<FmtOptions()>;

// Register a formatter for the given language key.
// Called at static-init time by the generated <lang>_fmt_init.cpp.
void registerLanguageFormatter(std::string_view lang_key, FormatterFn fn);

// Register compiled-in style defaults for the given language key.
// Called at static-init time by the generated <lang>_fmt_init.cpp.
void registerLanguageFormatterDefaults(std::string_view lang_key, DefaultsFn fn);

// Look up the formatter for a language key.
// Returns nullptr if no formatter has been registered for lang_key.
const FormatterFn* getLanguageFormatter(std::string_view lang_key);

// Look up the compiled-in defaults for a language key.
// Returns nullptr if no defaults have been registered for lang_key.
const DefaultsFn* getLanguageFormatterDefaults(std::string_view lang_key);

} // namespace bucle::fmt

#endif // BUCLE_FMT_REGISTRY_HPP
