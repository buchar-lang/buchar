// =============================================
// File: include\bucle\lang\provider.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/frontend/lang/provider.hpp>

namespace bucle::lang {

// Optional manifest (dynamic providers can override).
// Uses the project JSON wrapper type to avoid direct dependency on nlohmann in this header.
std::optional<bucle::util::json::Json> Provider::manifest() const 
{
     return std::nullopt; 
}


// Dynamic parser path (DK): return a CodeParser instance if supported, otherwise nullptr.
// It's OK for hardcoded-only providers to return nullptr.
std::unique_ptr<bucle::parser::CodeParser> Provider::make_parser() const 
{ 
    return {}; 
}

// Hardcoded parser path (single-language CLIs). Default = unsupported (false).
bool Provider::parse_file(const std::string& /*path*/,
                        std::unique_ptr<bucle::ast::BaseASTNode>& /*outRoot*/) const
{ 
    return false; 
}

  // Optional variant using the exact LexerSpec (when the hardcoded parser supports it).
bool Provider::parse_file_with_spec(const std::string& path,
                                    std::unique_ptr<bucle::ast::BaseASTNode>& outRoot,
                                    const bucle::lex::LexerSpec& spec) const
{ 
    return parse_file(path, outRoot); 
}

bool Provider::parse_file_observed(const std::string& /*path*/,
                                   std::unique_ptr<bucle::ast::BaseASTNode>& /*outRoot*/,
                                   const bucle::lex::LexerSpec& /*spec*/,
                                   const bucle::syntax::SnippetObserver& /*onSnippet*/) const
{
    return false;
}


} // namespace bucle::lang