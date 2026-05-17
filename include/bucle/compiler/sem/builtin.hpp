// =============================================
// File: include\bucle\sem\builtin.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SEM_BUILTIN_HPP
#define BUCLE_SEM_BUILTIN_HPP

namespace bucle::sem {

struct Symbol;

enum class BuiltinKind {
  None,
  Write,
  WriteLn,
  Read,
  ReadLn,
  InputLn,
  // Standard scalar functions (L1)
  Abs,
  Sqr,
  Trunc,
  Round,
  Sqrt,
  Pred,
  Succ,
  Ord,
  Chr,
  // Standard string functions (L1)
  Length,
  Concat,
  Copy,
  Pos,
  // Mutable string procedures (L1a)
  Insert,
  Delete
};

struct CallBinding {
  const Symbol* calleeSymbol = nullptr;
  BuiltinKind builtin = BuiltinKind::None;
  bool isRuntimeIntrinsic = false;
};

} // namespace bucle::sem

#endif // BUCLE_SEM_BUILTIN_HPP
