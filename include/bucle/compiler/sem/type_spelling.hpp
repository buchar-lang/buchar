// =============================================
// File: include\bucle\sem\type_spelling.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SEM_TYPE_SPELLING_HPP
#define BUCLE_SEM_TYPE_SPELLING_HPP

#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/sem/type.hpp>

#include <string>

namespace bucle::sem {

// A type as `language`'s source writes it. `Type::name` is the core's key -
// `list<int>`, `dynarray<float>[3]` - which a language need not be able to
// spell, so a message a core op writes for a reader names a type through
// spellType instead (BUCLE/TYPE-SPELL-1). The spelling is language policy
// (LA1): core holds only the seam.
using TypeSpellerFn = std::string (*)(const Type* type);

void registerTypeSpeller(const std::string& language, TypeSpellerFn fn);

// The registered speller of `sem.languageKey` applied to `type`; a language
// that registers none reads the key. A null type reads `?`.
std::string spellType(const Context& sem, const Type* type);

} // namespace bucle::sem

#endif // BUCLE_SEM_TYPE_SPELLING_HPP
