// =============================================
// File: src\tools\bglab\lab\grammar_sets.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BGLAB_LAB_GRAMMAR_SETS_HPP
#define BGLAB_LAB_GRAMMAR_SETS_HPP

#include <cstddef>
#include <string>

#include "grammar_session.hpp"

namespace bglab {

// The table a student builds by hand (CLI/BUCLE-LAB-4, DG-BUCLE-LAB-4-B), from
// the FIRST solver both parsers share: every rule's FIRST and FOLLOW and
// whether it can be empty, then every fork - a choice between alternatives,
// or whether to enter, repeat or leave a bracket - with what each branch can
// begin with. A branch that can be empty begins with whatever follows its
// rule. A fork is LL(1) when no token begins two branches; every fork that is
// not ends the report as a `<grammar>:<line>:<col>: warning:` line. Rules come
// in the order a walk from <start> first meets them.
std::string render_sets(const GrammarSession& grammar, std::size_t* conflicts);

} // namespace bglab

#endif // BGLAB_LAB_GRAMMAR_SETS_HPP
