// =============================================
// File: include\bucle\compiler\frontend\syntax\rule_depth.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SYNTAX_RULE_DEPTH_HPP
#define BUCLE_SYNTAX_RULE_DEPTH_HPP

// How deeply rules may nest while a program is parsed (BUCLE/PARSER-2). Both
// parsers enter a rule by a native call, so nesting is bounded by the stack.
// The dynamic CodeParser and a generated parser test the same limit on rule
// entry, before the rule is pushed, and report it with the same text, so a
// program too deep for one mode is too deep for the other. Reaching it ends
// the parse: no recover(...) handler resumes after it.

#include <string>

namespace bucle::syntax {

// Rules on the stack when one more may not be entered. Under the compiler's
// 8 MiB stack, with no limit, the dynamic parser overflowed at about 10,300
// nested rules (about 800 bytes a level) and a generated parser at about
// 33,000 (about 250 bytes), in each of the three languages alike. The limit
// sits at a quarter of the lower figure; see the BUCLE/PARSER-2 log.
inline constexpr int kRuleDepthLimit = 2500;

// The diagnostic both parsers print at the token where the limit is reached.
std::string rule_depth_message();

} // namespace bucle::syntax

#endif // BUCLE_SYNTAX_RULE_DEPTH_HPP
