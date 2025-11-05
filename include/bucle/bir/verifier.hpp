// =============================================
// File: include\bucle\bir\verifier.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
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
