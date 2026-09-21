// =============================================
// File: include\bucle\sem\numeric_domain.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SEM_NUMERIC_DOMAIN_HPP
#define BUCLE_SEM_NUMERIC_DOMAIN_HPP

#include <bucle/compiler/sem/type.hpp>

namespace bucle::sem {

// The numeric domain a scalar type computes in, and the lattice that orders
// them. This is the language-independent half of BUCHAR/1-3: which domains a
// language spells, what its operators mean in each, and how values are printed
// are language policy and live in `languages/<lang>/` (LA1).
//
// Before this existed the axis was spelled as a local boolean at every site
// that needed it — `bool fp = ty->kind == TypeKind::Real` and an `if`. That
// idiom admits exactly two domains: a third one needs a second boolean at every
// site, and `-Wswitch` is off in this build, so nothing enumerates the sites
// that were missed. Each one silently takes the integer arm. A `switch` over
// this enum is not enumerated by the compiler either, but it is greppable, it
// names the missing case, and `None` gives an unvisited site somewhere honest
// to land.
enum class NumericDomain {
  // Not a numeric scalar at all: strings, collections, records, void, error.
  // Not an error by itself — most types are simply not numeric.
  None,
  // Machine integers, including the narrow and unsigned spellings and the
  // ordinal kinds that lower as integers.
  Integer,
  // IEEE-754 binary64. PhysicalQuantity is Real: a dimension is carried by the
  // semantic type and costs nothing at the backend, where it is a plain f64.
  Real,
  // A pair of binary64 components. Ordered above Real so that mixed arithmetic
  // joins upward, exactly as integer-to-real widening already does.
  Complex
};

// The domain `type` computes in, or None when it is not a numeric scalar.
// A Subrange takes its base type's domain; a null type is None.
NumericDomain domainOf(const Type* type);

// Position in the widening lattice: None = 0, Integer = 1, Real = 2,
// Complex = 3. Only the order is meaningful; the values are not a contract.
int domainRank(NumericDomain domain);

// The lattice join — the domain both operands widen to, which is the result
// domain of an arithmetic operator over them. Joining with None yields None,
// because an operand that is not numeric makes the operation non-numeric
// rather than making it integer.
NumericDomain joinDomains(NumericDomain lhs, NumericDomain rhs);

// True when a value of domain `from` widens implicitly to domain `to`. Widening
// runs up the lattice only: integer to real to complex, never back. `None`
// widens to nothing and nothing widens to it.
bool domainWidensTo(NumericDomain from, NumericDomain to);

// True when a value of this domain can be handed to the generic scalar
// arithmetic and comparison paths, which lower to one BIR instruction over two
// SSA values.
//
// Integer and Real qualify; Complex deliberately does not, and the reason is a
// property of the backend rather than a policy choice. `Op::Add` and its
// siblings carry no domain of their own: `bir_to_llvm.cpp` selects `fadd` over
// `add` by asking the LLVM *operand* type `isFloatingPointTy()`. A complex
// value is a `{ f64, f64 }` struct, for which that predicate is false, so a
// complex operand reaching a generic arithmetic op would emit integer
// arithmetic over an aggregate. Complex arithmetic must therefore be expanded
// into component operations by the owning language's Tier-C lowering before it
// reaches the generic path, exactly as record equality and linear algebra
// already claim their nodes first.
bool isGenericArithmeticDomain(NumericDomain domain);

// The abstract category name of a domain, as used by the operator typing tables
// and by diagnostics: "integer", "real", "complex", or "" for None. This is the
// category spelling, not a language's concrete type name — BUCHAR spells the
// real domain `float` and PASCALLI spells it `real`, and both answer "real".
const char* domainCategoryName(NumericDomain domain);

} // namespace bucle::sem

#endif // BUCLE_SEM_NUMERIC_DOMAIN_HPP
