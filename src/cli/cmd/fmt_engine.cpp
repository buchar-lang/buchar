// =============================================
// File: src/cli/cmd/fmt_engine.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/cli/cmd/fmt_engine.hpp>

#include <bucle/fmt/comment_map.hpp>
#include <bucle/fmt/fmt_registry.hpp>
#include <bucle/fmt/fmt_result.hpp>

#include <bucle/compiler/frontend/lang/provider_registry.hpp>
#include <bucle/compiler/frontend/lang/language_init.hpp>

#include <filesystem>
#include <fstream>
#include <iostream>
#include <sstream>
#include <string>

namespace fs = std::filesystem;

namespace bucle::cli::cmd {

namespace {

// Read entire file into a string.
static bool read_file(const fs::path& path, std::string& out, std::string* err) {
    std::ifstream in(path, std::ios::binary);
    if (!in) {
        if (err) *err = "cannot open file: " + path.string();
        return false;
    }
    std::ostringstream ss;
    ss << in.rdbuf();
    out = ss.str();
    return true;
}

// Safe in-place write: write to <path>.fmt.tmp then rename on success.
static bool write_in_place(const fs::path& path,
                            const std::string& content,
                            std::string* err) {
    const fs::path tmp = fs::path(path.string() + ".fmt.tmp");
    {
        std::ofstream out(tmp, std::ios::binary | std::ios::trunc);
        if (!out) {
            if (err) *err = "cannot write temporary file: " + tmp.string();
            return false;
        }
        out << content;
        if (!out) {
            if (err) *err = "write error: " + tmp.string();
            return false;
        }
    }
    std::error_code ec;
    fs::rename(tmp, path, ec);
    if (ec) {
        fs::remove(tmp, ec);
        if (err) *err = "rename failed for " + path.string();
        return false;
    }
    return true;
}

// Very minimal unified-diff output (context-free line diff for --print-diff).
static void print_diff(const std::string& original,
                        const std::string& formatted,
                        const std::string& filename) {
    // Split into lines.
    auto split = [](const std::string& s) {
        std::vector<std::string> lines;
        std::istringstream ss(s);
        std::string line;
        while (std::getline(ss, line))
            lines.push_back(line);
        return lines;
    };
    const auto lhs = split(original);
    const auto rhs = split(formatted);

    std::cout << "--- " << filename << " (original)\n";
    std::cout << "+++ " << filename << " (formatted)\n";

    // Simple line-by-line output; no LCS algorithm — sufficient for diagnostics.
    const std::size_t maxLines = std::max(lhs.size(), rhs.size());
    for (std::size_t i = 0; i < maxLines; ++i) {
        const bool hasL = i < lhs.size();
        const bool hasR = i < rhs.size();
        if (hasL && hasR && lhs[i] == rhs[i]) {
            std::cout << " " << lhs[i] << "\n";
        } else {
            if (hasL) std::cout << "-" << lhs[i] << "\n";
            if (hasR) std::cout << "+" << rhs[i] << "\n";
        }
    }
}

// Format a single file.  Returns 0 on success, 1 if --check and would change,
// 3 on parse failure, 4 on formatter error, 2 on configuration error.
static int format_one(const std::string& file_path,
                       const FmtCmdOptions& opt,
                       const ::bucle::fmt::FormatterFn& formatter_fn) {
    // Get the language provider (needed for LexerSpec and hardcoded parse).
    ::bucle::lang::initLanguage(opt.language);
    auto provider = ::bucle::lang::ProviderRegistry::instance().make(opt.language);
    if (!provider) {
        std::cerr << "error: no language provider for '" << opt.language << "'\n";
        return 2;
    }

    std::string original;
    std::string readErr;
    if (!read_file(file_path, original, &readErr)) {
        std::cerr << "error: " << readErr << "\n";
        return 2;
    }

    // 1. Build CommentMap via trivia-preservation lex pass.
    const ::bucle::fmt::CommentMap comments =
        ::bucle::fmt::build_comment_map(file_path, provider->lexer_spec());

    // 2. Parse via hardcoded parser.
    std::unique_ptr<::bucle::ast::BaseASTNode> root;
    if (!provider->parse_file_with_spec(file_path, root, provider->lexer_spec())) {
        std::cerr << "error: failed to parse '" << file_path << "'\n";
        return 3;
    }
    if (!root) {
        std::cerr << "error: parse returned null root for '" << file_path << "'\n";
        return 3;
    }

    // 3. Format into an in-memory buffer.
    std::ostringstream buf;
    ::bucle::fmt::FmtResult result;
    if (!formatter_fn(*root, comments, opt.style, buf, result)) {
        for (const auto& d : result.diagnostics)
            std::cerr << "fmt error: " << d << "\n";
        return 4;
    }
    const std::string formatted = buf.str();
    if (formatted.empty() &&
        original.find_first_not_of(" \t\r\n") != std::string::npos) {
        std::cerr << "error: formatter produced empty output for non-empty source '"
                  << file_path << "' (parser may have returned a partial root)\n";
        return 3;
    }

    // 4. Handle output modes.
    if (opt.check_only || opt.print_diff || opt.in_place) {
        const bool changed = (original != formatted);

        if (opt.print_diff && changed)
            print_diff(original, formatted, file_path);

        if (opt.check_only)
            return changed ? 1 : 0;

        if (opt.in_place && changed) {
            std::string writeErr;
            if (!write_in_place(file_path, formatted, &writeErr)) {
                std::cerr << "error: " << writeErr << "\n";
                return 4;
            }
            if (opt.verbosity > 0)
                std::cout << "formatted: " << file_path << "\n";
        }
    } else {
        // Default: write to stdout.
        std::cout << formatted;
    }

    return 0;
}

} // namespace

int run_fmt(const FmtCmdOptions& opt) {
    if (opt.language.empty()) {
        std::cerr << "error: --language is required\n";
        return 2;
    }
    if (opt.files.empty()) {
        std::cerr << "error: at least one source file is required\n";
        return 2;
    }

    // Look up the formatter.
    const ::bucle::fmt::FormatterFn* fn = ::bucle::fmt::getLanguageFormatter(opt.language);
    if (!fn) {
        std::cerr << "error: no formatter registered for '" << opt.language << "'\n";
        std::cerr << "       (run 'bucle gen --language " << opt.language
                  << " --fmt on' and rebuild to generate one)\n";
        return 2;
    }

    int worst = 0;
    for (const auto& file : opt.files) {
        const int rc = format_one(file, opt, *fn);
        if (rc > worst) worst = rc;
        // In check mode accumulate; in all other modes first error is fatal.
        if (!opt.check_only && rc > 1)
            return rc;
    }
    return worst;
}

} // namespace bucle::cli::cmd
