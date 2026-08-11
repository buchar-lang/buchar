// =============================================
// File: include\bucle\runtime\fixed_string_runtime.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_RUNTIME_FIXED_STRING_RUNTIME_HPP
#define BUCLE_RUNTIME_FIXED_STRING_RUNTIME_HPP

#include <string>

namespace llvm { class Module; }

namespace bucle::runtime {

// Language-owned names for the generic inline fixed-string runtime protocol.
// Empty names disable the corresponding helper. ARC adapters remain language
// functions, which keeps ARC representation and allocation outside the core.
struct FixedStringRuntimeNames {
  std::string privatePrefix;
  std::string print;
  std::string capacityError;
  std::string initLiteral;
  std::string copy;
  std::string fromArc;
  std::string toArc;
  std::string fixedData;
  std::string fixedLength;
  std::string fixedLengthAddress;
  std::string viewEqual;
  std::string viewConcat;
  std::string viewCopy;
  std::string viewPos;
  std::string fixedInsert;
  std::string fixedDelete;
  std::string arcData;
  std::string arcLength;
  std::string arcFromLiteral;
};

void materializeFixedStringRuntime(llvm::Module& module,
                                   const FixedStringRuntimeNames& names);

} // namespace bucle::runtime

#endif // BUCLE_RUNTIME_FIXED_STRING_RUNTIME_HPP
