// =============================================
// File: include\bucle\sem\builtin.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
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
  // Construct a complex value from its two real components: complex(re, im).
  // The spelling and the argument contract are language policy (BUCHAR states
  // both in its semantic tables and hooks); what is language-independent is
  // that the result inhabits NumericDomain::Complex and is laid out as the
  // { f64, f64 } pair both sem-to-BIR mappings agree on.
  MakeComplex,
  // BUCHAR/5-38: an arbitrary-precision integer from a decimal string or a
  // machine integer. Language-neutral as a conversion; the spelling and the
  // argument contract are language policy, as for MakeComplex.
  CastBigInt,
  // Language-neutral complex projections and operations. Languages own their
  // spellings, argument contracts and runtime names through semantic/lowering
  // tables; core carries only the call identities shared by those mechanisms.
  RealPart,
  ImagPart,
  Conjugate,
  Argument,
  AbsSquared,
  // Float math builtins not covered by PASCALLI (f64 → f64).
  Floor,
  Ceil,
  // Print a PhysicalQuantity with its unit name: "5. [kilogram]".
  PrintQuantity,
  // Math builtins (f64 → f64 unless noted; available to languages that
  // declare them in their builtins / builtinReturnTypes JSON tables).
  Pi,      // identifier constant (3.14159...)
  Euler,   // identifier constant (2.71828...)
  // The imaginary unit, as an identifier constant beside Pi and Euler rather
  // than a grammar token or a literal suffix. A token would reserve the
  // spelling everywhere and forever, which is a high price for a constant; as
  // a value builtin the ordinary binding rule already skips declaration roles
  // and skips any identifier that resolved to a symbol, so a user's own `I`
  // shadows it. Its type is the complex domain, so the language that spells it
  // must also spell `complex` (BUCHAR/1-3C).
  ImaginaryUnit,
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
  // BUCHAR/9-1. Two-argument arctangent, and the only member of this block that
  // is not a leaf over a single operand. It exists because `atan(y / x)` cannot
  // tell the second quadrant from the fourth: forming the ratio discards the two
  // signs that decide which one the angle is in. That same ratio is why it is
  // the one function here OUTSIDE the dimensionless-argument rule - only y / x
  // has to cancel, so two lengths are an admissible pair, and the equal-dimension
  // contract `abs`, `min` and `max` already carry is the one that fits.
  Atan2,
  Exp,
  Ln,
  // Base two beside base ten, and here for the reason base ten is here rather
  // than spelled `ln(x) / ln(2.)`: the CRT computes it in one step, where the
  // quotient form rounds twice and loses the exact integer answer a power of two
  // ought to give.
  Log2,
  Log10,
  // Accuracy-preserving companions of Exp and Ln. exp(x)-1 and ln(1+x) both
  // lose their significant digits to cancellation as x approaches zero, which
  // is exactly where they are usually wanted; expm1/log1p are the libm
  // functions that do not. A rewriter that knows the identity is useless
  // without a callee to rewrite *to*, which is why these are builtins.
  Expm1,
  Log1p,
  Min,     // two-argument: f64 × f64 → f64
  Max,     // two-argument: f64 × f64 → f64
  // Linear-algebra kernels over the collection types. Builtins rather than
  // library functions because a language without overloading cannot express one
  // `dot` serving both a float element and a dimensioned quantity element: the
  // signature is monomorphic in T, while the builtin path already carries
  // type-directed returns. Their return types are computed rather than named,
  // so the owning language supplies a hook (`builtinReturnTypes` can express a
  // named type or `arg0`, and none of these is either).
  ScaleInto,     // scalar x vector -> existing destination
  DivideInto,    // vector / scalar -> existing destination
  HadamardInto,  // vector x vector -> existing destination
  SpmvInto,      // sparse matrix x vector -> existing destination
  // Allocation-free transpose application. Kept beside SpmvInto because both
  // are representation kernels over one sparse matrix and two dense vectors;
  // the transpose form swaps the matrix-side extent roles without materialising
  // a sparse transpose.
  SpmvTransposeInto, // sparse transpose x vector -> existing destination
  SptrsvLowerInto,
  SptrsvUnitLowerInto,
  SptrsvDiagonalInto,
  SptrsvUpperInto,
  SptrsvLowerTransposeInto,
  SptrsvUnitLowerTransposeInto,
  SptrsvDiagonalTransposeInto,
  SptrsvUpperTransposeInto,
  Ilu0Into,
  Ic0Into,
  Ilu0ApplyInto,
  Ic0ApplyInto,
  PermuteRows,
  PermuteColumns,
  InversePermutation,
  ScaleRows,
  ScaleColumns,
  FillInto,      // scalar -> existing destination (set every element)
  CopyInto,      // vector -> existing destination (move every element)
  Dot,        // vector × vector → element scalar
  Outer,      // vector × vector → matrix
  Norm,       // vector → element scalar (2-norm)
  Transpose,  // matrix → matrix
  Adjoint,    // matrix → conjugate-transposed matrix
  Axpy,       // (scalar, vector, vector) → void, updates the third in place
  Hadamard,   // vector × vector → vector (elementwise)
  // The fused update: (vector, scalar, vector, vector) → void, d = x + s*y.
  // One pass over memory where the destination-taking pair it replaces made
  // two, and the two spellings that pair took — copy-then-axpy and
  // scale-then-axpy — are both this expression.
  AxpbyInto,
  // Whole-vector reductions beside Dot and Norm. Sum has an identity and
  // answers it for an empty operand; Minimum and Maximum have none.
  Sum,        // vector → element scalar
  Minimum,    // vector → element scalar
  Maximum,    // vector → element scalar
  // (collection, collection) → void, exchanging two ARC handles in place. Not a
  // linear-algebra kernel and not restricted to one: any two same-typed ARC
  // collection variables, swapped in O(1) rather than element by element.
  Swap,
  // BUCLE/RUNTIME-7 (7-K): the elementwise map family, DG-RT-K option (a).
  // One member per unary real elementary function, each `<fn>_into(v, ref d)`
  // writing `d[i] = <fn>(v[i])` through a rank-1 kernel. Kept CONTIGUOUS and
  // bracketed by isMapIntoBuiltin below, so a consumer writes one arm over the
  // family and a table beside it, rather than fifteen `case` labels in each of
  // the four places a builtin is named.
  SqrtInto,
  AbsInto,
  FloorInto,
  CeilInto,
  SinInto,
  CosInto,
  TanInto,
  AsinInto,
  AcosInto,
  AtanInto,
  ExpInto,
  LnInto,
  Log10Into,
  Expm1Into,
  Log1pInto,
  // BUCHAR/7-2B2: neutral persistent direct-factor lifecycle.  The resource
  // type names and factor-class vocabulary remain language-owned; core carries
  // only the call identities needed by the shared call binder.
  DirectAnalyzeInto,
  DirectFactorInto,
  DirectSolveInto,
  DirectRelease,
  // BUCHAR/1-18A - the I/O campaign's free-function builtins, and the whole of
  // what it costs core in this file. DG-1-18-A budgeted nine across the campaign
  // and made the API method-first precisely to keep the number this small: a
  // method on a handle resolves entirely inside the owning language and costs no
  // enumerator at all, so `close`, `seek`, `readbytes` and the rest are absent
  // here by design rather than by oversight.
  //
  // Three function SPELLINGS is the irreducible cost of a free function. No I/O
  // *type* name joins them: `file` and `io_status` are interned by the language
  // and never reach builtin_type_kind, which is what keeps the five handle types
  // DG-1-18-A foresaw from becoming five core library types.
  FileOpen,   // (path, mode-literal) -> file; a failed open yields a failed handle
  FileExists, // (path) -> bool
  FileRemove, // (path) -> io_status; no handle to latch on, so its result must be used
  // BUCHAR/1-18B. The snapshot pair, and two more of DG-1-18-A's nine. They are
  // free functions rather than methods for the reason the file methods are
  // methods: there is no handle to hang them on. A snapshot opens, writes or
  // reads one whole value, and closes, so the operation IS the call - which is
  // also why both return an io_status the unused-result rule can enforce.
  //
  // They are a complementary PAIR, and the container records which of them
  // wrote a file: loadbin refuses a record stream and names the reader that
  // does read one. See docs/references/architecture/bud_format_reference.md.
  SaveBin,    // (path, value) -> io_status
  LoadBin,    // (path, ref destination) -> io_status
  // BUCHAR/1-18C. The record-stream constructors, and the last two of
  // DG-1-18-A's nine. They cost an enumerator each for the reason `open` does -
  // a handle has to come from somewhere, and that somewhere is a free function
  // - while `append`, `next`, `read`, `seek`, `count`, `close` and the rest are
  // methods on the handle and cost core nothing at all. That is the whole
  // argument for the method-first API, visible here as an arithmetic fact: two
  // handle types with fourteen operations between them added two enumerators.
  //
  // Neither type NAME reaches core. `binwriter` and `binreader` are interned by
  // BUCHAR beside `file` and `io_status`, so builtin_type_kind still knows no
  // I/O name (W3, LA1).
  BinWriter,  // (path, prototype [, mode-literal]) -> binwriter
  BinReader,  // (path) -> binreader
  // BUCHAR/1-18D. The text substrate's four, and the last of DG-1-18-A's nine.
  // The arithmetic that gate predicted closes here exactly: five handle types
  // and roughly forty operations between them cost this file nine enumerators,
  // because only a constructor and a one-shot convenience can be a free
  // function and everything else is a method that resolves inside the owning
  // language. `append`, `next`, `endrow`, `count`, `index`, `eof`, `flush`,
  // `close` and `clearstatus` are absent here by design, as their `file` and
  // `.bud` counterparts are.
  //
  // The one-shot pair and the stream pair split the same way `savebin`/`loadbin`
  // and `binwriter`/`binreader` do, and for the same reason: a snapshot IS the
  // call, so it returns an io_status the unused-result rule can enforce, while
  // a stream needs a handle and a handle has to come from somewhere.
  //
  // No text type NAME joins them either. `textwriter` and `textreader` are
  // interned by BUCHAR beside `file`, `io_status`, `binwriter` and `binreader`,
  // so builtin_type_kind still knows no I/O name at all (W3, LA1).
  SaveTxt,    // (path, value [, delim-literal [, digits]]) -> io_status
  LoadTxt,    // (path, ref destination [, delim-literal]) -> io_status
  TextWriter, // (path [, delim-literal [, digits]]) -> textwriter
  TextReader, // (path [, delim-literal]) -> textreader
  // BUCLE/RUNTIME-10. The three clocks, taking no arguments. Named for what
  // they measure rather than for any language's spelling of them: a language
  // maps its own name onto one of these in its builtins table, so BUCHAR's
  // `now()` and PASCALLI's `Now` reach MonotonicSeconds without core learning
  // either word (LA1).
  //
  // THEY ARE NOT SUBSTITUTES, which is why they are three enumerators and not
  // one with a parameter. MonotonicSeconds answers how long something took and
  // never moves backwards; CycleCount answers how many cycles it took, which is
  // a different question whenever the core's frequency is not fixed; and
  // UnixMilliseconds answers what time it is and is the only one that can jump,
  // so subtracting it from itself is a defect rather than a measurement.
  //
  // NONE OF THEM MAY EVER BE MARKED PURE. A language listing one in its
  // `pureFns` would let the middle end merge two calls with equal arguments -
  // and a nullary call has equal arguments to every other nullary call - so
  // `t1 - t0` would fold to a compile-time zero in optimized builds only, with
  // every golden still passing. The lowering arms call ensure_fn rather than
  // ensure_pure_fn so this is structural rather than remembered.
  MonotonicSeconds,  // () -> float; seconds since boot, differences only
  CycleCount,        // () -> int; raw cycle counter, uncalibrated
  UnixMilliseconds,  // () -> int; wall clock, milliseconds since 1970
  // BUCLE/CMDLN-ARGS-1. The program's command-line arguments, named for what
  // they read rather than for any language's spelling: BUCHAR's `argc()` and
  // PASCALLI's `ParamCount` reach ArgumentCount through their own tables (LA1).
  //
  // Neither may be marked pure. The count could be, but the string read
  // allocates a fresh +1 on every call, and one rule for the pair is cheaper
  // than remembering which of the two is safe to merge.
  ArgumentCount,     // () -> int; user arguments, excluding the program name
  ArgumentString,    // (int) -> string; 0 is the program name, out of range ""
  // BUCHAR/1-39. The loopback socket surface's ONE free function, and the whole
  // of what it costs core in this file.
  //
  // A handle has to come from somewhere and a constructor cannot be a method,
  // which is the same arithmetic DG-1-18-A recorded for the I/O campaign: there
  // `open`, the two snapshot pairs and the four stream constructors were nine
  // enumerators, while roughly forty operations on five handle types were
  // methods and cost nothing at all. Here `accept` is a method on a listener
  // and every transfer is a method on a connection, so twenty-one members
  // across two handle types cost this one line.
  //
  // Named for what it does rather than for BUCHAR's spelling of it, as the
  // clocks and the argument readers are: a language maps its own word onto this
  // through its builtins table, and core learns no socket vocabulary. Neither
  // handle type NAME reaches here - `listener` and `connection` are interned by
  // BUCHAR beside `file` and `io_status`, so builtin_type_kind still knows no
  // I/O and no network name (W3, LA1).
  //
  // It must never be marked pure. Two listens with equal arguments are two
  // different sockets, and a middle end that merged them would hand one
  // descriptor to a program holding two handles.
  NetListen,         // (port, backlog) -> a listener handle
  // BUCHAR/1-43. The child-process surface over BUCLE/SYSTEM's frozen fragment.
  //
  // Named for what they do rather than for any language's spelling, as the
  // clocks and the argument readers are: BUCHAR's `run`, PASCALLI's
  // `ExecuteProcess` and BUBAS's `SHELL` all reach ProcessRun through their own
  // tables, and core learns no process vocabulary (LA1). Neither the record type
  // name nor the status type name reaches here either - `process_results` and
  // `proc_status` are interned by each language beside `file` and `io_status`,
  // so builtin_type_kind still knows no process name (W3).
  //
  // BOTH ARE VARIADIC, and that is DG-1-43-D's resolution rather than a
  // convenience. BUCLE/SYSTEM takes a count and an array of C strings; a
  // language collection of strings is a different shape in each of the three
  // languages and BUBAS has no executable one at all, so walking one would put a
  // language's collection layout into core or a C fragment into every language.
  // A call's own operands are already language strings reachable through the
  // shared bucle_string_arc_data adapter, so the vector is materialised at the
  // call site from them and one implementation serves all three.
  //
  // NEITHER MAY EVER BE MARKED PURE. Two runs of the same program with the same
  // arguments are two children, and a middle end that merged them would run one
  // and report its answer twice. The lowering arms call ensure_fn rather than
  // ensure_pure_fn, so a language's `pureFns` entry cannot reach them.
  ProcessRun,        // (path, arg...) -> int; console inherited, exit code
  ProcessCapture,    // (path, arg...) -> a record: status, code, output, error
  // BUCHAR/1-95. What a program that writes a run needs from the platform: the
  // directory predicates and operations, a sorted listing, a digest, the local
  // calendar and the environment (DG-1-95-B). Named for what they do, as the
  // clocks and the file builtins are, so a language reaches each through its
  // own table (LA1). Each is typed and lowered by the owning language, beside
  // FileExists and FileRemove, so core carries the names and nothing else.
  //
  // None may be marked pure: every one reads the filesystem, the clock or the
  // environment, and the string results allocate a fresh +1 per call.
  DirectoryTest,     // (path) -> bool; exists and is a directory
  FileTest,          // (path) -> bool; exists and is not a directory
  DirectoryMake,     // (path) -> io_status; one level, an existing path is a failure
  DirectoryMakePath, // (path) -> io_status; every missing parent, an existing directory succeeds
  FileRename,        // (from, to) -> io_status; one volume, never replaces
  DirectoryList,     // (path, ref list[string]) -> io_status; sorted names
  Sha256,            // (string) -> string; 64 lowercase hex digits
  Sha256File,        // (path, ref string) -> io_status
  LocalTime,         // () -> string; ISO 8601 with milliseconds and the UTC offset
  EnvironmentGet,    // (name) -> string; "" when unset
  // BUCHAR/1-102 (DG-1-102-A). Push what standard output holds to the device
  // now. Standard output reaches a console at every write but a pipe or a file
  // only when the buffer fills or the program exits, so a progress line written
  // without a newline needs this to be seen while the program runs. Named for
  // what it does, as the clocks are, so a language maps its own word onto it
  // (LA1). It flushes standard output only: an open file flushes through its
  // own handle.
  //
  // It must never be marked pure. A nullary call has equal arguments to every
  // other nullary call, so a middle end allowed to merge them would drop every
  // flush after the first. The lowering arm calls ensure_fn, as the clocks do.
  FlushOutput        // () -> nothing; flushes standard output
};

// True for a member of the 7-K elementwise map family. The enumerators above are
// contiguous by construction; adding one inside that block extends this without
// touching the predicate. No alias enumerator marks the bounds, because a second
// enumerator with the same value would collide in any switch that named both.
inline bool isMapIntoBuiltin(BuiltinKind k) {
  return k >= BuiltinKind::SqrtInto && k <= BuiltinKind::Log1pInto;
}

struct CallBinding {
  const Symbol* calleeSymbol = nullptr;
  BuiltinKind builtin = BuiltinKind::None;
  bool isRuntimeIntrinsic = false;
};

} // namespace bucle::sem

#endif // BUCLE_SEM_BUILTIN_HPP
