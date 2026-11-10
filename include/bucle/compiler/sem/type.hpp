// =============================================
// File: include\bucle\sem\type.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SEM_TYPE_HPP
#define BUCLE_SEM_TYPE_HPP

#include <bucle/compiler/sem/rational.hpp>
#include <cstdint>
#include <limits>
#include <map>
#include <string>
#include <vector>

namespace bucle::sem {

enum class ParamMode {
  Value,
  // Reference: by-reference parameter (Pascal `var`) — the callee receives the
  // caller's storage address and writes through it mutate the caller in place.
  Reference,
  Const,
  Out,
  // Copy: independent-value parameter — the callee receives its own local
  // storage initialised by a checked copy of the argument; callee mutations
  // never touch the caller. Generic copy-in semantics (cf. Ada `in`).
  Copy
};

enum class TypeKind {
  Error,
  Void,
  Integer,
  Real,
  Boolean,
  String,
  // FixedString: inline mutable byte string. fixedStringCapacity is the maximum
  // payload length; storage reserves one additional byte for the terminator.
  FixedString,
  Array,
  Record,
  Pointer,
  Enum,
  Char,
  Byte,
  Shortint,
  Word,
  Longword,
  Subrange,
  Set,
  Procedure,
  Function,
  UserDefined,
  PhysicalQuantity,
  SymbolicExpr,
  // Tuple: ordered product of heterogeneous types. Element types stored in params[].
  Tuple,
  // Expression: symbolic function of quantities. result type in params[0];
  // formal parameter types in params[1..n]. AST-backed; lowered by Symbolic VM.
  Expression,
  // StaticArray: compile-time-shaped N-D array; element type in params[0];
  // shape stored in arrayDims. Stack-allocated ([n1*n2*...*nN x T] alloca).
  StaticArray,
  // DynArray: heap array of fixed compile-time rank (dynArrayRank) and variable
  // capacity; element type in params[0]. ARC-managed opaque pointer. Shape and
  // live-element count are runtime state. `dynarray[T]` is the rank-1 case.
  DynArray,
  // View: non-owning rank-1 slice into a DynArray/StaticArray's storage;
  // element type in params[0]. Never ARC-released.
  View,
  // List: growable 1-D collection; element type in params[0]. ARC-managed
  // opaque pointer to a doubling-growth heap buffer (BucharList*). Distinct
  // from Array/DynArray: no fixed shape, Python-style mutation API.
  List,
  // HashSet: BUCHAR's `set[T]` — an ARC-managed open-addressing hash set of
  // arbitrary hashable element type (params[0]). Opaque heap pointer
  // (BucharSet*). Deliberately DISTINCT from `Set`, which is PASCALLI's value
  // bitset (`set of ordinal`, lowBound/highBound word array): the two share no
  // representation, ARC model, or runtime, so they are separate kinds.
  HashSet,
  // HashMap: neutral ARC-managed associative storage. Key and value types are
  // params[0] and params[1]. Source spelling, admissible-key policy, and the
  // concrete runtime representation belong to the exposing language.
  HashMap,
  // SparseArray: coordinate-list (COO) sparse array of fixed compile-time rank
  // (dynArrayRank, shared slot — `kind` discriminates, exactly as View reuses it)
  // and variable nonzero count; element type in params[0]. ARC-managed opaque
  // pointer. Optimised for assembly: appending a coordinate is amortised O(1) and
  // duplicate coordinates are legal until finalisation merges them. Shape and
  // nonzero count are runtime state.
  SparseArray,
  // SparseMatrix: compressed sparse rank-2 matrix; element type in params[0] and
  // the storage format in sparseStorage. ARC-managed opaque pointer. Optimised
  // for computation: the structure is immutable once built, so a coordinate that
  // is not stored can never be created by assignment. Distinct from SparseArray
  // because assembly and computation want opposite representations — the same
  // reason CSR is not a "mode" of COO.
  SparseMatrix,
  // Complex: a numeric scalar over a pair of binary64 components, laid out as
  // an ordinary two-field struct { f64 real; f64 imag; }. It is a scalar at the
  // semantic level — the pair is a representation, never a source-visible
  // aggregate — so it has no fieldNames/fieldTypes and its components are read
  // through language builtins rather than member access. Ordered above Real in
  // the widening lattice (see numeric_domain.hpp); which languages spell it,
  // how it is constructed, and how it prints are language policy (LA1).
  Complex,
  // Reference: a typed, non-null, non-owning, writable, lifetime-checked alias to
  // one existing mutable storage location; referent type in params[0]. Lowers to
  // a plain pointer (referent*); never ARC-owning. All non-null / binding-
  // mutability / lifetime / addressability policy lives in the owning language
  // (BUCHAR sem); core holds only the pointer-sized layout. Distinct from
  // Pointer, which is the untyped/nullable raw pointer with no such guarantees.
  Reference,
  // Resource: an ARC-managed opaque handle to something outside the program -
  // an open file, and later a reader or writer over one. BUCHAR/1-18A, per
  // DG-1-18-A.
  //
  // The DESCRIPTOR NAME LIVES IN `Type::name`, and that is the whole of what
  // distinguishes one resource from another: `file` and a future `binwriter`
  // are both Resource and are equal only to themselves, which
  // areTypesStructurallyEquivalent enforces by comparing `name`. Core therefore
  // learns one kind instead of five library types, and it holds NO I/O policy -
  // not a type name, not a mode, not a runtime symbol. Every one of those lives
  // in the owning language (LA1); the language interns its own handle types by
  // name rather than going through ensureBuiltinType, whose name table is core's
  // (see W3 in the phase specification).
  //
  // Lowers as an opaque pointer, ARC-owning, released at scope exit, with the
  // per-type cleanup carried by the existing BucleArcTypeDesc::destructor slot -
  // which is what closes a file the program forgot to close.
  Resource,
  // TaggedUnion: a closed, statically known union whose alternatives are held
  // in params[] in tag order. Core owns only structural identity and aggregate
  // ownership classification; tag numbers, accepted source spellings,
  // diagnostics, and copy/drop behavior belong to the defining language.
  TaggedUnion,
  // BigInt: an arbitrary-precision signed integer (BUCHAR/5-38, DG-5-38-E). An
  // ARC-managed opaque pointer to an immutable payload, so a copy is a retain
  // exactly as for String: every operation builds a fresh value and none writes
  // its operands. Core holds the kind, the pointer layout and the ownership
  // classification only. The source spelling, the operators, the runtime that
  // computes, and how the value prints are the exposing language's (LA1, LA4).
  // It is NOT an integer-family kind and has no NumericDomain: nothing in the
  // generic arithmetic may reach it, because its values are not machine words.
  BigInt
};

struct Type {
  TypeKind kind = TypeKind::Error;
  std::string name;
  std::vector<const Type*> params;
  // One entry per parameter position (for Proc/Func types).
  // For Function, does NOT include the return-type position (params[0]).
  std::vector<ParamMode> paramModes;
  // Fixed-string payload capacity in bytes. Valid iff kind == TypeKind::FixedString.
  std::uint32_t fixedStringCapacity = 0;
  // Storage width in bits of an integer-family type (Integer, Longword, Byte,
  // Shortint, Word). BUCHAR/1-13: a narrow integer occupies exactly this many
  // bits in memory, while every value read out of it is widened to 64 bits, so
  // arithmetic, call arguments and signatures stay uniform. Signedness is not
  // stored — it is already carried by `kind` (see isUnsignedIntKind).
  //
  // Defaults to 64 so that a type built anywhere other than ensureBuiltinType,
  // and every language that does not spell a narrow width, keeps the single
  // 64-bit representation that predates this field. `-Wswitch` is off in this
  // build, so no compiler enumerates the sites that map a type to storage; the
  // default is what makes an unvisited site safe.
  unsigned intWidth = 64;
  // Array-specific fields (valid iff kind == TypeKind::Array)
  long long lowBound = 0;
  long long highBound = 0;
  const Type* elementType = nullptr;
  // Record-specific fields (valid iff kind == TypeKind::Record)
  std::vector<std::string> fieldNames;
  std::vector<const Type*> fieldTypes;
  // Pointer-specific field (valid iff kind == TypeKind::Pointer)
  const Type* pointeeType = nullptr;
  // Enum-specific field (valid iff kind == TypeKind::Enum)
  std::vector<std::string> enumValues;
  // Subrange-specific fields (valid iff kind == TypeKind::Subrange)
  const Type* subrangeBase = nullptr;
  long long   subrangeLow  = 0;
  long long   subrangeHigh = 0;
  // Physical dimension exponent vector (valid iff kind == TypeKind::PhysicalQuantity).
  // Maps base-dimension-name → rational exponent; absent entries are zero.
  std::map<std::string, Rational> dimVec;
  // Scale factor relative to the base units of the active basedim system.
  // 1.0 for base units; e.g. 1000.0 for km, 1/100.0 for centimeter.
  double scale = 1.0;
  // Canonical alias name used for printing, e.g. "km", "newton". Empty means
  // format the dimVec as a fallback string.
  std::string canonicalName;
  // Fixed 1-D array size for quantity[D, n] types (0 = scalar).
  long long arraySize = 0;
  // Shape for StaticArray types: arrayDims[0]*arrayDims[1]*...*arrayDims[N-1] elements.
  // Empty for non-StaticArray types. params[0] = element type.
  std::vector<long long> arrayDims;
  // Compile-time rank for DynArray types (>= 1). Valid iff kind == TypeKind::DynArray.
  // `dynarray[T]` ⇒ 1; `dynarray[T, N]` ⇒ N. The shape itself is runtime state.
  // Also carries the rank of a View and of a SparseArray — `kind` discriminates,
  // so no cross-kind match is possible and no parallel field is needed.
  long long dynArrayRank = 0;
  // Storage format of a SparseMatrix, e.g. "csr". Core stores the tag and never
  // interprets it: which spellings exist, which are implemented, and what each
  // means are the owning language's policy (LA1). Empty for every other kind.
  std::string sparseStorage;
  // Inline payload width in bytes of a TaggedUnion, beside its i64 tag. Valid
  // iff kind == TypeKind::TaggedUnion; a multiple of 8. BUCHAR/1-36, DG-1-36-A.
  //
  // The defining language STATES it and core lays it out, exactly as
  // fixedStringCapacity is stated and laid out — which is the precedent, and
  // the reason this is a field rather than something core derives. Core cannot
  // derive it: BIR has no compile-time sizeof (Builder::size_of_ty emits an
  // Op::SizeOf that DataLayout resolves at emission), so a union's widest
  // alternative is not a quantity bir_type can measure while it is building the
  // very type that would answer.
  //
  // Before this field core returned a hardcoded {i64, [2 x i64]} for every
  // tagged union — BUCHAR's ABI, written into core, with nothing checking that
  // an alternative fit inside it. ensureTaggedUnionType now requires the width,
  // so there is no unvisited site to default and 0 is an internal error rather
  // than a guess. Whether the widest alternative fits is the defining
  // language's to establish, and for a CLOSED union it is an audit rather than
  // a diagnostic: no program can widen a list chosen in C++, so what has to be
  // caught is an edit, by a check over the sources that edit would touch.
  std::uint32_t taggedUnionPayloadBytes = 0;
};

inline constexpr std::uint32_t kMaxFixedStringCapacity =
    std::numeric_limits<std::uint32_t>::max() - 1U;

} // namespace bucle::sem

#endif // BUCLE_SEM_TYPE_HPP
