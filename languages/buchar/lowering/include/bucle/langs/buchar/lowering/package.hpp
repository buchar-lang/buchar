// =============================================
// File: languages\buchar\lowering\include\bucle\langs\buchar\lowering\package.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_LOWERING_INCLUDE_BUCLE_LANGS_BUCHAR_LOWERING_PACKAGE_HPP
#define LANGUAGES_BUCHAR_LOWERING_INCLUDE_BUCLE_LANGS_BUCHAR_LOWERING_PACKAGE_HPP

#include <bucle/compiler/dyn-lower/package.hpp>

namespace bucle::langs::buchar::lowering {

const ::bucle::lower::LoweringPackage& get_buchar_lowering_package();

} // namespace bucle::langs::buchar::lowering

#endif // LANGUAGES_BUCHAR_LOWERING_INCLUDE_BUCLE_LANGS_BUCHAR_LOWERING_PACKAGE_HPP
