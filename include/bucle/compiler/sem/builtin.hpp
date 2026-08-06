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
  Delete,
  // Generic print — used by BUCHAR and future languages as a language-neutral
  // output builtin.  The runtime function name is supplied via builtinFns args.
  Print,
  // Generic interactive input — returns a string; optional prompt argument.
  Input,
  // Explicit type casts (Python model: int(s), float(s), str(x), bool(x)).
  CastInt,
  CastFloat,
  CastStr,
  CastBool,
  // Float math builtins not covered by PASCALLI (f64 → f64).
  Floor,
  Ceil,
  // Print a PhysicalQuantity with its unit name: "5. [kilogram]".
  PrintQuantity,
  // Math builtins (f64 → f64 unless noted; available to languages that
  // declare them in their builtins / builtinReturnTypes JSON tables).
  Pi,      // identifier constant (3.14159...)
  Euler,   // identifier constant (2.71828...)
  Sin,
  Cos,
  Tan,
  // The inverse circular functions. Added for BUCHAR/3-2X, which needs a callee
  // to invert TO: a solver that isolates an unknown out of `sin(x) = c` has no
  // way to state its own answer without them, exactly as the rewriter of
  // Expm1/Log1p below had no way to state its identity without those. The
  // dimension rule in every language that adopts them already treats their
  // argument as dimensionless.
  Asin,
  Acos,
  Atan,
  Exp,
  Ln,
  Log10,
  // Accuracy-preserving companions of Exp and Ln. exp(x)-1 and ln(1+x) both
  // lose their significant digits to cancellation as x approaches zero, which
  // is exactly where they are usually wanted; expm1/log1p are the libm
  // functions that do not. A rewriter that knows the identity is useless
  // without a callee to rewrite *to*, which is why these are builtins.
  Expm1,
  Log1p,
  Min,     // two-argument: f64 × f64 → f64
  Max      // two-argument: f64 × f64 → f64
};

struct CallBinding {
  const Symbol* calleeSymbol = nullptr;
  BuiltinKind builtin = BuiltinKind::None;
  bool isRuntimeIntrinsic = false;
};

} // namespace bucle::sem

#endif // BUCLE_SEM_BUILTIN_HPP
