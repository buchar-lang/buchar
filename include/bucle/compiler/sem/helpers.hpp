// =============================================
// File: include\bucle\sem\helpers.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SEM_HELPERS_HPP
#define BUCLE_SEM_HELPERS_HPP

#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/sem/package.hpp>

#include <cstdint>
#include <string>
#include <vector>

namespace bucle { namespace ast { class BaseASTNode; } }

namespace bucle::sem::helpers {

Type* ensureBuiltinType(Context& sem, const std::string& name);

// Validate a fixed-string payload capacity. The valid inclusive range is
// [1, kMaxFixedStringCapacity]. On failure, error receives a stable diagnostic.
bool validateFixedStringCapacity(std::int64_t capacity,
                                 std::string* error = nullptr);

// Find or create the canonical fixed-string type for capacity bytes.
// Returns nullptr and sets error when capacity is outside the valid range.
Type* ensureFixedStringType(Context& sem,
                            std::int64_t capacity,
                            std::string* error = nullptr);

// Evaluate a language-neutral integral constant expression from semantic facts
// and the conventional OPERAND/LHS/RHS plus op/oper AST fields. Supports
// checked +, -, *, exact / or div, %, mod, and non-negative integer powers.
// Returns false for nonconstant, fractional, overflowing, or invalid forms.
bool evaluateIntegerConstant(const ::bucle::ast::BaseASTNode* node,
                             const Context& sem,
                             std::int64_t& result);

// What a decimal number lexeme - `digits [. digits] [e|E [+|-] digits]`, with
// at least one digit on either side of the point - denotes as an integer.
// A literal carries no sign; a minus in front of it is a separate operator.
struct NumberLexeme {
  enum class Status {
    Malformed,    // not a decimal number lexeme; nothing below is meaningful
    Exact,        // the value is an integer and `value` holds it exactly
    NotIntegral,  // the value has a nonzero fractional part
    OutOfRange,   // an integer greater than INT64_MAX
  };
  Status status = Status::Malformed;
  // True when the lexeme has a decimal point or an exponent, the spellings of
  // a real literal whatever value they happen to denote.
  bool realSpelling = false;
  std::int64_t value = 0;
  // BUCHAR/5-38: the exact decimal digits of an integral value, no leading
  // zero, when the status is Exact or OutOfRange - what an arbitrary-precision
  // integer is built from, since `value` stops at INT64_MAX. Empty for an
  // exponent too large to expand, whose value no program can hold anyway.
  std::string digits;
};

// Read `text` exactly, in decimal, without passing through a `double`: the
// integer spelling of a value above 2^53 rounds there, and one above 2^63
// leaves the range a conversion back to an integer is defined on.
NumberLexeme readNumberLexeme(const std::string& text);

// BUCHAR/5-38: the type a language uses for an integer literal past int64, or
// null. It is the one builtin type of kind BigInt the language's package
// declares, so core learns no spelling and a language that declares none keeps
// refusing such a literal where it is typed.
const Type* languageBigIntegerType(Context& sem, const SemanticPackage& package);

// True for the ARC-managed String kind and the inline FixedString kind.
bool isStringLike(const Type* type);

// True for the kinds whose values are machine integers and whose Type::intWidth
// is therefore meaningful: Integer, Longword, Byte, Shortint and Word. Char,
// Enum and Subrange lower as integers but are not width-parameterised, so they
// are excluded — they take the 64-bit default like every other kind.
bool isIntegerFamilyKind(TypeKind kind);

// True when an integer-family kind is unsigned, which decides whether a narrow
// value is zero- or sign-extended when it is read out of its storage.
// BUCHAR/1-13 stores no signedness flag: `kind` already carries it, because
// every unsigned spelling a language offers maps to Longword, Byte or Word.
bool isUnsignedIntKind(TypeKind kind);

// True for ARC-managed *owning* heap kinds whose local variable slots must be
// arc_release'd at scope exit: the String kind and the DynArray kind. The
// non-owning View kind is deliberately excluded (it never owns its storage).
bool isArcOwning(const Type* type);

// True when a value of `type` transitively owns at least one ARC-managed
// reference: `type` itself is ARC-owning (String/DynArray/List), or it is an
// inline aggregate (Record/Tuple/StaticArray) that recursively contains such a
// field/element. Used to decide whether an aggregate/collection needs
// per-element ARC handling (element-ARC, follow-up B) and, in phase B2, to
// gate which collection element types are supported.
bool transitivelyOwnsArc(const Type* type);

// True when every ARC-managed reference `type` transitively owns is the `string`
// kind (no dynarray/list/set collection leaf). POD types (no ARC leaf) return
// true. Used to distinguish string-leaf aggregates — which element-ARC supports
// (B3b Stage A) — from collection-leaf aggregates, still deferred. Single source
// of truth shared by the sem element-support guard and the lowering witness gate.
bool arcLeavesAllString(const Type* type);

// Exact structural equivalence. Fixed strings are equivalent only when their
// capacities match; assignment compatibility across capacities is a separate
// language rule.
bool areTypesStructurallyEquivalent(const Type* lhs, const Type* rhs);

// Address-only types must be represented by storage addresses during lowering.
bool isAddressOnly(const Type* type);

// True when a raw byte copy preserves the complete value and ownership state.
bool isTriviallyCopyable(const Type* type);

// True when destroying the value must release owned runtime resources.
bool needsDrop(const Type* type);

const Scope* scopeByOwner(const Context& sem,
                          const ::bucle::ast::BaseASTNode* owner);

// Whether `node` lies in the body of `fn` itself, not of a routine nested in
// it: its nearest routine scope is owned by a declaration with a child bound to
// `fn`, as a forward declaration and its definition both are.
bool insideOwnRoutine(const Context& sem,
                      const ::bucle::ast::BaseASTNode* node,
                      const Symbol* fn);

void setOwningScope(Context& sem,
                    const ::bucle::ast::BaseASTNode* target,
                    const ::bucle::ast::BaseASTNode* owner);

const Symbol* declareSymbol(Context& sem,
                            const Scope* scope,
                            SymbolKind kind,
                            const std::string& name,
                            const ::bucle::ast::BaseASTNode* declNode,
                            bool isMutable,
                            const SemanticPackage& package);

const Symbol* ensureBuiltinSymbol(Context& sem,
                                  const std::string& name,
                                  const SemanticPackage& package);

const Symbol* lookupSymbol(const Scope* scope,
                           const std::string& name,
                           const SemanticPackage& package);

BuiltinKind builtinKindFromPackage(const SemanticPackage& package,
                                   const std::string& name);

void setBuiltinType(Context& sem,
                    const ::bucle::ast::BaseASTNode* node,
                    const std::string& typeName);

void setTypeFromSymbol(Context& sem,
                       const ::bucle::ast::BaseASTNode* target,
                       const ::bucle::ast::BaseASTNode* symbolNode);

void setValueCategory(Context& sem,
                      const ::bucle::ast::BaseASTNode* node,
                      ValueCategory value);

void setConstValue(Context& sem,
                   const ::bucle::ast::BaseASTNode* node,
                   ConstValue value);

bool bindIdentifier(Context& sem,
                    const ::bucle::ast::BaseASTNode* identNode,
                    const std::string& name,
                    const Scope* scope,
                    const SemanticPackage& package);

bool bindBuiltinCall(Context& sem,
                     const ::bucle::ast::BaseASTNode* callNode,
                     const ::bucle::ast::BaseASTNode* calleeNode,
                     const std::string& calleeName,
                     bool onlyIfNoResolvedSymbol,
                     const SemanticPackage& package);

bool applyUnaryOperatorTyping(Context& sem,
                              const ::bucle::ast::BaseASTNode* node,
                              const std::string& oper,
                              const Type* operandType,
                              const SemanticPackage& package,
                              const std::string& tableName,
                              std::string* err);

bool applyBinaryOperatorTyping(Context& sem,
                               const ::bucle::ast::BaseASTNode* node,
                               const std::string& oper,
                               const Type* lhsType,
                               const Type* rhsType,
                               const SemanticPackage& package,
                               const std::string& tableName,
                               std::string* err);

// Find or create a routine type (Procedure or Function) with the given parameter list.
// For Function: params[0] is the return type; params[1..] are argument types.
// paramModes has one entry per argument (does NOT include the return-type position).
Type* ensureRoutineType(Context& sem,
                        TypeKind kind,
                        const std::vector<const Type*>& params,
                        const std::vector<ParamMode>& paramModes = {});

// Create an array type with the given element type and inclusive integer bounds.
Type* createArrayType(Context& sem,
                      const Type* elementType,
                      long long low,
                      long long high);

// Return the element type of an array type, or nullptr if not an array.
const Type* getArrayElementType(const Type* arrayType);

// Create a record type. fieldNames[i] / fieldTypes[i] describe each field in declaration order.
Type* createRecordType(Context& sem,
                       const std::string& typeName,
                       const std::vector<std::string>& fieldNames,
                       const std::vector<const Type*>& fieldTypes);

// Return the type of a named field, or nullptr if the type is not a record or the field is absent.
const Type* getRecordFieldType(const Type* recordType, const std::string& fieldName);

// Return the 0-based index of a named field, or -1 if not found.
int getRecordFieldIndex(const Type* recordType, const std::string& fieldName);

// Create a pointer type wrapping the given pointee type.
Type* createPointerType(Context& sem, const Type* pointeeType);

// Create an enum type with the given name and ordered value names.
Type* createEnumType(Context& sem,
                     const std::string& enumName,
                     const std::vector<std::string>& valueNames);

// Return the 0-based ordinal of a named enum value, or -1 if not found.
int getEnumOrdinal(const Type* enumType, const std::string& valueName);

// Return the number of values in an enum type, or 0 if not an enum.
std::size_t getEnumValueCount(const Type* enumType);

// Return the pointee type of a pointer type, or nullptr if the type is not a pointer.
const Type* getPointeeType(const Type* pointerType);

// Create a subrange type with the given integer base type and inclusive bounds.
Type* createSubrangeType(Context& sem,
                         const Type* baseType,
                         long long low,
                         long long high);

// Find or create a set type for the given base ordinal type and inclusive ordinal range.
// elementType is the ordinal base (Char, Enum, Subrange, Integer, etc.).
// low/high are the ordinal bounds of the base type.
Type* ensureSetType(Context& sem,
                    const Type* elementType,
                    long long low,
                    long long high);

// Return the number of 64-bit words needed to store a set with the given type.
// Returns 1 for any non-Set type (safe fallback).
long long setWordCount(const Type* setType);

// ── 5-11b Tier-A composite Type builders ─────────────────────────────────────
// Find-or-create (interning) builders for the container/aggregate kinds, keyed
// by structure so a single canonical Type* per shape exists in a Context. Pure
// Type construction with no language policy (the kinds live in the core enum);
// shared by the per-language cross-module type-spec walkers (DG-5-O = O-C) and
// available to in-file resolvers. Interning matches by kind + element/params +
// shape, independent of the display `name`.

// List<elem> — growable 1-D collection (ARC). params[0] = element type.
Type* ensureListType(Context& sem, const Type* elementType);

// HashSet<elem> — BUCHAR `set[T]` (ARC hash set). params[0] = element type.
Type* ensureHashSetType(Context& sem, const Type* elementType);

// HashMap<key,value> - neutral ARC hash map. params[0] = key, params[1] = value.
Type* ensureHashMapType(Context& sem,
                        const Type* keyType,
                        const Type* valueType);

// View<elem>[dims] — non-owning rank-N strided slice, rank = dims.size().
// params[0] = element type. Like DynArray, the extents are runtime state and not
// part of assignment compatibility (rank-only); a negative extent marks an axis
// whose extent is not a compile-time constant.
Type* ensureViewType(Context& sem,
                     const Type* elementType,
                     const std::vector<long long>& dims);

// DynArray<elem>[dims] — heap N-D array, rank = dims.size(). params[0] = element.
Type* ensureDynArrayType(Context& sem,
                         const Type* elementType,
                         const std::vector<long long>& dims);

// StaticArray<elem>[dims] — compile-time-shaped N-D array. params[0] = element.
Type* ensureStaticArrayType(Context& sem,
                            const Type* elementType,
                            const std::vector<long long>& dims);

// SparseArray<elem>[dims] — coordinate-list (COO) rank-N sparse array (ARC).
// params[0] = element. Extents are runtime state, so compatibility is rank-only,
// exactly as for DynArray.
Type* ensureSparseArrayType(Context& sem,
                            const Type* elementType,
                            const std::vector<long long>& dims);

// SparseMatrix<elem>[rows,cols] — compressed rank-2 sparse matrix (ARC).
// params[0] = element; `storage` names the compressed format and IS part of
// identity, because it is what selects kernels. Extents stay runtime state.
Type* ensureSparseMatrixType(Context& sem,
                             const Type* elementType,
                             const std::vector<long long>& dims,
                             const std::string& storage);

// Tuple<elems...> — ordered heterogeneous product. params[] = element types.
Type* ensureTupleType(Context& sem, const std::vector<const Type*>& elementTypes);

// Closed tagged union. params[] contains alternatives in tag order. The display
// name belongs to the defining language and is not interpreted by core.
//
// `payloadBytes` is the inline payload width beside the i64 tag, in bytes, and
// must be a nonzero multiple of 8 (BUCHAR/1-36, DG-1-36-A). It is REQUIRED
// rather than defaulted so that no construction site can leave core guessing a
// layout: core lays out what the language states, as it does for a fixed
// string's capacity. Whether every alternative fits inside it is the defining
// language's to establish; core neither derives nor verifies it, having no
// compile-time sizeof to do so with.
Type* ensureTaggedUnionType(Context& sem,
                            const std::string& name,
                            const std::vector<const Type*>& alternatives,
                            std::uint32_t payloadBytes);

// Return the base type of a subrange type, or nullptr if not a subrange.
const Type* getSubrangeBase(const Type* subrangeType);

// Return the inclusive lower bound of a subrange type, or 0 if not a subrange.
long long getSubrangeLow(const Type* subrangeType);

// Return the inclusive upper bound of a subrange type, or 0 if not a subrange.
long long getSubrangeHigh(const Type* subrangeType);

// Record a positioned semantic error.  The location is taken from node's
// stored token (line, column set by the parser at AST-build time).
// width is derived from the token's lexeme length if <= 0.
void addDiagnostic(Context& sem,
                   const ::bucle::ast::BaseASTNode* node,
                   const std::string& message);

// As above, with the stable code the language's diagnostic registry assigns
// (languages/<lang>/diagnostics/<lang>_diagnostics.json).
void addDiagnostic(Context& sem,
                   const ::bucle::ast::BaseASTNode* node,
                   const std::string& code,
                   const std::string& message);

// As above, for a diagnostic core emits on behalf of every language: `key` is
// neutral, and each language's registry maps it to its own code.
void addKeyedDiagnostic(Context& sem,
                        const ::bucle::ast::BaseASTNode* node,
                        const std::string& key,
                        const std::string& message);

} // namespace bucle::sem::helpers

#endif // BUCLE_SEM_HELPERS_HPP
