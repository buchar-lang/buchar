// =============================================
// File: src/compiler/lowering/ops/lower_ops.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/lowering/ops/lower_ops.hpp>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/bir/instruction.hpp>
#include <bucle/compiler/bir/module.hpp>
#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>
#include <bucle/compiler/sem/builtin.hpp>
#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/sem/helpers.hpp>
#include <bucle/compiler/sem/numeric_domain.hpp>
#include <bucle/compiler/sem/names.hpp>
#include <bucle/compiler/sem/symbol.hpp>
#include <bucle/compiler/sem/type.hpp>

#include <algorithm>
#include <cctype>
#include <functional>
#include <limits>
#include <string>
#include <tuple>
#include <unordered_set>
#include <utility>
#include <vector>

using namespace bucle::bir;

namespace bucle::lower::ops {
namespace {

// ============================================================
// Private helpers — used internally by all impl_* functions.
// These are intentionally not exposed in the header; callers
// interact only through the impl_* interface.
// ============================================================

static std::vector<const ::bucle::ast::BaseASTNode*>
collect_sequence_items(const ::bucle::ast::BaseASTNode* head) {
  std::vector<const ::bucle::ast::BaseASTNode*> items;
  std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
  const ::bucle::ast::BaseASTNode* cur = head;
  while (cur && seen.insert(cur).second) {
    const ::bucle::ast::BaseASTNode* item = nullptr;
    const ::bucle::ast::BaseASTNode* next = nullptr;
    (void)cur->getField("ITEM",  item);
    // Fallback: some languages (e.g. BUCHAR) use VALUE/NEXT (ArgItemASTNode)
    // instead of ITEM/NEXT (SequenceItemASTNode) for argument lists.
    if (!item) (void)cur->getField("VALUE", item);
    (void)cur->getField("NEXT", next);
    if (item) items.push_back(item);
    cur = next;
  }
  return items;
}

static const ::bucle::ast::BaseASTNode*
child_field(const ::bucle::ast::BaseASTNode& node, const std::string& field) {
  if (field.empty()) return nullptr;
  const ::bucle::ast::BaseASTNode* child = nullptr;
  (void)node.getField(field, child);
  return child;
}

static bool node_type_is(const ::bucle::ast::BaseASTNode& n, const std::string& suffix) {
  std::string tn;
  ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(n.nodeTypeId(), tn);
  // Type names are namespace-qualified (e.g. "pascalli::VarDeclarationBlockASTNode"),
  // so match by suffix rather than equality.
  return tn.size() >= suffix.size() &&
         tn.compare(tn.size() - suffix.size(), suffix.size(), suffix) == 0;
}

// The source spelling of a callee node, for a diagnostic. A language spells an
// identifier's text as `name` or as `identifier`; an expression callee has
// neither and yields the empty string.
static std::string callee_name_text(const ::bucle::ast::BaseASTNode* calleeNode) {
  std::string text;
  if (!calleeNode) return text;
  if (!calleeNode->getField("name", text)) text.clear();
  if (text.empty()) (void)calleeNode->getField("identifier", text);
  return text;
}

// Record a fatal lowering error, positioned at `node` when it carries a token.
// The dynamic interpreter stops on the first one and the hardcoded path
// propagates it through generated_lower_entry_checked, so a site that cannot
// emit what the source asked for reports instead of returning silently
// (BUCLE/CALLBIND-1).
static void set_lower_error(LoweringContext& C,
                            const ::bucle::ast::BaseASTNode* node,
                            const std::string& msg) {
  if (!C.sourcePath.empty() && node && node->hasToken()) {
    const auto& loc = node->getToken().loc;
    C.lowerError = C.sourcePath + ":" + std::to_string(loc.line)
                 + ":" + std::to_string(loc.column) + ": error: " + msg;
  } else {
    C.lowerError = "error: " + msg;
  }
}

static bool block_has_terminator(const BasicBlock* BB) {
  if (!BB || BB->insts.empty()) return false;
  const auto op = BB->insts.back().op;
  return op == Op::Ret || op == Op::Br || op == Op::CondBr;
}

static const ::bucle::sem::Type*
resolved_type(const LoweringContext& C, const ::bucle::ast::BaseASTNode* n) {
  if (!C.S || !n) return nullptr;
  auto it = C.S->resolvedType.find(n);
  return it != C.S->resolvedType.end() ? it->second : nullptr;
}

static const ::bucle::sem::Symbol*
resolved_symbol(const LoweringContext& C, const ::bucle::ast::BaseASTNode* n) {
  if (!C.S || !n) return nullptr;
  auto it = C.S->resolvedSymbol.find(n);
  return it != C.S->resolvedSymbol.end() ? it->second : nullptr;
}

// The routine semantics bound a name to call where it is named rather than
// called - a subscript base, `Pair[2]` - or null.
static const ::bucle::sem::Symbol*
bound_call_callee(const LoweringContext& C, const ::bucle::ast::BaseASTNode* n) {
  if (!C.S || !n) return nullptr;
  auto it = C.S->resolvedCall.find(n);
  return it != C.S->resolvedCall.end() ? it->second.calleeSymbol : nullptr;
}

static ValueId slot_for(const LoweringContext& C, const ::bucle::sem::Symbol* sym) {
  if (!sym) return kNoValue;
  auto it = C.slots.find(sym);
  return it != C.slots.end() ? it->second : kNoValue;
}

// Inline storage type: the BIR type a value of sem type `ty` occupies when
// embedded by value inside an aggregate (a record field). Identical to bir_type
// except a StaticArray — whose value representation decays to a pointer — is
// laid out inline as its [total x elem] buffer. This keeps a record's struct
// size and field offsets consistent with how its inline array field is stored.
// PASCALLI/FIELD-INDEX: an Array and a Set, which bir_type decays to a scalar
// too, are laid out by inline_storage_type.
static Type* bir_type_inline(LoweringContext& C, const ::bucle::sem::Type* ty);
static Type* inline_storage_type(LoweringContext& C, const ::bucle::sem::Type* ty);

// PASCALLI/LOWER-FIX-8: the pointer types whose targets bir_type is mapping,
// innermost first. A pointer reaches itself through its target when a record's
// field points at the record (`next: ^TNode`), and BIR types are built, not
// interned, so that walk would never end.
namespace {
struct OpenPointerType {
  const ::bucle::sem::Type* type;
  const OpenPointerType* outer;
};
thread_local const OpenPointerType* openPointerTypes = nullptr;
} // namespace

// PASCALLI/SEM-FIX-1B: the return types the callee hands back through a hidden
// caller-provided destination pointer instead of a register. `FixedString` has
// taken this route since FS-7. `Array` joins it for the sharper of the two
// reasons the call site already records for a static array: `bir_type` decays an
// inline array to a pointer, so returning one by value returned the address of
// the callee's own frame. Before this phase the callee side listed only
// `FixedString`, so a Pascal function with an array result was declared
// returning `i64`, its result slot held one element, and every write to
// `F[i]` inside it was dropped.
static bool returns_through_hidden_dest(const ::bucle::sem::Type* retTy) {
  return retTy && (retTy->kind == ::bucle::sem::TypeKind::FixedString ||
                   retTy->kind == ::bucle::sem::TypeKind::Array);
}

// PASCALLI/SEM-FIX-1B: the parameter types the ABI passes by address in EVERY
// parameter mode, the value-mode copy being made in the callee prologue rather
// than at the call site (FS-7's Model B - one copy-in mechanism serves both
// modes). FixedString has done so since FS-7. `Array` joins it for the same
// reason it returns through a hidden destination: `bir_type` decays an inline
// array to a scalar, so passing one "by value" passed element zero, and the
// callee then subscripted a single i64 slot and read whatever followed it.
static bool param_passed_by_address(const ::bucle::sem::Type* ty) {
  return ty && (ty->kind == ::bucle::sem::TypeKind::FixedString ||
                ty->kind == ::bucle::sem::TypeKind::Array);
}

// BUCHAR/1-36 (DG-1-36-A): the payload width comes from the TYPE, which is what
// makes this a layout rule rather than one language's ABI written into core. It
// was a hardcoded [2 x i64] — BUCHAR's 16 bytes — and nothing checked that an
// alternative fit inside it.
//
// The name carries the width for the same reason every other composite's does:
// two structurally different layouts may not share a struct name, or the
// second silently reuses the first's field offsets. Rounded up to whole i64
// words, and never zero: ensureTaggedUnionType requires the width, so a 0 means
// a construction site that bypassed it, and `[0 x i64]` would lower cleanly and
// address nothing.
//
// BUCLE/VARIANT-1: exported, so a language's own sem-to-BIR mapping answers a
// union with this rather than restating it. BUCHAR's did, under a second struct
// name with the width written in.
static long long tagged_union_payload_words(const ::bucle::sem::Type* ty) {
  const long long stated =
      ty ? static_cast<long long>(ty->taggedUnionPayloadBytes) : 0;
  return stated > 8 ? (stated + 7) / 8 : 1;
}

static Type* bir_type(LoweringContext& C, const ::bucle::sem::Type* ty) {
  if (!ty) return C.B.typeI64();
  switch (ty->kind) {
    case ::bucle::sem::TypeKind::Boolean: return C.B.typeI1();
    case ::bucle::sem::TypeKind::Real:    return C.B.typeF64();
    // BUCHAR/1-3B: the inline { real, imaginary } binary64 pair. This must stay
    // byte-identical to the BUCHAR `sem_to_bir` Complex arm in
    // languages/buchar/lowering/src/lower_ops.cpp — the two mappings size and
    // write the same storage, and a divergence corrupts aggregate copies
    // silently rather than failing anything.
    case ::bucle::sem::TypeKind::Complex:
      return C.B.typeStruct("complex", {C.B.typeF64(), C.B.typeF64()});
    case ::bucle::sem::TypeKind::String:  return C.B.typePtr(C.B.typeI8());
    // BUCHAR/5-38: an ARC-managed opaque pointer, as the language's own
    // sem_to_bir mapping must also say.
    case ::bucle::sem::TypeKind::BigInt:  return C.B.typePtr(C.B.typeI8());
    case ::bucle::sem::TypeKind::FixedString:
      return C.B.typeFixedString(ty->fixedStringCapacity);
    case ::bucle::sem::TypeKind::Record: {
      std::vector<Type*> fieldBirTypes;
      fieldBirTypes.reserve(ty->fieldTypes.size());
      for (const auto* ft : ty->fieldTypes)
        fieldBirTypes.push_back(bir_type_inline(C, ft));
      return C.B.typeStruct(ty->name, fieldBirTypes);
    }
    case ::bucle::sem::TypeKind::Pointer: {
      // A BIR pointer's element type never reaches LLVM, whose pointers are
      // opaque, so the walk stops at a pointer it is already inside and every
      // acyclic pointer maps as before.
      for (const OpenPointerType* open = openPointerTypes; open; open = open->outer)
        if (open->type == ty) return C.B.typePtr(C.B.typeI8());
      const OpenPointerType inner{ty, openPointerTypes};
      openPointerTypes = &inner;
      Type* pointeeTy = bir_type(C, ty->pointeeType);
      openPointerTypes = inner.outer;
      return C.B.typePtr(pointeeTy);
    }
    case ::bucle::sem::TypeKind::Enum:
    case ::bucle::sem::TypeKind::Char:
    case ::bucle::sem::TypeKind::Byte:
    case ::bucle::sem::TypeKind::Shortint:
    case ::bucle::sem::TypeKind::Word:
    case ::bucle::sem::TypeKind::Longword:
      return C.B.typeI64();
    case ::bucle::sem::TypeKind::Void:
      return C.B.typeVoid();
    case ::bucle::sem::TypeKind::Subrange:
      return bir_type(C, ty->subrangeBase);
    case ::bucle::sem::TypeKind::Set:
      // PASCALLI value bitset: a [W x i64] word array on the stack.
      // The BIR type for the slot pointer is ptr-to-i64.
      return C.B.typePtr(C.B.typeI64());
    case ::bucle::sem::TypeKind::HashSet:
      // BUCHAR set[T]: ARC-managed opaque heap pointer (BucharSet*).
      return C.B.typePtr(C.B.typeI8());
    case ::bucle::sem::TypeKind::HashMap:
      // Neutral ARC-managed associative storage; payload is language-owned.
      return C.B.typePtr(C.B.typeI8());
    case ::bucle::sem::TypeKind::Resource:
      // BUCHAR/1-18A: an ARC-managed opaque handle (BucleFile* and later its
      // siblings). The payload is the runtime's alone, so core sees a byte
      // pointer and nothing more. The language's own sem_to_bir mapping must
      // agree with this line - two parallel mappings that disagree on a layout
      // is the classic aggregate-corruption trap.
      return C.B.typePtr(C.B.typeI8());
    case ::bucle::sem::TypeKind::Procedure: {
      // sem: params[0..n-1] = parameter types; paramModes parallel
      std::vector<Type*> paramBirTypes;
      paramBirTypes.reserve(ty->params.size());
      for (std::size_t i = 0; i < ty->params.size(); ++i) {
        Type* pt = bir_type(C, ty->params[i]);
        if (ty->params[i] &&
            ty->params[i]->kind == ::bucle::sem::TypeKind::FixedString) {
          pt = C.B.typePtr(pt);
        } else if (i < ty->paramModes.size()) {
          const auto m = ty->paramModes[i];
          if (m == ::bucle::sem::ParamMode::Reference || m == ::bucle::sem::ParamMode::Out)
            pt = C.B.typePtr(pt);
        }
        paramBirTypes.push_back(pt);
      }
      return C.B.typePtr(C.B.typeFnV(C.B.typeVoid(), paramBirTypes));
    }
    case ::bucle::sem::TypeKind::Function: {
      // sem: params[0] = return type, params[1..n-1] = parameter types;
      // paramModes[i] corresponds to params[i+1]
      const bool fixedRet =
          !ty->params.empty() && returns_through_hidden_dest(ty->params[0]);
      Type* semanticRetTy = ty->params.empty() ? C.B.typeVoid()
                                                : bir_type(C, ty->params[0]);
      Type* retTy = fixedRet ? C.B.typeVoid() : semanticRetTy;
      std::vector<Type*> paramBirTypes;
      paramBirTypes.reserve((ty->params.size() > 1 ? ty->params.size() - 1 : 0)
                            + (fixedRet ? 1 : 0));
      if (fixedRet) paramBirTypes.push_back(C.B.typePtr(semanticRetTy));
      for (std::size_t i = 1; i < ty->params.size(); ++i) {
        Type* pt = bir_type(C, ty->params[i]);
        const std::size_t modeIdx = i - 1;
        if (param_passed_by_address(ty->params[i])) {
          pt = C.B.typePtr(bir_type_inline(C, ty->params[i]));
        } else if (modeIdx < ty->paramModes.size()) {
          const auto m = ty->paramModes[modeIdx];
          if (m == ::bucle::sem::ParamMode::Reference || m == ::bucle::sem::ParamMode::Out)
            pt = C.B.typePtr(pt);
        }
        paramBirTypes.push_back(pt);
      }
      return C.B.typePtr(C.B.typeFnV(retTy, paramBirTypes));
    }
    case ::bucle::sem::TypeKind::PhysicalQuantity:
      // Scalar quantity lowers to f64; fixed-size array to ptr(f64).
      return (ty->arraySize > 0) ? C.B.typePtr(C.B.typeF64()) : C.B.typeF64();
    case ::bucle::sem::TypeKind::Expression:
      return C.B.typePtr(C.B.typeI8()); // opaque AST pointer (BUCHAR-3)
    case ::bucle::sem::TypeKind::StaticArray:
      // Static array: pointer to element-zero of a contiguous alloca.
      if (!ty->params.empty()) return C.B.typePtr(bir_type(C, ty->params[0]));
      return C.B.typePtr(C.B.typeI8());
    case ::bucle::sem::TypeKind::DynArray:
      // Dynamic array: ARC-managed opaque heap pointer (BucharDynArray*).
      return C.B.typePtr(C.B.typeI8());
    case ::bucle::sem::TypeKind::List:
      // List: ARC-managed opaque heap pointer (BucharList*).
      return C.B.typePtr(C.B.typeI8());
    case ::bucle::sem::TypeKind::SparseArray:
    case ::bucle::sem::TypeKind::SparseMatrix:
      // BUCHAR/5-8a: ARC-managed opaque heap pointers (BucharSparseArray* /
      // BucharSparseMatrix*). This mapping and the language's own sem_to_bir are
      // two parallel tables that must agree; a kind missing here silently falls
      // through to the i64 default and the slot is then loaded as an integer.
      return C.B.typePtr(C.B.typeI8());
    case ::bucle::sem::TypeKind::Reference:
      // Non-owning writable reference: a pointer to the referent's storage.
      return C.B.typePtr(ty->params.empty() ? C.B.typeI8()
                                            : bir_type(C, ty->params[0]));
    case ::bucle::sem::TypeKind::View: {
      // Non-owning rank-N strided slice descriptor:
      //   { T* data, [N x i64] shape, [N x i64] stride }
      // Strides are counted in elements. A sliced or rank-reduced view is not
      // contiguous, so an explicit stride vector is required — the DynArray
      // runtime deliberately stores none and recomputes row-major strides from
      // its shape, which is only valid for a whole array.
      // Must stay identical to the BUCHAR `sem_to_bir` View arm.
      const long long rank = ty->dynArrayRank > 0 ? ty->dynArrayRank : 1;
      ::bucle::bir::Type* axisTy =
          C.B.typeArray(C.B.typeI64(), static_cast<std::uint32_t>(rank));
      return C.B.typeStruct("view" + std::to_string(rank),
          { C.B.typePtr(ty->params.empty() ? C.B.typeI8()
                                           : bir_type(C, ty->params[0])),
            axisTy, axisTy });
    }
    case ::bucle::sem::TypeKind::Tuple: {
      std::vector<Type*> elemBirTypes;
      elemBirTypes.reserve(ty->params.size());
      for (const auto* p : ty->params)
        elemBirTypes.push_back(bir_type_inline(C, p));
      return C.B.typeStruct("tuple_" + std::to_string(ty->params.size()), elemBirTypes);
    }
    case ::bucle::sem::TypeKind::TaggedUnion:
      return impl_tagged_union_bir_type(C, ty);
    default:                              return C.B.typeI64();
  }
}

// BUCHAR/1-13: the type that occupies bytes, as opposed to the value type
// `bir_type` returns. They differ only for a narrow integer, whose value is
// always 64-bit and whose storage is not. Every layout site — alloca, global,
// record field, array element — has to route through here; a value site must
// not, or a narrow field reaches a call boundary at its storage width, which is
// what made a narrow record field fail IR verification before this phase.
static Type* bir_storage_type(LoweringContext& C, const ::bucle::sem::Type* ty) {
  if (Type* narrow = impl_narrow_int_bir_type(C, ty)) return narrow;
  return bir_type(C, ty);
}

static Type* bir_type_inline(LoweringContext& C, const ::bucle::sem::Type* ty) {
  if (ty && ty->kind == ::bucle::sem::TypeKind::StaticArray && !ty->params.empty()) {
    long long total = ty->arraySize > 0 ? ty->arraySize : 1;
    return C.B.typeArray(bir_type_inline(C, ty->params[0]),
                         static_cast<unsigned>(total));
  }
  // PASCALLI/FIELD-INDEX: an array or a set field took one 8-byte slot, so
  // `tags[2]` of `record x: integer; tags: array[1..2] of string end` was the
  // next element's `x`, and every memcpy of such a record stopped short.
  if (ty && (ty->kind == ::bucle::sem::TypeKind::Array ||
             ty->kind == ::bucle::sem::TypeKind::Set))
    return inline_storage_type(C, ty);
  return bir_storage_type(C, ty);
}

// 5-11c G4d/L9c: the BIR storage type reserving the FULL inline footprint of
// `ty`. Plain `bir_type` decays a value array/set to a scalar (Array/Set →
// `default → i64`), which under-allocates the storage and lets an index write
// overflow into whatever follows it. This mirrors `ensure_slot`'s per-kind sizing
// so the same type is laid out identically wherever it is stored (opaque pointers
// make the pointee annotation irrelevant; only the reserved size matters).
// Scalars, enums, subranges, records, tuples, and static arrays already size
// correctly via `bir_type_inline`.
//
// PASCALLI/SEM-FIX-1B renamed this from `global_storage_type`. It had already
// outgrown the name at the ARC zero-init in `ensure_slot`, which is a local
// alloca, and this phase asks it the same question at two more non-global sites:
// the length of a whole-aggregate assignment copy, and the footprint of a
// hidden-destination return. The question is about the type, not about where it
// lives, and answering it in one place is what keeps a local, a global and an
// sret destination of one type the same size.
static Type* inline_storage_type(LoweringContext& C, const ::bucle::sem::Type* ty) {
  if (ty && ty->kind == ::bucle::sem::TypeKind::Array && ty->elementType) {
    long long totalCount = 1;
    const ::bucle::sem::Type* cursor = ty;
    while (cursor && cursor->kind == ::bucle::sem::TypeKind::Array) {
      totalCount *= cursor->highBound - cursor->lowBound + 1;
      cursor = cursor->elementType;
    }
    // The element at its inline footprint: a set element is its word array.
    return C.B.typeArray(bir_type_inline(C, cursor),
                         static_cast<unsigned>(totalCount));
  }
  if (ty && ty->kind == ::bucle::sem::TypeKind::Set) {
    const long long W = ::bucle::sem::helpers::setWordCount(ty);
    return C.B.typeArray(C.B.typeI64(), static_cast<unsigned>(W));
  }
  return bir_type_inline(C, ty);
}

// A top-level ARC-owning global holds a single owning heap reference (`i8*`) that
// must be released once at unit/module teardown. Used by the generic unit-lowering
// path to emit `arc_release` in `<unit>_final` for an ARC-typed unit `var` (the
// PASCALLI `String` cross-unit lifecycle; structurally the same for list / set /
// dynarray). Value globals (scalar / record / array / set-bitset) own no ARC ref.
static bool is_arc_pointer_global(const ::bucle::sem::Type* ty) {
  if (!ty) return false;
  switch (ty->kind) {
    case ::bucle::sem::TypeKind::String:
    case ::bucle::sem::TypeKind::List:
    case ::bucle::sem::TypeKind::HashSet:
    case ::bucle::sem::TypeKind::HashMap:
    case ::bucle::sem::TypeKind::DynArray:
    case ::bucle::sem::TypeKind::SparseArray:
    case ::bucle::sem::TypeKind::SparseMatrix:
    // BUCHAR/1-18A: a unit-level handle is released exactly once in
    // <unit>_final, which is what closes a file a module opened in its
    // `initialization:` block and never closed.
    case ::bucle::sem::TypeKind::Resource:
    // BUCHAR/5-38: a unit-level bigint owns its value like a string.
    case ::bucle::sem::TypeKind::BigInt:
      return true;
    default:
      return false;
  }
}

// PASCALLI/SEM-FIX-1B: materialize the `var` declarations of one declaration
// list as zero-initialised BIR globals and register them in C.symToGlobal, so
// ensure_slot resolves every read and write to the global's address instead of
// allocating a phantom local. Extracted from the unit path and now shared with
// the program path, which had no equivalent: a program-level `var` became a
// fresh alloca in main AND another in every routine that named it, so a routine
// could neither read nor write the program's variable and said nothing about it.
// One definition, so a program-level and a unit-level `var` cannot be laid out
// or sized differently.
//
// `exported` is the unit INTERFACE case; a program exports nothing. A global
// that owns ARC is appended to `arcGlobals` because what it owns has to be
// released exactly once at teardown — `<unit>_final` for a unit, the end of main
// for a program. Two shapes qualify and `emit_arc_global_release` tells them
// apart by the sem type carried here: one that IS an ARC reference, and an
// aggregate that CONTAINS them. Only the first was collected before
// PASCALLI/SEM-FIX-1B, so a `record` with a string field or an `array of string`
// at unit level leaked every leaf; making program-level vars globals would have
// extended that leak to the program, because main's scope release skips a
// symToGlobal-backed symbol by design.
static void materialize_level_var_globals(
    LoweringContext& C,
    const ::bucle::ast::BaseASTNode* declHead,
    bool exported,
    std::vector<std::pair<Global*, const ::bucle::sem::Type*>>& arcGlobals) {
  for (const auto* block : collect_sequence_items(declHead)) {
    if (!block || !node_type_is(*block, "VarDeclarationBlockASTNode")) continue;
    const ::bucle::ast::BaseASTNode* itemsHead = nullptr;
    block->getField("VARIABLES", itemsHead);
    for (const auto* item : collect_sequence_items(itemsHead)) {
      if (!item || !node_type_is(*item, "VarDeclarationItemASTNode")) continue;
      const ::bucle::ast::BaseASTNode* identsHead = nullptr;
      item->getField("IDENTIFIERS", identsHead);
      for (const auto* ident : collect_sequence_items(identsHead)) {
        const auto* sym = resolved_symbol(C, ident);
        if (!sym || sym->kind != ::bucle::sem::SymbolKind::Variable) continue;
        if (C.symToGlobal.count(sym)) continue;
        // BUCHAR/1-42: a level `var` is the only user storage that becomes a
        // link symbol, so it is the one that must not be spelled as a runtime
        // one. Canonicalization first — the case rule decides the identity, and
        // the link name is minted from that identity.
        const std::string gName = impl_source_link_name(
            ::bucle::sem::canonicalize_name(
                sym->name, C.identifiersCaseSensitive()));
        Global& g = C.B.createGlobal(
            gName, inline_storage_type(C, sym->declaredType), /*isConst=*/false);
        C.symToGlobal[sym] = &g;
        if (exported) C.M.exportedGlobals.insert(gName);
        if (is_arc_pointer_global(sym->declaredType) ||
            ::bucle::sem::helpers::transitivelyOwnsArc(sym->declaredType))
          arcGlobals.push_back({&g, sym->declaredType});
      }
    }
  }
}

static void ensure_slot(LoweringContext& C, const ::bucle::sem::Symbol* sym) {
  if (!sym) return;
  if (slot_for(C, sym) != kNoValue) return;

  // Symbols backed by a named BIR global (module-level declarations and
  // cross-module imports — phase 5-1b) resolve to the global's address rather
  // than a fresh local alloca. BUCLE/LOWER-2: the step is
  // impl_materialize_global_slot, which languages needing a slot outside an
  // identifier lowering reach too, so a global-backed slot is established in
  // exactly one place.
  if (impl_materialize_global_slot(C, sym)) return;

  if (sym->kind != ::bucle::sem::SymbolKind::Variable &&
      sym->kind != ::bucle::sem::SymbolKind::Parameter) return;
  const auto* ty = sym->declaredType;
  if (ty && ty->kind == ::bucle::sem::TypeKind::Array && ty->elementType) {
    // Flatten multi-dimensional arrays: multiply all dimension sizes and use
    // the scalar element type. a[1..3] of a[1..4] of integer → alloca(i64, 12).
    long long totalCount = 1;
    const ::bucle::sem::Type* cursor = ty;
    while (cursor && cursor->kind == ::bucle::sem::TypeKind::Array) {
      totalCount *= cursor->highBound - cursor->lowBound + 1;
      cursor = cursor->elementType;
    }
    Type* elemTy = bir_type_inline(C, cursor);
    C.slots[sym] = C.B.alloca_array(elemTy, C.B.const_i64(totalCount));
  } else if (ty && ty->kind == ::bucle::sem::TypeKind::Set) {
    // A set is a [W x i64] word array; W = ceil((high-low+1)/64).
    const long long W = ::bucle::sem::helpers::setWordCount(ty);
    C.slots[sym] = C.B.alloca_array(C.B.typeI64(), C.B.const_i64(W));
  } else if (ty && (ty->kind == ::bucle::sem::TypeKind::String
                    || ty->kind == ::bucle::sem::TypeKind::DynArray
                    || ty->kind == ::bucle::sem::TypeKind::List
                    || ty->kind == ::bucle::sem::TypeKind::HashSet
                    || ty->kind == ::bucle::sem::TypeKind::HashMap
                    || ty->kind == ::bucle::sem::TypeKind::SparseArray
                    || ty->kind == ::bucle::sem::TypeKind::SparseMatrix
                    // BUCHAR/1-18A. The null-init is the whole reason a
                    // resource joins this arm rather than falling through to a
                    // bare alloca: `var f: file;` with no initializer is
                    // grammatical and is exactly how a module-level handle is
                    // declared before its `initialization:` block opens it, so
                    // the slot has to be releasable before anything is stored
                    // in it.
                    || ty->kind == ::bucle::sem::TypeKind::Resource
                    // BUCHAR/5-38: null reads as zero and releases as nothing.
                    || ty->kind == ::bucle::sem::TypeKind::BigInt)) {
    // String / dynarray / list / resource slot holds an ARC-managed heap
    // pointer (i8*); initialised to null for null-safe copy-on-assign and
    // scope-exit release.
    Type* strPtrTy = C.B.typePtr(C.B.typeI8());
    ValueId slot = C.B.alloca_ty(strPtrTy);
    C.B.store_ty(strPtrTy, slot, C.B.ptr_null(strPtrTy));
    C.slots[sym] = slot;
  } else if (ty && ty->kind == ::bucle::sem::TypeKind::FixedString) {
    Type* fixedTy = bir_type(C, ty);
    ValueId slot = C.B.alloca_ty(fixedTy);
    ValueId lengthPtr = C.B.gep_struct(fixedTy, slot, 0);
    C.B.store_ty(C.B.typeI32(), lengthPtr, C.B.const_int(C.B.typeI32(), 0));
    Type* dataTy = fixedTy->params[1];
    ValueId dataPtr = C.B.gep_struct(fixedTy, slot, 1);
    ValueId firstByte = C.B.gep_array(dataTy, dataPtr, C.B.const_i64(0));
    C.B.store_ty(C.B.typeI8(), firstByte, C.B.const_int(C.B.typeI8(), 0));
    C.slots[sym] = slot;
  } else {
    C.slots[sym] = C.B.alloca_ty(bir_storage_type(C, ty));
  }

  // Inline aggregates that own ARC leaves start with null in every owning
  // slot. This is both their default value and the precondition that makes
  // partial field/element initialization and scope-exit destruction safe.
  // Direct ARC values were initialized in their dedicated arm above.
  if (ty && C.slots[sym] != kNoValue &&
      !::bucle::sem::helpers::isArcOwning(ty) &&
      ::bucle::sem::helpers::transitivelyOwnsArc(ty)) {
    C.B.memset(C.slots[sym], C.B.const_i64(0),
               C.B.size_of_ty(inline_storage_type(C, ty)));
  }
}

static std::string canon_op(std::string_view text) {
  return ::bucle::sem::canonicalize_name(text, false);
}

static BasicBlock& label_block(LoweringContext& C, const std::string& name) {
  auto it = C.labelBlocks.find(name);
  if (it != C.labelBlocks.end()) return *it->second;
  auto* saved = C.B.BB;
  BasicBlock& bb = C.B.createBlock(*C.currentFn, name);
  C.labelBlocks[name] = &bb;
  C.B.positionAtEnd(saved);
  return bb;
}

static Function* ensure_fn(LoweringContext& C, const std::string& name,
                            Type* ret, std::initializer_list<Type*> params) {
  for (auto& f : C.M.funcs) if (f.name == name) return &f;
  return &C.B.createFunction(name, C.B.typeFn(ret, params));
}

struct StringView { ValueId data = kNoValue; ValueId length = kNoValue; };

struct MutableStringRef {
  ValueId data = kNoValue;
  ValueId lengthAddress = kNoValue;
  ValueId capacity = kNoValue;
};

// BUCLE/RUNTIME-4: the string runtime vocabulary is BUCLE's, so these read the
// names directly instead of looking them up in a per-language table. Under LA2
// that moves every op below from Tier B to Tier A - the logic was always
// generic, and now the runtime names are too.
//
// A fixed string is BUCLE's own layout (bucle_rt_string.h), so its accessors are
// BUCLE's. An ARC string is the language's, so its accessors are the five-symbol
// adapter protocol the language defines under BUCLE-declared names. Both sides
// are fixed vocabulary; neither is a parameter.
namespace rt {
constexpr const char* kFixedData          = "bucle_fixed_string_data";
constexpr const char* kFixedLength        = "bucle_fixed_string_length";
constexpr const char* kFixedLengthAddress = "bucle_fixed_string_length_address";
constexpr const char* kFixedInitLiteral   = "bucle_fixed_string_init_literal";
constexpr const char* kFixedCopy          = "bucle_fixed_string_copy";
constexpr const char* kFixedFromArc       = "bucle_fixed_string_from_arc";
constexpr const char* kFixedToArc         = "bucle_fixed_string_to_arc";
constexpr const char* kFixedInsert        = "bucle_fixed_string_insert";
constexpr const char* kFixedDelete        = "bucle_fixed_string_delete";
constexpr const char* kFixedPrint         = "bucle_fixed_string_print";
// BUCHAR/1-52 (DG-1-52-C): an unsigned 64-bit value's decimal writer and string
// conversion. BUCLE's names for BUCLE's spelling, beside the fixed-string
// writer; only a language that sets `unsignedIntegers` reaches them.
constexpr const char* kPrintU64           = "bucle_print_u64";
constexpr const char* kStringFromU64      = "bucle_string_from_u64";
constexpr const char* kViewEqual          = "bucle_string_view_equal";
constexpr const char* kViewConcat         = "bucle_string_view_concat";
constexpr const char* kViewCopy           = "bucle_string_view_copy";
constexpr const char* kViewPos            = "bucle_string_view_pos";
// PASCALLI/STR-PLUS (DG-STR-PLUS-A): `s[i]`, checked, promoted from BUCHAR.
constexpr const char* kViewIndex          = "bucle_string_view_index";
constexpr const char* kViewSetIndex       = "bucle_string_view_set_index";
// PASCALLI/STR-PLUS: a `char` read and ReadLn's line end.
constexpr const char* kReadChar           = "bucle_read_char";
constexpr const char* kReadSkipLine       = "bucle_read_skip_line";
// The adapter protocol - declared by BUCLE, defined by the owning language.
constexpr const char* kArcData          = "bucle_string_arc_data";
constexpr const char* kArcLength        = "bucle_string_arc_length";
constexpr const char* kArcLengthAddress = "bucle_string_arc_length_address";
constexpr const char* kArcCapacity      = "bucle_string_arc_capacity";
constexpr const char* kArcFromBytes     = "bucle_string_arc_from_bytes";
// The shared uniqueness door before an in-place write, BUCLE's own algorithm
// over the adapters, as bucle_string_arc_append is.
constexpr const char* kArcUnique        = "bucle_string_arc_unique";
// BUCLE/STR-APPEND-1: the in-place append over the same adapters (DG-6-9-A).
constexpr const char* kArcAppend        = "bucle_string_arc_append";
// PASCALLI/ARRAY-BOUNDS: an array index and a subrange value, checked.
constexpr const char* kArrayIndex       = "bucle_array_index";
constexpr const char* kRangeCheck       = "bucle_range_check";
} // namespace rt

// PASCALLI/ARRAY-BOUNDS: the value `source` lowered to, on its way into a slot
// of type `targetTy`. A subrange target passes it through the range check
// unless proven_inside_subrange holds: the source's own range lies inside the
// target's, or semantics knows a value inside it (one outside it has refused).
// A value with no source node (Read's) is always checked; any other target
// returns it unchanged.
static bool proven_inside_subrange(const LoweringContext& C,
                                   const ::bucle::sem::Type* targetTy,
                                   const ::bucle::ast::BaseASTNode* source) {
  if (!source) return false;
  const auto* sourceTy = resolved_type(C, source);
  if (sourceTy && sourceTy->kind == ::bucle::sem::TypeKind::Subrange &&
      sourceTy->subrangeLow >= targetTy->subrangeLow &&
      sourceTy->subrangeHigh <= targetTy->subrangeHigh)
    return true;
  std::int64_t known = 0;
  return C.S &&
         ::bucle::sem::helpers::evaluateIntegerConstant(source, *C.S, known) &&
         known >= targetTy->subrangeLow && known <= targetTy->subrangeHigh;
}

static ValueId checked_subrange_value(LoweringContext& C,
                                      const ::bucle::sem::Type* targetTy,
                                      const ::bucle::ast::BaseASTNode* source,
                                      ValueId value) {
  if (!targetTy || targetTy->kind != ::bucle::sem::TypeKind::Subrange ||
      value == kNoValue || proven_inside_subrange(C, targetTy, source))
    return value;
  auto* i64Ty = C.B.typeI64();
  Function* check = ensure_fn(C, rt::kRangeCheck, i64Ty, {i64Ty, i64Ty, i64Ty});
  return C.B.call(*check,
      {value, C.B.const_i64(targetTy->subrangeLow),
       C.B.const_i64(targetTy->subrangeHigh)}, i64Ty);
}

static StringView make_string_view(
    LoweringContext& C, ValueId value, const ::bucle::sem::Type* type) {
  StringView view;
  if (!::bucle::sem::helpers::isStringLike(type) || value == kNoValue) return view;
  const bool fixed = type->kind == ::bucle::sem::TypeKind::FixedString;
  Type* ptrTy = C.B.typePtr(C.B.typeI8());
  Function* data = ensure_fn(C, fixed ? rt::kFixedData : rt::kArcData,
                             ptrTy, {ptrTy});
  Function* length = ensure_fn(C, fixed ? rt::kFixedLength : rt::kArcLength,
                               C.B.typeI64(), {ptrTy});
  view.data = C.B.call(*data, {value}, ptrTy);
  view.length = C.B.call(*length, {value}, C.B.typeI64());
  return view;
}

// A one-character view, for a `char` operand of an operation whose vocabulary is
// `(data, length)` — concatenation, and `str(c)`. The byte lands in a two-byte
// stack buffer with its terminator, so the view is a genuine C string and the
// existing helpers need no char-shaped overload. Nothing here is ARC-owned: the
// buffer is the frame's, and only the value the helper's caller builds from it
// is a fresh +1.
static StringView make_char_view(LoweringContext& C, ValueId value) {
  if (value == kNoValue) return StringView{};
  Type* byteTy = C.B.typeInt(8);
  ValueId buf = C.B.alloca_ty(C.B.typeArray(byteTy, 2));
  C.B.store_ty(byteTy, buf, C.B.trunc_int(value, 8));
  C.B.store_ty(byteTy, C.B.gep(byteTy, buf, C.B.const_i64(1)),
               C.B.trunc_int(C.B.const_i64(0), 8));
  StringView view;
  view.data = buf;
  view.length = C.B.const_i64(1);
  return view;
}

static MutableStringRef make_mutable_string_ref(
    LoweringContext& C, ValueId value, const ::bucle::sem::Type* type) {
  MutableStringRef ref;
  if (!::bucle::sem::helpers::isStringLike(type) || value == kNoValue) return ref;
  const bool fixed = type->kind == ::bucle::sem::TypeKind::FixedString;
  Type* ptrTy = C.B.typePtr(C.B.typeI8());
  Function* data = ensure_fn(C, fixed ? rt::kFixedData : rt::kArcData,
                             ptrTy, {ptrTy});
  Function* lengthAddress = ensure_fn(
      C, fixed ? rt::kFixedLengthAddress : rt::kArcLengthAddress, ptrTy, {ptrTy});
  ref.data = C.B.call(*data, {value}, ptrTy);
  ref.lengthAddress = C.B.call(*lengthAddress, {value}, ptrTy);
  if (fixed) {
    // A fixed string does not store its capacity: it is a property of the
    // declared type, which the compiler already knows.
    ref.capacity = C.B.const_i64(static_cast<long long>(type->fixedStringCapacity));
  } else {
    Function* capacity = ensure_fn(C, rt::kArcCapacity, C.B.typeI64(), {ptrTy});
    ref.capacity = C.B.call(*capacity, {value}, C.B.typeI64());
  }
  return ref;
}

// The lvalue address of a string mutator's target, so a handle the mutator had
// to replace - materialized empty storage, or a unique copy - can be published
// back where the target lives. Semantics admits only a mutable symbol here.
static ValueId string_target_address(LoweringContext& C,
                                     const ::bucle::ast::BaseASTNode* target) {
  auto it = C.addr.find(target);
  if (it != C.addr.end() && it->second != kNoValue) return it->second;
  const auto* sym = resolved_symbol(C, target);
  if (!sym) return kNoValue;
  ensure_slot(C, sym);
  return slot_for(C, sym);
}

// A string mutator's target passed by reference - spelled at the call site, as
// BUCHAR's `insert(text, ref target, index)` is (BUCHAR/1-81) - evaluates to the
// referent's address rather than to the string. This resolves it to what an
// lvalue target yields: the referent's type, its value - the handle loaded
// through the address, or for a fixed string the address itself, which is its
// value - and the address as the place a replaced handle is published back to.
// Any other target is returned unchanged with no address, so the caller asks
// string_target_address as before.
struct StringMutatorTarget {
  ValueId value = kNoValue;
  const ::bucle::sem::Type* type = nullptr;
  ValueId address = kNoValue;
};

static StringMutatorTarget resolve_string_mutator_target(
    LoweringContext& C, ValueId value, const ::bucle::sem::Type* type) {
  StringMutatorTarget target{value, type, kNoValue};
  if (!type || type->kind != ::bucle::sem::TypeKind::Reference
      || type->params.empty() || value == kNoValue)
    return target;
  const ::bucle::sem::Type* referent = type->params[0];
  if (!::bucle::sem::helpers::isStringLike(referent)) return target;
  target.type = referent;
  target.address = value;
  if (referent->kind == ::bucle::sem::TypeKind::String)
    target.value = C.B.load_ty(C.B.typePtr(C.B.typeI8()), value);
  return target;
}

// BUCHAR/1-57 (DG-1-57-A): assignment shares an ARC string's payload by
// retaining it, so `insert` and `delete` may write it in place only when no
// other binding holds it. bucle_string_arc_unique consumes `value` and returns
// the handle to store in its place - `value` itself when it is unique, a copy
// otherwise - so the store needs no retain or release.
static ValueId make_arc_string_unique(LoweringContext& C, ValueId value) {
  Type* ptrTy = C.B.typePtr(C.B.typeI8());
  Function* unique = ensure_fn(C, rt::kArcUnique, ptrTy, {ptrTy});
  return C.B.call(*unique, {value}, ptrTy);
}

static Global* ensure_external_global(LoweringContext& C, const std::string& name, Type* ty) {
  for (auto& g : C.M.globals) if (g.name == name) return &g;
  return &C.B.createExternalGlobal(name, ty);
}

static bool is_ref_param(const ::bucle::sem::Symbol* calleeSym, std::size_t argIdx) {
  if (!calleeSym || !calleeSym->declaredType) return false;
  const auto& modes = calleeSym->declaredType->paramModes;
  if (argIdx >= modes.size()) return false;
  return modes[argIdx] == ::bucle::sem::ParamMode::Reference ||
         modes[argIdx] == ::bucle::sem::ParamMode::Out;
}

// Semantic type of the callee's parameter at position argIdx. Function callee
// types store the return type at params[0], so real parameters start at
// params[1]; Procedure callee types start at params[0].
static const ::bucle::sem::Type* callee_param_type(
    const ::bucle::sem::Symbol* calleeSym, std::size_t argIdx) {
  if (!calleeSym || !calleeSym->declaredType) return nullptr;
  const auto& ty = *calleeSym->declaredType;
  const std::size_t idx = (ty.kind == ::bucle::sem::TypeKind::Function)
                          ? argIdx + 1 : argIdx;
  return idx < ty.params.size() ? ty.params[idx] : nullptr;
}

static bool is_address_passed_inline_aggregate(
    const ::bucle::sem::Type* type) {
  return type && (type->kind == ::bucle::sem::TypeKind::Record
                  || type->kind == ::bucle::sem::TypeKind::Tuple
                  || type->kind == ::bucle::sem::TypeKind::TaggedUnion);
}

// Rebuild a callable type with record/tuple parameters passed by address.
// The switch is a language-selected ABI policy: callers that leave it disabled
// retain the ordinary by-value function type produced by bir_type().
static Type* callable_type(LoweringContext& C,
                           const ::bucle::sem::Type* type,
                           bool addressInlineAggregateArgs) {
  if (!addressInlineAggregateArgs || !type
      || type->kind != ::bucle::sem::TypeKind::Function)
    return bir_type(C, type);

  const std::size_t paramBase = 1;
  const ::bucle::sem::Type* returnSemTy =
      !type->params.empty() ? type->params[0] : nullptr;
  const bool destinationReturn = returnSemTy
      && (returnSemTy->kind == ::bucle::sem::TypeKind::FixedString
          || returnSemTy->kind == ::bucle::sem::TypeKind::StaticArray
          || returnSemTy->kind == ::bucle::sem::TypeKind::TaggedUnion);
  Type* semanticReturnTy = bir_type(C, returnSemTy);
  Type* returnTy = destinationReturn ? C.B.typeVoid() : semanticReturnTy;

  std::vector<Type*> paramTypes;
  const std::size_t semanticParamCount =
      type->params.size() > paramBase ? type->params.size() - paramBase : 0;
  paramTypes.reserve(semanticParamCount + (destinationReturn ? 1 : 0));
  if (destinationReturn)
    paramTypes.push_back(C.B.typePtr(bir_type_inline(C, returnSemTy)));
  for (std::size_t i = paramBase; i < type->params.size(); ++i) {
    const auto* paramSemTy = type->params[i];
    Type* paramTy = bir_type(C, paramSemTy);
    const std::size_t modeIdx = i - paramBase;
    if (paramSemTy
        && (paramSemTy->kind == ::bucle::sem::TypeKind::FixedString
            || is_address_passed_inline_aggregate(paramSemTy))) {
      paramTy = C.B.typePtr(paramTy);
    } else if (modeIdx < type->paramModes.size()) {
      const auto mode = type->paramModes[modeIdx];
      if (mode == ::bucle::sem::ParamMode::Reference
          || mode == ::bucle::sem::ParamMode::Out)
        paramTy = C.B.typePtr(paramTy);
    }
    paramTypes.push_back(paramTy);
  }
  return C.B.typePtr(C.B.typeFnV(returnTy, paramTypes));
}

// True when the parameter at argIdx expects a function or procedure pointer.
// Sem convention: Procedure params → params[argIdx]; Function params → params[argIdx+1]
// (params[0] is the return type for Function).
static bool is_fnptr_param(const ::bucle::sem::Symbol* calleeSym, std::size_t argIdx) {
  if (!calleeSym || !calleeSym->declaredType) return false;
  const auto& ty = *calleeSym->declaredType;
  const std::size_t idx = (ty.kind == ::bucle::sem::TypeKind::Function)
                          ? argIdx + 1 : argIdx;
  if (idx >= ty.params.size()) return false;
  const auto k = ty.params[idx]->kind;
  return k == ::bucle::sem::TypeKind::Function ||
         k == ::bucle::sem::TypeKind::Procedure;
}

// PASCALLI/LOWER-FIX-7 (DG-LOWER-FIX-7-A): a string's character passed to a
// var/out parameter. A char is an i64 and the character a byte, so there is no
// storage of the parameter's type to point at: the character is copied into
// `temp`, whose address is passed, and stored back into `target` once the call
// returns (write_back_char_args).
struct CharArgWriteBack {
  ValueId temp = kNoValue;
  StringIndexTarget target;
};

// Collect BIR argument values for a call, passing addresses for var/out params.
// When evalPerArg is true, evaluate each argument node individually via
// lowerExprCallback instead of relying on a prior bulk evaluation.
// Function/procedure-pointer parameter positions are NEVER evaluated through the
// callback — this prevents Change 1 in impl_load_symbol_value from emitting a
// spurious indirect call before the correct pointer is determined here.
// A string's character passed by reference is recorded in `writeBacks`, which
// the caller passes to write_back_char_args right after emitting the call.
static std::vector<ValueId> collect_call_args(
    LoweringContext& C,
    const ::bucle::ast::BaseASTNode* argsHead,
    const ::bucle::sem::Symbol* calleeSym,
    std::vector<CharArgWriteBack>& writeBacks,
    bool evalPerArg = false,
    bool addressInlineAggregateArgs = false) {
  std::vector<ValueId> callArgs;
  const auto argNodes = collect_sequence_items(argsHead);
  for (std::size_t i = 0; i < argNodes.size(); ++i) {
    const auto* arg = argNodes[i];
    if (is_ref_param(calleeSym, i)) {
      // Evaluate the arg subtree when driving per-argument: needed for complex
      // lvalues (array subscripts, field accesses) that populate C.addr.
      if (evalPerArg && C.lowerExprCallback) C.lowerExprCallback(arg);
      // PASCALLI/LOWER-FIX-7: a string's character, read when it was lowered,
      // goes through a temporary (see CharArgWriteBack).
      const auto byteIt = C.stringIndexTargets.find(arg);
      if (byteIt != C.stringIndexTargets.end()) {
        const auto vit = C.val.find(arg);
        if (vit == C.val.end() || vit->second == kNoValue || !C.currentFn) {
          set_lower_error(C, arg,
              "internal: no character was read for a string character passed "
              "to a 'var' parameter");
          return callArgs;
        }
        Type* charTy = C.B.typeI64();
        const ValueId temp = C.B.alloca_ty_hoisted(
            charTy, &C.currentFn->blocks.front(), C.allocaInsertIdx);
        C.B.store_ty(charTy, temp, vit->second);
        callArgs.push_back(temp);
        writeBacks.push_back(CharArgWriteBack{temp, byteIt->second});
        continue;
      }
      // Pass address: check addr map first (e.g., array element), then symbol slot.
      ValueId addrV = kNoValue;
      auto ait = C.addr.find(arg);
      if (ait != C.addr.end()) {
        addrV = ait->second;
      } else {
        const auto* argSym = resolved_symbol(C, arg);
        if (argSym) addrV = slot_for(C, argSym);
      }
      if (addrV != kNoValue) callArgs.push_back(addrV);
    } else if (is_fnptr_param(calleeSym, i)) {
      // Parameter expects a function/procedure pointer. The callback is never
      // called for this position — for evalPerArg callers this prevents Change 1
      // in impl_load_symbol_value from emitting a spurious indirect call; for
      // pre-evaluated callers the correct pointer is still determined here.
      // All four argument shapes are handled directly from the symbol:
      const auto* argSym = resolved_symbol(C, arg);
      ValueId fnPtrV = kNoValue;
      // BUCLE/CALLBIND-1: a named subprogram argument whose BIR function was
      // never declared used to push no argument at all, so the call was emitted
      // one argument short of its signature rather than reported.
      if (argSym &&
          (argSym->kind == ::bucle::sem::SymbolKind::Function ||
           argSym->kind == ::bucle::sem::SymbolKind::Procedure) &&
          !C.symToFn.count(argSym)) {
        set_lower_error(C, arg,
            "internal: no BIR function was declared for subprogram '"
            + argSym->name + "' before it was passed as an argument");
        return callArgs;
      }
      // PASCALLI/SEM-FIX-7: a parameterless function or function variable that
      // semantics typed as its call's result passes what the call returns.
      const auto* argTy = resolved_type(C, arg);
      const bool argCalled =
          argSym && argSym->declaredType &&
          argSym->declaredType->kind == ::bucle::sem::TypeKind::Function &&
          argTy && argTy != argSym->declaredType;
      if (argCalled) {
        if (evalPerArg && C.lowerExprCallback) C.lowerExprCallback(arg);
        auto vit = C.val.find(arg);
        if (vit != C.val.end()) fnPtrV = vit->second;
      } else if (argSym && argSym->kind == ::bucle::sem::SymbolKind::Function) {
        // Named function sym: emit fn_addr using the expected parameter type.
        auto fnIt = C.symToFn.find(argSym);
        if (fnIt != C.symToFn.end()) {
          const auto& ty = *calleeSym->declaredType;
          const std::size_t idx = (ty.kind == ::bucle::sem::TypeKind::Function)
                                  ? i + 1 : i;
          Type* fnPtrTy = idx < ty.params.size()
                          ? bir_type(C, ty.params[idx]) : nullptr;
          if (fnPtrTy) fnPtrV = C.B.fn_addr(fnIt->second->name, fnPtrTy);
        }
      } else if (argSym && argSym->kind == ::bucle::sem::SymbolKind::Procedure) {
        // Named procedure sym: emit fn_addr.
        auto fnIt = C.symToFn.find(argSym);
        if (fnIt != C.symToFn.end()) {
          Type* fnPtrTy = bir_type(C, argSym->declaredType);
          fnPtrV = C.B.fn_addr(fnIt->second->name, fnPtrTy);
        }
      } else if (argSym &&
                 (argSym->kind == ::bucle::sem::SymbolKind::Variable ||
                  argSym->kind == ::bucle::sem::SymbolKind::Parameter) &&
                 argSym->declaredType &&
                 (argSym->declaredType->kind == ::bucle::sem::TypeKind::Function ||
                  argSym->declaredType->kind == ::bucle::sem::TypeKind::Procedure)) {
        // Function or procedure variable: load the slot pointer directly.
        ensure_slot(C, argSym);
        ValueId slot = slot_for(C, argSym);
        if (slot != kNoValue) {
          Type* fnPtrTy = bir_type(C, argSym->declaredType);
          fnPtrV = C.B.load_ty(fnPtrTy, slot);
        }
      } else {
        // PASCALLI/LOWER-FIX-5: a field or an element of a routine type -
        // `holder.f`, `table[2]`, `outer.inner.f` - names no symbol. Its access
        // loads the routine pointer as its value, as `fv := holder.f` reads it,
        // so that value is the argument. Before, nothing was pushed and the call
        // was emitted one argument short of its signature.
        if (evalPerArg && C.lowerExprCallback) C.lowerExprCallback(arg);
        auto vit = C.val.find(arg);
        if (vit != C.val.end()) fnPtrV = vit->second;
      }
      if (fnPtrV == kNoValue) {
        set_lower_error(C, arg,
            "internal: no routine value was lowered for an argument passed to "
            "a routine parameter");
        return callArgs;
      }
      callArgs.push_back(fnPtrV);
    } else {
      if (evalPerArg && C.lowerExprCallback) C.lowerExprCallback(arg);
      // FS-7 / 5-12B (Model B): a non-fixed argument (literal/ARC) passed where the
      // parameter is a fixed string is coerced into a fixed temporary at the
      // callsite and its address borrowed. This is a *representation coercion*
      // (there is no caller lvalue to point at) and applies to every parameter
      // mode. A fixed→fixed argument passes the argument's own storage (a borrow
      // alias) for BOTH the default borrow and the `own` (Copy) mode: under
      // Model B the ownership copy for an `own` parameter is performed in the
      // callee prologue, not here, so one copy-in mechanism serves every type.
      // PASCALLI/SEM-FIX-1B: the caller half of param_passed_by_address for an
      // inline array. The `var` case never reaches here (is_ref_param claims it
      // above); this is the value case, which passes the caller's storage and
      // lets the callee prologue make the copy.
      {
        const auto* paramTy = callee_param_type(calleeSym, i);
        if (paramTy && paramTy->kind == ::bucle::sem::TypeKind::Array) {
          ValueId addrV = kNoValue;
          auto ait = C.addr.find(arg);
          if (ait != C.addr.end()) addrV = ait->second;
          if (addrV == kNoValue) {
            const auto* argSym = resolved_symbol(C, arg);
            if (argSym) { ensure_slot(C, argSym); addrV = slot_for(C, argSym); }
          }
          if (addrV != kNoValue) { callArgs.push_back(addrV); continue; }
        }
      }
      {
        const auto* paramTy = callee_param_type(calleeSym, i);
        const auto* argTy   = resolved_type(C, arg);
        if (paramTy && paramTy->kind == ::bucle::sem::TypeKind::FixedString &&
            (!argTy || argTy->kind != ::bucle::sem::TypeKind::FixedString)) {
          Type* aggTy = bir_type(C, paramTy);
          ValueId tmp = C.B.alloca_ty(aggTy);
          impl_initialize_fixed_string(C, tmp, paramTy, arg);
          callArgs.push_back(tmp);
          continue;
        }
      }
      const auto* paramTy = callee_param_type(calleeSym, i);
      if (addressInlineAggregateArgs
          && is_address_passed_inline_aggregate(paramTy)) {
        // BUCHAR/5-28 (DG-5-28-A): preserve an address-only aggregate producer.
        // A constructor already exposes its alloca through C.addr, and a named
        // aggregate already has a slot; pass either address directly. Only an
        // operand that genuinely exists as an SSA value (for example a function
        // result or tuple literal) is spilled into caller-owned storage first.
        // In particular, never load an address-only aggregate into SSA merely to
        // satisfy a call boundary (DG-FS6-A).
        ValueId address = kNoValue;
        auto ait = C.addr.find(arg);
        if (ait != C.addr.end()) address = ait->second;
        if (address == kNoValue) {
          const auto* argSym = resolved_symbol(C, arg);
          if (argSym) address = slot_for(C, argSym);
        }
        if (address == kNoValue) {
          auto vit = C.val.find(arg);
          if (vit != C.val.end() && vit->second != kNoValue && C.currentFn) {
            Type* aggregateTy = bir_type_inline(C, paramTy);
            address = C.B.alloca_ty_hoisted(
                aggregateTy, &C.currentFn->blocks.front(), C.allocaInsertIdx);
            C.B.store_ty(aggregateTy, address, vit->second);
          }
        }
        if (address != kNoValue) callArgs.push_back(address);
        continue;
      }
      auto vit = C.val.find(arg);
      if (vit != C.val.end()) {
        // BUCHAR/1-12 (DG-INIT-C): an integer argument filling a real parameter
        // is a widening the language accepts implicitly, so the conversion is
        // emitted here. A store gets this from the BIR-to-LLVM store coercion,
        // but a call argument is an SSA operand with no store to coerce, so
        // without this the call passed an i64 to a double parameter and failed
        // IR verification. Sem has already rejected the narrowing direction.
        const auto* paramTy = callee_param_type(calleeSym, i);
        const auto* argTy   = resolved_type(C, arg);
        if (paramTy && argTy &&
            paramTy->kind == ::bucle::sem::TypeKind::Real &&
            (argTy->kind == ::bucle::sem::TypeKind::Integer ||
             argTy->kind == ::bucle::sem::TypeKind::Longword ||
             argTy->kind == ::bucle::sem::TypeKind::Byte ||
             argTy->kind == ::bucle::sem::TypeKind::Shortint ||
             argTy->kind == ::bucle::sem::TypeKind::Word)) {
          callArgs.push_back(impl_int_to_f64(C, argTy, vit->second));
          continue;
        }
        // BUCHAR/1-3B: the same argument position, one domain further up the
        // lattice. A call argument is an SSA operand with no store behind it,
        // so nothing downstream would repair it.
        if (paramTy && argTy &&
            paramTy->kind == ::bucle::sem::TypeKind::Complex) {
          callArgs.push_back(
              impl_widen_to_complex(C, paramTy, argTy, vit->second));
          continue;
        }
        // BUCHAR/5-38: and into an arbitrary-precision parameter. The callee
        // borrows its argument, so the widened +1 stays a statement temporary
        // and the drain releases it after the call.
        if (paramTy && argTy &&
            paramTy->kind == ::bucle::sem::TypeKind::BigInt) {
          callArgs.push_back(
              impl_widen_to_bigint(C, paramTy, argTy, vit->second));
          continue;
        }
        // BUCHAR/1-96: and a `char` into a `string` parameter, for the same
        // reason: the callee borrows, and the drain releases the +1.
        if (paramTy && argTy &&
            paramTy->kind == ::bucle::sem::TypeKind::String &&
            argTy->kind == ::bucle::sem::TypeKind::Char) {
          callArgs.push_back(
              impl_widen_char_to_string(C, paramTy, argTy, vit->second));
          continue;
        }
        // PASCALLI/ARC-FIX-2: a record a call returns by value holds its leaves
        // at +1 and nothing names it. The callee copies a value parameter in,
        // so the caller drains the result with the statement, as a field read
        // off a called record result does in impl_lower_field_access. The
        // classifier is the one a record assignment moves by.
        if (argTy && C.currentFn && !C.addr.count(arg) &&
            !impl_source_is_borrowed_lvalue(C, arg) &&
            (argTy->kind == ::bucle::sem::TypeKind::Record ||
             argTy->kind == ::bucle::sem::TypeKind::Tuple) &&
            ::bucle::sem::helpers::transitivelyOwnsArc(argTy)) {
          Type* aggTy = bir_type(C, argTy);
          ValueId spill = C.B.alloca_ty_hoisted(
              aggTy, &C.currentFn->blocks.front(), C.allocaInsertIdx);
          C.B.store_ty(aggTy, spill, vit->second);
          C.noteArcAggregateTemp(spill, argTy);
        }
        // PASCALLI/ARRAY-BOUNDS: a value argument is an assignment to its
        // parameter, so a subrange parameter checks it here, at the caller.
        callArgs.push_back(
            checked_subrange_value(C, paramTy, arg, vit->second));
      }
    }
  }
  return callArgs;
}

static bool is_forward_or_external(const ::bucle::ast::BaseASTNode* impl) {
  if (!impl) return true;
  const ::bucle::ast::BaseASTNode* item = nullptr;
  if (!impl->getField("ITEM", item) || !item) return false;
  std::string text;
  if (!item->getFieldStr("text", text)) return false;
  return text == "forward" || text == "external";
}

// ─────────────────────────────────────────────────────────────────────────────
// Aggregate ARC field-walk (BUCHAR/DYNARRAYVALUEINIT follow-up B/B3b, Stage C).
// An inline aggregate (Record/Tuple/StaticArray) that transitively owns ARC
// references (a `string`/collection field/element) must retain those references
// when the aggregate value is copied and release them when its storage dies —
// otherwise the shared bytes leak or double-free. `emit_aggregate_arc_walk`
// visits every ARC-owning leaf at its static GEP offset and either retains
// (copy) or releases (destroy) it, recursing into nested inline aggregates. This
// is generic Tier-A machinery: destroy is a uniform ARC-pointer release for any
// leaf kind; the copy path currently retains `string` leaves only (deep-cloning
// a collection leaf needs a runtime name and is Stage A). `agg_arc_leaves_all_
// string` gates both sites to aggregates whose ARC leaves are all `string`, so
// collection-containing aggregates keep their current (pre-B3b) behaviour until
// Stage A wires the clone discipline.
// ─────────────────────────────────────────────────────────────────────────────

// Whether Stage C applies to an aggregate local slot of type `t`: it owns at
// least one ARC reference and every such leaf is a `string` (collection leaves
// need a deep-clone discipline, deferred). `arcLeavesAllString` is the shared
// sem::helpers predicate — the single source of truth also used by the sem
// element-support guard.
static bool aggregate_needs_stage_c_arc(const ::bucle::sem::Type* t) {
  return ::bucle::sem::helpers::transitivelyOwnsArc(t)
      && ::bucle::sem::helpers::arcLeavesAllString(t);
}

// The element-ARC discipline applied to each ARC leaf of an aggregate:
//   Copyin  — value copy-in: `string` leaf → retain (shared-immutable); collection
//             leaf → deep clone (`*slot = clone(*slot)`, clone name supplied).
//   Retain  — shallow retain/move-balance: every leaf pointer arc_retain'd (never
//             cloned); used by resize to move survivors.
//   Destroy — every leaf pointer arc_release'd.
enum class AggArcOp { Copyin, Retain, Destroy };

// Apply `op` to every ARC leaf of the aggregate at `addr`, recursing into nested
// inline aggregates. `dynarrayCloneFn`/`listCloneFn` name the deep-clone runtime
// helpers for a collection leaf on the Copyin path (Tier B — supplied by the
// language); they may be null for string-only call sites (impl_copy_aggregate /
// scope-exit), where a collection leaf is never reached (the caller gates on
// arcLeavesAllString).
static void emit_aggregate_arc_walk(LoweringContext& C,
                                    const ::bucle::sem::Type* semTy,
                                    ValueId addr, AggArcOp op,
                                    const char* dynarrayCloneFn = nullptr,
                                    const char* listCloneFn = nullptr,
                                    const char* setCloneFn = nullptr,
                                    const char* mapCloneFn = nullptr,
                                    const char* taggedUnionCopyinFn = nullptr,
                                    const char* taggedUnionRetainFn = nullptr,
                                    const char* taggedUnionDestroyFn = nullptr,
                                    const char* sparseArrayCloneFn = nullptr,
                                    const char* sparseMatrixCloneFn = nullptr) {
  using K = ::bucle::sem::TypeKind;
  if (!semTy || addr == kNoValue) return;
  auto* strPtrTy = C.B.typePtr(C.B.typeI8());
  auto cloneLeaf = [&](const char* cloneFn, ValueId fieldAddr) {
    // *slot = cloneFn(*slot) — deep-clone a collection leaf in place.
    ValueId cur = C.B.load_ty(strPtrTy, fieldAddr);
    Function* cf = ensure_fn(C, cloneFn, strPtrTy, {strPtrTy});
    C.B.store_ty(strPtrTy, fieldAddr, C.B.call(*cf, {cur}, strPtrTy));
  };
  auto handleLeaf = [&](const ::bucle::sem::Type* ft, ValueId fieldAddr) {
    if (!ft || fieldAddr == kNoValue) return;
    if (::bucle::sem::helpers::isArcOwning(ft)) {
      // String / DynArray / List: an ARC pointer stored inline in the slot.
      switch (op) {
        case AggArcOp::Destroy:
          C.B.arc_release(C.B.load_ty(strPtrTy, fieldAddr));
          break;
        case AggArcOp::Retain:
          (void)C.B.arc_retain(C.B.load_ty(strPtrTy, fieldAddr));
          break;
        case AggArcOp::Copyin:
          if (ft->kind == K::DynArray && dynarrayCloneFn) {
            cloneLeaf(dynarrayCloneFn, fieldAddr);      // deep clone (value copy)
          } else if (ft->kind == K::List && listCloneFn) {
            cloneLeaf(listCloneFn, fieldAddr);
          } else if (ft->kind == K::HashSet && setCloneFn) {
            cloneLeaf(setCloneFn, fieldAddr);           // S-5: set leaf deep clone
          } else if (ft->kind == K::HashMap && mapCloneFn) {
            cloneLeaf(mapCloneFn, fieldAddr);
          } else if (ft->kind == K::SparseArray && sparseArrayCloneFn) {
            // BUCHAR/1-78: a sparse leaf is a value too. Retaining it below
            // left a copied record sharing its sparse field with the original.
            cloneLeaf(sparseArrayCloneFn, fieldAddr);
          } else if (ft->kind == K::SparseMatrix && sparseMatrixCloneFn) {
            cloneLeaf(sparseMatrixCloneFn, fieldAddr);
          } else {
            // `string` (shared-immutable → retain), or a collection leaf at a
            // string-only call site (never reached — gated by the caller).
            (void)C.B.arc_retain(C.B.load_ty(strPtrTy, fieldAddr));
          }
          break;
      }
    } else if (::bucle::sem::helpers::transitivelyOwnsArc(ft)) {
      emit_aggregate_arc_walk(C, ft, fieldAddr, op, dynarrayCloneFn, listCloneFn,
                              setCloneFn, mapCloneFn, taggedUnionCopyinFn,
                              taggedUnionRetainFn, taggedUnionDestroyFn,
                              sparseArrayCloneFn, sparseMatrixCloneFn);
    }
  };
  switch (semTy->kind) {
    case K::Record: {
      Type* birTy = bir_type(C, semTy);
      for (std::size_t i = 0; i < semTy->fieldTypes.size(); ++i)
        handleLeaf(semTy->fieldTypes[i],
                   C.B.gep_struct(birTy, addr, static_cast<unsigned>(i)));
      break;
    }
    case K::Tuple: {
      Type* birTy = bir_type(C, semTy);
      for (std::size_t i = 0; i < semTy->params.size(); ++i)
        handleLeaf(semTy->params[i],
                   C.B.gep_struct(birTy, addr, static_cast<unsigned>(i)));
      break;
    }
    case K::StaticArray: {
      const auto* elemTy = semTy->params.empty() ? nullptr : semTy->params[0];
      if (!elemTy) break;
      Type* inlineTy = bir_type_inline(C, semTy);            // [n x elem]
      const long long n = semTy->arraySize > 0 ? semTy->arraySize : 0;
      for (long long i = 0; i < n; ++i)
        handleLeaf(elemTy, C.B.gep_array(inlineTy, addr, C.B.const_i64(i)));
      break;
    }
    case K::Array: {
      long long totalCount = 1;
      const ::bucle::sem::Type* elemTy = semTy;
      while (elemTy && elemTy->kind == K::Array) {
        totalCount *= elemTy->highBound - elemTy->lowBound + 1;
        elemTy = elemTy->elementType;
      }
      if (!elemTy) break;
      Type* birElemTy = bir_storage_type(C, elemTy);
      for (long long i = 0; i < totalCount; ++i)
        handleLeaf(elemTy, C.B.gep(birElemTy, addr, C.B.const_i64(i)));
      break;
    }
    case K::TaggedUnion: {
      const char* runtimeFn = op == AggArcOp::Destroy ? taggedUnionDestroyFn
          : op == AggArcOp::Retain ? taggedUnionRetainFn
                                   : taggedUnionCopyinFn;
      if (runtimeFn) {
        Function* fn = ensure_fn(C, runtimeFn, C.B.typeVoid(),
                                 {C.B.typePtr(C.B.typeI8())});
        (void)C.B.call(*fn, {addr}, C.B.typeVoid());
        break;
      }
      // A neutral tagged union stores its discriminator first and its payload
      // bytes second. Only an active direct ARC alternative needs work here;
      // BUCHAR's closed variant uses this for its string arm. The alternative
      // order in semTy->params is the tag order, so core learns no language tag
      // names or payload policy.
      Type* birTy = bir_type(C, semTy);
      ValueId tag = C.B.load_ty(
          C.B.typeI64(), C.B.gep_struct(birTy, addr, 0));
      const std::string doneLabel = C.freshLabel("tagged_union_arc_done_");
      bool emittedArm = false;
      for (std::size_t i = 0; i < semTy->params.size(); ++i) {
        const auto* alternative = semTy->params[i];
        if (!::bucle::sem::helpers::isArcOwning(alternative)) continue;
        emittedArm = true;
        const std::string actionLabel =
            C.freshLabel("tagged_union_arc_action_");
        const std::string nextLabel =
            C.freshLabel("tagged_union_arc_next_");
        ValueId active = C.B.icmp_i64(
            ::bucle::bir::ICmpPred::EQ, tag,
            C.B.const_i64(static_cast<long long>(i)));
        C.B.cond_br(active, actionLabel, nextLabel);
        (void)C.B.createBlock(*C.B.F, actionLabel);
        handleLeaf(alternative, C.B.gep_struct(birTy, addr, 1));
        C.B.br(doneLabel);
        (void)C.B.createBlock(*C.B.F, nextLabel);
      }
      if (emittedArm) {
        C.B.br(doneLabel);
        (void)C.B.createBlock(*C.B.F, doneLabel);
      }
      break;
    }
    default: break;
  }
}

// Sanitize a sem type name into a valid identifier suffix for a witness fn.
static std::string sanitize_witness_ident(const std::string& s) {
  std::string out;
  out.reserve(s.size());
  for (char c : s)
    out.push_back((std::isalnum(static_cast<unsigned char>(c)) || c == '_') ? c : '_');
  return out;
}

// BUCLE/RUNTIME-9: a witness symbol identifies the TYPE its body walks, so the
// suffix must be injective over types. `Type::name` is not: every tuple type is
// created as the bare name "tuple" (BUCHAR's compatibility check compares name
// then params, and `ensureTupleType` documents the choice), so
// `tuple[string, int]` and `tuple[array[string, 2], int]` mangled to the same
// `__arc_elem_witness_tuple`. Emission is emit-once BY NAME and lookup is by name,
// so the second type silently reused the first type's body — GEPs computed for a
// different layout, releasing whatever pointer sat at the first type's leaf
// offsets. A program with two ARC-owning tuple types leaked, over-released, or
// released a wild pointer depending on how the two layouts overlapped.
//
// The key is built structurally instead. A Record is nominal and already unique;
// every other structured kind is spelled from its kind tag and its element keys,
// so two types with the same key have the same layout and the same ARC leaves.
static std::string witness_type_key(const ::bucle::sem::Type* t) {
  using K = ::bucle::sem::TypeKind;
  if (!t) return "void";
  auto composite = [&t](const char* tag) {
    std::string s = tag;
    for (const ::bucle::sem::Type* p : t->params) {
      s += '_';
      s += witness_type_key(p);
    }
    return s;
  };
  switch (t->kind) {
    case K::Record:      return sanitize_witness_ident(t->name);
    case K::Tuple:       return composite("tuple");
    case K::StaticArray: {
      std::string s = "array_";
      s += t->params.empty() ? std::string{"void"} : witness_type_key(t->params[0]);
      s += '_';
      s += std::to_string(t->arraySize > 0 ? t->arraySize : 0);
      return s;
    }
    case K::List:        return composite("list");
    case K::DynArray:    return composite("dynarray");
    case K::HashSet:     return composite("hashset");
    case K::HashMap:     return composite("hashmap");
    case K::TaggedUnion: return composite("tagged_union");
    case K::Set:         return composite("set");
    case K::View:        return composite("view");
    default:             return sanitize_witness_ident(t->name);
  }
}

// DG-5-M (M-b): the per-type element-ARC witness is the single per-type ARC
// copy/destroy function for *every* aggregate site (elements, locals, record
// fields). Core copy/scope machinery dispatches through it by name convention;
// the language ensures its emission (with its Tier-B clone-fn names) at every
// ARC-owning aggregate declaration. `aggregate_witness_name` is the shared
// mangling (identical to impl_ensure_aggregate_elem_witness's).
static std::string aggregate_witness_name(const ::bucle::sem::Type* semTy) {
  return semTy ? "__arc_elem_witness_" + witness_type_key(semTy)
               : std::string{};
}

// The witness function if the module DEFINES it (has a body); nullptr otherwise
// (a declaration-only stub is treated as absent — calling it would not link).
static Function* aggregate_witness_if_defined(LoweringContext& C,
                                              const ::bucle::sem::Type* semTy) {
  if (!semTy) return nullptr;
  const std::string name = aggregate_witness_name(semTy);
  for (auto& f : C.B.M->funcs)
    if (f.name == name && !f.blocks.empty()) return &f;
  return nullptr;
}

// Dispatch the per-type witness op (0 copy-in / 1 retain / 2 destroy) on the
// aggregate at `addr`. The caller has confirmed the witness exists.
static void call_aggregate_witness(LoweringContext& C, Function* witness,
                                   long long op, ValueId addr) {
  (void)C.B.call(*witness, {C.B.const_i64(op), addr}, C.B.typeVoid());
}

// The three witness op codes (mirror AggArcOp / the emitted witness's branches).
enum : long long { kWitnessCopyin = 0, kWitnessRetain = 1, kWitnessDestroy = 2 };

// PASCALLI/SEM-FIX-1B: release what one ARC-owning global owns, once, at
// teardown. arc_release is null-safe and a BIR global is zero-initialised, so an
// aggregate whose leaves were never assigned walks nulls and no-ops — which is
// why the witness guard `release_scope_slots` needs for a local static array is
// not needed here: a global has no uninitialised state to misread.
static void emit_arc_global_release(LoweringContext& C, Global* g,
                                    const ::bucle::sem::Type* semTy) {
  if (!g || !semTy) return;
  if (is_arc_pointer_global(semTy)) {
    Type* birTy = bir_type_inline(C, semTy);
    ValueId ptr = C.B.global_addr(g->name, C.B.typePtr(birTy));
    C.B.arc_release(C.B.load_ty(birTy, ptr));
    return;
  }
  ValueId addr = C.B.global_addr(g->name,
                                 C.B.typePtr(inline_storage_type(C, semTy)));
  if (Function* w = aggregate_witness_if_defined(C, semTy))
    call_aggregate_witness(C, w, kWitnessDestroy, addr);
  else
    emit_aggregate_arc_walk(C, semTy, addr, AggArcOp::Destroy);
}

// PASCALLI/ARC-FIX-2: a value parameter of an aggregate holding ARC leaves
// arrives as a bitwise copy of the caller's, so its leaves are the caller's
// references. Copy them in on entry, as a by-value string parameter retains,
// and own the parameter, so a write releases only its own reference and scope
// exit releases what it holds. Before, `b.s := 'x'` released the caller's
// string and nothing released 'x'. A `const` record is a bitwise copy too, and
// retains for the reason a `const` string does (BUCLE/STR-APPEND-1): `r.s :=
// r.s + 'x'` during the call freed the string `b.s` still read. A `const`
// inline array never reaches here; its slot is the caller's own storage. The
// copy-in arms are release_scope_slots' own, so a parameter is owned exactly
// when its release will be emitted.
static void copyin_value_aggregate_param(LoweringContext& C,
                                         const ::bucle::sem::Symbol* sym,
                                         ValueId local) {
  const auto* semTy = sym->declaredType;
  if ((sym->paramMode != ::bucle::sem::ParamMode::Value &&
       sym->paramMode != ::bucle::sem::ParamMode::Const) ||
      ::bucle::sem::helpers::isArcOwning(semTy) ||
      !::bucle::sem::helpers::transitivelyOwnsArc(semTy))
    return;
  if (Function* w = aggregate_witness_if_defined(C, semTy))
    call_aggregate_witness(C, w, kWitnessCopyin, local);
  else if (semTy->kind != ::bucle::sem::TypeKind::StaticArray &&
           ::bucle::sem::helpers::arcLeavesAllString(semTy))
    emit_aggregate_arc_walk(C, semTy, local, AggArcOp::Copyin);
  else
    return;
  C.ownedValueParams.insert(sym);
}

// emit_scope_releases (the ARC scope-exit release walk) is now a public op in
// the enclosing named namespace, defined just below this anonymous block so it
// can still reach the witness helpers above. See its definition after
// `} // namespace`. It is declared in ops/lower_ops.hpp so language lowerers
// (BUCHAR's own def-fn/program/return lowering) can invoke the same walk.

static void lower_subroutine_body(
    LoweringContext& C,
    const ::bucle::ast::BaseASTNode* impl,
    Function& fn,
    const ::bucle::ast::BaseASTNode* paramsNode,
    const ::bucle::sem::Type* retType) {
  auto* savedBB      = C.B.BB;
  auto* savedF       = C.B.F;
  auto* savedFn      = C.currentFn;
  auto  savedLoops   = std::move(C.loopStack);
  auto  savedLabels  = std::move(C.labelBlocks);
  auto  savedResult  = C.resultSlot;
  const auto* savedRetTy = C.resultType;
  const unsigned savedCounter = C.blockCounter;
  // BUCHAR/1-101: the hoist index points into the CALLER's entry block. A slot
  // hoisted here with it inserted past the end of this frame's still-short entry
  // block; BUCHAR's own frames reset it the same way.
  const std::size_t savedAllocaIdx = C.allocaInsertIdx;
  // L1b-4: isolate this function's slots so scope-exit releases only touch locals.
  auto  savedSlots   = std::move(C.slots);
  auto  savedOwnedValueParams = std::move(C.ownedValueParams);
  C.slots.clear();
  C.ownedValueParams.clear();

  C.loopStack.clear();
  C.labelBlocks.clear();
  C.resultSlot  = kNoValue;
  C.resultType  = retType;
  C.blockCounter = 0;
  C.allocaInsertIdx = 0;

  BasicBlock& entry = C.B.createBlock(fn, "entry");
  C.B.positionAtEnd(&entry);
  C.currentFn = &fn;

  const bool fixedRet = returns_through_hidden_dest(retType);
  int paramIdx = fixedRet ? 1 : 0;
  const ::bucle::ast::BaseASTNode* paramsSeqHead = nullptr;
  if (paramsNode) paramsNode->getField("PARAMETERS", paramsSeqHead);
  for (const auto* item : collect_sequence_items(paramsSeqHead)) {
    const ::bucle::ast::BaseASTNode* identsHead = nullptr;
    item->getField("IDENTIFIERS", identsHead);
    for (const auto* ident : collect_sequence_items(identsHead)) {
      const auto* sym = resolved_symbol(C, ident);
      if (!sym) { ++paramIdx; continue; }
      const bool isByRef = (sym->paramMode == ::bucle::sem::ParamMode::Reference ||
                            sym->paramMode == ::bucle::sem::ParamMode::Out);
      const bool isFixed = sym->declaredType &&
          sym->declaredType->kind == ::bucle::sem::TypeKind::FixedString;
      // PASCALLI/SEM-FIX-1B: an inline array parameter arrives as an address in
      // every mode. `var` keeps the caller's storage; a value parameter copies
      // the whole buffer into a local of its own, which is what makes writing
      // through it invisible to the caller. Before this the parameter was bound
      // as one i64 and every element past the first was read out of bounds.
      const bool isInlineArray = !isFixed && sym->declaredType &&
          sym->declaredType->kind == ::bucle::sem::TypeKind::Array;
      if (isInlineArray) {
        Type* aggTy = inline_storage_type(C, sym->declaredType);
        ValueId argAddress = C.B.arg(paramIdx++, C.B.typePtr(aggTy));
        if (sym->paramMode == ::bucle::sem::ParamMode::Value ||
            sym->paramMode == ::bucle::sem::ParamMode::Copy) {
          ValueId local = C.B.alloca_ty(aggTy);
          C.B.memcpy(local, argAddress, C.B.size_of_ty(aggTy));
          C.slots[sym] = local;
          copyin_value_aggregate_param(C, sym, local);
        } else {
          C.slots[sym] = argAddress;
        }
      } else if (isFixed) {
        Type* fixedTy = bir_type(C, sym->declaredType);
        ValueId argAddress = C.B.arg(paramIdx++, C.B.typePtr(fixedTy));
        if (sym->paramMode == ::bucle::sem::ParamMode::Value ||
            sym->paramMode == ::bucle::sem::ParamMode::Copy) {
          ValueId local = C.B.alloca_ty(fixedTy);
          {
            Type* ptrTy = C.B.typePtr(C.B.typeI8());
            Function* copy = ensure_fn(C, rt::kFixedCopy, C.B.typeVoid(),
                {ptrTy, C.B.typeI64(), ptrTy});
            C.B.call(*copy,
                {local, C.B.const_i64(sym->declaredType->fixedStringCapacity),
                 argAddress}, C.B.typeVoid());
          }
          C.slots[sym] = local;
        } else {
          C.slots[sym] = argAddress;
        }
      } else if (isByRef) {
        // Reference param: the argument is a pointer to the caller's variable.
        // Store the pointer directly in slots; load_symbol_value and lower_assign
        // treat C.slots[sym] as an address, so dereference happens naturally.
        Type* elemTy = bir_type(C, sym->declaredType);
        Type* ptrTy  = C.B.typePtr(elemTy);
        C.slots[sym] = C.B.arg(paramIdx++, ptrTy);
      } else {
        // Value/const param: copy into a local slot.
        Type* paramTy = bir_type(C, sym->declaredType);
        ValueId argVal = C.B.arg(paramIdx++, paramTy);
        // A by-value string parameter owns an independent reference to its
        // shared immutable payload. Retaining on entry lets assignment replace
        // the local value without invalidating the caller's string; scope exit
        // releases this matching reference below.
        //
        // BUCLE/STR-APPEND-1: a `const` string parameter retains too. The
        // in-place append writes a payload only at a count of 1, so a borrow
        // that held no reference let a callee's append to the global it was
        // passed change the parameter (DG-1-58-A).
        if (sym->declaredType &&
            (sym->declaredType->kind == ::bucle::sem::TypeKind::String ||
             sym->declaredType->kind == ::bucle::sem::TypeKind::BigInt) &&
            (sym->paramMode == ::bucle::sem::ParamMode::Value ||
             sym->paramMode == ::bucle::sem::ParamMode::Const ||
             sym->paramMode == ::bucle::sem::ParamMode::Copy)) {
          argVal = C.B.arc_retain(argVal);
          if (sym->paramMode != ::bucle::sem::ParamMode::Copy)
            C.ownedValueParams.insert(sym);
        }
        ValueId slot   = C.B.alloca_ty(paramTy);
        C.slots[sym]   = slot;
        C.B.store_ty(paramTy, slot, argVal);
        copyin_value_aggregate_param(C, sym, slot);
      }
    }
  }

  if (fixedRet) {
    C.resultSlot = C.B.arg(0, C.B.typePtr(inline_storage_type(C, retType)));
    // BUCLE/ARC-FIX-2: the destination is a fresh caller alloca, so its ARC
    // leaves start null here exactly as a local's do in ensure_slot. `F := r`
    // releases the old leaves first, and `F[i] := s` the old element; both read
    // uninitialised stack, which aborted at -O 2 and over-released a stale
    // pointer at -O 0. A result the body never assigns is also moved out null.
    if (!::bucle::sem::helpers::isArcOwning(retType) &&
        ::bucle::sem::helpers::transitivelyOwnsArc(retType))
      C.B.memset(C.resultSlot, C.B.const_i64(0),
                 C.B.size_of_ty(inline_storage_type(C, retType)));
  } else if (retType && retType->kind != ::bucle::sem::TypeKind::Void) {
    Type* rty = bir_type(C, retType);
    C.resultSlot = C.B.alloca_ty(rty);
    // Null-init string result slots so copy-on-assign free(old) is null-safe.
    if (retType->kind == ::bucle::sem::TypeKind::String ||
        retType->kind == ::bucle::sem::TypeKind::BigInt)
      C.B.store_ty(rty, C.resultSlot, C.B.ptr_null(rty));
    // PASCALLI/FIELD-INDEX: a record result returned by value starts with null
    // ARC leaves for the same reason ARC-FIX-2 gave the hidden destination
    // above: `F := r` released whatever the stack held where its strings live.
    else if (!::bucle::sem::helpers::isArcOwning(retType) &&
             ::bucle::sem::helpers::transitivelyOwnsArc(retType))
      C.B.memset(C.resultSlot, C.B.const_i64(0),
                 C.B.size_of_ty(inline_storage_type(C, retType)));
  }

  for (const auto* stmt : collect_sequence_items(impl))
    if (C.lowerStmtCallback) C.lowerStmtCallback(stmt);

  if (!block_has_terminator(C.B.BB)) {
    emit_scope_releases(C);
    if (!fixedRet && C.resultSlot != kNoValue && retType &&
        retType->kind != ::bucle::sem::TypeKind::Void) {
      Type* rty = bir_type(C, retType);
      C.B.ret_val(rty, C.B.load_ty(rty, C.resultSlot));
    } else {
      C.B.ret_void();
    }
  }

  C.B.BB         = savedBB;
  C.B.F          = savedF;
  C.currentFn    = savedFn;
  C.loopStack    = std::move(savedLoops);
  C.labelBlocks  = std::move(savedLabels);
  C.resultSlot   = savedResult;
  C.resultType   = savedRetTy;
  C.blockCounter = savedCounter;
  C.allocaInsertIdx = savedAllocaIdx;
  C.slots        = std::move(savedSlots);
  C.ownedValueParams = std::move(savedOwnedValueParams);
}

} // namespace

static void store_string_index(LoweringContext& C,
                               const StringIndexTarget& target, ValueId value);

// PASCALLI/LOWER-FIX-7: after the call, each string character passed by
// reference is stored back, in argument order, as `s[i] := c` stores it - a
// shared payload copied first, a fixed string written where it lives. The index
// is the one evaluated before the call.
static void write_back_char_args(LoweringContext& C,
                                 const std::vector<CharArgWriteBack>& writeBacks) {
  for (const auto& wb : writeBacks)
    store_string_index(C, wb.target, C.B.load_ty(C.B.typeI64(), wb.temp));
}

// ============================================================
// impl_* function bodies
// ============================================================

// ---- The arithmetic contract (BUCLE/RUNTIME-7, 7-J) ----

// BUCLE/RUNTIME-7 (7-J), DG-RT-J: the runtime half of the zero-divisor split.
//
// Semantics owns the divisor it can prove (SG1), which is a literal zero or a
// constant folded to one; everything else is runtime state, and until this
// existed an integer division by a runtime zero was undefined behaviour that
// killed the process with no diagnostic at all. One line away the language does
// this properly - a dynarray index out of range says which index and which
// bound - and the split here is the one collection extents already use.
//
// A compare-and-branch around an ordinary sdiv/srem rather than a runtime
// symbol that divides: the guard then folds away completely wherever the
// optimizer can see the divisor is non-zero, which is every constant divisor
// the semantic check let through, and the division itself stays visible to the
// backend. Routing every integer division through a call would have cost the
// numerical code the instruction to buy a check it does not need.
//
// `op` is the operator the program wrote, so `mod` and `//` report as
// themselves. Emitting it as a literal here is what lets the runtime carry one
// body for five operators in three languages.
// BUCLE/RUNTIME-7 (7-J), DG-RT-J: the lowering half of the split's own test.
//
// Semantics rejects every divisor it can prove is zero, so a divisor it proved
// is something ELSE needs no runtime check at all - and skipping the guard
// there is what keeps `17 div 5` emitting exactly the instructions it always
// emitted, with no branch, no literal and no reporter linked into a program
// that cannot reach it. The optimizer would fold the branch away regardless,
// but not before the reporter had entered the program's runtime module.
//
// The proof is read the same way the semantic check reads it - the node's own
// folded value, or an immutable binding's through its declaration - so the two
// halves cover exactly complementary sets and neither guesses.
bool impl_divisor_is_proven_nonzero(LoweringContext& C,
                                    const ::bucle::ast::BaseASTNode* node) {
  if (!C.S || !node) return false;
  const ::bucle::sem::ConstValue* value = nullptr;
  auto direct = C.S->constValue.find(node);
  if (direct != C.S->constValue.end()) {
    value = &direct->second;
  } else {
    auto sym = C.S->resolvedSymbol.find(node);
    if (sym != C.S->resolvedSymbol.end() && sym->second
        && !sym->second->isMutable && sym->second->declNode) {
      auto decl = C.S->constValue.find(sym->second->declNode);
      if (decl != C.S->constValue.end()) value = &decl->second;
    }
  }
  return value && value->kind == ::bucle::sem::ConstValue::Kind::Int
      && value->intValue != 0;
}

// The caller establishes that `divisor` is an INTEGER value before calling;
// this emits `icmp eq i64` and would fail IR verification over anything else.
// Each caller knows it differently - core from the divisor's own semantic
// type, a kernel call site from the element width it already dispatched on -
// and neither can read it off the BIR value, whose arithmetic ops carry no
// domain at all.
void impl_emit_nonzero_divisor_guard(LoweringContext& C, const char* op,
                                     ValueId divisor) {
  if (!C.currentFn || divisor == kNoValue) return;
  auto* i8PtrTy = C.B.typePtr(C.B.typeI8());
  ValueId zero = C.B.icmp_i64(ICmpPred::EQ, divisor, C.B.const_i64(0));

  // createBlock moves the insertion point, so branch from the captured
  // predecessor rather than from whichever block was created last.
  auto* preBB = C.B.BB;
  auto& errBB = C.B.createBlock(*C.currentFn, C.freshLabel("divzero.err"));
  auto& okBB  = C.B.createBlock(*C.currentFn, C.freshLabel("divzero.ok"));
  C.B.positionAtEnd(preBB);
  C.B.cond_br(zero, errBB.name, okBB.name);
  C.B.positionAtEnd(&errBB);
  Function* reportFn = ensure_fn(C, "bucle_arith_divide_by_zero",
                                 C.B.typeVoid(), {i8PtrTy});
  (void)C.B.call_v(*reportFn, std::vector<ValueId>{C.B.const_cstr(op)},
                   C.B.typeVoid());
  C.B.br(okBB.name);  // the reporter exits(1); keep the CFG well-formed
  C.B.positionAtEnd(&okBB);
}

// BUCLE/RUNTIME-8 (DG-RT-L, option a): an allocation returned null and this
// call site has no channel to report it on, so it becomes a diagnostic rather
// than the access violation the next dereference would have been.
//
// Shaped after the divisor guard above and for its reason: the allocation stays
// an ordinary Op::New that the HEAPTRC and fault-injection passes still see
// spelled `malloc`, with a compare-and-branch beside it, rather than being
// routed through a runtime call that would hide it from both.
void impl_emit_nonnull_guard(LoweringContext& C, const char* site,
                             Type* ptrBirTy, ValueId ptr) {
  if (!C.currentFn || ptr == kNoValue || !ptrBirTy) return;
  auto* i8PtrTy = C.B.typePtr(C.B.typeI8());
  ValueId isNull =
      C.B.icmp_i64(ICmpPred::EQ, ptr, C.B.ptr_null(ptrBirTy));

  // createBlock moves the insertion point, so branch from the captured
  // predecessor rather than from whichever block was created last.
  auto* preBB = C.B.BB;
  auto& errBB = C.B.createBlock(*C.currentFn, C.freshLabel("oom.err"));
  auto& okBB  = C.B.createBlock(*C.currentFn, C.freshLabel("oom.ok"));
  C.B.positionAtEnd(preBB);
  C.B.cond_br(isNull, errBB.name, okBB.name);
  C.B.positionAtEnd(&errBB);
  Function* reportFn = ensure_fn(C, "bucle_rt_out_of_memory",
                                 C.B.typeVoid(), {i8PtrTy});
  (void)C.B.call_v(*reportFn, std::vector<ValueId>{C.B.const_cstr(site)},
                   C.B.typeVoid());
  C.B.br(okBB.name);  // the reporter exits(1); keep the CFG well-formed
  C.B.positionAtEnd(&okBB);
}

// ---- Narrow integer storage (BUCHAR/1-13) ----

// The kinds whose storage width is carried in `Type::intWidth` rather than
// fixed at 64 bits. The integer family is BUCHAR/1-13's original set; Char
// joined it in BUCHAR/1-38, because a character is one byte of a byte string
// and storing it as eight contradicts where it comes from.
//
// Nothing changes for a language that does not state a width: `intWidth`
// defaults to 64 and `ensureBuiltinType` consults the name-to-width table only
// for the integer family, so PASCALLI's `char` keeps the single 64-bit
// representation it has always had and every one of its goldens with it. The
// width is stated by the language that wants it, on its own type.
static bool impl_is_width_carrying_kind(::bucle::sem::TypeKind kind) {
  return ::bucle::sem::helpers::isIntegerFamilyKind(kind)
      || kind == ::bucle::sem::TypeKind::Char;
}

// True when a narrow value must ZERO-extend on the way into a 64-bit register.
// `isUnsignedIntKind` answers this for the integer family. A Char is not in
// that family and is not "unsigned" in any language's type system, but its
// stored byte is a value in 0..255: sign-extending 0xE9 would make a perfectly
// ordinary byte of a UTF-8 sequence compare as negative, and `ord(c)` answer
// -23. So the question this asks is about the representation, not the kind's
// signedness, and Char answers yes.
static bool impl_narrow_zero_extends(::bucle::sem::TypeKind kind) {
  return ::bucle::sem::helpers::isUnsignedIntKind(kind)
      || kind == ::bucle::sem::TypeKind::Char;
}

// See the contract in lower_ops.hpp. One variable component follows a fixed
// prefix, so the length is what makes the spelling injective rather than merely
// distinct: a reader cannot re-split `<len>.<text>` any other way.
std::string impl_source_link_name(const std::string& sourceName) {
  return "__bucle.src." + std::to_string(sourceName.size()) + "." + sourceName;
}

// See the contract in lower_ops.hpp. Op::GlobalAddr lowers to the LLVM global's
// constant address, so the resulting pointer is valid for the lifetime of the
// current function — caching it in C.slots mirrors the alloca case and keeps
// load/store/gep working unchanged on the "slot" abstraction.
bool impl_materialize_global_slot(LoweringContext& C,
                                  const ::bucle::sem::Symbol* sym,
                                  bool hoistToEntry) {
  if (!sym) return false;
  auto git = C.symToGlobal.find(sym);
  if (git == C.symToGlobal.end() || !git->second) return false;

  auto sit = C.slots.find(sym);
  if (sit != C.slots.end() && sit->second != kNoValue) return true;

  ::bucle::bir::Global* g = git->second;
  Type* ptrTy = C.B.typePtr(g->type);
  // BUCHAR/1-101: the cached address is reused by every later use in the frame,
  // so it must dominate all of them, and only the entry block does. Placed at
  // the insertion point, a first read inside a branch (an `if` arm, the right
  // operand of `and`) left a read after the merge naming a value its block
  // never saw - the backend's "missing SSA value". The entry block also covers
  // a caller priming the slot where the global is DECLARED, which may follow
  // uses already emitted in this frame.
  const bool haveFrame = C.currentFn && !C.currentFn->blocks.empty();
  if (haveFrame) {
    C.slots[sym] = C.B.global_addr_hoisted(
        g->name, ptrTy, &C.currentFn->blocks.front(), C.allocaInsertIdx);
    return true;
  }
  if (hoistToEntry) return false;
  C.slots[sym] = C.B.global_addr(g->name, ptrTy);
  return true;
}

bool impl_is_narrow_int(const ::bucle::sem::Type* semTy) {
  return semTy && impl_is_width_carrying_kind(semTy->kind)
      && semTy->intWidth < 64;
}

// BUCLE/VARIANT-1: see tagged_union_payload_words.
Type* impl_tagged_union_bir_type(LoweringContext& C,
                                 const ::bucle::sem::Type* ty) {
  const long long words = tagged_union_payload_words(ty);
  Type* result = C.B.typeStruct(
      "tagged_union_" + std::to_string(words * 8),
      {C.B.typeI64(), C.B.typeArray(C.B.typeI64(),
                                    static_cast<unsigned>(words))});
  result->copyKind = ::bucle::bir::CopyKind::Managed;
  return result;
}

Type* impl_narrow_int_bir_type(LoweringContext& C,
                               const ::bucle::sem::Type* semTy) {
  if (!impl_is_narrow_int(semTy)) return nullptr;
  return C.B.typeInt(semTy->intWidth);
}

long long impl_scalar_storage_bytes(const ::bucle::sem::Type* semTy) {
  using K = ::bucle::sem::TypeKind;
  if (!semTy) return 0;
  if (impl_is_narrow_int(semTy)) return semTy->intWidth / 8;
  switch (semTy->kind) {
    case K::Boolean: return 1;    // i1, one allocated byte
    case K::Real:    return 8;
    case K::Complex: return 16;
    case K::Integer: case K::Longword: case K::Byte:
    case K::Shortint: case K::Word:
    case K::Char:
      return 8;                   // every one of these takes bir_type's i64 arm
    // A scalar quantity lowers to f64 and a fixed-size one to a pointer, so
    // eight either way. `.bud` never asks — a quantity has no scalar node code
    // — but a BUCHAR sparse element accepts one, and answering 0 there would
    // describe it as having no storage at all.
    case K::PhysicalQuantity: return 8;
    default: return 0;
  }
}

ValueId impl_load_scalar(LoweringContext& C,
                         const ::bucle::sem::Type* semTy,
                         Type* valueBirTy,
                         ValueId address) {
  if (address == kNoValue) return kNoValue;
  Type* narrowTy = impl_narrow_int_bir_type(C, semTy);
  if (!narrowTy) return C.B.load_ty(valueBirTy, address);
  // Read the declared width, then widen so the value leaving here is 64-bit
  // like every other integer in flight. Signedness comes from the kind: an
  // unsigned narrow type zero-extends, a signed one sign-extends.
  return C.B.widen_int(C.B.load_ty(narrowTy, address),
                       impl_narrow_zero_extends(semTy->kind));
}

bool impl_is_unsigned_wide(const LoweringContext& C,
                           const ::bucle::sem::Type* semTy) {
  return C.unsignedIntegers && semTy
      && ::bucle::sem::helpers::isUnsignedIntKind(semTy->kind)
      && !impl_is_narrow_int(semTy);
}

ValueId impl_widen_to_bigint(LoweringContext& C,
                             const ::bucle::sem::Type* dstTy,
                             const ::bucle::sem::Type* srcTy,
                             ValueId value) {
  if (value == kNoValue || !dstTy || !srcTy) return value;
  if (dstTy->kind != ::bucle::sem::TypeKind::BigInt) return value;
  if (!::bucle::sem::helpers::isIntegerFamilyKind(srcTy->kind)) return value;
  // A narrow unsigned value is already zero-extended in flight, so only a
  // 64-bit unsigned one needs the unsigned entry point.
  const bool unsignedWide = impl_is_unsigned_wide(C, srcTy);
  const std::string& name = unsignedWide ? C.bigIntFromU64Fn : C.bigIntFromI64Fn;
  if (name.empty()) return value;
  Type* ptrTy = C.B.typePtr(C.B.typeI8());
  Function* fn = ensure_fn(C, name, ptrTy, {C.B.typeI64()});
  ValueId widened = C.B.call(*fn, {value}, ptrTy);
  C.noteArcTemp(widened);
  return widened;
}

// BUCHAR/1-96 (DG-1-96-C). See the header.
ValueId impl_widen_char_to_string(LoweringContext& C,
                                  const ::bucle::sem::Type* dstTy,
                                  const ::bucle::sem::Type* srcTy,
                                  ValueId value) {
  if (value == kNoValue || !dstTy || !srcTy) return value;
  if (dstTy->kind != ::bucle::sem::TypeKind::String
      || srcTy->kind != ::bucle::sem::TypeKind::Char)
    return value;
  const StringView charView = make_char_view(C, value);
  if (charView.data == kNoValue) return value;
  Type* ptrTy = C.B.typePtr(C.B.typeI8());
  Function* concatFn = ensure_fn(C, rt::kViewConcat, ptrTy,
      {ptrTy, C.B.typeI64(), ptrTy, C.B.typeI64()});
  ValueId widened = C.B.call_v(*concatFn,
      {charView.data, charView.length, C.B.const_cstr(""), C.B.const_i64(0)},
      ptrTy);
  C.noteArcTemp(widened);
  return widened;
}

ValueId impl_int_to_f64(LoweringContext& C,
                        const ::bucle::sem::Type* semTy,
                        ValueId value) {
  if (value == kNoValue) return value;
  return impl_is_unsigned_wide(C, semTy) ? C.B.uitofp(value)
                                         : C.B.sitofp(value);
}

ValueId impl_widen_to_complex(LoweringContext& C,
                              const ::bucle::sem::Type* dstTy,
                              const ::bucle::sem::Type* srcTy,
                              ValueId value) {
  if (value == kNoValue) return value;
  // BUCHAR/1-52: a Real destination is otherwise the store coercion's, which
  // converts signed; an unsigned 64-bit source is the one it gets wrong.
  if (dstTy && dstTy->kind == ::bucle::sem::TypeKind::Real
      && impl_is_unsigned_wide(C, srcTy))
    return C.B.uitofp(value);
  if (!dstTy || dstTy->kind != ::bucle::sem::TypeKind::Complex) return value;
  if (!srcTy || srcTy->kind == ::bucle::sem::TypeKind::Complex) return value;
  const auto srcDomain = ::bucle::sem::domainOf(srcTy);
  if (srcDomain != ::bucle::sem::NumericDomain::Integer &&
      srcDomain != ::bucle::sem::NumericDomain::Real)
    return value;
  if (srcDomain == ::bucle::sem::NumericDomain::Integer)
    value = impl_int_to_f64(C, srcTy, value);
  Type* f64Ty  = C.B.typeF64();
  Type* cplxTy = bir_type(C, dstTy);
  // BIR builds aggregates through memory: no `insertvalue`, so the pair is
  // assembled in a temporary and loaded back as one value.
  ValueId tmp = C.B.alloca_ty(cplxTy);
  C.B.store_ty(f64Ty, C.B.gep_struct(cplxTy, tmp, 0), value);
  C.B.store_ty(f64Ty, C.B.gep_struct(cplxTy, tmp, 1), C.B.const_f64(0.0));
  return C.B.load_ty(cplxTy, tmp);
}

void impl_store_scalar(LoweringContext& C,
                       const ::bucle::sem::Type* semTy,
                       Type* valueBirTy,
                       ValueId address,
                       ValueId value) {
  if (address == kNoValue || value == kNoValue) return;
  Type* narrowTy = impl_narrow_int_bir_type(C, semTy);
  if (!narrowTy) {
    C.B.store_ty(valueBirTy, address, value);
    return;
  }
  C.B.store_ty(narrowTy, address, C.B.trunc_int(value, semTy->intWidth));
}

// Emit arc_release for every ARC-owning local slot in C.slots at scope exit.
// Direct ARC-owning kinds (String/DynArray/List/HashSet — sem::helpers::
// isArcOwning; non-owning View excluded) load+release the pointer; aggregates
// that transitively own ARC (Record/Tuple/StaticArray with ARC leaves) destroy
// each leaf via the per-type witness (or emit_aggregate_arc_walk when no witness
// is defined). Releases are ordered alphabetically by symbol name so the BIR/IR
// is byte-identical between dynamic and hardcoded modes.
//
// Released symbols:
//   - Variables (ordinary locals), and
//   - `own` (ParamMode::Copy) parameters — the callee owns its independent copy
//     and must free it (5-12B Slice B). Borrow/ref/out parameters are NOT
//     released: they alias the caller's storage (the function result slot is
//     also excluded — its symbol has kind Function, not Variable).
// A module/unit-global-backed symbol (symToGlobal) is skipped — its ARC
// reference has module lifetime and is released once by `<unit>_final`; freeing
// it here would double-free an imported ARC global (5-11c String unit vars).
//
// `skipReturned` (optional): the symbol whose value is being returned by
// identity from the current `return <ident>` — ownership moves to the caller, so
// that one slot is NOT released here (releasing it would hand the caller a freed
// value). Every other transfer deep-clones/retains on read, so those slots stay
// balanced and are released normally.
// Core walk shared by both public entry points below. `onlyScope` filters to the
// slots whose declaring sem scope is exactly that scope (block-granular release,
// 5-22); nullptr releases every function slot (the original whole-function
// behaviour). All other selection/ordering/emission logic is identical.
static void release_scope_slots(LoweringContext& C,
                                const ::bucle::sem::Symbol* skipReturned,
                                const ::bucle::sem::Scope* onlyScope,
                                bool nullAfterRelease) {
  auto* strPtrTy = C.B.typePtr(C.B.typeI8());
  // (name, slot, aggregate-sem-type-or-null): a null semTy marks a direct
  // ARC-owning slot (load+release the pointer); a non-null semTy marks an
  // aggregate slot walked by the per-type witness / emit_aggregate_arc_walk.
  std::vector<std::tuple<std::string, ValueId, const ::bucle::sem::Type*>> toRelease;
  for (const auto& [sym, slot] : C.slots) {
    if (!sym) continue;
    if (onlyScope && sym->scope != onlyScope) continue;  // 5-22 block-granular filter
    const bool isVariable = sym->kind == ::bucle::sem::SymbolKind::Variable;
    const bool isOwnParam =
        sym->kind == ::bucle::sem::SymbolKind::Parameter &&
        (sym->paramMode == ::bucle::sem::ParamMode::Copy ||
         C.ownedValueParams.count(sym) != 0);
    if (!isVariable && !isOwnParam) continue;
    if (sym == skipReturned) continue;   // moved to the caller — do not free here
    if (C.symToGlobal.count(sym)) continue;
    if (C.borrowedLocals.count(sym)) continue;  // 5-22: aliases collection storage
    if (::bucle::sem::helpers::isArcOwning(sym->declaredType)) {
      toRelease.emplace_back(sym->name, slot, nullptr);
    } else if (::bucle::sem::helpers::transitivelyOwnsArc(sym->declaredType)) {
      // Record/Tuple/StaticArray owning ARC (DG-5-M / Stage E): destroy each ARC
      // leaf via the per-type witness (uniform release; the clone-aware copy-in
      // balance is ensured at the aggregate's declaration/copy sites). A top-level
      // static array is released only when its per-type witness is defined — the
      // language that emits the witness also zero-initialises the buffer (BUCHAR
      // E1), so an unassigned element is a null-safe release; a language that does
      // neither keeps the pre-existing behaviour (elements may be uninitialised).
      // Record/Tuple slots are always constructed, so their uniform-release
      // fallback is safe without a witness.
      if (sym->declaredType->kind != ::bucle::sem::TypeKind::StaticArray
          || aggregate_witness_if_defined(C, sym->declaredType))
        toRelease.emplace_back(sym->name, slot, sym->declaredType);
    }
  }
  // BUCLE/PARITY-1: `C.slots` is keyed by `const Symbol*`, so its iteration
  // order follows the addresses the host handed out and differs between runs of
  // the same compiler on the same source. Sorting is what makes the emitted
  // order reproducible — but the name alone is not a total order here, because
  // two symbols in one release set can share a name (sibling blocks each
  // declaring `r`, a program and an imported module each declaring `bv`).
  // `std::sort` is not stable, so equal names fell back on the address order and
  // the same source emitted different BIR from one run to the next. The slot id
  // breaks the tie: it is handed out in lowering order, which is derived from
  // the source, so it is stable across runs and across both pipelines.
  std::sort(toRelease.begin(), toRelease.end(),
            [](const auto& a, const auto& b) {
              if (std::get<0>(a) != std::get<0>(b))
                return std::get<0>(a) < std::get<0>(b);
              return std::get<1>(a) < std::get<1>(b);
            });
  for (const auto& [name, slot, aggTy] : toRelease) {
    if (!aggTy) {
      C.B.arc_release(C.B.load_ty(strPtrTy, slot));
      // 5-22: null the slot after a block-exit release so a later re-release of
      // the same slot (the still-standing whole-function release, or an enclosing
      // scope) reloads null and no-ops (bucle_arc_release guards null).
      if (nullAfterRelease)
        C.B.store_ty(strPtrTy, slot, C.B.ptr_null(strPtrTy));
    } else if (Function* w = aggregate_witness_if_defined(C, aggTy)) {
      call_aggregate_witness(C, w, kWitnessDestroy, slot);
      // 5-22: zero the aggregate storage so a re-destroy walks null ARC leaves
      // (each per-leaf arc_release no-ops). Use the un-decayed inline layout.
      if (nullAfterRelease)
        C.B.memset(slot, C.B.const_i64(0), C.B.size_of_ty(bir_type_inline(C, aggTy)));
    } else {
      emit_aggregate_arc_walk(C, aggTy, slot, AggArcOp::Destroy);   // uniform release
      if (nullAfterRelease)
        C.B.memset(slot, C.B.const_i64(0), C.B.size_of_ty(bir_type_inline(C, aggTy)));
    }
  }
}

// BUCHAR/1-11 R1: drain the innermost ARC-temporary frame and pop it.
//
// Released in reverse registration order, so a temporary built from an earlier
// one in the same frame is freed first. The frame is popped whether or not
// anything was emitted, so the stack stays balanced on every path.
// Emit one frame's releases, innermost value last-registered-first. Shared by
// the popping and the in-place entry points so the two describe the same
// boundary and cannot drift.
static void emit_arc_temp_frame_contents(
    LoweringContext& C,
    const std::vector<ValueId>& frame,
    const std::vector<std::pair<ValueId, const ::bucle::sem::Type*>>& aggFrame) {
  // With no current block there is nothing to emit into at all — a module-global
  // initializer is lowered outside any function, and Builder::emit would
  // dereference a null block. After a terminator nothing more may be emitted
  // either.
  if (!C.B.BB || block_has_terminator(C.B.BB)) return;

  // BUCHAR/5-26: the aggregate half goes first. An unbound record rvalue owns ARC
  // references through its fields but is an alloca, not an ARC pointer, so it is
  // destroyed through its per-type witness rather than released.
  for (std::size_t i = aggFrame.size(); i > 0; --i) {
    const auto& entry = aggFrame[i - 1];
    if (Function* w = aggregate_witness_if_defined(C, entry.second))
      call_aggregate_witness(C, w, kWitnessDestroy, entry.first);
    else if (::bucle::sem::helpers::arcLeavesAllString(entry.second))
      emit_aggregate_arc_walk(C, entry.second, entry.first, AggArcOp::Destroy);
  }
  for (std::size_t i = frame.size(); i > 0; --i) C.B.arc_release(frame[i - 1]);
}

void emit_arc_temp_frame_release(LoweringContext& C) {
  if (C.arcTempFrames.empty()) return;
  const std::vector<ValueId> frame = C.arcTempFrames.back();
  C.arcTempFrames.pop_back();

  // Popped in lockstep with the pointer frame whether or not either has entries,
  // so the two stacks stay balanced on every path.
  std::vector<std::pair<ValueId, const ::bucle::sem::Type*>> aggFrame;
  if (!C.arcAggregateTempFrames.empty()) {
    aggFrame = C.arcAggregateTempFrames.back();
    C.arcAggregateTempFrames.pop_back();
  }
  // A terminated block drops what it holds rather than emitting unreachable IR.
  // A statement that terminates itself must drain IN PLACE first
  // (emit_arc_temp_frame_drain_in_place); one that does not — a `break` or a
  // `continue`, whose temporaries belong to a preceding statement — has nothing
  // left here to release.
  emit_arc_temp_frame_contents(C, frame, aggFrame);
}

// BUCHAR/1-22: release the innermost frame's temporaries and CLEAR it, without
// popping either stack.
//
// A statement that emits its own terminator — `return <expr>` is the only one —
// must release the temporaries its own expression produced before that
// terminator exists, because emit_arc_temp_frame_release above can emit nothing
// once the block is closed. Popping here instead of clearing would leave the
// engine's own pop taking the ENCLOSING frame, so the push/pop lockstep the two
// stacks depend on requires that the frame stay in place, empty.
//
// The caller withdraws whatever it hands its own caller — through consumeArcTemp
// and consumeArcAggregateTemp, the same layer boundary every other consumer uses
// — so the returned value is excluded by not being in the frame any more, never
// by a special case here.
void emit_arc_temp_frame_drain_in_place(LoweringContext& C) {
  if (C.arcTempFrames.empty()) return;
  std::vector<std::pair<ValueId, const ::bucle::sem::Type*>> aggFrame;
  if (!C.arcAggregateTempFrames.empty())
    aggFrame = C.arcAggregateTempFrames.back();

  emit_arc_temp_frame_contents(C, C.arcTempFrames.back(), aggFrame);

  C.arcTempFrames.back().clear();
  if (!C.arcAggregateTempFrames.empty()) C.arcAggregateTempFrames.back().clear();
}

// BUCHAR/1-61: release what every frame on the stack still owns, innermost
// first, and leave every frame as it is.
//
// A `return` nested in a compound statement leaves that statement's frame too —
// `for e in mk(): return ...;` leaves the frame holding `mk()`'s list — and the
// engine's pop of it runs only after the block is closed. The frames are kept
// rather than cleared because they still own their values on every path that
// does not return: the statement's own pop releases them there.
void emit_arc_temp_frames_release_on_exit(LoweringContext& C) {
  const std::vector<std::pair<ValueId, const ::bucle::sem::Type*>> kNoAgg;
  for (std::size_t f = C.arcTempFrames.size(); f > 0; --f) {
    const auto& aggFrame = f <= C.arcAggregateTempFrames.size()
                               ? C.arcAggregateTempFrames[f - 1]
                               : kNoAgg;
    emit_arc_temp_frame_contents(C, C.arcTempFrames[f - 1], aggFrame);
  }
}

// Whole-function release (original behaviour): every ARC-owning local/own-param.
void emit_scope_releases(LoweringContext& C,
                         const ::bucle::sem::Symbol* skipReturned) {
  release_scope_slots(C, skipReturned, /*onlyScope=*/nullptr,
                      /*nullAfterRelease=*/false);
}

// Block-granular release (5-22): only the ARC-owning locals/own-params whose
// declaring sem scope is exactly `scope`. Emits nothing when that scope owns no
// ARC-owning slots, so a non-ARC block is a byte-identical no-op (DG-5-Q).
void emit_scope_releases_for(LoweringContext& C,
                             const ::bucle::sem::Scope* scope,
                             const ::bucle::sem::Symbol* skipReturned) {
  release_scope_slots(C, skipReturned, /*onlyScope=*/scope,
                      /*nullAfterRelease=*/true);
}

void impl_emit_const_cstr(LoweringContext& C,
                          const ::bucle::ast::BaseASTNode& node,
                          const std::string& fieldName,
                          const std::string& literalValue,
                          const std::string& stringFromLiteralFn,
                          bool arcOwned) {
  std::string text;
  if (!fieldName.empty())
    node.getFieldStr(fieldName, text);
  else
    text = literalValue;
  // BUCHAR/1-38: semantics may have retyped a one-character string literal as
  // the `char` the slot it fills declares. The node is still a string literal
  // — this op is still the one bound to it — but what it denotes is a byte, and
  // materialising a heap string here would hand the slot a pointer. Reading the
  // resolved type is what keeps the two answers from diverging: sem decides,
  // lowering obeys.
  if (const auto* ty = resolved_type(C, &node)) {
    if (ty->kind == ::bucle::sem::TypeKind::Char) {
      C.val[&node] = C.B.const_i64(
          text.empty() ? 0 : static_cast<unsigned char>(text[0]));
      return;
    }
  }
  if (stringFromLiteralFn.empty()) {
    C.val[&node] = C.B.const_cstr(text);
    return;
  }
  auto* strPtrTy = C.B.typePtr(C.B.typeI8());
  Function* fn = ensure_fn(C, stringFromLiteralFn, strPtrTy,
                            {strPtrTy, C.B.typeI64()});
  ValueId cstrV = C.B.const_cstr(text);
  ValueId lenV  = C.B.const_i64(static_cast<long long>(text.size()));
  C.val[&node]  = C.B.call(*fn, {cstrV, lenV}, strPtrTy);
  // 1-11/R1: Tier B — whether the literal helper returns an OWNED +1 is a
  // property of the language's runtime, not of this op, so the language declares
  // it in its lowering JSON. A language that does not set it keeps byte-identical
  // output.
  if (arcOwned) C.noteArcTemp(C.val[&node]);
}

void impl_emit_const_i1(LoweringContext& C,
                        const ::bucle::ast::BaseASTNode& node,
                        const std::string& fieldName,
                        bool literalValue) {
  bool val = literalValue;
  if (!fieldName.empty()) {
    std::string text;
    node.getFieldStr(fieldName, text);
    val = (text == "true" || text == "1");
  }
  C.val[&node] = C.B.const_i1(val);
}

// A character literal's byte. The payload arrives as the lexer left it —
// undelimited and undecoded — and `escapePolicy` says how to read it:
//
//   "none"    the payload is exactly one byte, and anything else is 0.
//   "protect" a leading backslash protects the next byte, so a two-byte
//             payload `\X` denotes X. This is the rule for a language whose
//             STRING literals are not escape-decoded either: the backslash
//             exists only so the closing delimiter can be written, and giving
//             character literals a richer rule than strings would give one
//             language two escape languages.
//
// Semantics owns the diagnostic for a payload this cannot read (SG1); by the
// time lowering runs, an unreadable payload has already been refused, so the
// zero below is unreachable rather than a silent answer.
void impl_emit_const_char(LoweringContext& C,
                          const ::bucle::ast::BaseASTNode& node,
                          const std::string& fieldName,
                          const std::string& escapePolicy) {
  std::string text;
  if (!fieldName.empty()) node.getFieldStr(fieldName, text);
  long long byte = 0;
  if (text.size() == 1) {
    byte = static_cast<unsigned char>(text[0]);
  } else if (escapePolicy == "protect" && text.size() == 2 && text[0] == '\\') {
    byte = static_cast<unsigned char>(text[1]);
  }
  C.val[&node] = C.B.const_i64(byte);
}

void impl_emit_number_const(LoweringContext& C,
                            const ::bucle::ast::BaseASTNode& node,
                            const std::string& valueField) {
  double d = 0.0;
  node.getField(valueField, d);
  const auto* ty = resolved_type(C, &node);
  if (ty && ty->kind == ::bucle::sem::TypeKind::Real) {
    C.val[&node] = C.B.const_f64(d);
    return;
  }
  // An integer is read from the lexeme, never from the double: the double is
  // exact only to 2^53. This also covers a real-spelled literal semantics gave
  // an integer type, such as 1.5e3 initialising an integer; semantics has
  // already refused every lexeme that is fractional or out of range there.
  std::string text;
  node.getFieldStr("text", text);
  const auto lexeme = ::bucle::sem::helpers::readNumberLexeme(text);
  // BUCHAR/5-38: a literal semantics typed as the arbitrary-precision integer
  // - one past int64, or a whole number in a slot of that type - is built at
  // run time from its exact digits through the language's entry points, as a
  // fresh +1 statement temporary. Every such lexeme semantics admitted is
  // Exact or OutOfRange with digits.
  if (ty && ty->kind == ::bucle::sem::TypeKind::BigInt) {
    Type* ptrTy = C.B.typePtr(C.B.typeI8());
    ValueId big = kNoValue;
    if (lexeme.status == ::bucle::sem::helpers::NumberLexeme::Status::Exact
        && !C.bigIntFromI64Fn.empty()) {
      Function* fn = ensure_fn(C, C.bigIntFromI64Fn, ptrTy, {C.B.typeI64()});
      big = C.B.call(*fn, {C.B.const_i64(lexeme.value)}, ptrTy);
    } else if (!lexeme.digits.empty() && !C.bigIntFromDecimalFn.empty()) {
      Function* fn = ensure_fn(C, C.bigIntFromDecimalFn, ptrTy,
                               {ptrTy, C.B.typeI64()});
      big = C.B.call(*fn,
          {C.B.const_cstr(lexeme.digits),
           C.B.const_i64(static_cast<long long>(lexeme.digits.size()))},
          ptrTy);
    }
    if (big == kNoValue) {
      set_lower_error(C, &node,
          "internal: no arbitrary-precision constant for literal " + text);
      return;
    }
    C.noteArcTemp(big);
    C.val[&node] = big;
    return;
  }
  if (lexeme.status == ::bucle::sem::helpers::NumberLexeme::Status::Exact)
    C.val[&node] = C.B.const_i64(lexeme.value);
  else
    C.val[&node] = C.B.const_i64(static_cast<long long>(d));
}

// BUCHAR/1-21 (Tier B): a call returning an ARC-owning type hands the caller
// exactly one owning reference, and when the result is not bound to a symbol
// the scope-exit release walk cannot reach it — it iterates C.slots, and no
// slot names it. Register it as a statement temporary here; the sites that DO
// take ownership (a declaration through copyin_arc_decl_value, an assignment
// through impl_dynarray_value_from_init) already withdraw it with
// consumeArcTemp, and the string-assignment arm retains, so the drain nets a
// move rather than a double free.
//
// The one-owning-reference contract is the callee's, not this op's: a language
// whose `return` hands back a borrowed reference would be freeing storage it
// does not own. That is why this is a Tier-B parameter rather than a rule, and
// why a language that omits it keeps byte-identical output.
//
// A FixedString or StaticArray result is deliberately excluded by type: those
// return through a caller-provided destination and the value here is that
// alloca's address, not an ARC pointer. They register through
// note_owned_sret_result instead.
//
// BUCLE/ARC-FIX-1: shared by every site that emits a user call. The
// zero-argument call impl_load_symbol_value makes for a function name or a
// function variable in value position registered nothing, so `t := S` and
// `writeln(S)` leaked the result of every call while `S(1)` was balanced.
static void note_owned_call_result(LoweringContext& C,
                                   const ::bucle::ast::BaseASTNode& node,
                                   const ::bucle::sem::Type* retTy,
                                   bool arcOwnedResults) {
  if (!arcOwnedResults || !::bucle::sem::helpers::isArcOwning(retTy)) return;
  auto it = C.val.find(&node);
  if (it != C.val.end()) C.noteArcTemp(it->second);
}

// BUCHAR/1-22: the aggregate half of the same registration, for the
// hidden-destination (sret) result the pointer registration cannot hold.
//
// `dest` is an alloca, not an ARC pointer, so arc_release is the wrong
// operation and the pointer registry cannot carry it — but the callee's return
// copied one owning reference per ARC leaf INTO it, and no symbol names it, so
// the scope-exit walk cannot reach it either. Left unregistered, an
// `array[string, 3]` result leaked one reference per element whether or not the
// result was ever bound.
//
// Consumers are already prepared: impl_copy_aggregate withdraws an unborrowed
// aggregate source with consumeArcAggregateTemp, and a declaration that copies
// in instead is balanced by the statement drain. Behind the same Tier-B bool as
// the pointer registration, so a language that does not declare the contract
// keeps byte-identical output.
static void note_owned_sret_result(LoweringContext& C,
                                   const ::bucle::sem::Type* retTy,
                                   ValueId dest,
                                   bool arcOwnedResults) {
  if (!arcOwnedResults || dest == kNoValue) return;
  if (!::bucle::sem::helpers::transitivelyOwnsArc(retTy)) return;
  C.noteArcAggregateTemp(dest, retTy);
}

void impl_load_symbol_value(LoweringContext& C,
                            const ::bucle::ast::BaseASTNode& node,
                            const std::string& roleField,
                            const std::string& addrRole,
                            const std::vector<std::pair<::bucle::sem::BuiltinKind,
                                                        std::string>>& inputFns,
                            const std::string& stringFromLiteralFn,
                            bool arcOwnedResults) {
  if (!inputFns.empty() && C.S) {
    auto callIt = C.S->resolvedCall.find(&node);
    if (callIt != C.S->resolvedCall.end()) {
      for (const auto& [kind, fnName] : inputFns) {
        if (callIt->second.builtin == kind) {
          std::string role;
          node.getFieldStr(roleField, role);
          if (role != "func_callee" && role != "procedure_callee") {
            const auto* retSemTy = resolved_type(C, &node);
            Type* retBirTy = bir_type(C, retSemTy);
            Function* fn = ensure_fn(C, fnName, retBirTy, {});
            ValueId raw = C.B.call_v(*fn, {}, retBirTy);
            // PASCALLI/SEM-FIX-1B: a line-reading helper hands back a borrowed
            // pointer into its own static buffer, which is not an ARC object.
            // Published unchanged into a `string`-typed expression it was then
            // retained and released as one, reading and writing the sixteen
            // bytes before a private global and eventually calling free() on
            // it. The READ STATEMENT path has always converted here (strlen +
            // the RUNTIME-4 ARC adapter); the builtin-expression path did not,
            // so `s := inputln` produced an object whose payload pointer was
            // whatever preceded the buffer - it printed `(null)` and corrupted
            // the heap, and only the second half was invisible.
            //
            // The conversion is the same one, so the two spellings of "read a
            // line" now build the same object. The result is an owned +1, hence
            // the temp registration: the assignment that consumes it retains,
            // and the statement drain releases this reference.
            if (retSemTy && retSemTy->kind == ::bucle::sem::TypeKind::String) {
              Type* ptrTy = C.B.typePtr(C.B.typeI8());
              Function* strlenFn = ensure_fn(C, "strlen", C.B.typeI64(), {ptrTy});
              ValueId length = C.B.call(*strlenFn, {raw}, C.B.typeI64());
              Function* convert = ensure_fn(C, rt::kArcFromBytes, ptrTy,
                                            {ptrTy, C.B.typeI64()});
              raw = C.B.call(*convert, {raw, length}, ptrTy);
              C.noteArcTemp(raw);
            }
            C.val[&node] = raw;
          }
          return;
        }
      }
    }
  }

  const auto* sym = resolved_symbol(C, &node);
  if (!sym) return;

  if (sym->kind == ::bucle::sem::SymbolKind::Function) {
    auto fnIt = C.symToFn.find(sym);
    const bool isCurrentFn = (fnIt != C.symToFn.end() && fnIt->second == C.currentFn);
    // PASCALLI/VAR-FUNC-FIX-1: semantics types a function name as the function
    // itself where a routine parameter takes it, and as its call's result
    // everywhere else. The engine lowers every argument before the call op
    // runs, so the call op's own fn_addr came too late: `Apply(Half, 10)` had
    // already emitted a call of `Half` with no arguments, which BIR
    // verification refused, and a parameterless `Apply0(Seven)` ran `Seven`
    // once for nothing. Its own name inside its body is no different. A
    // subscript or field base keeps that type but is bound as a call.
    if (const auto* asValue = resolved_type(C, &node);
        asValue && asValue->kind == ::bucle::sem::TypeKind::Function &&
        asValue == sym->declaredType && !bound_call_callee(C, &node)) {
      std::string role;
      node.getFieldStr(roleField, role);
      if (role != addrRole && role != "func_callee" && role != "procedure_callee") {
        if (fnIt != C.symToFn.end())
          C.val[&node] = C.B.fn_addr(fnIt->second->name, bir_type(C, asValue));
        else
          set_lower_error(C, &node,
              "internal: no BIR function was declared for subprogram '"
              + sym->name + "' before its address was taken");
        return;
      }
    }
    if (isCurrentFn && C.resultSlot != kNoValue) {
      std::string role;
      node.getFieldStr(roleField, role);
      if (role == addrRole)
        C.addr[&node] = C.resultSlot;
      else if (returns_through_hidden_dest(C.resultType)) {
        // The result is an inline aggregate, so its value IS the address of its
        // storage. PASCALLI/SEM-FIX-1B publishes the address as well: a
        // subscript of the result variable reads `C.addr`, and loading a scalar
        // out of an array's base was both wrong and dead code.
        C.val[&node] = C.resultSlot;
        C.addr[&node] = C.resultSlot;
      } else {
        C.val[&node] = C.B.load_ty(bir_type(C, C.resultType), C.resultSlot);
        // PASCALLI/ARC-FIX-2: a record result is a place, as a record variable
        // is, so it publishes its address for a copy to read from.
        if (C.resultType &&
            (C.resultType->kind == ::bucle::sem::TypeKind::Record ||
             C.resultType->kind == ::bucle::sem::TypeKind::Tuple))
          C.addr[&node] = C.resultSlot;
      }
      // PASCALLI/ARC-FIX-2: the result variable keeps what it holds, so an
      // aggregate read out of it is borrowed. Before, `t := F` in F's body
      // moved the result's strings into `t`, and both released them.
      C.borrowedStorage.insert(&node);
    } else if (!isCurrentFn && fnIt != C.symToFn.end()) {
      std::string role;
      node.getFieldStr(roleField, role);
      if (role != "func_callee" && role != "procedure_callee") {
        // Function identifier used in value position: zero-arg call (Pascal idiom).
        // Proc-var assignment from a Function sym is handled in impl_lower_assign.
        const auto* fty = sym->declaredType;
        const auto* retSemTy =
            (fty && fty->kind == ::bucle::sem::TypeKind::Function &&
             !fty->params.empty()) ? fty->params.front() : nullptr;
        if (returns_through_hidden_dest(retSemTy)) {
          ValueId dest = C.B.alloca_ty(inline_storage_type(C, retSemTy));
          (void)C.B.call_v(*fnIt->second, {dest}, C.B.typeVoid());
          C.val[&node] = dest;
          C.addr[&node] = dest;
          note_owned_sret_result(C, retSemTy, dest, arcOwnedResults);
        } else {
          C.val[&node] = C.B.call_v(
              *fnIt->second, {}, retSemTy ? bir_type(C, retSemTy) : C.B.typeVoid());
          note_owned_call_result(C, node, retSemTy, arcOwnedResults);
        }
      }
    } else if (fnIt == C.symToFn.end()) {
      // BUCLE/CALLBIND-1: the zero-argument call idiom, whose function was never
      // declared. This produced no value and no diagnostic, so the expression
      // that consumed it read an uninitialised slot. A callee role is excluded
      // because the call op owns that site and reports there.
      std::string role;
      node.getFieldStr(roleField, role);
      if (role != "func_callee" && role != "procedure_callee")
        set_lower_error(C, &node,
            "internal: no BIR function was declared for subprogram '"
            + sym->name + "' before a use of it was lowered");
    }
    return;
  }

  if (sym->kind == ::bucle::sem::SymbolKind::Procedure) {
    std::string role;
    node.getFieldStr(roleField, role);
    if (role != "procedure_callee") {
      // Procedure identifier used as a proc-var value: take its address.
      auto fnIt = C.symToFn.find(sym);
      if (fnIt != C.symToFn.end()) {
        Type* fnPtrTy = bir_type(C, sym->declaredType);
        C.val[&node] = C.B.fn_addr(fnIt->second->name, fnPtrTy);
      } else {
        // BUCLE/CALLBIND-1: taking the address of a procedure lowering never
        // declared left the proc-var holding whatever its slot already held.
        set_lower_error(C, &node,
            "internal: no BIR function was declared for subprogram '"
            + sym->name + "' before its address was taken");
      }
    }
    return;
  }

  if (sym->kind == ::bucle::sem::SymbolKind::Constant) {
    if (C.S) {
      auto it = C.S->constValue.find(&node);
      // Fall back to the declaration node when the use-site has no entry.
      // This covers enum values, whose constValue is set on the decl node
      // by resolve_enum_type_spec but not propagated to every use site.
      if (it == C.S->constValue.end() && sym->declNode)
        it = C.S->constValue.find(sym->declNode);
      if (it != C.S->constValue.end()) {
        if (it->second.kind == ::bucle::sem::ConstValue::Kind::Int) {
          C.val[&node] = C.B.const_i64(it->second.intValue);
        } else if (it->second.kind == ::bucle::sem::ConstValue::Kind::Real) {
          C.val[&node] = C.B.const_f64(it->second.realValue);
        } else if (it->second.kind == ::bucle::sem::ConstValue::Kind::Bool) {
          C.val[&node] = C.B.const_i1(it->second.boolValue);
        } else if (it->second.kind == ::bucle::sem::ConstValue::Kind::String &&
                   !stringFromLiteralFn.empty()) {
          // A string constant read materialises identically to the string literal
          // it was bound to — construct a fresh language string from the stored
          // text via the Tier-B `stringFromLiteralFn` (same call shape as
          // impl_emit_const_cstr), so its ARC lifetime matches a literal.
          const std::string& text = it->second.stringValue;
          Type* strPtrTy = C.B.typePtr(C.B.typeI8());
          Function* fn = ensure_fn(C, stringFromLiteralFn, strPtrTy,
                                    {strPtrTy, C.B.typeI64()});
          ValueId cstrV = C.B.const_cstr(text);
          ValueId lenV  = C.B.const_i64(static_cast<long long>(text.size()));
          C.val[&node]  = C.B.call(*fn, {cstrV, lenV}, strPtrTy);
        }
        return;
      }
    }
    // BUCHAR/1-43 (Tier B). A PREDECLARED enumerator has no declaring node to
    // hang a folded constant on, so neither lookup above can reach it: a surface
    // that interns its own closed vocabulary - `io_status`, `net_status`,
    // `proc_status`, `TProcStatus` - declares its values as Constant symbols
    // with a null declNode, because there is no source line that declared them.
    // Without this arm the identifier lowers to no value at all, which is not a
    // diagnostic but a DROP: the comparison that consumed it reads an
    // uninitialised SSA name and IR verification reports a type mismatch
    // somewhere else entirely.
    //
    // The enum type already carries its value names in declaration order, so the
    // ordinal is recoverable from the type and the symbol's own name with no
    // second table to keep in sync. Deliberately general rather than keyed on
    // any vocabulary: any predeclared enumerator any language adds folds the
    // same way, and one that is genuinely unknown still falls through.
    //
    // BUCHAR has carried this arm since 1-18A in its own identifier loader,
    // which runs before this one; it is here so a language WITHOUT such an arm -
    // PASCALLI, and any later one - gets the same folding rather than a silent
    // drop at its first predeclared vocabulary.
    if (sym->declaredType
        && sym->declaredType->kind == ::bucle::sem::TypeKind::Enum) {
      const int ordinal =
          ::bucle::sem::helpers::getEnumOrdinal(sym->declaredType, sym->name);
      if (ordinal >= 0) C.val[&node] = C.B.const_i64(ordinal);
    }
    return;
  }

  // Change 1 — Variable/Parameter with Function declared type in value context:
  // call through (indirect call) rather than loading the raw pointer.
  // Proc-var-to-proc-var assignment (p := f) is intercepted in impl_lower_assign
  // before lowerExprCallback fires, so it never reaches this point.
  if ((sym->kind == ::bucle::sem::SymbolKind::Variable ||
       sym->kind == ::bucle::sem::SymbolKind::Parameter) &&
      sym->declaredType &&
      sym->declaredType->kind == ::bucle::sem::TypeKind::Function) {
    std::string role;
    node.getFieldStr(roleField, role);
    // PASCALLI/SEM-FIX-2: a subscript base semantics bound as a call is called,
    // and so is a field base (PASCALLI/FIELD-INDEX).
    if (role != addrRole && role != "func_callee" && role != "procedure_callee"
        && ((role != "array_base" && role != "record_base")
            || bound_call_callee(C, &node))) {
      ensure_slot(C, sym);
      ValueId slot = slot_for(C, sym);
      if (slot == kNoValue) return;
      Type* fnPtrTy = bir_type(C, sym->declaredType);
      ValueId fnPtr = C.B.load_ty(fnPtrTy, slot);
      Type* fnTy = (fnPtrTy && fnPtrTy->kind == TypeKind::Ptr
                    && !fnPtrTy->params.empty())
                   ? fnPtrTy->params[0] : nullptr;
      if (!fnTy || fnTy->kind != TypeKind::Function) return;
      // Only auto-call zero-parameter function variables (PASCALLI-style).
      // A function type with parameters (params.size() > 1; ret is at back per
      // typeFnV convention) must be called explicitly via a CallASTNode with
      // arguments — auto-calling it with an empty arg list generates invalid IR.
      const auto* retSemTy = !sym->declaredType->params.empty()
          ? sym->declaredType->params[0] : nullptr;
      const bool fixedRet = returns_through_hidden_dest(retSemTy);
      const std::size_t semanticParamCount =
          sym->declaredType->params.empty() ? 0
                                            : sym->declaredType->params.size() - 1;
      if (semanticParamCount != 0) return;
      // PASCALLI/VAR-FUNC-FIX-1: a parameterless function variable semantics
      // typed as itself is the value a routine parameter takes, not a call:
      // `Apply0(g)` called `g` once before passing it. A subscript or field
      // base keeps that type but is bound as a call, and is still called.
      if (resolved_type(C, &node) == sym->declaredType &&
          !bound_call_callee(C, &node)) {
        C.val[&node] = fnPtr;
        return;
      }
      if (fixedRet) {
        ValueId dest = C.B.alloca_ty(inline_storage_type(C, retSemTy));
        (void)C.B.call_indirect_v(fnTy, fnPtr, {dest});
        C.val[&node] = dest;
        C.addr[&node] = dest;
        note_owned_sret_result(C, retSemTy, dest, arcOwnedResults);
      } else {
        C.val[&node] = C.B.call_indirect_v(fnTy, fnPtr, {});
        note_owned_call_result(C, node, retSemTy, arcOwnedResults);
      }
      return;
    }
  }

  // StaticArray-typed variable: the alloca slot IS the pointer to element-zero.
  // Expose it directly rather than loading a pointer through it.
  if (sym->declaredType &&
      sym->declaredType->kind == ::bucle::sem::TypeKind::StaticArray) {
    std::string role;
    node.getFieldStr(roleField, role);
    ensure_slot(C, sym);
    ValueId slot = slot_for(C, sym);
    if (slot == kNoValue) return;
    if (role == addrRole)
      C.addr[&node] = slot;
    else
      C.val[&node] = slot;  // slot is already the base pointer to element-zero
    return;
  }

  // Set-typed variable: the alloca slot IS the word-array pointer; expose it directly.
  // Never load through the slot — the pointer itself is the set value.
  if (sym->declaredType &&
      sym->declaredType->kind == ::bucle::sem::TypeKind::Set) {
    std::string role;
    node.getFieldStr(roleField, role);
    ensure_slot(C, sym);
    ValueId slot = slot_for(C, sym);
    if (slot == kNoValue) return;
    if (role == addrRole)
      C.addr[&node] = slot;
    else
      C.val[&node] = slot;
    return;
  }

  if (sym->declaredType &&
      sym->declaredType->kind == ::bucle::sem::TypeKind::FixedString) {
    std::string role;
    node.getFieldStr(roleField, role);
    ensure_slot(C, sym);
    ValueId slot = slot_for(C, sym);
    if (slot == kNoValue) return;
    if (role == addrRole) C.addr[&node] = slot;
    else C.val[&node] = slot;
    return;
  }

  ensure_slot(C, sym);
  ValueId slot2 = slot_for(C, sym);
  if (slot2 == kNoValue) return;

  std::string role;
  node.getFieldStr(roleField, role);
  if (role == addrRole)
    C.addr[&node] = slot2;
  else if (role != "array_base" && role != "record_base")
    C.val[&node] = impl_load_scalar(C, sym->declaredType,
                                    bir_type(C, sym->declaredType), slot2);
}

// BUCHAR/1-60 (DG-1-60-D): a bitwise result reduced to its type's width. An
// integer in flight is 64-bit, extended from its declared width, and `and`,
// `or` and `xor` of two such values stay in range only when both share the
// result's signedness - `int8 -1 and uint8 255` is 255 in 64 bits and -1 in
// eight. A complement, a `nand` and a `shl` set bits the type does not have at
// all. One truncate and re-extend answers every case, and the optimizer drops
// it wherever the bits were already right.
//
// BUCHAR/1-68 (DG-1-68-A): the arithmetic result is reduced the same way. `+`,
// `-`, `*` and a quotient compute in 64 bits and leave the type's range as
// readily - `uint8 200 * 2` is 400 and `int8 -128 / -1` is 128 - so a value
// typed narrow is one its type can hold wherever it is read, not only once a
// store has truncated it. A result typed wider is left alone, which is every
// language that does not state a width.
static ValueId reduce_to_type_width(LoweringContext& C,
                                    const ::bucle::sem::Type* semTy,
                                    ValueId value) {
  if (value == kNoValue || !impl_is_narrow_int(semTy)) return value;
  return C.B.widen_int(C.B.trunc_int(value, semTy->intWidth),
                       impl_narrow_zero_extends(semTy->kind));
}

// A shift count the semantic pass proved: the node's own folded value, or an
// immutable binding's through its declaration, read as
// impl_divisor_is_proven_nonzero reads a divisor. A negative one never reaches
// here - semantics refused it.
static bool impl_shift_count_constant(LoweringContext& C,
                                      const ::bucle::ast::BaseASTNode* node,
                                      long long& count) {
  if (!C.S || !node) return false;
  const ::bucle::sem::ConstValue* value = nullptr;
  auto direct = C.S->constValue.find(node);
  if (direct != C.S->constValue.end()) {
    value = &direct->second;
  } else {
    auto sym = C.S->resolvedSymbol.find(node);
    if (sym != C.S->resolvedSymbol.end() && sym->second
        && !sym->second->isMutable && sym->second->declNode) {
      auto decl = C.S->constValue.find(sym->second->declNode);
      if (decl != C.S->constValue.end()) value = &decl->second;
    }
  }
  if (!value || value->kind != ::bucle::sem::ConstValue::Kind::Int) return false;
  count = value->intValue;
  return true;
}

// BUCHAR/1-60 (DG-1-60-C, DG-1-60-F): one shift, defined for every count.
//
// LLVM makes a shift by a count outside 0..63 poison, and every language that
// lowers through here has no undefined behaviour, so the count is decided
// before the instruction sees it. A negative count traps, the way a zero
// divisor does, because it has no arithmetic meaning; a count of 64 or more
// saturates, because that IS the arithmetic meaning - `x shl n` is x * 2^n
// wrapped, which is 0, and `x shr n` is floor(x / 2^n), which is 0 or -1. The
// rule is core's, in every language; only whether `shr` of a signed value is
// arithmetic is the language's (`logicalShiftRight`), and an unsigned value
// always shifts logically.
//
// A constant count in range emits the bare instruction, so `x shr 1` is one
// `ashr`. A variable count emits no branch for the saturation: the count is
// masked to 0..63 and the result masked by whether it was in range, which the
// optimizer turns into a conditional move. The only branch is the negative
// guard, and only for a count of a signed type.
static ValueId impl_emit_shift(LoweringContext& C, const std::string& oper,
                               ValueId value, ValueId count,
                               const ::bucle::sem::Type* valueTy,
                               const ::bucle::sem::Type* countTy,
                               const ::bucle::ast::BaseASTNode* countNode) {
  if (value == kNoValue || count == kNoValue) return kNoValue;
  const bool left = oper == "shl" || oper == "<<";
  const bool logical = !left
      && (C.logicalShiftRight
          || (valueTy && ::bucle::sem::helpers::isUnsignedIntKind(valueTy->kind)));
  const auto shiftBy = [&](ValueId n) {
    if (left) return C.B.shl_i64(value, n);
    return logical ? C.B.lshr_i64(value, n) : C.B.ashr_i64(value, n);
  };

  long long constant = 0;
  if (impl_shift_count_constant(C, countNode, constant) && constant >= 0) {
    if (constant < 64) return shiftBy(C.B.const_i64(constant));
    return (left || logical) ? C.B.const_i64(0)
                             : C.B.ashr_i64(value, C.B.const_i64(63));
  }

  const bool countSigned =
      !countTy || !::bucle::sem::helpers::isUnsignedIntKind(countTy->kind);
  if (countSigned && C.currentFn) {
    auto* i8PtrTy = C.B.typePtr(C.B.typeI8());
    ValueId negative = C.B.icmp_i64(ICmpPred::SLT, count, C.B.const_i64(0));
    // createBlock moves the insertion point, so branch from the captured
    // predecessor rather than from whichever block was created last.
    auto* preBB = C.B.BB;
    auto& errBB = C.B.createBlock(*C.currentFn, C.freshLabel("shift.err"));
    auto& okBB  = C.B.createBlock(*C.currentFn, C.freshLabel("shift.ok"));
    C.B.positionAtEnd(preBB);
    C.B.cond_br(negative, errBB.name, okBB.name);
    C.B.positionAtEnd(&errBB);
    Function* reportFn = ensure_fn(C, "bucle_arith_negative_shift",
                                   C.B.typeVoid(), {i8PtrTy});
    (void)C.B.call_v(*reportFn, std::vector<ValueId>{C.B.const_cstr(oper)},
                     C.B.typeVoid());
    C.B.br(okBB.name);  // the reporter exits(1); keep the CFG well-formed
    C.B.positionAtEnd(&okBB);
  }

  // All ones when the count is below 64 - read unsigned, so a uint64 count
  // past 2^63 saturates too - and zero otherwise.
  ValueId inRange = C.B.icmp_i64(ICmpPred::ULT, count, C.B.const_i64(64));
  ValueId keep = C.B.sub_i64(C.B.const_i64(0),
                             C.B.widen_int(inRange, /*isUnsigned=*/true));
  ValueId masked = C.B.and_i64(count, C.B.const_i64(63));
  if (left || logical) return C.B.and_i64(shiftBy(masked), keep);
  // Arithmetic: a count out of range shifts by 63, which is the sign fill.
  ValueId saturated = C.B.or_i64(masked,
      C.B.and_i64(C.B.const_i64(63), C.B.not_i64(keep)));
  return shiftBy(saturated);
}

// BUCHAR/1-67 (DG-1-67-A): an integer power, with the meaning the repeated
// product has - exact, and wrapped modulo 2^64 past it - rather than a binary64
// pow converted back, which was inexact past 2^53 and an `fptosi` poison value
// past 2^63. A negative exponent is the exact reciprocal truncated toward zero,
// and a zero base under one stops the program; both are the kernel's.
//
// An exponent the semantic pass proved non-negative is unrolled into square and
// multiply here, so `n ^ 2` is one `mul` and no call. Any other exponent calls
// the arith fragment: bucle_arith_upow for an unsigned 64-bit exponent, which
// cannot be negative and must not be read as if it were, and
// bucle_arith_ipow for everything else.
static ValueId impl_emit_int_power(LoweringContext& C, const std::string& oper,
                                   ValueId base, ValueId exponent,
                                   const ::bucle::sem::Type* exponentTy,
                                   const ::bucle::ast::BaseASTNode* exponentNode,
                                   const ::bucle::ast::BaseASTNode& node) {
  if (base == kNoValue || exponent == kNoValue) return kNoValue;
  const bool unsignedExponent = impl_is_unsigned_wide(C, exponentTy);

  // The proven exponent: the integer `powerExponent` records for this power
  // node (BUCHAR/3-16), else the exponent's own folded value, read as a shift
  // count is read. A negative constant
  // of an unsigned 64-bit exponent is a power past 2^63, not a negative one.
  long long constant = -1;
  bool proven = false;
  if (C.S) {
    auto pe = C.S->powerExponent.find(&node);
    if (pe != C.S->powerExponent.end() && pe->second.is_integer()) {
      constant = pe->second.num;
      proven = true;
    }
  }
  if (!proven) proven = impl_shift_count_constant(C, exponentNode, constant);
  if (proven && constant >= 0) {
    // Left to right over the exponent's bits: square, then multiply when the
    // bit is set. The leading bit needs neither, so 2 and 3 are one and two
    // multiplications.
    if (constant == 0) return C.B.const_i64(1);
    int top = 62;
    while (!((constant >> top) & 1)) --top;
    ValueId acc = base;
    for (int bit = top - 1; bit >= 0; --bit) {
      acc = C.B.mul_i64(acc, acc);
      if ((constant >> bit) & 1) acc = C.B.mul_i64(acc, base);
    }
    return acc;
  }

  if (unsignedExponent) {
    Function* upowFn = ensure_fn(C, "bucle_arith_upow", C.B.typeI64(),
                                 {C.B.typeI64(), C.B.typeI64()});
    return C.B.call_v(*upowFn, std::vector<ValueId>{base, exponent},
                      C.B.typeI64());
  }
  auto* i8PtrTy = C.B.typePtr(C.B.typeI8());
  Function* ipowFn = ensure_fn(C, "bucle_arith_ipow", C.B.typeI64(),
                               {C.B.typeI64(), C.B.typeI64(), i8PtrTy});
  return C.B.call_v(*ipowFn,
                    std::vector<ValueId>{base, exponent, C.B.const_cstr(oper)},
                    C.B.typeI64());
}

void impl_emit_unary_op(LoweringContext& C,
                        const ::bucle::ast::BaseASTNode& node,
                        const std::string& operField,
                        const std::string& operandField) {
  std::string oper;
  node.getFieldStr(operField, oper);
  oper = canon_op(oper);
  const auto* operandNode = child_field(node, operandField);
  ValueId v = operandNode ? C.val[operandNode] : kNoValue;
  const auto* ty = resolved_type(C, &node);

  if (oper == "+") { C.val[&node] = v; return; }
  if (oper == "-") {
    // -0.0 - x is IEEE negation for every x, zero included; LLVM makes it fneg.
    if (ty && ty->kind == ::bucle::sem::TypeKind::Real)
      C.val[&node] = C.B.sub_f64(C.B.const_f64(-0.0), v);
    else
      C.val[&node] = C.B.sub_i64(C.B.const_i64(0), v);
    return;
  }
  if (oper == "not") {
    if (ty && ty->kind == ::bucle::sem::TypeKind::Boolean)
      C.val[&node] = C.B.xor_i64(v, C.B.const_i1(true));
    else
      C.val[&node] = reduce_to_type_width(C, ty, C.B.not_i64(v));
    return;
  }
  C.val[&node] = v;
}

// BUCHAR/1-96 (DG-1-96-A). See the header.
const ::bucle::ast::BaseASTNode*
defer_logical_operand(LoweringContext& C, const ::bucle::ast::BaseASTNode& node) {
  if (C.shortCircuitNode.empty() || !C.currentFn) return nullptr;
  if (!node_type_is(node, C.shortCircuitNode)) return nullptr;
  std::string oper;
  node.getFieldStr(C.shortCircuitOperField, oper);
  oper = canon_op(oper);
  if (oper != "and" && oper != "or" && oper != "nand") return nullptr;
  const auto* ty = resolved_type(C, &node);
  if (!ty || ty->kind != ::bucle::sem::TypeKind::Boolean) return nullptr;
  const auto* rhs = child_field(node, C.shortCircuitRhsField);
  if (rhs) C.deferredLogicalOperands.insert(rhs);
  return rhs;
}

// The right operand's value, lowered here when the walk deferred it. The
// insertion point is the operand's own block, which runs only when the left
// operand leaves the answer open, so its temporaries are released in that block
// - the frame a control-flow test opens - and the operand neither runs nor
// releases anything on the other path. The value is an `i1`: nothing owned
// leaves the frame.
static ValueId lower_logical_rhs(LoweringContext& C,
                                 const ::bucle::ast::BaseASTNode* rhsNode,
                                 ValueId R) {
  if (rhsNode && C.deferredLogicalOperands.erase(rhsNode) > 0) {
    C.pushArcTempFrame();
    if (C.lowerExprCallback) C.lowerExprCallback(rhsNode);
    auto it = C.val.find(rhsNode);
    R = it != C.val.end() ? it->second : kNoValue;
    emit_arc_temp_frame_release(C);
  }
  return R != kNoValue ? R : C.B.const_i1(false);
}

void impl_emit_binary_op(LoweringContext& C,
                         const ::bucle::ast::BaseASTNode& node,
                         const std::string& operField,
                         const std::string& lhsField,
                         const std::string& rhsField,
                         const std::string& stringConcatFn,
                         const std::string& stringEqFn,
                         const std::string& intToStrFn,
                         const std::string& floatToStrFn,
                         bool preferStringViews,
                         bool arcOwnedStrings) {
  std::string oper;
  node.getFieldStr(operField, oper);
  oper = canon_op(oper);
  const auto* lhsNode = child_field(node, lhsField);
  const auto* rhsNode = child_field(node, rhsField);
  ValueId L = lhsNode ? C.val[lhsNode] : kNoValue;
  ValueId R = rhsNode ? C.val[rhsNode] : kNoValue;
  const auto* nTy = resolved_type(C, &node);
  const auto* lTy = resolved_type(C, lhsNode);
  // BUCHAR/1-3A. `fp` tags the BIR result type; it does NOT select the machine
  // instruction. `bir_to_llvm.cpp` chooses `fadd` over `add` from the LLVM
  // operand type, which is why a PhysicalQuantity result — excluded here, since
  // its kind is not Real — still lowers to floating-point arithmetic through its
  // f64 operands. Leave the predicate exactly as it is: widening it would change
  // BIR result tags across every quantity expression for no behavioural gain.
  const bool fp    = nTy && nTy->kind == ::bucle::sem::TypeKind::Real;
  // A complex operand must never arrive here: its value is a two-field struct,
  // for which the backend's `isFloatingPointTy()` test is false, so the generic
  // arithmetic below would emit integer instructions over an aggregate. The
  // owning language's Tier-C lowering expands complex algebra into component
  // operations and claims the node before delegating (BUCHAR/1-3C). This is a
  // layer-boundary precondition, unreachable while no language spells `complex`.
  const ::bucle::sem::NumericDomain resultDomain = ::bucle::sem::domainOf(nTy);
  if (resultDomain == ::bucle::sem::NumericDomain::Complex
      && !::bucle::sem::isGenericArithmeticDomain(resultDomain))
    return;
  // Set membership: x in S → bit test.
  // Bit positions use the element value directly as the absolute bit index
  // (baseLow = 0 convention), matching impl_lower_set_literal.
  if (oper == "in") {
    const auto* setTy = resolved_type(C, rhsNode);
    if (setTy && setTy->kind == ::bucle::sem::TypeKind::Set) {
      ValueId wordIdx = C.B.lshr_i64(L, C.B.const_i64(6));
      ValueId bitIdx  = C.B.and_i64(L, C.B.const_i64(63));
      ValueId wordPtr = C.B.gep(C.B.typeI64(), R, wordIdx);
      ValueId word    = C.B.load_ty(C.B.typeI64(), wordPtr);
      ValueId shifted = C.B.lshr_i64(word, bitIdx);
      ValueId bit     = C.B.and_i64(shifted, C.B.const_i64(1));
      C.val[&node]    = C.B.icmp_i64(ICmpPred::NE, bit, C.B.const_i64(0));
    } else {
      C.val[&node] = C.B.const_i1(false);
    }
    return;
  }
  // Set arithmetic: union (+), intersection (*), difference (-)
  if (nTy && nTy->kind == ::bucle::sem::TypeKind::Set) {
    const long long W  = ::bucle::sem::helpers::setWordCount(nTy);
    ValueId result     = C.B.alloca_array(C.B.typeI64(), C.B.const_i64(W));
    for (long long wi = 0; wi < W; ++wi) {
      ValueId lPtr  = C.B.gep(C.B.typeI64(), L, C.B.const_i64(wi));
      ValueId rPtr  = C.B.gep(C.B.typeI64(), R, C.B.const_i64(wi));
      ValueId lWord = C.B.load_ty(C.B.typeI64(), lPtr);
      ValueId rWord = C.B.load_ty(C.B.typeI64(), rPtr);
      ValueId res   = kNoValue;
      if      (oper == "+") res = C.B.or_i64(lWord, rWord);
      else if (oper == "*") res = C.B.and_i64(lWord, rWord);
      else if (oper == "-") res = C.B.and_i64(lWord, C.B.xor_i64(rWord, C.B.const_i64(-1)));
      if (res == kNoValue) res = C.B.const_i64(0);
      C.B.store_ty(C.B.typeI64(), C.B.gep(C.B.typeI64(), result, C.B.const_i64(wi)), res);
    }
    C.val[&node] = result;
    return;
  }
  // String concatenation: string + string → new ARC-managed string.
  // Check lTy first; fall back to nTy (result type) since apply_binary_operator_typing
  // sets it to String even when the identifier lTy is not yet propagated.
  const auto* rTy = resolved_type(C, rhsNode);
  // BUCHAR/1-52 (DG-1-52-B). An integer operation is unsigned when either
  // operand is an unsigned 64-bit integer: the other operand is then no wider,
  // so this is the conversion C makes, and it is the one the language's own
  // join states (`uint64 + int` is a `uint64`). A narrower unsigned operand is
  // zero-extended and exact under the signed instructions, which is why only
  // the wide one decides. Beside a Real operand the unsigned value is converted
  // here, before the backend's mixed-operand coercion would convert it signed.
  const bool unsignedOp =
      lTy && rTy
      && ::bucle::sem::helpers::isIntegerFamilyKind(lTy->kind)
      && ::bucle::sem::helpers::isIntegerFamilyKind(rTy->kind)
      && (impl_is_unsigned_wide(C, lTy) || impl_is_unsigned_wide(C, rTy));
  const bool lhsUnsignedToReal = L != kNoValue && impl_is_unsigned_wide(C, lTy)
      && rTy && rTy->kind == ::bucle::sem::TypeKind::Real;
  const bool rhsUnsignedToReal = R != kNoValue && impl_is_unsigned_wide(C, rTy)
      && lTy && lTy->kind == ::bucle::sem::TypeKind::Real;
  if (lhsUnsignedToReal) L = C.B.uitofp(L);
  if (rhsUnsignedToReal) R = C.B.uitofp(R);
  const bool lhsIsStr = ::bucle::sem::helpers::isStringLike(lTy);
  const bool rhsIsStr = ::bucle::sem::helpers::isStringLike(rTy);
  const bool resIsStr = ::bucle::sem::helpers::isStringLike(nTy);
  const std::string viewConcatFn = rt::kViewConcat;

  // BUCHAR/1-38: `string + char` and `char + string`. Placed before the mixed
  // string+numeric arm because a char IS an integer by `domainOf`, so that arm
  // would claim it and stringify the code point — "x65" where the program
  // wrote "x" + 'A'.
  {
    auto is_char = [](const ::bucle::sem::Type* t) {
      return t && t->kind == ::bucle::sem::TypeKind::Char;
    };
    const bool charIsRhs = lhsIsStr && is_char(rTy);
    const bool charIsLhs = rhsIsStr && is_char(lTy);
    // PASCALLI/STR-PLUS: `char + char` is a two-character string where the
    // language types it as one. Both are views of their own one-byte buffer.
    if (oper == "+" && !viewConcatFn.empty() && resIsStr
        && is_char(lTy) && is_char(rTy)) {
      const StringView lhsView = make_char_view(C, L);
      const StringView rhsView = make_char_view(C, R);
      if (lhsView.data != kNoValue && rhsView.data != kNoValue) {
        Type* ptrTy = C.B.typePtr(C.B.typeI8());
        Function* concatFn = ensure_fn(C, viewConcatFn, ptrTy,
            {ptrTy, C.B.typeI64(), ptrTy, C.B.typeI64()});
        C.val[&node] = C.B.call_v(*concatFn,
            {lhsView.data, lhsView.length, rhsView.data, rhsView.length}, ptrTy);
        if (arcOwnedStrings) C.noteArcTemp(C.val[&node]);
        return;
      }
    }
    if (oper == "+" && !viewConcatFn.empty() && resIsStr
        && (charIsRhs || charIsLhs)) {
      const StringView charView = make_char_view(C, charIsRhs ? R : L);
      const ::bucle::sem::Type* strTy = charIsRhs ? lTy : rTy;
      const ValueId strVal = charIsRhs ? L : R;
      const StringView strView = make_string_view(C, strVal, strTy);
      if (charView.data != kNoValue && strView.data != kNoValue) {
        Type* ptrTy = C.B.typePtr(C.B.typeI8());
        Function* concatFn = ensure_fn(C, viewConcatFn, ptrTy,
            {ptrTy, C.B.typeI64(), ptrTy, C.B.typeI64()});
        const StringView lhsView = charIsRhs ? strView : charView;
        const StringView rhsView = charIsRhs ? charView : strView;
        C.val[&node] = C.B.call_v(*concatFn,
            {lhsView.data, lhsView.length, rhsView.data, rhsView.length}, ptrTy);
        if (arcOwnedStrings) C.noteArcTemp(C.val[&node]);
        return;
      }
    }
  }

  // Mixed string + numeric concatenation (5-16): exactly one operand is
  // string-like and the other numeric, with a string result. Stringify the
  // numeric operand to an ARC string via the language-supplied Tier-B cast
  // helper (intToStrFn / floatToStrFn), then concatenate through the
  // representation-neutral view path so both ARC and fixed string operands work
  // uniformly. nTy is the ARC string result type, so make_string_view yields an
  // ARC view for the stringified numeric; the string operand keeps its own
  // representation. Placed before the string-string and fallback concat branches
  // so the numeric operand is never handed to the ARC-only concat helper.
  {
    auto is_numeric = [](const ::bucle::sem::Type* t) {
      return t && (t->kind == ::bucle::sem::TypeKind::Integer
                || t->kind == ::bucle::sem::TypeKind::Real);
    };
    const bool numIsRhs = lhsIsStr && is_numeric(rTy);
    const bool numIsLhs = rhsIsStr && is_numeric(lTy);
    if (oper == "+" && !viewConcatFn.empty() && resIsStr && (numIsRhs || numIsLhs)) {
      const ::bucle::sem::Type* numTy = numIsRhs ? rTy : lTy;
      const ValueId numVal = numIsRhs ? R : L;
      const bool isReal = numTy->kind == ::bucle::sem::TypeKind::Real;
      const std::string castFn = isReal ? floatToStrFn : intToStrFn;
      if (!castFn.empty() && numVal != kNoValue) {
        Type* ptrTy = C.B.typePtr(C.B.typeI8());
        Type* argTy = isReal ? C.B.typeF64() : C.B.typeI64();
        Function* cast = ensure_fn(C, castFn, ptrTy, {argTy});
        ValueId numStr = C.B.call(*cast, {numVal}, ptrTy);
        // BUCHAR/1-21: the stringified number is a fresh +1 that exists only to
        // be viewed by the concat below — no symbol ever names it, and nothing
        // else can free it. It is an intermediate of this op rather than its
        // result, which is why the result registration below does not cover it.
        if (arcOwnedStrings) C.noteArcTemp(numStr);
        const StringView numView = make_string_view(C, numStr, nTy);
        const ::bucle::sem::Type* strTy = numIsRhs ? lTy : rTy;
        const ValueId strVal = numIsRhs ? L : R;
        const StringView strView = make_string_view(C, strVal, strTy);
        if (numView.data != kNoValue && strView.data != kNoValue) {
          Function* concatFn = ensure_fn(C, viewConcatFn, ptrTy,
              {ptrTy, C.B.typeI64(), ptrTy, C.B.typeI64()});
          const StringView lhsView = numIsRhs ? strView : numView;
          const StringView rhsView = numIsRhs ? numView : strView;
          C.val[&node] = C.B.call_v(*concatFn,
              {lhsView.data, lhsView.length, rhsView.data, rhsView.length}, ptrTy);
          // 1-11/R1 (Tier B): as the string-string arm below. This arm was added
          // after R1 registered that one, and did not acquire the registration.
          if (arcOwnedStrings) C.noteArcTemp(C.val[&node]);
          return;
        }
      }
    }
  }

  const bool fixedStringOperand =
      (lTy && lTy->kind == ::bucle::sem::TypeKind::FixedString) ||
      (rTy && rTy->kind == ::bucle::sem::TypeKind::FixedString);
  if ((preferStringViews || fixedStringOperand) && !viewConcatFn.empty() &&
      lhsIsStr && rhsIsStr && oper == "+") {
    const StringView lhsView = make_string_view(C, L, lTy);
    const StringView rhsView = make_string_view(C, R, rTy);
    if (lhsView.data != kNoValue && rhsView.data != kNoValue) {
      Type* ptrTy = C.B.typePtr(C.B.typeI8());
      Function* concatFn = ensure_fn(C, viewConcatFn, ptrTy,
          {ptrTy, C.B.typeI64(), ptrTy, C.B.typeI64()});
      C.val[&node] = C.B.call_v(*concatFn,
          {lhsView.data, lhsView.length, rhsView.data, rhsView.length}, ptrTy);
      // 1-11/R1 (Tier B): a concat result is a fresh +1 no symbol names.
      if (arcOwnedStrings) C.noteArcTemp(C.val[&node]);
      return;
    }
  }
  if (!stringConcatFn.empty() && (lhsIsStr || resIsStr) && oper == "+") {
    auto* strPtrTy = C.B.typePtr(C.B.typeI8());
    Function* concatFn = ensure_fn(C, stringConcatFn, strPtrTy, {strPtrTy, strPtrTy});
    C.val[&node] = C.B.call_v(*concatFn, std::vector<ValueId>{L, R}, strPtrTy);
    if (arcOwnedStrings) C.noteArcTemp(C.val[&node]);   // 1-11/R1 (Tier B)
    return;
  }
  if (oper == "*")   { C.val[&node] = fp ? C.B.mul_f64(L,R)  : reduce_to_type_width(C, nTy, C.B.mul_i64(L,R));  return; }
  // BUCLE/RUNTIME-7 (7-J), DG-RT-J. `intDivisor` reads the DIVISOR's own type
  // rather than the surrounding `fp` flag, which tags the BIR result and is
  // deliberately false for a PhysicalQuantity: `meter / second` arrives on the
  // non-`fp` path and still lowers to `fdiv`, because bir_to_llvm picks the
  // instruction from the LLVM operand type. Guarding on `fp` emitted
  // `icmp eq double, i64` and failed IR verification for every quantity
  // division - which is the defect the comment beside `fp` above warns about,
  // arrived at from the other direction.
  const bool intDivisor =
      rTy && ::bucle::sem::helpers::isIntegerFamilyKind(rTy->kind)
      && !impl_divisor_is_proven_nonzero(C, rhsNode);
  if (oper == "/")   {
    // PASCALLI/SEM-FIX-6: a real quotient converts each integer operand by
    // its own type first. The instruction follows the operand type, so two
    // i64 operands became `sdiv`: `7 / 2` was 3, and failed IR verification
    // where nothing converted the result.
    if (fp) {
      if (!lhsUnsignedToReal && ::bucle::sem::domainOf(lTy)
          == ::bucle::sem::NumericDomain::Integer)
        L = impl_int_to_f64(C, lTy, L);
      if (!rhsUnsignedToReal && ::bucle::sem::domainOf(rTy)
          == ::bucle::sem::NumericDomain::Integer)
        R = impl_int_to_f64(C, rTy, R);
      C.val[&node] = C.B.fdiv_f64(L,R);
      return;
    }
    if (intDivisor) impl_emit_nonzero_divisor_guard(C, "/", R);
    C.val[&node] = reduce_to_type_width(C, nTy,
        unsignedOp ? C.B.udiv_i64(L,R) : C.B.sdiv_i64(L,R));
    return;
  }
  // BUCHAR/1-52: the unsigned forms for an unsignedOp (see above). The quotient
  // of two non-negative values needs no floor adjustment, so `//` is udiv too.
  // A remainder is smaller in magnitude than its divisor and needs no reduction;
  // a quotient does, for -128 divided by -1 at eight bits (DG-1-68-A).
  const auto intDiv = [&](ValueId a, ValueId b) {
    return reduce_to_type_width(C, nTy,
        unsignedOp ? C.B.udiv_i64(a, b) : C.B.sdiv_i64(a, b));
  };
  const auto intRem = [&](ValueId a, ValueId b) {
    return unsignedOp ? C.B.urem_i64(a, b) : C.B.srem_i64(a, b);
  };
  if (oper == "div") { if (intDivisor) impl_emit_nonzero_divisor_guard(C, "div", R); C.val[&node] = intDiv(L,R); return; }
  if (oper == "//")  { if (intDivisor) impl_emit_nonzero_divisor_guard(C, "//",  R); C.val[&node] = intDiv(L,R); return; } // integer floor div
  if (oper == "mod") { if (intDivisor) impl_emit_nonzero_divisor_guard(C, "mod", R); C.val[&node] = intRem(L,R); return; }
  if (oper == "%")   { if (intDivisor) impl_emit_nonzero_divisor_guard(C, "%",   R); C.val[&node] = intRem(L,R); return; }
  // BUCHAR/1-60: `nand` is `not (a and b)` - on `bool` the negated `and` below,
  // evaluated exactly as `and` is, and on integers the complement of the
  // bitwise `and`.
  // BUCHAR/1-96 (DG-1-96-A): where the language short-circuits, the walk left
  // the right operand out and it is lowered here, inside `and.rhs`; otherwise
  // both operands already have values and the branch only selects the result.
  if (oper == "and" || oper == "nand") {
    const bool negate = oper == "nand";
    const bool boolAnd = nTy && nTy->kind == ::bucle::sem::TypeKind::Boolean;
    if (boolAnd && C.currentFn) {
      ValueId lv = (L != kNoValue) ? L : C.B.const_i1(false);
      auto* preBB    = C.B.BB;
      ValueId slot   = C.B.alloca_ty(C.B.typeI1());
      C.B.store_ty(C.B.typeI1(), slot, C.B.const_i1(false));
      auto& rhs_bb   = C.B.createBlock(*C.currentFn, C.freshLabel("and.rhs"));
      auto& merge_bb = C.B.createBlock(*C.currentFn, C.freshLabel("and.merge"));
      C.B.positionAtEnd(preBB);
      C.B.cond_br(lv, rhs_bb.name, merge_bb.name);
      C.B.positionAtEnd(&rhs_bb);
      const ValueId rv = lower_logical_rhs(C, rhsNode, R);
      C.B.store_ty(C.B.typeI1(), slot, rv);
      C.B.br(merge_bb.name);
      C.B.positionAtEnd(&merge_bb);
      ValueId both = C.B.load_ty(C.B.typeI1(), slot);
      C.val[&node] = negate ? C.B.xor_i64(both, C.B.const_i1(true)) : both;
      return;
    }
    ValueId bits = C.B.and_i64(L,R);
    C.val[&node] = reduce_to_type_width(C, nTy, negate ? C.B.not_i64(bits) : bits);
    return;
  }
  if (oper == "shl" || oper == "<<" || oper == "shr" || oper == ">>") {
    C.val[&node] = reduce_to_type_width(C, nTy,
        impl_emit_shift(C, oper, L, R, lTy, rTy, rhsNode));
    return;
  }
  if (oper == "+")   { C.val[&node] = fp ? C.B.add_f64(L,R)  : reduce_to_type_width(C, nTy, C.B.add_i64(L,R));  return; }
  if (oper == "-")   { C.val[&node] = fp ? C.B.sub_f64(L,R)  : reduce_to_type_width(C, nTy, C.B.sub_i64(L,R));  return; }
  if (oper == "or")  {
    const bool boolOr = nTy && nTy->kind == ::bucle::sem::TypeKind::Boolean;
    if (boolOr && C.currentFn) {
      ValueId lv = (L != kNoValue) ? L : C.B.const_i1(false);
      auto* preBB    = C.B.BB;
      ValueId slot   = C.B.alloca_ty(C.B.typeI1());
      C.B.store_ty(C.B.typeI1(), slot, C.B.const_i1(true));
      auto& rhs_bb   = C.B.createBlock(*C.currentFn, C.freshLabel("or.rhs"));
      auto& merge_bb = C.B.createBlock(*C.currentFn, C.freshLabel("or.merge"));
      C.B.positionAtEnd(preBB);
      C.B.cond_br(lv, merge_bb.name, rhs_bb.name);
      C.B.positionAtEnd(&rhs_bb);
      const ValueId rv = lower_logical_rhs(C, rhsNode, R);   // BUCHAR/1-96
      C.B.store_ty(C.B.typeI1(), slot, rv);
      C.B.br(merge_bb.name);
      C.B.positionAtEnd(&merge_bb);
      C.val[&node] = C.B.load_ty(C.B.typeI1(), slot);
      return;
    }
    C.val[&node] = reduce_to_type_width(C, nTy, C.B.or_i64(L,R));
    return;
  }
  if (oper == "xor") {
    C.val[&node] = reduce_to_type_width(C, nTy, C.B.xor_i64(L,R));
    return;
  }
  if (oper == "^") {
    // Power operator.  For float results always call the shared kernel with
    // (base_f64, exp_f64).
    //
    // BUCLE/RUNTIME-7 (7-I): the name used to be the bare libm `pow`, which
    // this op emitted into the USER's module - reaching no fragment, no ABI
    // description and no audit, and putting an unowned symbol in the global C
    // namespace of every program with a power operator in it.
    // bucle_math_pow is Tier-A vocabulary in LA2's sense: BUCLE owns the name
    // as well as the logic, so it needs no lower.json parameter and no
    // per-language table.  A language whose power operator means something
    // else already lowers it itself - BUBAS reaches bubas_pow from its own
    // Tier-C op - and is unaffected.
    // When the exponent is a (p/q) BinaryOpASTNode, integer division would give
    // the wrong runtime value (e.g. 1/2 = 0).  Detect the pattern and emit the
    // exact double at compile time.  For plain integer literals do the same.
    //
    // BUCHAR/3-16 (DG-3-16-A): a language that records the exact exponent of
    // this power node in `powerExponent` has already decided it, with the
    // same reading that typed the node's dimension. That decision comes first,
    // and the readings below are for a language that records none: they see
    // `p/q` and a folded integer only, so `-(1/2)` would read as 0.
    //
    // BUCHAR/1-67 (DG-1-67-A): an integer raised to an integer, with an
    // integer result, never reaches the kernel below. Its meaning is the
    // repeated product's, which binary64 cannot carry past 2^53.
    const bool intPower =
        nTy && ::bucle::sem::helpers::isIntegerFamilyKind(nTy->kind)
        && lTy && ::bucle::sem::helpers::isIntegerFamilyKind(lTy->kind)
        && rTy && ::bucle::sem::helpers::isIntegerFamilyKind(rTy->kind);
    if (intPower && L != kNoValue && R != kNoValue) {
      C.val[&node] = reduce_to_type_width(C, nTy,
          impl_emit_int_power(C, oper, L, R, rTy, rhsNode, node));
      return;
    }
    double expDouble = 1.0;
    bool   expKnown  = false;
    if (C.S) {
      auto pe = C.S->powerExponent.find(&node);
      if (pe != C.S->powerExponent.end()) {
        expDouble = pe->second.to_double();
        expKnown  = true;
      }
    }
    if (!expKnown && rhsNode && C.S) {
      if (node_type_is(*rhsNode, "BinaryOpASTNode")) {
        std::string rhsOp;
        rhsNode->getField("op", rhsOp);
        if (rhsOp == "/") {
          const auto* pn = child_field(*rhsNode, "LHS");
          const auto* qn = child_field(*rhsNode, "RHS");
          auto pit = pn ? C.S->constValue.find(pn) : C.S->constValue.end();
          auto qit = qn ? C.S->constValue.find(qn) : C.S->constValue.end();
          if (pit != C.S->constValue.end() &&
              pit->second.kind == ::bucle::sem::ConstValue::Kind::Int &&
              qit != C.S->constValue.end() &&
              qit->second.kind == ::bucle::sem::ConstValue::Kind::Int) {
            long long q = qit->second.intValue;
            if (q != 0) {
              expDouble = static_cast<double>(pit->second.intValue)
                        / static_cast<double>(q);
              expKnown = true;
            }
          }
        }
      }
      if (!expKnown) {
        auto expIt = C.S->constValue.find(rhsNode);
        if (expIt != C.S->constValue.end() &&
            expIt->second.kind == ::bucle::sem::ConstValue::Kind::Int) {
          expDouble = static_cast<double>(expIt->second.intValue);
          expKnown  = true;
        }
      }
    }
    // Each operand is converted by its OWN type (BUCHAR/3-16, D3). `fp` says
    // whether the RESULT is real, which is true for `y^n` while its `int`
    // exponent is still an i64, and for `2^0.5` while its base is - and either
    // reached bucle_math_pow(double, double) unconverted and failed IR
    // verification. An operand whose type is unknown keeps the result's rule.
    const auto asF64 = [&C, fp](ValueId v, const ::bucle::sem::Type* t) {
      if (!t) return fp ? v : C.B.sitofp(v);
      return ::bucle::sem::domainOf(t) == ::bucle::sem::NumericDomain::Integer
          ? impl_int_to_f64(C, t, v) : v;
    };
    // If the exponent is a compile-time double, emit a direct pow call.
    if (L != kNoValue && expKnown) {
      ValueId baseF64 = asF64(L, lTy);
      ValueId expF64  = C.B.const_f64(expDouble);
      auto* powFn = ensure_fn(C, "bucle_math_pow", C.B.typeF64(),
                                 {C.B.typeF64(), C.B.typeF64()});
      ValueId res = C.B.call_v(*powFn, std::vector<ValueId>{baseF64, expF64}, C.B.typeF64());
      const bool intResult = nTy && nTy->kind == ::bucle::sem::TypeKind::Integer;
      C.val[&node] = intResult ? C.B.fptosi(res) : res;
      return;
    }
    // General case: both operands available, cast to f64 and call pow.
    if (L != kNoValue && R != kNoValue) {
      ValueId baseF64 = asF64(L, lTy);
      ValueId expF64  = asF64(R, rTy);
      auto* powFn = ensure_fn(C, "bucle_math_pow", C.B.typeF64(),
                                 {C.B.typeF64(), C.B.typeF64()});
      ValueId res = C.B.call_v(*powFn, std::vector<ValueId>{baseF64, expF64}, C.B.typeF64());
      const bool intResult = nTy && nTy->kind == ::bucle::sem::TypeKind::Integer;
      C.val[&node] = intResult ? C.B.fptosi(res) : res;
      return;
    }
    C.val[&node] = L;
    return;
  }
  // A PhysicalQuantity is an f64 magnitude, so it compares with fcmp exactly as
  // a Real does. Classifying it as non-floating sent every quantity comparison
  // to the integer branch, which emitted `icmp` over two doubles and failed IR
  // verification — `if a > b` for two `meter` values never compiled. This is a
  // representation question (how is the value held?), not a language-policy one,
  // so it belongs in the generic op alongside the Real case.
  //
  // BUCHAR/1-65: either operand decides. Reading the left one alone sent
  // `i < 1.5` to `icmp` over an i64 and a double, and `1.5 < i` to `fcmp` over
  // a double and an i64; the backend's mixed-operand coercion covers arithmetic
  // but not comparisons. The integer operand is converted here by its own type,
  // unless the unsigned conversion above already converted it.
  const auto isFloatRep = [](const ::bucle::sem::Type* t) {
    return t && (t->kind == ::bucle::sem::TypeKind::Real
                 || t->kind == ::bucle::sem::TypeKind::PhysicalQuantity);
  };
  // PASCALLI/SEM-FIX-6: a subrange takes its base's domain, so it converts
  // like the integer it is.
  const bool fpCmp = isFloatRep(lTy) || isFloatRep(rTy);
  if (fpCmp) {
    if (!lhsUnsignedToReal && ::bucle::sem::domainOf(lTy)
        == ::bucle::sem::NumericDomain::Integer)
      L = impl_int_to_f64(C, lTy, L);
    if (!rhsUnsignedToReal && ::bucle::sem::domainOf(rTy)
        == ::bucle::sem::NumericDomain::Integer)
      R = impl_int_to_f64(C, rTy, R);
    if (oper == "="  || oper == "==") { C.val[&node] = C.B.fcmp_f64(ICmpPred::EQ, L,R);  return; }
    if (oper == "<>" || oper == "!=") { C.val[&node] = C.B.fcmp_f64(ICmpPred::NE, L,R);  return; }
    if (oper == "<")  { C.val[&node] = C.B.fcmp_f64(ICmpPred::SLT,L,R);  return; }
    if (oper == "<=") { C.val[&node] = C.B.fcmp_f64(ICmpPred::SLE,L,R);  return; }
    if (oper == ">")  { C.val[&node] = C.B.fcmp_f64(ICmpPred::SGT,L,R);  return; }
    if (oper == ">=") { C.val[&node] = C.B.fcmp_f64(ICmpPred::SGE,L,R);  return; }
  } else {
    // String equality: use content comparison, not pointer comparison.
    const std::string viewEqFn = rt::kViewEqual;
    if ((preferStringViews || fixedStringOperand) && !viewEqFn.empty() &&
        lhsIsStr && rhsIsStr) {
      const StringView lhsView = make_string_view(C, L, lTy);
      const StringView rhsView = make_string_view(C, R, rTy);
      Type* ptrTy = C.B.typePtr(C.B.typeI8());
      Function* eqFn = ensure_fn(C, viewEqFn, C.B.typeI64(),
          {ptrTy, C.B.typeI64(), ptrTy, C.B.typeI64()});
      ValueId eqI64 = C.B.call_v(*eqFn,
          {lhsView.data, lhsView.length, rhsView.data, rhsView.length}, C.B.typeI64());
      if (oper == "=" || oper == "==") {
        C.val[&node] = C.B.icmp_i64(ICmpPred::NE, eqI64, C.B.const_i64(0));
        return;
      }
      if (oper == "<>" || oper == "!=") {
        C.val[&node] = C.B.icmp_i64(ICmpPred::EQ, eqI64, C.B.const_i64(0));
        return;
      }
    }
    if (!stringEqFn.empty() && lhsIsStr) {
      auto* strPtrTy = C.B.typePtr(C.B.typeI8());
      Function* eqFn = ensure_fn(C, stringEqFn, C.B.typeI64(), {strPtrTy, strPtrTy});
      ValueId eqI64  = C.B.call_v(*eqFn, std::vector<ValueId>{L, R}, C.B.typeI64());
      if (oper == "=")  { C.val[&node] = C.B.icmp_i64(ICmpPred::NE, eqI64, C.B.const_i64(0)); return; }
      if (oper == "<>") { C.val[&node] = C.B.icmp_i64(ICmpPred::EQ, eqI64, C.B.const_i64(0)); return; }
      if (oper == "==") { C.val[&node] = C.B.icmp_i64(ICmpPred::NE, eqI64, C.B.const_i64(0)); return; }
      if (oper == "!=") { C.val[&node] = C.B.icmp_i64(ICmpPred::EQ, eqI64, C.B.const_i64(0)); return; }
    }
    // BUCHAR/1-76: a comparison between an unsigned 64-bit operand and a signed
    // one is exact, as impl_emit_unsigned_min_max is: a negative signed operand
    // is below, and unequal to, every unsigned value, and otherwise both read
    // the same unsigned. C's conversion would read it as a huge unsigned one,
    // so `0 < -1` was true while `min(0, -1)` was -1. Both values exist here,
    // so the answer is the unsigned predicate with the negative case forced.
    const bool lhsSigned = lTy
        && ::bucle::sem::helpers::isIntegerFamilyKind(lTy->kind)
        && !::bucle::sem::helpers::isUnsignedIntKind(lTy->kind);
    const bool rhsSigned = rTy
        && ::bucle::sem::helpers::isIntegerFamilyKind(rTy->kind)
        && !::bucle::sem::helpers::isUnsignedIntKind(rTy->kind);
    if (unsignedOp && lhsSigned != rhsSigned) {
      ICmpPred pred;
      if      (oper == "="  || oper == "==") pred = ICmpPred::EQ;
      else if (oper == "<>" || oper == "!=") pred = ICmpPred::NE;
      else if (oper == "<")                  pred = ICmpPred::ULT;
      else if (oper == "<=")                 pred = ICmpPred::ULE;
      else if (oper == ">")                  pred = ICmpPred::UGT;
      else if (oper == ">=")                 pred = ICmpPred::UGE;
      else { C.val[&node] = L; return; }
      // Whether the comparison holds when the signed operand is negative: the
      // signed side is then the smaller, and never the equal one.
      const bool holdsWhenNegative = pred == ICmpPred::NE
          || (lhsSigned ? (pred == ICmpPred::ULT || pred == ICmpPred::ULE)
                        : (pred == ICmpPred::UGT || pred == ICmpPred::UGE));
      ValueId negative = C.B.icmp_i64(ICmpPred::SLT, lhsSigned ? L : R,
                                      C.B.const_i64(0));
      ValueId magnitude = C.B.icmp_i64(pred, L, R);
      C.val[&node] = holdsWhenNegative
          ? C.B.or_i64(negative, magnitude)
          : C.B.and_i64(C.B.xor_i64(negative, C.B.const_i1(true)), magnitude);
      return;
    }
    if (oper == "="  || oper == "==") { C.val[&node] = C.B.icmp_i64(ICmpPred::EQ, L,R);  return; }
    if (oper == "<>" || oper == "!=") { C.val[&node] = C.B.icmp_i64(ICmpPred::NE, L,R);  return; }
    // BUCHAR/1-52: an unsignedOp orders by magnitude.
    if (oper == "<")  { C.val[&node] = C.B.icmp_i64(unsignedOp ? ICmpPred::ULT : ICmpPred::SLT,L,R);  return; }
    if (oper == "<=") { C.val[&node] = C.B.icmp_i64(unsignedOp ? ICmpPred::ULE : ICmpPred::SLE,L,R);  return; }
    if (oper == ">")  { C.val[&node] = C.B.icmp_i64(unsignedOp ? ICmpPred::UGT : ICmpPred::SGT,L,R);  return; }
    if (oper == ">=") { C.val[&node] = C.B.icmp_i64(unsignedOp ? ICmpPred::UGE : ICmpPred::SGE,L,R);  return; }
  }
  C.val[&node] = L;
}

// BUCHAR/1-43 (Tier B) - BUCLE/SYSTEM's (path, args, count) request, built at
// the call site from the call's own string operands.
//
// DG-1-43-D, and the reason the surface is variadic rather than taking a
// collection. bucle_proc_run and bucle_proc_capture take a count and an array of
// C strings; a language collection OF strings is a different shape in each of
// the three languages - a BUCHAR `list[string]`, a PASCALLI `array of string`,
// and in BUBAS nothing executable at all - so walking one would put a language's
// collection layout into this file (LA1) or a C fragment into every language.
// A call's own operands are already language strings, and make_string_view
// reaches their bytes through the shared bucle_string_arc_data adapter every
// language implements, so one materialisation serves all three.
//
// The vector is a hoisted stack array, which is what makes the BORROW correct:
// every pointer in it is the operand string's own payload, valid for the whole
// of the call below because the operand is still live in the statement that
// wrote it. Nothing here copies a byte and nothing here allocates.
//
// `items[0]` is the path; `items[1..]` are the arguments. Returns false when an
// operand did not lower - semantics has already reported why.
static bool build_proc_request(
    LoweringContext& C,
    const std::vector<const ::bucle::ast::BaseASTNode*>& items,
    ValueId& pathOut, ValueId& argvOut, ValueId& countOut) {
  if (items.empty() || !C.currentFn || C.currentFn->blocks.empty()) return false;
  Type* ptrTy = C.B.typePtr(C.B.typeI8());

  const auto dataOf = [&](const ::bucle::ast::BaseASTNode* n) -> ValueId {
    if (!n) return kNoValue;
    auto it = C.val.find(n);
    if (it == C.val.end() || it->second == kNoValue) return kNoValue;
    return make_string_view(C, it->second, resolved_type(C, n)).data;
  };

  pathOut = dataOf(items[0]);
  if (pathOut == kNoValue) return false;

  const std::size_t argc = items.size() - 1;
  // One element even for an empty vector. A zero-length alloca is legal, but a
  // pointer into nothing handed across an ABI boundary is not worth the doubt,
  // and `count` is 0 so the fragment reads none of it.
  argvOut = C.B.alloca_array_const(
      ptrTy, static_cast<long long>(argc == 0 ? 1 : argc),
      &C.currentFn->blocks.front(), C.allocaInsertIdx);
  for (std::size_t i = 0; i < argc; ++i) {
    const ValueId data = dataOf(items[i + 1]);
    if (data == kNoValue) return false;
    C.B.store_ty(ptrTy,
                 C.B.gep(ptrTy, argvOut, C.B.const_i64(static_cast<long long>(i))),
                 data);
  }
  countOut = C.B.const_i64(static_cast<long long>(argc));
  return true;
}

// BUCHAR/1-66 (DG-1-66-A): integer `min` or `max` when either operand is read
// unsigned across 64 bits (impl_is_unsigned_wide). The language's MinInt/MaxInt
// compare signed, and C's conversion would read a negative signed operand as a
// huge unsigned one, so the answer is chosen exactly here instead: a negative
// signed operand is below every unsigned value, and two non-negative values
// order the same unsigned. The result starts as the wide operand and is
// replaced by the other when that one is the answer. The slot is hoisted to the
// entry block, so a call in a loop does not grow the stack and mem2reg turns
// the branches into selects.
static ValueId impl_emit_unsigned_min_max(LoweringContext& C, bool isMax,
                                          ValueId lhs,
                                          const ::bucle::sem::Type* lhsTy,
                                          ValueId rhs,
                                          const ::bucle::sem::Type* rhsTy) {
  const bool lhsWide = impl_is_unsigned_wide(C, lhsTy);
  const ValueId wide  = lhsWide ? lhs : rhs;
  const ValueId other = lhsWide ? rhs : lhs;
  const bool otherWide = impl_is_unsigned_wide(C, lhsWide ? rhsTy : lhsTy);

  Type* i64Ty = C.B.typeI64();
  auto* preBB = C.B.BB;
  ValueId slot = C.B.alloca_ty_hoisted(i64Ty, &C.currentFn->blocks.front(),
                                       C.allocaInsertIdx);
  C.B.store_ty(i64Ty, slot, wide);
  auto* cmpBB    = otherWide ? nullptr
      : &C.B.createBlock(*C.currentFn, C.freshLabel("minmax.cmp"));
  auto& takeBB   = C.B.createBlock(*C.currentFn, C.freshLabel("minmax.other"));
  auto& mergeBB  = C.B.createBlock(*C.currentFn, C.freshLabel("minmax.merge"));
  C.B.positionAtEnd(preBB);
  if (cmpBB) {
    // A negative signed operand is the minimum and never the maximum.
    ValueId negative = C.B.icmp_i64(ICmpPred::SLT, other, C.B.const_i64(0));
    C.B.cond_br(negative, isMax ? mergeBB.name : takeBB.name, cmpBB->name);
    C.B.positionAtEnd(cmpBB);
  }
  ValueId otherWins = C.B.icmp_i64(isMax ? ICmpPred::UGT : ICmpPred::ULT,
                                   other, wide);
  C.B.cond_br(otherWins, takeBB.name, mergeBB.name);
  C.B.positionAtEnd(&takeBB);
  C.B.store_ty(i64Ty, slot, other);
  C.B.br(mergeBB.name);
  C.B.positionAtEnd(&mergeBB);
  return C.B.load_ty(i64Ty, slot);
}

static void emit_std_function(LoweringContext& C,
                              const ::bucle::ast::BaseASTNode& node,
                              ::bucle::sem::BuiltinKind builtin,
                              const std::string& argumentsField,
                              const std::vector<std::pair<std::string, std::string>>& builtinFns,
                              const std::vector<std::string>& pureFns,
                              bool preferStringViews,
                              // arcOwnedResults (Tier B): see impl_emit_call.
                              bool arcOwnedResults = false) {
  const auto getFn = [&](const std::string& key) -> std::string {
    for (const auto& [k, v] : builtinFns)
      if (k == key) return v;
    return {};
  };

  // ensure_fn, plus the language's purity claim for the name it just declared.
  // Every builtin declaration in this dispatch goes through here, so a name the
  // language listed in pureFns is marked however it was reached. Marking is on
  // the declaration and idempotent: ensure_fn finds an existing Function on the
  // second and later calls, and setting isPure again changes nothing.
  const auto ensure_pure_fn = [&](const std::string& name, Type* ret,
                                  std::initializer_list<Type*> params) -> Function* {
    Function* f = ensure_fn(C, name, ret, params);
    if (f && !f->isPure &&
        std::find(pureFns.begin(), pureFns.end(), name) != pureFns.end())
      f->isPure = true;
    return f;
  };

  // BUCHAR/1-21 (Tier B): a builtin that RETURNS a fresh ARC string hands the
  // caller a +1 that no symbol names, so the scope-exit release walk — which
  // iterates C.slots — cannot reach it. Register it as a statement temporary at
  // the arms that produce one, and only there: an arm returning a scalar, a
  // borrowed pointer, or an address into an existing object must not be marked.
  // Whether this language's runtime returns owned strings is language policy,
  // so it arrives as a parameter; a language that omits it keeps byte-identical
  // output.
  const auto note_owned_result = [&]() {
    if (!arcOwnedResults) return;
    auto it = C.val.find(&node);
    if (it != C.val.end()) C.noteArcTemp(it->second);
  };

  const auto* argsHead = child_field(node, argumentsField);
  const auto items = collect_sequence_items(argsHead);

  // Input handles 0 or 1 arguments — dispatch before the empty-items guard.
  if (builtin == ::bucle::sem::BuiltinKind::Input) {
    const std::string fn = getFn("Input");
    if (fn.empty()) return;
    auto* strPtrTy = C.B.typePtr(C.B.typeI8());
    Function* fnPtr = ensure_pure_fn(fn, strPtrTy, {strPtrTy});
    ValueId promptV = kNoValue;
    if (!items.empty()) {
      const auto* a0 = items[0];
      promptV = C.val.count(a0) ? C.val[a0] : kNoValue;
    }
    if (promptV == kNoValue) promptV = C.B.ptr_null(strPtrTy);
    C.val[&node] = C.B.call(*fnPtr, {promptV}, strPtrTy);
    note_owned_result();   // 1-21: a freshly read line is a +1
    return;
  }

  // Pi takes 0 arguments — must be dispatched before the empty-items guard.
  if (builtin == ::bucle::sem::BuiltinKind::Pi) {
    C.val[&node] = C.B.const_f64(3.141592653589793238462643383279502884);
    return;
  }

  // BUCLE/RUNTIME-10. The three clocks, also 0 arguments, so also before the
  // guard. Tier B: the runtime symbol is the language's parameter, transported
  // from its lower.json to both the dynamic and the generated engine, so a
  // language adopting a clock adds no C++ site of its own.
  //
  // ensure_fn, NOT ensure_pure_fn, AND THAT IS THE POINT OF THIS BLOCK. A pure
  // declaration lets the middle end merge repeated calls with equal arguments,
  // and a nullary call has equal arguments to every other nullary call — so a
  // clock marked pure collapses `t1 - t0` into a compile-time zero. It would do
  // so only at -O 2, with every golden still passing at -O 0, which is the worst
  // shape a defect can take. Routing around ensure_pure_fn makes a language's
  // `pureFns` entry unable to reach these three at all, so the property is
  // structural rather than a rule someone has to remember.
  {
    using Bk = ::bucle::sem::BuiltinKind;
    const bool isClock = builtin == Bk::MonotonicSeconds
                      || builtin == Bk::CycleCount
                      || builtin == Bk::UnixMilliseconds;
    if (isClock) {
      const char* key = builtin == Bk::MonotonicSeconds ? "MonotonicSeconds"
                      : (builtin == Bk::CycleCount ? "CycleCount"
                                                   : "UnixMilliseconds");
      const std::string fn = getFn(key);
      if (fn.empty()) return;
      Type* ret = builtin == Bk::MonotonicSeconds ? C.B.typeF64()
                                                  : C.B.typeI64();
      Function* fnPtr = ensure_fn(C, fn, ret, {});
      if (!fnPtr) return;
      C.val[&node] = C.B.call(*fnPtr, {}, ret);
      return;
    }
  }

  // BUCHAR/1-102. Flushing standard output, nullary and so before the guard.
  // Tier B like the clocks, and ensure_fn like them: see FlushOutput in
  // builtin.hpp for why it is never marked pure.
  if (builtin == ::bucle::sem::BuiltinKind::FlushOutput) {
    const std::string fn = getFn("FlushOutput");
    if (fn.empty()) return;
    Function* fnPtr = ensure_fn(C, fn, C.B.typeVoid(), {});
    if (!fnPtr) return;
    (void)C.B.call_v(*fnPtr, {}, C.B.typeVoid());
    return;
  }

  // BUCLE/CMDLN-ARGS-1. The argument count, nullary and so before the guard.
  // Tier B like the clocks, and ensure_fn like them: see ArgumentCount in
  // builtin.hpp for why neither argument builtin is ever marked pure.
  if (builtin == ::bucle::sem::BuiltinKind::ArgumentCount) {
    const std::string fn = getFn("ArgumentCount");
    if (fn.empty()) return;
    Function* fnPtr = ensure_fn(C, fn, C.B.typeI64(), {});
    if (!fnPtr) return;
    C.val[&node] = C.B.call(*fnPtr, {}, C.B.typeI64());
    return;
  }

  // BUCHAR/1-43. The child-process surface, Tier B like the clocks and the
  // argument readers, and ensure_fn like them: two runs of one program with one
  // argument vector are two children, so a `pureFns` entry must not be able to
  // merge them into one.
  //
  // It sits before the empty-items guard because a call with no operands at all
  // is a language's diagnostic to report, not a silent drop here.
  {
    using Bk = ::bucle::sem::BuiltinKind;
    const bool capturing = (builtin == Bk::ProcessCapture);
    if (builtin == Bk::ProcessRun || capturing) {
      const std::string fn = getFn(capturing ? "ProcessCapture" : "ProcessRun");
      if (fn.empty()) return;
      if (!C.currentFn || C.currentFn->blocks.empty()) return;

      ValueId path = kNoValue, argv = kNoValue, count = kNoValue;
      if (!build_proc_request(C, items, path, argv, count)) return;

      Type* ptrTy    = C.B.typePtr(C.B.typeI8());
      Type* ptrPtrTy = C.B.typePtr(ptrTy);
      Type* i32Ty    = C.B.typeI32();
      Type* i64Ty    = C.B.typeI64();
      Type* i32PtrTy = C.B.typePtr(i32Ty);
      auto* entryBB  = &C.currentFn->blocks.front();

      // `exit_code` and `os_error` are out-parameters the fragment always
      // writes. `os_error` is read by nothing here: it carries the platform's
      // own number, which is a diagnostic aid rather than a value either surface
      // promised, and DG-SYS-C already put everything a program decides on into
      // the category.
      ValueId exitSlot =
          C.B.alloca_ty_hoisted(i32Ty, entryBB, C.allocaInsertIdx);
      ValueId osSlot =
          C.B.alloca_ty_hoisted(i32Ty, entryBB, C.allocaInsertIdx);
      ValueId codeSlot =
          C.B.alloca_ty_hoisted(i64Ty, entryBB, C.allocaInsertIdx);

      // -1 is the surface's answer for a child that never ran, and it is seeded
      // HERE rather than read back from the fragment because the fragment zeroes
      // `*exit_code` on entry: a failed spawn and a child that exited 0 would
      // otherwise be the same number. The runtime keeps the distinction in the
      // category (DG-SYS-C) and this is the one place the int surface declines
      // to carry it - which is why the record form has a `status` field.
      C.B.store_ty(i64Ty, codeSlot, C.B.const_i64(-1));

      ValueId capSlot = kNoValue;
      ValueId category = kNoValue;
      if (capturing) {
        capSlot = C.B.alloca_ty_hoisted(ptrTy, entryBB, C.allocaInsertIdx);
        C.B.store_ty(ptrTy, capSlot, C.B.ptr_null(ptrTy));
        Function* fnPtr = ensure_fn(C, fn, i32Ty,
            {ptrTy, ptrPtrTy, i64Ty, C.B.typePtr(ptrTy), i32PtrTy, i32PtrTy});
        if (!fnPtr) return;
        category = C.B.call_v(*fnPtr,
            std::vector<ValueId>{path, argv, count, capSlot, exitSlot, osSlot},
            i32Ty);
      } else {
        Function* fnPtr = ensure_fn(C, fn, i32Ty,
            {ptrTy, ptrPtrTy, i64Ty, i32PtrTy, i32PtrTy});
        if (!fnPtr) return;
        category = C.B.call_v(*fnPtr,
            std::vector<ValueId>{path, argv, count, exitSlot, osSlot}, i32Ty);
      }
      ValueId category64 = C.B.widen_int(category, /*isUnsigned=*/false);

      // The exit code is real for BUCLE_PROC_OK, and also for BUCLE_PROC_CAPTURE
      // - the one category that reports a child which RAN and whose text alone
      // was lost. Folding that case in with the failures would throw away
      // exactly the distinction bucle-system.md added the category to keep.
      {
        auto* preBB = C.B.BB;
        auto& okBB   = C.B.createBlock(*C.currentFn, C.freshLabel("proc.code"));
        auto& joinBB = C.B.createBlock(*C.currentFn, C.freshLabel("proc.join"));
        ::bucle::bir::BasicBlock* altBB = nullptr;
        if (capturing)
          altBB = &C.B.createBlock(*C.currentFn, C.freshLabel("proc.partial"));
        C.B.positionAtEnd(preBB);
        C.B.cond_br(C.B.icmp_i64(ICmpPred::EQ, category64, C.B.const_i64(0)),
                    okBB.name, capturing ? altBB->name : joinBB.name);
        if (capturing) {
          C.B.positionAtEnd(altBB);
          C.B.cond_br(C.B.icmp_i64(ICmpPred::EQ, category64, C.B.const_i64(6)),
                      okBB.name, joinBB.name);
        }
        C.B.positionAtEnd(&okBB);
        C.B.store_ty(i64Ty, codeSlot,
                     C.B.widen_int(C.B.load_ty(i32Ty, exitSlot),
                                   /*isUnsigned=*/false));
        C.B.br(joinBB.name);
        C.B.positionAtEnd(&joinBB);
      }
      ValueId code = C.B.load_ty(i64Ty, codeSlot);

      if (!capturing) {
        C.val[&node] = code;
        return;
      }

      // The record. Core learns neither its name nor its members' - the
      // LANGUAGE interns it (W3, LA1) - so the four fields are read
      // POSITIONALLY and their kinds are verified rather than trusted.
      //
      // HAND-SYNC OBLIGATION, core to every language that adopts this surface:
      // status, code, output, error, in that order. A language that interns them
      // in another order fails the check below and lowers to nothing, which is
      // loud at its first golden rather than silent in a field swap.
      const auto* recTy = resolved_type(C, &node);
      if (!recTy || recTy->kind != ::bucle::sem::TypeKind::Record
          || recTy->fieldTypes.size() != 4)
        return;
      if (!recTy->fieldTypes[0] || !recTy->fieldTypes[1]
          || !recTy->fieldTypes[2] || !recTy->fieldTypes[3])
        return;
      if (recTy->fieldTypes[0]->kind != ::bucle::sem::TypeKind::Enum
          || !::bucle::sem::helpers::isIntegerFamilyKind(
                 recTy->fieldTypes[1]->kind)
          || recTy->fieldTypes[2]->kind != ::bucle::sem::TypeKind::String
          || recTy->fieldTypes[3]->kind != ::bucle::sem::TypeKind::String)
        return;

      // Both streams, as language strings. DG-SYS-E made the bytes BORROWED
      // until the release, so they are copied here and the capture is dropped
      // before this arm ends: a program holds text, never a handle whose only
      // remaining operations are two reads of memory the runtime has finished
      // writing (DG-1-43-A, option A1).
      //
      // A null capture is the ordinary state after a failed spawn, and the two
      // accessors answer -1 and null for one. Each field is therefore an EMPTY
      // string on that path rather than a null pointer, because a null in a
      // `string` field is not an empty string - it is the crash the first reader
      // of that field would take.
      ValueId outSlot = C.B.alloca_ty_hoisted(ptrTy, entryBB, C.allocaInsertIdx);
      ValueId errSlot = C.B.alloca_ty_hoisted(ptrTy, entryBB, C.allocaInsertIdx);
      Function* fromBytes =
          ensure_fn(C, rt::kArcFromBytes, ptrTy, {ptrTy, i64Ty});
      Function* capLength = ensure_fn(C, "bucle_proc_capture_length", i64Ty,
                                      {ptrTy, i32Ty});
      Function* capBytes = ensure_fn(C, "bucle_proc_capture_bytes", ptrTy,
                                     {ptrTy, i32Ty});
      Function* capRelease = ensure_fn(C, "bucle_proc_capture_release",
                                       C.B.typeVoid(), {ptrTy});
      if (!fromBytes || !capLength || !capBytes || !capRelease) return;

      ValueId capture = C.B.load_ty(ptrTy, capSlot);
      {
        auto* preBB = C.B.BB;
        auto& readBB  = C.B.createBlock(*C.currentFn, C.freshLabel("proc.text"));
        auto& emptyBB = C.B.createBlock(*C.currentFn, C.freshLabel("proc.none"));
        auto& doneBB  =
            C.B.createBlock(*C.currentFn, C.freshLabel("proc.text.done"));
        C.B.positionAtEnd(preBB);
        C.B.cond_br(C.B.icmp_i64(ICmpPred::EQ, capture, C.B.ptr_null(ptrTy)),
                    emptyBB.name, readBB.name);

        C.B.positionAtEnd(&readBB);
        for (int stream = 0; stream < 2; ++stream) {
          ValueId streamId = C.B.const_int(i32Ty, stream);
          ValueId length = C.B.call_v(*capLength,
              std::vector<ValueId>{capture, streamId}, i64Ty);
          ValueId bytes = C.B.call_v(*capBytes,
              std::vector<ValueId>{capture, streamId}, ptrTy);
          ValueId text = C.B.call_v(*fromBytes,
              std::vector<ValueId>{bytes, length}, ptrTy);
          C.B.store_ty(ptrTy, stream == 0 ? outSlot : errSlot, text);
        }
        (void)C.B.call_v(*capRelease, std::vector<ValueId>{capture},
                         C.B.typeVoid());
        C.B.br(doneBB.name);

        C.B.positionAtEnd(&emptyBB);
        for (int stream = 0; stream < 2; ++stream) {
          ValueId text = C.B.call_v(*fromBytes,
              std::vector<ValueId>{C.B.const_cstr(""), C.B.const_i64(0)}, ptrTy);
          C.B.store_ty(ptrTy, stream == 0 ? outSlot : errSlot, text);
        }
        C.B.br(doneBB.name);
        C.B.positionAtEnd(&doneBB);
      }

      Type* recBirTy = bir_type(C, recTy);
      ValueId rec = C.B.alloca_ty_hoisted(recBirTy, entryBB, C.allocaInsertIdx);
      C.B.store_ty(bir_type(C, recTy->fieldTypes[0]),
                   C.B.gep_struct(recBirTy, rec, 0), category64);
      C.B.store_ty(bir_type(C, recTy->fieldTypes[1]),
                   C.B.gep_struct(recBirTy, rec, 1), code);
      C.B.store_ty(ptrTy, C.B.gep_struct(recBirTy, rec, 2),
                   C.B.load_ty(ptrTy, outSlot));
      C.B.store_ty(ptrTy, C.B.gep_struct(recBirTy, rec, 3),
                   C.B.load_ty(ptrTy, errSlot));

      // An address-only aggregate rvalue, as a record constructor's result is,
      // and an ARC-owning one: it holds two strings at +1 that no symbol names
      // yet. Registering it is what releases them when nothing takes the record,
      // and what lets a consumer MOVE them out when something does.
      C.addr[&node] = rec;
      C.noteArcAggregateTemp(rec, recTy);
      return;
    }
  }

  // BUCHAR/1-102. `print()` ends the line, as every print does: the guard below
  // returns for a call with no operands, so without this arm it wrote nothing,
  // and a program ending a line it had built with `write` stayed on it. Write
  // with no operands still writes nothing, which is its whole contract.
  if (builtin == ::bucle::sem::BuiltinKind::Print && items.empty()) {
    const std::string nlFn = getFn("PrintNewline");
    if (nlFn.empty()) return;
    Function* nl = ensure_pure_fn(nlFn, C.B.typeVoid(), {});
    if (nl) (void)C.B.call_v(*nl, {}, C.B.typeVoid());
    return;
  }

  if (items.empty()) return;
  const auto* arg0 = items[0];
  ValueId argV = C.val.count(arg0) ? C.val[arg0] : kNoValue;
  if (argV == kNoValue) return;
  const auto* argTy = resolved_type(C, arg0);
  const bool isReal = argTy && argTy->kind == ::bucle::sem::TypeKind::Real;
  const bool isBool = argTy && argTy->kind == ::bucle::sem::TypeKind::Boolean;
  // PASCALLI/SEM-FIX-6: a subrange takes its base's domain, so `Trunc(t)` of
  // an integer subrange converts it like the integer it is.
  const auto asF64 = [&C](ValueId value, const ::bucle::sem::Type* type) {
    return ::bucle::sem::domainOf(type) == ::bucle::sem::NumericDomain::Integer
        ? impl_int_to_f64(C, type, value) : value;
  };

  using Bk = ::bucle::sem::BuiltinKind;
  switch (builtin) {
    case Bk::Abs: {
      // A PhysicalQuantity is f64-represented, so it takes the real arm; the
      // integer arm handed a double to an i64 signature, which IR verification
      // refused.
      if (isReal || (argTy
          && argTy->kind == ::bucle::sem::TypeKind::PhysicalQuantity)) {
        const std::string fn = getFn("AbsReal");
        if (fn.empty()) break;
        Function* fnPtr = ensure_pure_fn(fn, C.B.typeF64(), {C.B.typeF64()});
        C.val[&node] = C.B.call(*fnPtr, {argV}, C.B.typeF64());
      } else if (impl_is_unsigned_wide(C, argTy)) {
        // BUCHAR/1-76: an unsigned value is its own magnitude. The signed
        // helper negated one at or above 2^63.
        C.val[&node] = argV;
      } else {
        const std::string fn = getFn("Abs");
        if (fn.empty()) break;
        Function* fnPtr = ensure_pure_fn(fn, C.B.typeI64(), {C.B.typeI64()});
        C.val[&node] = C.B.call(*fnPtr, {argV}, C.B.typeI64());
      }
      break;
    }
    case Bk::Sqr:
      C.val[&node] = isReal ? C.B.mul_f64(argV, argV) : C.B.mul_i64(argV, argV);
      break;
    case Bk::Trunc: {
      const std::string fn = getFn("Trunc");
      if (fn.empty()) break;
      Function* fnPtr = ensure_pure_fn(fn, C.B.typeI64(), {C.B.typeF64()});
      C.val[&node] = C.B.call(*fnPtr, {asF64(argV, argTy)}, C.B.typeI64());
      break;
    }
    case Bk::Round: {
      const std::string fn = getFn("Round");
      if (fn.empty()) break;
      Function* fnPtr = ensure_pure_fn(fn, C.B.typeI64(), {C.B.typeF64()});
      C.val[&node] = C.B.call(*fnPtr, {asF64(argV, argTy)}, C.B.typeI64());
      break;
    }
    case Bk::Sqrt: {
      const std::string fn = getFn("Sqrt");
      if (fn.empty()) break;
      Function* fnPtr = ensure_pure_fn(fn, C.B.typeF64(), {C.B.typeF64()});
      C.val[&node] = C.B.call(*fnPtr, {asF64(argV, argTy)}, C.B.typeF64());
      break;
    }
    case Bk::Floor: {
      const std::string fn = getFn("Floor");
      if (fn.empty()) break;
      Function* fnPtr = ensure_pure_fn(fn, C.B.typeF64(), {C.B.typeF64()});
      C.val[&node] = C.B.call(*fnPtr, {asF64(argV, argTy)}, C.B.typeF64());
      break;
    }
    case Bk::Ceil: {
      const std::string fn = getFn("Ceil");
      if (fn.empty()) break;
      Function* fnPtr = ensure_pure_fn(fn, C.B.typeF64(), {C.B.typeF64()});
      C.val[&node] = C.B.call(*fnPtr, {asF64(argV, argTy)}, C.B.typeF64());
      break;
    }
    case Bk::Sin: {
      const std::string fn = getFn("Sin");
      if (fn.empty()) break;
      Function* fnPtr = ensure_pure_fn(fn, C.B.typeF64(), {C.B.typeF64()});
      C.val[&node] = C.B.call(*fnPtr, {asF64(argV, argTy)}, C.B.typeF64());
      break;
    }
    case Bk::Cos: {
      const std::string fn = getFn("Cos");
      if (fn.empty()) break;
      Function* fnPtr = ensure_pure_fn(fn, C.B.typeF64(), {C.B.typeF64()});
      C.val[&node] = C.B.call(*fnPtr, {asF64(argV, argTy)}, C.B.typeF64());
      break;
    }
    case Bk::Tan: {
      const std::string fn = getFn("Tan");
      if (fn.empty()) break;
      Function* fnPtr = ensure_pure_fn(fn, C.B.typeF64(), {C.B.typeF64()});
      C.val[&node] = C.B.call(*fnPtr, {asF64(argV, argTy)}, C.B.typeF64());
      break;
    }
    case Bk::Exp: {
      const std::string fn = getFn("Exp");
      if (fn.empty()) break;
      Function* fnPtr = ensure_pure_fn(fn, C.B.typeF64(), {C.B.typeF64()});
      C.val[&node] = C.B.call(*fnPtr, {asF64(argV, argTy)}, C.B.typeF64());
      break;
    }
    case Bk::Asin: {
      const std::string fn = getFn("Asin");
      if (fn.empty()) break;
      Function* fnPtr = ensure_pure_fn(fn, C.B.typeF64(), {C.B.typeF64()});
      C.val[&node] = C.B.call(*fnPtr, {asF64(argV, argTy)}, C.B.typeF64());
      break;
    }
    case Bk::Acos: {
      const std::string fn = getFn("Acos");
      if (fn.empty()) break;
      Function* fnPtr = ensure_pure_fn(fn, C.B.typeF64(), {C.B.typeF64()});
      C.val[&node] = C.B.call(*fnPtr, {asF64(argV, argTy)}, C.B.typeF64());
      break;
    }
    case Bk::Atan: {
      const std::string fn = getFn("Atan");
      if (fn.empty()) break;
      Function* fnPtr = ensure_pure_fn(fn, C.B.typeF64(), {C.B.typeF64()});
      C.val[&node] = C.B.call(*fnPtr, {asF64(argV, argTy)}, C.B.typeF64());
      break;
    }
    case Bk::Ln: {
      const std::string fn = getFn("Ln");
      if (fn.empty()) break;
      Function* fnPtr = ensure_pure_fn(fn, C.B.typeF64(), {C.B.typeF64()});
      C.val[&node] = C.B.call(*fnPtr, {asF64(argV, argTy)}, C.B.typeF64());
      break;
    }
    case Bk::Log2: {
      const std::string fn = getFn("Log2");
      if (fn.empty()) break;
      Function* fnPtr = ensure_pure_fn(fn, C.B.typeF64(), {C.B.typeF64()});
      C.val[&node] = C.B.call(*fnPtr, {asF64(argV, argTy)}, C.B.typeF64());
      break;
    }
    case Bk::Log10: {
      const std::string fn = getFn("Log10");
      if (fn.empty()) break;
      Function* fnPtr = ensure_pure_fn(fn, C.B.typeF64(), {C.B.typeF64()});
      C.val[&node] = C.B.call(*fnPtr, {asF64(argV, argTy)}, C.B.typeF64());
      break;
    }
    case Bk::Expm1: {
      const std::string fn = getFn("Expm1");
      if (fn.empty()) break;
      Function* fnPtr = ensure_pure_fn(fn, C.B.typeF64(), {C.B.typeF64()});
      C.val[&node] = C.B.call(*fnPtr, {asF64(argV, argTy)}, C.B.typeF64());
      break;
    }
    case Bk::Log1p: {
      const std::string fn = getFn("Log1p");
      if (fn.empty()) break;
      Function* fnPtr = ensure_pure_fn(fn, C.B.typeF64(), {C.B.typeF64()});
      C.val[&node] = C.B.call(*fnPtr, {asF64(argV, argTy)}, C.B.typeF64());
      break;
    }
    case Bk::Atan2: {
      // The two-operand shape Min and Max below already carry, minus their
      // domain selection: atan2 has no integer reading to choose, so both
      // operands widen to f64 unconditionally and the result is always f64.
      if (items.size() < 2) break;
      ValueId a1 = C.val.count(items[1]) ? C.val[items[1]] : kNoValue;
      if (a1 == kNoValue) break;
      const auto* arg1Ty = resolved_type(C, items[1]);
      const std::string fn = getFn("Atan2");
      if (fn.empty()) break;
      Function* fnPtr =
          ensure_pure_fn(fn, C.B.typeF64(), {C.B.typeF64(), C.B.typeF64()});
      std::vector<ValueId> argsAtan2{asF64(argV, argTy), asF64(a1, arg1Ty)};
      C.val[&node] = C.B.call_v(*fnPtr, argsAtan2, C.B.typeF64());
      break;
    }
    case Bk::Min: {
      if (items.size() < 2) break;
      ValueId a1 = C.val.count(items[1]) ? C.val[items[1]] : kNoValue;
      if (a1 == kNoValue) break;
      const auto* arg1Ty = resolved_type(C, items[1]);
      const auto resultDomain = ::bucle::sem::domainOf(resolved_type(C, &node));
      const bool integerResult =
          resultDomain == ::bucle::sem::NumericDomain::Integer;
      if (integerResult && C.currentFn && !C.currentFn->blocks.empty()
          && (impl_is_unsigned_wide(C, argTy)
              || impl_is_unsigned_wide(C, arg1Ty))) {
        C.val[&node] = impl_emit_unsigned_min_max(C, false, argV, argTy,
                                                  a1, arg1Ty);
        break;
      }
      const std::string fn = getFn(integerResult ? "MinInt" : "Min");
      if (fn.empty()) break;
      Type* valueType = integerResult ? C.B.typeI64() : C.B.typeF64();
      Function* fnPtr = ensure_pure_fn(fn, valueType, {valueType, valueType});
      std::vector<ValueId> args2 = integerResult
          ? std::vector<ValueId>{argV, a1}
          : std::vector<ValueId>{asF64(argV, argTy), asF64(a1, arg1Ty)};
      C.val[&node] = C.B.call_v(*fnPtr, args2, valueType);
      break;
    }
    case Bk::Max: {
      if (items.size() < 2) break;
      ValueId a1 = C.val.count(items[1]) ? C.val[items[1]] : kNoValue;
      if (a1 == kNoValue) break;
      const auto* arg1Ty = resolved_type(C, items[1]);
      const auto resultDomain = ::bucle::sem::domainOf(resolved_type(C, &node));
      const bool integerResult =
          resultDomain == ::bucle::sem::NumericDomain::Integer;
      if (integerResult && C.currentFn && !C.currentFn->blocks.empty()
          && (impl_is_unsigned_wide(C, argTy)
              || impl_is_unsigned_wide(C, arg1Ty))) {
        C.val[&node] = impl_emit_unsigned_min_max(C, true, argV, argTy,
                                                  a1, arg1Ty);
        break;
      }
      const std::string fn = getFn(integerResult ? "MaxInt" : "Max");
      if (fn.empty()) break;
      Type* valueType = integerResult ? C.B.typeI64() : C.B.typeF64();
      Function* fnPtr = ensure_pure_fn(fn, valueType, {valueType, valueType});
      std::vector<ValueId> args2 = integerResult
          ? std::vector<ValueId>{argV, a1}
          : std::vector<ValueId>{asF64(argV, argTy), asF64(a1, arg1Ty)};
      C.val[&node] = C.B.call_v(*fnPtr, args2, valueType);
      break;
    }
    case Bk::Pred:
      C.val[&node] = C.B.sub_i64(argV, C.B.const_i64(1));
      break;
    case Bk::Succ:
      C.val[&node] = C.B.add_i64(argV, C.B.const_i64(1));
      break;
    case Bk::Ord: {
      if (isBool) {
        const std::string fn = getFn("Ord");
        if (fn.empty()) break;
        Function* fnPtr = ensure_pure_fn(fn, C.B.typeI64(), {C.B.typeI1()});
        C.val[&node] = C.B.call(*fnPtr, {argV}, C.B.typeI64());
      } else {
        C.val[&node] = argV;
      }
      break;
    }
    case Bk::Chr:
      // chr(n): n is i64; char is also i64 in BIR — identity conversion.
      C.val[&node] = argV;
      break;
    case Bk::ArgumentString: {
      // BUCLE/CMDLN-ARGS-1 (Tier B). ensure_fn, not ensure_pure_fn: every read
      // returns a fresh +1, so two reads must stay two strings. The index is an
      // int that the language's semantics already required.
      const std::string fn = getFn("ArgumentString");
      if (fn.empty()) break;
      auto* strPtrTy = C.B.typePtr(C.B.typeI8());
      Function* fnPtr = ensure_fn(C, fn, strPtrTy, {C.B.typeI64()});
      if (!fnPtr) break;
      C.val[&node] = C.B.call(*fnPtr, {argV}, strPtrTy);
      note_owned_result();   // 1-21: an argument read is a fresh +1
      break;
    }
    case Bk::Length: {
      if (preferStringViews ||
          (argTy && argTy->kind == ::bucle::sem::TypeKind::FixedString)) {
        const StringView view = make_string_view(C, argV, argTy);
        if (view.length != kNoValue) {
          C.val[&node] = view.length;
          break;
        }
      }
      const std::string fn = getFn("Length");
      if (fn.empty()) break;
      auto* strPtrTy = C.B.typePtr(C.B.typeI8());
      Function* fnPtr = ensure_pure_fn(fn, C.B.typeI64(), {strPtrTy});
      C.val[&node] = C.B.call(*fnPtr, {argV}, C.B.typeI64());
      break;
    }
    case Bk::Concat: {
      if (items.size() < 2) break;
      ValueId a1 = C.val.count(items[1]) ? C.val[items[1]] : kNoValue;
      if (a1 == kNoValue) break;
      const auto* a1Ty = resolved_type(C, items[1]);
      if (preferStringViews ||
          (argTy && argTy->kind == ::bucle::sem::TypeKind::FixedString) ||
          (a1Ty && a1Ty->kind == ::bucle::sem::TypeKind::FixedString)) {
        const StringView lhs = make_string_view(C, argV, argTy);
        const StringView rhs = make_string_view(C, a1, a1Ty);
        const std::string viewFn = rt::kViewConcat;
        if (!viewFn.empty() && lhs.data != kNoValue && rhs.data != kNoValue) {
          Type* ptrTy = C.B.typePtr(C.B.typeI8());
          Function* fnPtr = ensure_pure_fn(viewFn, ptrTy,
              {ptrTy, C.B.typeI64(), ptrTy, C.B.typeI64()});
          C.val[&node] = C.B.call_v(*fnPtr,
              {lhs.data, lhs.length, rhs.data, rhs.length}, ptrTy);
          note_owned_result();   // 1-21: a fresh concatenation is a +1
          break;
        }
      }
      const std::string fn = getFn("Concat");
      if (fn.empty()) break;
      auto* strPtrTy = C.B.typePtr(C.B.typeI8());
      Function* fnPtr = ensure_pure_fn(fn, strPtrTy, {strPtrTy, strPtrTy});
      std::vector<ValueId> args2 = {argV, a1};
      C.val[&node] = C.B.call_v(*fnPtr, args2, strPtrTy);
      note_owned_result();   // 1-21: as above
      break;
    }
    case Bk::Copy: {
      if (items.size() < 3) break;
      ValueId a1 = C.val.count(items[1]) ? C.val[items[1]] : kNoValue;
      ValueId a2 = C.val.count(items[2]) ? C.val[items[2]] : kNoValue;
      if (a1 == kNoValue || a2 == kNoValue) break;
      if (preferStringViews ||
          (argTy && argTy->kind == ::bucle::sem::TypeKind::FixedString)) {
        const StringView view = make_string_view(C, argV, argTy);
        const std::string viewFn = rt::kViewCopy;
        if (!viewFn.empty() && view.data != kNoValue) {
          Type* ptrTy = C.B.typePtr(C.B.typeI8());
          Function* fnPtr = ensure_pure_fn(viewFn, ptrTy,
              {ptrTy, C.B.typeI64(), C.B.typeI64(), C.B.typeI64()});
          C.val[&node] = C.B.call_v(*fnPtr,
              {view.data, view.length, a1, a2}, ptrTy);
          note_owned_result();   // 1-21: a substring is a fresh +1
          break;
        }
      }
      const std::string fn = getFn("Copy");
      if (fn.empty()) break;
      auto* strPtrTy = C.B.typePtr(C.B.typeI8());
      Function* fnPtr = ensure_pure_fn(fn, strPtrTy,
                                   {strPtrTy, C.B.typeI64(), C.B.typeI64()});
      std::vector<ValueId> args3 = {argV, a1, a2};
      C.val[&node] = C.B.call_v(*fnPtr, args3, strPtrTy);
      note_owned_result();   // 1-21: as above
      break;
    }
    case Bk::Pos: {
      if (items.size() < 2) break;
      ValueId a1 = C.val.count(items[1]) ? C.val[items[1]] : kNoValue;
      if (a1 == kNoValue) break;
      const auto* a1Ty = resolved_type(C, items[1]);
      if (preferStringViews ||
          (argTy && argTy->kind == ::bucle::sem::TypeKind::FixedString) ||
          (a1Ty && a1Ty->kind == ::bucle::sem::TypeKind::FixedString)) {
        const StringView needle = make_string_view(C, argV, argTy);
        const StringView haystack = make_string_view(C, a1, a1Ty);
        const std::string viewFn = rt::kViewPos;
        if (!viewFn.empty() && needle.data != kNoValue && haystack.data != kNoValue) {
          Type* ptrTy = C.B.typePtr(C.B.typeI8());
          Function* fnPtr = ensure_pure_fn(viewFn, C.B.typeI64(),
              {ptrTy, C.B.typeI64(), ptrTy, C.B.typeI64()});
          C.val[&node] = C.B.call_v(*fnPtr,
              {needle.data, needle.length, haystack.data, haystack.length}, C.B.typeI64());
          break;
        }
      }
      const std::string fn = getFn("Pos");
      if (fn.empty()) break;
      auto* strPtrTy = C.B.typePtr(C.B.typeI8());
      Function* fnPtr = ensure_pure_fn(fn, C.B.typeI64(), {strPtrTy, strPtrTy});
      std::vector<ValueId> args2 = {argV, a1};
      C.val[&node] = C.B.call_v(*fnPtr, args2, C.B.typeI64());
      break;
    }
    case Bk::Insert: {
      // Insert(sub, s, pos): in-place; sub=items[0], s=items[1], pos=items[2].
      if (items.size() < 3) break;
      ValueId s   = C.val.count(items[1]) ? C.val[items[1]] : kNoValue;
      ValueId pos = C.val.count(items[2]) ? C.val[items[2]] : kNoValue;
      if (s == kNoValue || pos == kNoValue) break;
      const StringMutatorTarget byRef =
          resolve_string_mutator_target(C, s, resolved_type(C, items[1]));
      s = byRef.value;
      const auto* targetTy = byRef.type;
      const bool targetFixed = targetTy &&
          targetTy->kind == ::bucle::sem::TypeKind::FixedString;
      // A language whose default ARC string is null may provide ArcEnsure.
      // Materialize writable empty storage only when a mutating operation
      // actually needs it. Then make the payload this target's alone
      // (BUCHAR/1-57), and publish the handle back through the target's lvalue
      // address before calling the in-place runtime ABI.
      if (!targetFixed && targetTy &&
          targetTy->kind == ::bucle::sem::TypeKind::String) {
        const ValueId targetAddress = byRef.address != kNoValue
            ? byRef.address : string_target_address(C, items[1]);
        if (targetAddress != kNoValue) {
          Type* ptrTy = C.B.typePtr(C.B.typeI8());
          const std::string ensureFn = getFn("ArcEnsure");
          if (!ensureFn.empty()) {
            // Ensuring a null value allocates and registers the language's
            // string type, so this declaration must never carry the
            // pure/readnone claim.
            Function* ensure = ensure_fn(C, ensureFn, ptrTy, {ptrTy});
            s = C.B.call_v(*ensure, {s}, ptrTy);
          }
          s = make_arc_string_unique(C, s);
          C.B.store_ty(ptrTy, targetAddress, s);
          if (byRef.address == kNoValue) C.val[items[1]] = s;
        }
      }
      const std::string viewFn = targetFixed ? std::string(rt::kFixedInsert)
                                             : getFn("ArcInsert");
      if (!viewFn.empty() && ::bucle::sem::helpers::isStringLike(targetTy)) {
        StringView source = make_string_view(C, argV, argTy);
        if (targetTy->kind == ::bucle::sem::TypeKind::String) {
          const std::string reserveFn = getFn("ArcReserve");
          const StringView oldTarget = make_string_view(C, s, targetTy);
          if (!reserveFn.empty() && oldTarget.length != kNoValue) {
            Type* ptrTy = C.B.typePtr(C.B.typeI8());
            Function* reserve = ensure_pure_fn(reserveFn, ptrTy,
                {ptrTy, C.B.typeI64(), ptrTy});
            source.data = C.B.call_v(*reserve,
                {s, C.B.add_i64(oldTarget.length, source.length), source.data}, ptrTy);
          }
        }
        const MutableStringRef target = make_mutable_string_ref(C, s, targetTy);
        if (source.data != kNoValue && target.data != kNoValue) {
          Type* ptrTy = C.B.typePtr(C.B.typeI8());
          Function* fnPtr = ensure_pure_fn(viewFn, C.B.typeVoid(),
              {ptrTy, ptrTy, C.B.typeI64(), ptrTy, C.B.typeI64(), C.B.typeI64()});
          (void)C.B.call_v(*fnPtr,
              {target.data, target.lengthAddress, target.capacity,
               source.data, source.length, pos}, C.B.typeVoid());
          break;
        }
      }
      const std::string fn = getFn("Insert");
      if (fn.empty()) break;
      auto* strPtrTy = C.B.typePtr(C.B.typeI8());
      ValueId legacySource = argV;
      bool releaseLegacySource = false;
      if (argTy && argTy->kind == ::bucle::sem::TypeKind::FixedString) {
        Function* toArc = ensure_pure_fn(rt::kFixedToArc, strPtrTy, {strPtrTy});
        legacySource = C.B.call_v(*toArc, {argV}, strPtrTy);
        releaseLegacySource = true;
      }
      Function* fnPtr = ensure_pure_fn(fn, C.B.typeVoid(),
                                   {strPtrTy, strPtrTy, C.B.typeI64()});
      std::vector<ValueId> args3 = {legacySource, s, pos};
      (void)C.B.call_v(*fnPtr, args3, C.B.typeVoid());
      if (releaseLegacySource) C.B.arc_release(legacySource);
      break;
    }
    case Bk::Delete: {
      // Delete(s, pos, count): in-place; s=items[0], pos=items[1], count=items[2].
      if (items.size() < 3) break;
      ValueId pos   = C.val.count(items[1]) ? C.val[items[1]] : kNoValue;
      ValueId count = C.val.count(items[2]) ? C.val[items[2]] : kNoValue;
      if (pos == kNoValue || count == kNoValue) break;
      const StringMutatorTarget byRef =
          resolve_string_mutator_target(C, argV, argTy);
      argV = byRef.value;
      argTy = byRef.type;
      const bool argFixed = argTy &&
          argTy->kind == ::bucle::sem::TypeKind::FixedString;
      // BUCHAR/1-57: as `insert` does, make the payload this target's alone
      // and publish the handle back before writing it in place.
      if (!argFixed && argTy && argTy->kind == ::bucle::sem::TypeKind::String) {
        const ValueId targetAddress = byRef.address != kNoValue
            ? byRef.address : string_target_address(C, items[0]);
        if (targetAddress != kNoValue) {
          argV = make_arc_string_unique(C, argV);
          C.B.store_ty(C.B.typePtr(C.B.typeI8()), targetAddress, argV);
          if (byRef.address == kNoValue) C.val[items[0]] = argV;
        }
      }
      const std::string viewFn = argFixed ? std::string(rt::kFixedDelete)
                                          : getFn("ArcDelete");
      if (!viewFn.empty() && ::bucle::sem::helpers::isStringLike(argTy)) {
        const MutableStringRef target = make_mutable_string_ref(C, argV, argTy);
        if (target.data != kNoValue) {
          Type* ptrTy = C.B.typePtr(C.B.typeI8());
          Function* fnPtr = ensure_pure_fn(viewFn, C.B.typeVoid(),
              {ptrTy, ptrTy, C.B.typeI64(), C.B.typeI64(), C.B.typeI64()});
          (void)C.B.call_v(*fnPtr,
              {target.data, target.lengthAddress, target.capacity, pos, count},
              C.B.typeVoid());
          break;
        }
      }
      const std::string fn = getFn("Delete");
      if (fn.empty()) break;
      auto* strPtrTy = C.B.typePtr(C.B.typeI8());
      Function* fnPtr = ensure_pure_fn(fn, C.B.typeVoid(),
                                   {strPtrTy, C.B.typeI64(), C.B.typeI64()});
      std::vector<ValueId> args3 = {argV, pos, count};
      (void)C.B.call_v(*fnPtr, args3, C.B.typeVoid());
      break;
    }
    case Bk::Write:
    case Bk::Print: {
      // print(v, ...): variadic when "PrintNoEol" key is present; single-arg legacy otherwise.
      // Variadic path: space-separated args, newline at end (Python default A1/B1).
      // Single-arg path: backward-compatible with PASCALLI/BUBAS (no "PrintNoEol" key).
      //
      // BUCHAR/1-102 (DG-1-102-A): Write is the variadic path without the line
      // end. PASCALLI's write never reaches this dispatch - impl_lower_call_stmt
      // lowers it through its own per-type writers - and the single-argument
      // path ends the line, so a language that names no "PrintNoEol" writer
      // gets nothing here for Write rather than a Print.
      const bool endsLine = builtin == Bk::Print;
      if (!endsLine && getFn("PrintNoEol").empty()) break;
      if (!getFn("PrintNoEol").empty()) {
        for (std::size_t i = 0; i < items.size(); ++i) {
          const auto* item_i = items[i];
          ValueId v_i = C.val.count(item_i) ? C.val[item_i] : kNoValue;
          if (i > 0) {
            const std::string sepFn = getFn("PrintSep");
            if (!sepFn.empty()) {
              Function* sf = ensure_pure_fn(sepFn, C.B.typeVoid(), {});
              (void)C.B.call_v(*sf, {}, C.B.typeVoid());
            }
          }
          const auto* ty_i    = resolved_type(C, item_i);
          const bool isReal_i = ty_i && ty_i->kind == ::bucle::sem::TypeKind::Real;
          const bool isBool_i = ty_i && ty_i->kind == ::bucle::sem::TypeKind::Boolean;
          const bool isStr_i  = ty_i && ty_i->kind == ::bucle::sem::TypeKind::String;
          const bool isFixed_i = ty_i && ty_i->kind == ::bucle::sem::TypeKind::FixedString;
          const bool isQty_i  = ty_i && ty_i->kind == ::bucle::sem::TypeKind::PhysicalQuantity;
          const bool isComplex_i = ty_i && ty_i->kind == ::bucle::sem::TypeKind::Complex;
          // BUCHAR/5-38: an arbitrary-precision integer prints through the
          // language's writer for its handle (Tier B), never the i64 one.
          const bool isBigInt_i = ty_i && ty_i->kind == ::bucle::sem::TypeKind::BigInt;
          // BUCHAR/1-38: a character prints as the character. Without this arm
          // it takes the integer writer below and prints its code point, which
          // is exactly what `for c in s` used to do before `char` existed.
          const bool isChar_i = ty_i && ty_i->kind == ::bucle::sem::TypeKind::Char;
          // BUCHAR/1-52 (DG-1-52-C): an unsigned 64-bit value prints through
          // BUCLE's own writer rather than the language's signed one.
          const bool isU64_i = impl_is_unsigned_wide(C, ty_i);
          const bool isTaggedUnion_i =
              ty_i && ty_i->kind == ::bucle::sem::TypeKind::TaggedUnion;
          if (isTaggedUnion_i) {
            const std::string taggedFn = getFn("PrintTaggedUnionNoEol");
            ValueId address = kNoValue;
            auto addressIt = C.addr.find(item_i);
            if (addressIt != C.addr.end()) address = addressIt->second;
            if (address == kNoValue) {
              const auto* symbol = resolved_symbol(C, item_i);
              if (symbol) address = slot_for(C, symbol);
            }
            if (address == kNoValue) address = v_i;
            if (!taggedFn.empty() && address != kNoValue) {
              auto* ptrTy = C.B.typePtr(C.B.typeI8());
              Function* tagged = ensure_pure_fn(
                  taggedFn, C.B.typeVoid(), {ptrTy});
              (void)C.B.call_v(*tagged, {address}, C.B.typeVoid());
            }
            continue;
          }
          if (isQty_i && v_i != kNoValue) {
            // Print quantity with unit using noeol variant — PrintNewline follows.
            const std::string qfn = getFn("PrintQuantityNoEol");
            if (!qfn.empty()) {
              auto* strPtrTy = C.B.typePtr(C.B.typeI8());
              // Check for a rebase unit-name override first.
              std::string unitName;
              if (C.S) {
                auto symIt = C.S->resolvedSymbol.find(item_i);
                if (symIt != C.S->resolvedSymbol.end() && symIt->second) {
                  auto ovIt = C.unitNameOverrides.find(symIt->second);
                  if (ovIt != C.unitNameOverrides.end()) unitName = ovIt->second;
                }
              }
              if (unitName.empty())
                unitName = ty_i->canonicalName.empty() ? ty_i->name : ty_i->canonicalName;
              // Resolve abstract dim name (e.g. "force") to canonical display unit
              // (e.g. "newton") so print shows the concrete unit. The type's
              // vector selects the system whose `force` it is.
              if (C.S) {
                if (const auto* dim = C.S->findDimension(unitName, ty_i->dimVec))
                  unitName = dim->canonicalUnit;
              }
              // Unnamed compound type: strip the internal "quantity[...]" wrapper
              // and display the base-dimension formula (e.g. "kilogram*second^-2").
              if (unitName.size() > 9 &&
                  unitName.compare(0, 9, "quantity[") == 0 && unitName.back() == ']')
                unitName = unitName.substr(9, unitName.size() - 10);
              ValueId unitStr = C.B.const_cstr(unitName);
              Function* qf = ensure_pure_fn(qfn, C.B.typeVoid(), {C.B.typeF64(), strPtrTy});
              (void)C.B.call_v(*qf, {v_i, unitStr}, C.B.typeVoid());
            }
            continue;
          }
          // BUCHAR/1-3B: a complex prints through a two-component helper whose
          // name the language supplies (Tier B) — core knows the shape of the
          // call, never the format of the output. The components are handed
          // over as two plain f64s rather than as the struct: this crosses a C
          // ABI boundary, where by-value aggregate passing is exactly the
          // fragile part, and the phase makes no C ABI promise about the pair.
          // BIR has no `extractvalue`, so the value round-trips through a
          // temporary — the same memory-oriented idiom construction uses.
          if (isComplex_i && v_i != kNoValue) {
            const std::string cfn = getFn("PrintComplexNoEol");
            if (!cfn.empty()) {
              ::bucle::bir::Type* f64Ty  = C.B.typeF64();
              ::bucle::bir::Type* cplxTy = bir_type(C, ty_i);
              ValueId tmp = C.B.alloca_ty(cplxTy);
              C.B.store_ty(cplxTy, tmp, v_i);
              ValueId reV = C.B.load_ty(f64Ty, C.B.gep_struct(cplxTy, tmp, 0));
              ValueId imV = C.B.load_ty(f64Ty, C.B.gep_struct(cplxTy, tmp, 1));
              Function* cf =
                  ensure_pure_fn(cfn, C.B.typeVoid(), {f64Ty, f64Ty});
              (void)C.B.call_v(*cf, {reV, imV}, C.B.typeVoid());
            }
            continue;
          }
          // FixedString prints through its borrowed address (the inline
          // aggregate's payload is NUL-terminated). Its writer is BUCLE's, like
          // the layout it reads (BUCLE/RUNTIME-4); the scalar writers below stay
          // language-supplied, because how a language spells a number is its own
          // business.
          const std::string charFn = isChar_i ? getFn("PrintCharNoEol")
                                              : std::string();
          const std::string fn_noeol = isReal_i  ? getFn("PrintF64NoEol")
                                      : isBool_i  ? getFn("PrintBoolNoEol")
                                      : isStr_i   ? getFn("PrintStringNoEol")
                                      : isBigInt_i ? getFn("PrintBigIntNoEol")
                                      : isFixed_i ? std::string(rt::kFixedPrint)
                                      : isU64_i   ? std::string(rt::kPrintU64)
                                      // A language that spells `char` but names
                                      // no writer for it falls back to the
                                      // integer one rather than printing
                                      // nothing — the same Tier-B courtesy the
                                      // other rows get from an empty name.
                                      : isChar_i && !charFn.empty() ? charFn
                                      : getFn("PrintNoEol");
          if (!fn_noeol.empty() && v_i != kNoValue) {
            ::bucle::bir::Type* birTy_i =
                isReal_i  ? C.B.typeF64()
              : isBool_i  ? C.B.typeI1()
              : isStr_i   ? C.B.typePtr(C.B.typeI8())
              : isBigInt_i ? C.B.typePtr(C.B.typeI8())
              : isFixed_i ? C.B.typePtr(C.B.typeI8())
              : C.B.typeI64();
            Function* pf = ensure_pure_fn(fn_noeol, C.B.typeVoid(), {birTy_i});
            (void)C.B.call_v(*pf, {v_i}, C.B.typeVoid());
          }
        }
        const std::string nlFn = endsLine ? getFn("PrintNewline") : std::string();
        if (!nlFn.empty()) {
          Function* nl = ensure_pure_fn(nlFn, C.B.typeVoid(), {});
          (void)C.B.call_v(*nl, {}, C.B.typeVoid());
        }
      } else {
        // Legacy single-arg path.
        const bool isStr = argTy && argTy->kind == ::bucle::sem::TypeKind::String;
        const bool isQty = argTy && argTy->kind == ::bucle::sem::TypeKind::PhysicalQuantity;
        if (isQty) {
          const std::string qfn = getFn("PrintQuantity");
          if (!qfn.empty()) {
            auto* strPtrTy = C.B.typePtr(C.B.typeI8());
            // Check for a rebase unit-name override.
            std::string unitName;
            if (C.S) {
              auto symIt = C.S->resolvedSymbol.find(arg0);
              if (symIt != C.S->resolvedSymbol.end() && symIt->second) {
                auto ovIt = C.unitNameOverrides.find(symIt->second);
                if (ovIt != C.unitNameOverrides.end()) unitName = ovIt->second;
              }
            }
            if (unitName.empty())
              unitName = argTy->canonicalName.empty() ? argTy->name : argTy->canonicalName;
            // Resolve abstract dim name (e.g. "force") to canonical display unit
            // (e.g. "newton") so print shows the concrete unit. The type's
            // vector selects the system whose `force` it is.
            if (C.S) {
              if (const auto* dim = C.S->findDimension(unitName, argTy->dimVec))
                unitName = dim->canonicalUnit;
            }
            // Unnamed compound type: strip the internal "quantity[...]" wrapper
            // and display the base-dimension formula (e.g. "kilogram*second^-2").
            if (unitName.size() > 9 &&
                unitName.compare(0, 9, "quantity[") == 0 && unitName.back() == ']')
              unitName = unitName.substr(9, unitName.size() - 10);
            ValueId unitStr = C.B.const_cstr(unitName);
            Function* qf = ensure_pure_fn(qfn, C.B.typeVoid(), {C.B.typeF64(), strPtrTy});
            (void)C.B.call_v(*qf, {argV, unitStr}, C.B.typeVoid());
          }
          break;
        }
        const std::string fn = isReal ? getFn("PrintF64")
                             : isBool ? getFn("PrintBool")
                             : isStr  ? getFn("PrintString")
                             : getFn("Print");
        if (fn.empty()) break;
        ::bucle::bir::Type* argBirTy =
            isReal ? C.B.typeF64()
          : isBool ? C.B.typeI1()
          : isStr  ? C.B.typePtr(C.B.typeI8())
          : C.B.typeI64();
        Function* fnPtr = ensure_pure_fn(fn, C.B.typeVoid(), {argBirTy});
        (void)C.B.call_v(*fnPtr, {argV}, C.B.typeVoid());
      }
      break;
    }
    case Bk::CastInt: {
      // Dispatch on the argument exactly as CastFloat does above. The runtime
      // helper parses a *string*; a numeric argument is a conversion and must
      // not be routed through it. Only `int(input())` was ever exercised, so the
      // string signature looked unconditional and `int(3.7)` emitted a call to
      // the parser with an f64 operand and died in IR verification.
      //
      // BUCHAR/1-12 (DG-INIT-C) makes this load-bearing rather than cosmetic:
      // narrowing is now spelled `int(...)`, so this is the only way to write
      // what the language asks for. A PhysicalQuantity is f64-represented, so it
      // truncates like any real.
      if (isReal || (argTy
          && argTy->kind == ::bucle::sem::TypeKind::PhysicalQuantity)) {
        C.val[&node] = C.B.fptosi(argV);
        break;
      }
      if (argTy && (argTy->kind == ::bucle::sem::TypeKind::Integer
                 || argTy->kind == ::bucle::sem::TypeKind::Longword
                 || argTy->kind == ::bucle::sem::TypeKind::Byte
                 || argTy->kind == ::bucle::sem::TypeKind::Shortint
                 || argTy->kind == ::bucle::sem::TypeKind::Word)) {
        C.val[&node] = argV;   // already an i64 in this representation
        break;
      }
      if (isBool) {
        C.val[&node] = C.B.widen_int(argV, /*isUnsigned=*/true);
        break;
      }
      const std::string fn = getFn("CastInt");
      if (fn.empty()) break;
      auto* strPtrTy = C.B.typePtr(C.B.typeI8());
      Function* fnPtr = ensure_pure_fn(fn, C.B.typeI64(), {strPtrTy});
      C.val[&node] = C.B.call(*fnPtr, {argV}, C.B.typeI64());
      break;
    }
    case Bk::CastFloat: {
      // Dispatch on the argument, as the CastStr arm below already does. The
      // runtime helper parses a *string*; a numeric argument is a widening
      // conversion and must not be routed through it. Without this,
      // `float(n - 1)` on an integer emitted a call to the string helper with an
      // i64 operand and died in IR verification — only `float(input())` was ever
      // exercised, so the string signature looked unconditional.
      // A PhysicalQuantity is represented as f64 too, so it needs no conversion
      // (float(q) drops the dimension, which is the point of writing it).
      if (isReal || (argTy
          && argTy->kind == ::bucle::sem::TypeKind::PhysicalQuantity)) {
        C.val[&node] = argV;
        break;
      }
      if (argTy && (argTy->kind == ::bucle::sem::TypeKind::Integer
                 || argTy->kind == ::bucle::sem::TypeKind::Longword
                 || argTy->kind == ::bucle::sem::TypeKind::Boolean)) {
        C.val[&node] = impl_int_to_f64(C, argTy, argV);
        break;
      }
      const std::string fn = getFn("CastFloat");
      if (fn.empty()) break;
      auto* strPtrTy = C.B.typePtr(C.B.typeI8());
      Function* fnPtr = ensure_pure_fn(fn, C.B.typeF64(), {strPtrTy});
      C.val[&node] = C.B.call(*fnPtr, {argV}, C.B.typeF64());
      break;
    }
    case Bk::CastStr: {
      // str(int), str(float), or str(bool) → ARC-managed string pointer.
      // Dispatch to language-supplied keyed variants; fall back to "CastStr"
      // only when the selected variant is not configured separately.
      auto* strPtrTy = C.B.typePtr(C.B.typeI8());
      // BUCHAR/1-38: `str(c)` is the one-character string, not the decimal of
      // its code point — `ord(c)` is how a program asks for that number. A char
      // is Integer by `domainOf`, so without this arm it would take the
      // integer cast below and `str('A')` would answer "65". It concatenates
      // the one-byte view onto an empty one rather than calling a kernel of its
      // own, because the view concat already returns exactly the owned +1 this
      // case has to produce.
      if (argTy && argTy->kind == ::bucle::sem::TypeKind::Char) {
        const StringView charView = make_char_view(C, argV);
        if (charView.data != kNoValue) {
          Function* concatFn = ensure_fn(C, rt::kViewConcat, strPtrTy,
              {strPtrTy, C.B.typeI64(), strPtrTy, C.B.typeI64()});
          C.val[&node] = C.B.call_v(*concatFn,
              {charView.data, charView.length,
               C.B.const_cstr(""), C.B.const_i64(0)}, strPtrTy);
          note_owned_result();
        }
        break;
      }
      const std::string dispatchKey = isBool ? "CastStrBool"
          : isReal ? "CastStrF64" : "CastStrI64";
      // BUCHAR/1-52 (DG-1-52-C): an unsigned 64-bit value takes BUCLE's own
      // conversion, which spells it unsigned and builds the language's string
      // through the ARC adapter.
      const std::string fn = [&]() {
        if (impl_is_unsigned_wide(C, argTy)) return std::string(rt::kStringFromU64);
        const std::string keyed = getFn(dispatchKey);
        return keyed.empty() ? getFn("CastStr") : keyed;
      }();
      if (fn.empty()) break;
      Type* argBirTy = isBool ? C.B.typeI1()
          : isReal ? C.B.typeF64() : C.B.typeI64();
      Function* fnPtr = ensure_pure_fn(fn, strPtrTy, {argBirTy});
      C.val[&node] = C.B.call(*fnPtr, {argV}, strPtrTy);
      note_owned_result();   // 1-21: str(x) materializes a fresh string
      break;
    }
    case Bk::CastBool: {
      // bool(x) → i1. If a runtime function is keyed, call it; otherwise inline.
      const std::string fn = getFn("CastBool");
      if (!fn.empty()) {
        Type* argBirTy = isReal ? C.B.typeF64() : C.B.typeI64();
        Function* fnPtr = ensure_pure_fn(fn, C.B.typeI1(), {argBirTy});
        C.val[&node] = C.B.call(*fnPtr, {argV}, C.B.typeI1());
      } else {
        if (isReal)
          C.val[&node] = C.B.fcmp_f64(ICmpPred::NE, argV, C.B.const_f64(0.0));
        else
          C.val[&node] = C.B.icmp_i64(ICmpPred::NE, argV, C.B.const_i64(0));
      }
      break;
    }
    default: break;
  }
}

void impl_emit_call(LoweringContext& C,
                    const ::bucle::ast::BaseASTNode& node,
                    const std::string& calleeField,
                    const std::string& argumentsField,
                    const std::vector<std::pair<std::string, std::string>>& builtinFns,
                    const std::vector<std::string>& pureFns,
                    bool preferStringViews,
                    bool addressInlineAggregateArgs,
                    bool arcOwnedResults) {
  // Builtin function calls dispatched by BuiltinKind or by canonical name.
  // Arguments are already evaluated post-order before this function is invoked.
  if (C.S) {
    auto rcIt = C.S->resolvedCall.find(&node);
    if (rcIt != C.S->resolvedCall.end()) {
      if (rcIt->second.builtin != ::bucle::sem::BuiltinKind::None) {
        emit_std_function(C, node, rcIt->second.builtin, argumentsField, builtinFns,
                          pureFns, preferStringViews, arcOwnedResults);
        return;
      }
    }
  }

  const auto* calleeNode = child_field(node, calleeField);
  const auto* sym = resolved_symbol(C, calleeNode);
  std::string calleeName = callee_name_text(calleeNode);
  if (!sym && calleeNode) {
    // Callee was excluded from name-binding (e.g. role="func_callee") so
    // resolvedSymbol is unset.  Fall back to matching by name in symToFn.
    if (!calleeName.empty()) {
      for (const auto& [s, fn] : C.symToFn) {
        if (s && s->name == calleeName) { sym = s; break; }
      }
    }
  }
  // BUCLE/CALLBIND-1: a callee neither semantics nor the name scan could name is
  // an unresolved call, and SG1 puts that diagnosis in semantics. Returning
  // here emitted nothing and said nothing — the caller kept its shape, lost its
  // call, and returned whatever its uninitialised result slot held.
  if (!sym) {
    set_lower_error(C, calleeNode ? calleeNode : &node,
        "internal: call to '"
        + (calleeName.empty() ? std::string("<unnamed callee>") : calleeName)
        + "' has no resolved subprogram symbol");
    return;
  }

  impl_emit_resolved_call(
      C, node, sym, argumentsField, addressInlineAggregateArgs,
      arcOwnedResults);
}

void impl_emit_resolved_call(
    LoweringContext& C,
    const ::bucle::ast::BaseASTNode& node,
    const ::bucle::sem::Symbol* sym,
    const std::string& argumentsField,
    bool addressInlineAggregateArgs,
    bool arcOwnedResults) {
  if (!sym) return;

  // An ARC-owning result, pointer or hidden destination, is registered as a
  // statement temporary by note_owned_call_result / note_owned_sret_result.

  // Indirect call through a function variable or parameter in expression context.
  if ((sym->kind == ::bucle::sem::SymbolKind::Variable ||
       sym->kind == ::bucle::sem::SymbolKind::Parameter) && sym->declaredType &&
      sym->declaredType->kind == ::bucle::sem::TypeKind::Function) {
    ensure_slot(C, sym);
    ValueId slot = slot_for(C, sym);
    if (slot == kNoValue) return;
    Type* fnPtrTy = callable_type(C, sym->declaredType,
                                  addressInlineAggregateArgs);
    ValueId fnPtr = C.B.load_ty(fnPtrTy, slot);
    Type* fnTy = (fnPtrTy && fnPtrTy->kind == TypeKind::Ptr && !fnPtrTy->params.empty())
                 ? fnPtrTy->params[0] : nullptr;
    if (!fnTy || fnTy->kind != TypeKind::Function) return;
    const auto* argsHead = child_field(node, argumentsField);
    std::vector<CharArgWriteBack> writeBacks;
    auto callArgs = collect_call_args(C, argsHead, sym, writeBacks, false,
                                      addressInlineAggregateArgs);
    const auto* retSemTy = !sym->declaredType->params.empty()
        ? sym->declaredType->params[0] : nullptr;
    if (retSemTy && (returns_through_hidden_dest(retSemTy)
                     || retSemTy->kind == ::bucle::sem::TypeKind::StaticArray
                     || retSemTy->kind == ::bucle::sem::TypeKind::TaggedUnion)) {
      ValueId dest = C.B.alloca_ty(inline_storage_type(C, retSemTy));
      callArgs.insert(callArgs.begin(), dest);
      (void)C.B.call_indirect_v(fnTy, fnPtr, callArgs);
      C.val[&node] = dest;
      C.addr[&node] = dest;
      note_owned_sret_result(C, retSemTy, dest, arcOwnedResults);
    } else {
      C.val[&node] = C.B.call_indirect_v(fnTy, fnPtr, callArgs);
      note_owned_call_result(C, node, retSemTy, arcOwnedResults);
    }
    write_back_char_args(C, writeBacks);
    return;
  }

  // BUCLE/CALLBIND-1: the callee is a subprogram semantics resolved, so a
  // missing BIR function means lowering never declared it. Before the
  // declaration pre-pass that was the ordinary consequence of calling a
  // subprogram declared further down the file, and it emitted nothing at all.
  auto fnIt = C.symToFn.find(sym);
  if (fnIt == C.symToFn.end()) {
    set_lower_error(C, &node,
        "internal: no BIR function was declared for subprogram '"
        + sym->name + "' before a call to it was lowered");
    return;
  }

  const auto* argsHead = child_field(node, argumentsField);
  std::vector<CharArgWriteBack> writeBacks;
  auto callArgs = collect_call_args(C, argsHead, sym, writeBacks, false,
                                    addressInlineAggregateArgs);
  const auto* retSemTy = resolved_type(C, &node);

  // FS-7: a fixed-string return uses a hidden caller-provided destination
  // (sret-style) — the inline aggregate is never returned in registers.
  // Allocate the destination here, pass its address as the leading argument,
  // and expose that address as the call's (address-only) result value. This
  // mirrors the callee ABI built in the function-decl lowering.
  //
  // A static-array return takes the same route, for that reason and a sharper
  // one: bir_type decays a static array to a pointer, so returning one by value
  // returned the address of the callee's own alloca. That is dangling the
  // moment the callee returns, and only appeared to work while no optimisation
  // pass ran — it produced garbage as soon as one did.
  if (retSemTy && (returns_through_hidden_dest(retSemTy) ||
                   retSemTy->kind == ::bucle::sem::TypeKind::StaticArray ||
                   retSemTy->kind == ::bucle::sem::TypeKind::TaggedUnion)) {
    // inline_storage_type reserves the whole aggregate footprint. Plain bir_type
    // would decay a static array to a single pointer and under-allocate the
    // destination to one element's width.
    Type* aggTy = inline_storage_type(C, retSemTy);
    ValueId dest = C.B.alloca_ty(aggTy);
    callArgs.insert(callArgs.begin(), dest);
    (void)C.B.call_v(*fnIt->second, callArgs, C.B.typeVoid());
    C.val[&node] = dest;
    C.addr[&node] = dest;
    note_owned_sret_result(C, retSemTy, dest, arcOwnedResults);
    write_back_char_args(C, writeBacks);
    return;
  }

  C.val[&node] = C.B.call_v(*fnIt->second, callArgs, bir_type(C, retSemTy));
  note_owned_call_result(C, node, retSemTy, arcOwnedResults);
  write_back_char_args(C, writeBacks);
}

void impl_lower_array_access(LoweringContext& C,
                             const ::bucle::ast::BaseASTNode& node,
                             const std::string& varField,
                             const std::string& indexField,
                             const std::string& roleField,
                             long long stringIndexBase) {
  const auto* varNode = child_field(node, varField);
  // PASCALLI/SEM-FIX-2 (DG-SEM-FIX-2-A): a base semantics bound as a call -
  // `Pair[2]` outside Pair's body, `h[2]` of a function value - was called where
  // it was lowered, and published its result as a nested access publishes its
  // address; the result is what is indexed. Before, the function's own slot was
  // looked for, and a constant 0 stood for the element.
  const auto* callee = bound_call_callee(C, varNode);
  const auto* sym = varNode && !callee ? resolved_symbol(C, varNode) : nullptr;

  // PASCALLI/SEM-FIX-1B: `F[i] := v` inside F's own body subscripts the function
  // result, exactly as `F := v` assigns it whole. impl_lower_assign already knows
  // that a Function symbol on the left means C.resultSlot; the subscript position
  // had no such arm, so `arrTy` was the Function type, the guard below rejected
  // it, and every element write was dropped with nothing reported. The symbol's
  // type is the Function type, not the result, which is why the result type is
  // taken from the frame. (BUCLE/ARC-FIX-2: semantics now types the access
  // itself as the result's element, which the assignment's store relies on.)
  const auto fnIt = sym ? C.symToFn.find(sym) : C.symToFn.end();
  const bool resultVar =
      sym && sym->kind == ::bucle::sem::SymbolKind::Function &&
      C.resultSlot != kNoValue && fnIt != C.symToFn.end() &&
      fnIt->second == C.currentFn;

  // For nested access, varNode is an inner ArrayAccessASTNode with no symbol.
  // Fall back to its semantic type.
  const auto* calleeTy = callee ? callee->declaredType : nullptr;
  const auto* arrTy = resultVar ? C.resultType
                    : callee    ? (calleeTy && !calleeTy->params.empty()
                                       ? calleeTy->params.front() : nullptr)
                    : sym       ? sym->declaredType
                                : resolved_type(C, varNode);

  // PASCALLI/STR-PLUS (DG-STR-PLUS-A/B): one byte of a string, through the
  // checked kernel. The base is where the string lives - a handle slot, or a
  // fixed string's own storage - found as an array's base is below. A read
  // loads the byte here; a write is recorded for impl_lower_assign, which
  // stores it once the right side is known.
  if (::bucle::sem::helpers::isStringLike(arrTy)) {
    ValueId strAddr = kNoValue;
    if (resultVar) {
      strAddr = C.resultSlot;
    } else if (sym) {
      ensure_slot(C, sym);
      strAddr = slot_for(C, sym);
    } else if (varNode) {
      auto addrIt = C.addr.find(varNode);
      if (addrIt != C.addr.end()) {
        strAddr = addrIt->second;
      } else if (callee && C.val.count(varNode) && C.currentFn) {
        // A called base's string result is a handle, not a place one lives
        // in; the kernel reads it through a slot, as it reads a variable.
        Type* handleTy = C.B.typePtr(C.B.typeI8());
        strAddr = C.B.alloca_ty_hoisted(
            handleTy, &C.currentFn->blocks.front(), C.allocaInsertIdx);
        C.B.store_ty(handleTy, strAddr, C.val[varNode]);
      }
    }
    const auto* indexNode = child_field(node, indexField);
    if (indexNode && !C.val.count(indexNode) && C.lowerExprCallback)
      C.lowerExprCallback(indexNode);
    const ValueId index = (indexNode && C.val.count(indexNode))
                              ? C.val[indexNode] : kNoValue;
    if (strAddr == kNoValue || index == kNoValue) return;

    // Recorded in every role, as an array element's address is below: `Read`
    // stores through an argument that its grammar position calls a value.
    C.stringIndexTargets[&node] =
        StringIndexTarget{strAddr, arrTy, index, stringIndexBase};
    std::string role;
    node.getFieldStr(roleField, role);
    if (role == "array_assignment_lhs") return;
    Type* ptrTy = C.B.typePtr(C.B.typeI8());
    const ValueId str =
        arrTy->kind == ::bucle::sem::TypeKind::FixedString
            ? strAddr : C.B.load_ty(ptrTy, strAddr);
    const StringView view = make_string_view(C, str, arrTy);
    if (view.data == kNoValue) return;
    Function* read = ensure_fn(C, rt::kViewIndex, C.B.typeI64(),
        {ptrTy, C.B.typeI64(), C.B.typeI64(), C.B.typeI64()});
    C.val[&node] = C.B.call(*read,
        {view.data, view.length, index, C.B.const_i64(stringIndexBase)},
        C.B.typeI64());
    return;
  }

  if (!arrTy || arrTy->kind != ::bucle::sem::TypeKind::Array || !arrTy->elementType) {
    C.val[&node] = C.B.const_i64(0);
    return;
  }

  // Base pointer: symbol slot for a plain variable, or the address computed
  // by the inner subscript for a nested ArrayAccessASTNode.
  ValueId basePtr = kNoValue;
  if (resultVar) {
    basePtr = C.resultSlot;
  } else if (sym) {
    ensure_slot(C, sym);
    basePtr = slot_for(C, sym);
  } else if (varNode) {
    auto addrIt = C.addr.find(varNode);
    if (addrIt != C.addr.end()) basePtr = addrIt->second;
  }
  if (basePtr == kNoValue) { C.val[&node] = C.B.const_i64(0); return; }

  const auto* indexNode = child_field(node, indexField);
  if (indexNode && C.lowerExprCallback) C.lowerExprCallback(indexNode);
  ValueId indexVal = (indexNode && C.val.count(indexNode))
                     ? C.val[indexNode] : C.B.const_i64(0);

  // Stride: for multi-dim arrays, the outer subscript must step by the product
  // of all inner dimension sizes.  For a[1..3] of a[1..4] of integer:
  //   outer stride = 4 (inner count), inner stride = 1.
  long long stride = 1;
  const ::bucle::sem::Type* innerTy = arrTy->elementType;
  while (innerTy && innerTy->kind == ::bucle::sem::TypeKind::Array) {
    stride *= innerTy->highBound - innerTy->lowBound + 1;
    innerTy = innerTy->elementType;
  }

  // PASCALLI/ARRAY-BOUNDS: the index as its zero-based offset, through the
  // bounds check. Before, the offset was bare, so `a[i]` with `i = 7` of an
  // `array[1..3]` read and wrote past the array. An index semantics knows is
  // inside (it refused one outside), and a subrange index whose range lies
  // inside the bounds, need no check.
  const long long low = arrTy->lowBound;
  const long long high = arrTy->highBound;
  const auto* indexTy = resolved_type(C, indexNode);
  std::int64_t knownIndex = 0;
  const bool provenInside =
      (indexTy && indexTy->kind == ::bucle::sem::TypeKind::Subrange &&
       indexTy->subrangeLow >= low && indexTy->subrangeHigh <= high) ||
      (indexNode && C.S &&
       ::bucle::sem::helpers::evaluateIntegerConstant(indexNode, *C.S,
                                                      knownIndex));
  ValueId adjustedIdx = kNoValue;
  if (provenInside) {
    adjustedIdx = (low == 0) ? indexVal
                             : C.B.sub_i64(indexVal, C.B.const_i64(low));
  } else {
    auto* i64Ty = C.B.typeI64();
    Function* check =
        ensure_fn(C, rt::kArrayIndex, i64Ty, {i64Ty, i64Ty, i64Ty});
    adjustedIdx = C.B.call(*check,
        {indexVal, C.B.const_i64(low), C.B.const_i64(high - low + 1)}, i64Ty);
  }
  ValueId offset = (stride == 1) ? adjustedIdx
                                  : C.B.mul_i64(adjustedIdx, C.B.const_i64(stride));

  // PASCALLI/FIELD-INDEX: the step is the element's inline footprint, as the
  // storage was reserved; a set element's value type is a pointer, not its words.
  Type* elemBirTy = bir_type(C, innerTy);
  ValueId elemPtr = C.B.gep(bir_type_inline(C, innerTy), basePtr, offset);

  // Always record the element address so outer subscripts can use it as base.
  C.addr[&node] = elemPtr;
  C.borrowedStorage.insert(&node);

  std::string role;
  node.getFieldStr(roleField, role);
  if (role != "array_assignment_lhs") {
    // Load scalar value only; intermediate array-typed subscripts carry no value.
    if (!arrTy->elementType ||
        arrTy->elementType->kind != ::bucle::sem::TypeKind::Array) {
      // A set's value is its word array's address, as a set variable's is.
      C.val[&node] = innerTy &&
          (innerTy->kind == ::bucle::sem::TypeKind::FixedString ||
           innerTy->kind == ::bucle::sem::TypeKind::Set)
              ? elemPtr : C.B.load_ty(elemBirTy, elemPtr);
    }
  }
}

void impl_lower_field_access(LoweringContext& C,
                             const ::bucle::ast::BaseASTNode& node,
                             const std::string& varField,
                             const std::string& fieldNameField,
                             const std::string& roleField) {
  const auto* varNode = child_field(node, varField);
  // PASCALLI/FIELD-INDEX: a function named as the base, as `F[i]` is in
  // impl_lower_array_access - its own result inside its body, where `F.x := v`
  // stored nothing before, and outside it a call semantics bound, whose result
  // the field is read from.
  const auto* callee = bound_call_callee(C, varNode);
  const auto* sym     = varNode && !callee ? resolved_symbol(C, varNode) : nullptr;
  const auto fnIt = sym ? C.symToFn.find(sym) : C.symToFn.end();
  const bool resultVar =
      sym && sym->kind == ::bucle::sem::SymbolKind::Function &&
      C.resultSlot != kNoValue && fnIt != C.symToFn.end() &&
      fnIt->second == C.currentFn;
  // For chained access (p.inner.x), varNode is an inner FieldAccessASTNode — no symbol.
  const auto* calleeTy = callee ? callee->declaredType : nullptr;
  const auto* recTy = resultVar ? C.resultType
                    : callee    ? (calleeTy && !calleeTy->params.empty()
                                       ? calleeTy->params.front() : nullptr)
                    : sym       ? sym->declaredType
                                : resolved_type(C, varNode);

  if (!recTy || recTy->kind != ::bucle::sem::TypeKind::Record) {
    C.val[&node] = C.B.const_i64(0);
    return;
  }

  // Base pointer: symbol slot for a plain variable, or address from inner field access.
  ValueId basePtr = kNoValue;
  if (resultVar) {
    basePtr = C.resultSlot;
  } else if (sym) {
    ensure_slot(C, sym);
    basePtr = slot_for(C, sym);
  } else if (varNode) {
    auto addrIt = C.addr.find(varNode);
    if (addrIt != C.addr.end()) basePtr = addrIt->second;
    // A called record result comes back as a value, not a place; the field is
    // read from a copy of it, as a called string base is indexed through a slot.
    if (basePtr == kNoValue && callee && C.val.count(varNode)) {
      Type* recBirTy = bir_type(C, recTy);
      basePtr = C.currentFn
          ? C.B.alloca_ty_hoisted(recBirTy, &C.currentFn->blocks.front(),
                                  C.allocaInsertIdx)
          : C.B.alloca_ty(recBirTy);
      C.B.store_ty(recBirTy, basePtr, C.val[varNode]);
      // The copy now holds the result's references and nothing names it, so
      // it is drained with the statement, as a hidden destination is.
      if (::bucle::sem::helpers::transitivelyOwnsArc(recTy))
        C.noteArcAggregateTemp(basePtr, recTy);
    }
  }
  if (basePtr == kNoValue) { C.val[&node] = C.B.const_i64(0); return; }

  // Resolve field name from the FIELD_NAME identifier child.
  const auto* fieldNameNode = child_field(node, fieldNameField);
  std::string fieldName;
  if (fieldNameNode) {
    if (!fieldNameNode->getField("identifier", fieldName))
      fieldNameNode->getField("text", fieldName);
  }

  // Linear scan for field index (correct for typical Pascal record field counts).
  int fieldIdx = -1;
  for (std::size_t i = 0; i < recTy->fieldNames.size(); ++i) {
    if (recTy->fieldNames[i] == fieldName) { fieldIdx = static_cast<int>(i); break; }
  }
  if (fieldIdx < 0) { C.val[&node] = C.B.const_i64(0); return; }

  // Emit struct GEP; record the field address for chaining and for lower_assign.
  Type* structBirTy = bir_type(C, recTy);
  ValueId fieldPtr  = C.B.gep_struct(structBirTy, basePtr,
                                      static_cast<unsigned>(fieldIdx));
  C.addr[&node] = fieldPtr;
  C.borrowedStorage.insert(&node);

  // Load scalar field value for RHS; record-typed fields expose only the address.
  std::string role;
  node.getFieldStr(roleField, role);
  if (role != "field_assignment_lhs") {
    const auto* fieldSemTy =
        (fieldIdx < static_cast<int>(recTy->fieldTypes.size()))
        ? recTy->fieldTypes[static_cast<std::size_t>(fieldIdx)] : nullptr;
    if (fieldSemTy && fieldSemTy->kind != ::bucle::sem::TypeKind::Record) {
      // A set's value is its word array's address, as a set variable's is.
      Type* fieldBirTy = bir_type(C, fieldSemTy);
      C.val[&node] = fieldSemTy->kind == ::bucle::sem::TypeKind::FixedString ||
                     fieldSemTy->kind == ::bucle::sem::TypeKind::Set
          ? fieldPtr : C.B.load_ty(fieldBirTy, fieldPtr);
    }
  }
}

bool impl_initialize_fixed_string(
    LoweringContext& C,
    ValueId destination,
    const ::bucle::sem::Type* destinationType,
    const ::bucle::ast::BaseASTNode* sourceNode) {
  if (!destinationType || destinationType->kind != ::bucle::sem::TypeKind::FixedString)
    return false;

  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  ValueId capacity = C.B.const_i64(destinationType->fixedStringCapacity);
  std::string typeName;
  if (sourceNode)
    ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(sourceNode->nodeTypeId(), typeName);
  const bool stringLiteral =
      typeName.find("StringLiteralASTNode") != std::string::npos ||
      typeName.find("StringASTNode") != std::string::npos;

  if (!sourceNode || stringLiteral) {
    std::string text;
    if (sourceNode) sourceNode->getFieldStr("text", text);
    Function* fn = ensure_fn(C, rt::kFixedInitLiteral, C.B.typeVoid(),
                             {ptrTy, C.B.typeI64(), ptrTy, C.B.typeI64()});
    C.B.call(*fn, {destination, capacity, C.B.const_cstr(text),
                   C.B.const_i64(static_cast<long long>(text.size()))}, C.B.typeVoid());
    return true;
  }

  const auto* sourceType = resolved_type(C, sourceNode);
  if (!C.val.count(sourceNode) && C.lowerExprCallback)
    C.lowerExprCallback(sourceNode);
  ValueId source = C.val.count(sourceNode) ? C.val[sourceNode] : kNoValue;
  if (source == kNoValue) return true;
  const bool sourceFixed = sourceType &&
                           sourceType->kind == ::bucle::sem::TypeKind::FixedString;
  const std::string fnName = sourceFixed ? rt::kFixedCopy : rt::kFixedFromArc;
  if (fnName.empty()) return true;
  Function* fn = ensure_fn(C, fnName, C.B.typeVoid(),
                           {ptrTy, C.B.typeI64(), ptrTy});
  C.B.call(*fn, {destination, capacity, source}, C.B.typeVoid());
  return true;
}

bool impl_source_is_borrowed_lvalue(LoweringContext& C,
                                    const ::bucle::ast::BaseASTNode* sourceNode) {
  if (!sourceNode) return false;
  // A field or element read names storage its owner keeps.
  if (node_type_is(*sourceNode, "MemberExprASTNode")
      || node_type_is(*sourceNode, "SubscriptASTNode"))
    return true;
  // PASCALLI/FIELD-INDEX: so does every address a core access op published.
  // Without this `e := a[2]` and `w := r.tags` were moves, and the strings they
  // copied were released by both owners.
  if (C.borrowedStorage.count(sourceNode)) return true;
  // A variable or parameter likewise: the caller still owns a parameter's
  // storage, exactly as a local's declaration owns its own.
  const auto* sym = resolved_symbol(C, sourceNode);
  return sym && (sym->kind == ::bucle::sem::SymbolKind::Variable
              || sym->kind == ::bucle::sem::SymbolKind::Parameter);
}

// Take ownership of the ARC leaves an inline aggregate copy just bulk-copied from
// `srcAddr` into `destination`: copy each leaf in for a BORROWED source, withdraw
// the source's temporary registration for an OWNED one (a move). Shared by
// impl_copy_aggregate and the dynarray literal's static-array element
// (BUCHAR/5-43), so the two decide borrowed-or-owned in one place.
static void take_copied_aggregate_leaves(LoweringContext& C,
                                         const ::bucle::sem::Type* storeSemTy,
                                         ValueId destination,
                                         ValueId srcAddr,
                                         bool sourceIsBorrowed) {
  if (sourceIsBorrowed && ::bucle::sem::helpers::transitivelyOwnsArc(storeSemTy)) {
    if (Function* w = aggregate_witness_if_defined(C, storeSemTy))
      call_aggregate_witness(C, w, kWitnessCopyin, destination);
    else if (::bucle::sem::helpers::arcLeavesAllString(storeSemTy))
      emit_aggregate_arc_walk(C, storeSemTy, destination, AggArcOp::Copyin);
  } else if (!sourceIsBorrowed) {
    // The destination took the source's ARC leaves, so the source temp stops
    // being a statement temporary — the aggregate form of consumeArcTemp on a
    // moved pointer. Without this the statement boundary would destroy leaves
    // the destination still holds.
    C.consumeArcAggregateTemp(srcAddr);
  }
}

bool impl_copy_aggregate(LoweringContext& C,
                         const ::bucle::sem::Type* storeSemTy,
                         ValueId destination,
                         const ::bucle::ast::BaseASTNode* sourceNode,
                         bool sourceIsBorrowed,
                         bool destinationIsStagingBuffer) {
  if (!storeSemTy || destination == kNoValue || !sourceNode) return false;
  // Only inline aggregates copy by bulk memory; ARC strings, dynamic arrays,
  // sets, and scalars keep their existing representation-specific stores.
  using K = ::bucle::sem::TypeKind;
  if (storeSemTy->kind != K::Record && storeSemTy->kind != K::Tuple &&
      storeSemTy->kind != K::StaticArray && storeSemTy->kind != K::TaggedUnion)
    return false;

  // BUCLE/VARIANT-1: a value that is not a union fills a union by a box into
  // the alternative semantics recorded, never by a bulk copy of its bytes.
  if (storeSemTy->kind == K::TaggedUnion) {
    const ::bucle::sem::Type* sourceType = resolved_type(C, sourceNode);
    if (sourceType && sourceType->kind != K::TaggedUnion) {
      // A staging buffer's consumer copies in, so its box would hold no
      // reference of its own, which TaggedUnionStore does not offer. No caller
      // stages a box through here: a language stages with TaggedUnionStore.
      if (destinationIsStagingBuffer) {
        set_lower_error(C, sourceNode,
            "internal: a tagged-union box into a staging buffer must use "
            "impl_store_tagged_union's Staging mode");
        return true;
      }
      return impl_store_tagged_union(C, destination, storeSemTy, sourceNode,
                                     TaggedUnionStore::Initialize);
    }
  }

  Type* birTy = bir_type(C, storeSemTy);
  if (!::bucle::bir::isAggregate(birTy)) return false;

  // Source address: an exposed lvalue address (record construct temp, member,
  // subscript, …) takes precedence; otherwise resolve a plain aggregate
  // variable's slot.
  ValueId srcAddr = kNoValue;
  auto ait = C.addr.find(sourceNode);
  if (ait != C.addr.end()) srcAddr = ait->second;
  if (srcAddr == kNoValue) {
    const auto* srcSym = resolved_symbol(C, sourceNode);
    if (srcSym) srcAddr = slot_for(C, srcSym);
  }
  if (srcAddr == kNoValue) return false;

  C.B.memcpy(destination, srcAddr, C.B.size_of_ty(birTy));
  // B3b / DG-5-M: a bulk memcpy aliases any ARC pointer the aggregate owns, so
  // copy-in each ARC leaf in the destination — retain a `string` (shared-immutable),
  // deep-clone a collection (value semantics) — so the copy independently owns its
  // references and neither side's scope-exit release double-frees. The per-type
  // witness is the single copy-in engine; call it by name when the language emitted
  // it (with its clone-fn names), else fall back to the inline string-retain walk
  // (correct for a string-only aggregate whose witness was not emitted).
  //
  // BUCHAR/5-26: only a BORROWED source is copied in. An owned aggregate rvalue —
  // a constructor temp such as `R()` — is moved: its ARC leaves already belong to
  // nobody else, so cloning them would allocate a second set and strand the
  // originals, which no scope-exit release ever visits (the temp is a bare alloca,
  // not a tracked local). That leaked one heap block per collection field on every
  // construction, and the same block per string field, invisibly, wherever the
  // string was not literal-backed.
  // BUCHAR/1-22 (DG-1-22-C): a staging buffer is bulk-copied and left alone. Its
  // consumer — buchar_list_append and the other container entry points — copies in
  // through the container's own marked element witness, by a runtime contract this
  // must not duplicate. Withdrawing the source would be wrong here too: nothing
  // destroys the staging buffer, so an owned rvalue source has to stay registered
  // and drain at the statement boundary as usual.
  if (destinationIsStagingBuffer) return true;
  take_copied_aggregate_leaves(C, storeSemTy, destination, srcAddr,
                               sourceIsBorrowed);
  return true;
}

// ─── BUCLE/VARIANT-1 (DG-VARIANT-1-A): closed tagged-union box and checked unbox

// The ARC work a whole union needs, on its active payload only: through the
// per-type witness when the language emitted one, else core's inline
// per-alternative walk. A union whose alternatives own nothing needs none.
static void tagged_union_arc_op(LoweringContext& C, ValueId addr,
                                const ::bucle::sem::Type* unionTy,
                                AggArcOp op) {
  if (addr == kNoValue
      || !::bucle::sem::helpers::transitivelyOwnsArc(unionTy))
    return;
  if (Function* w = aggregate_witness_if_defined(C, unionTy)) {
    const long long code = op == AggArcOp::Destroy ? kWitnessDestroy
        : op == AggArcOp::Retain ? kWitnessRetain : kWitnessCopyin;
    call_aggregate_witness(C, w, code, addr);
    return;
  }
  emit_aggregate_arc_walk(C, unionTy, addr, op);
}

// An ARC alternative is held by one reference, so a copy of it is a retain.
// That is a copy only for a value no holder mutates; a collection would need
// a deep clone the union has no name for.
static bool tagged_union_alternative_copies_by_retain(
    const ::bucle::sem::Type* alternative) {
  using K = ::bucle::sem::TypeKind;
  return alternative
      && (alternative->kind == K::String || alternative->kind == K::BigInt
          || alternative->kind == K::Resource);
}

ValueId impl_tagged_union_address(LoweringContext& C,
                                  const ::bucle::ast::BaseASTNode* node) {
  if (!node) return kNoValue;
  auto ait = C.addr.find(node);
  if (ait != C.addr.end()) return ait->second;
  if (const auto* symbol = resolved_symbol(C, node)) return slot_for(C, symbol);
  const auto* type = resolved_type(C, node);
  auto vit = C.val.find(node);
  if (type && type->kind == ::bucle::sem::TypeKind::TaggedUnion
      && vit != C.val.end())
    return vit->second;
  return kNoValue;
}

long long impl_tagged_union_alternative(LoweringContext& C,
                                        const ::bucle::ast::BaseASTNode* node,
                                        const ::bucle::sem::Type* unionTy) {
  if (C.S && node && unionTy) {
    auto it = C.S->taggedUnionAlternative.find(node);
    if (it != C.S->taggedUnionAlternative.end()
        && it->second < unionTy->params.size())
      return static_cast<long long>(it->second);
  }
  set_lower_error(C, node,
      "internal: no tagged-union alternative was recorded for this value; "
      "semantics accepted it without stating which alternative it enters");
  return -1;
}

bool impl_store_tagged_union(LoweringContext& C, ValueId destination,
                             const ::bucle::sem::Type* unionTy,
                             const ::bucle::ast::BaseASTNode* sourceNode,
                             TaggedUnionStore mode) {
  using K = ::bucle::sem::TypeKind;
  if (!unionTy || unionTy->kind != K::TaggedUnion || destination == kNoValue)
    return false;
  Type* unionBir = bir_type(C, unionTy);
  if (!sourceNode) {
    if (mode == TaggedUnionStore::Staging) return false;
    // No source: the zero union, which holds no reference.
    C.B.memset(destination, C.B.const_i64(0), C.B.size_of_ty(unionBir));
    return true;
  }
  if (!C.val.count(sourceNode) && !C.addr.count(sourceNode)
      && C.lowerExprCallback)
    C.lowerExprCallback(sourceNode);
  const ::bucle::sem::Type* sourceType = resolved_type(C, sourceNode);
  if (!sourceType) return false;

  // A whole union: a bulk copy and the copy-in of its active payload, or a
  // move of an owned temporary's.
  if (sourceType->kind == K::TaggedUnion) {
    ValueId source = impl_tagged_union_address(C, sourceNode);
    if (source == kNoValue) return false;
    if (mode == TaggedUnionStore::Staging) {
      C.B.memcpy(destination, source, C.B.size_of_ty(unionBir));
      tagged_union_arc_op(C, destination, unionTy, AggArcOp::Copyin);
      return true;
    }
    if (source == destination) return true;
    if (mode == TaggedUnionStore::Overwrite)
      tagged_union_arc_op(C, destination, unionTy, AggArcOp::Destroy);
    C.B.memcpy(destination, source, C.B.size_of_ty(unionBir));
    if (impl_source_is_borrowed_lvalue(C, sourceNode))
      tagged_union_arc_op(C, destination, unionTy, AggArcOp::Copyin);
    else
      C.consumeArcAggregateTemp(source);
    return true;
  }

  // A box: the tag semantics recorded, and the value in that alternative's
  // representation.
  const long long tag = impl_tagged_union_alternative(C, sourceNode, unionTy);
  auto vit = C.val.find(sourceNode);
  ValueId value = vit != C.val.end() ? vit->second : kNoValue;
  if (tag < 0 || value == kNoValue) return false;
  const ::bucle::sem::Type* alternative =
      unionTy->params[static_cast<std::size_t>(tag)];
  const bool arcAlternative = ::bucle::sem::helpers::isArcOwning(alternative);
  if (arcAlternative && !tagged_union_alternative_copies_by_retain(alternative)) {
    set_lower_error(C, sourceNode,
        "internal: a tagged-union alternative that is a collection cannot be "
        "boxed; a union holds an ARC alternative only by a shared reference");
    return false;
  }
  if (mode == TaggedUnionStore::Overwrite)
    tagged_union_arc_op(C, destination, unionTy, AggArcOp::Destroy);

  ValueId tagAddress = C.B.gep_struct(unionBir, destination, 0);
  ValueId payloadAddress = C.B.gep_struct(unionBir, destination, 1);
  C.B.memset(payloadAddress, C.B.const_i64(0),
             C.B.const_i64(tagged_union_payload_words(unionTy) * 8));
  C.B.store_ty(C.B.typeI64(), tagAddress, C.B.const_i64(tag));
  Type* alternativeBir = bir_type(C, alternative);
  if (arcAlternative) {
    Type* ptrTy = C.B.typePtr(C.B.typeI8());
    if (sourceType->kind == K::FixedString) {
      // A fresh +1 the payload owns, in every mode.
      Function* toArc = ensure_fn(C, rt::kFixedToArc, ptrTy, {ptrTy});
      value = C.B.call(*toArc, {value}, ptrTy);
    } else if (mode == TaggedUnionStore::Staging) {
      value = C.B.arc_retain(value);
    } else if (!C.consumeArcTemp(value)
               && impl_source_is_borrowed_lvalue(C, sourceNode)) {
      // A moved owned temporary needs no retain; a borrowed lvalue does.
      value = C.B.arc_retain(value);
    }
  } else {
    value = impl_widen_to_complex(C, alternative, sourceType, value);
  }
  C.B.store_ty(alternativeBir, payloadAddress, value);
  return true;
}

void impl_lower_tagged_union_is(LoweringContext& C,
                                const ::bucle::ast::BaseASTNode& node,
                                const std::string& valueField) {
  const auto* valueNode = child_field(node, valueField);
  if (!valueNode || !C.S) return;
  if (!C.addr.count(valueNode) && C.lowerExprCallback)
    C.lowerExprCallback(valueNode);
  ValueId address = impl_tagged_union_address(C, valueNode);
  const ::bucle::sem::Type* unionTy = resolved_type(C, valueNode);
  if (address == kNoValue || !unionTy
      || unionTy->kind != ::bucle::sem::TypeKind::TaggedUnion)
    return;
  const long long tag = impl_tagged_union_alternative(C, &node, unionTy);
  if (tag < 0) return;
  Type* unionBir = bir_type(C, unionTy);
  ValueId activeTag = C.B.load_ty(
      C.B.typeI64(), C.B.gep_struct(unionBir, address, 0));
  C.val[&node] = C.B.icmp_i64(
      ::bucle::bir::ICmpPred::EQ, activeTag, C.B.const_i64(tag));
}

void impl_lower_tagged_union_as(LoweringContext& C,
                                const ::bucle::ast::BaseASTNode& node,
                                const std::string& valueField,
                                const std::string& typeErrorFn) {
  const auto* valueNode = child_field(node, valueField);
  if (!valueNode || !C.S) return;
  if (!C.addr.count(valueNode) && C.lowerExprCallback)
    C.lowerExprCallback(valueNode);
  ValueId address = impl_tagged_union_address(C, valueNode);
  const ::bucle::sem::Type* unionTy = resolved_type(C, valueNode);
  if (address == kNoValue || !unionTy
      || unionTy->kind != ::bucle::sem::TypeKind::TaggedUnion)
    return;
  const long long tag = impl_tagged_union_alternative(C, &node, unionTy);
  if (tag < 0) return;
  if (typeErrorFn.empty()) {
    set_lower_error(C, &node,
        "internal: lower_tagged_union_as names no typeErrorFn");
    return;
  }
  const ::bucle::sem::Type* alternative =
      unionTy->params[static_cast<std::size_t>(tag)];
  const bool arcAlternative = ::bucle::sem::helpers::isArcOwning(alternative);
  if (arcAlternative && !tagged_union_alternative_copies_by_retain(alternative)) {
    set_lower_error(C, &node,
        "internal: a tagged-union alternative that is a collection cannot be "
        "projected; a union holds an ARC alternative only by a shared reference");
    return;
  }

  Type* unionBir = bir_type(C, unionTy);
  ValueId activeTag = C.B.load_ty(
      C.B.typeI64(), C.B.gep_struct(unionBir, address, 0));
  ValueId matches = C.B.icmp_i64(
      ::bucle::bir::ICmpPred::EQ, activeTag, C.B.const_i64(tag));
  const std::string okLabel = C.freshLabel("variant_as_ok_");
  const std::string failLabel = C.freshLabel("variant_as_fail_");
  C.B.cond_br(matches, okLabel, failLabel);
  (void)C.B.createBlock(*C.B.F, failLabel);
  Type* i64Ty = C.B.typeI64();
  Function* typeError =
      ensure_fn(C, typeErrorFn, C.B.typeVoid(), {i64Ty, i64Ty});
  (void)C.B.call(*typeError, {activeTag, C.B.const_i64(tag)}, C.B.typeVoid());
  C.B.br(okLabel);
  (void)C.B.createBlock(*C.B.F, okLabel);

  ValueId payloadAddress = C.B.gep_struct(unionBir, address, 1);
  ValueId result = C.B.load_ty(bir_type(C, alternative), payloadAddress);
  if (arcAlternative) {
    // Projection does not consume the union. Materialise an independently
    // owned result so a binding or return can move it and an unbound
    // expression drains at the statement boundary without touching the source.
    result = C.B.arc_retain(result);
    C.noteArcTemp(result);
  }
  C.val[&node] = result;
}

// B3b Stage A (element-ARC): emit (emit-once, by name) a per-type element-ARC
// witness function `void __arc_elem_witness_<T>(i64 op, i8* slot)` for an inline
// aggregate element type that transitively owns ARC references, so a
// `dynarray`/`list` of that element can copy-in / move / destroy each element via
// the generic `elemDesc` dispatch:
//   op 0 COPY-IN — `string` leaf → retain; collection or sparse leaf → deep
//                  clone (`dynarrayCloneFn`/`listCloneFn`/…, and since 1-78
//                  `sparseArrayCloneFn`/`sparseMatrixCloneFn`); nested
//                  aggregate → recurse.
//   op 1 RETAIN  — every leaf pointer retained (shallow move-balance for resize).
//   op 2 DESTROY — every leaf pointer released.
// Returns the witness name (for the caller's fn_addr + container mark), or "" when
// `semTy` is not an ARC-owning aggregate. Emitted as a standalone BIR function
// because BIR globals take only scalar initialisers (no fn-ptr table), while a
// function's address is available via fn_addr. `dynarrayCloneFn`/`listCloneFn` are
// the language's deep-clone runtime helpers (Tier B).
std::string impl_ensure_aggregate_elem_witness(LoweringContext& C,
                                               const ::bucle::sem::Type* semTy,
                                               const char* dynarrayCloneFn,
                                               const char* listCloneFn,
                                               const char* setCloneFn,
                                               const char* mapCloneFn,
                                               const char* taggedUnionCopyinFn,
                                               const char* taggedUnionRetainFn,
                                               const char* taggedUnionDestroyFn,
                                               const char* sparseArrayCloneFn,
                                               const char* sparseMatrixCloneFn) {
  using K = ::bucle::sem::TypeKind;
  if (!semTy) return {};
  const bool aggregate = semTy->kind == K::Record || semTy->kind == K::Tuple
                       || semTy->kind == K::StaticArray
                       || semTy->kind == K::TaggedUnion;
  if (!aggregate || !::bucle::sem::helpers::transitivelyOwnsArc(semTy))
    return {};

  const std::string name = "__arc_elem_witness_" + witness_type_key(semTy);
  for (const auto& f : C.B.M->funcs)
    if (f.name == name && !f.blocks.empty()) return name;   // emit-once

  // Save the builder / lowering cursor; the witness is a standalone function.
  auto* savedF  = C.B.F;
  auto* savedBB = C.B.BB;
  auto* savedFn = C.currentFn;

  Type* i64Ty = C.B.typeI64();
  Type* ptrTy = C.B.typePtr(C.B.typeI8());
  Type* fnTy  = C.B.typeFnV(C.B.typeVoid(), {i64Ty, ptrTy});
  Function& W = C.B.createFunction(name, fnTy);
  (void)C.B.createBlock(W, "entry");
  ValueId op   = C.B.arg(0, i64Ty);
  ValueId slot = C.B.arg(1, ptrTy);
  // Three-way op dispatch: op==2 destroy; op==1 retain; else (0) copy-in.
  ValueId isDestroy = C.B.icmp_i64(::bucle::bir::ICmpPred::EQ, op, C.B.const_i64(2));
  C.B.cond_br(isDestroy, "destroy", "chk_retain");
  (void)C.B.createBlock(W, "chk_retain");
  ValueId isRetain = C.B.icmp_i64(::bucle::bir::ICmpPred::EQ, op, C.B.const_i64(1));
  C.B.cond_br(isRetain, "retain", "copyin");
  (void)C.B.createBlock(W, "copyin");
  emit_aggregate_arc_walk(C, semTy, slot, AggArcOp::Copyin,
                          dynarrayCloneFn, listCloneFn, setCloneFn, mapCloneFn,
                          taggedUnionCopyinFn, taggedUnionRetainFn,
                          taggedUnionDestroyFn, sparseArrayCloneFn,
                          sparseMatrixCloneFn);
  C.B.ret_void();
  (void)C.B.createBlock(W, "retain");
  emit_aggregate_arc_walk(C, semTy, slot, AggArcOp::Retain,
                          nullptr, nullptr, nullptr, nullptr,
                          taggedUnionCopyinFn, taggedUnionRetainFn,
                          taggedUnionDestroyFn);
  C.B.ret_void();
  (void)C.B.createBlock(W, "destroy");
  emit_aggregate_arc_walk(C, semTy, slot, AggArcOp::Destroy,
                          nullptr, nullptr, nullptr, nullptr,
                          taggedUnionCopyinFn, taggedUnionRetainFn,
                          taggedUnionDestroyFn);
  C.B.ret_void();

  C.B.F = savedF;
  C.B.BB = savedBB;
  C.currentFn = savedFn;
  return name;
}

// BUCHAR/1-77: the element witness of a bare pointer element whose kind has no
// fixed runtime witness, keyed by the language's clone for that kind (Tier B).
// Same op contract as the aggregate witness: op 0 copies the element in by
// `*slot = cloneFn(*slot)`, leaving a null slot alone; op 1 retains; op 2
// releases.
std::string impl_ensure_pointer_elem_witness(LoweringContext& C,
                                             const std::string& cloneFn) {
  if (cloneFn.empty()) return {};
  const std::string name =
      "__arc_ptr_elem_witness_" + sanitize_witness_ident(cloneFn);
  for (const auto& f : C.B.M->funcs)
    if (f.name == name && !f.blocks.empty()) return name;   // emit-once

  auto* savedF  = C.B.F;
  auto* savedBB = C.B.BB;
  auto* savedFn = C.currentFn;

  Type* i64Ty = C.B.typeI64();
  Type* ptrTy = C.B.typePtr(C.B.typeI8());
  Function& W = C.B.createFunction(name, C.B.typeFnV(C.B.typeVoid(), {i64Ty, ptrTy}));
  (void)C.B.createBlock(W, "entry");
  ValueId op   = C.B.arg(0, i64Ty);
  ValueId slot = C.B.arg(1, ptrTy);
  ValueId p    = C.B.load_ty(ptrTy, slot);
  C.B.cond_br(C.B.icmp_i64(::bucle::bir::ICmpPred::EQ, op, C.B.const_i64(2)),
              "destroy", "chk_retain");
  (void)C.B.createBlock(W, "chk_retain");
  C.B.cond_br(C.B.icmp_i64(::bucle::bir::ICmpPred::EQ, op, C.B.const_i64(1)),
              "retain", "chk_null");
  (void)C.B.createBlock(W, "chk_null");
  C.B.cond_br(C.B.icmp_i64(::bucle::bir::ICmpPred::EQ, p, C.B.ptr_null(ptrTy)),
              "done", "copyin");
  (void)C.B.createBlock(W, "copyin");
  Function* cf = ensure_fn(C, cloneFn, ptrTy, {ptrTy});
  C.B.store_ty(ptrTy, slot, C.B.call(*cf, {p}, ptrTy));
  C.B.ret_void();
  (void)C.B.createBlock(W, "retain");
  (void)C.B.arc_retain(p);
  C.B.ret_void();
  (void)C.B.createBlock(W, "destroy");
  C.B.arc_release(p);
  C.B.ret_void();
  (void)C.B.createBlock(W, "done");
  C.B.ret_void();

  C.B.F = savedF;
  C.B.BB = savedBB;
  C.currentFn = savedFn;
  return name;
}

// ─────────────────────────────────────────────────────────────────────────────
// BUCHAR-5-5 (S-2): per-type set key witness (Option 1).
//
// A set hashes and compares its elements by *value* (the `==` contract). Rather
// than a hash-only or eq-only function, one op-dispatched witness per key type T,
// `__set_key_witness_<T>(i64 op, i8* a, i8* b) -> i64`, does both — mirroring the
// ARC element witness. HASH (op 0) folds an FNV accumulator over the type's leaves;
// EQ (op 1) chains per-leaf comparisons. Both consume the *same* flattened leaf
// list (`collect_key_leaves`), so equality and the hash agree by construction —
// `contains(x)` cannot disagree with `x == y`.
//
// S-2 leaf kinds: Integer/Enum (inline i64) and String (runtime string hash/eq), plus
// Record/Tuple/StaticArray of those. Collection leaves (list/dynarray) recurse via
// the runtime `*_with(elemWitness)` helpers and are wired in S-2b. `set`, float,
// and (for now) narrow scalars are unsupported → the witness is not emitted.
// ─────────────────────────────────────────────────────────────────────────────

// Pure structural predicate (no emission): can a witness be built for this key
// type under the current (S-2) leaf support? Mirrors collect_key_leaves' switch.
static bool set_key_type_supported(const ::bucle::sem::Type* t) {
  using K = ::bucle::sem::TypeKind;
  if (!t) return false;
  switch (t->kind) {
    case K::Integer:
    case K::Enum:
    // BUCHAR/1-38: a character is an ordinal that hashes and compares as the
    // value it travels as. This list is the mirror of the owning language's
    // SG1 key-type gate — BUCHAR's buchar_hash_key_unsupported_reason — and the
    // two are enforced by nothing but this comment: admitting a kind there and
    // not here emits no witness, and the set is then built around a null
    // function pointer.
    case K::Char:
    case K::String:
    // BUCHAR/5-38: hashed and compared by value through the language's runtime.
    case K::BigInt:
      return true;
    case K::Complex:
      return false;  // BUCHAR/1-3F: explicit defensive mirror of the SG1 gate.
    case K::Record:
      for (const auto* f : t->fieldTypes)
        if (!set_key_type_supported(f)) return false;
      return true;
    case K::Tuple:
      for (const auto* p : t->params)
        if (!set_key_type_supported(p)) return false;
      return true;
    case K::StaticArray:
    case K::List:
    case K::DynArray:
      // Collection leaf (S-2b): supported when its element type is a supported key.
      return !t->params.empty() && set_key_type_supported(t->params[0]);
    default:
      return false;   // Real → SG1; Set → rejected; narrow scalars → deferred gap
  }
}

// Flatten the key type into its scalar/string leaves in a fixed pre-order, emitting
// the GEP that addresses each leaf within the aggregate at `addr`. The order is
// deterministic and identical for the `a` and `b` operands, so the HASH fold and
// the EQ chain zip the two flattenings by index.
static void collect_key_leaves(
    LoweringContext& C, const ::bucle::sem::Type* semTy, ValueId addr,
    std::vector<std::pair<const ::bucle::sem::Type*, ValueId>>& out) {
  using K = ::bucle::sem::TypeKind;
  if (!semTy || addr == kNoValue) return;
  switch (semTy->kind) {
    case K::Integer:
    case K::Enum:
    case K::Char:
    case K::String:
    case K::BigInt:
    // Collection leaves (S-2b) are leaves here: the slot holds the ARC pointer;
    // their *contents* are hashed/compared by the runtime `*_with` helpers.
    case K::List:
    case K::DynArray:
      out.emplace_back(semTy, addr);
      break;
    case K::Record: {
      Type* birTy = bir_type(C, semTy);
      for (std::size_t i = 0; i < semTy->fieldTypes.size(); ++i)
        collect_key_leaves(C, semTy->fieldTypes[i],
                           C.B.gep_struct(birTy, addr, static_cast<unsigned>(i)), out);
      break;
    }
    case K::Tuple: {
      Type* birTy = bir_type(C, semTy);
      for (std::size_t i = 0; i < semTy->params.size(); ++i)
        collect_key_leaves(C, semTy->params[i],
                           C.B.gep_struct(birTy, addr, static_cast<unsigned>(i)), out);
      break;
    }
    case K::StaticArray: {
      const auto* elemTy = semTy->params.empty() ? nullptr : semTy->params[0];
      if (!elemTy) break;
      Type* inlineTy = bir_type_inline(C, semTy);
      const long long n = semTy->arraySize > 0 ? semTy->arraySize : 0;
      for (long long i = 0; i < n; ++i)
        collect_key_leaves(C, elemTy, C.B.gep_array(inlineTy, addr, C.B.const_i64(i)), out);
      break;
    }
    default:
      break;
  }
}

std::string impl_ensure_set_key_witness(LoweringContext& C,
                                        const ::bucle::sem::Type* semTy,
                                        const SetKeyRuntimeFns& fns) {
  if (!semTy || !set_key_type_supported(semTy)) return {};

  const std::string name = "__set_key_witness_" + witness_type_key(semTy);
  for (const auto& f : C.B.M->funcs)
    if (f.name == name && !f.blocks.empty()) return name;   // emit-once

  auto* savedF  = C.B.F;
  auto* savedBB = C.B.BB;
  auto* savedFn = C.currentFn;

  using K = ::bucle::sem::TypeKind;
  Type* i64Ty = C.B.typeI64();
  Type* ptrTy = C.B.typePtr(C.B.typeI8());
  Type* fnTy  = C.B.typeFnV(i64Ty, {i64Ty, ptrTy, ptrTy});
  Type* witnessPtrTy = C.B.typePtr(fnTy);   // for fn_addr of an element witness
  Function& W = C.B.createFunction(name, fnTy);
  (void)C.B.createBlock(W, "entry");
  ValueId op = C.B.arg(0, i64Ty);
  ValueId a  = C.B.arg(1, ptrTy);
  ValueId b  = C.B.arg(2, ptrTy);

  // FNV-1a 64 accumulation — a leaf hash mixed as acc = (acc ^ leaf) * prime.
  const long long basisI = static_cast<long long>(UINT64_C(0xcbf29ce484222325));
  const long long primeC = static_cast<long long>(UINT64_C(0x100000001b3));

  // Address of a collection leaf's element key witness (S-2b): recursively ensure
  // `__set_key_witness_<E>` exists (the ensure call saves/restores the builder
  // cursor, so it is safe mid-emission) and take its address for the runtime
  // `*_with` helper to indirect-call per element.
  auto elemWitnessAddr = [&](const ::bucle::sem::Type* lt) -> ValueId {
    const ::bucle::sem::Type* elemTy = lt->params.empty() ? nullptr : lt->params[0];
    const std::string ew = impl_ensure_set_key_witness(C, elemTy, fns);
    return C.B.fn_addr(ew, witnessPtrTy);
  };

  // Hash of one leaf value at `laddr`.
  auto leafHash = [&](const ::bucle::sem::Type* lt, ValueId laddr) -> ValueId {
    if (lt->kind == K::String || lt->kind == K::BigInt) {
      const char* name = lt->kind == K::String ? fns.stringHash : fns.bigintHash;
      ValueId sp = C.B.load_ty(ptrTy, laddr);
      Function* hf = ensure_fn(C, name ? name : "", i64Ty, {ptrTy});
      return C.B.call(*hf, {sp}, i64Ty);
    }
    if (lt->kind == K::List || lt->kind == K::DynArray) {
      ValueId ew = elemWitnessAddr(lt);                 // element witness (may emit)
      ValueId cp = C.B.load_ty(ptrTy, laddr);           // the collection ARC pointer
      const char* hf = (lt->kind == K::List) ? fns.listHashWith : fns.dynarrayHashWith;
      Function* f = ensure_fn(C, hf ? hf : "", i64Ty, {ptrTy, ptrTy});
      return C.B.call(*f, {cp, ew}, i64Ty);
    }
    // Integer/Enum/Char: the value, read at its DECLARED width and widened —
    // `impl_load_scalar` is the one helper that knows both. Reading a narrow
    // leaf as a full i64 is the bug that made `set[int8]` answer `contains`
    // with `false` for an element it held.
    return impl_load_scalar(C, lt, i64Ty, laddr);
  };

  // i1 "leaf a == leaf b".
  auto leafEq = [&](const ::bucle::sem::Type* lt, ValueId aAddr, ValueId bAddr) -> ValueId {
    if (lt->kind == K::String || lt->kind == K::BigInt) {
      const char* name = lt->kind == K::String ? fns.stringEq : fns.bigintEq;
      ValueId pa = C.B.load_ty(ptrTy, aAddr);
      ValueId pb = C.B.load_ty(ptrTy, bAddr);
      Function* ef = ensure_fn(C, name ? name : "", i64Ty, {ptrTy, ptrTy});
      ValueId e = C.B.call(*ef, {pa, pb}, i64Ty);
      return C.B.icmp_i64(::bucle::bir::ICmpPred::NE, e, C.B.const_i64(0));
    }
    if (lt->kind == K::List || lt->kind == K::DynArray) {
      ValueId ew = elemWitnessAddr(lt);
      ValueId pa = C.B.load_ty(ptrTy, aAddr);
      ValueId pb = C.B.load_ty(ptrTy, bAddr);
      const char* ef = (lt->kind == K::List) ? fns.listEqWith : fns.dynarrayEqWith;
      Function* f = ensure_fn(C, ef ? ef : "", i64Ty, {ptrTy, ptrTy, ptrTy});
      ValueId e = C.B.call(*f, {pa, pb, ew}, i64Ty);
      return C.B.icmp_i64(::bucle::bir::ICmpPred::NE, e, C.B.const_i64(0));
    }
    // Read both operands the way leafHash reads them, so equality and the hash
    // cannot disagree about what the leaf's bytes mean.
    ValueId va = impl_load_scalar(C, lt, i64Ty, aAddr);
    ValueId vb = impl_load_scalar(C, lt, i64Ty, bAddr);
    return C.B.icmp_i64(::bucle::bir::ICmpPred::EQ, va, vb);
  };

  ValueId isEq = C.B.icmp_i64(::bucle::bir::ICmpPred::EQ, op, C.B.const_i64(1));
  C.B.cond_br(isEq, "eq", "hash");

  // ---- HASH path (op 0) ----
  (void)C.B.createBlock(W, "hash");
  std::vector<std::pair<const ::bucle::sem::Type*, ValueId>> hLeaves;
  collect_key_leaves(C, semTy, a, hLeaves);
  ValueId acc   = C.B.const_i64(basisI);
  ValueId prime = C.B.const_i64(primeC);
  for (const auto& [lt, laddr] : hLeaves)
    acc = C.B.mul_i64(C.B.xor_i64(acc, leafHash(lt, laddr)), prime);
  C.B.ret_val(i64Ty, acc);

  // ---- EQ path (op 1) ----
  (void)C.B.createBlock(W, "eq");
  std::vector<std::pair<const ::bucle::sem::Type*, ValueId>> aLeaves, bLeaves;
  collect_key_leaves(C, semTy, a, aLeaves);
  collect_key_leaves(C, semTy, b, bLeaves);
  if (aLeaves.empty()) {
    C.B.br("eq_ok");   // no leaves (e.g. empty record) → vacuously equal
  } else {
    for (std::size_t k = 0; k < aLeaves.size(); ++k) {
      ValueId cond = leafEq(aLeaves[k].first, aLeaves[k].second, bLeaves[k].second);
      const bool last = (k + 1 == aLeaves.size());
      const std::string cont = last ? "eq_ok" : ("eq_c" + std::to_string(k));
      C.B.cond_br(cond, cont, "eq_fail");
      if (!last) (void)C.B.createBlock(W, cont);
    }
  }
  (void)C.B.createBlock(W, "eq_ok");
  C.B.ret_val(i64Ty, C.B.const_i64(1));
  (void)C.B.createBlock(W, "eq_fail");
  C.B.ret_val(i64Ty, C.B.const_i64(0));

  C.B.F = savedF;
  C.B.BB = savedBB;
  C.currentFn = savedFn;
  return name;
}

// ─────────────────────────────────────────────────────────────────────────────
// BUCHAR/1-18E: the `.bud` descriptor and the per-type serialization witness.
//
// See the declarations in lower_ops.hpp for why both live in core and why the
// three heap-collection kinds arrive as Tier-B names.
//
// HAND-SYNC OBLIGATION, and it runs three ways: these node codes, the ones in
// src/compiler/backend/runtime/fragments/bucle_bud_rt.c, and the table in
// docs/references/architecture/bud_format_reference.md. Nothing generates one
// from another. Appending a code is safe; reusing one silently reinterprets
// every file ever written with it.
enum {
  kBudI8 = 0x01, kBudI16 = 0x02, kBudI32 = 0x03, kBudI64 = 0x04,
  kBudU8 = 0x05, kBudU16 = 0x06, kBudU32 = 0x07, kBudU64 = 0x08,
  kBudF32 = 0x10, kBudF64 = 0x11, kBudC64 = 0x18, kBudC128 = 0x19,
  kBudBool = 0x20, kBudChar = 0x21, kBudEnum = 0x22,
  kBudFixStr = 0x30, kBudStr = 0x40,
  kBudSArray = 0x50, kBudDArray = 0x51, kBudList = 0x52, kBudSet = 0x53,
  kBudCoo = 0x54, kBudCsr = 0x55,
  kBudRecord = 0x60, kBudTuple = 0x61,
  kBudVariant = 0x70, kBudAssoc = 0x71
};

// The container's ceilings, restated here because they are enforced HERE: a
// type whose tree exceeds one is refused while it is still a type, with a
// located diagnostic, so the runtime never meets a descriptor it would have to
// reject. That is the static half of DG-1-18-J2's cycle guard — a walk cannot
// recurse without bound over a tree that was bounded when it was built.
enum { kBudMaxNodes = 64, kBudMaxExtents = 64, kBudDescriptorMax = 4096 };

namespace {

// A block under construction. The node stream and the name pool grow
// separately and are concatenated once the walk finishes, because a node's name
// reference is an offset into a pool whose contents are not final until every
// node has been visited.
struct BudDescriptorBuild {
  std::string nodes;
  std::string names;
  long long   nodeCount = 0;
  long long   extentCount = 0;
};

void bud_put_u16(std::string& out, unsigned v) {
  out.push_back(static_cast<char>(v & 0xFF));
  out.push_back(static_cast<char>((v >> 8) & 0xFF));
}

void bud_put_u32(std::string& out, unsigned long long v) {
  for (int i = 0; i < 4; ++i)
    out.push_back(static_cast<char>((v >> (8 * i)) & 0xFF));
}

void bud_put_u64(std::string& out, unsigned long long v) {
  for (int i = 0; i < 8; ++i)
    out.push_back(static_cast<char>((v >> (8 * i)) & 0xFF));
}

// Intern one name, returning its offset and length. Deduplicated by search
// rather than by a map: a descriptor holds a few dozen names at most, and the
// reference's reason for a pool — "an identical field name spelled in twenty
// records is stored once" — is served either way.
void bud_intern_name(BudDescriptorBuild& d, const std::string& name,
                     unsigned long long& offset, unsigned& length) {
  const std::size_t at = d.names.find(name);
  offset = (at == std::string::npos)
      ? static_cast<unsigned long long>(d.names.size())
      : static_cast<unsigned long long>(at);
  if (at == std::string::npos) d.names += name;
  length = static_cast<unsigned>(name.size());
}

// The node code for a scalar sem type, or 0 when it is not a scalar.
//
// A narrow integer's WIDTH decides it, not its kind: a language spells uint8 as
// a Longword of intWidth 8, so keying on the kind alone would describe one byte
// as eight.
long long bud_scalar_code(const ::bucle::sem::Type* ty) {
  using K = ::bucle::sem::TypeKind;
  if (!ty) return 0;
  switch (ty->kind) {
    case K::Real:    return kBudF64;
    case K::Complex: return kBudC128;
    case K::Boolean: return kBudBool;
    case K::Char:    return kBudChar;
    // BUCHAR/1-31: `Integer` is width-parameterised too. BUCHAR spells int8 as
    // an Integer of intWidth 8, so a kind-only answer here described one stored
    // byte as eight — which made `savebin` of any narrow SIGNED element refuse
    // its own value, while the unsigned spellings (Longword) were already right.
    case K::Integer:
    case K::Byte: case K::Shortint: case K::Word: case K::Longword: {
      const long long bits = ty->intWidth > 0 ? ty->intWidth : 64;
      const bool signedKind = (ty->kind == K::Integer
                               || ty->kind == K::Shortint
                               || ty->kind == K::Byte);
      if (bits == 8)  return signedKind ? kBudI8  : kBudU8;
      if (bits == 16) return signedKind ? kBudI16 : kBudU16;
      if (bits == 32) return signedKind ? kBudI32 : kBudU32;
      return signedKind ? kBudI64 : kBudU64;
    }
    default: return 0;
  }
}

// The canonical encoded width of a scalar node code. The format fixes these,
// and a scalar is transferred as raw bytes only while the language's in-memory
// width equals this one — which bud_scalar_move_width checks.
long long bud_canonical_width(long long code) {
  switch (code) {
    case kBudI8: case kBudU8: case kBudBool: case kBudChar: return 1;
    case kBudI16: case kBudU16: return 2;
    case kBudI32: case kBudU32: case kBudF32: return 4;
    case kBudI64: case kBudU64: case kBudF64: case kBudC64: return 8;
    case kBudC128: return 16;
    default: return 0;
  }
}

// Walk one type into the block, preorder. False when the type is one no
// descriptor can express, or when a ceiling is reached.
//
// An extent is 0 when DYNAMIC and its value when FIXED, and the test is whether
// the extent is a guarantee or a starting value: a compile-time-shaped array
// guarantees its extents for the life of the value, while a heap collection's
// declared size is an initial extent it can be resized past. Writing the
// declared size into the schema there would refuse a legitimately resized
// value, which is a false refusal rather than a strict one.
bool bud_build(const ::bucle::sem::Type* ty, BudDescriptorBuild& d) {
  using K = ::bucle::sem::TypeKind;
  if (!ty) return false;
  if (d.nodeCount >= kBudMaxNodes) return false;
  ++d.nodeCount;

  const long long scalar = bud_scalar_code(ty);
  if (scalar != 0) {
    d.nodes.push_back(static_cast<char>(scalar));
    return true;
  }

  switch (ty->kind) {
    case K::FixedString:
      d.nodes.push_back(static_cast<char>(kBudFixStr));
      bud_put_u32(d.nodes,
                  static_cast<unsigned long long>(ty->fixedStringCapacity));
      return true;
    case K::String:
      d.nodes.push_back(static_cast<char>(kBudStr));
      return true;
    case K::StaticArray: case K::DynArray:
    case K::SparseArray: case K::SparseMatrix: {
      const bool isStatic = (ty->kind == K::StaticArray);
      const bool isCoo = (ty->kind == K::SparseArray);
      const bool isCsr = (ty->kind == K::SparseMatrix);
      const long long code = isCoo ? kBudCoo : isCsr ? kBudCsr
                           : isStatic ? kBudSArray : kBudDArray;
      d.nodes.push_back(static_cast<char>(code));

      std::vector<long long> extents;
      if (isCsr) {
        // CSR is rank 2 by construction and its dimensions are runtime state.
        // The format states the two dimensions rather than a rank and a vector,
        // so no rank byte is written — saying the rank twice would let a file
        // disagree with itself.
        extents.assign(2, 0);
      } else if (isStatic) {
        extents.assign(ty->arrayDims.begin(), ty->arrayDims.end());
        if (extents.empty()) extents.push_back(0);
      } else {
        const long long rank = ty->dynArrayRank > 0 ? ty->dynArrayRank : 1;
        extents.assign(static_cast<std::size_t>(rank), 0);
      }
      if (extents.size() > 16) return false;
      d.extentCount += static_cast<long long>(extents.size());
      if (d.extentCount > kBudMaxExtents) return false;

      if (!isCsr) d.nodes.push_back(static_cast<char>(extents.size()));
      for (long long e : extents)
        bud_put_u64(d.nodes, static_cast<unsigned long long>(e));
      return bud_build(ty->params.empty() ? nullptr : ty->params[0], d);
    }
    case K::List: case K::HashSet:
      d.nodes.push_back(
          static_cast<char>(ty->kind == K::List ? kBudList : kBudSet));
      return bud_build(ty->params.empty() ? nullptr : ty->params[0], d);
    // BUCHAR/1-36: two children, key then value, and no count field - the arity
    // is the code's, as a LIST's single child is. Nothing else about an
    // associative container reaches the schema: its size is runtime state and
    // travels with each record, and its bucket order is not a property of the
    // value at all.
    case K::HashMap:
      if (ty->params.size() < 2) return false;
      d.nodes.push_back(static_cast<char>(kBudAssoc));
      return bud_build(ty->params[0], d) && bud_build(ty->params[1], d);
    // BUCHAR/1-36: a count and then the alternatives, in TAG ORDER, which is
    // TUPLE's node shape. The tag a payload carries is an index into them, so
    // the order is the whole of what the file needs to name an alternative -
    // no name is interned, an alternative being a type its own node code
    // already spells.
    case K::TaggedUnion: {
      const std::size_t count = ty->params.size();
      if (count == 0 || count > static_cast<std::size_t>(kBudMaxNodes))
        return false;
      d.nodes.push_back(static_cast<char>(kBudVariant));
      bud_put_u16(d.nodes, static_cast<unsigned>(count));
      for (std::size_t i = 0; i < count; ++i)
        if (!bud_build(ty->params[i], d)) return false;
      return true;
    }
    case K::Record: {
      const std::size_t fields = ty->fieldTypes.size();
      if (fields > static_cast<std::size_t>(kBudMaxNodes)) return false;
      d.nodes.push_back(static_cast<char>(kBudRecord));
      bud_put_u16(d.nodes, static_cast<unsigned>(fields));
      // The field-name table sits between the count and the children, which is
      // what lets a reader stamp a name onto each child as it parses it.
      for (std::size_t i = 0; i < fields; ++i) {
        const std::string fieldName =
            i < ty->fieldNames.size() ? ty->fieldNames[i] : std::string();
        unsigned long long offset = 0;
        unsigned length = 0;
        bud_intern_name(d, fieldName, offset, length);
        bud_put_u32(d.nodes, offset);
        bud_put_u16(d.nodes, length);
      }
      for (std::size_t i = 0; i < fields; ++i)
        if (!bud_build(ty->fieldTypes[i], d)) return false;
      return true;
    }
    case K::Tuple: {
      const std::size_t count = ty->params.size();
      if (count > static_cast<std::size_t>(kBudMaxNodes)) return false;
      d.nodes.push_back(static_cast<char>(kBudTuple));
      bud_put_u16(d.nodes, static_cast<unsigned>(count));
      for (std::size_t i = 0; i < count; ++i)
        if (!bud_build(ty->params[i], d)) return false;
      return true;
    }
    default:
      // A view, a ref, a resource handle, a function value, a symbolic
      // expression — or a kind the vocabulary reserves and no slice implements.
      // Semantics produced the located diagnostic (SG1); emitting nothing here
      // is correct, and inventing a node code would not be.
      return false;
  }
}

}  // namespace

bool impl_bud_descriptor_block(const ::bucle::sem::Type* semTy,
                               std::string& out) {
  BudDescriptorBuild d;
  if (!bud_build(semTy, d)) return false;
  if (d.names.size() > 0xFFFFFFFFull) return false;
  out.clear();
  bud_put_u32(out, static_cast<unsigned long long>(d.nodeCount));
  bud_put_u32(out, static_cast<unsigned long long>(d.names.size()));
  out += d.nodes;
  out += d.names;
  return out.size() <= static_cast<std::size_t>(kBudDescriptorMax);
}

ValueId impl_bud_descriptor_addr(LoweringContext& C, const std::string& bytes) {
  // Named by CONTENT, so two types with one descriptor share a global and two
  // with different descriptors cannot collide on a name. That is deliberately
  // not the witness mangling: a witness is keyed by type because its BODY
  // depends on in-memory layout, while a descriptor is keyed by its bytes
  // because that is all it is.
  unsigned long long hash = 1469598103934665603ull;      // FNV-1a 64
  for (unsigned char b : bytes) {
    hash ^= static_cast<unsigned long long>(b);
    hash *= 1099511628211ull;
  }
  std::string name = "__bud_descriptor_";
  for (int i = 15; i >= 0; --i) {
    const unsigned digit = static_cast<unsigned>((hash >> (4 * i)) & 0xF);
    name.push_back(static_cast<char>(digit < 10 ? ('0' + digit)
                                                : ('a' + digit - 10)));
  }

  Type* blockTy =
      C.B.typeFixedString(static_cast<std::uint32_t>(bytes.size()));
  bool exists = false;
  for (const auto& g : C.B.M->globals)
    if (g.name == name) { exists = true; break; }
  if (!exists) {
    // A FixedString global is the carrier because its initializer is exactly
    // what a descriptor is — a length followed by N raw bytes — and because
    // BIR's global initializers are otherwise scalar-only. The bytes travel
    // verbatim, NUL bytes included, which `const_cstr` could not do: a
    // descriptor is a blob, and truncating one at its first zero byte would
    // ship a header claiming a length the block does not have.
    ::bucle::bir::GlobalInit init;
    init.kind = ::bucle::bir::GlobalInitKind::FixedString;
    init.strValue = bytes;
    C.B.createGlobal(name, blockTy, /*isConst=*/true, init);
  }
  ValueId base = C.B.global_addr(name, C.B.typePtr(blockTy));
  // Field 1 is the payload array; field 0 is the inline length, which the
  // container never reads — it is told the length as a separate argument,
  // because a block reaching it from anywhere else would carry no such header.
  return C.B.gep_struct(blockTy, base, 1);
}

// ── the per-type witness ────────────────────────────────────────────────────
//
// `void __bud_witness_<T>(i64 op, i8* slot, i8* walk)`, op 0 write and 1 read.
//
// MOST OF IT IS DIRECTION-AGNOSTIC, and that is the point of the primitive set:
// bucle_bud_walk_bytes, _str and _count each branch on the walk's own direction
// internally, so a scalar, a fixed string, a record, a tuple and a static array
// emit ONE piece of straight-line code that serves both directions. Only a heap
// collection differs, because writing walks elements that exist and reading has
// to make them first.
//
// A collection's ELEMENT is walked through the element type's own witness
// rather than inline. Inlining would emit the element walk twice per collection
// — once per direction — and a list of lists of records would carry four copies
// of the record walk. One call per element bounds the code size linearly, and
// it is the same emit-once-by-name discipline the ARC element witness and the
// set key witness already follow, sharing their mangling.

namespace {

// What an emission needs to reach: the walk pointer, the op, and the language's
// collection names.
struct BudEmit {
  ValueId walk = kNoValue;
  ValueId op = kNoValue;
  const BudRuntimeFns* fns = nullptr;
  ::bucle::bir::Function* fn = nullptr;
  std::size_t* allocaIdx = nullptr;
  int seq = 0;                 // unique suffix for this witness's blocks
};

// The width at which this scalar may be moved as RAW BYTES, or 0 when its
// in-memory representation is not its canonical encoding and a byte move would
// therefore transfer the wrong number of them.
//
// Checked rather than assumed, and the check earns its keep: `char` fails it.
// A scalar that fails takes the converting primitive instead, and — this is the
// part worth stating — an ARRAY of one may not take the bulk fast path, because
// its elements are eight bytes apart in memory and one byte apart in the file.
long long bud_scalar_move_width(const ::bucle::sem::Type* ty) {
  const long long code = bud_scalar_code(ty);
  if (code == 0) return 0;
  const long long canonical = bud_canonical_width(code);
  return (impl_scalar_storage_bytes(ty) == canonical) ? canonical : 0;
}

void bud_emit_node(LoweringContext& C, const ::bucle::sem::Type* ty,
                   ValueId addr, BudEmit& E, const BudRuntimeFns& fns);

// call one of the container's neutral walk primitives, or one of the language's
// collection accessors. ensure_fn takes an initializer_list, and every argument
// list here is built at run time, so this is its vector-shaped twin.
ValueId bud_call(LoweringContext& C, const char* name, Type* ret,
                 const std::vector<Type*>& argTys,
                 const std::vector<ValueId>& args) {
  if (!name) return kNoValue;
  Function* f = nullptr;
  for (auto& existing : C.M.funcs)
    if (existing.name == name) { f = &existing; break; }
  if (!f) f = &C.B.createFunction(name, C.B.typeFnV(ret, argTys));
  return C.B.call_v(*f, args, ret);
}

// A heap collection node: the one shape that has to know which way it is going.
//
// WRITE walks what is there. READ transfers the count, then rebuilds — which is
// why the two arms are not one loop with a flag: a read has to resize or clear
// before it has an element address to walk into, and a write must not.
void bud_emit_collection(LoweringContext& C, const ::bucle::sem::Type* ty,
                         ValueId addr, BudEmit& E, const BudRuntimeFns& fns) {
  using K = ::bucle::sem::TypeKind;
  Type* i64Ty = C.B.typeI64();
  Type* voidTy = C.B.typeVoid();
  Type* ptrTy = C.B.typePtr(C.B.typeI8());
  const ::bucle::sem::Type* elemTy =
      ty->params.empty() ? nullptr : ty->params[0];
  if (!elemTy) return;

  const std::string elemWitness = impl_ensure_bud_witness(C, elemTy, fns);
  if (elemWitness.empty()) return;
  Type* witnessFnTy = C.B.typeFnV(voidTy, {i64Ty, ptrTy, ptrTy});

  const int id = E.seq++;
  const std::string sfx = "_" + std::to_string(id);
  auto blk = [&](const char* stem) { return std::string(stem) + sfx; };

  // The heap leaf's presence tag, and DG-1-18-J1's identity table behind it.
  //
  // A leaf is null, present, or - in the format, never from this reader - a
  // back-reference. BUCHAR/1-18F made the container decline the third in both
  // directions, because a collection is rebuilt through the language's own
  // insertion and an insertion COPIES IN: two elements installed from one
  // object come back as two objects whatever the file said, and the object a
  // back-reference named was the staging value that insertion had already
  // cloned and released. So no branch is emitted for it here. The witness asks
  // for the tag, the container reports a file carrying one, and the walk stops
  // with a status rather than retaining freed memory.
  //
  // Strings never take part either way - see bucle_bud_walk_shared's note.
  ValueId handle = C.B.load_ty(ptrTy, addr);
  (void)bud_call(C, "bucle_bud_walk_shared", i64Ty, {ptrTy, ptrTy},
                 {E.walk, handle});
  C.B.br(blk("bud_own"));

  (void)C.B.createBlock(*E.fn, blk("bud_own"));
  ValueId isRead = C.B.icmp_i64(::bucle::bir::ICmpPred::EQ, E.op,
                                C.B.const_i64(1));
  C.B.cond_br(isRead, blk("bud_read"), blk("bud_write"));

  Type* elemBir = bir_type_inline(C, elemTy);
  ValueId elemSize = C.B.size_of_ty(elemBir);
  const long long rank =
      (ty->kind == K::DynArray && ty->dynArrayRank > 0) ? ty->dynArrayRank : 1;

  // ── write ────────────────────────────────────────────────────────────────
  (void)C.B.createBlock(*E.fn, blk("bud_write"));
  {
    ValueId h = C.B.load_ty(ptrTy, addr);
    ValueId count = kNoValue;
    if (ty->kind == K::DynArray) {
      // Every extent travels: a heap array's extents are runtime state, so the
      // descriptor declared them dynamic and the record carries them.
      for (long long axis = 0; axis < rank; ++axis) {
        ValueId extent = bud_call(C, fns.arrayExtent, i64Ty, {ptrTy, i64Ty},
                                  {h, C.B.const_i64(axis)});
        (void)bud_call(C, "bucle_bud_walk_count", i64Ty, {ptrTy, i64Ty},
                       {E.walk, extent});
      }
      count = bud_call(C, fns.arrayLen, i64Ty, {ptrTy}, {h});
    } else if (ty->kind == K::List) {
      count = bud_call(C, fns.listLen, i64Ty, {ptrTy}, {h});
      count = bud_call(C, "bucle_bud_walk_count", i64Ty, {ptrTy, i64Ty},
                       {E.walk, count});
    } else {
      count = bud_call(C, fns.setLen, i64Ty, {ptrTy}, {h});
      count = bud_call(C, "bucle_bud_walk_count", i64Ty, {ptrTy, i64Ty},
                       {E.walk, count});
    }

    if (ty->kind == K::HashSet) {
      // A hash table is iterated by slot probe, over capacity rather than over
      // count, testing the language's own occupancy encoding.
      ValueId capacity = bud_call(C, fns.setCapacity, i64Ty, {ptrTy}, {h});
      ValueId slot = C.B.alloca_ty_hoisted(i64Ty, &E.fn->blocks.front(),
                                           *E.allocaIdx);
      C.B.store_ty(i64Ty, slot, C.B.const_i64(0));
      C.B.br(blk("bud_wset_head"));

      (void)C.B.createBlock(*E.fn, blk("bud_wset_head"));
      ValueId i = C.B.load_ty(i64Ty, slot);
      C.B.cond_br(C.B.icmp_i64(::bucle::bir::ICmpPred::SLT, i, capacity),
                  blk("bud_wset_probe"), blk("bud_join"));

      (void)C.B.createBlock(*E.fn, blk("bud_wset_probe"));
      ValueId idx = C.B.load_ty(i64Ty, slot);
      ValueId state = bud_call(C, fns.setSlotState, i64Ty, {ptrTy, i64Ty},
                               {h, idx});
      C.B.cond_br(C.B.icmp_i64(::bucle::bir::ICmpPred::EQ, state,
                               C.B.const_i64(fns.setOccupiedState)),
                  blk("bud_wset_elem"), blk("bud_wset_step"));

      (void)C.B.createBlock(*E.fn, blk("bud_wset_elem"));
      ValueId key = bud_call(C, fns.setSlotKey, ptrTy, {ptrTy, i64Ty},
                             {h, C.B.load_ty(i64Ty, slot)});
      (void)C.B.call_indirect_v(witnessFnTy,
                                C.B.fn_addr(elemWitness,
                                            C.B.typePtr(witnessFnTy)),
                                {E.op, key, E.walk});
      C.B.br(blk("bud_wset_step"));

      (void)C.B.createBlock(*E.fn, blk("bud_wset_step"));
      C.B.store_ty(i64Ty, slot,
                   C.B.add_i64(C.B.load_ty(i64Ty, slot), C.B.const_i64(1)));
      C.B.br(blk("bud_wset_head"));
    } else {
      const char* addrFn =
          (ty->kind == K::List) ? fns.listElemAddr : fns.arrayFlatAddr;
      ValueId iSlot = C.B.alloca_ty_hoisted(i64Ty, &E.fn->blocks.front(),
                                            *E.allocaIdx);
      C.B.store_ty(i64Ty, iSlot, C.B.const_i64(0));
      C.B.br(blk("bud_wseq_head"));

      (void)C.B.createBlock(*E.fn, blk("bud_wseq_head"));
      ValueId i = C.B.load_ty(i64Ty, iSlot);
      C.B.cond_br(C.B.icmp_i64(::bucle::bir::ICmpPred::SLT, i, count),
                  blk("bud_wseq_body"), blk("bud_join"));

      (void)C.B.createBlock(*E.fn, blk("bud_wseq_body"));
      ValueId ea = bud_call(C, addrFn, ptrTy, {ptrTy, i64Ty},
                            {h, C.B.load_ty(i64Ty, iSlot)});
      (void)C.B.call_indirect_v(witnessFnTy,
                                C.B.fn_addr(elemWitness,
                                            C.B.typePtr(witnessFnTy)),
                                {E.op, ea, E.walk});
      C.B.store_ty(i64Ty, iSlot,
                   C.B.add_i64(C.B.load_ty(i64Ty, iSlot), C.B.const_i64(1)));
      C.B.br(blk("bud_wseq_head"));
    }
  }

  // ── read ─────────────────────────────────────────────────────────────────
  (void)C.B.createBlock(*E.fn, blk("bud_read"));
  {
    ValueId shapeBuf = kNoValue;
    ValueId count = kNoValue;
    if (ty->kind == K::DynArray) {
      shapeBuf = C.B.alloca_array_const(i64Ty, rank, &E.fn->blocks.front(),
                                        *E.allocaIdx);
      ValueId total = C.B.const_i64(1);
      for (long long axis = 0; axis < rank; ++axis) {
        ValueId extent = bud_call(C, "bucle_bud_walk_count", i64Ty,
                                  {ptrTy, i64Ty}, {E.walk, C.B.const_i64(0)});
        C.B.store_ty(i64Ty, C.B.gep(i64Ty, shapeBuf, C.B.const_i64(axis)),
                     extent);
        // Bounded as it accumulates, so no intermediate product can wrap and
        // no extent the file invented can reach the language's resize.
        total = bud_call(C, "bucle_bud_walk_bound", i64Ty,
                         {ptrTy, i64Ty, i64Ty}, {E.walk, total, extent});
      }
      // The PRODUCT is what a resize allocates, so the product is what has to
      // be bounded: three extents that each look plausible multiply to one that
      // is not, and the language's checked resize would abort the program on it
      // rather than report the file (DG-1-18-C).
      count = total;
    } else {
      count = bud_call(C, "bucle_bud_walk_count", i64Ty, {ptrTy, i64Ty},
                       {E.walk, C.B.const_i64(0)});
      count = bud_call(C, "bucle_bud_walk_bound", i64Ty, {ptrTy, i64Ty, i64Ty},
                       {E.walk, count, C.B.const_i64(1)});
    }

    // A count read from a failed walk is 0, and a genuine 0 is a legitimate
    // empty collection — indistinguishable. Resizing on a garbage length is the
    // one thing the container's latched no-op cannot make harmless, so this is
    // the single place a witness asks whether the walk is still good.
    ValueId failed = bud_call(C, "bucle_bud_walk_failed", i64Ty, {ptrTy},
                              {E.walk});
    C.B.cond_br(C.B.icmp_i64(::bucle::bir::ICmpPred::NE, failed,
                             C.B.const_i64(0)),
                blk("bud_join"), blk("bud_rebuild"));

    (void)C.B.createBlock(*E.fn, blk("bud_rebuild"));
    // The destination may hold no collection at all — a fresh temporary is
    // null-initialized — so one is made before it is filled.
    ValueId existing = C.B.load_ty(ptrTy, addr);
    C.B.cond_br(C.B.icmp_i64(::bucle::bir::ICmpPred::EQ, existing,
                             C.B.ptr_null(ptrTy)),
                blk("bud_make"), blk("bud_have"));

    (void)C.B.createBlock(*E.fn, blk("bud_make"));
    // The language builds it, marking included — see BudRuntimeFns::makeEmpty
    // for why this one operation cannot be a name. A collection built without
    // its element marking never releases what it holds.
    ValueId made = fns.makeEmpty ? fns.makeEmpty(C, ty) : kNoValue;
    if (made != kNoValue) C.B.store_ty(ptrTy, addr, made);
    C.B.br(blk("bud_have"));

    (void)C.B.createBlock(*E.fn, blk("bud_have"));
    ValueId h = C.B.load_ty(ptrTy, addr);
    // NO IDENTITY TABLE ON THE READ SIDE (BUCHAR/1-28). It used to register
    // this collection here, before its elements, so that a back-reference from
    // inside it could name it. 1-18F made the container DECLINE every
    // back-reference on read - a collection is rebuilt through the language's
    // own insertion, and an insertion copies in - so nothing has consulted the
    // read-side table since, and registering every collection of every record
    // was a per-record allocation with no reader. The write side keeps its
    // table in bucle_bud_walk_shared, where it is what makes a value that does
    // share a leaf report io_invalid instead of being followed forever.

    if (ty->kind == K::DynArray) {
      // BUCHAR/1-33 gave the language's resize a per-element-type constructor
      // for the slots growth exposes. This caller passes none, and must: the
      // loop directly below writes every one of `count` slots through the
      // element walk, so a constructed slot would be overwritten and its leaf
      // leaked. A null third argument is the zero-fill this call always had.
      (void)bud_call(C, fns.arrayResizeNd, voidTy, {ptrTy, ptrTy, ptrTy},
                     {h, shapeBuf, C.B.ptr_null(ptrTy)});
      ValueId iSlot = C.B.alloca_ty_hoisted(i64Ty, &E.fn->blocks.front(),
                                            *E.allocaIdx);
      C.B.store_ty(i64Ty, iSlot, C.B.const_i64(0));
      C.B.br(blk("bud_rarr_head"));

      (void)C.B.createBlock(*E.fn, blk("bud_rarr_head"));
      C.B.cond_br(C.B.icmp_i64(::bucle::bir::ICmpPred::SLT,
                               C.B.load_ty(i64Ty, iSlot), count),
                  blk("bud_rarr_body"), blk("bud_join"));

      (void)C.B.createBlock(*E.fn, blk("bud_rarr_body"));
      ValueId ea = bud_call(C, fns.arrayFlatAddr, ptrTy, {ptrTy, i64Ty},
                            {h, C.B.load_ty(i64Ty, iSlot)});
      (void)C.B.call_indirect_v(witnessFnTy,
                                C.B.fn_addr(elemWitness,
                                            C.B.typePtr(witnessFnTy)),
                                {E.op, ea, E.walk});
      C.B.store_ty(i64Ty, iSlot,
                   C.B.add_i64(C.B.load_ty(i64Ty, iSlot), C.B.const_i64(1)));
      C.B.br(blk("bud_rarr_head"));
    } else {
      // A list and a set are both rebuilt from empty through their own
      // insertion entry point, so the reconstruction cannot depend on either's
      // internal layout: an element is built in a scratch slot and handed over.
      const bool isSet = (ty->kind == K::HashSet);
      (void)bud_call(C, isSet ? fns.setClear : fns.listClear, voidTy, {ptrTy},
                     {h});
      if (!isSet)
        (void)bud_call(C, fns.listReserve, voidTy, {ptrTy, i64Ty}, {h, count});

      // AN INSERTION IS A COPY-IN, NOT A MOVE, and that decides the shape of
      // both arms below. A language's append and add take their OWN reference
      // to what they are handed — retaining a string leaf, deep-cloning a
      // collection one — so a walk that built a value at +1 and then inserted
      // it would leave the staging slot owning a reference nothing releases.
      // That is a leak, not a crash, and it is invisible to every check except
      // a heap balance.
      //
      // So both build in a staging slot, insert, and then release what they
      // built. `destroyValue` is what makes that balance.
      //
      // AN EARLIER VERSION APPENDED AN EMPTY ELEMENT AND WALKED INTO THE LIST'S
      // OWN STORAGE, which needs no release and is cheaper. It is wrong, and
      // the way it is wrong is worth recording: copy-in on a COLLECTION element
      // deep-clones, and a zeroed element slot holds a null collection pointer,
      // so appending one dereferences null. `list[myrecord]` survived it —
      // copy-in on a record retains its leaves, and retaining null is harmless —
      // and `list[list[int]]` segfaulted. One shape passing is not evidence for
      // the other, and uniformity here costs a retain per element.
      ValueId scratch = C.B.alloca_ty_hoisted(elemBir, &E.fn->blocks.front(),
                                              *E.allocaIdx);
      ValueId iSlot = C.B.alloca_ty_hoisted(i64Ty, &E.fn->blocks.front(),
                                            *E.allocaIdx);
      C.B.store_ty(i64Ty, iSlot, C.B.const_i64(0));
      C.B.br(blk("bud_rseq_head"));

      (void)C.B.createBlock(*E.fn, blk("bud_rseq_head"));
      C.B.cond_br(C.B.icmp_i64(::bucle::bir::ICmpPred::SLT,
                               C.B.load_ty(i64Ty, iSlot), count),
                  blk("bud_rseq_body"), blk("bud_join"));

      (void)C.B.createBlock(*E.fn, blk("bud_rseq_body"));
      // Zeroed either way, so the element witness sees null ARC slots and
      // installs at +1 rather than releasing a stale pointer from the previous
      // iteration.
      C.B.memset(scratch, C.B.const_int(C.B.typeI8(), 0), elemSize);
      (void)C.B.call_indirect_v(witnessFnTy,
                                C.B.fn_addr(elemWitness,
                                            C.B.typePtr(witnessFnTy)),
                                {E.op, scratch, E.walk});
      // AN ELEMENT THE WALK DID NOT BUILD IS NOT INSERTED (BUCHAR/1-18F).
      //
      // Every container primitive is a no-op once the walk has latched a
      // failure, which is what lets a witness be straight-line code — but the
      // INSERTION below is the language's, and it runs whatever the walk did.
      // A failure part-way through an element leaves the staging slot as the
      // memset left it, and a zeroed slot holds a NULL collection pointer:
      // copy-in on a collection element deep-clones what it is handed, so
      // appending one dereferences null. Any damaged file whose element is a
      // list, set or dynarray therefore terminated the program where the
      // campaign promises a status (DG-1-18-C), and a `list[myrecord]` survived
      // it only because retaining a null leaf is harmless.
      //
      // The half-built value is still destroyed: a walk that installed a string
      // and then failed owns it, and abandoning the slot without releasing
      // would trade a crash for a leak.
      ValueId built = bud_call(C, "bucle_bud_walk_failed", i64Ty, {ptrTy},
                               {E.walk});
      C.B.cond_br(C.B.icmp_i64(::bucle::bir::ICmpPred::NE, built,
                               C.B.const_i64(0)),
                  blk("bud_rseq_drop"), blk("bud_rseq_insert"));

      (void)C.B.createBlock(*E.fn, blk("bud_rseq_drop"));
      if (fns.destroyValue) fns.destroyValue(C, elemTy, scratch);
      C.B.br(blk("bud_join"));

      (void)C.B.createBlock(*E.fn, blk("bud_rseq_insert"));
      if (isSet)
        (void)bud_call(C, fns.setAdd, i64Ty, {ptrTy, ptrTy}, {h, scratch});
      else
        (void)bud_call(C, fns.listAppend, voidTy, {ptrTy, ptrTy}, {h, scratch});
      if (fns.destroyValue) fns.destroyValue(C, elemTy, scratch);
      C.B.store_ty(i64Ty, iSlot,
                   C.B.add_i64(C.B.load_ty(i64Ty, iSlot), C.B.const_i64(1)));
      C.B.br(blk("bud_rseq_head"));
    }
  }

  (void)C.B.createBlock(*E.fn, blk("bud_join"));
}

// An associative node: the set's probe, with a second run beside it.
//
// SEPARATE FROM bud_emit_collection RATHER THAN A BRANCH INSIDE IT, and the
// reason is structural rather than stylistic. Every line of that function is
// written around ONE element type — one `params[0]`, one witness, one BIR type,
// one staging slot — and a map has two of each. Threading a second everywhere
// would make three working shapes pay for a fourth, in the one function where a
// mistake is a corrupt file rather than a compile error.
//
// What IS shared is the discipline, reproduced exactly: the presence tag and
// its identity probe, the split on the walk's direction, the count bounded
// before anything is built from it, the failed-walk check before a rebuild,
// and — the rule BUCHAR/1-18F paid for — an element the walk did not finish is
// destroyed and never inserted.
void bud_emit_map(LoweringContext& C, const ::bucle::sem::Type* ty,
                  ValueId addr, BudEmit& E, const BudRuntimeFns& fns) {
  Type* i64Ty = C.B.typeI64();
  Type* voidTy = C.B.typeVoid();
  Type* ptrTy = C.B.typePtr(C.B.typeI8());
  if (ty->params.size() < 2) return;
  const ::bucle::sem::Type* keyTy = ty->params[0];
  const ::bucle::sem::Type* valueTy = ty->params[1];
  if (!keyTy || !valueTy) return;

  const std::string keyWitness = impl_ensure_bud_witness(C, keyTy, fns);
  const std::string valueWitness = impl_ensure_bud_witness(C, valueTy, fns);
  if (keyWitness.empty() || valueWitness.empty()) return;
  Type* witnessFnTy = C.B.typeFnV(voidTy, {i64Ty, ptrTy, ptrTy});
  auto callWitness = [&](const std::string& name, ValueId target) {
    (void)C.B.call_indirect_v(witnessFnTy,
                              C.B.fn_addr(name, C.B.typePtr(witnessFnTy)),
                              {E.op, target, E.walk});
  };

  const int id = E.seq++;
  const std::string sfx = "_" + std::to_string(id);
  auto blk = [&](const char* stem) { return std::string(stem) + sfx; };

  ValueId handle = C.B.load_ty(ptrTy, addr);
  (void)bud_call(C, "bucle_bud_walk_shared", i64Ty, {ptrTy, ptrTy},
                 {E.walk, handle});
  C.B.br(blk("bud_own"));

  (void)C.B.createBlock(*E.fn, blk("bud_own"));
  ValueId isRead = C.B.icmp_i64(::bucle::bir::ICmpPred::EQ, E.op,
                                C.B.const_i64(1));
  C.B.cond_br(isRead, blk("bud_read"), blk("bud_write"));

  Type* keyBir = bir_type_inline(C, keyTy);
  Type* valueBir = bir_type_inline(C, valueTy);

  // ── write ────────────────────────────────────────────────────────────────
  (void)C.B.createBlock(*E.fn, blk("bud_write"));
  {
    ValueId h = C.B.load_ty(ptrTy, addr);
    ValueId count = bud_call(C, fns.mapLen, i64Ty, {ptrTy}, {h});
    (void)bud_call(C, "bucle_bud_walk_count", i64Ty, {ptrTy, i64Ty},
                   {E.walk, count});
    // Over CAPACITY, testing occupancy, exactly as a set is walked: the live
    // pairs are scattered across the bucket array and their order is not a
    // property of the value.
    ValueId capacity = bud_call(C, fns.mapCapacity, i64Ty, {ptrTy}, {h});
    ValueId slot = C.B.alloca_ty_hoisted(i64Ty, &E.fn->blocks.front(),
                                         *E.allocaIdx);
    C.B.store_ty(i64Ty, slot, C.B.const_i64(0));
    C.B.br(blk("bud_wmap_head"));

    (void)C.B.createBlock(*E.fn, blk("bud_wmap_head"));
    C.B.cond_br(C.B.icmp_i64(::bucle::bir::ICmpPred::SLT,
                             C.B.load_ty(i64Ty, slot), capacity),
                blk("bud_wmap_probe"), blk("bud_join"));

    (void)C.B.createBlock(*E.fn, blk("bud_wmap_probe"));
    ValueId state = bud_call(C, fns.mapSlotState, i64Ty, {ptrTy, i64Ty},
                             {h, C.B.load_ty(i64Ty, slot)});
    C.B.cond_br(C.B.icmp_i64(::bucle::bir::ICmpPred::EQ, state,
                             C.B.const_i64(fns.mapOccupiedState)),
                blk("bud_wmap_pair"), blk("bud_wmap_step"));

    (void)C.B.createBlock(*E.fn, blk("bud_wmap_pair"));
    // Key then value, which is the interleaving the format states.
    ValueId keyAddr = bud_call(C, fns.mapSlotKey, ptrTy, {ptrTy, i64Ty},
                               {h, C.B.load_ty(i64Ty, slot)});
    callWitness(keyWitness, keyAddr);
    ValueId valueAddr = bud_call(C, fns.mapSlotValue, ptrTy, {ptrTy, i64Ty},
                                 {h, C.B.load_ty(i64Ty, slot)});
    callWitness(valueWitness, valueAddr);
    C.B.br(blk("bud_wmap_step"));

    (void)C.B.createBlock(*E.fn, blk("bud_wmap_step"));
    C.B.store_ty(i64Ty, slot,
                 C.B.add_i64(C.B.load_ty(i64Ty, slot), C.B.const_i64(1)));
    C.B.br(blk("bud_wmap_head"));
  }

  // ── read ─────────────────────────────────────────────────────────────────
  (void)C.B.createBlock(*E.fn, blk("bud_read"));
  {
    ValueId count = bud_call(C, "bucle_bud_walk_count", i64Ty, {ptrTy, i64Ty},
                             {E.walk, C.B.const_i64(0)});
    // A pair costs at least two payload bytes, but the bound is stated at one
    // per pair for the reason the sequence arm states one per element: it
    // refuses exactly the counts no file of this size can honour, and claiming
    // more would refuse a legitimate file of very small pairs.
    count = bud_call(C, "bucle_bud_walk_bound", i64Ty, {ptrTy, i64Ty, i64Ty},
                     {E.walk, count, C.B.const_i64(1)});
    ValueId failed = bud_call(C, "bucle_bud_walk_failed", i64Ty, {ptrTy},
                              {E.walk});
    C.B.cond_br(C.B.icmp_i64(::bucle::bir::ICmpPred::NE, failed,
                             C.B.const_i64(0)),
                blk("bud_join"), blk("bud_rebuild"));

    (void)C.B.createBlock(*E.fn, blk("bud_rebuild"));
    ValueId existing = C.B.load_ty(ptrTy, addr);
    C.B.cond_br(C.B.icmp_i64(::bucle::bir::ICmpPred::EQ, existing,
                             C.B.ptr_null(ptrTy)),
                blk("bud_make"), blk("bud_have"));

    (void)C.B.createBlock(*E.fn, blk("bud_make"));
    ValueId made = fns.makeEmpty ? fns.makeEmpty(C, ty) : kNoValue;
    if (made != kNoValue) C.B.store_ty(ptrTy, addr, made);
    C.B.br(blk("bud_have"));

    (void)C.B.createBlock(*E.fn, blk("bud_have"));
    ValueId h = C.B.load_ty(ptrTy, addr);
    (void)bud_call(C, fns.mapClear, voidTy, {ptrTy}, {h});
    // Sized once for what the file says it holds. Without it an n-pair load
    // rehashes log2(n) times, each rehash rewriting every pair placed so far.
    if (fns.mapReserve)
      (void)bud_call(C, fns.mapReserve, voidTy, {ptrTy, i64Ty}, {h, count});

    ValueId keyScratch = C.B.alloca_ty_hoisted(keyBir, &E.fn->blocks.front(),
                                               *E.allocaIdx);
    ValueId valueScratch = C.B.alloca_ty_hoisted(valueBir,
                                                 &E.fn->blocks.front(),
                                                 *E.allocaIdx);
    ValueId keySize = C.B.size_of_ty(keyBir);
    ValueId valueSize = C.B.size_of_ty(valueBir);
    ValueId iSlot = C.B.alloca_ty_hoisted(i64Ty, &E.fn->blocks.front(),
                                          *E.allocaIdx);
    C.B.store_ty(i64Ty, iSlot, C.B.const_i64(0));
    C.B.br(blk("bud_rmap_head"));

    (void)C.B.createBlock(*E.fn, blk("bud_rmap_head"));
    C.B.cond_br(C.B.icmp_i64(::bucle::bir::ICmpPred::SLT,
                             C.B.load_ty(i64Ty, iSlot), count),
                blk("bud_rmap_body"), blk("bud_join"));

    (void)C.B.createBlock(*E.fn, blk("bud_rmap_body"));
    // Both zeroed every iteration, so each witness sees null ARC slots and
    // installs at +1 rather than releasing a stale pointer from the last pair.
    C.B.memset(keyScratch, C.B.const_int(C.B.typeI8(), 0), keySize);
    C.B.memset(valueScratch, C.B.const_int(C.B.typeI8(), 0), valueSize);
    callWitness(keyWitness, keyScratch);
    callWitness(valueWitness, valueScratch);

    // BOTH HALVES, OR NEITHER — BUCHAR/1-18F's rule, widened to a pair. A file
    // that fails between the key and the value leaves two staging slots in
    // different states, and the insertion below is the LANGUAGE's: it runs
    // whatever the walk did. Inserting a half-read pair would install a key
    // against a zeroed value, and where that value is a collection the
    // language's copy-in deep-clones a null pointer.
    //
    // Both are still destroyed: a walk that installed a string into the key and
    // then failed owns it, and abandoning the slot trades a crash for a leak.
    ValueId built = bud_call(C, "bucle_bud_walk_failed", i64Ty, {ptrTy},
                             {E.walk});
    C.B.cond_br(C.B.icmp_i64(::bucle::bir::ICmpPred::NE, built,
                             C.B.const_i64(0)),
                blk("bud_rmap_drop"), blk("bud_rmap_insert"));

    (void)C.B.createBlock(*E.fn, blk("bud_rmap_drop"));
    if (fns.destroyValue) {
      fns.destroyValue(C, keyTy, keyScratch);
      fns.destroyValue(C, valueTy, valueScratch);
    }
    C.B.br(blk("bud_join"));

    (void)C.B.createBlock(*E.fn, blk("bud_rmap_insert"));
    // INSERT-OR-REPLACE, never a strict insert. The format admits a repeated
    // key and says the last occurrence wins (DG-1-36-C), so a strict insert
    // would refuse — or, in the runtime that prompted the rule, abort the
    // process — on a file this container promises to load.
    (void)bud_call(C, fns.mapPut, i64Ty, {ptrTy, ptrTy, ptrTy},
                   {h, keyScratch, valueScratch});
    // The insertion copied in, so the staging slots still own what they hold.
    if (fns.destroyValue) {
      fns.destroyValue(C, keyTy, keyScratch);
      fns.destroyValue(C, valueTy, valueScratch);
    }
    C.B.store_ty(i64Ty, iSlot,
                 C.B.add_i64(C.B.load_ty(i64Ty, iSlot), C.B.const_i64(1)));
    C.B.br(blk("bud_rmap_head"));
  }

  (void)C.B.createBlock(*E.fn, blk("bud_join"));
}

// A tagged union: the first node whose sub-walk is chosen by a value read out
// of the file rather than by the static type.
//
// THE READ ARM BUILDS INTO A SCRATCH AND COMMITS ONCE, which is what makes a
// failed load leave its destination as it found it (BUCHAR/1-28). Writing the
// tag into the destination and then walking its payload would be shorter and
// would leave a half-built union behind on any damaged file - a tag saying
// `string` over payload bytes that are not a string handle, which the next
// release would follow.
//
// The commit is a MOVE, not a copy: the scratch owns whatever the walk
// installed at +1, and the destination takes that reference rather than
// retaining a second one.
void bud_emit_variant(LoweringContext& C, const ::bucle::sem::Type* ty,
                      ValueId addr, BudEmit& E, const BudRuntimeFns& fns) {
  Type* i64Ty = C.B.typeI64();
  Type* ptrTy = C.B.typePtr(C.B.typeI8());
  const std::size_t count = ty->params.size();
  if (count == 0) return;

  Type* birTy = bir_type(C, ty);
  const long long payloadBytes =
      static_cast<long long>(ty->taggedUnionPayloadBytes);
  if (payloadBytes <= 0) return;

  const int id = E.seq++;
  const std::string sfx = "_" + std::to_string(id);
  auto blk = [&](const char* stem) { return std::string(stem) + sfx; };

  ValueId isRead = C.B.icmp_i64(::bucle::bir::ICmpPred::EQ, E.op,
                                C.B.const_i64(1));
  C.B.cond_br(isRead, blk("bud_vread"), blk("bud_vwrite"));

  // Dispatch on `tag` at `base`: one arm per alternative, each walking that
  // alternative into the payload at `base` + 1. Emitted twice, once per
  // direction, because the two carry different surrounding work and sharing
  // them would need a phi over a block the caller has not created.
  auto emitArms = [&](ValueId tag, ValueId base, const char* stem) {
    const std::string doneLabel = blk(stem) + "_done";
    for (std::size_t i = 0; i < count; ++i) {
      const std::string armLabel =
          blk(stem) + "_arm" + std::to_string(i);
      const std::string nextLabel =
          blk(stem) + "_next" + std::to_string(i);
      ValueId active = C.B.icmp_i64(::bucle::bir::ICmpPred::EQ, tag,
                                    C.B.const_i64(static_cast<long long>(i)));
      C.B.cond_br(active, armLabel, nextLabel);
      (void)C.B.createBlock(*E.fn, armLabel);
      bud_emit_node(C, ty->params[i], C.B.gep_struct(birTy, base, 1), E, fns);
      C.B.br(doneLabel);
      (void)C.B.createBlock(*E.fn, nextLabel);
    }
    // A tag no arm claimed cannot arrive: the write side read it out of a live
    // value and the read side had it bounded by bucle_bud_walk_tag. The fall
    // through is what an unreachable default has to be in straight-line BIR.
    C.B.br(doneLabel);
    (void)C.B.createBlock(*E.fn, doneLabel);
  };

  // ── write ────────────────────────────────────────────────────────────────
  (void)C.B.createBlock(*E.fn, blk("bud_vwrite"));
  {
    ValueId tag = C.B.load_ty(i64Ty, C.B.gep_struct(birTy, addr, 0));
    (void)bud_call(C, "bucle_bud_walk_tag", i64Ty, {ptrTy, i64Ty, i64Ty},
                   {E.walk, tag, C.B.const_i64(static_cast<long long>(count))});
    emitArms(tag, addr, "bud_vw");
    C.B.br(blk("bud_vjoin"));
  }

  // ── read ─────────────────────────────────────────────────────────────────
  (void)C.B.createBlock(*E.fn, blk("bud_vread"));
  {
    ValueId tag = bud_call(
        C, "bucle_bud_walk_tag", i64Ty, {ptrTy, i64Ty, i64Ty},
        {E.walk, C.B.const_i64(0),
         C.B.const_i64(static_cast<long long>(count))});
    // 0 is both a refusal and a legitimate first alternative, so the walk is
    // asked directly rather than inferred from the tag.
    ValueId failed = bud_call(C, "bucle_bud_walk_failed", i64Ty, {ptrTy},
                              {E.walk});
    C.B.cond_br(C.B.icmp_i64(::bucle::bir::ICmpPred::NE, failed,
                             C.B.const_i64(0)),
                blk("bud_vjoin"), blk("bud_vbuild"));

    (void)C.B.createBlock(*E.fn, blk("bud_vbuild"));
    ValueId scratch = C.B.alloca_ty_hoisted(birTy, &E.fn->blocks.front(),
                                            *E.allocaIdx);
    // Zeroed so the alternative's own walk sees a null ARC slot and installs at
    // +1 rather than releasing a stale pointer from a previous record.
    C.B.memset(scratch, C.B.const_int(C.B.typeI8(), 0),
               C.B.size_of_ty(birTy));
    C.B.store_ty(i64Ty, C.B.gep_struct(birTy, scratch, 0), tag);
    emitArms(tag, scratch, "bud_vr");

    ValueId built = bud_call(C, "bucle_bud_walk_failed", i64Ty, {ptrTy},
                             {E.walk});
    C.B.cond_br(C.B.icmp_i64(::bucle::bir::ICmpPred::NE, built,
                             C.B.const_i64(0)),
                blk("bud_vdrop"), blk("bud_vcommit"));

    // A walk that installed a string and then failed owns it. The destination
    // never learned of it, so releasing the scratch is the whole of the repair.
    (void)C.B.createBlock(*E.fn, blk("bud_vdrop"));
    if (fns.destroyValue) fns.destroyValue(C, ty, scratch);
    C.B.br(blk("bud_vjoin"));

    (void)C.B.createBlock(*E.fn, blk("bud_vcommit"));
    // Drop what the destination held, then MOVE the scratch onto it. A copy
    // would leave the scratch owning a reference nothing releases.
    if (fns.destroyValue) fns.destroyValue(C, ty, addr);
    C.B.memcpy(addr, scratch, C.B.size_of_ty(birTy));
    C.B.br(blk("bud_vjoin"));
  }

  (void)C.B.createBlock(*E.fn, blk("bud_vjoin"));
}

void bud_emit_node(LoweringContext& C, const ::bucle::sem::Type* ty,
                   ValueId addr, BudEmit& E, const BudRuntimeFns& fns) {
  using K = ::bucle::sem::TypeKind;
  if (!ty || addr == kNoValue) return;
  Type* i64Ty = C.B.typeI64();
  Type* voidTy = C.B.typeVoid();
  Type* ptrTy = C.B.typePtr(C.B.typeI8());

  const long long scalarCode = bud_scalar_code(ty);
  if (scalarCode != 0) {
    const long long width = bud_scalar_move_width(ty);
    if (width > 0) {
      (void)bud_call(C, "bucle_bud_walk_bytes", voidTy, {ptrTy, ptrTy, i64Ty},
                     {E.walk, addr, C.B.const_i64(width)});
    } else {
      // The widths disagree — `char` today. The converting primitive moves the
      // file's width and clears the rest of the slot on the way in, so a value
      // held wider than it is encoded round-trips exactly.
      (void)bud_call(C, "bucle_bud_walk_narrow", voidTy,
                     {ptrTy, ptrTy, i64Ty, i64Ty},
                     {E.walk, addr, C.B.const_i64(impl_scalar_storage_bytes(ty)),
                      C.B.const_i64(bud_canonical_width(scalarCode))});
    }
    return;
  }

  switch (ty->kind) {
    case K::FixedString: {
      // `{ i32 length, [N+1 x i8] data }` inline, and the format's FIXSTR is a
      // u32 length followed by `capacity` bytes — the same bytes in the same
      // order. The trailing NUL is excluded: it is this representation's
      // invariant, not part of the encoding.
      //
      // NOT one raw move of `4 + capacity` (BUCHAR/1-28D). That is what these
      // bytes are, and it let a file state a length past the capacity: the
      // length landed verbatim, the load reported success, and the first
      // operation that trusted the length read off the end of the buffer. The
      // capacity is a compile-time fact, so it is PASSED to the container,
      // which is the only place that can refuse on it — a frame bound cannot,
      // because a record may well have room for bytes this type does not.
      const long long capacity = ty->fixedStringCapacity;
      (void)bud_call(C, "bucle_bud_walk_fixstr", voidTy, {ptrTy, ptrTy, i64Ty},
                     {E.walk, addr, C.B.const_i64(capacity)});
      return;
    }
    case K::String:
      (void)bud_call(C, "bucle_bud_walk_str", voidTy, {ptrTy, ptrTy},
                     {E.walk, addr});
      return;
    case K::Record: {
      Type* birTy = bir_type(C, ty);
      for (std::size_t i = 0; i < ty->fieldTypes.size(); ++i)
        bud_emit_node(C, ty->fieldTypes[i],
                      C.B.gep_struct(birTy, addr, static_cast<unsigned>(i)),
                      E, fns);
      return;
    }
    case K::Tuple: {
      Type* birTy = bir_type(C, ty);
      for (std::size_t i = 0; i < ty->params.size(); ++i)
        bud_emit_node(C, ty->params[i],
                      C.B.gep_struct(birTy, addr, static_cast<unsigned>(i)),
                      E, fns);
      return;
    }
    case K::StaticArray: {
      const ::bucle::sem::Type* elemTy =
          ty->params.empty() ? nullptr : ty->params[0];
      if (!elemTy) return;
      const long long n = ty->arraySize > 0 ? ty->arraySize : 0;
      Type* inlineTy = bir_type_inline(C, ty);
      const long long elemWidth = bud_scalar_move_width(elemTy);
      if (elemWidth > 0) {
        // The dense fast path INSIDE a walked value. A contiguous run of a
        // scalar whose encoding is its representation moves in one transfer,
        // which is the reference's rule applied to a nested node rather than to
        // a root: an array-of-float field of a record is never walked per
        // element just because something else in the record has to be.
        (void)bud_call(C, "bucle_bud_walk_bytes", voidTy,
                       {ptrTy, ptrTy, i64Ty},
                       {E.walk, addr, C.B.const_i64(n * elemWidth)});
        return;
      }
      for (long long i = 0; i < n; ++i)
        bud_emit_node(C, elemTy, C.B.gep_array(inlineTy, addr, C.B.const_i64(i)),
                      E, fns);
      return;
    }
    case K::List: case K::DynArray: case K::HashSet:
      bud_emit_collection(C, ty, addr, E, fns);
      return;
    case K::HashMap:
      bud_emit_map(C, ty, addr, E, fns);
      return;
    case K::TaggedUnion:
      bud_emit_variant(C, ty, addr, E, fns);
      return;
    default:
      // Refused by the descriptor, and so by semantics before that.
      return;
  }
}

}  // namespace

bool impl_bud_scalar_is_dense(const ::bucle::sem::Type* elem) {
  return bud_scalar_move_width(elem) > 0;
}

std::string impl_ensure_bud_witness(LoweringContext& C,
                                    const ::bucle::sem::Type* semTy,
                                    const BudRuntimeFns& fns) {
  if (!semTy) return {};
  {
    // A type with no descriptor has no witness: the two are one walk, and the
    // descriptor is the cheaper half to ask.
    std::string probe;
    if (!impl_bud_descriptor_block(semTy, probe)) return {};
  }

  const std::string name = "__bud_witness_" + witness_type_key(semTy);
  for (const auto& f : C.B.M->funcs)
    if (f.name == name && !f.blocks.empty()) return name;   // emit-once

  auto* savedF = C.B.F;
  auto* savedBB = C.B.BB;
  auto* savedFn = C.currentFn;

  Type* i64Ty = C.B.typeI64();
  Type* ptrTy = C.B.typePtr(C.B.typeI8());
  Type* fnTy = C.B.typeFnV(C.B.typeVoid(), {i64Ty, ptrTy, ptrTy});
  Function& W = C.B.createFunction(name, fnTy);
  (void)C.B.createBlock(W, "entry");
  ValueId op = C.B.arg(0, i64Ty);
  ValueId slot = C.B.arg(1, ptrTy);
  ValueId walk = C.B.arg(2, ptrTy);

  std::size_t allocaIdx = 0;
  BudEmit E;
  E.walk = walk;
  E.op = op;
  E.fns = &fns;
  E.fn = &W;
  E.allocaIdx = &allocaIdx;

  bud_emit_node(C, semTy, slot, E, fns);
  C.B.ret_void();

  C.B.F = savedF;
  C.B.BB = savedBB;
  C.currentFn = savedFn;
  return name;
}


// ─────────────────────────────────────────────────────────────────────────────
// Dynarray value-semantics helpers (BUCHAR/DYNARRAYVALUEINIT, DG-5-K).
// Tier B: every runtime name arrives via DynArrayRuntimeFns; core hardcodes none.
// Shared by the BUCHAR value-declaration ops and impl_lower_assign below so that
// declaration copy and assignment copy lower identically.
// ─────────────────────────────────────────────────────────────────────────────
::bucle::bir::ValueId impl_dynarray_default_alloc(
    LoweringContext& C, const ::bucle::sem::Type* semTy,
    const DynArrayRuntimeFns& fns,
    const std::vector<::bucle::bir::ValueId>* runtimeExtents) {
  if (!semTy || semTy->kind != ::bucle::sem::TypeKind::DynArray) return kNoValue;
  if (fns.newShapedFn.empty()) return kNoValue;
  const ::bucle::sem::Type* elemSemTy =
      semTy->params.empty() ? nullptr : semTy->params[0];
  const long long rank = semTy->dynArrayRank >= 1 ? semTy->dynArrayRank : 1;
  auto* ptrTy  = C.B.typePtr(C.B.typeI8());
  auto* i64Ty  = C.B.typeI64();
  // Inline element storage size (the byte stride used by the addr helpers).
  Type* elemBir = elemSemTy ? bir_type_inline(C, elemSemTy) : C.B.typeI8();
  ValueId elemSize = C.B.size_of_ty(elemBir);
  const long long ndims = static_cast<long long>(semTy->arrayDims.size());
  // 5-19: per-axis extent. A runtime extent (arrayDims[i] < 0 sentinel) is taken
  // from `runtimeExtents` when the language supplies one; otherwise a negative
  // sentinel is clamped to 0 (a defensive default — a runtime-extent dynarray
  // reaching here without an override, e.g. an as-yet-unsupported module global,
  // allocates empty rather than passing a negative length to the runtime).
  // BUCHAR/6-3: the extents are handed over as one run with the allocation, so
  // the language can size the backing buffer into the same block; an axis past
  // `ndims` stays 0, as the zeroed extent it used to be left at.
  const bool haveRuntime =
      runtimeExtents && static_cast<long long>(runtimeExtents->size()) == rank;
  ValueId extents = C.B.alloca_array_const(i64Ty, rank,
                                           &C.currentFn->blocks.front(),
                                           C.allocaInsertIdx);
  for (long long i = 0; i < rank; ++i) {
    ValueId extent;
    if (i >= ndims)
      extent = C.B.const_i64(0);
    else if (haveRuntime && semTy->arrayDims[i] < 0)
      extent = (*runtimeExtents)[i];
    else
      extent = C.B.const_i64(semTy->arrayDims[i] < 0 ? 0 : semTy->arrayDims[i]);
    C.B.store_ty(i64Ty, C.B.gep(i64Ty, extents, C.B.const_i64(i)), extent);
  }
  Function* newF = ensure_fn(C, fns.newShapedFn, ptrTy, {i64Ty, i64Ty, ptrTy});
  return C.B.call(*newF, {C.B.const_i64(rank), elemSize, extents}, ptrTy);
}

// Store one already-lowered scalar or ARC-pointer literal element `leaf` of type
// `elemSemTy` at `dst`, taking ownership of it: move a fresh value, retain a
// `string` or `bigint`, deep-clone a borrowed collection. `packNarrow` stores a
// narrow integer at its declared width, as an element of an inline static-array
// buffer is packed. BUCHAR/5-43: shared by a dynarray's own elements and the
// scalars of a static-array element, which stored raw and so took no ownership.
static void store_dynarray_literal_scalar(LoweringContext& C,
                                          const ::bucle::sem::Type* elemSemTy,
                                          Type* storeBirTy, ValueId dst,
                                          const ::bucle::ast::BaseASTNode* leaf,
                                          const DynArrayRuntimeFns& fns,
                                          bool packNarrow) {
  if (!C.val.count(leaf) || C.val[leaf] == kNoValue) return;
  // BUCHAR/1-12: a collection element is MOVED into the array — the array
  // takes the producer's +1 and the value stops being a frame temporary.
  // Without this the element was stored borrowed while the frame still
  // released it, so `var a: dynarray[list[int], 2] = [list[int](1, 2), …]`
  // left the array pointing at freed lists: correct output most runs and
  // an intermittent segfault otherwise. The static-array literal path has
  // consumed since 1-11/R1; this is the same rule for the dynarray form.
  // A `string` element is the exception below — it is retained, not moved,
  // so its temporary release is what balances the retain.
  //
  // B3b-(2): only an OWNED element may be moved. `[x, y]` over collection
  // VARIABLES stored their pointers unretained, so the array aliased them —
  // growing `x` grew `d[0]`, a wrong answer in stdout — and then both the
  // array and the variable released the one allocation. A borrowed element
  // is deep-cloned instead, giving the array its own copy, which is the
  // value semantics every other collection position already has. The clone
  // helpers are Tier B: an element kind whose name the language did not
  // supply keeps the previous move.
  ValueId elemVal = impl_widen_to_complex(
      C, elemSemTy, resolved_type(C, leaf), C.val[leaf]);
  // BUCHAR/5-38: an integer element of a `bigint` array is widened into a
  // registered +1, which the retain below shares with the array.
  elemVal = impl_widen_to_bigint(
      C, elemSemTy, resolved_type(C, leaf), elemVal);
  // BUCHAR/1-96: a `char` element of a `string` array, likewise a +1.
  elemVal = impl_widen_char_to_string(
      C, elemSemTy, resolved_type(C, leaf), elemVal);
  // BUCHAR/1-77: a sparse element is a value collection too, and was moved
  // as a pointer, so `[k, k]` over a sparse variable aliased it.
  using K = ::bucle::sem::TypeKind;
  if (elemSemTy &&
      (elemSemTy->kind == K::List || elemSemTy->kind == K::DynArray ||
       elemSemTy->kind == K::HashSet || elemSemTy->kind == K::HashMap ||
       elemSemTy->kind == K::SparseArray ||
       elemSemTy->kind == K::SparseMatrix)) {
    const std::string& elemCloneFn =
        elemSemTy->kind == K::List         ? fns.listCloneFn
      : elemSemTy->kind == K::HashSet      ? fns.setCloneFn
      : elemSemTy->kind == K::HashMap      ? fns.mapCloneFn
      : elemSemTy->kind == K::SparseArray  ? fns.sparseArrayCloneFn
      : elemSemTy->kind == K::SparseMatrix ? fns.sparseMatrixCloneFn
                                           : fns.cloneFn;
    if (!C.consumeArcTemp(elemVal) && !elemCloneFn.empty() &&
        impl_source_is_borrowed_lvalue(C, leaf)) {
      auto* ptrTy = C.B.typePtr(C.B.typeI8());
      Function* cf = ensure_fn(C, elemCloneFn, ptrTy, {ptrTy});
      elemVal = C.B.call(*cf, {elemVal}, ptrTy);
    }
  }
  if (packNarrow)
    impl_store_scalar(C, elemSemTy, storeBirTy, dst, elemVal);
  else
    C.B.store_ty(storeBirTy, dst, elemVal);
  // Element-ARC (follow-up B): the dynarray co-owns a shared-immutable
  // (string) element stored by value — retain it. Balanced by the
  // per-element release in the dynarray destructor.
  // BUCHAR/5-38: a `bigint` is shared-immutable too, and is retained the
  // same way.
  // BUCHAR/1-96: the value stored, which is the widened string for a `char`.
  if (elemSemTy && elemSemTy->kind == ::bucle::sem::TypeKind::String)
    C.B.arc_retain(elemVal);
  else if (elemSemTy && elemSemTy->kind == ::bucle::sem::TypeKind::BigInt)
    C.B.arc_retain(elemVal);
}

void impl_populate_dynarray_from_literal(LoweringContext& C, ValueId arr,
                                         const ::bucle::sem::Type* semTy,
                                         const ::bucle::ast::BaseASTNode* litNode,
                                         const DynArrayRuntimeFns& fns) {
  if (arr == kNoValue || !semTy || !litNode || fns.flatAddrFn.empty()) return;
  if (!C.lowerExprCallback) return;
  const ::bucle::sem::Type* elemSemTy =
      semTy->params.empty() ? nullptr : semTy->params[0];
  Type* elemInlineBir = elemSemTy ? bir_type_inline(C, elemSemTy) : C.B.typeI8();
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  auto* i64Ty = C.B.typeI64();

  // BUCHAR/1-12 D2: a runtime extent is held in arrayDims as a negative sentinel,
  // so it contributes no compile-time factor. Folding it as 1 (which the old
  // `d > 0 ? d : 1` did) collapsed `total` far below the real allocated length
  // and made every literal longer than one element look overlong.
  bool anyRuntimeExtent = false;
  long long total = 1;
  for (long long d : semTy->arrayDims) {
    if (d < 0) anyRuntimeExtent = true;
    else total *= (d > 0 ? d : 1);
  }

  // Flatten nested array literals to row-major leaves (as the static-array path).
  //
  // BUCHAR/5-26: the flatten stops at this array's OWN dimensions when the element
  // type is itself built from a bracket literal. Recursing further would hand a
  // scalar to a collection-typed slot — `dynarray[list[int], 2] = [[1, 2], [3]]`
  // flattened to four integers and stored them as four list pointers. Below `rank`
  // each sub-literal is one element, lowered by its own type's path. A scalar
  // element type keeps the full flatten, so the flat and nested spellings of an
  // ordinary rank-N array are unchanged.
  const bool elemBuiltFromLiteral = elemSemTy &&
      (elemSemTy->kind == ::bucle::sem::TypeKind::StaticArray ||
       elemSemTy->kind == ::bucle::sem::TypeKind::DynArray ||
       elemSemTy->kind == ::bucle::sem::TypeKind::List ||
       elemSemTy->kind == ::bucle::sem::TypeKind::HashSet ||
       elemSemTy->kind == ::bucle::sem::TypeKind::HashMap);
  const long long rank = static_cast<long long>(semTy->arrayDims.size());
  std::vector<const ::bucle::ast::BaseASTNode*> leaves;
  std::function<void(const ::bucle::ast::BaseASTNode*, long long)> flatten =
      [&](const ::bucle::ast::BaseASTNode* n, long long level) {
    if (node_type_is(*n, "ArrayLiteralASTNode")
        && !(elemBuiltFromLiteral && level >= rank)) {
      const ::bucle::ast::BaseASTNode* head = nullptr;
      n->getField("ELEMENTS", head);
      for (const auto* item : collect_sequence_items(head))
        flatten(item, level + 1);
    } else {
      leaves.push_back(n);
    }
  };
  flatten(litNode, 0);
  if (leaves.empty()) return;

  // BUCHAR/1-12 D1: an overlong literal used to return here, after the buffer was
  // allocated and before anything was stored, leaving the whole array zeroed with
  // no diagnostic. A compile-time-extent mismatch is now an SG1 error in sem
  // (DG-INIT-B), so reaching this point with a bad count means a defensive clamp,
  // never a wholesale discard: store what fits and never write past the buffer.
  long long writable = static_cast<long long>(leaves.size());

  if (anyRuntimeExtent) {
    // DG-INIT-B: the real element count is only known at run time, so compare the
    // literal's leaf count against the allocated length and trap on mismatch,
    // reusing the collection-conversion length trap. Every leaf is stored after
    // the guard, because control only reaches it when the counts agree.
    if (!fns.lenFn.empty() && !fns.lengthErrorFn.empty() && C.currentFn) {
      Function* lenF = ensure_fn(C, fns.lenFn, i64Ty, {ptrTy});
      ValueId have = C.B.call(*lenF, {arr}, i64Ty);
      ValueId want = C.B.const_i64(writable);
      ValueId ne = C.B.icmp_i64(::bucle::bir::ICmpPred::NE, want, have);
      // createBlock moves the insertion point, so branch from the captured
      // predecessor rather than from whichever block was created last.
      auto* preBB = C.B.BB;
      auto& errBB = C.B.createBlock(*C.currentFn, C.freshLabel("initlen.err"));
      auto& okBB  = C.B.createBlock(*C.currentFn, C.freshLabel("initlen.ok"));
      C.B.positionAtEnd(preBB);
      C.B.cond_br(ne, errBB.name, okBB.name);
      C.B.positionAtEnd(&errBB);
      Function* errF = ensure_fn(C, fns.lengthErrorFn, C.B.typeVoid(), {i64Ty, i64Ty});
      (void)C.B.call(*errF, {want, have}, C.B.typeVoid());
      C.B.br(okBB.name);  // the helper exits(1); keep the CFG well-formed
      C.B.positionAtEnd(&okBB);
    } else {
      // No guard available (a language that supplies no length names): the
      // allocated capacity is unknowable here, so store nothing rather than
      // risk writing past the buffer.
      writable = 0;
    }
  } else if (writable > total) {
    writable = total;
  }

  Function* flatF = ensure_fn(C, fns.flatAddrFn, ptrTy, {ptrTy, i64Ty});
  long long idx = 0;
  for (const auto* leaf : leaves) {
    if (idx >= writable) break;
    C.lowerExprCallback(leaf);
    ValueId dst = C.B.call(*flatF, {arr, C.B.const_i64(idx)}, ptrTy);
    if (elemSemTy && elemSemTy->kind == ::bucle::sem::TypeKind::FixedString) {
      (void)impl_initialize_fixed_string(C, dst, elemSemTy, leaf);
    } else if (elemSemTy && elemSemTy->kind == ::bucle::sem::TypeKind::StaticArray
               && !elemSemTy->params.empty()) {
      // A static-array element is its base address (exposed via C.addr); bulk-copy
      // its inline [n x T] buffer (impl_copy_aggregate declines a StaticArray,
      // whose `bir_type` decays to a pointer).
      //
      // BUCHAR/5-43: the copy takes ownership of what the buffer holds, as every
      // other aggregate copy does. A sub-literal is no exception: the language
      // lowered it above into an owned buffer, which this MOVES. A named row (a
      // variable, field or element) is borrowed and is copied in through the
      // element type's witness. Both arms used to copy bytes alone: a sub-literal
      // re-lowered its scalars raw, and a row shared its leaves with its source,
      // so every ARC element was released twice and a `variant`, a `string[N]` or
      // a nested array element was stored as a bare scalar.
      ValueId srcAddr = kNoValue;
      auto ait = C.addr.find(leaf);
      if (ait != C.addr.end()) srcAddr = ait->second;
      if (srcAddr == kNoValue && C.val.count(leaf)) srcAddr = C.val[leaf];
      if (srcAddr != kNoValue) {
        C.B.memcpy(dst, srcAddr, C.B.size_of_ty(elemInlineBir));
        take_copied_aggregate_leaves(C, elemSemTy, dst, srcAddr,
                                     impl_source_is_borrowed_lvalue(C, leaf));
      } else if (node_type_is(*leaf, "ArrayLiteralASTNode")) {
        // BUCHAR/5-26: a language whose lowering builds no buffer for a
        // sub-literal leaves no address to copy from, so its scalars are stored
        // straight into the inline element buffer `dst`, each by the element
        // rule. Routing it through the memcpy above instead is what made
        // `dynarray[array[int, 2], 2]` fail BIR verification with "memcpy source
        // must be a pointer".
        Type* subElemBir = bir_storage_type(C, elemSemTy->params[0]);
        const long long subTotal =
            elemSemTy->arraySize > 0 ? elemSemTy->arraySize : 0;
        std::vector<const ::bucle::ast::BaseASTNode*> subLeaves;
        std::function<void(const ::bucle::ast::BaseASTNode*)> subFlatten =
            [&](const ::bucle::ast::BaseASTNode* n) {
          if (node_type_is(*n, "ArrayLiteralASTNode")) {
            const ::bucle::ast::BaseASTNode* head = nullptr;
            n->getField("ELEMENTS", head);
            for (const auto* item : collect_sequence_items(head)) subFlatten(item);
          } else {
            subLeaves.push_back(n);
          }
        };
        subFlatten(leaf);
        long long sub = 0;
        for (const auto* subLeaf : subLeaves) {
          if (sub >= subTotal) break;
          C.lowerExprCallback(subLeaf);
          store_dynarray_literal_scalar(
              C, elemSemTy->params[0], subElemBir,
              C.B.gep(subElemBir, dst, C.B.const_i64(sub)), subLeaf, fns,
              /*packNarrow=*/true);
          ++sub;
        }
      }
    } else if (!impl_copy_aggregate(C, elemSemTy, dst, leaf)) {
      store_dynarray_literal_scalar(C, elemSemTy, elemInlineBir, dst, leaf, fns,
                                    /*packNarrow=*/false);
    }
    ++idx;
  }
}

::bucle::bir::ValueId impl_dynarray_value_from_init(
    LoweringContext& C, const ::bucle::sem::Type* semTy,
    const ::bucle::ast::BaseASTNode* valNode, ValueId preLowered,
    const DynArrayRuntimeFns& fns,
    const std::vector<::bucle::bir::ValueId>* runtimeExtents) {
  // Also serves `list` (B5-1): a `list` is an ARC-pointer collection with the same
  // borrowed→clone / owned→move value semantics as a `dynarray`. Only the
  // clone/move path is meaningful for `list` — the default-alloc and array-literal
  // paths call `impl_dynarray_default_alloc`, which is dynarray-shaped and returns
  // kNoValue for a `list` (so a list-literal RHS falls through to the caller).
  if (!semTy || (semTy->kind != ::bucle::sem::TypeKind::DynArray &&
                 semTy->kind != ::bucle::sem::TypeKind::List))
    return kNoValue;
  auto* ptrTy = C.B.typePtr(C.B.typeI8());

  // No initializer → declaration-driven default-zero allocation.
  if (!valNode) return impl_dynarray_default_alloc(C, semTy, fns, runtimeExtents);

  // Array-literal initializer → allocate + populate by value.
  if (node_type_is(*valNode, "ArrayLiteralASTNode")) {
    // A `list` literal is materialised to an owned list by the language's
    // ArrayLiteral lowering and passed here as `preLowered` (BUCHAR/LISTLITERALINIT);
    // move it. A `dynarray` literal is populated here via the threaded init helpers.
    if (semTy->kind == ::bucle::sem::TypeKind::List) return preLowered;
    ValueId arr = impl_dynarray_default_alloc(C, semTy, fns, runtimeExtents);
    if (arr == kNoValue) return kNoValue;
    impl_populate_dynarray_from_literal(C, arr, semTy, valNode, fns);
    return arr;
  }

  // Resolve the source dynarray pointer (borrowed from an lvalue, or an rvalue).
  ValueId src = preLowered;
  const auto* sym = resolved_symbol(C, valNode);
  if (src == kNoValue) {
    if (sym && slot_for(C, sym) != kNoValue) {
      src = C.B.load_ty(ptrTy, slot_for(C, sym));
    } else if (C.lowerExprCallback) {
      C.lowerExprCallback(valNode);
      if (C.val.count(valNode)) src = C.val[valNode];
    }
  }
  if (src == kNoValue) return kNoValue;

  // Borrowed lvalue (identifier / member / subscript) → deep clone (value
  // semantics). Owned rvalue (e.g. a call result) → move (return as-is).
  //
  // A Parameter is a borrowed lvalue, not an owned rvalue: it names storage the
  // caller still owns. Omitting it moved the caller's buffer into the local, so
  // `var p: dynarray[int,3] = b;` inside a function aliased the argument — the
  // callee then mutated the caller's array through what reads as an independent
  // copy, and releasing either one left the other dangling. Found while writing
  // the 5-8b solvers, whose `var r = b; var p = b;` opening is exactly this
  // shape. `Constant` needs no entry: a `let` binding already arrives as
  // Variable here.
  const bool borrowed =
      (sym && (sym->kind == ::bucle::sem::SymbolKind::Variable
            || sym->kind == ::bucle::sem::SymbolKind::Parameter)) ||
      node_type_is(*valNode, "MemberExprASTNode") ||
      node_type_is(*valNode, "SubscriptASTNode");
  if (borrowed && !fns.cloneFn.empty()) {
    Function* cloneF = ensure_fn(C, fns.cloneFn, ptrTy, {ptrTy});
    return C.B.call(*cloneF, {src}, ptrTy);
  }
  return src;  // move
}

// BUCHAR/1-79: ensure an ARC-owning aggregate's element witness from the
// language's Tier-B table, and return it, or nullptr when the type owns no ARC
// or the table names no collection clones. The witness is emitted once by name,
// so whichever site emits it first fixes its body for every later caller: core
// takes every name the language's own emission passes, `variant` included,
// rather than a subset. A site that only looked a witness up copied a type no
// earlier declaration had emitted one for as bytes, sharing its collections.
static Function* ensure_aggregate_witness_from_table(
    LoweringContext& C, const ::bucle::sem::Type* semTy,
    const std::vector<std::pair<std::string, std::string>>& fnKeys) {
  if (!semTy || !::bucle::sem::helpers::transitivelyOwnsArc(semTy))
    return nullptr;
  if (Function* w = aggregate_witness_if_defined(C, semTy)) return w;
  const auto name = [&](const char* key) -> std::string {
    for (const auto& [k, fn] : fnKeys)
      if (k == key) return fn;
    return std::string();
  };
  const std::string dynCloneFn = name("dynarray");
  const std::string listCloneFn = name("list");
  if (dynCloneFn.empty() || listCloneFn.empty()) return nullptr;
  const std::string setCloneFn = name("set");
  const std::string mapCloneFn = name("assoc");
  const std::string variantCopyinFn = name("variant_copyin");
  const std::string variantRetainFn = name("variant_retain");
  const std::string variantDestroyFn = name("variant_destroy");
  const std::string sparseArrayCloneFn = name("sparsearray");
  const std::string sparseMatrixCloneFn = name("sparsematrix");
  const auto orNull = [](const std::string& fn) {
    return fn.empty() ? nullptr : fn.c_str();
  };
  if (impl_ensure_aggregate_elem_witness(
          C, semTy, dynCloneFn.c_str(), listCloneFn.c_str(), orNull(setCloneFn),
          orNull(mapCloneFn), orNull(variantCopyinFn), orNull(variantRetainFn),
          orNull(variantDestroyFn), orNull(sparseArrayCloneFn),
          orNull(sparseMatrixCloneFn)).empty())
    return nullptr;
  return aggregate_witness_if_defined(C, semTy);
}

// BUCHAR/1-12: install the element-ARC discipline on a collection the caller has
// just built from scratch, so its destructor releases what it owns. Which marker
// applies is decided by the element's TypeKind (generic, Tier A); the marker and
// clone names are language-supplied through the same key table that already
// carries the dynarray init helpers (Tier B, LA2). A collection whose element
// owns nothing, or a language that supplies no marker names, is left untouched.
static void emit_collection_elem_mark(
    LoweringContext& C, ValueId coll, const ::bucle::sem::Type* collSemTy,
    const std::vector<std::pair<std::string, std::string>>& fnKeys) {
  if (coll == kNoValue || !collSemTy || collSemTy->params.empty()) return;
  const ::bucle::sem::Type* elemSemTy = collSemTy->params[0];
  if (!elemSemTy) return;

  const auto name = [&](const char* key) -> std::string {
    for (const auto& [k, fn] : fnKeys)
      if (k == key) return fn;
    return std::string();
  };

  std::string markFn;
  switch (elemSemTy->kind) {
    case ::bucle::sem::TypeKind::String:   markFn = name("dynarray_mark_string");   break;
    // BUCHAR/5-38: the string witness is retain-to-copy and release-to-drop,
    // with no knowledge of the payload, so it is the witness of every
    // shared-immutable ARC leaf and a `bigint` installs it too.
    case ::bucle::sem::TypeKind::BigInt:   markFn = name("dynarray_mark_string");   break;
    case ::bucle::sem::TypeKind::DynArray: markFn = name("dynarray_mark_dynarray"); break;
    case ::bucle::sem::TypeKind::List:     markFn = name("dynarray_mark_list");     break;
    case ::bucle::sem::TypeKind::HashSet:  markFn = name("dynarray_mark_set");      break;
    case ::bucle::sem::TypeKind::HashMap:  markFn = name("dynarray_mark_assoc");    break;
    default: break;
  }

  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  auto* voidTy = C.B.typeVoid();
  if (!markFn.empty()) {
    Function* mf = ensure_fn(C, markFn, voidTy, {ptrTy});
    (void)C.B.call(*mf, {coll}, voidTy);
    return;
  }

  // An inline aggregate element (record/tuple/static array) owning ARC leaves is
  // described by its per-type witness rather than by a fixed marker.
  const std::string markWitnessFn = name("dynarray_mark_witness");
  if (markWitnessFn.empty()) return;
  auto* i64Ty = C.B.typeI64();
  auto* fnPtrTy = C.B.typePtr(C.B.typeFnV(voidTy, {i64Ty, ptrTy}));

  // BUCHAR/1-77: a sparse element has no fixed marker either, and left
  // unmarked the array never released one.
  std::string pointerCloneFn;
  if (elemSemTy->kind == ::bucle::sem::TypeKind::SparseArray)
    pointerCloneFn = name("sparsearray");
  else if (elemSemTy->kind == ::bucle::sem::TypeKind::SparseMatrix)
    pointerCloneFn = name("sparsematrix");
  if (!pointerCloneFn.empty()) {
    const std::string wname = impl_ensure_pointer_elem_witness(C, pointerCloneFn);
    Function* mwf = ensure_fn(C, markWitnessFn, voidTy, {ptrTy, ptrTy});
    (void)C.B.call(*mwf, {coll, C.B.fn_addr(wname, fnPtrTy)}, voidTy);
    return;
  }
  Function* w = ensure_aggregate_witness_from_table(C, elemSemTy, fnKeys);
  if (!w) return;
  const std::string wname = w->name;
  ValueId waddr = C.B.fn_addr(wname, fnPtrTy);
  Function* mwf = ensure_fn(C, markWitnessFn, voidTy, {ptrTy, ptrTy});
  (void)C.B.call(*mwf, {coll, waddr}, voidTy);
}

// BUCHAR/6-12 (DG-6-12-A): a borrowed collection assigned into existing storage
// goes through the language's assign door when it supplies one, keyed
// `<kind>_assign` beside the clone name (Tier B). The door consumes the target's
// reference and answers the handle to store - the target itself, refilled, when
// nothing else holds it and its shape fits, or a clone - so the clone, the
// release and the store become one call, and which target can be refilled is
// decided beside the layout that answers it. Without a door the arms below keep
// clone, release, store. Self-assignment is the door's: it answers the target.
static bool assign_borrowed_collection(
    LoweringContext& C, ValueId addrV, ValueId source,
    const ::bucle::ast::BaseASTNode* rhsNode, const std::string& doorKey,
    const std::vector<std::pair<std::string, std::string>>& fnKeys) {
  if (source == kNoValue || !impl_source_is_borrowed_lvalue(C, rhsNode))
    return false;
  std::string assignFn;
  for (const auto& [k, fn] : fnKeys)
    if (k == doorKey) { assignFn = fn; break; }
  if (assignFn.empty()) return false;
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  Function* fn = ensure_fn(C, assignFn, ptrTy, {ptrTy, ptrTy});
  ValueId oldV = C.B.load_ty(ptrTy, addrV);
  C.B.store_ty(ptrTy, addrV, C.B.call(*fn, {oldV, source}, ptrTy));
  return true;
}

// The Tier-B table key of a collection kind: its clone name, and with `_assign`
// appended its assign door. Null for a kind the table does not name.
static const char* collection_table_key(const ::bucle::sem::Type* t) {
  using K = ::bucle::sem::TypeKind;
  if (!t) return nullptr;
  switch (t->kind) {
    case K::DynArray:     return "dynarray";
    case K::List:         return "list";
    case K::HashSet:      return "set";
    case K::HashMap:      return "assoc";
    case K::SparseArray:  return "sparsearray";
    case K::SparseMatrix: return "sparsematrix";
    default:              return nullptr;
  }
}

static std::string table_name(
    const std::vector<std::pair<std::string, std::string>>& fnKeys,
    const std::string& key) {
  for (const auto& [k, fn] : fnKeys)
    if (k == key) return fn;
  return std::string();
}

// BUCHAR/6-12 (DG-6-12-B): whether `t` can be assigned by the paired walk below -
// a record, tuple or static array, at any depth, whose ARC leaves are direct
// handles. A variant leaf keeps the three-step path, because its active
// alternative may differ between the two values. `hasDoor` is set when some
// collection leaf has an assign door, which is the only case the walk changes.
static bool aggregate_assign_walkable(
    const ::bucle::sem::Type* t,
    const std::vector<std::pair<std::string, std::string>>& fnKeys,
    bool& hasDoor) {
  using K = ::bucle::sem::TypeKind;
  if (!::bucle::sem::helpers::transitivelyOwnsArc(t)) return true;
  if (::bucle::sem::helpers::isArcOwning(t)) {
    const char* key = collection_table_key(t);
    if (key && !table_name(fnKeys, std::string(key) + "_assign").empty())
      hasDoor = true;
    return true;
  }
  switch (t->kind) {
    case K::Record:
      for (const auto* ft : t->fieldTypes)
        if (!aggregate_assign_walkable(ft, fnKeys, hasDoor)) return false;
      return true;
    case K::Tuple:
      for (const auto* p : t->params)
        if (!aggregate_assign_walkable(p, fnKeys, hasDoor)) return false;
      return true;
    case K::StaticArray:
      return !t->params.empty()
          && aggregate_assign_walkable(t->params[0], fnKeys, hasDoor);
    default:
      return false;
  }
}

// Assign the aggregate at `src` to the one at `dst`, leaf by leaf, for a type
// aggregate_assign_walkable accepts. A leaf that owns nothing is copied as
// bytes; a `string` or resource is retained and the old one released; a
// collection goes through its assign door, which refills the target's own
// storage when it can, or else is cloned. The three-step path - destroy every
// old leaf, copy the bytes, copy every new leaf in - would have released each
// collection the door could refill before the door saw it.
static void emit_aggregate_assign_walk(
    LoweringContext& C, const ::bucle::sem::Type* semTy, ValueId dst,
    ValueId src,
    const std::vector<std::pair<std::string, std::string>>& fnKeys) {
  using K = ::bucle::sem::TypeKind;
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  auto leaf = [&](const ::bucle::sem::Type* ft, ValueId d, ValueId s) {
    if (!::bucle::sem::helpers::transitivelyOwnsArc(ft)) {
      C.B.memcpy(d, s, C.B.size_of_ty(bir_type_inline(C, ft)));
      return;
    }
    if (!::bucle::sem::helpers::isArcOwning(ft)) {
      emit_aggregate_assign_walk(C, ft, d, s, fnKeys);
      return;
    }
    ValueId source = C.B.load_ty(ptrTy, s);
    const char* key = collection_table_key(ft);
    const std::string door =
        key ? table_name(fnKeys, std::string(key) + "_assign") : std::string();
    if (!door.empty()) {
      Function* fn = ensure_fn(C, door, ptrTy, {ptrTy, ptrTy});
      C.B.store_ty(ptrTy, d,
                   C.B.call(*fn, {C.B.load_ty(ptrTy, d), source}, ptrTy));
      return;
    }
    const std::string clone = key ? table_name(fnKeys, key) : std::string();
    ValueId owned = clone.empty()
        ? C.B.arc_retain(source)
        : C.B.call(*ensure_fn(C, clone, ptrTy, {ptrTy}), {source}, ptrTy);
    C.B.arc_release(C.B.load_ty(ptrTy, d));
    C.B.store_ty(ptrTy, d, owned);
  };
  switch (semTy->kind) {
    case K::Record: {
      Type* birTy = bir_type(C, semTy);
      for (std::size_t i = 0; i < semTy->fieldTypes.size(); ++i) {
        const unsigned field = static_cast<unsigned>(i);
        leaf(semTy->fieldTypes[i], C.B.gep_struct(birTy, dst, field),
             C.B.gep_struct(birTy, src, field));
      }
      break;
    }
    case K::Tuple: {
      Type* birTy = bir_type(C, semTy);
      for (std::size_t i = 0; i < semTy->params.size(); ++i) {
        const unsigned field = static_cast<unsigned>(i);
        leaf(semTy->params[i], C.B.gep_struct(birTy, dst, field),
             C.B.gep_struct(birTy, src, field));
      }
      break;
    }
    case K::StaticArray: {
      Type* inlineTy = bir_type_inline(C, semTy);
      const long long n = semTy->arraySize > 0 ? semTy->arraySize : 0;
      for (long long i = 0; i < n; ++i)
        leaf(semTy->params[0], C.B.gep_array(inlineTy, dst, C.B.const_i64(i)),
             C.B.gep_array(inlineTy, src, C.B.const_i64(i)));
      break;
    }
    default:
      break;
  }
}

// The paired walk as one function per type, `__arc_assign_<T>(dst, src)`,
// emitted once by name as the element witness is, so a static array of
// collections is unrolled once rather than at every assignment.
static Function* ensure_aggregate_assign_fn(
    LoweringContext& C, const ::bucle::sem::Type* semTy,
    const std::vector<std::pair<std::string, std::string>>& fnKeys) {
  const std::string name = "__arc_assign_" + witness_type_key(semTy);
  for (auto& f : C.B.M->funcs)
    if (f.name == name && !f.blocks.empty()) return &f;   // emit-once

  auto* savedF  = C.B.F;
  auto* savedBB = C.B.BB;
  auto* savedFn = C.currentFn;

  Type* ptrTy = C.B.typePtr(C.B.typeI8());
  Function& F = C.B.createFunction(name, C.B.typeFnV(C.B.typeVoid(),
                                                     {ptrTy, ptrTy}));
  (void)C.B.createBlock(F, "entry");
  emit_aggregate_assign_walk(C, semTy, C.B.arg(0, ptrTy), C.B.arg(1, ptrTy),
                             fnKeys);
  C.B.ret_void();

  C.B.F = savedF;
  C.B.BB = savedBB;
  C.currentFn = savedFn;
  return &F;
}

// ─────────────────────────────────────────────────────────────────────────────
// impl_assign_value_at
// Assign the value `rhsNode` lowered to, into existing storage at `addrV` whose
// declared type is `storeSemTy`, with full assignment value semantics: the
// fixed-string initializer, the literal-owned aggregate arms, the ARC
// retain-new/release-old (or clone-or-move/release-old) discipline for every
// ARC-pointer kind, the inline-aggregate bulk copy with the destination's old
// leaves destroyed first, the bitset word copy, and complex widening.
//
// BUCHAR/5-33: split out of impl_lower_assign, which now supplies the address
// and the type from its LHS and calls this. The split exists because a second
// caller has to reach the same engine with an address and a type it computes
// itself: BUCHAR lowers a write-through to a `ref[T]` binding at the referent's
// address and the referent's type, and had been emitting a bare store there —
// so it took none of the ownership above. That leaked the overwritten value and
// freed the new one under the target at the statement boundary, and it also
// skipped fixed-string initialization, complex widening and the aggregate copy.
// Whether a `ref[T]` assignment writes through or rebinds is the language's
// decision and stays there; what a store of type T at an address means is this.
//
// The parameters are exactly what the arms below consume, which is why the split
// is a move rather than a rewrite: the RHS value is read from C.val[rhsNode] and
// never passed, so a caller lowers the RHS before calling and cannot hand this a
// value the arms disagree about.
// ─────────────────────────────────────────────────────────────────────────────
void impl_assign_value_at(LoweringContext& C,
                          const ::bucle::ast::BaseASTNode* rhsNode,
                          ValueId addrV,
                          const ::bucle::sem::Type* storeSemTy,
                          const std::string& setFillRangeFn,
                          const std::vector<std::pair<std::string, std::string>>&
                              collectionCloneFns) {
  if (!rhsNode || addrV == kNoValue) return;
  if (impl_initialize_fixed_string(C, addrV, storeSemTy, rhsNode))
    return;

  // BUCHAR/1-12 D3: a StaticArray target assigned from an array literal
  // (`x = [1., 2., 3.]`). The literal has no source address and no scalar value,
  // so it resolved to neither the aggregate bulk-copy below nor the scalar store,
  // and impl_lower_assign returned having emitted nothing — a silent no-op at
  // every element count, including the correct one. The dynarray form of exactly
  // this assignment has worked since DYNARRAYVALUEINIT-B5-5; this is its inline
  // counterpart, storing each flattened leaf at its row-major offset the way the
  // declaration path does. Generic Tier A: inline element layout is not language
  // policy. Count and element type are sem's (DG-INIT-F); the clamp here is
  // defensive so a bad count can never write past the buffer.
  if (storeSemTy && storeSemTy->kind == ::bucle::sem::TypeKind::StaticArray &&
      !storeSemTy->params.empty() && rhsNode &&
      node_type_is(*rhsNode, "ArrayLiteralASTNode") && C.lowerExprCallback) {
    const ::bucle::sem::Type* elemSemTy = storeSemTy->params[0];
    Type* elemInlineBir = bir_type_inline(C, elemSemTy);

    // BUCHAR/5-26: as in impl_populate_dynarray_from_literal, the flatten stops
    // at this array's own dimensions when the element type is itself built from a
    // bracket literal. Running through the element boundary hands a scalar to a
    // collection-typed slot: `a = [[3, 4], [5]]` on an `array[list[int], 2]`
    // stored four integers as list pointers and segfaulted on the first read.
    const bool elemBuiltFromLiteral = elemSemTy &&
        (elemSemTy->kind == ::bucle::sem::TypeKind::StaticArray ||
         elemSemTy->kind == ::bucle::sem::TypeKind::DynArray ||
         elemSemTy->kind == ::bucle::sem::TypeKind::List ||
         elemSemTy->kind == ::bucle::sem::TypeKind::HashSet ||
         elemSemTy->kind == ::bucle::sem::TypeKind::HashMap);
    const long long assignRank =
        static_cast<long long>(storeSemTy->arrayDims.size());

    std::vector<const ::bucle::ast::BaseASTNode*> leaves;
    std::function<void(const ::bucle::ast::BaseASTNode*, long long)> flatten =
        [&](const ::bucle::ast::BaseASTNode* n, long long level) {
      if (node_type_is(*n, "ArrayLiteralASTNode")
          && !(elemBuiltFromLiteral && level >= assignRank)) {
        const ::bucle::ast::BaseASTNode* head = nullptr;
        n->getField("ELEMENTS", head);
        for (const auto* item : collect_sequence_items(head))
          flatten(item, level + 1);
      } else {
        leaves.push_back(n);
      }
    };
    flatten(rhsNode, 0);

    const long long total = storeSemTy->arraySize > 0 ? storeSemTy->arraySize : 1;
    // B5-2 discipline: this overwrites live storage, so the destination's old ARC
    // leaves are released before the new ones land. The declaration path needs no
    // such step (its buffer is fresh), which is why this cannot simply call it.
    if (::bucle::sem::helpers::transitivelyOwnsArc(storeSemTy)) {
      if (Function* w = ensure_aggregate_witness_from_table(C, storeSemTy,
                                                            collectionCloneFns))
        call_aggregate_witness(C, w, kWitnessDestroy, addrV);
      else if (::bucle::sem::helpers::arcLeavesAllString(storeSemTy))
        emit_aggregate_arc_walk(C, storeSemTy, addrV, AggArcOp::Destroy);
    }

    // BUCHAR/5-26 (DG-INIT-B at the assignment position): `a = []` means
    // zero-filled, and this stored nothing at all for it — so a POD target
    // silently kept its previous contents, and an ARC target had its leaves
    // released and then read back through the dangling pointers the release
    // left. Zeroing here gives the POD case its declared meaning and the ARC
    // case a null slot rather than a freed one. A language whose ARC leaves must
    // be *constructed* empty rather than left null claims the empty literal
    // before this (BUCHAR does, in its assign wrapper), so reaching here with
    // ARC leaves means null is the correct resting state.
    if (leaves.empty()) {
      C.B.memset(addrV, C.B.const_i64(0),
                 C.B.size_of_ty(bir_type_inline(C, storeSemTy)));
      return;
    }

    // BUCHAR/1-79: each element is copied in by `impl_copy_aggregate`, which
    // finds the element type's witness by name and never emits it.
    (void)ensure_aggregate_witness_from_table(C, elemSemTy, collectionCloneFns);
    long long idx = 0;
    for (const auto* leaf : leaves) {
      if (idx >= total) break;
      ValueId dst = C.B.gep(elemInlineBir, addrV, C.B.const_i64(idx));
      if (elemSemTy && elemSemTy->kind == ::bucle::sem::TypeKind::FixedString) {
        (void)impl_initialize_fixed_string(C, dst, elemSemTy, leaf);
        ++idx;
        continue;
      }
      C.lowerExprCallback(leaf);
      if (elemSemTy && elemSemTy->kind == ::bucle::sem::TypeKind::StaticArray &&
          !elemSemTy->params.empty()) {
        // A static-array element is its base address (impl_copy_aggregate
        // declines a StaticArray, whose value type decays to a pointer).
        ValueId srcAddr = kNoValue;
        auto ait2 = C.addr.find(leaf);
        if (ait2 != C.addr.end()) srcAddr = ait2->second;
        if (srcAddr == kNoValue && C.val.count(leaf)) srcAddr = C.val[leaf];
        if (srcAddr != kNoValue)
          C.B.memcpy(dst, srcAddr, C.B.size_of_ty(elemInlineBir));
      } else if (!impl_copy_aggregate(C, elemSemTy, dst, leaf)) {
        if (C.val.count(leaf) && C.val[leaf] != kNoValue) {
          // BUCHAR/5-38: a `bigint` element owns its handle: a fresh value
          // (a widened integer, an operation's result) is moved in, and a
          // borrowed one - a variable, an element - is retained.
          if (elemSemTy && elemSemTy->kind == ::bucle::sem::TypeKind::BigInt) {
            const ValueId v = C.val[leaf];
            ValueId owned =
                impl_widen_to_bigint(C, elemSemTy, resolved_type(C, leaf), v);
            if (owned != v)
              C.consumeArcTemp(owned);
            else if (!C.consumeArcTemp(v))
              owned = C.B.arc_retain(v);
            C.B.store_ty(elemInlineBir, dst, owned);
            ++idx;
            continue;
          }
          // 1-11/R1: the array takes the element's +1 without retaining, so the
          // value stops being a frame temporary and is not freed under it.
          C.consumeArcTemp(C.val[leaf]);
          ValueId elemValue = impl_widen_to_complex(
              C, elemSemTy, resolved_type(C, leaf), C.val[leaf]);
          C.B.store_ty(elemInlineBir, dst, elemValue);
        }
      }
      ++idx;
    }
    return;
  }

  // AGGREGATEVALUECOPY + B5-2: whole inline-aggregate assignment (`b = a`) for a
  // StaticArray, Record, or Tuple is a bulk copy of the inline buffer from the
  // source's address. A StaticArray must be handled here because its bir_type
  // decays to a pointer (impl_copy_aggregate declines it and a scalar store would
  // write a pointer into the buffer); Record/Tuple are routed here as well so that
  // an ARC-owning aggregate gets full assignment value semantics — release the
  // destination's OLD leaves before the memcpy (B5-2), which impl_copy_aggregate
  // cannot do because it also serves the declaration path where there is no prior
  // value. Only fires when a source address is resolvable and distinct from the
  // destination. A non-ARC aggregate here reduces to the same plain memcpy
  // impl_copy_aggregate would emit. Generic Tier A.
  //
  // BUCHAR/1-22: self-assignment is short-circuited BELOW rather than by falling
  // through this guard. Skipping only the release/copy-in was not harmless: `a =
  // a` then reached impl_copy_aggregate, which memcpied the aggregate onto itself
  // and copied its ARC leaves IN, retaining every one of them with nothing left to
  // release. The aliasing test has to end the assignment, not one arm of it.
  //
  // PASCALLI/SEM-FIX-1B: `Array` belongs in this set as much as `StaticArray`
  // does. They are two kinds for one idea — a compile-time-shaped inline buffer
  // — and only BUCHAR's was listed, so a Pascal `b := a` missed the bulk copy,
  // fell through to the scalar store below, and moved the first element alone.
  // The rest of the destination kept whatever it held, which for a fresh
  // variable is uninitialised memory. Its size question is the one
  // `inline_storage_type` already answers: `bir_type_inline` decays an `Array`
  // to a scalar, so asking it for the copy length would have under-copied even
  // from inside this branch.
  if (storeSemTy && (storeSemTy->kind == ::bucle::sem::TypeKind::StaticArray ||
                     storeSemTy->kind == ::bucle::sem::TypeKind::Array ||
                     storeSemTy->kind == ::bucle::sem::TypeKind::Record ||
                     storeSemTy->kind == ::bucle::sem::TypeKind::Tuple ||
                     storeSemTy->kind == ::bucle::sem::TypeKind::TaggedUnion)) {
    // BUCLE/VARIANT-1: a value that is not a union is boxed into live storage,
    // whose old payload is released once the value has been lowered.
    if (storeSemTy->kind == ::bucle::sem::TypeKind::TaggedUnion) {
      const ::bucle::sem::Type* rhsTy = resolved_type(C, rhsNode);
      if (rhsTy && rhsTy->kind != ::bucle::sem::TypeKind::TaggedUnion) {
        (void)ensure_aggregate_witness_from_table(C, storeSemTy,
                                                  collectionCloneFns);
        (void)impl_store_tagged_union(C, addrV, storeSemTy, rhsNode,
                                      TaggedUnionStore::Overwrite);
        return;
      }
    }
    ValueId srcAddr = kNoValue;
    auto ait = C.addr.find(rhsNode);
    if (ait != C.addr.end()) srcAddr = ait->second;
    if (srcAddr == kNoValue) {
      const auto* srcSym = resolved_symbol(C, rhsNode);
      if (srcSym) srcAddr = slot_for(C, srcSym);
    }
    // C.val fallback only for StaticArray (its value *is* the buffer address); for a
    // Record/Tuple/TaggedUnion C.val may hold a non-address scalar, so leave srcAddr unresolved
    // and let impl_copy_aggregate below resolve the source via addr/slot as before.
    if (srcAddr == kNoValue && C.val.count(rhsNode) &&
        storeSemTy->kind == ::bucle::sem::TypeKind::StaticArray)
      srcAddr = C.val[rhsNode];
    // PASCALLI/FIELD-INDEX: a record returned by value has no address. Its ARC
    // leaves are the callee's references, moved into the target once the
    // target's old leaves are released; the plain store below leaked those.
    if (srcAddr == kNoValue && C.val.count(rhsNode) &&
        storeSemTy->kind == ::bucle::sem::TypeKind::Record &&
        ::bucle::sem::helpers::transitivelyOwnsArc(storeSemTy)) {
      Function* w =
          ensure_aggregate_witness_from_table(C, storeSemTy, collectionCloneFns);
      if (w) call_aggregate_witness(C, w, kWitnessDestroy, addrV);
      else if (::bucle::sem::helpers::arcLeavesAllString(storeSemTy))
        emit_aggregate_arc_walk(C, storeSemTy, addrV, AggArcOp::Destroy);
      C.B.store_ty(bir_type(C, storeSemTy), addrV, C.val[rhsNode]);
      return;
    }
    // 1-22: `a = a` is a no-op on its own storage. Returning here rather than
    // falling through is the whole fix: every path below either copies the
    // aggregate onto itself or retains its leaves a second time.
    if (srcAddr != kNoValue && srcAddr == addrV) return;
    if (srcAddr != kNoValue && srcAddr != addrV) {
      // BUCHAR/6-12 (DG-6-12-B): a borrowed source whose collection leaves have
      // assign doors is assigned leaf by leaf, so each collection the target
      // already owns can be refilled rather than released and cloned anew.
      bool hasDoor = false;
      if (impl_source_is_borrowed_lvalue(C, rhsNode)
          && aggregate_assign_walkable(storeSemTy, collectionCloneFns, hasDoor)
          && hasDoor) {
        Function* assignFn =
            ensure_aggregate_assign_fn(C, storeSemTy, collectionCloneFns);
        (void)C.B.call(*assignFn, {addrV, srcAddr}, C.B.typeVoid());
        return;
      }
      // E2/E3 (B3b/DG-5-M): for an ARC-owning aggregate, release the destination's
      // old leaves, bulk-copy, then copy-in the new ones (retain string / clone
      // collection) via the per-type witness — same discipline as
      // impl_copy_aggregate's copy-in, extended with the release-old that the
      // reassignment case requires. Destroy is uniform release; falls back to the
      // inline walk if the witness was not emitted (string-only).
      const bool arcArray =
          ::bucle::sem::helpers::transitivelyOwnsArc(storeSemTy);
      // BUCHAR/1-79: emitted here when no earlier site did. `ts[1] = ts[0]` over
      // `array[tagged, 2]` met no witness for `tagged`, whose only declaration
      // was the array's, and copied its collection leaves as bytes.
      Function* w = arcArray ? ensure_aggregate_witness_from_table(
                                   C, storeSemTy, collectionCloneFns)
                             : nullptr;
      if (arcArray) {
        if (w) call_aggregate_witness(C, w, kWitnessDestroy, addrV);
        else if (::bucle::sem::helpers::arcLeavesAllString(storeSemTy))
          emit_aggregate_arc_walk(C, storeSemTy, addrV, AggArcOp::Destroy);
      }
      C.B.memcpy(addrV, srcAddr,
                 C.B.size_of_ty(inline_storage_type(C, storeSemTy)));
      // BUCHAR/5-26: only a BORROWED source is copied in. `r = R();` hands over a
      // constructor temp whose ARC leaves have no other owner, so cloning them
      // allocated a second set and stranded the originals in an alloca no release
      // path visits — one leaked block per collection field, on every assignment.
      // The declaration path makes the same distinction through
      // impl_copy_aggregate's `sourceIsBorrowed`; both read one classifier, so a
      // value moved by one cannot be cloned by the other.
      if (arcArray && impl_source_is_borrowed_lvalue(C, rhsNode)) {
        if (w) call_aggregate_witness(C, w, kWitnessCopyin, addrV);
        else if (::bucle::sem::helpers::arcLeavesAllString(storeSemTy))
          emit_aggregate_arc_walk(C, storeSemTy, addrV, AggArcOp::Copyin);
      } else if (arcArray) {
        C.consumeArcAggregateTemp(srcAddr);   // moved: the target owns them now
      }
      return;
    }
  }

  // DG-FS6-A: trivially-copyable inline aggregate (record/tuple/static array)
  // assignment is a single bulk MemCopy from the source's storage.
  if (impl_copy_aggregate(C, storeSemTy, addrV, rhsNode))
    return;

  ValueId rhsV = C.val.count(rhsNode) ? C.val[rhsNode] : kNoValue;

  // Set literal fallback: if RHS was not lowered (dynamic path — hook dispatch may
  // have failed for SetLiteralASTNode), detect the literal by field presence and
  // lower it inline using the LHS set type. In the hardcoded path rhsV is already
  // set; the outer `if (rhsV == kNoValue)` guard makes this a no-op there.
  if (rhsV == kNoValue && storeSemTy &&
      storeSemTy->kind == ::bucle::sem::TypeKind::Set) {
    const ::bucle::ast::BaseASTNode* elemsHead = nullptr;
    (void)rhsNode->getField("ELEMENTS", elemsHead);
    if (elemsHead) {
      const auto* lhsSetTy = storeSemTy;
      const long long W2 = ::bucle::sem::helpers::setWordCount(lhsSetTy);
      ValueId litResult = C.B.alloca_array(C.B.typeI64(), C.B.const_i64(W2));
      for (long long wi = 0; wi < W2; ++wi)
        C.B.store_ty(C.B.typeI64(),
                     C.B.gep(C.B.typeI64(), litResult, C.B.const_i64(wi)),
                     C.B.const_i64(0));
      for (const auto* elem : collect_sequence_items(elemsHead)) {
        const ::bucle::ast::BaseASTNode* rangeLow = nullptr;
        (void)elem->getField("LOW", rangeLow);
        if (rangeLow) {
          const ::bucle::ast::BaseASTNode* rangeHigh = nullptr;
          (void)elem->getField("HIGH", rangeHigh);
          ValueId loV = (rangeLow  && C.val.count(rangeLow))  ? C.val[rangeLow]  : C.B.const_i64(0);
          ValueId hiV = (rangeHigh && C.val.count(rangeHigh)) ? C.val[rangeHigh] : C.B.const_i64(0);
          if (setFillRangeFn.empty()) continue;
          Type* pFn = C.B.typePtr(C.B.typeI64());
          Function* rfn = ensure_fn(C, setFillRangeFn, C.B.typeVoid(),
                                    {pFn, C.B.typeI64(), C.B.typeI64(), C.B.typeI64()});
          (void)C.B.call(*rfn, {litResult, loV, hiV, C.B.const_i64(0)}, C.B.typeVoid());
        } else {
          ValueId elemV = C.val.count(elem) ? C.val[elem] : kNoValue;
          if (elemV == kNoValue) continue;
          ValueId wi2 = C.B.lshr_i64(elemV, C.B.const_i64(6));
          ValueId bi2 = C.B.and_i64(elemV, C.B.const_i64(63));
          ValueId m2  = C.B.shl_i64(C.B.const_i64(1), bi2);
          ValueId wp2 = C.B.gep(C.B.typeI64(), litResult, wi2);
          C.B.store_ty(C.B.typeI64(), wp2, C.B.or_i64(C.B.load_ty(C.B.typeI64(), wp2), m2));
        }
      }
      rhsV = litResult;
    }
  }

  // A DynArray LHS with an array-literal RHS (`c = [1,2,3]`, B5-5) produces no scalar
  // rhsV — the literal is materialised into a fresh array by the value-from-init
  // engine from the AST node, not from a lowered value. Let that case through the
  // rhsV guard; every other unlowered RHS is still a no-op.
  if (rhsV == kNoValue) {
    const bool dynArrayLiteral =
        storeSemTy && storeSemTy->kind == ::bucle::sem::TypeKind::DynArray &&
        rhsNode && node_type_is(*rhsNode, "ArrayLiteralASTNode");
    if (!dynArrayLiteral) return;
  }

  // BUCHAR/DYNARRAYVALUEINIT (DG-5-K): whole-dynarray assignment is a value copy.
  // A plain pointer store would alias the source and double-free at scope exit.
  // Clone a borrowed source (or move an owned rvalue), or — B5-5 — allocate + populate
  // from an array literal, then release the old array and store, mirroring the String
  // retain/release/store discipline. The runtime fn names are language-supplied
  // (collectionCloneFns, extended with the dynarray init helpers); when absent
  // (e.g. PASCALLI) this is skipped and the plain store below runs unchanged.
  if (storeSemTy && storeSemTy->kind == ::bucle::sem::TypeKind::DynArray) {
    if (assign_borrowed_collection(C, addrV, rhsV, rhsNode, "dynarray_assign",
                                   collectionCloneFns))
      return;
    std::string cloneFn, newShapedFn, flatAddrFn;
    std::string lenFn, lengthErrorFn, dimensionOrFn;
    DynArrayRuntimeFns fns;
    for (const auto& [k, fn] : collectionCloneFns) {
      if (k == "dynarray") cloneFn = fn;
      else if (k == "dynarray_new_shaped") newShapedFn = fn;
      else if (k == "dynarray_flat_addr") flatAddrFn = fn;
      else if (k == "dynarray_len") lenFn = fn;
      else if (k == "dynarray_dimension_or") dimensionOrFn = fn;
      else if (k == "dynarray_length_error") lengthErrorFn = fn;
      // BUCHAR/1-77: the element clones the literal path needs to copy a
      // BORROWED collection element in, which a declaration's literal has had
      // since B3b-(2). Without them `d = [x, y]` over collection variables
      // stored their pointers: the array aliased them, and both owners
      // released the one allocation.
      else if (k == "list") fns.listCloneFn = fn;
      else if (k == "set") fns.setCloneFn = fn;
      else if (k == "assoc") fns.mapCloneFn = fn;
      else if (k == "sparsearray") fns.sparseArrayCloneFn = fn;
      else if (k == "sparsematrix") fns.sparseMatrixCloneFn = fn;
    }
    if (!cloneFn.empty()) {
      fns.cloneFn = cloneFn;
      // The init helpers (present for BUCHAR) enable the array-literal RHS path;
      // absent, only the borrowed-clone / owned-move paths are exercised.
      fns.newShapedFn = newShapedFn;
      fns.flatAddrFn = flatAddrFn;
      // BUCHAR/1-12 (DG-INIT-B): the literal count is only known against the
      // allocated length at run time. These two names arm the length guard, which
      // turns a genuine count mismatch into the documented runtime trap.
      fns.lenFn = lenFn;
      fns.lengthErrorFn = lengthErrorFn;

      // BUCHAR/1-14 (DG-1-14-A): an assignment has no TYPE node, so the
      // replacement used to be allocated from `arrayDims` alone — where a runtime
      // extent is a negative sentinel clamped to 0 — and every runtime-extent
      // target became length 0, tripping the guard above. Preserve the shape the
      // target has *now*: read its per-axis extents from the array still in the
      // slot, which is necessarily before the release below. `x = [...]` then
      // means "refill x", matching the whole-array form, whose clone already takes
      // its shape from the source. Only the array-literal RHS needs this; a clone
      // takes the source's shape and a move keeps its own, so gating on the
      // literal keeps every other assignment's IR byte-identical.
      std::vector<::bucle::bir::ValueId> extents;
      const std::vector<::bucle::bir::ValueId>* extentsPtr = nullptr;
      const long long rank =
          storeSemTy->dynArrayRank >= 1 ? storeSemTy->dynArrayRank : 1;
      if (!dimensionOrFn.empty() && rhsNode &&
          node_type_is(*rhsNode, "ArrayLiteralASTNode") &&
          static_cast<long long>(storeSemTy->arrayDims.size()) == rank) {
        bool anyRuntime = false;
        for (long long d : storeSemTy->arrayDims)
          if (d < 0) { anyRuntime = true; break; }
        if (anyRuntime) {
          auto* ptrTy = C.B.typePtr(C.B.typeI8());
          auto* i64Ty = C.B.typeI64();
          // Loaded separately from the release below, which must keep reading the
          // slot after the RHS is lowered: an element expression may itself assign
          // to the target, and the release has to free whatever is in the slot at
          // store time rather than what was there before.
          ValueId shapeSrc = C.B.load_ty(ptrTy, addrV);
          Function* dimF =
              ensure_fn(C, dimensionOrFn, i64Ty, {ptrTy, i64Ty, i64Ty});
          for (long long i = 0; i < rank; ++i) {
            // A null target falls back to the declared extent, i.e. exactly the
            // constant impl_dynarray_default_alloc would have used on its own.
            const long long declared =
                storeSemTy->arrayDims[i] < 0 ? 0 : storeSemTy->arrayDims[i];
            extents.push_back(C.B.call(
                *dimF, {shapeSrc, C.B.const_i64(i), C.B.const_i64(declared)},
                i64Ty));
          }
          extentsPtr = &extents;
        }
      }
      // BUCHAR/1-79: populating a literal copies each borrowed aggregate
      // element in through its witness, found by name only.
      if (!storeSemTy->params.empty())
        (void)ensure_aggregate_witness_from_table(C, storeSemTy->params[0],
                                                  collectionCloneFns);
      ValueId owned = impl_dynarray_value_from_init(
          C, storeSemTy, rhsNode, rhsV, fns, extentsPtr);
      // BUCHAR/1-12: an array built here from a literal is brand new, so it
      // carries no element-ARC kind and its destructor frees the buffer without
      // releasing the elements — `var x: dynarray[string,3] = […]; x = […];`
      // leaked all six strings. The declaration path marks at construction; the
      // assignment path never did (B5-5 added the literal RHS without it). Only
      // the literal case needs this: a clone copies the source descriptor and a
      // move keeps the object's own.
      if (owned != kNoValue && rhsNode &&
          node_type_is(*rhsNode, "ArrayLiteralASTNode"))
        emit_collection_elem_mark(C, owned, storeSemTy, collectionCloneFns);
      if (owned != kNoValue) {
        // 1-11/R1: an owned rvalue is MOVED here, so this store takes over the
        // producer's +1 and the value stops being a temporary. On the borrowed
        // path `owned` is a fresh clone that was never registered and this is a
        // no-op. Without it the frame release would free the target's value.
        C.consumeArcTemp(owned);
        auto* ptrTy = C.B.typePtr(C.B.typeI8());
        ValueId oldV = C.B.load_ty(ptrTy, addrV);
        C.B.arc_release(oldV);
        C.B.store_ty(ptrTy, addrV, owned);
        return;
      }
    }
  }

  // BUCHAR/DYNARRAYVALUEINIT-B5-1: whole-`list` assignment is a value copy, exactly
  // as for `dynarray` above — a plain pointer store aliases the source (so a later
  // mutation of either side is seen by both) and leaks the overwritten target. Clone
  // a borrowed source / move an owned rvalue via the shared value-from-init engine
  // (a `list` is ARC-pointer-represented like a `dynarray`, so the same borrowed →
  // `cloneFn` / owned → move / release-old / store discipline applies), keyed on the
  // language-supplied `"list"` clone fn. Also covers single-slot `list` field/element
  // reassignment (`r.lf = x`, `a[i] = x`) — `addrV` is the field/element address.
  if (storeSemTy && storeSemTy->kind == ::bucle::sem::TypeKind::List) {
    if (assign_borrowed_collection(C, addrV, rhsV, rhsNode, "list_assign",
                                   collectionCloneFns))
      return;
    std::string cloneFn;
    for (const auto& [k, fn] : collectionCloneFns)
      if (k == "list") { cloneFn = fn; break; }
    if (!cloneFn.empty()) {
      DynArrayRuntimeFns fns;
      fns.cloneFn = cloneFn;
      ValueId owned =
          impl_dynarray_value_from_init(C, storeSemTy, rhsNode, rhsV, fns);
      if (owned != kNoValue) {
        C.consumeArcTemp(owned);   // 1-11/R1: moved into the target, as above
        auto* ptrTy = C.B.typePtr(C.B.typeI8());
        ValueId oldV = C.B.load_ty(ptrTy, addrV);
        C.B.arc_release(oldV);
        C.B.store_ty(ptrTy, addrV, owned);
        return;
      }
    }
  }

  // BUCHAR/5-38: an arbitrary-precision integer is an immutable ARC value, so
  // `a = b` shares it - the Resource arm's retain-or-move below, for String's
  // reason rather than a socket's. A machine integer source is widened first;
  // the widening is a fresh +1, and this store moves it like any owned rvalue.
  if (storeSemTy && rhsV != kNoValue
      && storeSemTy->kind == ::bucle::sem::TypeKind::BigInt) {
    auto* ptrTy = C.B.typePtr(C.B.typeI8());
    const ValueId widened =
        impl_widen_to_bigint(C, storeSemTy, resolved_type(C, rhsNode), rhsV);
    ValueId owned = widened;
    if (widened != rhsV) {
      C.consumeArcTemp(widened);
    } else if (!C.consumeArcTemp(rhsV)) {
      // Not a temporary this statement produced: a borrowed value, retained
      // BEFORE the old one is released, so `a = a` is safe.
      owned = C.B.arc_retain(rhsV);
    }
    ValueId oldV = C.B.load_ty(ptrTy, addrV);
    C.B.arc_release(oldV);
    C.B.store_ty(ptrTy, addrV, owned);
    return;
  }

  // BUCHAR/1-39: the resource handle, and the last ARC-pointer kind with no
  // assignment arm. It had the identical defect BUCHAR/1-22 found in the hash
  // set and the two sparse kinds, from the identical cause and with the
  // identical symptom: TypeKind::Resource was added to isArcOwning and to the
  // RELEASE side by BUCHAR/1-18A, and every list of kinds that TAKES ownership
  // was left as it was - so the store took no ownership while the value was
  // still a statement temporary, and the statement-boundary drain released
  // exactly what the variable now named. The language-side declaration path had
  // the same hole and is repaired beside this one.
  //
  //     var f: file = open(a, "write");
  //     f = open(b, "write");        // f now names a freed handle
  //
  // read back as a handle whose status is whatever the freed payload still
  // happened to hold, and every later operation on it failed. It surfaced here
  // because a socket poll loop is `c = l.accept();` and cannot be written any
  // other way.
  //
  // A RESOURCE IS RETAINED, NEVER CLONED, and that is the one thing this arm
  // does differently from the four above it. There is no meaningful copy of an
  // open socket or an open file: duplicating the descriptor would give two
  // handles that each close it, and a deep copy of the payload would give two
  // handles naming one descriptor with two sticky statuses. Sharing is the only
  // coherent reading of `a = b` here, and it is what ARC already means - so this
  // arm is the String arm's retain with the 1-22 arm's move, and no clone fn
  // exists for it to be keyed on.
  if (storeSemTy && rhsV != kNoValue
      && storeSemTy->kind == ::bucle::sem::TypeKind::Resource) {
    auto* ptrTy = C.B.typePtr(C.B.typeI8());
    ValueId owned = rhsV;
    if (impl_source_is_borrowed_lvalue(C, rhsNode)) {
      // Retain BEFORE the old value is released, so `f = f` is safe.
      owned = C.B.arc_retain(rhsV);
    } else {
      // An owned rvalue is MOVED: this store takes over the producer's +1 and
      // the value stops being a statement temporary.
      C.consumeArcTemp(owned);
    }
    ValueId oldV = C.B.load_ty(ptrTy, addrV);
    C.B.arc_release(oldV);
    C.B.store_ty(ptrTy, addrV, owned);
    return;
  }

  // Store type: use return type for the function result-variable pattern
  // (FuncName := value inside the function body), since lhsSym->declaredType
  // is TypeKind::Function (the function's own type) rather than the return type.
  // String assignment (L1b ARC): retain new first (safe against s := s), then
  // release old, then store. Uses Op::ArcRetain / Op::ArcRelease BIR ops (B0-2).
  if (storeSemTy && storeSemTy->kind == ::bucle::sem::TypeKind::String) {
    auto* strPtrTy = C.B.typePtr(C.B.typeI8());
    const auto* rhsSemTy = resolved_type(C, rhsNode);
    // BUCHAR/1-96: `s = c;` - the widened +1 is a statement temporary, so the
    // retain below and the drain balance as for any owned string rvalue.
    rhsV = impl_widen_char_to_string(C, storeSemTy, rhsSemTy, rhsV);
    bool convertedFromFixed = false;
    if (rhsSemTy && rhsSemTy->kind == ::bucle::sem::TypeKind::FixedString &&
        true) {
      Function* fn = ensure_fn(C, rt::kFixedToArc, strPtrTy, {strPtrTy});
      rhsV = C.B.call(*fn, {rhsV}, strPtrTy);
      convertedFromFixed = true;
    }
    ValueId retainedV = convertedFromFixed ? rhsV : C.B.arc_retain(rhsV);
    ValueId oldV      = C.B.load_ty(strPtrTy, addrV);
    C.B.arc_release(oldV);
    C.B.store_ty(strPtrTy, addrV, retainedV);
    return;
  }
  // BUCHAR/1-22 (defect H): the remaining ARC-pointer collections. A hash set and
  // the two sparse kinds had NO assignment arm at all and fell through to the
  // plain scalar store at the end of this function, which neither releases the
  // destination's old value nor takes ownership of the new one.
  //
  // Both halves of that were wrong. The old value leaked, and the new value was
  // stored without a retain while still registered as a statement temporary, so
  // the statement-boundary drain released what the variable now pointed at —
  // `m = combine(a, b);` left `m` naming a value whose last reference had just
  // been dropped. The declaration path already handled all three (1-11/R2b) with
  // the clone helpers used here; only assignment was never extended.
  //
  // Same discipline as the `dynarray` and `list` arms above, and the same single
  // borrowed/owned classifier, so a value moved by one cannot be cloned by the
  // other. Self-assignment is safe: a borrowed source clones before the old value
  // is released. Keyed on a clone fn the language supplies, so a language that
  // supplies none keeps the previous plain store.
  if (storeSemTy && rhsV != kNoValue &&
      (storeSemTy->kind == ::bucle::sem::TypeKind::HashSet ||
       storeSemTy->kind == ::bucle::sem::TypeKind::HashMap ||
       storeSemTy->kind == ::bucle::sem::TypeKind::SparseArray ||
       storeSemTy->kind == ::bucle::sem::TypeKind::SparseMatrix)) {
    const char* kindKey =
        storeSemTy->kind == ::bucle::sem::TypeKind::HashSet     ? "set"
      : storeSemTy->kind == ::bucle::sem::TypeKind::HashMap     ? "assoc"
      : storeSemTy->kind == ::bucle::sem::TypeKind::SparseArray ? "sparsearray"
                                                                : "sparsematrix";
    if (assign_borrowed_collection(C, addrV, rhsV, rhsNode,
                                   std::string(kindKey) + "_assign",
                                   collectionCloneFns))
      return;
    std::string cloneFn;
    for (const auto& [k, fn] : collectionCloneFns)
      if (k == kindKey) { cloneFn = fn; break; }
    if (!cloneFn.empty()) {
      auto* ptrTy = C.B.typePtr(C.B.typeI8());
      ValueId owned = rhsV;
      if (impl_source_is_borrowed_lvalue(C, rhsNode)) {
        Function* fn = ensure_fn(C, cloneFn, ptrTy, {ptrTy});
        owned = C.B.call(*fn, {rhsV}, ptrTy);
      } else {
        // An owned rvalue is MOVED, so this store takes over the producer's +1
        // and the value stops being a statement temporary.
        C.consumeArcTemp(owned);
      }
      ValueId oldV = C.B.load_ty(ptrTy, addrV);
      C.B.arc_release(oldV);
      C.B.store_ty(ptrTy, addrV, owned);
      return;
    }
  }
  // Set assignment: word-by-word copy (addrV and rhsV are both word-array pointers).
  // PASCALLI's value bitset (TypeKind::Set), not BUCHAR's TypeKind::HashSet above.
  if (storeSemTy && storeSemTy->kind == ::bucle::sem::TypeKind::Set) {
    const long long W = ::bucle::sem::helpers::setWordCount(storeSemTy);
    for (long long wi = 0; wi < W; ++wi) {
      ValueId srcPtr = C.B.gep(C.B.typeI64(), rhsV, C.B.const_i64(wi));
      ValueId dstPtr = C.B.gep(C.B.typeI64(), addrV, C.B.const_i64(wi));
      C.B.store_ty(C.B.typeI64(), dstPtr, C.B.load_ty(C.B.typeI64(), srcPtr));
    }
    return;
  }
  // BUCHAR/1-3B: `z = 1.;` into a complex target widens here — the last point
  // before the value becomes a store, and the one the BIR-to-LLVM coercion
  // cannot repair because its slot type is an aggregate.
  rhsV = impl_widen_to_complex(C, storeSemTy, resolved_type(C, rhsNode), rhsV);
  rhsV = checked_subrange_value(C, storeSemTy, rhsNode, rhsV);
  impl_store_scalar(C, storeSemTy, bir_type(C, storeSemTy), addrV, rhsV);
}

// BUCLE/STR-APPEND-1: the bytes an append adds, as the (data, length) view the
// kernel takes. A string of either kind is its own view; a number is stringified
// first, exactly as 5-16 does for the binary form, and the string is noted as a
// temporary no symbol names. A `char` is one byte in a two-byte buffer hoisted to
// the entry block, so a loop of ten million `s = s + c` does not grow the stack -
// the reason this does not reuse make_char_view. The operand is lowered only if
// the engine's post-order walk has not already lowered it (1-11/R2a), because a
// second lowering would run its side effects twice.
static StringView string_append_view(LoweringContext& C,
                                     const ::bucle::ast::BaseASTNode* valueNode,
                                     const StringAppendSpec& spec) {
  const ::bucle::sem::Type* valueSemTy = resolved_type(C, valueNode);
  if (!valueSemTy) return StringView{};
  const bool isString = ::bucle::sem::helpers::isStringLike(valueSemTy);
  const bool isChar = valueSemTy->kind == ::bucle::sem::TypeKind::Char;
  const bool isInt =
      ::bucle::sem::helpers::isIntegerFamilyKind(valueSemTy->kind) && !isChar;
  const bool isReal = valueSemTy->kind == ::bucle::sem::TypeKind::Real;
  const std::string& castFn = isReal ? spec.floatToStrFn : spec.intToStrFn;
  if (!isString && !isChar && !((isInt || isReal) && !castFn.empty()))
    return StringView{};

  if (C.lowerExprCallback && !C.val.count(valueNode) && !C.addr.count(valueNode))
    C.lowerExprCallback(valueNode);
  auto vit = C.val.find(valueNode);
  if (vit == C.val.end() || vit->second == kNoValue) return StringView{};
  if (isString) return make_string_view(C, vit->second, valueSemTy);

  Type* ptrTy = C.B.typePtr(C.B.typeI8());
  StringView view;
  if (isChar) {
    Type* byteTy = C.B.typeInt(8);
    ValueId buffer = C.B.alloca_ty_hoisted(C.B.typeArray(byteTy, 2),
                                           &C.currentFn->blocks.front(),
                                           C.allocaInsertIdx);
    C.B.store_ty(byteTy, buffer, C.B.trunc_int(vit->second, 8));
    C.B.store_ty(byteTy, C.B.gep(byteTy, buffer, C.B.const_i64(1)),
                 C.B.trunc_int(C.B.const_i64(0), 8));
    view.data = buffer;
    view.length = C.B.const_i64(1);
    return view;
  }

  Function* cast = ensure_fn(C, castFn, ptrTy,
                             {isReal ? C.B.typeF64() : C.B.typeI64()});
  ValueId numStr = C.B.call(*cast, {vit->second}, ptrTy);
  C.noteArcTemp(numStr);              // 1-11/R1: a fresh +1 no symbol names
  Function* data = ensure_fn(C, rt::kArcData, ptrTy, {ptrTy});
  Function* length = ensure_fn(C, rt::kArcLength, C.B.typeI64(), {ptrTy});
  view.data = C.B.call(*data, {numStr}, ptrTy);
  view.length = C.B.call(*length, {numStr}, C.B.typeI64());
  return view;
}

bool impl_lower_string_append(LoweringContext& C, ValueId storeAddr,
                              const ::bucle::ast::BaseASTNode* valueNode,
                              const StringAppendSpec& spec) {
  if (storeAddr == kNoValue || !valueNode) return false;
  const StringView view = string_append_view(C, valueNode, spec);
  if (view.data == kNoValue) return false;
  Type* ptrTy = C.B.typePtr(C.B.typeI8());
  ValueId handle = C.B.load_ty(ptrTy, storeAddr);
  Function* append = ensure_fn(C, rt::kArcAppend, ptrTy,
                               {ptrTy, ptrTy, C.B.typeI64()});
  ValueId appended = C.B.call(*append, {handle, view.data, view.length}, ptrTy);
  C.B.store_ty(ptrTy, storeAddr, appended);
  return true;
}

// PASCALLI/STR-PLUS (DG-STR-PLUS-B): one byte stored into a string, for
// `s[i] := c` and `Read(s[i])`. A shared payload is copied first and the copy
// stored back, so every other holder keeps its value; a fixed string is written
// where it lives.
static void store_string_index(LoweringContext& C,
                               const StringIndexTarget& target, ValueId value) {
  Type* ptrTy = C.B.typePtr(C.B.typeI8());
  ValueId str = target.address;
  if (target.type->kind != ::bucle::sem::TypeKind::FixedString) {
    Function* unique = ensure_fn(C, rt::kArcUnique, ptrTy, {ptrTy});
    str = C.B.call(*unique, {C.B.load_ty(ptrTy, target.address)}, ptrTy);
    C.B.store_ty(ptrTy, target.address, str);
  }
  const StringView view = make_string_view(C, str, target.type);
  if (view.data == kNoValue) return;
  Function* write = ensure_fn(C, rt::kViewSetIndex, C.B.typeVoid(),
      {ptrTy, C.B.typeI64(), C.B.typeI64(), C.B.typeI64(), C.B.typeI64()});
  (void)C.B.call_v(*write, {view.data, view.length, target.index,
                            C.B.const_i64(target.base), value},
                   C.B.typeVoid());
}

const ::bucle::ast::BaseASTNode* impl_self_append_operand(
    const LoweringContext& C,
    const ::bucle::ast::BaseASTNode* lhsNode,
    const ::bucle::sem::Symbol* lhsSym,
    const ::bucle::ast::BaseASTNode* rhsNode,
    const StringAppendSpec& spec) {
  if (spec.binaryNode.empty() && spec.callArgsField.empty()) return nullptr;
  if (!lhsSym || !lhsNode || !rhsNode || !lhsSym->declaredType) return nullptr;
  if (!node_type_is(*lhsNode, spec.identifierNode)) return nullptr;
  const ::bucle::sem::Type* targetTy = lhsSym->declaredType;
  if (targetTy->kind == ::bucle::sem::TypeKind::Reference)
    targetTy = targetTy->params.empty() ? nullptr : targetTy->params[0];
  if (!targetTy || targetTy->kind != ::bucle::sem::TypeKind::String)
    return nullptr;

  // The two shapes differ only in where the target and the operand sit.
  const ::bucle::ast::BaseASTNode* left = nullptr;
  const ::bucle::ast::BaseASTNode* operand = nullptr;
  if (!spec.binaryNode.empty() && node_type_is(*rhsNode, spec.binaryNode)) {
    std::string op;
    rhsNode->getFieldStr(spec.operField, op);
    if (op != "+") return nullptr;
    left = child_field(*rhsNode, spec.lhsField);
    operand = child_field(*rhsNode, spec.rhsField);
  } else if (!spec.callArgsField.empty() && C.S) {
    // Semantics binds the call to the builtin, so neither the call node's
    // spelling nor the callee's name decides it.
    auto callIt = C.S->resolvedCall.find(rhsNode);
    if (callIt == C.S->resolvedCall.end()
        || callIt->second.builtin != ::bucle::sem::BuiltinKind::Concat)
      return nullptr;
    const auto args =
        collect_sequence_items(child_field(*rhsNode, spec.callArgsField));
    if (args.size() != 2) return nullptr;
    left = args[0];
    operand = args[1];
  }
  if (!left || !node_type_is(*left, spec.identifierNode)
      || resolved_symbol(C, left) != lhsSym)
    return nullptr;

  // The operand must be a kind the append can view, which semantics has already
  // narrowed to what `string + t` or `Concat` accepts.
  const ::bucle::sem::Type* operandTy = operand ? resolved_type(C, operand) : nullptr;
  if (!operandTy) return nullptr;
  const auto kind = operandTy->kind;
  const bool isChar = kind == ::bucle::sem::TypeKind::Char;
  const bool isReal = kind == ::bucle::sem::TypeKind::Real;
  const bool isInt = ::bucle::sem::helpers::isIntegerFamilyKind(kind) && !isChar;
  const bool viewable = ::bucle::sem::helpers::isStringLike(operandTy) || isChar
      || (isReal && !spec.floatToStrFn.empty())
      || (isInt && !spec.intToStrFn.empty());
  return viewable ? operand : nullptr;
}

void impl_lower_assign(LoweringContext& C,
                       const ::bucle::ast::BaseASTNode& node,
                       const std::string& lhsField,
                       const std::string& rhsField,
                       const std::string& setFillRangeFn,
                       const std::vector<std::pair<std::string, std::string>>&
                           collectionCloneFns,
                       const StringAppendSpec& stringAppend) {
  const auto* rhsNode = child_field(node, rhsField);
  const auto* lhsNode = child_field(node, lhsField);
  if (!lhsNode || !rhsNode) return;

  // Reject assignment to immutable (let-bound) symbols before any BIR is emitted.
  // Exception: Pascal-style function-return assignment (FuncName := expr) is legal
  // from within the function body even though the Function symbol itself is immutable.
  const auto* lhsSym = resolved_symbol(C, lhsNode);
  if (lhsSym && !lhsSym->isMutable &&
      lhsSym->kind != ::bucle::sem::SymbolKind::Function) {
    const std::string msg = "error: assignment to immutable binding '" + lhsSym->name + "'";
    if (!C.sourcePath.empty() && lhsNode && lhsNode->hasToken()) {
      const auto& loc = lhsNode->getToken().loc;
      C.lowerError = C.sourcePath + ":" + std::to_string(loc.line)
                   + ":" + std::to_string(loc.column) + ": " + msg;
    } else {
      C.lowerError = msg;
    }
    return;
  }

  // Reject field-write to an immutable (let-bound) object: `let p.field = v` is illegal.
  // When the direct LHS has no symbol (e.g. it is a member expression), walk up to the
  // OBJECT child and check immutability there.
  if (!lhsSym) {
    const ::bucle::ast::BaseASTNode* objNode = nullptr;
    (void)lhsNode->getField("OBJECT", objNode);
    if (objNode) {
      const auto* objSym = resolved_symbol(C, objNode);
      if (objSym && !objSym->isMutable &&
          objSym->kind != ::bucle::sem::SymbolKind::Function) {
        const std::string msg = "error: assignment to field of immutable binding '"
                              + objSym->name + "'";
        if (!C.sourcePath.empty() && lhsNode && lhsNode->hasToken()) {
          const auto& loc = lhsNode->getToken().loc;
          C.lowerError = C.sourcePath + ":" + std::to_string(loc.line)
                       + ":" + std::to_string(loc.column) + ": " + msg;
        } else {
          C.lowerError = msg;
        }
        return;
      }
    }
  }

  // BUCLE/STR-APPEND-1: `s := s + t` appends in place for a language that names
  // the kernel. The target's address is the one the generic store below would
  // use, which serves a `var` parameter as well; the right-hand `+` is never
  // lowered, because the append replaces it.
  if (const auto* operand =
          impl_self_append_operand(C, lhsNode, lhsSym, rhsNode, stringAppend)) {
    if (C.lowerExprCallback) C.lowerExprCallback(lhsNode);
    ValueId targetAddr = C.addr.count(lhsNode) ? C.addr[lhsNode] : kNoValue;
    if (targetAddr == kNoValue) {
      ensure_slot(C, lhsSym);
      targetAddr = slot_for(C, lhsSym);
    }
    if (impl_lower_string_append(C, targetAddr, operand, stringAppend)) return;
  }

  // Determine whether the LHS is a proc-var (Variable or Parameter with
  // Procedure/Function type). BUCLE/LOWER-4: a `var` parameter's slot is the
  // caller's variable, so `f := Other` must store Other's address there, not
  // call Other and store its result.
  const bool isProcVarLhs =
      (lhsSym && (lhsSym->kind == ::bucle::sem::SymbolKind::Variable ||
                  lhsSym->kind == ::bucle::sem::SymbolKind::Parameter) &&
       lhsSym->declaredType &&
       (lhsSym->declaredType->kind == ::bucle::sem::TypeKind::Procedure ||
        lhsSym->declaredType->kind == ::bucle::sem::TypeKind::Function));
  // PASCALLI/LOWER-FIX-6: `Pick := f` in a function whose result is of a
  // routine type assigns a routine value to the result variable, as `p := f`
  // assigns one to a routine variable. Before, the source was lowered as an
  // implicit call: a routine variable of a type with parameters produced no
  // value, so nothing was stored and the function returned its uninitialised
  // result slot.
  const bool isProcResultLhs =
      (lhsSym && lhsSym->kind == ::bucle::sem::SymbolKind::Function &&
       C.resultSlot != kNoValue && C.resultType &&
       (C.resultType->kind == ::bucle::sem::TypeKind::Procedure ||
        C.resultType->kind == ::bucle::sem::TypeKind::Function));
  const ::bucle::sem::Type* procVarTy =
      isProcVarLhs ? lhsSym->declaredType
                   : (isProcResultLhs ? C.resultType : nullptr);

  if (procVarTy) {
    // RHS is one of:
    // (a) Named Function sym — zero-arg-call idiom would be wrong; emit FnAddr.
    // (b) Named Procedure sym — evaluate normally; impl_load_symbol_value emits FnAddr.
    // (c) Variable/Parameter with Function/Procedure type (proc-var copy: p := f) —
    //     Change 2: load the pointer directly, bypassing lowerExprCallback so that
    //     Change 1 in impl_load_symbol_value does not fire and call through f.
    // PASCALLI/SEM-FIX-7: a parameterless function or function variable that
    // semantics typed as its call's result is called, and its result is the
    // routine stored. Before, `p := GetProc` stored GetProc itself.
    const auto* rhsSym = resolved_symbol(C, rhsNode);
    const auto* rhsTy = resolved_type(C, rhsNode);
    const bool rhsCalled =
        rhsSym && rhsSym->declaredType &&
        rhsSym->declaredType->kind == ::bucle::sem::TypeKind::Function &&
        rhsTy && rhsTy != rhsSym->declaredType;
    if (rhsCalled) {
      if (C.lowerExprCallback) C.lowerExprCallback(rhsNode);
    } else if (rhsSym && rhsSym->kind == ::bucle::sem::SymbolKind::Function) {
      auto fnIt = C.symToFn.find(rhsSym);
      if (fnIt != C.symToFn.end()) {
        Type* fnPtrTy = bir_type(C, procVarTy);
        C.val[rhsNode] = C.B.fn_addr(fnIt->second->name, fnPtrTy);
      } else {
        // BUCLE/CALLBIND-1: the proc-var would have kept whatever it held.
        set_lower_error(C, rhsNode,
            "internal: no BIR function was declared for subprogram '"
            + rhsSym->name + "' before its address was assigned");
        return;
      }
    } else if (rhsSym &&
               (rhsSym->kind == ::bucle::sem::SymbolKind::Variable ||
                rhsSym->kind == ::bucle::sem::SymbolKind::Parameter) &&
               rhsSym->declaredType &&
               (rhsSym->declaredType->kind == ::bucle::sem::TypeKind::Function ||
                rhsSym->declaredType->kind == ::bucle::sem::TypeKind::Procedure)) {
      ensure_slot(C, rhsSym);
      ValueId slot = slot_for(C, rhsSym);
      if (slot != kNoValue) {
        Type* fnPtrTy = bir_type(C, rhsSym->declaredType);
        C.val[rhsNode] = C.B.load_ty(fnPtrTy, slot);
      }
    } else {
      if (C.lowerExprCallback) C.lowerExprCallback(rhsNode);
    }
  } else {
    if (C.lowerExprCallback) C.lowerExprCallback(rhsNode);
  }

  if (C.lowerExprCallback) C.lowerExprCallback(lhsNode);

  // PASCALLI/STR-PLUS (DG-STR-PLUS-B): `s[i] := c`, through store_string_index.
  const auto targetIt = C.stringIndexTargets.find(lhsNode);
  if (targetIt != C.stringIndexTargets.end()) {
    const auto rhsIt = C.val.find(rhsNode);
    if (rhsIt != C.val.end() && rhsIt->second != kNoValue)
      store_string_index(C, targetIt->second, rhsIt->second);
    return;
  }

  ValueId addrV = C.addr.count(lhsNode) ? C.addr[lhsNode] : kNoValue;
  if (addrV == kNoValue) {
    if (lhsSym && lhsSym->kind == ::bucle::sem::SymbolKind::Function) {
      // Pascal function-return assignment: FuncName := expr writes to the
      // function's result slot, allocated at function entry as C.resultSlot.
      addrV = C.resultSlot;
    } else {
      ensure_slot(C, lhsSym);
      addrV = slot_for(C, lhsSym);
    }
  }
  if (addrV == kNoValue) return;

  const auto* storeSemTy = lhsSym ? lhsSym->declaredType : resolved_type(C, lhsNode);
  if (lhsSym && lhsSym->kind == ::bucle::sem::SymbolKind::Function && C.resultType)
    storeSemTy = C.resultType;
  impl_assign_value_at(C, rhsNode, addrV, storeSemTy, setFillRangeFn,
                       collectionCloneFns);
}

void impl_lower_sequence_stmts(LoweringContext& C,
                               const ::bucle::ast::BaseASTNode& node,
                               const std::string& sequenceField) {
  const auto* seqHead = child_field(node, sequenceField);
  for (const auto* stmt : collect_sequence_items(seqHead))
    if (C.lowerStmtCallback) C.lowerStmtCallback(stmt);
}

void impl_lower_call_stmt(LoweringContext& C,
                          const ::bucle::ast::BaseASTNode& node,
                          const std::string& calleeField,
                          const std::string& argumentsField,
                          const std::vector<std::pair<std::string, std::string>>& writeFns,
                          const std::string& newlineFn,
                          const std::vector<std::pair<std::string, std::string>>& readFns,
                          const std::vector<std::pair<std::string, std::string>>& builtinFns,
                          bool preferStringViews) {
  const auto* argsHead = child_field(node, argumentsField);

  // Detect builtin kind before evaluating arguments so that read/readln can
  // access argument slots (lvalues) rather than pre-loaded values.
  ::bucle::sem::BuiltinKind builtin = ::bucle::sem::BuiltinKind::None;
  if (C.S) {
    auto it = C.S->resolvedCall.find(&node);
    if (it != C.S->resolvedCall.end()) builtin = it->second.builtin;
  }
  if (builtin == ::bucle::sem::BuiltinKind::None) {
    const auto* calleeNode = child_field(node, calleeField);
    if (calleeNode) {
      std::string calleeName;
      calleeNode->getFieldStr("identifier", calleeName);
      const std::string key = canon_op(calleeName);
      if (key == "write")   builtin = ::bucle::sem::BuiltinKind::Write;
      if (key == "writeln") builtin = ::bucle::sem::BuiltinKind::WriteLn;
      if (key == "read")    builtin = ::bucle::sem::BuiltinKind::Read;
      if (key == "readln")  builtin = ::bucle::sem::BuiltinKind::ReadLn;
      if (key == "insert")  builtin = ::bucle::sem::BuiltinKind::Insert;
      if (key == "delete")  builtin = ::bucle::sem::BuiltinKind::Delete;
    }
  }

  const bool isRead    = (builtin == ::bucle::sem::BuiltinKind::Read);
  const bool isReadLn  = (builtin == ::bucle::sem::BuiltinKind::ReadLn);

  if (isRead || isReadLn) {
    using TK = ::bucle::sem::TypeKind;
    // PASCALLI/STR-PLUS: whether the last reader consumed its line's end. A
    // line reader does; a number or a character leaves it for ReadLn.
    bool lineEndRead = false;
    for (const auto* argNode : collect_sequence_items(argsHead)) {
      const auto* ty = resolved_type(C, argNode);
      if (!ty) continue;
      // PASCALLI/STR-PLUS: where the value goes. A variable is its slot; an
      // element, a field or a dereference publishes its address when lowered,
      // as it does for an assignment; a string byte has no address and is
      // stored through its kernel. Before, only a variable was stored, and any
      // other argument was skipped without consuming input.
      const auto* sym = resolved_symbol(C, argNode);
      ValueId slot = kNoValue;
      StringIndexTarget byteTarget;
      if (sym) {
        ensure_slot(C, sym);
        slot = slot_for(C, sym);
      } else if (C.lowerExprCallback) {
        C.lowerExprCallback(argNode);
        const auto targetIt = C.stringIndexTargets.find(argNode);
        if (targetIt != C.stringIndexTargets.end())
          byteTarget = targetIt->second;
        else if (C.addr.count(argNode))
          slot = C.addr[argNode];
      }
      if (slot == kNoValue && byteTarget.address == kNoValue) continue;
      // Dispatched on the kind, so a `byte`, a subrange or an alias reaches the
      // integer reader rather than missing a table keyed by type name.
      if (ty->kind == TK::Char) {
        Function* rfn = ensure_fn(C, rt::kReadChar, C.B.typeI64(), {});
        ValueId v = C.B.call(*rfn, {}, C.B.typeI64());
        if (byteTarget.address != kNoValue)
          store_string_index(C, byteTarget, v);
        else
          impl_store_scalar(C, ty, bir_type(C, ty), slot, v);
        lineEndRead = false;
        continue;
      }
      const std::string dispatchName =
          ty->kind == TK::FixedString ? "fixed-string"
          : ty->kind == TK::String    ? "string"
          : ty->kind == TK::Real      ? "real"
                                      : "integer";
      std::string readFnName;
      for (const auto& [tn, fn] : readFns)
        if (tn == dispatchName) { readFnName = fn; break; }
      if (readFnName.empty()) continue;
      lineEndRead = ::bucle::sem::helpers::isStringLike(ty);
      if (ty && ty->kind == ::bucle::sem::TypeKind::FixedString) {
        Type* ptrTy = C.B.typePtr(C.B.typeI8());
        Function* rfn = ensure_fn(C, readFnName, ptrTy, {});
        ValueId text = C.B.call(*rfn, {}, ptrTy);
        Function* strlenFn = ensure_fn(C, "strlen", C.B.typeI64(), {ptrTy});
        ValueId length = C.B.call(*strlenFn, {text}, C.B.typeI64());
        Function* convert = ensure_fn(C, rt::kFixedInitLiteral, C.B.typeVoid(),
            {ptrTy, C.B.typeI64(), ptrTy, C.B.typeI64()});
        C.B.call(*convert,
            {slot, C.B.const_i64(ty->fixedStringCapacity), text, length},
            C.B.typeVoid());
        continue;
      }
      if (ty && ty->kind == ::bucle::sem::TypeKind::String) {
        {
          const std::string fromLiteral = rt::kArcFromBytes;
          Type* ptrTy = C.B.typePtr(C.B.typeI8());
          Function* rfn = ensure_fn(C, readFnName, ptrTy, {});
          ValueId text = C.B.call(*rfn, {}, ptrTy);
          Function* strlenFn = ensure_fn(C, "strlen", C.B.typeI64(), {ptrTy});
          ValueId length = C.B.call(*strlenFn, {text}, C.B.typeI64());
          Function* convert = ensure_fn(C, fromLiteral, ptrTy,
              {ptrTy, C.B.typeI64()});
          ValueId value = C.B.call(*convert, {text, length}, ptrTy);
          ValueId old = C.B.load_ty(ptrTy, slot);
          C.B.arc_release(old);
          C.B.store_ty(ptrTy, slot, value);
          continue;
        }
      }
      // The read helper's signature is the *value* type: a narrow variable is
      // read as a 64-bit integer and truncated into its storage, exactly as an
      // assignment to one is.
      Type* birTy = bir_type(C, ty);
      Function* rfn = ensure_fn(C, readFnName, birTy, {});
      ValueId v = C.B.call(*rfn, {}, birTy);
      // PASCALLI/ARRAY-BOUNDS: a subrange target checks what was read.
      v = checked_subrange_value(C, ty, nullptr, v);
      impl_store_scalar(C, ty, birTy, slot, v);
    }
    // PASCALLI/STR-PLUS: ReadLn ends by discarding the rest of its line, which
    // a bare `ReadLn` is nothing but. A line reader has already consumed it.
    if (isReadLn && !lineEndRead) {
      Function* skip = ensure_fn(C, rt::kReadSkipLine, C.B.typeVoid(), {});
      (void)C.B.call_v(*skip, {}, C.B.typeVoid());
    }
    return;
  }

  // String mutation procedures: evaluate arguments then delegate to emit_std_function.
  if (builtin == ::bucle::sem::BuiltinKind::Insert ||
      builtin == ::bucle::sem::BuiltinKind::Delete) {
    for (const auto* argNode : collect_sequence_items(argsHead))
      if (C.lowerExprCallback) C.lowerExprCallback(argNode);
    // No purity list: Insert and Delete mutate their target string in place, so
    // no name reachable from this dispatch could be declared side-effect-free.
    emit_std_function(C, node, builtin, argumentsField, builtinFns, {},
                      preferStringViews);
    return;
  }

  const bool isWrite   = (builtin == ::bucle::sem::BuiltinKind::Write);
  const bool isWriteln = (builtin == ::bucle::sem::BuiltinKind::WriteLn);

  if (isWrite || isWriteln) {
    for (const auto* argNode : collect_sequence_items(argsHead)) {
      // Evaluate each write argument individually. For function variables this
      // triggers Change 1 in impl_load_symbol_value, which emits the indirect
      // call and places the return value in C.val — the desired behaviour for write.
      if (C.lowerExprCallback) C.lowerExprCallback(argNode);
      const auto* ty = resolved_type(C, argNode);
      const std::string typeName = ty ? ty->name : "integer";
      // BUCLE/RUNTIME-4: a fixed string is BUCLE's layout, so its writer is
      // BUCLE's too and needs no table entry. Every other kind dispatches on the
      // language's writeFns, because how a language renders a number, a boolean
      // or its own ARC string is language policy.
      std::string writeFnName;
      if (ty && ty->kind == ::bucle::sem::TypeKind::FixedString) {
        writeFnName = rt::kFixedPrint;
      } else {
        for (const auto& [tn, fn] : writeFns)
          if (tn == typeName) { writeFnName = fn; break; }
      }
      // Enum and Subrange types have user-defined names that can't be pre-listed;
      // fall back to write_i64 since both lower to i64 ordinals.
      if (writeFnName.empty() && ty &&
          (ty->kind == ::bucle::sem::TypeKind::Enum ||
           ty->kind == ::bucle::sem::TypeKind::Subrange))
        writeFnName = "write_i64";
      // Function variable: Change 1 placed the call result in C.val already.
      // Dispatch on the function's return type (params[0]) for the write function.
      const ::bucle::sem::Type* writeTy = ty;
      if (writeFnName.empty() && ty &&
          ty->kind == ::bucle::sem::TypeKind::Function &&
          !ty->params.empty() && ty->params[0]) {
        writeTy = ty->params[0];
        for (const auto& [tn, fn] : writeFns)
          if (tn == writeTy->name) { writeFnName = fn; break; }
      }
      // PASCALLI/LOWER-FIX-4: an argument of a kind with no writer is a
      // semantic error. Skipping it without a word printed nothing for a
      // routine, a record or a set (SG1).
      if (writeFnName.empty()) {
        set_lower_error(C, argNode,
            "internal: no writer for a write argument of type '" + typeName +
            "'");
        return;
      }
      Type* argBirTy = writeTy &&
          writeTy->kind == ::bucle::sem::TypeKind::FixedString
              ? C.B.typePtr(C.B.typeI8()) : bir_type(C, writeTy);
      Function* wfn = ensure_fn(C, writeFnName, C.B.typeVoid(), {argBirTy});
      ValueId argV = C.val.count(argNode) ? C.val[argNode] : kNoValue;
      if (argV == kNoValue) argV = C.B.const_i64(0);
      (void)C.B.call(*wfn, {argV}, C.B.typeVoid());
    }
    if (isWriteln && !newlineFn.empty()) {
      Function* nlfn = ensure_fn(C, newlineFn, C.B.typeVoid(), {});
      (void)C.B.call(*nlfn, {}, C.B.typeVoid());
    }
    return;
  }

  const auto* calleeNode = child_field(node, calleeField);
  const auto* sym = resolved_symbol(C, calleeNode);
  // BUCLE/CALLBIND-1: an unresolved procedure callee is a semantic error, not a
  // silent no-op here (SG1).
  if (!sym) {
    const std::string calleeName = callee_name_text(calleeNode);
    set_lower_error(C, calleeNode ? calleeNode : &node,
        "internal: call to '"
        + (calleeName.empty() ? std::string("<unnamed callee>") : calleeName)
        + "' has no resolved subprogram symbol");
    return;
  }

  // Indirect call through a procedure/function variable or parameter.
  if ((sym->kind == ::bucle::sem::SymbolKind::Variable ||
       sym->kind == ::bucle::sem::SymbolKind::Parameter) && sym->declaredType &&
      (sym->declaredType->kind == ::bucle::sem::TypeKind::Procedure ||
       sym->declaredType->kind == ::bucle::sem::TypeKind::Function)) {
    ensure_slot(C, sym);
    ValueId slot = slot_for(C, sym);
    if (slot == kNoValue) return;
    Type* fnPtrTy = bir_type(C, sym->declaredType);
    ValueId fnPtr = C.B.load_ty(fnPtrTy, slot);
    // Unwrap ptr→fn: fnPtrTy is Ptr{params[0] = fn type}
    Type* fnTy = (fnPtrTy && fnPtrTy->kind == TypeKind::Ptr && !fnPtrTy->params.empty())
                 ? fnPtrTy->params[0] : nullptr;
    if (!fnTy || fnTy->kind != TypeKind::Function) return;
    std::vector<CharArgWriteBack> writeBacks;
    const auto callArgs = collect_call_args(C, argsHead, sym, writeBacks, true);
    (void)C.B.call_indirect_v(fnTy, fnPtr, callArgs);
    write_back_char_args(C, writeBacks);
    return;
  }

  // BUCLE/CALLBIND-1: as in impl_emit_resolved_call — a resolved procedure with
  // no BIR function is a lowering-order defect, and a silent return here made
  // the whole procedure call vanish without a word.
  auto fnIt = C.symToFn.find(sym);
  if (fnIt == C.symToFn.end()) {
    set_lower_error(C, &node,
        "internal: no BIR function was declared for subprogram '"
        + sym->name + "' before a call to it was lowered");
    return;
  }
  std::vector<CharArgWriteBack> writeBacks;
  const auto callArgs = collect_call_args(C, argsHead, sym, writeBacks, true);
  (void)C.B.call_v(*fnIt->second, callArgs, C.B.typeVoid());
  write_back_char_args(C, writeBacks);
}

void impl_alloca_decl_idents(LoweringContext& C,
                             const ::bucle::ast::BaseASTNode& node,
                             const std::string& identifiersField) {
  const auto* identsHead = child_field(node, identifiersField);
  for (const auto* ident : collect_sequence_items(identsHead))
    ensure_slot(C, resolved_symbol(C, ident));
}

// 5-22: on entering a loop/block body, push a cleanup frame for the body's own
// sem scope so break/continue/return can unwind it (Phase D) and the fall-through
// edge can release it. Returns that scope (nullptr when the construct has no sem
// scope — then no frame is pushed and block-granular release is skipped, e.g. a
// language whose loop node owns no scope). Pair every non-null result with a
// popCleanupScope() after the body and an emit_scope_releases_for() on each edge
// that leaves the body by fall-through.
static const ::bucle::sem::Scope* enter_block_scope(
    LoweringContext& C, const ::bucle::ast::BaseASTNode& owner, bool isLoop) {
  const ::bucle::sem::Scope* s =
      C.S ? ::bucle::sem::helpers::scopeByOwner(*C.S, &owner) : nullptr;
  if (s) C.pushCleanupScope(s, isLoop);
  return s;
}

void impl_lower_if(LoweringContext& C,
                   const ::bucle::ast::BaseASTNode& node,
                   const std::string& conditionField,
                   const std::string& thenField,
                   const std::string& elseField) {
  const auto* condNode = child_field(node, conditionField);
  // 1-11/R1: a control-flow test is evaluated in its own block, which need not
  // execute as often as the block this statement ends in, so its temporaries are
  // released at the root rather than at the statement boundary.
  C.releaseExprRootTemps = true;
  if (C.lowerExprCallback) C.lowerExprCallback(condNode);
  ValueId cond = condNode && C.val.count(condNode) ? C.val[condNode] : kNoValue;
  if (cond == kNoValue) cond = C.B.const_i1(false);

  auto* preBB    = C.B.BB;
  auto& then_bb  = C.B.createBlock(*C.currentFn, C.freshLabel("if.then"));
  auto& merge_bb = C.B.createBlock(*C.currentFn, C.freshLabel("if.merge"));

  const auto* elseNode = child_field(node, elseField);
  BasicBlock* elseBBPtr = nullptr;
  if (elseNode) {
    auto& else_bb = C.B.createBlock(*C.currentFn, C.freshLabel("if.else"));
    elseBBPtr = &else_bb;
  }
  C.B.positionAtEnd(preBB);
  C.B.cond_br(cond, then_bb.name, elseBBPtr ? elseBBPtr->name : merge_bb.name);

  C.B.positionAtEnd(&then_bb);
  const auto* thenNode = child_field(node, thenField);
  // 5-22: THEN_BODY owns its own sem Block scope (create_child_block_scope), so
  // its ARC locals are freed on the branch's own exit edge — the untaken branch
  // neither declares nor releases, and a then-local is invisible in `else`.
  const ::bucle::sem::Scope* thenScope =
      thenNode ? enter_block_scope(C, *thenNode, /*isLoop=*/false) : nullptr;
  if (thenNode && C.lowerStmtCallback) C.lowerStmtCallback(thenNode);
  if (thenScope) C.popCleanupScope();
  if (!block_has_terminator(C.B.BB)) {
    if (thenScope) emit_scope_releases_for(C, thenScope);
    C.B.br(merge_bb.name);
  }

  if (elseBBPtr && elseNode) {
    C.B.positionAtEnd(elseBBPtr);
    const ::bucle::sem::Scope* elseScope = enter_block_scope(C, *elseNode, /*isLoop=*/false);
    if (C.lowerStmtCallback) C.lowerStmtCallback(elseNode);
    if (elseScope) C.popCleanupScope();
    if (!block_has_terminator(C.B.BB)) {
      if (elseScope) emit_scope_releases_for(C, elseScope);
      C.B.br(merge_bb.name);
    }
  }
  C.B.positionAtEnd(&merge_bb);
}

void impl_lower_while(LoweringContext& C,
                      const ::bucle::ast::BaseASTNode& node,
                      const std::string& conditionField,
                      const std::string& bodyField) {
  auto* preBB     = C.B.BB;
  auto& header_bb = C.B.createBlock(*C.currentFn, C.freshLabel("while.header"));
  auto& body_bb   = C.B.createBlock(*C.currentFn, C.freshLabel("while.body"));
  auto& exit_bb   = C.B.createBlock(*C.currentFn, C.freshLabel("while.exit"));

  C.B.positionAtEnd(preBB);
  C.B.br(header_bb.name);

  C.B.positionAtEnd(&header_bb);
  const auto* condNode = child_field(node, conditionField);
  // 1-11/R1: a control-flow test is evaluated in its own block, which need not
  // execute as often as the block this statement ends in, so its temporaries are
  // released at the root rather than at the statement boundary.
  C.releaseExprRootTemps = true;
  if (C.lowerExprCallback) C.lowerExprCallback(condNode);
  ValueId cond = condNode && C.val.count(condNode) ? C.val[condNode] : kNoValue;
  if (cond == kNoValue) cond = C.B.const_i1(false);
  C.B.cond_br(cond, body_bb.name, exit_bb.name);

  C.B.positionAtEnd(&body_bb);
  C.loopStack.push_back({&header_bb, &exit_bb, C.cleanupStack.size()});
  const ::bucle::sem::Scope* bodyScope = enter_block_scope(C, node, /*isLoop=*/true);
  const auto* bodyNode = child_field(node, bodyField);
  if (bodyNode && C.lowerStmtCallback) C.lowerStmtCallback(bodyNode);
  if (bodyScope) C.popCleanupScope();
  C.loopStack.pop_back();
  if (!block_has_terminator(C.B.BB)) {
    if (bodyScope) emit_scope_releases_for(C, bodyScope);  // 5-22: per-iteration free
    C.B.br(header_bb.name);
  }

  C.B.positionAtEnd(&exit_bb);
}

void impl_lower_repeat(LoweringContext& C,
                       const ::bucle::ast::BaseASTNode& node,
                       const std::string& bodyField,
                       const std::string& conditionField) {
  auto* preBB   = C.B.BB;
  auto& body_bb = C.B.createBlock(*C.currentFn, C.freshLabel("repeat.body"));
  auto& cond_bb = C.B.createBlock(*C.currentFn, C.freshLabel("repeat.cond"));
  auto& exit_bb = C.B.createBlock(*C.currentFn, C.freshLabel("repeat.exit"));

  C.B.positionAtEnd(preBB);
  C.B.br(body_bb.name);

  C.B.positionAtEnd(&body_bb);
  C.loopStack.push_back({&cond_bb, &exit_bb, C.cleanupStack.size()});
  const ::bucle::sem::Scope* bodyScope = enter_block_scope(C, node, /*isLoop=*/true);
  const auto* bodyHead = child_field(node, bodyField);
  for (const auto* stmt : collect_sequence_items(bodyHead))
    if (C.lowerStmtCallback) C.lowerStmtCallback(stmt);
  if (bodyScope) C.popCleanupScope();
  C.loopStack.pop_back();
  if (!block_has_terminator(C.B.BB)) {
    if (bodyScope) emit_scope_releases_for(C, bodyScope);  // 5-22: per-iteration free
    C.B.br(cond_bb.name);
  }

  C.B.positionAtEnd(&cond_bb);
  const auto* condNode = child_field(node, conditionField);
  // 1-11/R1: a control-flow test is evaluated in its own block, which need not
  // execute as often as the block this statement ends in, so its temporaries are
  // released at the root rather than at the statement boundary.
  C.releaseExprRootTemps = true;
  if (C.lowerExprCallback) C.lowerExprCallback(condNode);
  ValueId cond = condNode && C.val.count(condNode) ? C.val[condNode] : kNoValue;
  if (cond == kNoValue) cond = C.B.const_i1(true);
  C.B.cond_br(cond, exit_bb.name, body_bb.name);

  C.B.positionAtEnd(&exit_bb);
}

void impl_lower_for(LoweringContext& C,
                    const ::bucle::ast::BaseASTNode& node,
                    const std::string& varField,
                    const std::string& initField,
                    const std::string& conditionField,
                    const std::string& bodyField,
                    const std::string& stepValueField) {
  const auto* varNode = child_field(node, varField);
  const auto* sym = resolved_symbol(C, varNode);
  ensure_slot(C, sym);
  ValueId varSlot = slot_for(C, sym);
  if (varSlot == kNoValue) return;
  Type* varType = bir_type(C, sym ? sym->declaredType : nullptr);

  const auto* stepNode = child_field(node, stepValueField);
  double stepVal = 1.0;
  if (stepNode) stepNode->getField("value", stepVal);
  const long long step = (stepVal < 0.0) ? -1LL : 1LL;
  const ICmpPred forPred = (step > 0) ? ICmpPred::SLE : ICmpPred::SGE;

  // PASCALLI/FOR-BOUND: both values are evaluated once, initial then final,
  // before the control variable is assigned, so the bound neither sees the
  // variable's new value nor follows a body that changes what it reads.
  const auto* initNode = child_field(node, initField);
  if (C.lowerExprCallback) C.lowerExprCallback(initNode);
  ValueId initVal = initNode && C.val.count(initNode) ? C.val[initNode] : kNoValue;
  const auto* condNode = child_field(node, conditionField);
  if (C.lowerExprCallback) C.lowerExprCallback(condNode);
  ValueId boundVal = condNode && C.val.count(condNode) ? C.val[condNode] : kNoValue;
  ValueId boundSlot = kNoValue;
  if (boundVal != kNoValue) {
    boundSlot = C.B.alloca_ty_hoisted(varType, &C.currentFn->blocks.front(),
                                      C.allocaInsertIdx);
    C.B.store_ty(varType, boundSlot, boundVal);
  }
  if (initVal != kNoValue) C.B.store_ty(varType, varSlot, initVal);

  // A subrange control variable is checked once, at entry, as Pascal states
  // the rule: both values must lie in its range when the loop runs at all, so
  // an empty loop is not checked, and a value proven inside needs no check.
  const auto* controlTy = sym ? sym->declaredType : nullptr;
  const bool checkSubrange =
      controlTy && controlTy->kind == ::bucle::sem::TypeKind::Subrange &&
      initVal != kNoValue && boundVal != kNoValue;
  const bool checkInit  = checkSubrange &&
                          !proven_inside_subrange(C, controlTy, initNode);
  const bool checkBound = checkSubrange &&
                          !proven_inside_subrange(C, controlTy, condNode);

  auto* preBB     = C.B.BB;
  auto* check_bb  = (checkInit || checkBound)
      ? &C.B.createBlock(*C.currentFn, C.freshLabel("for.check"))
      : nullptr;
  auto& header_bb = C.B.createBlock(*C.currentFn, C.freshLabel("for.header"));
  auto& body_bb   = C.B.createBlock(*C.currentFn, C.freshLabel("for.body"));
  auto& step_bb   = C.B.createBlock(*C.currentFn, C.freshLabel("for.step"));
  auto& exit_bb   = C.B.createBlock(*C.currentFn, C.freshLabel("for.exit"));

  C.B.positionAtEnd(preBB);
  if (check_bb) {
    C.B.cond_br(C.B.icmp_i64(forPred, initVal, boundVal),
                check_bb->name, header_bb.name);
    C.B.positionAtEnd(check_bb);
    if (checkInit)
      (void)checked_subrange_value(C, controlTy, nullptr, initVal);
    if (checkBound)
      (void)checked_subrange_value(C, controlTy, nullptr, boundVal);
  }
  C.B.br(header_bb.name);

  C.B.positionAtEnd(&header_bb);
  ValueId currI = C.B.load_ty(varType, varSlot);
  ValueId cmp = (boundSlot != kNoValue)
      ? C.B.icmp_i64(forPred, currI, C.B.load_ty(varType, boundSlot))
      : C.B.const_i1(false);
  C.B.cond_br(cmp, body_bb.name, exit_bb.name);

  C.B.positionAtEnd(&body_bb);
  C.loopStack.push_back({&step_bb, &exit_bb, C.cleanupStack.size()});
  const ::bucle::sem::Scope* bodyScope = enter_block_scope(C, node, /*isLoop=*/true);
  const auto* bodyNode = child_field(node, bodyField);
  if (bodyNode && C.lowerStmtCallback) C.lowerStmtCallback(bodyNode);
  if (bodyScope) C.popCleanupScope();
  C.loopStack.pop_back();
  if (!block_has_terminator(C.B.BB)) {
    if (bodyScope) emit_scope_releases_for(C, bodyScope);  // 5-22: per-iteration free
    C.B.br(step_bb.name);
  }

  C.B.positionAtEnd(&step_bb);
  ValueId prevI = C.B.load_ty(varType, varSlot);
  C.B.store_ty(varType, varSlot, C.B.add_i64(prevI, C.B.const_i64(step)));
  C.B.br(header_bb.name);

  C.B.positionAtEnd(&exit_bb);
}

// ─────────────────────────────────────────────────────────────────────────────
// impl_lower_for_range  — Python-style "for i in range:" lowering
//
// rangeField child may be:
//   CallASTNode { CALLEE="range", ARGS=[upper] }        — range(n) form
//   CallASTNode { CALLEE="range", ARGS=[lower, upper] } — range(a,b) form
//
//   CallASTNode { CALLEE="range", ARGS=[lower, upper, step] } — BUCHAR/1-96
//
// The iterator variable is typed i64 and increments by 1 each step, or by the
// step. Iterates [lower, upper) — lower-inclusive, upper-exclusive — and with a
// negative step counts down while the variable is above `upper`.
// ─────────────────────────────────────────────────────────────────────────────

// BUCHAR/1-96 (DG-1-96-C): a step whose value semantics folded, read under a
// sign the way the constant-divisor check reads one: `-1` is a unary minus over
// a literal and has no folded value of its own.
static bool range_step_known(const LoweringContext& C,
                             const ::bucle::ast::BaseASTNode* node,
                             long long& out) {
  if (!C.S || !node) return false;
  long long sign = 1;
  const ::bucle::ast::BaseASTNode* operand = nullptr;
  std::string unaryOp;
  if (node->getField("OPERAND", operand) && operand
      && (node->getFieldStr("op", unaryOp) || node->getFieldStr("oper", unaryOp))
      && (unaryOp == "-" || unaryOp == "+")) {
    sign = unaryOp == "-" ? -1 : 1;
    node = operand;
  }
  auto it = C.S->constValue.find(node);
  if (it == C.S->constValue.end()
      || it->second.kind != ::bucle::sem::ConstValue::Kind::Int)
    return false;
  out = sign * it->second.intValue;
  return out != 0;
}

void impl_lower_for_range(LoweringContext& C,
                          const ::bucle::ast::BaseASTNode& node,
                          const std::string& varField,
                          const std::string& rangeField,
                          const std::string& bodyField) {
  if (!C.currentFn) return;
  Type* i64 = C.B.typeI64();

  // Allocate iterator variable slot — hoisted to ensure it lands in the entry
  // block even when the for loop appears after other control-flow statements.
  const auto* varNode = child_field(node, varField);
  const auto* sym = resolved_symbol(C, varNode);
  if (!sym) return;
  ValueId varSlot = slot_for(C, sym);
  if (varSlot == kNoValue) {
    varSlot = C.B.alloca_ty_hoisted(i64, &C.currentFn->blocks.front(),
                                     C.allocaInsertIdx);
    C.slots[sym] = varSlot;
  }

  // Determine LOWER and UPPER nodes
  const auto* rangeNode = child_field(node, rangeField);
  const ::bucle::ast::BaseASTNode* lowerNode = nullptr;
  const ::bucle::ast::BaseASTNode* upperNode = nullptr;
  const ::bucle::ast::BaseASTNode* stepNode = nullptr;

  if (rangeNode) {
    std::string typeName;
    ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(rangeNode->nodeTypeId(), typeName);
    const bool isCallNode = typeName.find("CallASTNode") != std::string::npos;

    if (isCallNode) {
      // range(upper), range(lower, upper) or range(lower, upper, step)
      const auto* args = child_field(*rangeNode, "ARGS");
      if (args) {
        const auto* arg0 = child_field(*args, "VALUE");
        const auto* next = child_field(*args, "NEXT");
        if (next) {
          // two-arg form: range(lower, upper)
          lowerNode = arg0;
          upperNode = child_field(*next, "VALUE");
          // BUCHAR/1-96: the third argument is the step.
          if (const auto* third = child_field(*next, "NEXT"))
            stepNode = child_field(*third, "VALUE");
        } else {
          // one-arg form: range(upper), lower = 0
          upperNode = arg0;
        }
      }
    }
  }

  // Lower LOWER expression (or use constant 0)
  ValueId initVal = C.B.const_i64(0);
  if (lowerNode) {
    if (C.lowerExprCallback) C.lowerExprCallback(lowerNode);
    if (C.val.count(lowerNode) && C.val[lowerNode] != kNoValue)
      initVal = C.val[lowerNode];
  }
  C.B.store_ty(i64, varSlot, initVal);

  // BUCHAR/1-96 (DG-1-96-C): the step is evaluated once, before the loop, and
  // its sign chooses the test - `i < upper` counting up, `i > upper` counting
  // down. A step semantics folded costs the loop nothing; any other one is
  // tested where the loop needs it, and a zero stops the program here, because
  // semantics refuses only a zero it can see.
  long long knownStep = 1;
  ValueId stepVal = kNoValue;
  ValueId stepPositive = kNoValue;
  if (stepNode && !range_step_known(C, stepNode, knownStep)) {
    if (C.lowerExprCallback) C.lowerExprCallback(stepNode);
    if (C.val.count(stepNode)) stepVal = C.val[stepNode];
  }
  if (stepVal != kNoValue) {
    ValueId zero = C.B.icmp_i64(ICmpPred::EQ, stepVal, C.B.const_i64(0));
    auto* zeroPreBB = C.B.BB;
    auto& errBB = C.B.createBlock(*C.currentFn, C.freshLabel("range.zerostep"));
    auto& okBB  = C.B.createBlock(*C.currentFn, C.freshLabel("range.step"));
    C.B.positionAtEnd(zeroPreBB);
    C.B.cond_br(zero, errBB.name, okBB.name);
    C.B.positionAtEnd(&errBB);
    Function* reportFn = ensure_fn(C, "bucle_arith_zero_step", C.B.typeVoid(),
                                   {C.B.typePtr(C.B.typeI8())});
    (void)C.B.call_v(*reportFn, std::vector<ValueId>{C.B.const_cstr("range")},
                     C.B.typeVoid());
    C.B.br(okBB.name);  // the reporter exits(1); keep the CFG well-formed
    C.B.positionAtEnd(&okBB);
    stepPositive = C.B.icmp_i64(ICmpPred::SGT, stepVal, C.B.const_i64(0));
  }

  auto* preBB     = C.B.BB;
  auto& header_bb = C.B.createBlock(*C.currentFn, C.freshLabel("for.header"));
  auto& body_bb   = C.B.createBlock(*C.currentFn, C.freshLabel("for.body"));
  auto& step_bb   = C.B.createBlock(*C.currentFn, C.freshLabel("for.step"));
  auto& exit_bb   = C.B.createBlock(*C.currentFn, C.freshLabel("for.exit"));

  C.B.positionAtEnd(preBB);
  C.B.br(header_bb.name);

  // Header: check i < upper
  C.B.positionAtEnd(&header_bb);
  ValueId upperVal = kNoValue;
  if (upperNode) {
    if (C.lowerExprCallback) C.lowerExprCallback(upperNode);
    if (C.val.count(upperNode)) upperVal = C.val[upperNode];
  }
  ValueId currI = C.B.load_ty(i64, varSlot);
  ValueId cmp = kNoValue;
  if (upperVal != kNoValue && stepPositive != kNoValue) {
    // The sign is known only at run time: (step > 0 and i < upper) or
    // (step < 0 and i > upper), over `i1`s, both already computed.
    ValueId up   = C.B.icmp_i64(ICmpPred::SLT, currI, upperVal);
    ValueId down = C.B.icmp_i64(ICmpPred::SGT, currI, upperVal);
    ValueId stepNegative = C.B.xor_i64(stepPositive, C.B.const_i1(true));
    cmp = C.B.or_i64(C.B.and_i64(stepPositive, up),
                     C.B.and_i64(stepNegative, down));
  } else if (upperVal != kNoValue) {
    cmp = C.B.icmp_i64(knownStep > 0 ? ICmpPred::SLT : ICmpPred::SGT,
                       currI, upperVal);
  } else {
    cmp = C.B.const_i1(false);
  }
  C.B.cond_br(cmp, body_bb.name, exit_bb.name);

  // Body
  C.B.positionAtEnd(&body_bb);
  C.loopStack.push_back({&step_bb, &exit_bb, C.cleanupStack.size()});
  const ::bucle::sem::Scope* bodyScope = enter_block_scope(C, node, /*isLoop=*/true);
  const auto* bodyNode = child_field(node, bodyField);
  if (bodyNode && C.lowerStmtCallback) C.lowerStmtCallback(bodyNode);
  if (bodyScope) C.popCleanupScope();
  C.loopStack.pop_back();
  if (!block_has_terminator(C.B.BB)) {
    if (bodyScope) emit_scope_releases_for(C, bodyScope);  // 5-22: per-iteration free
    C.B.br(step_bb.name);
  }

  // Step: i = i + 1
  C.B.positionAtEnd(&step_bb);
  ValueId prevI = C.B.load_ty(i64, varSlot);
  if (!stepNode) {
    C.B.store_ty(i64, varSlot, C.B.add_i64(prevI, C.B.const_i64(1)));
    C.B.br(header_bb.name);
    C.B.positionAtEnd(&exit_bb);
    return;
  }
  // BUCHAR/1-96: i = i + step, unless the sum would leave int64. A step of 1
  // cannot pass `upper`, but a larger one can, from below int64's end to past
  // it, and the wrapped sum would satisfy the test again. The loop ends there
  // instead: the next value is past `upper` in either direction.
  const ValueId step = stepVal != kNoValue ? stepVal : C.B.const_i64(knownStep);
  const long long kMax = std::numeric_limits<long long>::max();
  const long long kMin = std::numeric_limits<long long>::min();
  ValueId overflow = kNoValue;
  if (stepPositive != kNoValue) {
    // step > 0: i > max - step; step < 0: i < min - step. Neither difference
    // wraps on its own side, and the other side's is never selected.
    ValueId upOvf = C.B.icmp_i64(ICmpPred::SGT, prevI,
                                 C.B.sub_i64(C.B.const_i64(kMax), step));
    ValueId downOvf = C.B.icmp_i64(ICmpPred::SLT, prevI,
                                   C.B.sub_i64(C.B.const_i64(kMin), step));
    ValueId stepNegative = C.B.xor_i64(stepPositive, C.B.const_i1(true));
    overflow = C.B.or_i64(C.B.and_i64(stepPositive, upOvf),
                          C.B.and_i64(stepNegative, downOvf));
  } else {
    overflow = knownStep > 0
        ? C.B.icmp_i64(ICmpPred::SGT, prevI, C.B.const_i64(kMax - knownStep))
        : C.B.icmp_i64(ICmpPred::SLT, prevI, C.B.const_i64(kMin - knownStep));
  }
  auto* stepPreBB = C.B.BB;
  auto& advance_bb = C.B.createBlock(*C.currentFn, C.freshLabel("for.advance"));
  C.B.positionAtEnd(stepPreBB);
  C.B.cond_br(overflow, exit_bb.name, advance_bb.name);
  C.B.positionAtEnd(&advance_bb);
  C.B.store_ty(i64, varSlot, C.B.add_i64(prevI, step));
  C.B.br(header_bb.name);

  C.B.positionAtEnd(&exit_bb);
}

// 5-22: release every cleanup frame above `downToDepth` (top-down), i.e. the
// block scopes entered inside the loop being left, including the loop's own body
// scope. Each frame nulls its slots, so the still-standing whole-function release
// no-ops. A null-scope frame releases nothing. Frames are not popped — the owning
// block/loop ops pop them structurally after body lowering.
static void release_loop_frames(LoweringContext& C, std::size_t downToDepth) {
  for (std::size_t k = C.cleanupStack.size(); k > downToDepth; ) {
    --k;
    if (C.cleanupStack[k].scope) emit_scope_releases_for(C, C.cleanupStack[k].scope);
  }
}

void impl_lower_loop_ctrl(LoweringContext& C,
                          const ::bucle::ast::BaseASTNode& node,
                          const std::string& typeField) {
  if (C.loopStack.empty()) return;
  const auto& lctx = C.loopStack.back();
  std::string ctrlType;
  node.getFieldStr(typeField, ctrlType);
  // 5-22: free this iteration's block-scoped ARC locals before the early exit,
  // which otherwise bypasses the fall-through back-edge release.
  release_loop_frames(C, lctx.cleanupDepth);
  if (ctrlType == "break" && lctx.exit)
    C.B.br(lctx.exit->name);
  else if (ctrlType == "continue" && lctx.header)
    C.B.br(lctx.header->name);
}

void impl_lower_case(LoweringContext& C,
                     const ::bucle::ast::BaseASTNode& node,
                     const std::string& valueField,
                     const std::string& caseItemsField,
                     const std::string& selectorsField,
                     const std::string& statementField,
                     const std::string& otherwiseField) {
  const auto* valueNode = child_field(node, valueField);
  // 1-11/R1: the subject is NOT marked for root release — it is read in every
  // check block, so it outlives its own root. Its temporaries stay in the
  // statement frame and are released after the merge block, once per evaluation.
  if (C.lowerExprCallback) C.lowerExprCallback(valueNode);
  ValueId caseVal = valueNode && C.val.count(valueNode) ? C.val[valueNode] : kNoValue;
  if (caseVal == kNoValue) return;

  auto* preBB    = C.B.BB;
  auto& merge_bb = C.B.createBlock(*C.currentFn, C.freshLabel("case.merge"));

  const auto* otherwiseNode = child_field(node, otherwiseField);
  BasicBlock* otherwiseBB = nullptr;
  if (otherwiseNode) {
    auto& ob = C.B.createBlock(*C.currentFn, C.freshLabel("case.otherwise"));
    otherwiseBB = &ob;
  }
  BasicBlock* finalFT = otherwiseBB ? otherwiseBB : &merge_bb;

  struct ItemEntry { const ::bucle::ast::BaseASTNode* item; BasicBlock* body; };
  std::vector<ItemEntry> entries;
  const auto* caseItemsHead = child_field(node, caseItemsField);
  for (const auto* ci : collect_sequence_items(caseItemsHead)) {
    auto& bb = C.B.createBlock(*C.currentFn, C.freshLabel("case.body"));
    entries.push_back({ci, &bb});
  }

  struct CheckEntry {
    BasicBlock* checkBB;
    const ::bucle::ast::BaseASTNode* selector;
    BasicBlock* bodyBB;
    BasicBlock* nextBB;
  };
  std::vector<CheckEntry> checks;
  for (const auto& e : entries) {
    const ::bucle::ast::BaseASTNode* selsHead = nullptr;
    e.item->getField(selectorsField, selsHead);
    for (const auto* sel : collect_sequence_items(selsHead)) {
      auto& chk = C.B.createBlock(*C.currentFn, C.freshLabel("case.check"));
      checks.push_back({&chk, sel, e.body, nullptr});
    }
  }
  for (std::size_t i = 0; i < checks.size(); ++i)
    checks[i].nextBB = (i + 1 < checks.size()) ? checks[i + 1].checkBB : finalFT;

  C.B.positionAtEnd(preBB);
  C.B.br(checks.empty() ? finalFT->name : checks[0].checkBB->name);

  for (const auto& chk : checks) {
    C.B.positionAtEnd(chk.checkBB);
    // 1-11/R1: each selector is evaluated in its own conditionally-reached check
    // block, so it releases there rather than in the merge block.
    if (C.lowerExprCallback) {
      C.releaseExprRootTemps = true;
      C.lowerExprCallback(chk.selector);
    }
    ValueId selVal = C.val.count(chk.selector) ? C.val[chk.selector] : kNoValue;
    if (selVal == kNoValue) { C.B.br(chk.nextBB->name); continue; }
    C.B.cond_br(C.B.icmp_i64(ICmpPred::EQ, caseVal, selVal),
                chk.bodyBB->name, chk.nextBB->name);
  }
  for (const auto& e : entries) {
    C.B.positionAtEnd(e.body);
    const ::bucle::ast::BaseASTNode* stmtNode = nullptr;
    e.item->getField(statementField, stmtNode);
    // 5-22: each arm body owns its own sem Block scope (create_child_block_scope
    // on CaseItemASTNode.BODY), so its ARC locals free on that arm's exit edge and
    // stay invisible to sibling arms.
    const ::bucle::sem::Scope* armScope =
        stmtNode ? enter_block_scope(C, *stmtNode, /*isLoop=*/false) : nullptr;
    if (stmtNode && C.lowerStmtCallback) C.lowerStmtCallback(stmtNode);
    if (armScope) C.popCleanupScope();
    if (!block_has_terminator(C.B.BB)) {
      if (armScope) emit_scope_releases_for(C, armScope);
      C.B.br(merge_bb.name);
    }
  }
  if (otherwiseBB && otherwiseNode) {
    C.B.positionAtEnd(otherwiseBB);
    const ::bucle::sem::Scope* owScope = enter_block_scope(C, *otherwiseNode, /*isLoop=*/false);
    if (C.lowerStmtCallback) C.lowerStmtCallback(otherwiseNode);
    if (owScope) C.popCleanupScope();
    if (!block_has_terminator(C.B.BB)) {
      if (owScope) emit_scope_releases_for(C, owScope);
      C.B.br(merge_bb.name);
    }
  }
  C.B.positionAtEnd(&merge_bb);
}

void impl_emit_goto(LoweringContext& C,
                    const ::bucle::ast::BaseASTNode& node,
                    const std::string& labelField) {
  const auto* labelNode = child_field(node, labelField);
  if (!labelNode) return;
  std::string ident;
  labelNode->getFieldStr("identifier", ident);
  BasicBlock& lbb = label_block(C, "label." + ident);
  if (!block_has_terminator(C.B.BB)) C.B.br(lbb.name);
}

void impl_lower_label_entry(LoweringContext& C,
                            const ::bucle::ast::BaseASTNode& node,
                            const std::string& labelField,
                            const std::string& statementField) {
  const auto* labelNode = child_field(node, labelField);
  if (!labelNode) return;
  std::string ident;
  labelNode->getFieldStr("identifier", ident);
  BasicBlock& lbb = label_block(C, "label." + ident);
  if (!block_has_terminator(C.B.BB)) C.B.br(lbb.name);
  C.B.positionAtEnd(&lbb);
  const auto* stmtNode = child_field(node, statementField);
  if (stmtNode && C.lowerStmtCallback) C.lowerStmtCallback(stmtNode);
}

void impl_predeclare_routines(
    LoweringContext& C,
    const ::bucle::ast::BaseASTNode* declsHead,
    const std::vector<std::string>& routineDeclNodeTypes) {
  if (!declsHead || routineDeclNodeTypes.empty() || !C.lowerStmtCallback) return;
  const bool saved = C.declareRoutinesOnly;
  C.declareRoutinesOnly = true;
  for (const auto* decl : collect_sequence_items(declsHead)) {
    if (!decl) continue;
    if (!C.lowerError.empty()) break;
    for (const auto& typeName : routineDeclNodeTypes) {
      if (!node_type_is(*decl, typeName)) continue;
      C.lowerStmtCallback(decl);
      break;
    }
  }
  C.declareRoutinesOnly = saved;
}

void impl_lower_program(LoweringContext& C,
                        const ::bucle::ast::BaseASTNode& node,
                        const std::string& declarationsField,
                        const std::string& mainField,
                        const std::vector<std::string>& runtimeInitFns,
                        const std::vector<std::string>& routineDeclNodeTypes) {
  Function* mainFn = nullptr;
  for (auto& f : C.M.funcs) if (f.name == "main") { mainFn = &f; break; }
  if (!mainFn) {
    auto* fnT = C.B.typeFn(C.B.typeI32(), {});
    mainFn = &C.B.createFunction("main", fnT);
    BasicBlock& entry = C.B.createBlock(*mainFn, "entry");
    C.B.positionAtEnd(&entry);
    C.currentFn = mainFn;
    C.allocaInsertIdx = 0;  // BUCHAR/1-101: a fresh entry block
  }
  // Call each language runtime init function before any declarations or user code.
  for (const auto& fnName : runtimeInitFns) {
    Function* initFn = ensure_fn(C, fnName, C.B.typeVoid(), {});
    (void)C.B.call(*initFn, {}, C.B.typeVoid());
  }
  // Call each used unit's init function in DFS dependency order (only if the
  // unit actually has an initialization section, tracked by unitInitSet).
  if (C.S) {
    for (const auto& uName : C.S->unitInitNames) {
      if (!C.S->unitInitSet.count(uName)) continue;
      const std::string initFnName =
          ::bucle::sem::canonicalize_name(uName, C.identifiersCaseSensitive()) + "_init";
      Function* fn = ensure_fn(C, initFnName, C.B.typeVoid(), {});
      (void)C.B.call(*fn, {}, C.B.typeVoid());
    }
  }
  // Predeclare BIR stubs for external unit symbols so that call sites can find
  // them in C.symToFn.  Parameter types are left empty; the LLVM lowering
  // corrects arity from the actual call-site argument types.
  if (C.S) {
    for (const auto* us : C.S->unitScopes) {
      for (const auto& kv : us->names) {
        const ::bucle::sem::Symbol* sym = kv.second;
        if (!sym || !sym->isExternal) continue;
        // BUCHAR/1-42: the defining side mints the same spelling from the same
        // identity, which is what keeps the declaration and the definition one
        // symbol at link time.
        const std::string extName = impl_source_link_name(
            ::bucle::sem::canonicalize_name(
                sym->name, C.identifiersCaseSensitive()));
        if (sym->kind == ::bucle::sem::SymbolKind::Procedure ||
            sym->kind == ::bucle::sem::SymbolKind::Function) {
          if (C.symToFn.count(sym)) continue;
          Type* retTy = (sym->kind == ::bucle::sem::SymbolKind::Function)
                        ? C.B.typeI64() : C.B.typeVoid();
          C.symToFn[sym] = ensure_fn(C, extName, retTy, {});
        } else if (sym->kind == ::bucle::sem::SymbolKind::Variable) {
          if (C.symToGlobal.count(sym)) continue;
          C.symToGlobal[sym] = ensure_external_global(C, extName, inline_storage_type(C, sym->declaredType));
        }
      }
    }
  }

  const auto* decls = child_field(node, declarationsField);
  // PASCALLI/SEM-FIX-1B: a program-level `var` is program-wide storage, exactly
  // as a unit-level one is unit-wide storage, so it is materialized the same
  // way and before anything that could name it. Run ahead of the routine bodies
  // and of main: whoever reaches ensure_slot first decides whether the symbol
  // is a global or a local, and every later reference follows that decision.
  // Not exported — a program is nobody's dependency.
  std::vector<std::pair<Global*, const ::bucle::sem::Type*>> programArcGlobals;
  materialize_level_var_globals(C, decls, /*exported=*/false, programArcGlobals);
  // BUCLE/CALLBIND-1: declare every subprogram of the program before lowering
  // any body, so a call to one declared further down resolves. Run here rather
  // than before `main` is created so the order of functions in the module is
  // the one it already was.
  impl_predeclare_routines(C, decls, routineDeclNodeTypes);
  for (const auto* decl : collect_sequence_items(decls))
    if (C.lowerStmtCallback) C.lowerStmtCallback(decl);
  const auto* mainNode = child_field(node, mainField);
  if (mainNode && C.lowerStmtCallback) C.lowerStmtCallback(mainNode);
  if (!block_has_terminator(C.B.BB)) {
    // Call each used unit's final function in reverse DFS order (only if the
    // unit actually has a finalization section, tracked by unitFinalSet).
    if (C.S) {
      for (const auto& uName : C.S->unitFinalNames) {
        if (!C.S->unitFinalSet.count(uName)) continue;
        const std::string finalFnName =
            ::bucle::sem::canonicalize_name(uName, C.identifiersCaseSensitive()) + "_final";
        Function* fn = ensure_fn(C, finalFnName, C.B.typeVoid(), {});
        (void)C.B.call(*fn, {}, C.B.typeVoid());
      }
    }
    emit_scope_releases(C);
    // PASCALLI/SEM-FIX-1B: main's scope release skips a symToGlobal-backed
    // symbol, so the program-level ARC vars it just stopped covering are
    // released here instead — the program's counterpart of `<unit>_final`.
    // arc_release is null-safe, so a var never assigned is a no-op.
    for (const auto& ag : programArcGlobals)
      emit_arc_global_release(C, ag.first, ag.second);
    C.B.ret_i32(C.B.const_i64(0));
  }
}

void impl_lower_unit(LoweringContext& C,
                     const ::bucle::ast::BaseASTNode& node,
                     const std::string& nameField,
                     const std::string& implField,
                     const std::string& initField,
                     const std::string& finalField,
                     const std::vector<std::string>& runtimeInitFns,
                     const std::vector<std::string>& routineDeclNodeTypes) {
  C.M.isUnit = true;

  const auto* nameNode = child_field(node, nameField);
  std::string unitName;
  if (nameNode) nameNode->getFieldStr("identifier", unitName);
  unitName = ::bucle::sem::canonicalize_name(unitName, C.identifiersCaseSensitive());

  // Predeclare BIR stubs for symbols imported from units this unit uses.
  if (C.S) {
    for (const auto* us : C.S->unitScopes) {
      for (const auto& kv : us->names) {
        const ::bucle::sem::Symbol* sym = kv.second;
        if (!sym || !sym->isExternal) continue;
        // BUCHAR/1-42: the defining side mints the same spelling from the same
        // identity, which is what keeps the declaration and the definition one
        // symbol at link time.
        const std::string extName = impl_source_link_name(
            ::bucle::sem::canonicalize_name(
                sym->name, C.identifiersCaseSensitive()));
        if (sym->kind == ::bucle::sem::SymbolKind::Procedure ||
            sym->kind == ::bucle::sem::SymbolKind::Function) {
          if (C.symToFn.count(sym)) continue;
          Type* retTy = (sym->kind == ::bucle::sem::SymbolKind::Function)
                        ? C.B.typeI64() : C.B.typeVoid();
          C.symToFn[sym] = ensure_fn(C, extName, retTy, {});
        } else if (sym->kind == ::bucle::sem::SymbolKind::Variable) {
          if (C.symToGlobal.count(sym)) continue;
          C.symToGlobal[sym] = ensure_external_global(C, extName, inline_storage_type(C, sym->declaredType));
        }
      }
    }
  }

  // Create zero-initialised BIR globals for unit-level `var` declarations, in
  // both INTERFACE (exported — visible to importing units) and IMPLEMENTATION
  // (internal — `InternalLinkage` applied generically at the LLVM layer per
  // the P5 rule). Registered in C.symToGlobal so ensure_slot resolves reads
  // and writes to the global's address rather than allocating a phantom local.
  // PASCALLI's `var` declarations carry no initializer, so every such global
  // is always zero-initialised — no constant-folding or deferred-init thunks
  // are needed (unlike BUCHAR's module-level `let`/`var`, phase 5-1b).
  // ARC-owning unit-var globals (String / list / set / dynarray): each holds one
  // owning heap reference that must be released once at `<unit>_final`. Collected
  // here (in interface + implementation order) and released in the final section
  // below — the cross-unit ARC lifecycle (5-11c String unit vars). Its BIR type is
  // the i8* pointer type, so `arc_release(load i8*)` verifies (mirrors the string
  // scope-release path; POD value globals never enter this list).
  std::vector<std::pair<Global*, const ::bucle::sem::Type*>> arcGlobals;
  auto lower_unit_level_vars = [&](const ::bucle::ast::BaseASTNode* sectionNode, bool exported) {
    if (!sectionNode) return;
    const ::bucle::ast::BaseASTNode* declHead = nullptr;
    sectionNode->getField("DECLARATIONS", declHead);
    materialize_level_var_globals(C, declHead, exported, arcGlobals);
  };
  lower_unit_level_vars(child_field(node, "INTERFACE"), /*exported=*/true);
  lower_unit_level_vars(child_field(node, implField), /*exported=*/false);

  // Collect exported function names from INTERFACE.DECLARATIONS.
  {
    const auto* iface = child_field(node, "INTERFACE");
    const ::bucle::ast::BaseASTNode* declHead = nullptr;
    if (iface) iface->getField("DECLARATIONS", declHead);
    for (const auto* item : collect_sequence_items(declHead)) {
      const auto* identNode = child_field(*item, "IDENT");
      if (!identNode) continue;
      std::string expName;
      identNode->getFieldStr("identifier", expName);
      expName = ::bucle::sem::canonicalize_name(expName, C.identifiersCaseSensitive());
      if (!expName.empty())
        C.M.exportedFunctions.insert(impl_source_link_name(expName));
    }
  }

  // Lower implementation declarations (bodies of procedures/functions).
  // Unit-level `var` blocks were already lowered to globals above (and must be
  // skipped here — at this point no function context exists yet, so handing
  // them to lowerStmtCallback would either alloca into a null block or crash).
  {
    const auto* implSection = child_field(node, implField);
    const ::bucle::ast::BaseASTNode* declHead = nullptr;
    if (implSection) implSection->getField("DECLARATIONS", declHead);
    // BUCLE/CALLBIND-1: as in impl_lower_program — every subprogram of the
    // implementation section is declared before any of their bodies is lowered.
    // The interface section needs no pre-pass of its own: a routine declared
    // there is defined in the implementation section, and it is the definition
    // that must be reachable from a call.
    impl_predeclare_routines(C, declHead, routineDeclNodeTypes);
    for (const auto* decl : collect_sequence_items(declHead)) {
      if (decl && node_type_is(*decl, "VarDeclarationBlockASTNode")) continue;
      if (C.lowerStmtCallback) C.lowerStmtCallback(decl);
    }
  }

  // Emit a void function for an init or final section. Saves/restores the full
  // lowering context so the outer state (main function, slot map) is undisturbed.
  auto lower_section_fn = [&](const std::string& fnName,
                               const ::bucle::ast::BaseASTNode* sectionNode,
                               bool emitStringsInit,
                               const std::function<void()>& epilogue) {
    Function& fn = C.B.createFunction(fnName, C.B.typeFn(C.B.typeVoid(), {}));
    auto* sv_BB  = C.B.BB;  auto* sv_F  = C.B.F;  auto* sv_Fn = C.currentFn;
    auto  sv_loops  = std::move(C.loopStack);
    auto  sv_labels = std::move(C.labelBlocks);
    auto  sv_res    = C.resultSlot;  const auto* sv_rty = C.resultType;
    const unsigned sv_cnt = C.blockCounter;
    const std::size_t sv_alloca = C.allocaInsertIdx;  // BUCHAR/1-101
    auto  sv_slots  = std::move(C.slots);
    C.loopStack.clear();  C.labelBlocks.clear();
    C.resultSlot = kNoValue;  C.resultType = nullptr;
    C.blockCounter = 0;  C.slots.clear();  C.allocaInsertIdx = 0;

    BasicBlock& entry = C.B.createBlock(fn, "entry");
    C.B.positionAtEnd(&entry);
    C.currentFn = &fn;
    if (emitStringsInit) {
      for (const auto& fnName : runtimeInitFns) {
        Function* sf = ensure_fn(C, fnName, C.B.typeVoid(), {});
        (void)C.B.call(*sf, {}, C.B.typeVoid());
      }
    }
    if (sectionNode && C.lowerStmtCallback) C.lowerStmtCallback(sectionNode);
    // Splice deferred global-lifecycle code (ARC releases) after the user body,
    // before the return — only if the body did not already terminate the block.
    if (epilogue && !block_has_terminator(C.B.BB)) epilogue();
    if (!block_has_terminator(C.B.BB)) C.B.ret_void();

    C.B.BB = sv_BB;  C.B.F = sv_F;  C.currentFn = sv_Fn;
    C.loopStack = std::move(sv_loops);  C.labelBlocks = std::move(sv_labels);
    C.resultSlot = sv_res;  C.resultType = sv_rty;
    C.blockCounter = sv_cnt;  C.slots = std::move(sv_slots);
    C.allocaInsertIdx = sv_alloca;
  };

  // Release each ARC-owning unit-var global once — the finalization epilogue.
  // arc_release is null-safe, so a var never assigned (still null) is a no-op.
  auto emit_arc_global_releases = [&]() {
    for (const auto& ag : arcGlobals)
      emit_arc_global_release(C, ag.first, ag.second);
  };

  const auto* initNode  = child_field(node, initField);
  if (initNode) {
    C.M.exportedFunctions.insert(unitName + "_init");
    lower_section_fn(unitName + "_init", initNode, true, {});
  }

  // Emit `<unit>_final` when the source declares a finalization section OR the
  // unit owns ARC globals needing release. Synthesizing it for the ARC-only case
  // mirrors BUCHAR's lower_module_program (5-1b) — the importer's `_final` call
  // gate (unitFinalSet) was widened in ModuleResolutionPass to match.
  const auto* finalNode = child_field(node, finalField);
  if (finalNode || !arcGlobals.empty()) {
    C.M.exportedFunctions.insert(unitName + "_final");
    const std::function<void()> epilogue =
        arcGlobals.empty() ? std::function<void()>{} : emit_arc_global_releases;
    lower_section_fn(unitName + "_final", finalNode, false, epilogue);
  }
}

void impl_lower_routine_decl(LoweringContext& C,
                             const ::bucle::ast::BaseASTNode& node,
                             const std::string& routineKind,
                             const std::string& identField,
                             const std::string& parametersField,
                             const std::string& implField,
                             const std::string& returnTypeField) {
  const bool isFunction = (routineKind == "Function");
  const auto* identNode = child_field(node, identField);
  if (!identNode) return;
  std::string fnName;
  identNode->getFieldStr("identifier", fnName);
  fnName = impl_source_link_name(
      ::bucle::sem::canonicalize_name(fnName, C.identifiersCaseSensitive()));
  const auto* sym = resolved_symbol(C, identNode);

  const ::bucle::sem::Type* retSemTy = nullptr;
  if (isFunction && !returnTypeField.empty()) {
    const auto* retNode = child_field(node, returnTypeField);
    retSemTy = resolved_type(C, retNode);
  }
  const bool fixedRet = returns_through_hidden_dest(retSemTy);
  Type* semanticRetBirTy = isFunction ? bir_type(C, retSemTy) : C.B.typeVoid();
  Type* retBirTy = fixedRet ? C.B.typeVoid() : semanticRetBirTy;

  const auto* paramsNode = child_field(node, parametersField);
  std::vector<Type*> paramTypes;
  if (fixedRet)
    paramTypes.push_back(C.B.typePtr(inline_storage_type(C, retSemTy)));
  if (paramsNode) {
    const ::bucle::ast::BaseASTNode* paramsSeqHead = nullptr;
    paramsNode->getField("PARAMETERS", paramsSeqHead);
    for (const auto* item : collect_sequence_items(paramsSeqHead)) {
      const ::bucle::ast::BaseASTNode* identsHead = nullptr;
      item->getField("IDENTIFIERS", identsHead);
      for (const auto* ident : collect_sequence_items(identsHead)) {
        const auto* s = resolved_symbol(C, ident);
        const bool byRef = s && (s->paramMode == ::bucle::sem::ParamMode::Reference ||
                                  s->paramMode == ::bucle::sem::ParamMode::Out);
        const bool byAddress =
            param_passed_by_address(s ? s->declaredType : nullptr);
        Type* elemTy = byAddress
            ? inline_storage_type(C, s->declaredType)
            : bir_type(C, s ? s->declaredType : nullptr);
        paramTypes.push_back((byRef || byAddress) ? C.B.typePtr(elemTy) : elemTy);
      }
    }
  }

  Type* fnTy = C.B.typeFnV(retBirTy, paramTypes);
  Function* fn = nullptr;
  for (auto& f : C.M.funcs) if (f.name == fnName) { fn = &f; break; }
  if (!fn) fn = &C.B.createFunction(fnName, fnTy);
  if (sym) C.symToFn[sym] = fn;

  // BUCLE/CALLBIND-1: the pre-pass wants exactly the work above — the signature
  // this same function would build for the definition, and the symToFn entry a
  // call site looks for. The body is lowered by the ordinary walk that follows.
  if (C.declareRoutinesOnly) return;

  const auto* impl = child_field(node, implField);
  if (!is_forward_or_external(impl) && fn->blocks.empty())
    lower_subroutine_body(C, impl, *fn, paramsNode, retSemTy);
}

void impl_lower_deref(LoweringContext& C,
                      const ::bucle::ast::BaseASTNode& node,
                      const std::string& ptrField,
                      const std::string& roleField) {
  const auto* ptrNode = child_field(node, ptrField);
  // The pointer_base identifier was loaded by impl_load_symbol_value;
  // C.val[ptrNode] holds the pointer value.
  ValueId ptrVal = ptrNode && C.val.count(ptrNode) ? C.val[ptrNode] : kNoValue;
  if (ptrVal == kNoValue) return;

  std::string role;
  node.getFieldStr(roleField, role);

  // The pointer value IS the pointee's address; lower_assign reads C.addr[node].
  // PASCALLI/STR-PLUS: published in every role, as an element's or a field's
  // is, because `Read(p^)` stores through an argument in value position.
  C.addr[&node] = ptrVal;
  C.borrowedStorage.insert(&node);
  if (role != "deref_lhs") {
    // Load the pointee value through the pointer.
    const auto* semPtrTy = resolved_type(C, ptrNode);
    if (!semPtrTy && ptrNode) {
      const auto* sym = resolved_symbol(C, ptrNode);
      if (sym) semPtrTy = sym->declaredType;
    }
    const ::bucle::sem::Type* pointeeSemTy = nullptr;
    if (semPtrTy && semPtrTy->kind == ::bucle::sem::TypeKind::Pointer)
      pointeeSemTy = semPtrTy->pointeeType;
    // PASCALLI/FIELD-INDEX: a set pointee's value is its words' address, as an
    // element's or a field's is; loading one read a pointer out of word zero.
    if (pointeeSemTy && pointeeSemTy->kind == ::bucle::sem::TypeKind::Set) {
      C.val[&node] = ptrVal;
      return;
    }
    Type* pointeeBirTy = bir_type(C, pointeeSemTy);
    C.val[&node] = C.B.load_ty(pointeeBirTy, ptrVal);
  }
}

void impl_lower_address_of(LoweringContext& C,
                            const ::bucle::ast::BaseASTNode& node,
                            const std::string& varField) {
  const auto* varNode = child_field(node, varField);
  const auto* sym = resolved_symbol(C, varNode);
  ensure_slot(C, sym);
  ValueId slot = slot_for(C, sym);
  if (slot == kNoValue) return;
  C.val[&node] = slot;
}

void impl_lower_nil(LoweringContext& C,
                    const ::bucle::ast::BaseASTNode& node) {
  const auto* semTy = resolved_type(C, &node);
  Type* birPtrTy = bir_type(C, semTy); // TypeKind::Pointer(void) → typePtr(typeI64())
  C.val[&node] = C.B.ptr_null(birPtrTy);
}

// PASCALLI/GRAMMAR-FIX-3: the storage of a `new` or `dispose` operand, and the
// pointer type it holds. A name's is its symbol's slot, as it always was. A
// selector chain, `new(c^.next)`, is lowered as the lvalue semantics typed it,
// and its outermost link publishes the address of the pointer, as an
// assignment target's does. False when there is no pointer storage to use.
static bool pointer_operand_storage(LoweringContext& C,
                                    const ::bucle::ast::BaseASTNode* ptrVarNode,
                                    const ::bucle::sem::Type*& ptrSemTy,
                                    ValueId& slot) {
  if (!ptrVarNode) return false;
  if (const auto* sym = resolved_symbol(C, ptrVarNode)) {
    ptrSemTy = sym->declaredType;
    if (!ptrSemTy || ptrSemTy->kind != ::bucle::sem::TypeKind::Pointer)
      return false;
    ensure_slot(C, sym);
    slot = slot_for(C, sym);
    return slot != kNoValue;
  }
  ptrSemTy = resolved_type(C, ptrVarNode);
  if (!ptrSemTy || ptrSemTy->kind != ::bucle::sem::TypeKind::Pointer)
    return false;
  if (!C.addr.count(ptrVarNode) && C.lowerExprCallback)
    C.lowerExprCallback(ptrVarNode);
  auto addrIt = C.addr.find(ptrVarNode);
  if (addrIt == C.addr.end() || addrIt->second == kNoValue) return false;
  slot = addrIt->second;
  return true;
}

void impl_lower_new_stmt(LoweringContext& C,
                          const ::bucle::ast::BaseASTNode& node,
                          const std::string& ptrVarField) {
  const ::bucle::sem::Type* ptrSemTy = nullptr;
  ValueId slot = kNoValue;
  if (!pointer_operand_storage(C, child_field(node, ptrVarField), ptrSemTy, slot))
    return;
  const auto* pointeeSemTy = ptrSemTy->pointeeType;

  // PASCALLI/ARRAY-BOUNDS: an array or set pointee is sized by its whole inline
  // footprint. bir_type decays both to one pointer, so `new(p)` of a
  // `^array[1..3] of integer` allocated 8 bytes and `p^[3]` wrote past them;
  // nothing reached that until `p^[i]` parsed.
  const bool inlineAggregate = pointeeSemTy &&
      (pointeeSemTy->kind == ::bucle::sem::TypeKind::Array ||
       pointeeSemTy->kind == ::bucle::sem::TypeKind::Set);
  Type* pointeeBirTy = inlineAggregate ? inline_storage_type(C, pointeeSemTy)
                                       : bir_type(C, pointeeSemTy);
  Type* ptrBirTy     = bir_type(C, ptrSemTy);
  ValueId newVal = C.B.new_heap(pointeeBirTy);
  // BUCLE/RUNTIME-8 (DG-RT-L). Op::New is the ONE allocation lowering emits by
  // hand - every other one in a compiled program originates inside a runtime
  // fragment, which reaches the checked doors in bucle_rt_alloc.h. malloc
  // returns null here exactly as it does there, and the program has nowhere to
  // put that: `new(p)` is a statement, not an expression, and the very next
  // thing it does is dereference `p`. So the guard is emitted at the one site
  // that needs it, in BIR, exactly as impl_emit_nonzero_divisor_guard is.
  impl_emit_nonnull_guard(C, "new", ptrBirTy, newVal);
  // PASCALLI/ARC-FIX-1: the pointee's ARC leaves start null, exactly as a
  // slot's do in ensure_slot. malloc hands back whatever the heap held, so the
  // first `p^ := s` released a garbage pointer as the old value, and a pointee
  // disposed before it was assigned released one too.
  if (::bucle::sem::helpers::isArcOwning(pointeeSemTy))
    C.B.store_ty(pointeeBirTy, newVal, C.B.ptr_null(pointeeBirTy));
  else if (::bucle::sem::helpers::transitivelyOwnsArc(pointeeSemTy))
    C.B.memset(newVal, C.B.const_i64(0),
               C.B.size_of_ty(inline_storage_type(C, pointeeSemTy)));
  C.B.store_ty(ptrBirTy, slot, newVal);
}

void impl_lower_set_literal(LoweringContext& C,
                             const ::bucle::ast::BaseASTNode& node,
                             const std::string& elementsField,
                             const std::string& setFillRangeFn) {
  const auto* setTy = resolved_type(C, &node);
  if (!setTy || setTy->kind != ::bucle::sem::TypeKind::Set) return;

  const long long W = ::bucle::sem::helpers::setWordCount(setTy);

  // Allocate [W x i64] result and zero all words.
  ValueId result = C.B.alloca_array(C.B.typeI64(), C.B.const_i64(W));
  for (long long wi = 0; wi < W; ++wi)
    C.B.store_ty(C.B.typeI64(),
                 C.B.gep(C.B.typeI64(), result, C.B.const_i64(wi)),
                 C.B.const_i64(0));

  // Process each element — children are pre-evaluated by post-order traversal;
  // only read from C.val, do not call lowerExprCallback again.
  // Bit positions use the element value directly as the absolute bit index
  // (base_low = 0 convention), matching the 'in' operator in impl_emit_binary_op.
  const auto* elemsHead = child_field(node, elementsField);
  for (const auto* elem : collect_sequence_items(elemsHead)) {
    std::string typeName;
    ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(elem->nodeTypeId(), typeName);
    const bool isRange = (typeName.find("SetElementRangeASTNode") != std::string::npos);

    if (isRange) {
      const ::bucle::ast::BaseASTNode* lowNode  = nullptr;
      const ::bucle::ast::BaseASTNode* highNode = nullptr;
      elem->getField("LOW",  lowNode);
      elem->getField("HIGH", highNode);
      ValueId loV = (lowNode  && C.val.count(lowNode))  ? C.val[lowNode]  : C.B.const_i64(0);
      ValueId hiV = (highNode && C.val.count(highNode)) ? C.val[highNode] : C.B.const_i64(0);
      if (setFillRangeFn.empty()) continue;
      Type* ptrTy = C.B.typePtr(C.B.typeI64());
      Function* fn = ensure_fn(C, setFillRangeFn, C.B.typeVoid(),
                               {ptrTy, C.B.typeI64(), C.B.typeI64(), C.B.typeI64()});
      (void)C.B.call(*fn, {result, loV, hiV, C.B.const_i64(0)}, C.B.typeVoid());
    } else {
      ValueId elemV = C.val.count(elem) ? C.val[elem] : kNoValue;
      if (elemV == kNoValue) continue;
      ValueId wordIdx = C.B.lshr_i64(elemV, C.B.const_i64(6));
      ValueId bitIdx  = C.B.and_i64(elemV, C.B.const_i64(63));
      ValueId mask    = C.B.shl_i64(C.B.const_i64(1), bitIdx);
      ValueId wordPtr = C.B.gep(C.B.typeI64(), result, wordIdx);
      ValueId word    = C.B.load_ty(C.B.typeI64(), wordPtr);
      C.B.store_ty(C.B.typeI64(), wordPtr, C.B.or_i64(word, mask));
    }
  }
  C.val[&node] = result;
}

void impl_lower_dispose_stmt(LoweringContext& C,
                              const ::bucle::ast::BaseASTNode& node,
                              const std::string& ptrVarField) {
  const ::bucle::sem::Type* ptrSemTy = nullptr;
  ValueId slot = kNoValue;
  if (!pointer_operand_storage(C, child_field(node, ptrVarField), ptrSemTy, slot))
    return;

  Type* ptrBirTy = bir_type(C, ptrSemTy);
  ValueId ptrVal = C.B.load_ty(ptrBirTy, slot);

  // PASCALLI/ARC-FIX-1: release what the pointee owns before its block goes,
  // as release_scope_slots does for a slot at scope exit; freeing the block
  // alone leaked every string it held. `dispose` of nil stays a no-op, so the
  // release is skipped for a null pointer rather than walking address zero.
  const auto* pointeeSemTy = ptrSemTy->pointeeType;
  const bool directArc = ::bucle::sem::helpers::isArcOwning(pointeeSemTy);
  if (C.currentFn &&
      (directArc || ::bucle::sem::helpers::transitivelyOwnsArc(pointeeSemTy))) {
    ValueId isNull =
        C.B.icmp_i64(ICmpPred::EQ, ptrVal, C.B.ptr_null(ptrBirTy));
    auto* preBB = C.B.BB;
    auto& releaseBB = C.B.createBlock(*C.currentFn,
                                      C.freshLabel("dispose.release"));
    auto& doneBB = C.B.createBlock(*C.currentFn, C.freshLabel("dispose.done"));
    C.B.positionAtEnd(preBB);
    C.B.cond_br(isNull, doneBB.name, releaseBB.name);
    C.B.positionAtEnd(&releaseBB);
    if (directArc) {
      auto* strPtrTy = C.B.typePtr(C.B.typeI8());
      C.B.arc_release(C.B.load_ty(strPtrTy, ptrVal));
    } else if (Function* w = aggregate_witness_if_defined(C, pointeeSemTy)) {
      call_aggregate_witness(C, w, kWitnessDestroy, ptrVal);
    } else {
      emit_aggregate_arc_walk(C, pointeeSemTy, ptrVal, AggArcOp::Destroy);
    }
    C.B.br(doneBB.name);
    C.B.positionAtEnd(&doneBB);
  }
  C.B.dispose_heap(ptrVal);
}

} // namespace bucle::lower::ops
