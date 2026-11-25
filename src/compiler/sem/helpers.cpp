// =============================================
// File: src\sem\helpers.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/sem/helpers.hpp>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/sem/names.hpp>
#include <bucle/compiler/sem/numeric_domain.hpp>

#include <algorithm>
#include <charconv>
#include <cmath>
#include <limits>

namespace bucle::sem::helpers {
namespace {

TypeKind builtin_type_kind(const std::string& name) {
  if (name == "void")     return TypeKind::Void;
  if (name == "integer")  return TypeKind::Integer;
  if (name == "real")     return TypeKind::Real;
  if (name == "boolean")  return TypeKind::Boolean;
  if (name == "string")   return TypeKind::String;
  if (name == "char")     return TypeKind::Char;
  if (name == "byte")     return TypeKind::Byte;
  if (name == "shortint") return TypeKind::Shortint;
  if (name == "word")     return TypeKind::Word;
  if (name == "longword") return TypeKind::Longword;
  if (name == "cardinal") return TypeKind::Longword;  // alias
  // BUCHAR-style short aliases (additive, backward-compatible)
  if (name == "bool")     return TypeKind::Boolean;
  if (name == "float")    return TypeKind::Real;
  if (name == "complex")  return TypeKind::Complex;
  if (name == "bigint")   return TypeKind::BigInt;
  if (name == "int"    || name == "int64"  || name == "int32"
   || name == "int16"  || name == "int8")  return TypeKind::Integer;
  if (name == "uint64" || name == "uint32"
   || name == "uint16" || name == "uint8") return TypeKind::Longword;
  return TypeKind::Error;
}

// Storage width in bits of a builtin integer spelling. BUCHAR/1-13: the width
// used to survive only in the type's name, which is why no assignability rule
// could order the widths and why the BUCHAR lowering grew a private name table
// that disagreed with the core BIR mapping — a narrow local was allocated one
// byte and then loaded and stored eight at a time.
//
// Only the widths a language actually spells appear here. PASCALLI's `byte`,
// `shortint`, `word` and `longword` deliberately take the 64-bit default: this
// phase honours the widths BUCHAR advertises and changes no other language.
unsigned builtin_int_width(const std::string& name) {
  if (name == "int8"  || name == "uint8")  return 8;
  if (name == "int16" || name == "uint16") return 16;
  if (name == "int32" || name == "uint32") return 32;
  return 64;
}

std::string canonical_name(const SemanticPackage& package, const std::string& text) {
  return canonicalize_name(text, package.namePolicy.caseSensitive);
}

std::string canonical_operator(const std::string& text) {
  return canonicalize_name(text, false);
}

bool type_matches_name(const Type* type, const std::string& name) {
  if (!type) return false;
  // "numeric" is deliberately the real-or-integer category and NOT the whole
  // numeric lattice. Ordering, `//`, `%`, `div` and `mod` are spelled with it,
  // and keeping it narrow is what makes those operators reject a complex
  // operand by failing to match a row — no rejection code, no new diagnostic.
  // The category that spans the lattice is "scalar" (BUCHAR/1-3A).
  if (name == "numeric") {
    return type->kind == TypeKind::Integer || type->kind == TypeKind::Real;
  }
  // "scalar" is exactly "numeric" plus the complex domain, used with resultType
  // "join" for the operators whose meaning is the same in every domain:
  // + - * / ^ == !=. It is deliberately NOT `domainOf(type) != None`, which is
  // the wider representation-level question: `domainOf` answers Real for a
  // PhysicalQuantity and Integer for Char/Enum/Subrange because that is how
  // they are laid out and computed, while the typing tables must leave all
  // three to their owning hooks and ordinal rows exactly as `numeric` does.
  if (name == "scalar") {
    return type->kind == TypeKind::Integer
        || type->kind == TypeKind::Real
        || type->kind == TypeKind::Complex;
  }
  if (name == "complex") return type->kind == TypeKind::Complex;
  // BUCHAR/5-38: the operands an arbitrary-precision integer operation takes
  // beside a BigInt - another BigInt or any machine integer, which widens. A
  // row spells it only opposite an exact BigInt operand, so two machine
  // integers never reach such a row through it.
  if (name == "biginteger") {
    return type->kind == TypeKind::BigInt || isIntegerFamilyKind(type->kind);
  }
  // "integer"/"real" are type-kind categories, not literal type names — they
  // must match any type of that kind (e.g. BUCHAR's concretely-named "int"),
  // not just types whose name happens to be the literal string "integer"/
  // "real" (the abstract category name assigned to untyped numeric literals
  // by infer_number_type_and_const). This mirrors builtin_type_kind(), which
  // already treats "integer"/"int"/"int8".../"real"/"float" as synonyms
  // mapping to the same TypeKind.
  if (name == "integer") return type->kind == TypeKind::Integer;
  if (name == "real")    return type->kind == TypeKind::Real;
  if (name == "ordinal") {
    return type->kind == TypeKind::Integer
        || type->kind == TypeKind::Byte
        || type->kind == TypeKind::Shortint
        || type->kind == TypeKind::Word
        || type->kind == TypeKind::Longword
        || type->kind == TypeKind::Char
        || type->kind == TypeKind::Enum
        || type->kind == TypeKind::Subrange;
  }
  if (name == "set") return type->kind == TypeKind::Set;
  return type->name == name;
}

bool checked_add(std::int64_t lhs, std::int64_t rhs, std::int64_t& result) {
  if ((rhs > 0 && lhs > std::numeric_limits<std::int64_t>::max() - rhs)
      || (rhs < 0 && lhs < std::numeric_limits<std::int64_t>::min() - rhs))
    return false;
  result = lhs + rhs;
  return true;
}

bool checked_sub(std::int64_t lhs, std::int64_t rhs, std::int64_t& result) {
  if ((rhs < 0 && lhs > std::numeric_limits<std::int64_t>::max() + rhs)
      || (rhs > 0 && lhs < std::numeric_limits<std::int64_t>::min() + rhs))
    return false;
  result = lhs - rhs;
  return true;
}

bool checked_mul(std::int64_t lhs, std::int64_t rhs, std::int64_t& result) {
  if (lhs == 0 || rhs == 0) {
    result = 0;
    return true;
  }
  if ((lhs == -1 && rhs == std::numeric_limits<std::int64_t>::min())
      || (rhs == -1 && lhs == std::numeric_limits<std::int64_t>::min()))
    return false;
  if (lhs > 0) {
    if ((rhs > 0 && lhs > std::numeric_limits<std::int64_t>::max() / rhs)
        || (rhs < 0 && rhs < std::numeric_limits<std::int64_t>::min() / lhs))
      return false;
  } else if ((rhs > 0 && lhs < std::numeric_limits<std::int64_t>::min() / rhs)
             || (rhs < 0 && lhs < std::numeric_limits<std::int64_t>::max() / rhs)) {
    return false;
  }
  result = lhs * rhs;
  return true;
}

} // namespace

Type* ensureBuiltinType(Context& sem, const std::string& name) {
  const TypeKind kind = builtin_type_kind(name);
  for (const auto& type : sem.types) {
    if (type && type->kind == kind && type->name == name) return type.get();
  }
  Type* created = sem.createType(kind, name);
  // The single funnel through which every builtin spelling becomes a type, and
  // therefore the one place the name-to-width table has to be consulted. The
  // width is a property of the spelling, so the interning loop above needs no
  // extra key: two types with the same name always agree on it.
  if (created && isIntegerFamilyKind(kind))
    created->intWidth = builtin_int_width(name);
  return created;
}

bool validateFixedStringCapacity(std::int64_t capacity, std::string* error) {
  if (capacity < 1) {
    if (error) *error = "fixed-string capacity must be at least 1 byte";
    return false;
  }
  if (static_cast<std::uint64_t>(capacity) > kMaxFixedStringCapacity) {
    if (error) {
      *error = "fixed-string capacity exceeds the maximum of "
             + std::to_string(kMaxFixedStringCapacity) + " bytes";
    }
    return false;
  }
  if (error) error->clear();
  return true;
}

Type* ensureFixedStringType(Context& sem,
                            std::int64_t capacity,
                            std::string* error) {
  if (!validateFixedStringCapacity(capacity, error)) return nullptr;
  const auto fixedCapacity = static_cast<std::uint32_t>(capacity);
  for (const auto& type : sem.types) {
    if (type && type->kind == TypeKind::FixedString
        && type->fixedStringCapacity == fixedCapacity)
      return type.get();
  }
  auto* type = sem.createType(
      TypeKind::FixedString, "string[" + std::to_string(fixedCapacity) + "]");
  type->fixedStringCapacity = fixedCapacity;
  if (error) error->clear();
  return type;
}

NumberLexeme readNumberLexeme(const std::string& text) {
  NumberLexeme out;
  const auto isDigit = [](char c) { return c >= '0' && c <= '9'; };

  std::size_t pos = 0;
  std::string digits;  // integer and fraction digits, the point removed
  while (pos < text.size() && isDigit(text[pos])) digits.push_back(text[pos++]);
  const std::size_t intDigits = digits.size();
  std::size_t fracDigits = 0;
  if (pos < text.size() && text[pos] == '.') {
    out.realSpelling = true;
    ++pos;
    while (pos < text.size() && isDigit(text[pos])) {
      digits.push_back(text[pos++]);
      ++fracDigits;
    }
  }
  if (intDigits == 0 && fracDigits == 0) return out;

  // The exponent saturates: past a few hundred digits every nonzero mantissa
  // is already out of range or already fractional, and zero is zero.
  long long exponent = 0;
  if (pos < text.size() && (text[pos] == 'e' || text[pos] == 'E')) {
    out.realSpelling = true;
    ++pos;
    bool negative = false;
    if (pos < text.size() && (text[pos] == '+' || text[pos] == '-'))
      negative = (text[pos++] == '-');
    const std::size_t start = pos;
    while (pos < text.size() && isDigit(text[pos])) {
      if (exponent < 100000) exponent = exponent * 10 + (text[pos] - '0');
      ++pos;
    }
    if (pos == start) return out;
    if (negative) exponent = -exponent;
  }
  if (pos != text.size()) return out;

  // value = digits * 10^scale
  long long scale = exponent - static_cast<long long>(fracDigits);
  const std::size_t firstNonZero = digits.find_first_not_of('0');
  if (firstNonZero == std::string::npos) {
    out.status = NumberLexeme::Status::Exact;
    return out;
  }
  digits.erase(0, firstNonZero);

  if (scale < 0) {
    // The digits shifted off past the point must all be zero.
    const auto dropped = static_cast<std::size_t>(-scale);
    if (dropped >= digits.size()
        || digits.find_first_not_of('0', digits.size() - dropped)
               != std::string::npos) {
      out.status = NumberLexeme::Status::NotIntegral;
      return out;
    }
    digits.erase(digits.size() - dropped);
    scale = 0;
  }
  // INT64_MAX has 19 digits, so 20 or more is out of range on length alone.
  // BUCHAR/5-38: the digits are kept either way, for a language whose
  // arbitrary-precision integer reads the value past INT64_MAX. The exponent
  // saturated at 100000 cannot be expanded, so it keeps none.
  if (static_cast<long long>(digits.size()) + scale > 19) {
    if (scale < 100000) {
      out.digits = digits;
      out.digits.append(static_cast<std::size_t>(scale), '0');
    }
    out.status = NumberLexeme::Status::OutOfRange;
    return out;
  }
  digits.append(static_cast<std::size_t>(scale), '0');

  std::uint64_t magnitude = 0;
  std::from_chars(digits.data(), digits.data() + digits.size(), magnitude);
  out.digits = digits;
  if (magnitude > static_cast<std::uint64_t>(
                      std::numeric_limits<std::int64_t>::max())) {
    out.status = NumberLexeme::Status::OutOfRange;
    return out;
  }
  out.status = NumberLexeme::Status::Exact;
  out.value = static_cast<std::int64_t>(magnitude);
  return out;
}

const Type* languageBigIntegerType(Context& sem, const SemanticPackage& package) {
  for (const auto& name : package.builtinTypes)
    if (builtin_type_kind(name) == TypeKind::BigInt)
      return ensureBuiltinType(sem, name);
  return nullptr;
}

// The kind of a node's resolved type, or Error when it has none yet.
static TypeKind resolved_kind(const Context& sem,
                              const ::bucle::ast::BaseASTNode* node) {
  const auto it = sem.resolvedType.find(node);
  return (it != sem.resolvedType.end() && it->second) ? it->second->kind
                                                      : TypeKind::Error;
}

// BUCHAR/1-60 (DG-1-60-D): a value reduced to the width of the node's integer
// type and extended back by its signedness - what lowering does to a
// complement, a `nand` or a `shl`, which can set bits the type does not have.
static std::int64_t reduce_to_node_width(const Context& sem,
                                         const ::bucle::ast::BaseASTNode* node,
                                         std::int64_t value) {
  const auto it = sem.resolvedType.find(node);
  if (it == sem.resolvedType.end() || !it->second) return value;
  const int width = it->second->intWidth;
  if (width <= 0 || width >= 64) return value;
  const std::uint64_t mask = (std::uint64_t{1} << width) - 1u;
  std::uint64_t bits = static_cast<std::uint64_t>(value) & mask;
  if (!isUnsignedIntKind(it->second->kind)
      && (bits >> (width - 1)) != 0)
    bits |= ~mask;
  return static_cast<std::int64_t>(bits);
}

bool evaluateIntegerConstant(const ::bucle::ast::BaseASTNode* node,
                             const Context& sem,
                             std::int64_t& result) {
  if (!node) return false;

  std::string literalText;
  if (node->getFieldStr("text", literalText) && !literalText.empty()) {
    const NumberLexeme literal = readNumberLexeme(literalText);
    if (literal.status == NumberLexeme::Status::Exact) {
      result = literal.value;
      return true;
    }
    if (literal.status != NumberLexeme::Status::Malformed) return false;
  }
  double literalValue = 0.0;
  if (node->getField("value", literalValue) && std::isfinite(literalValue) &&
      std::trunc(literalValue) == literalValue &&
      literalValue >= -9223372036854775808.0 &&
      literalValue < 9223372036854775808.0) {
    result = static_cast<std::int64_t>(literalValue);
    return true;
  }

  const auto valueIt = sem.constValue.find(node);
  if (valueIt != sem.constValue.end()
      && valueIt->second.kind == ConstValue::Kind::Int) {
    result = valueIt->second.intValue;
    return true;
  }

  const auto symbolIt = sem.resolvedSymbol.find(node);
  if (symbolIt != sem.resolvedSymbol.end() && symbolIt->second) {
    const auto declValue = sem.constValue.find(symbolIt->second->declNode);
    if (declValue != sem.constValue.end()
        && declValue->second.kind == ConstValue::Kind::Int) {
      result = declValue->second.intValue;
      return true;
    }
  }

  const ::bucle::ast::BaseASTNode* operand = nullptr;
  if (node->getField("OPERAND", operand) && operand) {
    std::int64_t value = 0;
    if (!evaluateIntegerConstant(operand, sem, value)) return false;
    std::string op;
    if (!node->getFieldStr("op", op)) node->getFieldStr("oper", op);
    if (op == "+") {
      result = value;
      return true;
    }
    if (op == "-" && value != std::numeric_limits<std::int64_t>::min()) {
      result = -value;
      return true;
    }
    if (op == "not" && isIntegerFamilyKind(resolved_kind(sem, node))) {
      result = reduce_to_node_width(sem, node, ~value);
      return true;
    }
    return false;
  }

  const ::bucle::ast::BaseASTNode* lhsNode = nullptr;
  const ::bucle::ast::BaseASTNode* rhsNode = nullptr;
  if (!node->getField("LHS", lhsNode) || !lhsNode
      || !node->getField("RHS", rhsNode) || !rhsNode)
    return false;

  std::int64_t lhs = 0;
  std::int64_t rhs = 0;
  if (!evaluateIntegerConstant(lhsNode, sem, lhs)
      || !evaluateIntegerConstant(rhsNode, sem, rhs))
    return false;

  std::string op;
  if (!node->getFieldStr("op", op)) node->getFieldStr("oper", op);
  if (op == "+") return checked_add(lhs, rhs, result);
  if (op == "-") return checked_sub(lhs, rhs, result);
  if (op == "*") return checked_mul(lhs, rhs, result);
  if (op == "/" || op == "div") {
    if (rhs == 0
        || (lhs == std::numeric_limits<std::int64_t>::min() && rhs == -1)
        || lhs % rhs != 0)
      return false;
    result = lhs / rhs;
    return true;
  }
  if (op == "%" || op == "mod") {
    if (rhs == 0
        || (lhs == std::numeric_limits<std::int64_t>::min() && rhs == -1))
      return false;
    result = lhs % rhs;
    return true;
  }
  // BUCHAR/1-60 (DG-1-60-C, DG-1-60-D). The bitwise words and the shifts fold
  // to the value lowering computes: reduced to the node's own width, and a
  // count at or past 64 saturating. A negative count is never folded - it is a
  // diagnostic or a trap - and neither is `shr` of a negative value, whose
  // answer depends on whether the language and the type shift it arithmetic or
  // logical; the folder sees neither.
  const bool wordOp = op == "and" || op == "or" || op == "xor" || op == "nand";
  const bool shiftOp = op == "shl" || op == "<<" || op == "shr" || op == ">>";
  if ((wordOp || shiftOp) && !isIntegerFamilyKind(resolved_kind(sem, node)))
    return false;
  if (wordOp) {
    std::int64_t bits = 0;
    if (op == "and")  bits = lhs & rhs;
    if (op == "or")   bits = lhs | rhs;
    if (op == "xor")  bits = lhs ^ rhs;
    if (op == "nand") bits = ~(lhs & rhs);
    result = reduce_to_node_width(sem, node, bits);
    return true;
  }
  if (shiftOp) {
    if (rhs < 0) return false;
    if (op == "shl" || op == "<<") {
      const std::uint64_t shifted =
          rhs >= 64 ? 0u : static_cast<std::uint64_t>(lhs) << rhs;
      result = reduce_to_node_width(sem, node,
                                    static_cast<std::int64_t>(shifted));
      return true;
    }
    if (lhs < 0) return false;
    result = rhs >= 64 ? 0 : (lhs >> rhs);
    return true;
  }
  if (op == "^" && rhs >= 0 && rhs <= 63) {
    std::int64_t power = 1;
    for (std::int64_t i = 0; i < rhs; ++i) {
      if (!checked_mul(power, lhs, power)) return false;
    }
    result = power;
    return true;
  }
  return false;
}

bool isStringLike(const Type* type) {
  return type && (type->kind == TypeKind::String
                  || type->kind == TypeKind::FixedString);
}

bool isIntegerFamilyKind(TypeKind kind) {
  return kind == TypeKind::Integer
      || kind == TypeKind::Longword
      || kind == TypeKind::Byte
      || kind == TypeKind::Shortint
      || kind == TypeKind::Word;
}

bool isUnsignedIntKind(TypeKind kind) {
  return kind == TypeKind::Longword
      || kind == TypeKind::Byte
      || kind == TypeKind::Word;
}

bool isArcOwning(const Type* type) {
  return type && (type->kind == TypeKind::String
                  || type->kind == TypeKind::DynArray
                  || type->kind == TypeKind::List
                  || type->kind == TypeKind::HashSet
                  || type->kind == TypeKind::HashMap
                  || type->kind == TypeKind::SparseArray
                  || type->kind == TypeKind::SparseMatrix
                  // BUCHAR/1-18A: a resource handle is ARC-managed like any
                  // collection, and this is what gives it scope-exit release -
                  // which is what runs the descriptor's destructor and closes an
                  // open file the program never closed.
                  || type->kind == TypeKind::Resource
                  // BUCHAR/5-38: an immutable ARC value, retained to copy.
                  || type->kind == TypeKind::BigInt);
}

bool transitivelyOwnsArc(const Type* type) {
  if (!type) return false;
  if (isArcOwning(type)) return true;   // String, DynArray, List
  switch (type->kind) {
    case TypeKind::Record:
      for (const Type* ft : type->fieldTypes)
        if (transitivelyOwnsArc(ft)) return true;
      return false;
    case TypeKind::Tuple:
      for (const Type* pt : type->params)
        if (transitivelyOwnsArc(pt)) return true;
      return false;
    case TypeKind::StaticArray:
      return !type->params.empty() && transitivelyOwnsArc(type->params[0]);
    case TypeKind::Array:
      return type->elementType && transitivelyOwnsArc(type->elementType);
    case TypeKind::TaggedUnion:
      for (const Type* alternative : type->params)
        if (transitivelyOwnsArc(alternative)) return true;
      return false;
    default:
      return false;
  }
}

bool arcLeavesAllString(const Type* type) {
  if (!type) return true;
  switch (type->kind) {
    case TypeKind::String:   return true;
    case TypeKind::DynArray:
    case TypeKind::List:
    case TypeKind::HashSet:
    case TypeKind::HashMap:  return false;   // a collection ARC leaf
    // PASCALLI/FIELD-INDEX: `Set` is the value bitset, which isArcOwning does
    // not count, not BUCHAR's `HashSet`. Listed here, it made a record holding a
    // set field and a string skip the string copy-in, so both copies released it.
    case TypeKind::Set:      return true;
    // BUCHAR/1-18A: a resource is an ARC leaf that is not a string, so an
    // aggregate containing one takes the general witness path rather than the
    // all-strings fast path. Whether such an aggregate is USEFUL is a language
    // question 1-18A does not answer - it neither offers nor forbids a record
    // with a file field - but answering "are all leaves strings" wrongly here
    // would silently pick the wrong copy discipline if one ever appears.
    case TypeKind::Resource: return false;
    // BUCHAR/5-38: an ARC leaf that is not a string, for Resource's reason.
    case TypeKind::BigInt:   return false;
    case TypeKind::Record:
      for (const Type* ft : type->fieldTypes)
        if (!arcLeavesAllString(ft)) return false;
      return true;
    case TypeKind::Tuple:
      for (const Type* pt : type->params)
        if (!arcLeavesAllString(pt)) return false;
      return true;
    case TypeKind::StaticArray:
      return type->params.empty() || arcLeavesAllString(type->params[0]);
    case TypeKind::Array:
      return !type->elementType || arcLeavesAllString(type->elementType);
    case TypeKind::TaggedUnion:
      // A union needs tag-aware copy/drop even when its only ARC alternative is
      // a string. Do not select the aggregate all-string field-walk fast path.
      return false;
    default:                 return true;    // POD leaf
  }
}

// PASCALLI/LOWER-FIX-8: two pointer types whose targets are being compared,
// innermost first. A type graph is cyclic only through a pointer, as a record
// whose field points at the record itself is, so a pair met again while its
// targets are compared is taken as equivalent: nothing below it can tell the two
// apart that the comparison in progress will not.
namespace {
struct OpenPointerPair {
  const Type* lhs;
  const Type* rhs;
  const OpenPointerPair* outer;
};
} // namespace

static bool equivalentUnder(const Type* lhs, const Type* rhs,
                            const OpenPointerPair* open) {
  if (lhs == rhs) return true;
  if (!lhs || !rhs || lhs->kind != rhs->kind) return false;

  const auto paramsEquivalent = [&]() {
    if (lhs->params.size() != rhs->params.size()) return false;
    for (std::size_t i = 0; i < lhs->params.size(); ++i) {
      if (!equivalentUnder(lhs->params[i], rhs->params[i], open))
        return false;
    }
    return true;
  };

  switch (lhs->kind) {
    case TypeKind::FixedString:
      return lhs->fixedStringCapacity == rhs->fixedStringCapacity;
    case TypeKind::Array:
      return lhs->lowBound == rhs->lowBound
          && lhs->highBound == rhs->highBound
          && equivalentUnder(lhs->elementType, rhs->elementType, open);
    case TypeKind::StaticArray:
      return lhs->arrayDims == rhs->arrayDims && paramsEquivalent();
    case TypeKind::Record:
      if (lhs->fieldNames != rhs->fieldNames
          || lhs->fieldTypes.size() != rhs->fieldTypes.size())
        return false;
      for (std::size_t i = 0; i < lhs->fieldTypes.size(); ++i) {
        if (!equivalentUnder(lhs->fieldTypes[i], rhs->fieldTypes[i], open))
          return false;
      }
      return true;
    case TypeKind::Pointer: {
      for (const OpenPointerPair* pair = open; pair; pair = pair->outer)
        if (pair->lhs == lhs && pair->rhs == rhs) return true;
      const OpenPointerPair inner{lhs, rhs, open};
      return equivalentUnder(lhs->pointeeType, rhs->pointeeType, &inner);
    }
    case TypeKind::Enum:
      return lhs->enumValues == rhs->enumValues;
    case TypeKind::Subrange:
      return lhs->subrangeLow == rhs->subrangeLow
          && lhs->subrangeHigh == rhs->subrangeHigh
          && equivalentUnder(lhs->subrangeBase, rhs->subrangeBase, open);
    case TypeKind::Set:
      return lhs->lowBound == rhs->lowBound
          && lhs->highBound == rhs->highBound
          && equivalentUnder(lhs->elementType, rhs->elementType, open);
    case TypeKind::HashSet:   // BUCHAR set[T]: equal iff element types match
    case TypeKind::HashMap:   // associative storage: key and value must match
      return paramsEquivalent();
    // BUCHAR/1-18A: a resource IS its descriptor name. This is the line that
    // keeps `file` and a future `binwriter` distinct while both are Resource,
    // and it is why core needs one kind rather than one type per handle.
    case TypeKind::Resource:
      return lhs->name == rhs->name;
    case TypeKind::Reference: // ref[T]: equal iff referent types match
      return paramsEquivalent();
    case TypeKind::Procedure:
    case TypeKind::Function:
      return lhs->paramModes == rhs->paramModes && paramsEquivalent();
    case TypeKind::Tuple:
    case TypeKind::Expression:
      return paramsEquivalent();
    // BUCHAR/1-36: the payload width is layout, so it separates two unions the
    // alternatives alone would call equal — the same reason FixedString
    // compares its capacity above.
    case TypeKind::TaggedUnion:
      return lhs->taggedUnionPayloadBytes == rhs->taggedUnionPayloadBytes
          && paramsEquivalent();
    case TypeKind::PhysicalQuantity:
      return lhs->dimVec == rhs->dimVec
          && lhs->scale == rhs->scale
          && lhs->arraySize == rhs->arraySize;
    case TypeKind::UserDefined:
    case TypeKind::SymbolicExpr:
      return lhs->name == rhs->name && paramsEquivalent();
    case TypeKind::Error:
    case TypeKind::Void:
    case TypeKind::Integer:
    case TypeKind::Real:
    case TypeKind::Complex:
    case TypeKind::Boolean:
    case TypeKind::String:
    case TypeKind::BigInt:
    case TypeKind::Char:
    case TypeKind::Byte:
    case TypeKind::Shortint:
    case TypeKind::Word:
    case TypeKind::Longword:
      return true;
  }
  return false;
}

bool areTypesStructurallyEquivalent(const Type* lhs, const Type* rhs) {
  return equivalentUnder(lhs, rhs, nullptr);
}

bool isAddressOnly(const Type* type) {
  if (!type) return false;
  switch (type->kind) {
    case TypeKind::FixedString:
    case TypeKind::Array:
    case TypeKind::StaticArray:
    case TypeKind::Set:
    case TypeKind::TaggedUnion:
      return true;
    case TypeKind::Record:
      return std::any_of(type->fieldTypes.begin(), type->fieldTypes.end(),
                         [](const Type* field) { return isAddressOnly(field); });
    case TypeKind::Tuple:
      return std::any_of(type->params.begin(), type->params.end(),
                         [](const Type* element) { return isAddressOnly(element); });
    default:
      return false;
  }
}

bool isTriviallyCopyable(const Type* type) {
  if (!type) return false;
  switch (type->kind) {
    case TypeKind::Error:
    case TypeKind::Void:
    case TypeKind::String:
    case TypeKind::BigInt:
    case TypeKind::SymbolicExpr:
    case TypeKind::Expression:
    case TypeKind::UserDefined:
      return false;
    case TypeKind::Array:
      return isTriviallyCopyable(type->elementType);
    case TypeKind::StaticArray:
      return !type->params.empty() && isTriviallyCopyable(type->params.front());
    case TypeKind::Record:
      return std::all_of(type->fieldTypes.begin(), type->fieldTypes.end(),
                         [](const Type* field) { return isTriviallyCopyable(field); });
    case TypeKind::Tuple:
      return std::all_of(type->params.begin(), type->params.end(),
                         [](const Type* element) { return isTriviallyCopyable(element); });
    case TypeKind::TaggedUnion:
      return false;
    default:
      return true;
  }
}

bool needsDrop(const Type* type) {
  if (!type) return false;
  switch (type->kind) {
    case TypeKind::String:
    case TypeKind::BigInt:
      return true;
    case TypeKind::Array:
      return needsDrop(type->elementType);
    case TypeKind::StaticArray:
      return !type->params.empty() && needsDrop(type->params.front());
    case TypeKind::Record:
      return std::any_of(type->fieldTypes.begin(), type->fieldTypes.end(),
                         [](const Type* field) { return needsDrop(field); });
    case TypeKind::Tuple:
    case TypeKind::UserDefined:
      return std::any_of(type->params.begin(), type->params.end(),
                         [](const Type* element) { return needsDrop(element); });
    case TypeKind::TaggedUnion:
      return std::any_of(type->params.begin(), type->params.end(),
                         [](const Type* alternative) { return needsDrop(alternative); });
    default:
      return false;
  }
}

const Scope* scopeByOwner(const Context& sem,
                          const ::bucle::ast::BaseASTNode* owner) {
  for (const auto& scope : sem.scopes) {
    if (scope && scope->owner == owner) return scope.get();
  }
  return nullptr;
}

bool insideOwnRoutine(const Context& sem,
                      const ::bucle::ast::BaseASTNode* node,
                      const Symbol* fn) {
  auto scopeIt = sem.owningScope.find(node);
  const Scope* scope = scopeIt != sem.owningScope.end() ? scopeIt->second : nullptr;
  while (scope && scope->kind != ScopeKind::Routine) scope = scope->parent;
  if (!scope || !scope->owner) return false;
  for (const auto& fd : scope->owner->getFieldDescriptors()) {
    ::bucle::ast::FieldRole role = fd.role;
    if (role == ::bucle::ast::FieldRole::Auto && fd.getterAny)
      role = ::bucle::ast::FieldRole::Child;
    if (role != ::bucle::ast::FieldRole::Child || !fd.getterAny) continue;
    void* raw = nullptr;
    if (!fd.getterAny(const_cast<::bucle::ast::BaseASTNode*>(scope->owner), raw) || !raw)
      continue;
    auto symIt = sem.resolvedSymbol.find(static_cast<const ::bucle::ast::BaseASTNode*>(raw));
    if (symIt != sem.resolvedSymbol.end() && symIt->second == fn) return true;
  }
  return false;
}

void setOwningScope(Context& sem,
                    const ::bucle::ast::BaseASTNode* target,
                    const ::bucle::ast::BaseASTNode* owner) {
  if (!target || !owner) return;
  const Scope* scope = scopeByOwner(sem, owner);
  if (!scope) return;
  sem.owningScope[target] = scope;
}

const Symbol* declareSymbol(Context& sem,
                            const Scope* scope,
                            SymbolKind kind,
                            const std::string& name,
                            const ::bucle::ast::BaseASTNode* declNode,
                            bool isMutable,
                            const SemanticPackage& package) {
  if (!scope) return nullptr;
  Scope* writable = const_cast<Scope*>(scope);
  const std::string key = canonical_name(package, name);
  auto it = writable->names.find(key);
  if (it != writable->names.end()) return it->second;

  Symbol* symbol = sem.createSymbol(kind, name);
  symbol->declNode = declNode;
  symbol->scope = scope;
  symbol->isMutable = isMutable;
  writable->names.emplace(key, symbol);
  return symbol;
}

const Symbol* ensureBuiltinSymbol(Context& sem,
                                  const std::string& name,
                                  const SemanticPackage& package) {
  if (!sem.globalScope) sem.createScope(ScopeKind::Global);
  Scope* global = const_cast<Scope*>(sem.globalScope);
  const std::string key = canonical_name(package, name);
  auto it = global->names.find(key);
  if (it != global->names.end()) return it->second;

  Symbol* symbol = sem.createSymbol(SymbolKind::Builtin, name);
  symbol->scope = global;
  global->names.emplace(key, symbol);
  return symbol;
}

const Symbol* lookupSymbol(const Scope* scope,
                           const std::string& name,
                           const SemanticPackage& package) {
  const std::string key = canonical_name(package, name);
  const Scope* current = scope;
  while (current) {
    auto it = current->names.find(key);
    if (it != current->names.end()) return it->second;
    current = current->parent;
  }
  return nullptr;
}

BuiltinKind builtinKindFromPackage(const SemanticPackage& package,
                                   const std::string& name) {
  const auto& tables = package.tables;
  if (!tables.is_object()) return BuiltinKind::None;
  auto it = tables.find("builtins");
  if (it == tables.end() || !it->is_object()) return BuiltinKind::None;
  const std::string key = canonical_operator(name);
  auto bt = it->find(key);
  if (bt == it->end() || !bt->is_string()) return BuiltinKind::None;
  const std::string value = bt->get<std::string>();
  if (value == "Write")  return BuiltinKind::Write;
  if (value == "WriteLn") return BuiltinKind::WriteLn;
  if (value == "Read")   return BuiltinKind::Read;
  if (value == "ReadLn") return BuiltinKind::ReadLn;
  if (value == "Abs")   return BuiltinKind::Abs;
  if (value == "Sqr")   return BuiltinKind::Sqr;
  if (value == "Trunc") return BuiltinKind::Trunc;
  if (value == "Round") return BuiltinKind::Round;
  if (value == "Sqrt")  return BuiltinKind::Sqrt;
  if (value == "Pred")  return BuiltinKind::Pred;
  if (value == "Succ")  return BuiltinKind::Succ;
  if (value == "Ord")    return BuiltinKind::Ord;
  if (value == "Chr")    return BuiltinKind::Chr;
  if (value == "Length") return BuiltinKind::Length;
  if (value == "Concat") return BuiltinKind::Concat;
  if (value == "Copy")   return BuiltinKind::Copy;
  if (value == "Pos")    return BuiltinKind::Pos;
  if (value == "Insert") return BuiltinKind::Insert;
  if (value == "Delete") return BuiltinKind::Delete;
  if (value == "Print")     return BuiltinKind::Print;
  if (value == "Input")     return BuiltinKind::Input;
  if (value == "CastInt")   return BuiltinKind::CastInt;
  if (value == "CastFloat") return BuiltinKind::CastFloat;
  if (value == "CastStr")   return BuiltinKind::CastStr;
  if (value == "CastBool")  return BuiltinKind::CastBool;
  if (value == "MakeComplex") return BuiltinKind::MakeComplex;
  if (value == "CastBigInt") return BuiltinKind::CastBigInt;
  if (value == "RealPart") return BuiltinKind::RealPart;
  if (value == "ImagPart") return BuiltinKind::ImagPart;
  if (value == "Conjugate") return BuiltinKind::Conjugate;
  if (value == "Argument") return BuiltinKind::Argument;
  if (value == "AbsSquared") return BuiltinKind::AbsSquared;
  if (value == "Floor")     return BuiltinKind::Floor;
  if (value == "Ceil")      return BuiltinKind::Ceil;
  if (value == "Pi")        return BuiltinKind::Pi;
  if (value == "Euler")     return BuiltinKind::Euler;
  if (value == "ImaginaryUnit") return BuiltinKind::ImaginaryUnit;
  if (value == "Sin")       return BuiltinKind::Sin;
  if (value == "Cos")       return BuiltinKind::Cos;
  if (value == "Tan")       return BuiltinKind::Tan;
  if (value == "Asin")      return BuiltinKind::Asin;
  if (value == "Acos")      return BuiltinKind::Acos;
  if (value == "Atan")      return BuiltinKind::Atan;
  if (value == "Atan2")     return BuiltinKind::Atan2;
  if (value == "Exp")       return BuiltinKind::Exp;
  if (value == "Ln")        return BuiltinKind::Ln;
  if (value == "Log2")      return BuiltinKind::Log2;
  if (value == "Log10")     return BuiltinKind::Log10;
  if (value == "Expm1")     return BuiltinKind::Expm1;
  if (value == "Log1p")     return BuiltinKind::Log1p;
  if (value == "Min")       return BuiltinKind::Min;
  if (value == "Max")       return BuiltinKind::Max;
  if (value == "Dot")       return BuiltinKind::Dot;
  if (value == "Outer")     return BuiltinKind::Outer;
  if (value == "Norm")      return BuiltinKind::Norm;
  if (value == "Transpose") return BuiltinKind::Transpose;
  if (value == "Adjoint")   return BuiltinKind::Adjoint;
  if (value == "Axpy")      return BuiltinKind::Axpy;
  if (value == "Hadamard")  return BuiltinKind::Hadamard;
  if (value == "ScaleInto") return BuiltinKind::ScaleInto;
  if (value == "DivideInto") return BuiltinKind::DivideInto;
  if (value == "HadamardInto") return BuiltinKind::HadamardInto;
  if (value == "FillInto") return BuiltinKind::FillInto;
  if (value == "CopyInto") return BuiltinKind::CopyInto;
  if (value == "SpmvInto") return BuiltinKind::SpmvInto;
  if (value == "SpmvTransposeInto") return BuiltinKind::SpmvTransposeInto;
  if (value == "SptrsvLowerInto") return BuiltinKind::SptrsvLowerInto;
  if (value == "SptrsvUnitLowerInto") return BuiltinKind::SptrsvUnitLowerInto;
  if (value == "SptrsvDiagonalInto") return BuiltinKind::SptrsvDiagonalInto;
  if (value == "SptrsvUpperInto") return BuiltinKind::SptrsvUpperInto;
  if (value == "SptrsvLowerTransposeInto")
    return BuiltinKind::SptrsvLowerTransposeInto;
  if (value == "SptrsvUnitLowerTransposeInto")
    return BuiltinKind::SptrsvUnitLowerTransposeInto;
  if (value == "SptrsvDiagonalTransposeInto")
    return BuiltinKind::SptrsvDiagonalTransposeInto;
  if (value == "SptrsvUpperTransposeInto")
    return BuiltinKind::SptrsvUpperTransposeInto;
  if (value == "Ilu0Into") return BuiltinKind::Ilu0Into;
  if (value == "Ic0Into") return BuiltinKind::Ic0Into;
  if (value == "Ilu0ApplyInto") return BuiltinKind::Ilu0ApplyInto;
  if (value == "Ic0ApplyInto") return BuiltinKind::Ic0ApplyInto;
  if (value == "PermuteRows") return BuiltinKind::PermuteRows;
  if (value == "PermuteColumns") return BuiltinKind::PermuteColumns;
  if (value == "InversePermutation") return BuiltinKind::InversePermutation;
  if (value == "ScaleRows") return BuiltinKind::ScaleRows;
  if (value == "ScaleColumns") return BuiltinKind::ScaleColumns;
  if (value == "AxpbyInto") return BuiltinKind::AxpbyInto;
  if (value == "Sum")       return BuiltinKind::Sum;
  if (value == "Minimum")   return BuiltinKind::Minimum;
  if (value == "Maximum")   return BuiltinKind::Maximum;
  if (value == "Swap")      return BuiltinKind::Swap;
  // BUCLE/RUNTIME-7 (7-K): the elementwise map family.
  if (value == "SqrtInto")   return BuiltinKind::SqrtInto;
  if (value == "AbsInto")    return BuiltinKind::AbsInto;
  if (value == "FloorInto")  return BuiltinKind::FloorInto;
  if (value == "CeilInto")   return BuiltinKind::CeilInto;
  if (value == "SinInto")    return BuiltinKind::SinInto;
  if (value == "CosInto")    return BuiltinKind::CosInto;
  if (value == "TanInto")    return BuiltinKind::TanInto;
  if (value == "AsinInto")   return BuiltinKind::AsinInto;
  if (value == "AcosInto")   return BuiltinKind::AcosInto;
  if (value == "AtanInto")   return BuiltinKind::AtanInto;
  if (value == "ExpInto")    return BuiltinKind::ExpInto;
  if (value == "LnInto")     return BuiltinKind::LnInto;
  if (value == "Log10Into")  return BuiltinKind::Log10Into;
  if (value == "Expm1Into")  return BuiltinKind::Expm1Into;
  if (value == "Log1pInto")  return BuiltinKind::Log1pInto;
  if (value == "DirectAnalyzeInto") return BuiltinKind::DirectAnalyzeInto;
  if (value == "DirectFactorInto") return BuiltinKind::DirectFactorInto;
  if (value == "DirectSolveInto") return BuiltinKind::DirectSolveInto;
  if (value == "DirectRelease") return BuiltinKind::DirectRelease;
  // BUCHAR/1-18A. Missing one of these three lines is the failure W2 warns
  // about: the name parses, resolvedCall stays empty, and the language's own
  // call validator reports "'open' is not callable" - which reads like a
  // scoping problem rather than an incomplete table.
  if (value == "FileOpen")   return BuiltinKind::FileOpen;
  if (value == "FileExists") return BuiltinKind::FileExists;
  if (value == "FileRemove") return BuiltinKind::FileRemove;
  // BUCHAR/1-18B, and the same failure mode: an absent line reads as a scoping
  // problem at the call site rather than as an incomplete table here.
  if (value == "SaveBin")    return BuiltinKind::SaveBin;
  if (value == "LoadBin")    return BuiltinKind::LoadBin;
  // BUCHAR/1-18C, and the same failure mode again.
  if (value == "BinWriter")  return BuiltinKind::BinWriter;
  if (value == "BinReader")  return BuiltinKind::BinReader;
  if (value == "SaveTxt")    return BuiltinKind::SaveTxt;
  if (value == "LoadTxt")    return BuiltinKind::LoadTxt;
  if (value == "TextWriter") return BuiltinKind::TextWriter;
  if (value == "TextReader") return BuiltinKind::TextReader;
  // BUCLE/RUNTIME-10. The language's own spelling is the table's KEY, so a
  // language names its clock whatever suits it and core recognizes only what
  // the clock measures.
  if (value == "MonotonicSeconds") return BuiltinKind::MonotonicSeconds;
  if (value == "CycleCount")       return BuiltinKind::CycleCount;
  if (value == "UnixMilliseconds") return BuiltinKind::UnixMilliseconds;
  // BUCLE/CMDLN-ARGS-1, on the clocks' rule: the language's spelling is the key.
  if (value == "ArgumentCount")  return BuiltinKind::ArgumentCount;
  if (value == "ArgumentString") return BuiltinKind::ArgumentString;
  if (value == "NetListen")  return BuiltinKind::NetListen;
  // BUCHAR/1-43, on the clocks' rule: the language's spelling is the key, so
  // `run`, `ExecuteProcess` and `SHELL` all arrive here as the same two names.
  if (value == "ProcessRun")     return BuiltinKind::ProcessRun;
  if (value == "ProcessCapture") return BuiltinKind::ProcessCapture;
  // BUCHAR/1-95, and 1-18A's failure mode once more: a missing line reads as
  // "'mkdir' is not callable" at the call rather than as an incomplete table.
  if (value == "DirectoryTest")     return BuiltinKind::DirectoryTest;
  if (value == "FileTest")          return BuiltinKind::FileTest;
  if (value == "DirectoryMake")     return BuiltinKind::DirectoryMake;
  if (value == "DirectoryMakePath") return BuiltinKind::DirectoryMakePath;
  if (value == "FileRename")        return BuiltinKind::FileRename;
  if (value == "DirectoryList")     return BuiltinKind::DirectoryList;
  if (value == "Sha256")            return BuiltinKind::Sha256;
  if (value == "Sha256File")        return BuiltinKind::Sha256File;
  if (value == "LocalTime")         return BuiltinKind::LocalTime;
  if (value == "EnvironmentGet")    return BuiltinKind::EnvironmentGet;
  // BUCHAR/1-102, on the clocks' rule: the language's spelling is the key.
  if (value == "FlushOutput")       return BuiltinKind::FlushOutput;
  return BuiltinKind::None;
}

void setBuiltinType(Context& sem,
                    const ::bucle::ast::BaseASTNode* node,
                    const std::string& typeName) {
  if (!node) return;
  sem.resolvedType[node] = ensureBuiltinType(sem, typeName);
}

void setTypeFromSymbol(Context& sem,
                       const ::bucle::ast::BaseASTNode* target,
                       const ::bucle::ast::BaseASTNode* symbolNode) {
  if (!target || !symbolNode) return;
  auto it = sem.resolvedSymbol.find(symbolNode);
  if (it != sem.resolvedSymbol.end() && it->second && it->second->declaredType) {
    sem.resolvedType[target] = it->second->declaredType;
  }
}

void setValueCategory(Context& sem,
                      const ::bucle::ast::BaseASTNode* node,
                      ValueCategory value) {
  if (!node) return;
  sem.valueCategory[node] = value;
}

void setConstValue(Context& sem,
                   const ::bucle::ast::BaseASTNode* node,
                   ConstValue value) {
  if (!node) return;
  sem.constValue[node] = std::move(value);
}

bool bindIdentifier(Context& sem,
                    const ::bucle::ast::BaseASTNode* identNode,
                    const std::string& name,
                    const Scope* scope,
                    const SemanticPackage& package) {
  if (!identNode) return false;
  const Symbol* symbol = lookupSymbol(scope, name, package);
  if (!symbol) {
    const std::string key = canonical_name(package, name);
    for (const Scope* us : sem.unitScopes) {
      auto it = us->names.find(key);
      if (it != us->names.end()) { symbol = it->second; break; }
    }
  }
  if (!symbol) return false;
  sem.resolvedSymbol[identNode] = symbol;
  return true;
}

bool bindBuiltinCall(Context& sem,
                     const ::bucle::ast::BaseASTNode* callNode,
                     const ::bucle::ast::BaseASTNode* calleeNode,
                     const std::string& calleeName,
                     bool onlyIfNoResolvedSymbol,
                     const SemanticPackage& package) {
  if (!callNode || !calleeNode) return false;
  BuiltinKind builtin = builtinKindFromPackage(package, calleeName);
  if (builtin == BuiltinKind::None) return false;

  auto it = sem.resolvedSymbol.find(calleeNode);
  if (onlyIfNoResolvedSymbol &&
      it != sem.resolvedSymbol.end() &&
      it->second &&
      it->second->kind != SymbolKind::Builtin) {
    return false;
  }

  CallBinding binding;
  binding.builtin = builtin;
  binding.calleeSymbol = ensureBuiltinSymbol(sem, calleeName, package);
  sem.resolvedSymbol[calleeNode] = binding.calleeSymbol;
  sem.resolvedCall[callNode] = binding;
  return true;
}

// The canonical type name of a numeric domain in one language. The integer and
// real spellings are already language-parameterised (BUCHAR says `int`/`float`
// where PASCALLI says `integer`/`real`), and the complex spelling is the domain
// category name itself. This is what makes `resultType: "join"` produce a type
// rather than only a domain, and what keeps `int8 + int8` widening to the
// canonical 64-bit `int` exactly as the concrete `resultType: "int"` row did.
//
// The names come from the Context, not from `package.namePolicy`: the generated
// `package.cpp` populates only `caseSensitive` and `canonicalization`, while the
// literal spellings reach analysis through the semantic registry and are copied
// onto the Context by `execution.cpp`. Reading them from the package would
// silently yield the PASCALLI-shaped defaults in every language. The empty-string
// fallback mirrors `infer_number_type_and_const` in sem_ops.cpp.
static std::string domain_result_type_name(const Context& sem,
                                           NumericDomain domain) {
  switch (domain) {
    case NumericDomain::Integer:
      return sem.literalIntTypeName.empty() ? "integer" : sem.literalIntTypeName;
    case NumericDomain::Real:
      return sem.literalRealTypeName.empty() ? "real" : sem.literalRealTypeName;
    case NumericDomain::Complex:
      return domainCategoryName(domain);
    case NumericDomain::None:
      break;
  }
  return "error";
}

bool applyUnaryOperatorTyping(Context& sem,
                              const ::bucle::ast::BaseASTNode* node,
                              const std::string& oper,
                              const Type* operandType,
                              const SemanticPackage& package,
                              const std::string& tableName,
                              std::string* err) {
  if (!node) {
    if (err) *err = "Unary operator typing requires a target node.";
    return false;
  }
  if (!package.tables.is_object() || !package.tables.contains(tableName)) {
    if (err) *err = "Missing typing table: " + tableName;
    return false;
  }

  const auto& rows = package.tables[tableName];
  const std::string canonOper = canonical_operator(oper);
  for (const auto& row : rows) {
    if (canonical_operator(row.value("operator", "")) != canonOper) continue;
    if (!type_matches_name(operandType, row.value("operandType", ""))) continue;
    std::string resultTypeName = row.value("resultType", "error");
    if (resultTypeName == "join")
      resultTypeName = domain_result_type_name(sem, domainOf(operandType));
    sem.resolvedType[node] = ensureBuiltinType(sem, resultTypeName);
    if (err) err->clear();
    return true;
  }

  sem.resolvedType[node] = ensureBuiltinType(sem, "error");
  if (err) err->clear();
  return true;
}

bool applyBinaryOperatorTyping(Context& sem,
                               const ::bucle::ast::BaseASTNode* node,
                               const std::string& oper,
                               const Type* lhsType,
                               const Type* rhsType,
                               const SemanticPackage& package,
                               const std::string& tableName,
                               std::string* err) {
  if (!node) {
    if (err) *err = "Binary operator typing requires a target node.";
    return false;
  }
  if (!package.tables.is_object() || !package.tables.contains(tableName)) {
    if (err) *err = "Missing typing table: " + tableName;
    return false;
  }

  const auto& rows = package.tables[tableName];
  const std::string canonOper = canonical_operator(oper);
  for (const auto& row : rows) {
    if (canonical_operator(row.value("operator", "")) != canonOper) continue;
    if (!type_matches_name(lhsType, row.value("lhsType", ""))) continue;
    if (!type_matches_name(rhsType, row.value("rhsType", ""))) continue;
    std::string resultTypeName = row.value("resultType", "error");
    if (resultTypeName == "join") {
      resultTypeName = domain_result_type_name(
          sem, joinDomains(domainOf(lhsType), domainOf(rhsType)));
    }
    if (resultTypeName == "lhs")
      sem.resolvedType[node] = lhsType;
    else if (resultTypeName == "rhs")
      sem.resolvedType[node] = rhsType;
    else
      sem.resolvedType[node] = ensureBuiltinType(sem, resultTypeName);
    if (err) err->clear();
    return true;
  }

  sem.resolvedType[node] = ensureBuiltinType(sem, "error");
  if (err) err->clear();
  return true;
}

Type* ensureRoutineType(Context& sem, TypeKind kind, const std::vector<const Type*>& params,
                        const std::vector<ParamMode>& paramModes) {
  const std::string name = (kind == TypeKind::Function) ? "function" : "procedure";
  for (const auto& type : sem.types) {
    if (!type) continue;
    if (type->kind != kind || type->name != name) continue;
    if (type->params == params && type->paramModes == paramModes) return type.get();
  }
  auto* type = sem.createType(kind, name);
  type->params = params;
  type->paramModes = paramModes;
  return type;
}

Type* createArrayType(Context& sem, const Type* elementType, long long low, long long high) {
  auto* t = sem.createType(TypeKind::Array, "array");
  t->elementType = elementType;
  t->lowBound = low;
  t->highBound = high;
  return t;
}

const Type* getArrayElementType(const Type* arrayType) {
  if (!arrayType || arrayType->kind != TypeKind::Array) return nullptr;
  return arrayType->elementType;
}

Type* createRecordType(Context& sem,
                       const std::string& typeName,
                       const std::vector<std::string>& fieldNames,
                       const std::vector<const Type*>& fieldTypes) {
  auto* t = sem.createType(TypeKind::Record, typeName);
  t->fieldNames = fieldNames;
  t->fieldTypes = fieldTypes;
  return t;
}

const Type* getRecordFieldType(const Type* recordType, const std::string& fieldName) {
  if (!recordType || recordType->kind != TypeKind::Record) return nullptr;
  for (std::size_t i = 0; i < recordType->fieldNames.size(); ++i) {
    if (recordType->fieldNames[i] == fieldName)
      return (i < recordType->fieldTypes.size()) ? recordType->fieldTypes[i] : nullptr;
  }
  return nullptr;
}

int getRecordFieldIndex(const Type* recordType, const std::string& fieldName) {
  if (!recordType || recordType->kind != TypeKind::Record) return -1;
  for (std::size_t i = 0; i < recordType->fieldNames.size(); ++i) {
    if (recordType->fieldNames[i] == fieldName)
      return static_cast<int>(i);
  }
  return -1;
}

Type* createPointerType(Context& sem, const Type* pointeeType) {
  auto* t = sem.createType(TypeKind::Pointer, "pointer");
  t->pointeeType = pointeeType;
  return t;
}

const Type* getPointeeType(const Type* pointerType) {
  if (!pointerType || pointerType->kind != TypeKind::Pointer) return nullptr;
  return pointerType->pointeeType;
}

Type* createEnumType(Context& sem,
                     const std::string& enumName,
                     const std::vector<std::string>& valueNames) {
  auto* t = sem.createType(TypeKind::Enum, enumName);
  t->enumValues = valueNames;
  return t;
}

int getEnumOrdinal(const Type* enumType, const std::string& valueName) {
  if (!enumType || enumType->kind != TypeKind::Enum) return -1;
  for (std::size_t i = 0; i < enumType->enumValues.size(); ++i) {
    if (enumType->enumValues[i] == valueName)
      return static_cast<int>(i);
  }
  return -1;
}

std::size_t getEnumValueCount(const Type* enumType) {
  if (!enumType || enumType->kind != TypeKind::Enum) return 0;
  return enumType->enumValues.size();
}

Type* createSubrangeType(Context& sem,
                         const Type* baseType,
                         long long low,
                         long long high) {
  auto* t = sem.createType(TypeKind::Subrange, "subrange");
  t->subrangeBase = baseType;
  t->subrangeLow  = low;
  t->subrangeHigh = high;
  return t;
}

Type* ensureSetType(Context& sem, const Type* elementType, long long low, long long high) {
  for (const auto& type : sem.types) {
    if (!type || type->kind != TypeKind::Set) continue;
    if (type->elementType == elementType &&
        type->lowBound == low && type->highBound == high)
      return type.get();
  }
  auto* t = sem.createType(TypeKind::Set, "set");
  t->elementType = elementType;
  t->lowBound    = low;
  t->highBound   = high;
  return t;
}

long long setWordCount(const Type* setType) {
  if (!setType || setType->kind != TypeKind::Set) return 1;
  const long long count = setType->highBound - setType->lowBound + 1;
  return (count + 63) / 64;
}

// ── 5-11b Tier-A composite Type builders ─────────────────────────────────────

Type* ensureListType(Context& sem, const Type* elementType) {
  for (const auto& t : sem.types) {
    if (t && t->kind == TypeKind::List
        && !t->params.empty() && t->params[0] == elementType)
      return t.get();
  }
  auto* t = sem.createType(TypeKind::List,
                           "list<" + (elementType ? elementType->name : "") + ">");
  t->params.push_back(elementType);
  return t;
}

Type* ensureHashSetType(Context& sem, const Type* elementType) {
  for (const auto& t : sem.types) {
    if (t && t->kind == TypeKind::HashSet
        && !t->params.empty() && t->params[0] == elementType)
      return t.get();
  }
  auto* t = sem.createType(TypeKind::HashSet,
                           "set<" + (elementType ? elementType->name : "") + ">");
  t->params.push_back(elementType);
  return t;
}

Type* ensureHashMapType(Context& sem,
                        const Type* keyType,
                        const Type* valueType) {
  for (const auto& t : sem.types) {
    if (t && t->kind == TypeKind::HashMap && t->params.size() == 2
        && t->params[0] == keyType && t->params[1] == valueType)
      return t.get();
  }
  auto* t = sem.createType(
      TypeKind::HashMap,
      "hashmap<" + (keyType ? keyType->name : "") + ","
          + (valueType ? valueType->name : "") + ">");
  t->params.push_back(keyType);
  t->params.push_back(valueType);
  return t;
}

Type* ensureViewType(Context& sem,
                     const Type* elementType,
                     const std::vector<long long>& dims) {
  const long long rank = static_cast<long long>(dims.size());
  for (const auto& t : sem.types) {
    if (t && t->kind == TypeKind::View
        && !t->params.empty() && t->params[0] == elementType
        && t->dynArrayRank == rank && t->arrayDims == dims)
      return t.get();
  }
  std::string name = "view<" + (elementType ? elementType->name : "") + ">[";
  for (std::size_t i = 0; i < dims.size(); ++i) {
    if (i) name += ",";
    name += (dims[i] < 0) ? "*" : std::to_string(dims[i]);
  }
  name += "]";
  auto* t = sem.createType(TypeKind::View, name);
  t->params.push_back(elementType);
  t->arrayDims = dims;
  t->dynArrayRank = rank;
  return t;
}

Type* ensureDynArrayType(Context& sem,
                         const Type* elementType,
                         const std::vector<long long>& dims) {
  const long long rank = static_cast<long long>(dims.size());
  for (const auto& t : sem.types) {
    if (t && t->kind == TypeKind::DynArray
        && !t->params.empty() && t->params[0] == elementType
        && t->dynArrayRank == rank && t->arrayDims == dims)
      return t.get();
  }
  std::string name = "dynarray<" + (elementType ? elementType->name : "") + ">[";
  for (std::size_t i = 0; i < dims.size(); ++i) {
    if (i) name += ",";
    name += std::to_string(dims[i]);
  }
  name += "]";
  auto* t = sem.createType(TypeKind::DynArray, name);
  t->params.push_back(elementType);
  t->arrayDims = dims;
  t->dynArrayRank = rank;
  return t;
}

Type* ensureStaticArrayType(Context& sem,
                            const Type* elementType,
                            const std::vector<long long>& dims) {
  for (const auto& t : sem.types) {
    if (t && t->kind == TypeKind::StaticArray
        && !t->params.empty() && t->params[0] == elementType
        && t->arrayDims == dims)
      return t.get();
  }
  // Name matches the in-file resolver's `shapeName` ("array<elem>[d0,d1]") so
  // BUCHAR's name-based type-compatibility check treats them as equivalent.
  std::string name = "array<" + (elementType ? elementType->name : "") + ">[";
  for (std::size_t i = 0; i < dims.size(); ++i) {
    if (i) name += ",";
    name += std::to_string(dims[i]);
  }
  name += "]";
  auto* t = sem.createType(TypeKind::StaticArray, name);
  t->params.push_back(elementType);
  t->arrayDims = dims;
  // arraySize = product of all dimensions (the lowering reads this to size the
  // buffer; a zero value would under-allocate to a single element).
  long long total = 1;
  for (long long d : dims) total *= d;
  t->arraySize = total;
  return t;
}

Type* ensureSparseArrayType(Context& sem,
                            const Type* elementType,
                            const std::vector<long long>& dims) {
  const long long rank = static_cast<long long>(dims.size());
  for (const auto& t : sem.types) {
    if (t && t->kind == TypeKind::SparseArray
        && !t->params.empty() && t->params[0] == elementType
        && t->dynArrayRank == rank && t->arrayDims == dims)
      return t.get();
  }
  std::string name = "sparsearray<" + (elementType ? elementType->name : "") + ">[";
  for (std::size_t i = 0; i < dims.size(); ++i) {
    if (i) name += ",";
    name += (dims[i] < 0) ? "*" : std::to_string(dims[i]);
  }
  name += "]";
  auto* t = sem.createType(TypeKind::SparseArray, name);
  t->params.push_back(elementType);
  t->arrayDims = dims;
  t->dynArrayRank = rank;
  return t;
}

Type* ensureSparseMatrixType(Context& sem,
                             const Type* elementType,
                             const std::vector<long long>& dims,
                             const std::string& storage) {
  for (const auto& t : sem.types) {
    if (t && t->kind == TypeKind::SparseMatrix
        && !t->params.empty() && t->params[0] == elementType
        && t->sparseStorage == storage && t->arrayDims == dims)
      return t.get();
  }
  std::string name = "sparsematrix<" + (elementType ? elementType->name : "") + ">[";
  for (std::size_t i = 0; i < dims.size(); ++i) {
    if (i) name += ",";
    name += (dims[i] < 0) ? "*" : std::to_string(dims[i]);
  }
  name += "," + storage + "]";
  auto* t = sem.createType(TypeKind::SparseMatrix, name);
  t->params.push_back(elementType);
  t->arrayDims = dims;
  t->dynArrayRank = 2;
  t->sparseStorage = storage;
  return t;
}

Type* ensureTupleType(Context& sem, const std::vector<const Type*>& elementTypes) {
  for (const auto& t : sem.types) {
    if (t && t->kind == TypeKind::Tuple && t->params == elementTypes)
      return t.get();
  }
  // Named "tuple" to match the in-file resolver (BUCHAR's type-compatibility
  // check compares by name then params; the params disambiguate element types).
  auto* t = sem.createType(TypeKind::Tuple, "tuple");
  t->params = elementTypes;
  return t;
}

Type* ensureTaggedUnionType(Context& sem,
                            const std::string& name,
                            const std::vector<const Type*>& alternatives,
                            std::uint32_t payloadBytes) {
  // The payload width is part of the INTERNING KEY, not merely of the type.
  // Two unions with one name and one alternative list but different payload
  // widths are different layouts, and returning the first for the second would
  // hand out a type whose GEPs address the wrong bytes.
  for (const auto& candidate : sem.types) {
    if (candidate && candidate->kind == TypeKind::TaggedUnion
        && candidate->name == name && candidate->params == alternatives
        && candidate->taggedUnionPayloadBytes == payloadBytes)
      return candidate.get();
  }
  auto* type = sem.createType(TypeKind::TaggedUnion, name);
  type->params = alternatives;
  type->taggedUnionPayloadBytes = payloadBytes;
  return type;
}

const Type* getSubrangeBase(const Type* subrangeType) {
  if (!subrangeType || subrangeType->kind != TypeKind::Subrange) return nullptr;
  return subrangeType->subrangeBase;
}

long long getSubrangeLow(const Type* subrangeType) {
  if (!subrangeType || subrangeType->kind != TypeKind::Subrange) return 0;
  return subrangeType->subrangeLow;
}

long long getSubrangeHigh(const Type* subrangeType) {
  if (!subrangeType || subrangeType->kind != TypeKind::Subrange) return 0;
  return subrangeType->subrangeHigh;
}

static SemDiagnostic makeDiagnostic(const ::bucle::ast::BaseASTNode* node,
                                    const std::string& message) {
  SemDiagnostic d;
  d.message = message;
  if (node && node->hasToken()) {
    const auto& tok = node->getToken();
    d.loc   = tok.loc;
    d.width = std::max(1, static_cast<int>(tok.lexeme.size()));
  }
  return d;
}

void addDiagnostic(Context& sem,
                   const ::bucle::ast::BaseASTNode* node,
                   const std::string& message) {
  sem.errors.push_back(makeDiagnostic(node, message));
}

void addDiagnostic(Context& sem,
                   const ::bucle::ast::BaseASTNode* node,
                   const std::string& code,
                   const std::string& message) {
  SemDiagnostic d = makeDiagnostic(node, message);
  d.code = code;
  sem.errors.push_back(std::move(d));
}

void addKeyedDiagnostic(Context& sem,
                        const ::bucle::ast::BaseASTNode* node,
                        const std::string& key,
                        const std::string& message) {
  SemDiagnostic d = makeDiagnostic(node, message);
  d.key = key;
  sem.errors.push_back(std::move(d));
}

} // namespace bucle::sem::helpers
