// =============================================
// File: include\bucle\bir\verifier.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_BIR_VERIFIER_HPP
#define BUCLE_BIR_VERIFIER_HPP

#include <string>

namespace bucle { namespace bir { struct Module; } }

namespace bucle::bir {

struct VerifyResult { bool ok; std::string message; };

VerifyResult verify(const Module& M);

} // namespace bucle::bir

#endif // BUCLE_BIR_VERIFIER_HPP
