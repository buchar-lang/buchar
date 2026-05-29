// =============================================
// File: include/bucle/fmt/fmt_registry.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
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

// Register a formatter for the given language key.
// Called at static-init time by the generated <lang>_fmt_init.cpp.
void registerLanguageFormatter(std::string_view lang_key, FormatterFn fn);

// Look up the formatter for a language key.
// Returns nullptr if no formatter has been registered for lang_key.
const FormatterFn* getLanguageFormatter(std::string_view lang_key);

} // namespace bucle::fmt

#endif // BUCLE_FMT_REGISTRY_HPP
