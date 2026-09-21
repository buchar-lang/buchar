// =============================================
// File: languages\bubas\lowering\include\bucle\langs\bubas\lowering\package.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS’s Ultrasimple BUCLE Applied Syntax

#ifndef LANGUAGES_BUBAS_LOWERING_INCLUDE_BUCLE_LANGS_BUBAS_LOWERING_PACKAGE_HPP
#define LANGUAGES_BUBAS_LOWERING_INCLUDE_BUCLE_LANGS_BUBAS_LOWERING_PACKAGE_HPP

#include <bucle/compiler/dyn-lower/package.hpp>

namespace bucle::langs::bubas::lowering {

const ::bucle::lower::LoweringPackage& get_bubas_lowering_package();

} // namespace bucle::langs::bubas::lowering

#endif // LANGUAGES_BUBAS_LOWERING_INCLUDE_BUCLE_LANGS_BUBAS_LOWERING_PACKAGE_HPP
