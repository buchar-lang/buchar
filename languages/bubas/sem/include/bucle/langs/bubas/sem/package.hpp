// =============================================
// File: languages\bubas\sem\include\bucle\langs\bubas\sem\package.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS’s Ultrasimple BUCLE Applied Syntax

#ifndef LANGUAGES_BUBAS_SEM_INCLUDE_BUCLE_LANGS_BUBAS_SEM_PACKAGE_HPP
#define LANGUAGES_BUBAS_SEM_INCLUDE_BUCLE_LANGS_BUBAS_SEM_PACKAGE_HPP

#include <bucle/compiler/sem/package.hpp>

namespace bucle::langs::bubas::sem {

const ::bucle::sem::SemanticPackage& get_bubas_semantic_package();

} // namespace bucle::langs::bubas::sem

#endif // LANGUAGES_BUBAS_SEM_INCLUDE_BUCLE_LANGS_BUBAS_SEM_PACKAGE_HPP
