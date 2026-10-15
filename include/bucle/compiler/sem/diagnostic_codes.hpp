// =============================================
// File: include\bucle\sem\diagnostic_codes.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SEM_DIAGNOSTIC_CODES_HPP
#define BUCLE_SEM_DIAGNOSTIC_CODES_HPP

#include <bucle/compiler/sem/context.hpp>

#include <string>

namespace bucle::sem {

// Map the neutral key a core-emitted diagnostic carries to `language`'s own
// code for it (DG-DIAG-CODE-D). Each language registers the pairs its
// registry, languages/<lang>/diagnostics/<lang>_diagnostics.json, lists under
// `core_key`; tests/diagnostics/check_diagnostic_codes.py holds the two equal.
void registerDiagnosticKeyCode(const std::string& language,
                               const std::string& key,
                               const std::string& code);

// The code `d` prints under `language`: its own code when it has one, else
// the language's code for its key, else empty (printed uncoded).
std::string diagnosticCode(const std::string& language, const SemDiagnostic& d);

} // namespace bucle::sem

#endif // BUCLE_SEM_DIAGNOSTIC_CODES_HPP
