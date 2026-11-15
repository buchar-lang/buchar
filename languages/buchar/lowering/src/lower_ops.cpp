// =============================================
// File: languages\buchar\lowering\src\lower_ops.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/lowering/lower_ops.hpp>
#include <bucle/langs/buchar/sem/json_hooks.hpp>
#include <bucle/langs/buchar/sem/module_path.hpp>

#include <bucle/compiler/lowering/ops/lower_ops.hpp>
#include <bucle/compiler/backend/runtime/libm.hpp>
#include <bucle/compiler/bir/builder.hpp>
#include <bucle/compiler/bir/instruction.hpp>
#include <bucle/compiler/bir/module.hpp>
#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/sem/helpers.hpp>
#include <bucle/compiler/sem/numeric_domain.hpp>
#include <bucle/compiler/sem/symbol.hpp>
#include <bucle/compiler/sem/type.hpp>
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>

#include <algorithm>
#include <cctype>
#include <cstdint>
#include <functional>
#include <iterator>
#include <limits>
#include <string>
#include <unordered_set>
#include <vector>

using namespace bucle::bir;

namespace bucle::langs::buchar::lowering::ops {

// Forward-declared in the enclosing named namespace (definition below) so the
// anonymous-namespace module lowering (lower_module_program's value-composite
// global init, 5-11b Stage 1b-2) can reach it as well as the later value-decl
// paths. Enclosing-namespace names are visible inside the nested anonymous
// namespace.
static void store_static_array_literal(Context& C, ValueId basePtr,
                                       const ::bucle::sem::Type* arrSemTy,
                                       const ::bucle::ast::BaseASTNode* litNode);

// 5-11c G3: construct (and ARC-mark) a dynarray value from its declaration/global
// initializer, returning the owning i8* pointer (or a null ptr of `birType` when
// there is no value). Shared by the local dynarray decl path and the module-global
// deferred-init path so both build the dynarray identically. Forward-declared here
// so lower_module_program (earlier in the file) can reach it.
static ValueId construct_dynarray_value(Context& C,
                                        const ::bucle::sem::Type* semType,
                                        const ::bucle::ast::BaseASTNode* valNode,
                                        ::bucle::bir::Type* birType,
                                        const ::bucle::ast::BaseASTNode* typeNode = nullptr,
                                        const std::vector<ValueId>* knownExtents = nullptr);

// BUCHAR/5-8a: default-empty sparse allocation. Declared at ops scope (NOT inside
// the anonymous namespace below) so it names the same entity as its definition
// far down this file; the module-global deferred initializer calls it long before
// that point.
static ValueId emit_sparse_default_alloc(Context& C,
                                         const ::bucle::sem::Type* semTy,
                                         const ::bucle::ast::BaseASTNode* typeNode);

// Default-empty allocation for the other two collection kinds, declared at ops
// scope for the same reason (5-24: the module-global deferred initializer default-
// constructs through them). The value-decl branches below use the same entity.
static ValueId emit_list_default_alloc(Context& C,
                                       const ::bucle::sem::Type* semTy);
static ValueId emit_set_default_alloc(Context& C, const ::bucle::sem::Type* semTy);
static ValueId emit_assoc_default_alloc(Context& C, const ::bucle::sem::Type* semTy);
static ValueId assoc_key_witness(Context& C, const ::bucle::sem::Type* keyTy);
// BUCHAR/5-41 (DG-5-41-A): a string `let` bound to a slice and used only as an
// assoc key is a view, materialised where a key is retained. Defined beside the
// string slice kernel.
static bool buchar_try_lower_key_view(Context& C, const ::bucle::sem::Symbol* sym,
                                      const ::bucle::sem::Type* semType,
                                      ValueId slot, ::bucle::bir::Type* birType,
                                      const ::bucle::ast::BaseASTNode* valNode);
static ValueId buchar_materialize_key_view(Context& C,
                                           const ::bucle::ast::BaseASTNode* argN);
// BUCHAR/5-40: `list.remove` compares an aggregate element through the set key
// witness, whose runtime names are defined with the set lowering further down.
static ::bucle::lower::ops::SetKeyRuntimeFns buchar_set_key_fns();
// BUCHAR/1-18E:the `.bud` walk builds collections long before either of
// these is defined, so both are named here.
static bool mark_aggregate_elem_witness(Context& C, ValueId coll,
                                        const ::bucle::sem::Type* elemSemTy,
                                        const char* markFn);

// BUCHAR/5-24: default-construct an initializer-less class-1 (ARC-pointer) value —
// the single entry point shared by every collection kind, so a module global and a
// frame local are constructed by the same allocator rather than by parallel arms.
// `typeNode` is the declaration's type spec when available (its DIMS carry runtime
// extents); nullptr falls back to the interned compile-time extents. Returns
// kNoValue for a kind with no default construction.
static ValueId emit_class1_default_value(Context& C,
                                         const ::bucle::sem::Type* semTy,
                                         const ::bucle::ast::BaseASTNode* typeNode,
                                         ::bucle::bir::Type* birType);

// BUCHAR/5-24: a freshly allocated, ARC-managed empty `string` (length 0, its own
// terminated payload). An uninitialised ARC string used to stay null, and every
// read of one — print, len, concat — dereferenced it.
static ValueId emit_empty_arc_string(Context& C);

// BUCHAR/5-26, widened by BUCHAR/1-30: default-construct the ARC value at `addr`,
// recursing into an inline aggregate so every ARC leaf below it is built too. A
// collection or sparse member occupies its bare ARC pointer inline in the
// aggregate buffer, exactly as a `string` leaf does; nothing but a *declaration* used
// to construct one, so a field or element was left null and the first runtime call on
// it dereferenced null.
// This is the aggregate counterpart of the declaration's `emit_class1_default_value`
// and reuses it per leaf, so a member and a local are built by the same allocator.
// Declared at ops scope so the record-construct and static-array declaration paths
// (both earlier in this file) reach the single definition below.
//
// 1-30 made the leaf set uniform. 5-26 left a `string` leaf to "its own declaration
// path", which a record field and a static-array element do not have — their
// aggregate's declaration IS their declaration — so a `string` member stayed null
// and reading it segfaulted exactly as an unconstructed collection did. The static
// array's own constructor already knew this and built its `string` elements; that
// second constructor is gone, because two constructors that must agree about a leaf
// kind is the shape that disagreed here.
static void construct_arc_value_at(Context& C, ValueId addr,
                                   const ::bucle::sem::Type* semTy);

// BUCHAR/1-33 (DG-1-33-A): emit-once, per element type, the standalone function
// `__arc_elem_construct_<key>(i8* slot) -> void` whose whole body is the walk
// above, and return its name — or "" for an element type with no ARC leaf, which
// needs no constructor at all.
//
// It exists because the walk emits BIR and a growth path is C. A `dynarray` that
// grows exposes slots the allocator zeroed, and a zero is a null ARC handle whose
// first read segfaults; the runtime cannot build one itself because what a
// `list[int]` element needs is `buchar_list_new(4)` and what a
// `dynarray[int, 2]` element needs is a new/set_extent/commit sequence, and
// neither the element size nor the extents are on the container's payload.
// `elemDesc` is a witness over a slot, not a description of a type. So the
// language emits the constructor and the runtime is handed its address — the
// same division `buchar_dynarray_mark_witness` already makes for the aggregate
// element witness.
//
// Declared at ops scope because `.resize()` lowers far above the definition.
static std::string ensure_buchar_elem_construct_thunk(
    Context& C, const ::bucle::sem::Type* elemSemTy);

static void buchar_lower_subscript_impl(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const ::bucle::ast::BaseASTNode* objectNode,
    const ::bucle::ast::BaseASTNode* indexNode);

// BUCHAR/5-36: the checked row-major element offset of an `array` subscript.
// Declared here because the record-field subscript lowers far above it.
static ValueId buchar_static_array_offset(
    Context& C, const ::bucle::sem::Type* arrayTy,
    const std::vector<const ::bucle::ast::BaseASTNode*>& indexItems);

// BUCHAR/5-26: true for a type a bracket literal builds, so a nested literal's
// levels are partitioned between this array's dimensions and its element's own.
// Declared here because the static-array declaration path (earlier in this file)
// and store_static_array_literal (later) must make the same decision.
static bool buchar_literal_builds_type(const ::bucle::sem::Type* t);

namespace {

static const ::bucle::ast::BaseASTNode* child_field(
    const ::bucle::ast::BaseASTNode& n, const std::string& f) {
  const ::bucle::ast::BaseASTNode* c = nullptr;
  n.getField(f, c);
  return c;
}

static const ::bucle::sem::Type* resolved_type(
    const Context& C, const ::bucle::ast::BaseASTNode* node) {
  if (!C.S || !node) return nullptr;
  auto it = C.S->resolvedType.find(node);
  return it != C.S->resolvedType.end() ? it->second : nullptr;
}

static const ::bucle::sem::Symbol* resolved_symbol(
    const Context& C, const ::bucle::ast::BaseASTNode* node) {
  if (!C.S || !node) return nullptr;
  auto it = C.S->resolvedSymbol.find(node);
  return it != C.S->resolvedSymbol.end() ? it->second : nullptr;
}

static ValueId slot_for(Context& C, const ::bucle::sem::Symbol* symbol) {
  if (!symbol) return kNoValue;
  auto it = C.slots.find(symbol);
  return it != C.slots.end() ? it->second : kNoValue;
}

static bool has_terminator(const BasicBlock* BB) {
  if (!BB || BB->insts.empty()) return false;
  const auto op = BB->insts.back().op;
  return op == Op::Ret || op == Op::Br || op == Op::CondBr;
}

// Forward declaration: sem_to_bir(Record) lays out aggregate-typed fields with
// their inline storage type (see sem_to_bir_inline below).
static ::bucle::bir::Type* sem_to_bir_inline(Context& C,
                                             const ::bucle::sem::Type* t);

static ::bucle::bir::Type* sem_to_bir(Context& C, const ::bucle::sem::Type* t) {
  if (!t) return C.B.typeF64();
  if (t->name == "void"   || t->kind == ::bucle::sem::TypeKind::Void)    return C.B.typeVoid();
  if (t->name == "bool"   || t->kind == ::bucle::sem::TypeKind::Boolean) return C.B.typeI1();
  if (t->name == "float"  || t->kind == ::bucle::sem::TypeKind::Real)    return C.B.typeF64();
  // BUCHAR/1-3B: a complex value is an inline pair of binary64 components, in
  // (real, imaginary) order. The layout is stated identically in BOTH sem-to-BIR
  // mappings on purpose — this one and the core `bir_type` in
  // src/compiler/lowering/ops/lower_ops.cpp. A disagreement between them does
  // not fail a build or a verifier; it silently corrupts every aggregate copy
  // that carries a complex, because one side sizes the field and the other
  // writes it. The struct name is part of that agreement.
  if (t->kind == ::bucle::sem::TypeKind::Complex)
    return C.B.typeStruct("complex", {C.B.typeF64(), C.B.typeF64()});
  if (t->name == "string" || t->kind == ::bucle::sem::TypeKind::String)  return C.B.typePtr(C.B.typeI8());
  if (t->kind == ::bucle::sem::TypeKind::FixedString)
    return C.B.typeFixedString(t->fixedStringCapacity);
  if (t->kind == ::bucle::sem::TypeKind::PhysicalQuantity) {
    if (t->arraySize > 0)
      return C.B.typePtr(C.B.typeF64()); // backed by array[f64]
    return C.B.typeF64();
  }
  if (t->kind == ::bucle::sem::TypeKind::Expression)
    return C.B.typePtr(C.B.typeI8()); // AST pointer — opaque for now (BUCHAR-3)
  if (t->kind == ::bucle::sem::TypeKind::StaticArray) {
    if (!t->params.empty()) return C.B.typePtr(sem_to_bir(C, t->params[0]));
    return C.B.typePtr(C.B.typeI8());
  }
  if (t->kind == ::bucle::sem::TypeKind::List)
    return C.B.typePtr(C.B.typeI8());   // ARC-managed opaque heap pointer
  if (t->kind == ::bucle::sem::TypeKind::Reference)
    // 1-1: non-owning writable reference — a pointer to the referent's storage.
    return C.B.typePtr(t->params.empty() ? C.B.typeI8()
                                         : sem_to_bir(C, t->params[0]));
  if (t->kind == ::bucle::sem::TypeKind::HashSet)
    return C.B.typePtr(C.B.typeI8());   // set[T]: ARC-managed opaque heap pointer
  if (t->kind == ::bucle::sem::TypeKind::HashMap)
    return C.B.typePtr(C.B.typeI8());   // assoc[K,T]: ARC-managed opaque heap pointer
  // BUCHAR/1-18A: a resource handle (`file`, and later its stream siblings) is
  // an ARC-managed opaque heap pointer exactly as list/set/dynarray are - a
  // BucleFile*, whose payload belongs to the runtime alone.
  //
  // This line must agree with core `bir_type`'s Resource arm. The two are
  // parallel sem-to-BIR mappings and a disagreement between them is the classic
  // aggregate-layout corruption, which is why the core arm carries the mirror
  // of this comment.
  if (t->kind == ::bucle::sem::TypeKind::Resource)
    return C.B.typePtr(C.B.typeI8());
  // BUCHAR/5-38: must agree with core `bir_type`'s BigInt arm, for the reason
  // the Resource line above gives.
  if (t->kind == ::bucle::sem::TypeKind::BigInt)
    return C.B.typePtr(C.B.typeI8());
  // 5-11c G3: dynarray is also an ARC-managed opaque heap pointer (a BucharDynArray*),
  // the same i8* representation as list/set. Previously there was no DynArray arm, so
  // this fell through to i64 — harmless for locals (opaque pointers pun an i64 slot as
  // a ptr) but it under-typed a dynarray *global*, making arc_release(load i64) fail IR
  // verification. Representing it as ptr(i8) makes dynarray consistent everywhere.
  if (t->kind == ::bucle::sem::TypeKind::DynArray)
    return C.B.typePtr(C.B.typeI8());
  // BUCHAR/5-8a, DG-5-F: both sparse kinds are ARC-managed opaque heap pointers in
  // BUCHAR-5, exactly as list/set/dynarray are — a BucharSparseArray* and a
  // BucharSparseMatrix*. BUCHAR-6 replaces the helper calls with field-aware GEP
  // once collection layouts are stable; until then core learns no sparse layout.
  if (t->kind == ::bucle::sem::TypeKind::SparseArray
      || t->kind == ::bucle::sem::TypeKind::SparseMatrix)
    return C.B.typePtr(C.B.typeI8());
  // BUCHAR/5-23: a view is a non-owning rank-N *strided* descriptor
  //   { T* data, [N x i64] shape, [N x i64] stride }
  // Slicing a non-innermost axis or fixing an index yields a NON-contiguous
  // region, so a bare {data, len} pair cannot describe it and the dynarray
  // addressing helpers (which recompute row-major strides from `shape`) cannot
  // be reused. Strides are in elements, not bytes. This must stay byte-identical
  // to the core `bir_type` View arm — see src/compiler/lowering/ops/lower_ops.cpp.
  if (t->kind == ::bucle::sem::TypeKind::View) {
    ::bucle::bir::Type* elemTy = t->params.empty() ? C.B.typeI8()
                                                   : sem_to_bir(C, t->params[0]);
    const long long rank = t->dynArrayRank > 0 ? t->dynArrayRank : 1;
    ::bucle::bir::Type* axisTy =
        C.B.typeArray(C.B.typeI64(), static_cast<std::uint32_t>(rank));
    return C.B.typeStruct("view" + std::to_string(rank),
                          {C.B.typePtr(elemTy), axisTy, axisTy});
  }
  if (t->kind == ::bucle::sem::TypeKind::Tuple) {
    std::vector<::bucle::bir::Type*> elems;
    elems.reserve(t->params.size());
    for (const auto* p : t->params)
      elems.push_back(sem_to_bir_inline(C, p));
    return C.B.typeStruct("tuple_" + std::to_string(t->params.size()), elems);
  }
  if (t->kind == ::bucle::sem::TypeKind::TaggedUnion) {
    ::bucle::bir::Type* result = C.B.typeStruct(
        "tagged_union", {C.B.typeI64(), C.B.typeArray(C.B.typeI64(), 2)});
    result->copyKind = ::bucle::bir::CopyKind::Managed;
    return result;
  }
  if (t->kind == ::bucle::sem::TypeKind::Record) {
    std::vector<::bucle::bir::Type*> elems;
    elems.reserve(t->fieldTypes.size());
    // A record embeds each field by value: an aggregate field (e.g. a static
    // array) must use its inline storage type so the struct's size and field
    // offsets are correct (sem_to_bir(StaticArray) is the decayed pointer).
    for (const auto* ft : t->fieldTypes)
      elems.push_back(sem_to_bir_inline(C, ft));
    return C.B.typeStruct(t->name, elems);
  }
  if (t->kind == ::bucle::sem::TypeKind::Function) {
    ::bucle::bir::Type* retTy = t->params.empty() ? C.B.typeVoid()
                                                   : sem_to_bir(C, t->params[0]);
    std::vector<::bucle::bir::Type*> paramBirTypes;
    paramBirTypes.reserve(t->params.size() > 1 ? t->params.size() - 1 : 0);
    for (std::size_t i = 1; i < t->params.size(); ++i) {
      auto* paramTy = sem_to_bir(C, t->params[i]);
      if (t->params[i]
          && (t->params[i]->kind == ::bucle::sem::TypeKind::FixedString
              || t->params[i]->kind == ::bucle::sem::TypeKind::Record
              || t->params[i]->kind == ::bucle::sem::TypeKind::Tuple
              || t->params[i]->kind == ::bucle::sem::TypeKind::TaggedUnion))
        paramTy = C.B.typePtr(paramTy);
      paramBirTypes.push_back(paramTy);
    }
    return C.B.typePtr(C.B.typeFnV(retTy, paramBirTypes));
  }
  // All integer types are 64-bit *values* (D4=C: arithmetic promotes to int).
  //
  // BUCHAR/1-13 deleted the name-keyed width table that used to sit here. It
  // returned i8 for int8/uint8 and i32 for int32/uint32 — but only for those
  // four of the eight narrow spellings, and only at the sites that consulted
  // this function, while core `bir_type` kept loading and storing the same
  // objects as i64. A narrow local was allocated one byte and written eight at
  // a time. The width now lives in the semantic type and is asked for by name
  // through `impl_bir_storage_type`, at layout sites only.
  return C.B.typeI64();
}

// Inline storage type: the BIR type occupying bytes when a value of sem type
// `t` is embedded by value inside an aggregate (a record field or a dynarray
// element buffer). Identical to sem_to_bir except a StaticArray — whose *value*
// representation decays to a pointer — is laid out inline as its [total x elem]
// buffer, matching how a static-array variable is allocated, and except a narrow
// integer, which occupies its declared width rather than the 64 bits its value
// travels in (BUCHAR/1-13).
// The storage counterpart of sem_to_bir, deferring to core so that the narrow
// width rule has exactly one definition. Layout sites call this; value sites
// keep calling sem_to_bir.
static ::bucle::bir::Type* sem_to_bir_storage(Context& C,
                                              const ::bucle::sem::Type* t) {
  if (auto* narrow = ::bucle::lower::ops::impl_narrow_int_bir_type(C, t))
    return narrow;
  return sem_to_bir(C, t);
}

static ::bucle::bir::Type* sem_to_bir_inline(Context& C,
                                             const ::bucle::sem::Type* t) {
  if (t && t->kind == ::bucle::sem::TypeKind::StaticArray && !t->params.empty()) {
    long long total = t->arraySize > 0 ? t->arraySize : 1;
    return C.B.typeArray(sem_to_bir_inline(C, t->params[0]),
                         static_cast<unsigned>(total));
  }
  return sem_to_bir_storage(C, t);
}

// True when an element/field of sem type `t` is stored inline as an aggregate,
// so indexing/member access must expose its address (never a scalar load of a
// pointer-sized value). ARC-managed collections (list/dynarray/view) are stored
// as pointers and are deliberately excluded.
static bool is_inline_aggregate_elem(const ::bucle::sem::Type* t) {
  if (!t) return false;
  switch (t->kind) {
    case ::bucle::sem::TypeKind::StaticArray:
    case ::bucle::sem::TypeKind::Record:
    case ::bucle::sem::TypeKind::Tuple:
    case ::bucle::sem::TypeKind::FixedString:
    case ::bucle::sem::TypeKind::TaggedUnion:
      return true;
    default:
      return false;
  }
}

// BUCHAR/1-23: read one scalar element out of a collection's element buffer, or
// one scalar field out of an inline aggregate.
//
// Every collection allocates and strides its buffer at the element's STORAGE
// width (sem_to_bir_inline / size_of), while every integer VALUE in flight is
// 64 bits (BUCHAR/1-13, invariant W). The two types coincide for everything but
// a narrow integer, and there they must not be confused: reading a
// `dynarray[uint8, n]` element through the 64-bit value type loaded eight bytes
// from a one-byte slot, so `bytes[0]` on [65, 66, 67, 68] answered 0x44434241.
// The last element happened to look right only because the bytes past the buffer
// were zero, which is exactly what made the defect survive a casual test.
//
// The store direction needs no such helper: `Op::Store` carries its slot type
// and bir_to_llvm truncates a wider value into a narrower slot. There is
// deliberately no matching widening backstop on a load — the correct extension
// depends on a signedness the instruction does not carry — so the widening has
// to happen here, where the element's semantic kind is still in hand.
//
// An inline aggregate has no scalar value: its address IS its value. Callers
// check is_inline_aggregate_elem before asking.
static ValueId load_element_value(Context& C,
                                  const ::bucle::sem::Type* elemSemTy,
                                  ValueId elemAddr) {
  return ::bucle::lower::ops::impl_load_scalar(
      C, elemSemTy, sem_to_bir_inline(C, elemSemTy), elemAddr);
}

// BUCHAR/6-5 (DG-6-5-A): a `dynarray` element of a plain integer or real type
// is only ever accessed as that type - by generated code, and by the C kernels
// that read it through an lvalue of the same C type - or as bytes, so every
// load and store through its address is typed. An inline aggregate is reached
// through derived addresses and a `variant` payload is written as one type and
// read as another, so neither qualifies; a handle element would share the
// header's `any pointer` tag and gain nothing.
static void mark_typed_dynarray_element(Context& C, ValueId elemAddr,
                                        const ::bucle::sem::Type* elemSemTy) {
  if (elemAddr == kNoValue || !elemSemTy || is_inline_aggregate_elem(elemSemTy))
    return;
  ::bucle::bir::Type* storageTy = sem_to_bir_inline(C, elemSemTy);
  if (!storageTy || (storageTy->kind != ::bucle::bir::TypeKind::I
                     && storageTy->kind != ::bucle::bir::TypeKind::F))
    return;
  C.B.mark_typed_address(elemAddr, storageTy);
}

// BUCHAR/6-5 (DG-6-5-C): what every `dynarray` a program can read guarantees.
// A read before a declaration - a global's before its definition included - is
// refused, so the null a slot holds until its declaration runs is read only by
// the scope-exit release, which states no facts. The header is
// kDynArrayFixedHeaderBytes of fixed fields and then one 8-byte extent per
// axis; buchar_collections_rt.c asserts the fixed size, and an ARC payload is
// 16-byte aligned.
static constexpr std::uint64_t kDynArrayFixedHeaderBytes = 40;

static ::bucle::bir::PointerFacts dynarray_handle_facts(
    const ::bucle::sem::Type* ty) {
  ::bucle::bir::PointerFacts facts;
  if (!ty || ty->kind != ::bucle::sem::TypeKind::DynArray) return facts;
  const long long rank = ty->dynArrayRank > 0 ? ty->dynArrayRank : 1;
  facts.nonnull = true;
  facts.dereferenceable =
      kDynArrayFixedHeaderBytes + 8u * static_cast<std::uint64_t>(rank);
  facts.align = 8;
  return facts;
}

// The instruction defining `value` in the function being lowered. A fact is
// stated where its value was just produced, so the search runs newest first.
static ::bucle::bir::Instr* defining_instr(Context& C, ValueId value) {
  if (!C.currentFn || value == kNoValue) return nullptr;
  auto& blocks = C.currentFn->blocks;
  for (auto bb = blocks.rbegin(); bb != blocks.rend(); ++bb)
    for (auto it = bb->insts.rbegin(); it != bb->insts.rend(); ++it)
      if (it->hasResult && it->id == value) return &*it;
  return nullptr;
}

// BUCHAR/6-5 (DG-6-5-C): the facts of a value a declaration stores, stated on
// the call that produced it. Promoting a local's slot to a register keeps
// `nonnull` and drops dereferenceability, so a local's facts must sit at its
// origin. Only a producer that cannot answer null qualifies: the runtime
// constructors, which trap rather than fail, and a `def`, whose result is a
// value it read or built.
static void state_dynarray_origin_facts(Context& C, ValueId value,
                                        const ::bucle::sem::Type* ty) {
  const ::bucle::bir::PointerFacts facts = dynarray_handle_facts(ty);
  if (!facts.any()) return;
  ::bucle::bir::Instr* origin = defining_instr(C, value);
  if (!origin || origin->op != ::bucle::bir::Op::Call || !origin->ty
      || origin->ty->kind != ::bucle::bir::TypeKind::Ptr)
    return;
  static const char* const kConstructors[] = {
      "buchar_dynarray_new", "buchar_dynarray_new_shaped",
      "buchar_dynarray_clone"};
  bool qualifies = std::any_of(
      std::begin(kConstructors), std::end(kConstructors),
      [&](const char* name) { return origin->callee == name; });
  for (const auto& entry : C.symToFn)
    if (!qualifies && entry.second && entry.second->name == origin->callee)
      qualifies = true;
  if (qualifies) origin->ptrFacts = facts;
}

static ::bucle::bir::Function* find_function(const ::bucle::bir::Module& M,
                                              const std::string& name) {
  for (auto& f : M.funcs)
    if (f.name == name) return const_cast<::bucle::bir::Function*>(&f);
  return nullptr;
}

static ValueId fixed_string_to_arc(Context& C, ValueId source) {
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  ::bucle::bir::Function* fn = find_function(C.M, "bucle_fixed_string_to_arc");
  if (!fn)
    fn = &C.B.createFunction("bucle_fixed_string_to_arc",
                             C.B.typeFnV(ptrTy, {ptrTy}));
  return C.B.call(*fn, {source}, ptrTy);
}

static ::bucle::bir::Global* find_global(const ::bucle::bir::Module& M,
                                          const std::string& name) {
  for (auto& g : M.globals)
    if (g.name == name) return const_cast<::bucle::bir::Global*>(&g);
  return nullptr;
}

// Module export contract (5-1b, mirrors the `def` rule in
// impl_buchar_lower_def_fn): every top-level name is exported except those
// starting with `_`.
static bool is_exported_name(const std::string& name) {
  return !name.empty() && name.front() != '_';
}

// A BUCHAR module namespace must survive into the native symbol table. Each
// component is length-prefixed, and that alone is what makes the spelling
// injective: a reader cannot re-split `<len>.<text>` any other way, so neither
// another module/name split nor a user-written program identifier can reproduce
// it. The property therefore holds for ANY module string, dots included - which
// is what BUCHAR/3-12 relies on when a module's name becomes its path
// (`physics.units.si_units`). It does not rest on dots being absent from
// BUCHAR identifiers, as this comment previously claimed.
static std::string module_owned_link_name(const std::string& moduleName,
                                          const std::string& role,
                                          const std::string& sourceName) {
  return "__buchar.module."
       + std::to_string(moduleName.size()) + "." + moduleName + "."
       + std::to_string(role.size()) + "." + role + "."
       + std::to_string(sourceName.size()) + "." + sourceName;
}

static std::string module_export_link_name(const std::string& moduleName,
                                           const std::string& sourceName) {
  return module_owned_link_name(moduleName, "export", sourceName);
}

static std::string module_lifecycle_link_name(const std::string& moduleName,
                                              const std::string& phase) {
  return module_owned_link_name(moduleName, "lifecycle", phase);
}

static void set_lower_error(Context& C, const ::bucle::ast::BaseASTNode* node,
                            const std::string& msg) {
  if (!C.sourcePath.empty() && node && node->hasToken()) {
    const auto& loc = node->getToken().loc;
    C.lowerError = C.sourcePath + ":" + std::to_string(loc.line)
                 + ":" + std::to_string(loc.column) + ": error: " + msg;
  } else {
    C.lowerError = "error: " + msg;
  }
}

static std::vector<const ::bucle::ast::BaseASTNode*> collect_sequence_items(
    const ::bucle::ast::BaseASTNode* head) {
  std::vector<const ::bucle::ast::BaseASTNode*> items;
  std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
  const auto* cur = head;
  while (cur && seen.insert(cur).second) {
    const ::bucle::ast::BaseASTNode* item = nullptr;
    cur->getField("ITEM", item);
    if (!item) cur->getField("VALUE", item);
    if (item) items.push_back(item);
    cur = child_field(*cur, "NEXT");
  }
  return items;
}

// ── BUCHAR-5-3 dynarray lowering helpers ─────────────────────────────────────
// Emit a call to a `buchar_dynarray_*` runtime helper, declaring it lazily.
static ValueId dynarray_rt_call(Context& C, const std::string& name,
                                ::bucle::bir::Type* retTy,
                                const std::vector<::bucle::bir::Type*>& paramTys,
                                const std::vector<ValueId>& args) {
  ::bucle::bir::Function* fn = find_function(C.M, name);
  if (!fn) fn = &C.B.createFunction(name, C.B.typeFnV(retTy, paramTys));
  return C.B.call_v(*fn, args, retTy);
}

static std::string ensure_buchar_aggregate_elem_witness(
    Context& C, const ::bucle::sem::Type* semTy) {
  return ::bucle::lower::ops::impl_ensure_aggregate_elem_witness(
      C, semTy, "buchar_dynarray_clone", "buchar_list_clone",
      "buchar_set_clone", "buchar_assoc_clone", "buchar_variant_copyin",
      "buchar_variant_retain", "buchar_variant_destroy",
      "buchar_sparsearray_clone", "buchar_sparsematrix_clone");
}

// BUCHAR/1-77: the element witness of a bare `sparsearray` or `sparsematrix`
// element. A sparse value is an ARC pointer leaf like a collection, but it has
// no fixed runtime witness, so a `dynarray`, `list` or `assoc` of one installed
// none: it never released an element, and its copy-in shared one instead of
// cloning it. Core emits it per clone function, as it emits an aggregate's per
// type, rather than the fixed set in `buchar_runtime.cpp` gaining two: a body
// filled after the fragment link would name the sparse clone too late for it to
// select the sparse fragment, which a program that only declares such a
// container never links otherwise.
static std::string ensure_buchar_sparse_elem_witness(
    Context& C, const ::bucle::sem::Type* semTy) {
  using K = ::bucle::sem::TypeKind;
  if (!semTy) return {};
  if (semTy->kind == K::SparseArray)
    return ::bucle::lower::ops::impl_ensure_pointer_elem_witness(
        C, "buchar_sparsearray_clone");
  if (semTy->kind == K::SparseMatrix)
    return ::bucle::lower::ops::impl_ensure_pointer_elem_witness(
        C, "buchar_sparsematrix_clone");
  return {};
}

// BUCHAR/1-79: core's `impl_copy_aggregate` copies a borrowed aggregate in
// through the type's witness, which it finds by name and never emits; with none
// it copies a non-string leaf as bytes, so the copy shares it. Whether a witness
// existed depended on which site had lowered first - a `def` precedes the
// program's own declarations - so every BUCHAR copy-in ensures it here. A
// string-only aggregate keeps core's inline walk, and a staging buffer copies
// nothing in, so neither emits one.
static bool buchar_copy_aggregate(Context& C, const ::bucle::sem::Type* storeSemTy,
                                  ValueId destination,
                                  const ::bucle::ast::BaseASTNode* sourceNode,
                                  bool sourceIsBorrowed = true,
                                  bool destinationIsStagingBuffer = false) {
  if (sourceIsBorrowed && !destinationIsStagingBuffer && storeSemTy
      && !::bucle::sem::helpers::arcLeavesAllString(storeSemTy))
    (void)ensure_buchar_aggregate_elem_witness(C, storeSemTy);
  return ::bucle::lower::ops::impl_copy_aggregate(
      C, storeSemTy, destination, sourceNode, sourceIsBorrowed,
      destinationIsStagingBuffer);
}

// The witness a container installs for an element that no fixed per-kind
// marker covers: a sparse element's, else an ARC-owning aggregate's, else ""
// for a POD element, which installs nothing.
static std::string ensure_buchar_elem_witness(Context& C,
                                              const ::bucle::sem::Type* semTy) {
  std::string sparse = ensure_buchar_sparse_elem_witness(C, semTy);
  if (!sparse.empty()) return sparse;
  return ensure_buchar_aggregate_elem_witness(C, semTy);
}

// B3b / DG-5-M: dispatch a per-type element-ARC witness op (0 copy-in / 1 retain /
// 2 destroy) on an ARC-owning aggregate at `addr`. Ensures the witness is emitted
// (BUCHAR supplies the Tier-B clone-fn names), then calls it. A no-op when `semTy`
// is not an ARC-owning aggregate. Used by the BUCHAR static-array value-copy sites
// (the core copy/scope paths call the witness directly); keeps a single per-type
// ARC copy/destroy engine across every site.
static void aggregate_arc_op(Context& C, ValueId addr,
                             const ::bucle::sem::Type* semTy, long long op) {
  if (addr == kNoValue) return;
  std::string wn = ensure_buchar_aggregate_elem_witness(C, semTy);
  if (wn.empty()) return;
  auto* i64Ty = C.B.typeI64();
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  dynarray_rt_call(C, wn, C.B.typeVoid(), {i64Ty, ptrTy}, {C.B.const_i64(op), addr});
}

// 5-12B Slice C: produce an independently-owned copy of a *top-level* ARC heap
// collection value `v` (an `i8*` pointer) — used for the `own` collection-param
// prologue clone-in. A `string` is immutable, so a retain yields an independent
// value (mirrors the `var s = borrowedString` decl-init); a `list`/`set`/
// `dynarray` deep-clones via its Tier-B clone fn. The caller's collection is left
// untouched and the returned pointer is released at callee scope exit. Returns `v`
// unchanged for a non-collection type (caller guards with isArcOwning).
static ValueId clone_own_collection(Context& C, const ::bucle::sem::Type* t,
                                    ValueId v) {
  using K = ::bucle::sem::TypeKind;
  if (!t || v == kNoValue) return v;
  auto* p = C.B.typePtr(C.B.typeI8());
  switch (t->kind) {
    case K::String:   return C.B.arc_retain(v);
    // BUCHAR/5-38: immutable like a string, so a retain is an independent copy.
    case K::BigInt:   return C.B.arc_retain(v);
    case K::List:     return dynarray_rt_call(C, "buchar_list_clone",     p, {p}, {v});
    case K::HashSet:  return dynarray_rt_call(C, "buchar_set_clone",      p, {p}, {v});
    case K::HashMap:  return dynarray_rt_call(C, "buchar_assoc_clone",    p, {p}, {v});
    case K::DynArray: return dynarray_rt_call(C, "buchar_dynarray_clone", p, {p}, {v});
    // BUCHAR/1-77: a sparse value is a value type too. Returning `v` here aliased
    // it, so a borrowed sparse element converted into another collection, or a
    // borrowed sparse field returned, was released by both owners.
    case K::SparseArray:
      return dynarray_rt_call(C, "buchar_sparsearray_clone", p, {p}, {v});
    case K::SparseMatrix:
      return dynarray_rt_call(C, "buchar_sparsematrix_clone", p, {p}, {v});
    default:          return v;
  }
}

// 5-12B/ARC-RESIDUALS Part B: give the caller an independently-owned copy of a
// *borrowed* return value `v` of ARC-owning type `rt` (value semantics). Used when
// `return`ing a borrowed sub-object (`r.field`, `a[i]`) or a borrow/ref parameter
// by identity: the caller receives an owned value that the scope-exit release of
// the borrowed source cannot free or alias. A top-level collection retains a
// `string` / deep-clones a `list`/`set`/`dynarray`; an ARC-leaf aggregate deep-
// copies its leaves in place through a temp via the per-type witness (op 0). An
// owned rvalue (call/literal/constructor) and a moved local never reach here.
static ValueId owned_copy_of_return(Context& C, ValueId v,
                                    const ::bucle::sem::Type* rt) {
  if (v == kNoValue || !rt) return v;
  if (::bucle::sem::helpers::isArcOwning(rt))
    return clone_own_collection(C, rt, v);          // string retain / collection clone
  auto* birTy = sem_to_bir(C, rt);
  ValueId tmp = C.B.alloca_ty(birTy);
  C.B.store_ty(birTy, tmp, v);
  aggregate_arc_op(C, tmp, rt, /*copy-in=*/0);       // deep-copy the ARC leaves in place
  return C.B.load_ty(birTy, tmp);
}

// B3b (borrowed→owned copy-in): whether an initializer expression is a BORROWED
// lvalue (an identifier bound to a Variable, a member access `r.field`, or a
// subscript `a[i]`) — read into an owning variable, an ARC value there needs a
// value copy-in (retain `string` / deep-clone `list`) — vs an OWNED rvalue
// (literal / constructor / call), which is moved unchanged. Mirrors the core
// dynarray value-init borrowed/owned classification for consistency across types.
// BUCHAR/5-26: one definition, in core. This used to be a private copy of the
// same rule, and the core assignment path grew its own borrowed/owned test —
// two classifiers that must agree, where disagreement leaks on one side and
// double-frees on the other. A Parameter counts as borrowed for the reason the
// core note records: the caller still owns its storage, so
// `var s: list[int] = param;` must clone rather than alias.
static bool arc_init_is_borrowed(Context& C, const ::bucle::ast::BaseASTNode* valNode) {
  return ::bucle::lower::ops::impl_source_is_borrowed_lvalue(C, valNode);
}

// BUCHAR/1-24: the storage an inline-aggregate (record/tuple) LVALUE occupies.
// Two sources, in the order `impl_copy_aggregate` already uses, because a
// record-constructor field arm cannot call that helper: the field's ARC copy-in
// has to ensure the per-type witness, which the core helper only calls when one
// is already defined.
//   1. an exposed address — a constructor temp, a tuple literal, `r.field`,
//      `a[i]`;
//   2. a plain aggregate variable's slot — a bare identifier exposes NO `C.addr`,
//      and this step is what BUCHAR/1-24 restored. Without it a named record
//      reached the memcpy as its loaded struct SSA value ("memcpy/memmove source
//      must be a pointer"), or, where no value was published either, as no copy
//      at all — a field silently left holding stack garbage.
// Returns kNoValue for an expression with no storage; see the spilling wrapper
// below.
static ValueId buchar_aggregate_lvalue_address(
    Context& C, const ::bucle::ast::BaseASTNode* sourceNode) {
  if (!sourceNode) return kNoValue;
  auto ait = C.addr.find(sourceNode);
  if (ait != C.addr.end() && ait->second != kNoValue) return ait->second;
  return slot_for(C, resolved_symbol(C, sourceNode));
}

// The address a bulk copy reads FROM, for every producer shape. An lvalue hands
// back its own storage; a producer with no storage at all - a by-value call
// result, whose whole aggregate is one SSA struct - is SPILLED into a temp so
// the copy has a pointer to work from. That third step is the one BUCHAR/1-24
// first shipped without: `holder(p = make_pt())` handed the MemCopy the struct
// value and BIR verification rejected it, exactly as a bare identifier had.
//
// The two steps cannot be collapsed. A Record/Tuple lvalue publishes its ADDRESS
// as its `C.val` too (the address-only inline-aggregate convention), so reading
// `C.val` before the lvalue steps would spill a pointer into a temp and copy the
// pointer instead of the aggregate. Every producer that publishes an address as
// its value also publishes `C.addr`, so step 1 always claims those first and only
// a genuine struct value reaches the spill.
static ValueId buchar_inline_aggregate_source_address(
    Context& C, const ::bucle::ast::BaseASTNode* sourceNode,
    const ::bucle::sem::Type* semTy) {
  ValueId lvalue = buchar_aggregate_lvalue_address(C, sourceNode);
  if (lvalue != kNoValue) return lvalue;
  if (!sourceNode || !semTy || !C.currentFn) return kNoValue;
  auto vit = C.val.find(sourceNode);
  if (vit == C.val.end() || vit->second == kNoValue) return kNoValue;
  ::bucle::bir::Type* inlineTy = sem_to_bir_inline(C, semTy);
  ValueId tmp = C.B.alloca_ty_hoisted(inlineTy, &C.currentFn->blocks.front(),
                                      C.allocaInsertIdx);
  C.B.store_ty(inlineTy, tmp, vit->second);
  return tmp;
}

// The Tier-B deep-clone function for a cloneable ARC collection kind. A `string`
// and a `resource` are retained instead, and have none. BUCHAR/1-70: shared by
// the declaration copy-in below and the tuple unpack, whose private list of
// kinds had stopped at `string`/`dynarray`/`list`.
static const char* buchar_arc_clone_fn(const ::bucle::sem::Type* t) {
  using K = ::bucle::sem::TypeKind;
  switch (t ? t->kind : K::Error) {
    case K::List:         return "buchar_list_clone";
    case K::HashSet:      return "buchar_set_clone";
    case K::HashMap:      return "buchar_assoc_clone";
    case K::DynArray:     return "buchar_dynarray_clone";
    case K::SparseArray:  return "buchar_sparsearray_clone";
    case K::SparseMatrix: return "buchar_sparsematrix_clone";
    default:              return nullptr;
  }
}

// B3b: copy-in an ARC scalar/pointer value declared into an owning variable when
// its initializer is a borrowed lvalue — retain a `string`, deep-clone a `list` —
// so the new variable independently owns it (value semantics) and scope-exit
// release cannot double-free a still-live reference. Owned rvalues and non-ARC
// values pass through unchanged. (Records/tuples/static arrays copy via the
// per-type witness; a dynarray DECLARATION via impl_dynarray_value_from_init —
// this closes the remaining `string`/`list` value-decl cases for cross-type
// consistency, and a dynarray stored into a tuple or record field.)
static ValueId copyin_arc_decl_value(Context& C,
                                     const ::bucle::ast::BaseASTNode* valNode,
                                     const ::bucle::sem::Type* semType,
                                     ValueId storeVal) {
  // 1-11/R1: this declaration takes ownership of whatever it stores, so the
  // value stops being a statement temporary. On the borrowed path the clone
  // below is a fresh +1 that was never registered and this is a no-op; on the
  // owned path it withdraws exactly the registration the producer made, which is
  // what keeps the statement-boundary release from freeing the new owner's
  // value.
  //
  // BUCHAR/1-22 (DG-1-22-E): a WITHDRAWN registration settles the question by
  // itself. It means the producer built a fresh `+1` that no symbol names, so
  // this declaration moves it and must not retain on top of it. The AST test
  // below cannot decide those cases: `l.pop()` moves the list's reference out,
  // and `.dim`/`.unit`/`.baseunit`/`.view[U]` each format a new string, yet all
  // five are a member access — `.dim` indistinguishable in shape from the
  // genuinely borrowed `r.name`. Classifying them as borrowed withdrew the
  // registration and then retained, leaking one reference per declaration.
  const bool ownedTemp = C.consumeArcTemp(storeVal);
  if (storeVal == kNoValue || !semType) return storeVal;
  using K = ::bucle::sem::TypeKind;
  // BUCHAR/1-39: Resource joins the list, and it was missing here for the same
  // reason it was missing from the assignment path - the kind was added to
  // isArcOwning and to the release side, and every list of kinds that TAKES
  // ownership was left as it was. `var alias: file = f;` therefore stored the
  // pointer without retaining it, and the two names released one block at scope
  // exit: an over-release --heaptrc reports and a double close underneath it.
  //
  // BUCHAR/1-47: DynArray joins it too. Declarations route a dynarray through
  // impl_dynarray_value_from_init and never reach here, but the tuple-literal
  // element and record-constructor field arms do, and they stored a borrowed
  // dynarray unretained. `return r, 1` then released the local under the tuple
  // that held it - the caller read freed memory - and `(q, 3)` aliased `q`.
  if ((semType->kind != K::String && semType->kind != K::List
       && semType->kind != K::HashSet && semType->kind != K::HashMap
       && semType->kind != K::DynArray
       && semType->kind != K::SparseArray
       && semType->kind != K::SparseMatrix
       && semType->kind != K::Resource
       && semType->kind != K::BigInt)
      || ownedTemp || !arc_init_is_borrowed(C, valNode))
    return storeVal;
  // A resource is retained rather than cloned, for the assignment path's
  // reason: there is no meaningful copy of an open socket or an open file, so
  // two names mean one handle. A string takes the same branch because it is
  // immutable, which makes a retain an independent value in practice.
  // BUCHAR/5-38: a `bigint` is immutable too, so the same branch.
  if (semType->kind == K::String || semType->kind == K::Resource
      || semType->kind == K::BigInt)
    return C.B.arc_retain(storeVal);
  auto* p = C.B.typePtr(C.B.typeI8());
  // S-5: a borrowed set/list source deep-clones so the new binding owns its copy.
  // 1-11/R2b: both sparse kinds join the same test. They previously cloned
  // unconditionally at their two declaration sites, which moved no rvalue and so
  // abandoned the constructor's +1 result — the whole 4-block sparse leak.
  return dynarray_rt_call(C, buchar_arc_clone_fn(semType), p, {p}, {storeVal});
}

// BUCHAR/1-3E: prepare one expression value for a typed aggregate slot. ARC
// ownership and numeric-domain representation are independent responsibilities:
// the former moves/retains/clones as before, while the latter materialises an
// int/real-to-complex widening before a { f64, f64 } store. A bare f64 store to
// opaque-pointer-backed complex storage writes only the real half and leaves the
// imaginary half as stack garbage. Staging buffers use the widening-only helper;
// owning record, tuple, and static-array slots compose ARC copy-in with it.
static ValueId buchar_widen_value_for_typed_store(
    Context& C,
    const ::bucle::ast::BaseASTNode* valueNode,
    const ::bucle::sem::Type* destinationType,
    ValueId value) {
  const ::bucle::sem::Type* sourceType = nullptr;
  if (C.S && valueNode) {
    auto it = C.S->resolvedType.find(valueNode);
    if (it != C.S->resolvedType.end()) sourceType = it->second;
  }
  // BUCHAR/5-38: an integer element of a `bigint` collection. The staging
  // buffer hands the fresh handle to the container, whose element witness
  // retains it, and the statement drain releases this +1.
  value = ::bucle::lower::ops::impl_widen_to_bigint(
      C, destinationType, sourceType, value);
  // BUCHAR/1-96: a `char` element of a `string` collection, likewise.
  value = ::bucle::lower::ops::impl_widen_char_to_string(
      C, destinationType, sourceType, value);
  return ::bucle::lower::ops::impl_widen_to_complex(
      C, destinationType, sourceType, value);
}

static ValueId buchar_value_for_typed_store(
    Context& C,
    const ::bucle::ast::BaseASTNode* valueNode,
    const ::bucle::sem::Type* destinationType,
    ValueId value) {
  // BUCHAR/5-38: an integer into a `bigint` slot is widened before the copy-in,
  // which then moves the fresh value instead of retaining a machine word.
  if (C.S && valueNode) {
    auto it = C.S->resolvedType.find(valueNode);
    if (it != C.S->resolvedType.end()) {
      value = ::bucle::lower::ops::impl_widen_to_bigint(
          C, destinationType, it->second, value);
      // BUCHAR/1-96: and a `char` into a `string` slot.
      value = ::bucle::lower::ops::impl_widen_char_to_string(
          C, destinationType, it->second, value);
    }
  }
  value = copyin_arc_decl_value(C, valueNode, destinationType, value);
  // The bigint widening has run above; only the complex one remains.
  const ::bucle::sem::Type* sourceType = nullptr;
  if (C.S && valueNode) {
    auto it = C.S->resolvedType.find(valueNode);
    if (it != C.S->resolvedType.end()) sourceType = it->second;
  }
  return ::bucle::lower::ops::impl_widen_to_complex(
      C, destinationType, sourceType, value);
}

static ValueId buchar_variant_source_address(
    Context& C, const ::bucle::ast::BaseASTNode* sourceNode) {
  if (!sourceNode) return kNoValue;
  auto ait = C.addr.find(sourceNode);
  if (ait != C.addr.end()) return ait->second;
  const auto* symbol = resolved_symbol(C, sourceNode);
  if (symbol) return slot_for(C, symbol);
  const auto* type = resolved_type(C, sourceNode);
  auto vit = C.val.find(sourceNode);
  if (type && type->kind == ::bucle::sem::TypeKind::TaggedUnion
      && vit != C.val.end())
    return vit->second;
  return kNoValue;
}

static long long buchar_variant_tag(const ::bucle::sem::Type* type) {
  using K = ::bucle::sem::TypeKind;
  if (!type) return -1;
  if (::bucle::sem::helpers::isIntegerFamilyKind(type->kind)) return 0;
  if (type->kind == K::Real) return 1;
  if (type->kind == K::Complex) return 2;
  if (::bucle::sem::helpers::isStringLike(type)) return 3;
  return -1;
}

// Store one closed BUCHAR variant directly into its address-only destination.
// A scalar source is boxed into the fixed tag/payload ABI; a variant source is
// byte-copied and its active ARC payload is copied in through the same witness
// used by list/array elements. `overwrite` destroys the old active payload only
// after the RHS has been evaluated, and self-assignment is a no-op.
static bool buchar_store_variant(
    Context& C, ValueId destination, const ::bucle::sem::Type* variantType,
    const ::bucle::ast::BaseASTNode* sourceNode, bool overwrite) {
  using K = ::bucle::sem::TypeKind;
  if (!variantType || variantType->kind != K::TaggedUnion
      || destination == kNoValue)
    return false;

  Type* variantBir = sem_to_bir(C, variantType);
  if (!sourceNode) {
    C.B.memset(destination, C.B.const_i64(0), C.B.size_of_ty(variantBir));
    return true;
  }
  if (!C.val.count(sourceNode) && !C.addr.count(sourceNode)
      && C.lowerExprCallback)
    C.lowerExprCallback(sourceNode);
  const ::bucle::sem::Type* sourceType = resolved_type(C, sourceNode);
  if (!sourceType) return false;

  if (sourceType->kind == K::TaggedUnion) {
    ValueId source = buchar_variant_source_address(C, sourceNode);
    if (source == kNoValue) return false;
    if (source == destination) return true;
    if (overwrite) aggregate_arc_op(C, destination, variantType, 2);
    C.B.memcpy(destination, source, C.B.size_of_ty(variantBir));
    if (arc_init_is_borrowed(C, sourceNode))
      aggregate_arc_op(C, destination, variantType, 0);
    else
      C.consumeArcAggregateTemp(source);
    return true;
  }

  const long long tag = buchar_variant_tag(sourceType);
  auto vit = C.val.find(sourceNode);
  ValueId value = vit != C.val.end() ? vit->second : kNoValue;
  if (tag < 0 || value == kNoValue) return false;
  if (overwrite) aggregate_arc_op(C, destination, variantType, 2);

  ValueId tagAddress = C.B.gep_struct(variantBir, destination, 0);
  ValueId payloadAddress = C.B.gep_struct(variantBir, destination, 1);
  C.B.memset(payloadAddress, C.B.const_i64(0), C.B.const_i64(16));
  C.B.store_ty(C.B.typeI64(), tagAddress, C.B.const_i64(tag));
  if (tag == 0) {
    C.B.store_ty(C.B.typeI64(), payloadAddress, value);
  } else if (tag == 1) {
    C.B.store_ty(C.B.typeF64(), payloadAddress, value);
  } else if (tag == 2) {
    C.B.store_ty(sem_to_bir(C, sourceType), payloadAddress, value);
  } else {
    if (sourceType->kind == K::FixedString)
      value = fixed_string_to_arc(C, value);
    else
      value = copyin_arc_decl_value(C, sourceNode, sourceType, value);
    C.B.store_ty(C.B.typePtr(C.B.typeI8()), payloadAddress, value);
  }
  return true;
}

// Build an independently-owned variant in a transient argument buffer. Unlike
// buchar_store_variant's move-aware destination path, this always copies in the
// source: the collection runtime will copy in once more, and the statement temp
// drain releases this staging owner afterwards.
static bool buchar_store_variant_staging(
    Context& C, ValueId destination, const ::bucle::sem::Type* variantType,
    const ::bucle::ast::BaseASTNode* sourceNode) {
  using K = ::bucle::sem::TypeKind;
  if (!variantType || variantType->kind != K::TaggedUnion || !sourceNode)
    return false;
  if (!C.val.count(sourceNode) && !C.addr.count(sourceNode)
      && C.lowerExprCallback)
    C.lowerExprCallback(sourceNode);
  const auto* sourceType = resolved_type(C, sourceNode);
  if (!sourceType) return false;
  Type* variantBir = sem_to_bir(C, variantType);
  if (sourceType->kind == K::TaggedUnion) {
    ValueId source = buchar_variant_source_address(C, sourceNode);
    if (source == kNoValue) return false;
    C.B.memcpy(destination, source, C.B.size_of_ty(variantBir));
    aggregate_arc_op(C, destination, variantType, /*copy-in=*/0);
    return true;
  }
  const long long tag = buchar_variant_tag(sourceType);
  auto it = C.val.find(sourceNode);
  ValueId value = it != C.val.end() ? it->second : kNoValue;
  if (tag < 0 || value == kNoValue) return false;
  ValueId tagAddress = C.B.gep_struct(variantBir, destination, 0);
  ValueId payloadAddress = C.B.gep_struct(variantBir, destination, 1);
  C.B.memset(payloadAddress, C.B.const_i64(0), C.B.const_i64(16));
  C.B.store_ty(C.B.typeI64(), tagAddress, C.B.const_i64(tag));
  if (tag == 0) {
    C.B.store_ty(C.B.typeI64(), payloadAddress, value);
  } else if (tag == 1) {
    C.B.store_ty(C.B.typeF64(), payloadAddress, value);
  } else if (tag == 2) {
    C.B.store_ty(sem_to_bir(C, sourceType), payloadAddress, value);
  } else {
    value = sourceType->kind == K::FixedString
        ? fixed_string_to_arc(C, value)
        : C.B.arc_retain(value);
    C.B.store_ty(C.B.typePtr(C.B.typeI8()), payloadAddress, value);
  }
  return true;
}

// 1-11/R2a: lower an operand only if it is not already lowered.
//
// Both lowering engines dispatch an expression tree in POST ORDER
// (`collect_post_order` in the generated engine and in the dynamic interpreter),
// so when a constructor or member-call op runs, every operand subtree beneath it
// has already been lowered and recorded in `C.val` / `C.addr`. Calling
// `lowerExprCallback` on an operand again re-emits that whole subtree: the first
// result is dropped on the floor, and any side effect inside it runs a second
// time. That is a wrong answer, not only a leak — `list[int](g())` called `g`
// twice — and for an ARC operand the discarded allocation is unreachable from
// the moment it is made.
//
// The guard also keeps a caller that reaches an operand directly (without the
// engine's walk) correct, because such an operand has no recorded value yet.
static void lower_operand_once(Context& C,
                               const ::bucle::ast::BaseASTNode* argN) {
  if (!argN || !C.lowerExprCallback) return;
  if (C.val.count(argN) || C.addr.count(argN)) return;
  C.lowerExprCallback(argN);
}

// The same guard for an operand *sequence* (an index list, an argument list).
// The sequence node itself never carries a value, so testing it would always
// miss; each item is tested on its own instead.
static void lower_operand_items_once(Context& C,
                                     const ::bucle::ast::BaseASTNode* seqNode) {
  if (!seqNode) return;
  for (const auto* item : collect_sequence_items(seqNode))
    lower_operand_once(C, item);
}

// BUCHAR/6-13 (DG-6-13-A): append an element of a plain integer or real type by
// storing it into the slot `buchar_list_append_slot` returns. Such an element
// has no ARC part, so `buchar_list_append`'s copy-in does nothing for it, and
// its copy - a `memcpy` of a size read at run time, which may write anywhere -
// becomes a typed store. A loop that appends then keeps the headers of the
// `dynarray`s it subscripts in registers past the append. The slot is fresh, and
// every list kernel reads an element as bytes, so the store keeps the promise a
// typed `dynarray` element makes (DG-6-5-A). Emits nothing and answers false
// for any other element, which takes the copying append.
static bool append_list_plain_element(Context& C, ValueId lst,
                                      const ::bucle::sem::Type* elemSemTy,
                                      const ::bucle::ast::BaseASTNode* argN) {
  if (lst == kNoValue || !elemSemTy || !argN
      || is_inline_aggregate_elem(elemSemTy))
    return false;
  ::bucle::bir::Type* storageTy = sem_to_bir_inline(C, elemSemTy);
  if (!storageTy || (storageTy->kind != ::bucle::bir::TypeKind::I
                     && storageTy->kind != ::bucle::bir::TypeKind::F))
    return false;
  lower_operand_once(C, argN);
  auto vit = C.val.find(argN);
  if (vit == C.val.end() || vit->second == kNoValue) return false;
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  ValueId slot = dynarray_rt_call(C, "buchar_list_append_slot", ptrTy, {ptrTy},
                                  {lst});
  C.B.mark_typed_address(slot, storageTy);
  C.B.store_ty(storageTy, slot,
               buchar_widen_value_for_typed_store(C, argN, elemSemTy,
                                                  vit->second));
  return true;
}

// BUCHAR/6-5: a source read of a variable's handle, which states the handle's
// facts. A `dynarray` variable's own slot is only ever accessed as a pointer,
// or as bytes, so it is typed too: an element store then cannot clobber the
// handle of a global, which is never promoted to a register, and a loop need
// not re-read it. `typedSlot` is false for a `ref` referent, whose storage may
// be a field this function does not own.
static ValueId read_dynarray_handle(Context& C, ValueId slot,
                                    const ::bucle::sem::Type* ty,
                                    bool typedSlot) {
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  const ::bucle::bir::PointerFacts facts = dynarray_handle_facts(ty);
  if (!facts.any()) return C.B.load_ty(ptrTy, slot);
  if (typedSlot) C.B.mark_typed_address(slot, ptrTy);
  const ValueId handle = C.B.load_ty(ptrTy, slot);
  C.B.BB->insts.back().ptrFacts = facts;
  return handle;
}

// Load the ARC-managed dynarray pointer (i8*) referenced by an object node.
// A named binding loads its slot (the slot holds the pointer value); a nested
// expression uses the value it already lowered to. A module global has no slot
// in a function frame until one is materialised there, which is what the
// identifier path would do, so it is done here and the read states its facts.
static ValueId load_dynarray_ptr(Context& C, const ::bucle::ast::BaseASTNode* objNode) {
  if (!C.S || !objNode) return kNoValue;
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  const ::bucle::sem::Symbol* sym = nullptr;
  auto sit = C.S->resolvedSymbol.find(objNode);
  if (sit != C.S->resolvedSymbol.end()) sym = sit->second;
  if (sym && !C.slots.count(sym) && sym->declaredType
      && sym->declaredType->kind == ::bucle::sem::TypeKind::DynArray)
    (void)::bucle::lower::ops::impl_materialize_global_slot(C, sym);
  if (sym && C.slots.count(sym)) {
    ValueId slot = C.slots.at(sym);
    if (sym->declaredType
        && sym->declaredType->kind == ::bucle::sem::TypeKind::Reference) {
      // A ref-to-collection parameter slot holds the caller's handle address;
      // load that address, then load the ARC payload pointer stored there.
      const ValueId handleAddress = C.B.load_ty(ptrTy, slot);
      const auto& referent = sym->declaredType->params;
      return read_dynarray_handle(C, handleAddress,
                                  referent.empty() ? nullptr : referent[0],
                                  /*typedSlot=*/false);
    }
    return read_dynarray_handle(C, slot, sym->declaredType, /*typedSlot=*/true);
  }
  auto vit = C.val.find(objNode);
  if ((vit == C.val.end() || vit->second == kNoValue) && C.lowerExprCallback) {
    C.lowerExprCallback(objNode);
    vit = C.val.find(objNode);
  }
  return (vit != C.val.end()) ? vit->second : kNoValue;
}

// BUCHAR/1-34: the address of the inline aggregate a symbol's slot stands for.
// For an ordinary record/tuple/variant binding the slot IS that storage; for a
// `ref[T]` binding (a `ref r: T` parameter or a `var h: ref[T]` local) the slot
// holds the CALLER's address instead, so reaching the aggregate costs one load —
// the §1-1.6 prologue convention, and the same unwrap load_dynarray_ptr performs
// one function above for the ARC-pointer representation.
//
// Every site that consumes a slot as an aggregate base pointer needs this. Two
// did not have it and read the slot itself as the struct, so field 0 aliased the
// held pointer: a read answered with the address and a write overwrote it. The
// alternative was to read C.addr first, which impl_buchar_lower_identifier
// already publishes unwrapped — but that costs an unconditional lower of the
// object at every ordinary `r.field` in the language, so the unwrap is stated
// here instead and the non-reference path emits exactly what it did before.
//
// BUCHAR/5-34 (S3, DG-5-34-A): there is no longer an exempt referent kind.
//
// A static-array `ref` USED to be one. 5-12B bound its slot straight to the
// caller's element-zero pointer, so the slot already WAS the base address and a
// load here would have read element zero as a pointer. That exemption was stated
// in this comment and honoured by whichever consumer had read it - which is not
// a mechanism, and S1 was the site that had not: a `ref[array]` LOCAL wrote the
// slot the other way round and every reader disagreed with it.
//
// The prologue now stores the pointer into a slot like every other referent
// kind, so this function answers the same question the same way for all of them
// and a new kind needs no arm. One load, no exceptions to remember.
static ValueId buchar_record_slot_address(Context& C,
                                          const ::bucle::sem::Symbol* sym,
                                          ValueId slot) {
  if (!sym || slot == kNoValue) return slot;
  const ::bucle::sem::Type* declTy = sym->declaredType;
  if (!declTy || declTy->kind != ::bucle::sem::TypeKind::Reference
      || declTy->params.empty() || !declTy->params[0])
    return slot;
  return C.B.load_ty(sem_to_bir(C, declTy), slot);
}

// BUCHAR/5-8a, shared by BUCHAR/5-29: read one coordinate of a finalised CSR
// matrix. `A[i, j]` is a binary search within row i, answering the implicit zero
// when the coordinate is not stored. There is deliberately no address-producing
// form: an unstored coordinate has no address, and handing one out is exactly how
// a read would silently become a structural insert (DG-5-AB), so this publishes
// C.val and never C.addr. The runtime writes the answer into a caller temp, which
// keeps it generic over element width.
//
// One definition serves both spellings of the access. `matPtr` is the matrix
// handle — a variable's slot for `a[i, j]`, the field's loaded ARC pointer for
// `r.m[i, j]` — and `idxSeq` is the node's own index sequence, INDICES on a
// SubscriptASTNode and BRACKET_ARGS on a MemberExprASTNode. Before 5-29 this
// body existed only inside the subscript path, which is why the field path had
// no read to reach and fell through to the plain field load.
static bool buchar_lower_sparse_matrix_read(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const ::bucle::sem::Type* matTy,
    ValueId matPtr,
    const ::bucle::ast::BaseASTNode* idxSeq) {
  if (!matTy || matTy->params.empty() || matPtr == kNoValue || !idxSeq)
    return false;
  const ::bucle::sem::Type* elemSemTy = matTy->params[0];
  ::bucle::bir::Type* elemBir = sem_to_bir_inline(C, elemSemTy);
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  auto* i64Ty = C.B.typeI64();
  lower_operand_items_once(C, idxSeq);
  auto idxItems = collect_sequence_items(idxSeq);
  if (idxItems.size() != 2) return false;
  ValueId iv[2];
  for (int k = 0; k < 2; ++k) {
    auto iit = C.val.find(idxItems[static_cast<std::size_t>(k)]);
    if (iit == C.val.end() || iit->second == kNoValue) return false;
    iv[k] = iit->second;
  }
  ValueId out = C.B.alloca_ty_hoisted(elemBir, &C.currentFn->blocks.front(),
                                      C.allocaInsertIdx);
  dynarray_rt_call(C, "buchar_sparsematrix_get", C.B.typeVoid(),
                   {ptrTy, i64Ty, i64Ty, ptrTy}, {matPtr, iv[0], iv[1], out});
  C.val[&node] = load_element_value(C, elemSemTy, out);
  return true;
}

static bool node_type_is(const ::bucle::ast::BaseASTNode& n, const std::string& typeName) {
  std::string tn;
  ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(n.nodeTypeId(), tn);
  // Type names are namespace-qualified (e.g. "buchar::ModuleDeclarationASTNode"),
  // so match by suffix rather than equality (mirrors is_expr_node's convention).
  return tn.size() >= typeName.size() &&
         tn.compare(tn.size() - typeName.size(), typeName.size(), typeName) == 0;
}

// Declaration-shaped top-level node types legal inside a module file, minus the
// forms lower_module_program handles with a dedicated branch of its own
// (`module`, let/var/grouped/symbolic value declarations, and the
// `initialization:`/`finalization:` blocks).
//
// This mirrors is_module_level_declaration in
// languages/buchar/sem/src/module_resolution_pass.cpp, which is the authority:
// semantics rejects anything outside that set before lowering ever runs. The
// two must be widened in lockstep — a declaration form added there but not here
// lowers to the "cannot be lowered" error below rather than being emitted.
static bool is_module_level_declaration(const ::bucle::ast::BaseASTNode& n) {
  return node_type_is(n, "UsesDeclarationASTNode")  ||
         node_type_is(n, "BasedimDeclASTNode")      ||
         node_type_is(n, "DimDeclASTNode")          ||
         node_type_is(n, "PrefixDeclASTNode")       ||
         node_type_is(n, "UnitDeclASTNode")         ||
         node_type_is(n, "RulesDeclASTNode")        ||
         node_type_is(n, "UsingDeclASTNode")        ||
         node_type_is(n, "DefFunctionDeclASTNode")  ||
         node_type_is(n, "TypeDeclASTNode");
}

// Check whether a node is an expression (routes to lowerExprCallback).
static bool is_expr_node(const ::bucle::ast::BaseASTNode& n) {
  std::string typeName;
  ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(n.nodeTypeId(), typeName);
  return typeName.find("CallASTNode")            != std::string::npos ||
         typeName.find("BinaryOpASTNode")        != std::string::npos ||
         typeName.find("UnaryOpASTNode")         != std::string::npos ||
         typeName.find("NumberLiteralASTNode")   != std::string::npos ||
         typeName.find("BoolLiteralASTNode")     != std::string::npos ||
         typeName.find("StringLiteralASTNode")   != std::string::npos ||
         // MemberExprASTNode covers dynarray/list method-call statements such as
         // `a.append(x);`; SubscriptASTNode a bare `a[i];` expression statement.
         typeName.find("MemberExprASTNode")      != std::string::npos ||
         typeName.find("SubscriptASTNode")       != std::string::npos ||
         typeName.find("IdentifierASTNode")      != std::string::npos;
}

// Lower a single item: expressions via lowerExprCallback, stmts/decls via lowerStmtCallback.
static void lower_item(Context& C, const ::bucle::ast::BaseASTNode* item) {
  if (!item) return;
  // 1-11/R1: an EXPRESSION statement (`print(norm(a * v));`, `a.append(x);`)
  // reaches the expression callback directly and never passes through the
  // engine's lowerStatement, so it would otherwise accumulate into the enclosing
  // program-level frame — which ends at a `ret`, where the release is dropped and
  // the temporary leaks. This frame gives those items statement granularity.
  //
  // For a statement item the inner lowerStatement opens its own frame, so this
  // one stays empty and emits nothing.
  C.pushArcTempFrame();
  if (is_expr_node(*item)) {
    if (C.lowerExprCallback) C.lowerExprCallback(item);
  } else {
    if (C.lowerStmtCallback) C.lowerStmtCallback(item);
  }
  ::bucle::lower::ops::emit_arc_temp_frame_release(C);
}

// Predeclare BIR stubs for symbols imported from this file's `import`ed
// modules, so call/use sites can resolve them via C.symToFn / C.symToGlobal
// (mirrors core's unit-symbol bridging in impl_lower_program, used by
// PASCALLI; rule P1). Shared by both the `module`-file path
// (lower_module_program) and the regular program "main" path
// (impl_buchar_lower_program) — an importing program needs the same stubs as
// an importing module.
//
// Variable/Let symbols (5-1b: cross-module global access, Decision 1 = B)
// bridge to external Global declarations — ExternalLinkage references
// resolved at link time against the owning module's definition. ensure_slot
// (core lower_ops.cpp) consults C.symToGlobal to turn such a symbol's use
// into an Op::GlobalAddr, so load/store/assign work unchanged through the
// existing slot abstraction.
static void predeclare_external_function_stubs(Context& C) {
  if (!C.S) return;
  if (C.S->unitScopes.size() != C.S->unitInitNames.size()) {
    set_lower_error(C, nullptr,
        "internal: resolved BUCHAR module scopes and names are not parallel");
    return;
  }
  for (std::size_t unitIndex = 0; unitIndex < C.S->unitScopes.size();
       ++unitIndex) {
    const auto* us = C.S->unitScopes[unitIndex];
    const std::string& moduleName = C.S->unitInitNames[unitIndex];
    for (const auto& kv : us->names) {
      const ::bucle::sem::Symbol* sym = kv.second;
      if (!sym || !sym->isExternal) continue;
      const std::string linkName = module_export_link_name(moduleName, sym->name);

      if (sym->kind == ::bucle::sem::SymbolKind::Function) {
        if (C.symToFn.count(sym)) continue;
        ::bucle::bir::Function* fn = find_function(C.M, linkName);
        if (!fn) {
          // G1b: build the stub's signature to MATCH the owning unit's definition
          // ABI (impl_buchar_lower_def_fn), from the materialised Function type
          // (params[0] = return, params[1..] = parameters). A FixedString or
          // StaticArray return uses sret (void return + a leading
          // destination-pointer parameter); every other return — including a
          // by-value aggregate (record / tuple) — is returned by value; a
          // FixedString parameter is passed by pointer. The previous hardcoded
          // `i64 ()` signature silently truncated an aggregate return to its
          // first 8 bytes (record/tuple → first field only) and dropped the
          // parameter list. BUCHAR/5-28 extends that ABI agreement: an inline
          // record/tuple parameter is passed by address, exactly as it is for a
          // same-file definition and call.
          const ::bucle::sem::Type* fty = sym->declaredType;
          ::bucle::bir::Type* fnRetBir = C.B.typeI64();  // fallback (no signature)
          std::vector<::bucle::bir::Type*> paramBir;
          if (fty && fty->kind == ::bucle::sem::TypeKind::Function &&
              !fty->params.empty()) {
            const ::bucle::sem::Type* retSem = fty->params.front();
            const bool fixedRet =
                retSem && retSem->kind == ::bucle::sem::TypeKind::FixedString;
            const bool arrayRet =
                retSem && retSem->kind == ::bucle::sem::TypeKind::StaticArray;
            const bool variantRet =
                retSem && retSem->kind == ::bucle::sem::TypeKind::TaggedUnion;
            fnRetBir = (fixedRet || arrayRet || variantRet)
                           ? C.B.typeVoid()
                           : sem_to_bir(C, retSem);
            // sem_to_bir already decays a static array to its element-zero
            // pointer, so that *is* the destination pointer; a fixed string's
            // is the struct and needs one more level of indirection.
            if (fixedRet || variantRet)
              paramBir.push_back(C.B.typePtr(sem_to_bir(C, retSem)));
            else if (arrayRet)
              paramBir.push_back(sem_to_bir(C, retSem));
            for (std::size_t i = 1; i < fty->params.size(); ++i) {
              const ::bucle::sem::Type* pt = fty->params[i];
              ::bucle::bir::Type* pb = sem_to_bir(C, pt);
              if (pt && (pt->kind == ::bucle::sem::TypeKind::FixedString
                         || pt->kind == ::bucle::sem::TypeKind::Record
                         || pt->kind == ::bucle::sem::TypeKind::Tuple
                         || pt->kind == ::bucle::sem::TypeKind::TaggedUnion))
                pb = C.B.typePtr(pb);
              paramBir.push_back(pb);
            }
          }
          auto* ft = C.B.typeFnV(fnRetBir, paramBir);
          fn = &C.B.createFunction(linkName, ft);
        }
        C.symToFn[sym] = fn;

      } else if (sym->kind == ::bucle::sem::SymbolKind::Variable) {
        if (C.symToGlobal.count(sym)) continue;
        ::bucle::bir::Global* g = find_global(C.M, linkName);
        if (!g)
          g = &C.B.createExternalGlobal(
              linkName, sem_to_bir(C, sym->declaredType));
        C.symToGlobal[sym] = g;
      }
    }
  }
}

// Call each imported module's `<name>_init`/`<name>_final` function, predeclaring
// a stub if needed — only for modules that actually declared the corresponding
// section (tracked by unitInitSet/unitFinalSet during resolution). Mirrors
// core's impl_lower_program unit init/final invocation (rule P1).
static void call_unit_lifecycle_fns(Context& C,
                                    const std::vector<std::string>& names,
                                    const std::unordered_set<std::string>& gate,
                                    const char* phase) {
  if (!C.S) return;
  for (const auto& uName : names) {
    if (!gate.count(uName)) continue;
    const std::string fnName = module_lifecycle_link_name(uName, phase);
    ::bucle::bir::Function* fn = find_function(C.M, fnName);
    if (!fn) fn = &C.B.createFunction(fnName, C.B.typeFn(C.B.typeVoid(), {}));
    C.B.call_v(*fn, {}, C.B.typeVoid());
  }
}

// A module-level `let`/`var` whose initializer cannot be folded into a
// data-section constant (Decision 2 = A, decision gate confirmed 2026-06-07).
// The global starts zero/null-initialized; `valueNode` is lowered once into
// `<module>_init`, before the user's own initialization body — DECLS order
// guarantees every value declaration precedes any init/final block (enforced
// by validate_module_structure's stage check), so plain declaration order is
// also construction order. ARC-owning heap-pointer globals (string / list / set)
// are *always* deferred this way and additionally released once in
// `<module>_final` (`isArcPtr` gates the epilogue arc_release).
//
// BUCHAR/5-24: the declaration is described by its resolved type and its storage
// class, not by a per-kind discriminator slot. Four parallel `const sem::Type*`
// members (fixed / value-composite / dynarray / sparse), each non-null only for
// its own class, used to select the construction arm; every one of them was
// derivable from (semTy, storageClass), and keeping them in step by hand is what
// let an initializer-less class-1 global fall through every arm and stay null.
struct DeferredGlobalInit {
  ::bucle::bir::Global* global = nullptr;
  ::bucle::bir::Type* birType = nullptr;
  // The declaration's initializer expression, or nullptr when it has none — the
  // case this struct exists to construct rather than skip.
  const ::bucle::ast::BaseASTNode* valueNode = nullptr;
  // The declaration's type spec. Its DIMS expressions are the only place a
  // runtime extent can be read from, and they must be lowered in `<module>_init`
  // where the values they name are visible (5-20). nullptr — a grouped or
  // type-inferred declaration — falls back to the interned compile-time extents.
  const ::bucle::ast::BaseASTNode* typeNode = nullptr;
  const ::bucle::sem::Type* semTy = nullptr;
  // storage_class(semTy): 0 = scalar, 1 = ARC-pointer collection, 2 = fixed
  // string, 3 = value composite. Class 1 is exactly the ARC-owning set released
  // once in `<module>_final`.
  int storageClass = 0;
  double sourceUnitScale = 1.0;

  bool isArcPtr() const { return storageClass == 1; }
};

// Static storage for top-level `let`/`var`/grouped value declarations, shared by
// the two files that have a top level: a `module` file (lower_module_program) and
// a program (impl_buchar_lower_program).
//
// The two differ only in policy, not in mechanism:
//
//   | | module file | program |
//   |---|---|---|
//   | linkage | exported unless `_`-prefixed | file-private (never exported) |
//   | init site | deferred into `<module>_init` | inline in `main`, in place |
//   | release site | `<module>_final` | end of `main` |
//   | unstorable type | hard positioned error | declines; caller keeps a local |
//
// BUCHAR/1-7: a program's top level is *program-lifetime* storage, exactly like a
// module's, so a `def` reads it through the same C.symToGlobal path that already
// served module globals. Promotion moves only storage — the initializer is still
// lowered where it was written, so program order and any dependence on an earlier
// statement are preserved. A program's globals cross no module boundary, which is
// why this needs neither the generic `quantity` of BUCHAR-2-2 nor `derive` from
// BUCHAR-3-3: nothing here is exported.
struct GlobalValueLowerer {
  Context& C;
  std::string ownerLabel;     // module name; empty for a program
  bool isModule = true;
  std::vector<DeferredGlobalInit> deferred;
  bool anyGlobalCreated = false;

  GlobalValueLowerer(Context& c, std::string label, bool module)
      : C(c), ownerLabel(std::move(label)), isModule(module) {}

  // A program declares its globals *inside* `main`, so every top-level use is in
  // the frame being lowered right now and its slot can be primed here — the same
  // Op::GlobalAddr caching ensure_slot performs on first read. Priming matters
  // because not every use goes through ensure_slot: the assignment paths look the
  // slot up directly, and an unprimed global silently lowered to nothing.
  // A module lowers each `def` as its own frame later, so it must leave slots
  // alone and let ensure_slot materialise the address per frame.
  bool primeSlots() const { return !isModule; }

  // Classify a top-level value declaration's resolved type for static storage:
  // 0 = scalar (data-section foldable candidate),
  // 1 = ARC-pointer collection (string / list / set / dynarray — a single owning
  //     heap pointer: runtime construction then one arc_release),
  // 2 = fixed-string inline storage (never ARC-managed),
  // 3 = value-composite inline storage (static array / tuple / record),
  // -1 = no static storage. A borrowed descriptor (`view`, `ref`) belongs to the
  //     frame it borrows into and must stay a local; a Function value is a
  //     first-class reference this phase does not store statically.
  static int storage_class(const ::bucle::sem::Type* semType) {
    if (!semType) return -1;
    switch (semType->kind) {
      case ::bucle::sem::TypeKind::Integer:
      case ::bucle::sem::TypeKind::Real:
      case ::bucle::sem::TypeKind::Boolean:
      case ::bucle::sem::TypeKind::Char:
      case ::bucle::sem::TypeKind::Byte:
      case ::bucle::sem::TypeKind::Shortint:
      case ::bucle::sem::TypeKind::Word:
      case ::bucle::sem::TypeKind::Longword:
      case ::bucle::sem::TypeKind::Enum:
      // BUCHAR/1-3B: complex is class 0 — a scalar. Its { f64, f64 }
      // representation is a pair, but that does not make it a value composite:
      // it owns no ARC, has no sub-buffers, and is always produced as an SSA
      // value by `complex(re, im)` rather than as an addressable temporary. It
      // therefore takes the same path `float` does — the global starts zeroed
      // and the declaration stores the value whole. `fold_const_init` declines
      // a struct BIR type, so no static initializer is folded, which is what
      // makes `0. + 0.i` the zero state without a special case.
      case ::bucle::sem::TypeKind::Complex:
        return 0;
      case ::bucle::sem::TypeKind::String:
      case ::bucle::sem::TypeKind::List:
      case ::bucle::sem::TypeKind::HashSet:
      case ::bucle::sem::TypeKind::HashMap:
      case ::bucle::sem::TypeKind::DynArray:
      // 5-8a: the sparse kinds are class-1 too — an ARC-managed opaque i8*
      // constructed in `<mod>_init` and released in `<mod>_final`. This is the
      // *second* storability allowlist (the sem-side one is is_global_storable in
      // module_resolution_pass.cpp); both must name a kind or a module global is
      // rejected by whichever was missed.
      case ::bucle::sem::TypeKind::SparseArray:
      case ::bucle::sem::TypeKind::SparseMatrix:
      // BUCHAR/5-35: a resource handle is class 1 - one ARC-owning pointer,
      // constructed by whatever opened it and released once in
      // `<module>_final`. It is the one class-1 kind with no default
      // construction and none wanted: see emit_init's class-1 arm.
      case ::bucle::sem::TypeKind::Resource:
      // BUCHAR/5-38: one ARC-owning pointer, null until it is first stored.
      case ::bucle::sem::TypeKind::BigInt:
        return 1;
      case ::bucle::sem::TypeKind::FixedString:
        return 2;
      case ::bucle::sem::TypeKind::StaticArray:
      case ::bucle::sem::TypeKind::Tuple:
      case ::bucle::sem::TypeKind::Record:
      case ::bucle::sem::TypeKind::TaggedUnion:
        return 3;
      case ::bucle::sem::TypeKind::Subrange:
        return storage_class(semType->subrangeBase);
      default:
        return -1;
    }
  }

  // Decision 2 = A: try to read a literal/constant-foldable scalar value out
  // of sem's constValue side table (populated for number/bool literals — see
  // buchar_sem.json's number_literal/bool_literal typing rules; string
  // literals are deliberately absent, which keeps strings out of this path).
  //
  // BUCHAR/6-2: the storage type is tested by kind and width, never by pointer.
  // BIR does not intern its types - every `C.B.typeI64()` appends a fresh one -
  // so the pointer comparisons this used to make could not hold, and no global,
  // module or program, was ever folded. A narrow integer declines: its storage
  // is narrower than the I64 initializer kind.
  bool fold_const_init(const ::bucle::ast::BaseASTNode* valueNode,
                       ::bucle::bir::Type* scalarBirType,
                       ::bucle::bir::GlobalInit& out) {
    if (!valueNode || !C.S || !scalarBirType) return false;
    auto it = C.S->constValue.find(valueNode);
    if (it == C.S->constValue.end()) return false;
    const auto& cv = it->second;
    using CK = ::bucle::sem::ConstValue::Kind;
    using GK = ::bucle::bir::GlobalInitKind;
    using TK = ::bucle::bir::TypeKind;
    const auto is = [&](TK kind, unsigned bits) {
      return scalarBirType->kind == kind && scalarBirType->bits == bits;
    };
    if (cv.kind == CK::Int && is(TK::I, 64)) {
      out.kind = GK::I64; out.i64Value = cv.intValue; return true;
    }
    if (cv.kind == CK::Real && is(TK::F, 64)) {
      out.kind = GK::F64; out.f64Value = cv.realValue; return true;
    }
    if (cv.kind == CK::Bool && is(TK::I, 1)) {
      out.kind = GK::Bool; out.boolValue = cv.boolValue; return true;
    }
    return false;
  }

  // Create the BIR global for one `name [: type] = value` binding and register it
  // for cross-function resolution (C.symToGlobal — consulted by ensure_slot in
  // core lower_ops.cpp). Returns false when the type has no static storage: a
  // module reports that as a hard error, a program falls back to a frame local.
  bool lower_value(const ::bucle::ast::BaseASTNode* nameNode,
                   const ::bucle::ast::BaseASTNode* declNode,
                   const ::bucle::sem::Type* fallbackType,
                   const ::bucle::ast::BaseASTNode* valueNode,
                   const ::bucle::ast::BaseASTNode* typeNode) {
    if (!nameNode || !C.S) return false;
    auto symIt = C.S->resolvedSymbol.find(nameNode);
    if (symIt == C.S->resolvedSymbol.end() || !symIt->second) return false;
    const auto* sym = symIt->second;
    const ::bucle::sem::Type* semType =
        sym->declaredType ? sym->declaredType : fallbackType;

    const int cls = storage_class(semType);
    if (cls < 0) {
      if (isModule)
        set_lower_error(C, declNode,
            "module '" + ownerLabel + "': global '" + sym->name +
            "' has a type that is not supported for cross-module storage "
            "(a module global holds a scalar, string, fixed-string, list, set, "
            "assoc, dynarray, sparse array or matrix, resource, static array, "
            "tuple, record, or variant)");
      return false;
    }

    const bool isArcPtr        = (cls == 1);
    const bool isFixed         = (cls == 2);
    const bool isValueComposite = (cls == 3);
    // A value-composite global needs its *inline* aggregate BIR type: sem_to_bir
    // decays a top-level static array to a bare pointer, which would under-size
    // the global storage and let store_static_array_literal overflow into the
    // next global. sem_to_bir_inline preserves the full [N x elem] / struct type.
    // BUCHAR/1-13: a scalar global reserves its storage width, so a narrow
    // global is declared at the width its loads and stores use rather than
    // being over-reserved as an i64 that nothing ever accesses whole.
    ::bucle::bir::Type* birType =
        isValueComposite ? sem_to_bir_inline(C, semType)
                         : sem_to_bir_storage(C, semType);

    // PU-B: look up source unit scale factor for this declaration node.
    double srcScale = 1.0;
    if (C.S) {
      auto scaleIt = C.S->sourceUnitScales.find(declNode);
      if (scaleIt != C.S->sourceUnitScales.end())
        srcScale = scaleIt->second;
    }

    ::bucle::bir::GlobalInit init;
    // A program's declaration is lowered in place by impl_buchar_lower_value_decl,
    // which owns every per-type and per-initializer-form rule (ARC retain on a
    // borrowed read, whole-static-array copy, record field defaults, …), so its
    // global starts zero/null and the declaration writes it, exactly as an alloca
    // would be. The one exception is an immutable scalar whose value sem folded:
    // BUCHAR/6-2 makes it a constant global with that value, as a module's is, and
    // the declaration paths store nothing into it (folded_constant_global). A
    // `let BASE: int = 1000000000;` stored by `main` was a writable global every
    // use had to reload, so `t % BASE` stayed a hardware divide.
    bool folded = (isModule || !sym->isMutable)
               && !isArcPtr && !isFixed && !isValueComposite
               && fold_const_init(valueNode, birType, init);
    if (folded && srcScale != 1.0) {
      using GK = ::bucle::bir::GlobalInitKind;
      if (init.kind == GK::F64) init.f64Value *= srcScale;
      else folded = false; // non-f64 constant with scale: fall to deferred path
    }

    // DG-FS6-C: a fixed-string global whose initializer is a string literal is
    // folded into an inline static initializer (length + payload + terminator) —
    // no runtime construction code. Non-literal initializers fall through to the
    // deferred checked-init thunk below. Fixed strings are never ARC-managed.
    if (isModule && isFixed && valueNode) {
      std::string tn;
      ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(valueNode->nodeTypeId(), tn);
      if (tn.find("StringLiteralASTNode") != std::string::npos) {
        std::string text;
        valueNode->getFieldStr("text", text);
        init.kind = ::bucle::bir::GlobalInitKind::FixedString;
        init.strValue = text;
        folded = true;
      }
    }

    // A program's global is never exported: `main` is the only entry point and no
    // importer can name it, so it stays file-private (P5 gives it InternalLinkage
    // only for a unit; a program module is not a unit, and an unexported global in
    // a program BIR module is unreachable from outside by construction).
    const bool exported = isModule && is_exported_name(sym->name);
    // BUCHAR/1-42: the export branch is already a link identity; the other one
    // was the source spelling itself, which is what collided with the runtime.
    // A `_`-prefixed name in a unit takes this branch too, so it is covered by
    // the same change rather than by a second rule.
    const std::string linkName =
        exported ? module_export_link_name(ownerLabel, sym->name)
                 : ::bucle::lower::ops::impl_source_link_name(sym->name);
    ::bucle::bir::Global& global =
        C.B.createGlobal(linkName, birType, !sym->isMutable && folded, init);
    C.symToGlobal[sym] = &global;
    anyGlobalCreated = true;
    if (exported) C.M.exportedGlobals.insert(linkName);
    // BUCLE/LOWER-2: core's own step, called rather than restated. The hoisted
    // form is the one this site needs — see `primeSlots` — and the guard it used
    // to carry is the entry point's precondition now.
    if (primeSlots())
      ::bucle::lower::ops::impl_materialize_global_slot(
          C, sym, /*hoistToEntry=*/true);

    if (!folded)
      deferred.push_back({&global, birType, valueNode, typeNode, semType, cls,
                          srcScale});
    return true;
  }

  // BUCHAR/5-24: the owning pointer to store into a class-1 global — the stated
  // initializer where the declaration has one, a default-constructed empty
  // collection otherwise. Every arm is the allocator the *local* declaration path
  // uses for the same kind, so a global and a local of one type are constructed
  // by one piece of code rather than by two that have to be kept in step.
  //
  // Value semantics (DG-5-N): an initializer that names another binding is a
  // BORROWED source and is copied in, never aliased. Two ARC-owning globals
  // sharing one buffer would be released twice in `<module>_final`.
  ValueId class1_init_value(const DeferredGlobalInit& d) {
    using K = ::bucle::sem::TypeKind;
    const K kind = d.semTy ? d.semTy->kind : K::Error;
    // A dynarray takes both forms through one constructor: an array literal does
    // not self-construct as a dynarray, so `= [ … ]` is populated by the same
    // helper that default-allocates (5-11c G3).
    if (kind == K::DynArray)
      return construct_dynarray_value(C, d.semTy, d.valueNode, d.birType,
                                      d.typeNode);
    if (d.valueNode && C.lowerExprCallback) {
      C.lowerExprCallback(d.valueNode);
      auto it = C.val.find(d.valueNode);
      ValueId v = (it != C.val.end()) ? it->second : kNoValue;
      if (v != kNoValue) {
        // string retains, list/set/sparse deep-clone, and only when borrowed;
        // an owned rvalue moves (1-11/R2b).
        return copyin_arc_decl_value(C, d.valueNode, d.semTy, v);
      }
    }
    return emit_class1_default_value(C, d.semTy, d.typeNode, d.birType);
  }

  // Emit one deferred initializer at the current insertion point — global_addr
  // (constant address; valid for the function's whole lifetime, mirrors how
  // ensure_slot caches it) followed by the lowered initializer expression.
  void emit_init(const DeferredGlobalInit& d) {
    ValueId ptr = C.B.global_addr(d.global->name, C.B.typePtr(d.birType));
    // 5-24: class 1 first, and deliberately ahead of the no-initializer bail
    // below. An ARC-pointer collection is constructed by its *declaration* —
    // `var g: list[int];` is the ordinary way to make one — so it must construct
    // whether or not an initializer follows. Every other class may legitimately
    // emit nothing and leave the global zero-initialized; a class-1 global left
    // null hands its first reader a null dereference, in the module and in every
    // importer.
    //
    // BUCHAR/5-35: TypeKind::Resource is the exception, and it is an exception
    // to the REASON rather than to the rule. There is no default-constructed
    // open file, socket or stream — a handle exists because something opened
    // it — so `emit_class1_default_value` has no resource arm, returns
    // kNoValue, and the global stays null. Null is then not a dereference
    // waiting to happen but the readable state "never opened": every runtime
    // door answers it with io_invalid / net_invalid rather than touching it.
    // Adding a resource arm here would be the defect, not the fix: it would
    // open something nobody asked to open.
    if (d.isArcPtr()) {
      ValueId v = class1_init_value(d);
      if (v != kNoValue) C.B.store_ty(d.birType, ptr, v);
      return;
    }
    if (!d.valueNode || !C.lowerExprCallback) return;
    // DG-FS6-C: a non-literal fixed-string global initializer is a checked
    // init (ARC/fixed -> fixed, capacity-validated) into the global storage.
    if (d.storageClass == 2) {
      ::bucle::lower::ops::impl_initialize_fixed_string(
          C, ptr, d.semTy, d.valueNode);
      return;
    }
    // 5-11b Stage 1b-2: a value-composite (POD static array / tuple / record)
    // global is constructed directly into its inline storage — mirroring the
    // local value-decl path: a static-array literal stores element-by-element;
    // otherwise lower the initializer first, then bulk-copy from its address
    // (record construct / aggregate rvalue) via impl_copy_aggregate, or store
    // the SSA struct value directly (a tuple literal, which it declines).
    if (d.storageClass == 3) {
      if (d.semTy->kind == ::bucle::sem::TypeKind::TaggedUnion) {
        (void)buchar_store_variant(C, ptr, d.semTy, d.valueNode,
                                   /*overwrite=*/false);
        return;
      }
      if (d.semTy->kind == ::bucle::sem::TypeKind::StaticArray) {
        store_static_array_literal(C, ptr, d.semTy, d.valueNode);
        return;
      }
      if (d.valueNode && C.lowerExprCallback) C.lowerExprCallback(d.valueNode);
      // 5-26: move an owned aggregate rvalue (a constructor temp), copy in a
      // borrowed one — the same classification the record-field-argument path
      // already applies.
      if (!buchar_copy_aggregate(
              C, d.semTy, ptr, d.valueNode,
              arc_init_is_borrowed(C, d.valueNode))) {
        auto vit = C.val.find(d.valueNode);
        if (vit != C.val.end() && vit->second != kNoValue)
          C.B.store_ty(d.birType, ptr, vit->second);
      }
      return;
    }
    C.lowerExprCallback(d.valueNode);
    auto it = C.val.find(d.valueNode);
    if (it != C.val.end() && it->second != kNoValue) {
      ValueId val = it->second;
      if (d.sourceUnitScale != 1.0) {
        ValueId factorV = C.B.const_f64(d.sourceUnitScale);
        val = C.B.mul_f64(val, factorV);
      }
      C.B.store_ty(d.birType, ptr, val);
    }
  }

  // BUCHAR/5-32: bracket each deferred initializer with an ARC temporary
  // frame, which is what `lowerStatement` puts around every other statement
  // in the language and what this site alone was missing. `noteArcTemp`
  // opens a frame of its own when the stack is empty, so the temporaries a
  // module-global initializer builds were always REGISTERED here - nothing
  // ever drained them. That is why the defect presented as a leak rather
  // than as a wrong answer, and why `var joined: string = "a" + "b";` was
  // `allocs=7 frees=7` at a program top level (lowered inline in `main` by
  // ordinary statement lowering) and `allocs=7 frees=3` in a module.
  //
  // Per declaration rather than once around the loop, again mirroring
  // `lowerStatement`: each initializer's temporaries die at its own
  // boundary instead of being held to the end of `<module>_init`.
  //
  // The STORED value must not be drained - a class-1 global owns the `+1`
  // it holds until `<module>_final` releases it, so freeing it here would
  // turn a leak into a use-after-free. It is excluded by being WITHDRAWN,
  // never by a special case in the drain, and every arm of `emit_init`
  // already withdraws through the same helper the local declaration path
  // uses, which is what makes the bracketing sufficient on its own:
  //
  //   class 1 (ARC pointer)     - `copyin_arc_decl_value` calls
  //                               `consumeArcTemp` on the value it stores
  //                               and returns a fresh unregistered `+1` on
  //                               the borrowed retain/clone path.
  //   class 3 (value composite) - `impl_copy_aggregate` withdraws an owned
  //                               aggregate rvalue with
  //                               `consumeArcAggregateTemp` and copies in a
  //                               borrowed one, so the answer differs
  //                               within the arm and is taken from the
  //                               registry rather than from the AST;
  //                               `buchar_store_variant` and
  //                               `store_static_array_literal` do the same
  //                               per element.
  //   class 2 (fixed string)    - `impl_initialize_fixed_string` copies
  //                               bytes, so its source stays registered and
  //                               is released here, correctly.
  //   class 0 (scalar)          - owns nothing.
  void emit_all_inits() {
    for (const auto& d : deferred) {
      C.pushArcTempFrame();
      emit_init(d);
      ::bucle::lower::ops::emit_arc_temp_frame_release(C);
    }
  }

  // Emit ARC releases for every ARC-owning global, symmetric with construction.
  // A single arc_release drops the owning reference; the ARC finaliser frees the
  // collection's buffer and any element ARC leaves. An inline value-composite
  // global owning ARC leaves releases those leaves via the per-type destroy
  // witness. POD aggregates own nothing → aggregate_arc_op is a no-op.
  void emit_all_releases() {
    for (const auto& d : deferred) {
      if (d.isArcPtr()) {
        ValueId ptr = C.B.global_addr(d.global->name, C.B.typePtr(d.birType));
        C.B.arc_release(C.B.load_ty(d.birType, ptr));
        continue;
      }
      if (d.storageClass == 3 && d.semTy &&
          ::bucle::sem::helpers::transitivelyOwnsArc(d.semTy)) {
        ValueId ptr = C.B.global_addr(d.global->name, C.B.typePtr(d.birType));
        aggregate_arc_op(C, ptr, d.semTy, /*op=destroy*/ 2);
      }
    }
  }
};

// Lower a `module Name;` file: the program never gets a `main`. The BIR
// module is marked isUnit so bir_to_llvm.cpp applies InternalLinkage (P5) to
// every def function not named in exportedFunctions; non-`_`-prefixed `def`
// functions are added to exportedFunctions in impl_buchar_lower_def_fn.
// `initialization:`/`finalization:` blocks lower into `<name>_init`/
// `<name>_final` void functions, mirroring PASCALLI's impl_lower_unit
// section-fn pattern (P1/P5 reuse — see phase 5-1 in docs/to-do.md).
//
// Module-level `let`/`var`/grouped value declarations lower to BIR globals
// (5-1b, Decision 1 = B): persistent, linkable storage shared by every module
// function and, for non-`_`-prefixed names, cross-module importers — mirrors
// Python's `module.attr` access. validate_module_structure (sem) inserts the
// module name into unitInitSet/unitFinalSet whenever such a declaration is
// present, so the existing lifecycle-function gate (Decision 3 = A) already
// covers global construction/release even when the module text has no
// explicit 'initialization:'/'finalization:' blocks.
static void lower_module_program(
    Context& C,
    const ::bucle::ast::BaseASTNode* declsHead,
    const std::string& moduleName) {

  C.M.isUnit = true;
  C.moduleName = moduleName;
  predeclare_external_function_stubs(C);

  // The shared static-storage machinery, in module policy: exported linkage,
  // deferred initialization into `<module>_init`, releases in `<module>_final`,
  // and a hard positioned error for a type with no static storage.
  GlobalValueLowerer globals(C, moduleName, /*isModule=*/true);

  auto lower_global_value = [&](const ::bucle::ast::BaseASTNode* nameNode,
                                const ::bucle::ast::BaseASTNode* declNode,
                                const ::bucle::sem::Type* fallbackType,
                                const ::bucle::ast::BaseASTNode* valueNode,
                                const ::bucle::ast::BaseASTNode* typeNode) {
    (void)globals.lower_value(nameNode, declNode, fallbackType, valueNode,
                              typeNode);
  };
  auto emit_deferred_inits    = [&]() { globals.emit_all_inits(); };
  auto emit_deferred_releases = [&]() { globals.emit_all_releases(); };

  // Emit a void function for an initialization/finalization block (or a
  // synthetic empty one — see below), saving and restoring the full lowering
  // context so the module's outer state (currentFn, slot map, loop/label
  // stacks, alloca insertion point) is undisturbed — mirrors lower_section_fn
  // in core's impl_lower_unit. `prelude`/`epilogue` splice deferred
  // global-lifecycle code immediately inside the entry block, before/after
  // the user-authored section body.
  auto lower_section_fn = [&](const std::string& fnName,
                              const ::bucle::ast::BaseASTNode* sectionNode,
                              const std::function<void()>& prelude,
                              const std::function<void()>& epilogue) {
    ::bucle::bir::Function& fn =
        C.B.createFunction(fnName, C.B.typeFn(C.B.typeVoid(), {}));
    auto* savedBB         = C.B.BB;
    auto* savedF          = C.B.F;
    auto* savedFn         = C.currentFn;
    auto  savedLoops      = std::move(C.loopStack);
    auto  savedLabels     = std::move(C.labelBlocks);
    auto  savedRS         = C.resultSlot;
    auto* savedRT         = C.resultType;
    const unsigned savedCnt = C.blockCounter;
    auto  savedSlots      = std::move(C.slots);
    auto  savedAllocaIdx  = C.allocaInsertIdx;
    C.loopStack.clear();
    C.labelBlocks.clear();
    C.resultSlot   = kNoValue;
    C.resultType   = nullptr;
    C.blockCounter = 0;
    C.slots.clear();
    C.allocaInsertIdx = 0;

    ::bucle::bir::BasicBlock& entry = C.B.createBlock(fn, "entry");
    C.B.positionAtEnd(&entry);
    C.currentFn = &fn;

    if (prelude) prelude();
    if (sectionNode && C.lowerStmtCallback) C.lowerStmtCallback(sectionNode);
    if (epilogue) epilogue();
    if (!has_terminator(C.B.BB)) C.B.ret_void();

    C.B.BB        = savedBB;
    C.B.F         = savedF;
    C.currentFn   = savedFn;
    C.loopStack   = std::move(savedLoops);
    C.labelBlocks = std::move(savedLabels);
    C.resultSlot  = savedRS;
    C.resultType  = savedRT;
    C.blockCounter    = savedCnt;
    C.slots           = std::move(savedSlots);
    C.allocaInsertIdx = savedAllocaIdx;
  };

  bool initEmitted = false;
  bool finalEmitted = false;

  // BUCLE/CALLBIND-1: as in impl_buchar_lower_program. C.moduleName is already
  // set above, so a pre-declared export carries the same link name the
  // definition will, and an importer still binds to it.
  ::bucle::lower::ops::impl_predeclare_routines(
      C, declsHead, {"DefFunctionDeclASTNode"});

  // Walk DECLS — skip the module declaration itself (already consumed by the
  // caller); lower value declarations to globals, def/other decls normally,
  // and initialization/finalization block bodies into their dedicated
  // functions (splicing in deferred global lifecycle code).
  std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
  const auto* cur = declsHead;
  while (cur && seen.insert(cur).second) {
    if (!C.lowerError.empty()) break; // halt on first fatal lowering error
    const auto* item = child_field(*cur, "ITEM");
    if (item) {
      if (node_type_is(*item, "ModuleDeclarationASTNode")) {
        // already handled by the caller — nothing to lower

      } else if (node_type_is(*item, "LetValueDeclASTNode") ||
                 node_type_is(*item, "VarValueDeclASTNode")) {
        lower_global_value(child_field(*item, "NAME"), item, nullptr,
                           child_field(*item, "VALUE"),
                           child_field(*item, "TYPE"));

      } else if (node_type_is(*item, "GroupedValueDeclASTNode")) {
        const auto* typeNode = child_field(*item, "TYPE");
        const ::bucle::sem::Type* fallbackType = nullptr;
        if (typeNode) {
          auto tit = C.S->resolvedType.find(typeNode);
          if (tit != C.S->resolvedType.end()) fallbackType = tit->second;
        }
        const auto names  = collect_sequence_items(child_field(*item, "NAMES"));
        const auto values = collect_sequence_items(child_field(*item, "VALUES"));
        const std::size_t count = std::min(names.size(), values.size());
        for (std::size_t i = 0; i < count; ++i)
          lower_global_value(names[i], item, fallbackType, values[i], typeNode);

      } else if (node_type_is(*item, "ExpressionDeclASTNode")) {
        // Symbolic declarations are Expression-typed (opaque AST pointers
        // resolved by the Symbolic VM at use sites, not addressable storage)
        // and already lower to a no-op (buchar_lower_noop) inside function
        // bodies — out of scope for global storage in this phase.

      } else if (node_type_is(*item, "InitializationBlockASTNode")) {
        const std::string initName =
            module_lifecycle_link_name(moduleName, "init");
        C.M.exportedFunctions.insert(initName);
        const std::function<void()> prelude =
            globals.deferred.empty() ? std::function<void()>{} : emit_deferred_inits;
        lower_section_fn(initName, child_field(*item, "BODY"), prelude, {});
        initEmitted = true;

      } else if (node_type_is(*item, "FinalizationBlockASTNode")) {
        const std::string finalName =
            module_lifecycle_link_name(moduleName, "final");
        C.M.exportedFunctions.insert(finalName);
        const std::function<void()> epilogue =
            globals.deferred.empty() ? std::function<void()>{} : emit_deferred_releases;
        lower_section_fn(finalName, child_field(*item, "BODY"), {}, epilogue);
        finalEmitted = true;

      } else if (is_module_level_declaration(*item)) {
        lower_item(C, item);

      } else {
        // A module file gets no `main` (see impl_buchar_lower_program), so there
        // is no ambient function and C.B.BB stays null across this whole walk —
        // `def` saves and restores it, every other module-level declaration
        // emits nothing here. An item that lowers to instructions would
        // therefore push into a null block and crash the compiler.
        //
        // BucharModuleResolutionPass::validate_module_structure already rejects
        // top-level statements in a module file with a positioned diagnostic, so
        // this is unreachable in a well-formed compile. It exists so that a
        // future gap in that gate surfaces as a lowering error rather than a
        // SIGSEGV.
        set_lower_error(C, item,
            "internal: item at the top level of module '" + moduleName +
            "' is not a module-level declaration and cannot be lowered "
            "(a module file has no top-level function to emit it into)");
      }
    }
    cur = child_field(*cur, "NEXT");
  }

  // Module-level globals always need construction/release once per process,
  // independent of whether the module text declares explicit
  // 'initialization:'/'finalization:' blocks (validate_module_structure
  // already widened unitInitSet/unitFinalSet to cover this — Decision 3 = A).
  // Synthesize empty section functions when no explicit block supplied one.
  if (!initEmitted &&
      (globals.anyGlobalCreated || (C.S && C.S->unitInitSet.count(moduleName)))) {
    const std::string initName = module_lifecycle_link_name(moduleName, "init");
    C.M.exportedFunctions.insert(initName);
    const std::function<void()> prelude =
        globals.deferred.empty() ? std::function<void()>{} : emit_deferred_inits;
    lower_section_fn(initName, nullptr, prelude, {});
  }
  if (!finalEmitted &&
      (globals.anyGlobalCreated || (C.S && C.S->unitFinalSet.count(moduleName)))) {
    const std::string finalName =
        module_lifecycle_link_name(moduleName, "final");
    C.M.exportedFunctions.insert(finalName);
    const std::function<void()> epilogue =
        globals.deferred.empty() ? std::function<void()>{} : emit_deferred_releases;
    lower_section_fn(finalName, nullptr, {}, epilogue);
  }
}

} // namespace

// BUCHAR/5-23 view descriptor helpers — defined with the other view code below,
// but used earlier by the member-expression lowering.
static long long buchar_view_rank(const ::bucle::sem::Type* ty);
static ValueId buchar_view_addr(Context& C, const ::bucle::ast::BaseASTNode* node);
static ValueId buchar_view_axis(Context& C, const ::bucle::sem::Type* viewTy,
                                ValueId viewAddr, unsigned field, long long k);
static ValueId buchar_view_data(Context& C, const ::bucle::sem::Type* viewTy,
                                ValueId viewAddr);
static ValueId buchar_view_elem_addr(Context& C, const ::bucle::sem::Type* viewTy,
                                     ValueId viewAddr,
                                     const std::vector<ValueId>& idx);


// Forward declaration: recursively stores a (possibly nested) array literal into
// inline static-array storage at basePtr (defined below, in this named
// namespace). Declared here so impl_buchar_lower_grouped_value_decl's
// static-array branch can reuse it. Not in the anonymous namespace above — the
// definition lives in the named namespace, so the declaration must match it.
static void store_static_array_literal(Context& C, ValueId basePtr,
                                       const ::bucle::sem::Type* arrSemTy,
                                       const ::bucle::ast::BaseASTNode* litNode);

// ─────────────────────────────────────────────────────────────────────────────
// impl_buchar_lower_program
// ─────────────────────────────────────────────────────────────────────────────
void impl_buchar_lower_program(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& declsField,
    const std::vector<std::string>& runtimeInitFns) {

  // `module a.b.name;` (when present) must be the first DECLS item — enforced by
  // BucharModuleResolutionPass::validate_module_structure. A module file is
  // import-only and never an entry point, so it gets no `main`.
  const auto* declsHead = child_field(node, declsField);
  if (declsHead) {
    const ::bucle::ast::BaseASTNode* firstItem = nullptr;
    declsHead->getField("ITEM", firstItem);
    if (firstItem && node_type_is(*firstItem, "ModuleDeclarationASTNode")) {
      // The dotted path, spelled exactly as an importer spells it: the link
      // names below must be the ones importers bind to.
      lower_module_program(
          C, declsHead,
          ::bucle::langs::buchar::sem::module_path_text(*firstItem));
      return;
    }
  }

  ::bucle::bir::Type*     retTy  = C.B.typeI64();
  ::bucle::bir::Type*     fnType = C.B.typeFn(retTy, {});
  ::bucle::bir::Function& mainFn = C.B.createFunction("main", fnType);
  C.currentFn = &mainFn;
  ::bucle::bir::BasicBlock& entry = C.B.createBlock(mainFn, "entry");
  C.B.positionAtEnd(&entry);

  for (const auto& fnName : runtimeInitFns) {
    if (auto* f = find_function(C.M, fnName))
      C.B.call_v(*f, {}, C.B.typeVoid());
  }

  // Bridge cross-module symbols (rule P1): predeclare BIR stubs for functions
  // imported via `import`, then run each imported module's `initialization:`
  // section (DFS dependency order, gated by unitInitSet) before user code.
  predeclare_external_function_stubs(C);
  if (C.S)
    call_unit_lifecycle_fns(C, C.S->unitInitNames, C.S->unitInitSet, "init");

  // BUCHAR/1-7: a program's top level is program-lifetime storage, exactly like a
  // module's. Every top-level `let`/`var`/grouped value becomes a file-private
  // BIR global, so a `def` reads it through the same C.symToGlobal path that
  // already served module globals — a program and a module now mean the same
  // thing by the same mechanism.
  //
  // Only the *storage* moves. Each initializer is still lowered inline, right
  // here at its declaration point, so program order and any dependence on an
  // earlier statement are preserved (a module instead defers its inits into
  // `<module>_init`, which it can because sem guarantees its values precede any
  // section body).
  //
  // A type with no static storage — a borrowed `view`/`ref` descriptor, a
  // Function value — declines and keeps an ordinary frame local, so every program
  // that worked before still does. Reading one of those from a `def` is what the
  // identifier-read net in impl_buchar_lower_identifier still reports.
  GlobalValueLowerer globals(C, /*ownerLabel=*/std::string(), /*isModule=*/false);

  auto promote_top_level_value = [&](const ::bucle::ast::BaseASTNode* item) {
    bool created = false;
    if (node_type_is(*item, "LetValueDeclASTNode") ||
        node_type_is(*item, "VarValueDeclASTNode")) {
      // 5-24: an initializer-less declaration is promoted too. It used to be held
      // back — the global path could lower a stated initializer and nothing else,
      // so `var l: list[int];` would have become a null global that segfaults on
      // first use — and a `def` reading one got the borrowed-descriptor
      // diagnostic, which named a cause it did not have. That guard is now
      // unnecessary from both ends: class-1 globals default-construct, and a
      // program lowers each declaration in place anyway (promotion primes the
      // slot; impl_buchar_lower_value_decl writes program-lifetime storage with
      // the same per-type rules it applies to a frame local, default construction
      // included). What promotion adds is the storage class and the release
      // bookkeeping, not the initialization.
      created = globals.lower_value(child_field(*item, "NAME"), item, nullptr,
                                    child_field(*item, "VALUE"),
                                    child_field(*item, "TYPE"));
    } else if (node_type_is(*item, "GroupedValueDeclASTNode")) {
      const auto* typeNode = child_field(*item, "TYPE");
      const ::bucle::sem::Type* fallbackType = nullptr;
      if (typeNode && C.S) {
        auto tit = C.S->resolvedType.find(typeNode);
        if (tit != C.S->resolvedType.end()) fallbackType = tit->second;
      }
      const auto names  = collect_sequence_items(child_field(*item, "NAMES"));
      const auto values = collect_sequence_items(child_field(*item, "VALUES"));
      const std::size_t count = std::min(names.size(), values.size());
      // All-or-nothing: a grouped declaration shares one type, so either every
      // name is promoted or none is, and the group falls back to locals together.
      if (count > 0 &&
          GlobalValueLowerer::storage_class(
              fallbackType ? fallbackType : nullptr) >= 0) {
        created = true;
        for (std::size_t i = 0; i < count; ++i)
          created = globals.lower_value(names[i], item, fallbackType, values[i],
                                        typeNode)
                    && created;
      }
    }
    // The declaration itself is always lowered afterwards, promoted or not: with
    // the slot primed to the global's address, impl_buchar_lower_value_decl
    // initializes program-lifetime storage using exactly the rules it already
    // applies to a local. What promotion records here is the release bookkeeping
    // (globals.deferred), because emit_scope_releases deliberately skips
    // global-backed symbols.
    (void)created;
  };

  // BUCLE/CALLBIND-1: every `def` in the file is declared before any body is
  // lowered, so `caller` calling a `later` written below it resolves. Run after
  // `main` is created, which keeps the order of functions in the module.
  ::bucle::lower::ops::impl_predeclare_routines(
      C, child_field(node, declsField), {"DefFunctionDeclASTNode"});

  // Walk DECLS (SequenceItemASTNode ITEM/NEXT chain).
  // Declarations (let/var/def) use lowerStmtCallback; expression statements
  // (top-level calls like print(x)) use lowerExprCallback.
  std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
  const auto* cur = child_field(node, declsField);
  while (cur && seen.insert(cur).second) {
    if (!C.lowerError.empty()) break;   // halt on first fatal lowering error
    const auto* item = child_field(*cur, "ITEM");
    if (item) promote_top_level_value(item);   // storage class, before the decl
    lower_item(C, item);
    cur = child_field(*cur, "NEXT");
  }

  if (!has_terminator(C.B.BB)) {
    // Release the program body's own ARC-owning locals at exit (5-12B Slice B0);
    // a global-backed var is skipped there (symToGlobal) — an imported unit's
    // belongs to its `_final`, run just below, and this program's own promoted
    // globals are released immediately after, which is this frame's `_final`.
    ::bucle::lower::ops::emit_scope_releases(C, nullptr);
    globals.emit_all_releases();
    // Run each imported module's `finalization:` section in reverse DFS order
    // (gated by unitFinalSet) before returning from `main`.
    if (C.S)
      call_unit_lifecycle_fns(C, C.S->unitFinalNames, C.S->unitFinalSet, "final");
    C.B.ret_val(retTy, C.B.const_i64(0));
  }

  C.currentFn = nullptr;
}

// BUCHAR/DYNARRAYVALUEINIT (DG-5-K): dynarray declaration-initializer lowering.
// The value-semantics logic (default-alloc, array-literal population, clone/move)
// lives in the shared core Tier-B helpers (impl_dynarray_value_from_init et al.,
// src/compiler/lowering/ops/lower_ops.cpp); this thin BUCHAR wrapper only allocates
// the slot and supplies the BUCHAR runtime helper names. Used by both the
// single-decl and grouped-decl paths so they lower identically (P6).
static void lower_dynarray_decl_init(Context& C, const ::bucle::sem::Symbol* sym,
                                     const ::bucle::sem::Type* semType,
                                     const ::bucle::ast::BaseASTNode* valNode,
                                     const ::bucle::ast::BaseASTNode* typeNode = nullptr);

// Element-ARC copy-in kind for a collection element type (follow-up B):
//   0 = POD (no per-element ARC), 1 = string (retain), 2 = dynarray (deep clone),
//   3 = list, 4 = set, 5 = assoc (all deep clone). Selects the per-kind marker.
static long long elem_arc_kind(const ::bucle::sem::Type* t) {
  if (!t) return 0;
  switch (t->kind) {
    case ::bucle::sem::TypeKind::String:   return 1;
    // BUCHAR/5-38: retained like a string; the string witness knows no payload.
    case ::bucle::sem::TypeKind::BigInt:   return 1;
    case ::bucle::sem::TypeKind::DynArray: return 2;
    case ::bucle::sem::TypeKind::List:     return 3;
    case ::bucle::sem::TypeKind::HashSet:  return 4;
    case ::bucle::sem::TypeKind::HashMap:  return 5;
    default:                               return 0;
  }
}

// The BUCHAR runtime helper names threaded to the core dynarray value-semantics
// facility (a Tier C op may name BUCHAR runtime — LA4).
static ::bucle::lower::ops::DynArrayRuntimeFns buchar_dynarray_fns() {
  // The last two (BUCHAR/1-12, DG-INIT-B) let the core literal-population helper
  // verify a runtime-extent target's element count against its allocated length
  // and trap on mismatch, reusing the conversion length trap.
  // B3b-(2): the last two deep-clone a BORROWED collection ELEMENT of an array
  // literal, so `var d: dynarray[list[int], 2] = [x, y];` copies `x` and `y`
  // rather than aliasing them. A dynarray element reuses `buchar_dynarray_clone`
  // above, so only the list and set names are added here. 1-77 added the two
  // sparse kinds, which are value types as well.
  return {"buchar_dynarray_new_shaped", "buchar_dynarray_flat_addr",
          "buchar_dynarray_clone",
          "buchar_dynarray_len", "buchar_collection_convert_length_error",
          "buchar_list_clone", "buchar_set_clone", "buchar_assoc_clone",
          "buchar_sparsearray_clone", "buchar_sparsematrix_clone"};
}

// BUCHAR-5-5 set[T] lowering helpers (defined below near the set construct op;
// forward-declared here for the value-decl branches and the member-expr methods).
// emit_list_default_alloc / emit_set_default_alloc are declared at the top of this
// file instead — the module-global initializer needs them far earlier.
static ValueId emit_set_elem_to_ptr(Context& C, const ::bucle::sem::Type* elemSemTy,
                                    const ::bucle::ast::BaseASTNode* argN);
static void emit_set_decl_init(Context& C, const ::bucle::sem::Symbol* sym,
                               const ::bucle::sem::Type* semType,
                               const ::bucle::ast::BaseASTNode* valNode);
static void emit_assoc_decl_init(Context& C, const ::bucle::sem::Symbol* sym,
                                 const ::bucle::sem::Type* semType,
                                 const ::bucle::ast::BaseASTNode* valNode);

// BUCHAR/LISTLITERALINIT: append each element node to an already-allocated ARC
// list (element sem type `elemSemTy`), each stored BY VALUE. Shared by the
// `list[T]( … )` constructor and the `= [ … ]` bracket literal (which maps to the
// same buchar_lower_list_construct op).
static void append_list_elements(
    Context& C, ValueId lst, const ::bucle::sem::Type* elemSemTy,
    const std::vector<const ::bucle::ast::BaseASTNode*>& elems);

// BUCHAR/1-7: the storage a value declaration should initialize into. A promoted
// top-level value already has one — the address of its BIR global, created and
// primed by GlobalValueLowerer before this declaration is lowered — so every
// initialization path below writes into program-lifetime storage instead of a
// fresh alloca, with no other behavioural difference. That is what makes
// promotion a change of *storage* only: all the per-type and per-initializer-form
// rules (ARC retain on a borrowed read, whole-static-array copy by value, record
// field defaults, dynarray construction) stay in this one place and are shared by
// both storage classes rather than duplicated for globals.
//
// Gated on symToGlobal, not merely "has a slot", so an ordinary local can never
// accidentally reuse unrelated storage.
static ValueId promoted_slot(Context& C, const ::bucle::sem::Symbol* sym) {
  if (!sym || !C.symToGlobal.count(sym)) return kNoValue;
  auto it = C.slots.find(sym);
  return it != C.slots.end() ? it->second : kNoValue;
}

// BUCHAR/6-2: a promoted top-level `let` whose initializer GlobalValueLowerer
// folded into a constant global already holds its value, so its declaration
// lowers nothing - no initializer, and above all no store into read-only storage.
static bool folded_constant_global(Context& C, const ::bucle::sem::Symbol* sym) {
  if (!sym) return false;
  auto it = C.symToGlobal.find(sym);
  return it != C.symToGlobal.end() && it->second && it->second->isConst;
}

// ─────────────────────────────────────────────────────────────────────────────
// impl_buchar_lower_value_decl
// ─────────────────────────────────────────────────────────────────────────────
void impl_buchar_lower_value_decl(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& nameField,
    const std::string& typeField,
    const std::string& valueField) {

  if (!C.S || !C.currentFn || !C.B.BB) return;

  const auto* nameNode = child_field(node, nameField);
  if (!nameNode) return;

  auto symIt = C.S->resolvedSymbol.find(nameNode);
  if (symIt == C.S->resolvedSymbol.end() || !symIt->second) return;
  const auto* sym = symIt->second;

  const auto* typeNode = child_field(node, typeField);
  const ::bucle::sem::Type* semType = nullptr;
  if (typeNode) {
    auto tit = C.S->resolvedType.find(typeNode);
    if (tit != C.S->resolvedType.end()) semType = tit->second;
  }
  if (!semType && sym->declaredType) semType = sym->declaredType;
  ::bucle::bir::Type* birType = sem_to_bir(C, semType);
  // The slot occupies the declared width; the value stored into it does not
  // (BUCHAR/1-13). They coincide for everything but a narrow integer.
  ::bucle::bir::Type* slotType = sem_to_bir_storage(C, semType);

  // DG-5-M: ensure the per-type element-ARC witness exists for an ARC-owning
  // aggregate local, so the core copy (impl_copy_aggregate) and scope-exit release
  // dispatch through it by name (retain string / deep-clone collection leaves).
  // BUCHAR supplies the Tier-B clone-fn names; a no-op for non-ARC-owning types.
  (void)ensure_buchar_aggregate_elem_witness(C, semType);

  // StaticArray: allocate a contiguous buffer in the entry block.
  // Use alloca_array_const so the count is embedded in immI64 — avoids the
  // forward-reference problem that occurs when a const_i64 ValueId is used as
  // the alloca count inside a hoisted instruction.
  if (semType && semType->kind == ::bucle::sem::TypeKind::StaticArray
      && !semType->params.empty()) {
    ::bucle::bir::Type* elemTy = sem_to_bir_inline(C, semType->params[0]);
    long long total = semType->arraySize > 0 ? semType->arraySize : 1;
    ValueId slot = promoted_slot(C, sym);
    if (slot == kNoValue) slot = C.B.alloca_array_const(elemTy, total,
                                          &C.currentFn->blocks.front(),
                                          C.allocaInsertIdx);
    C.slots[sym] = slot;
    // E1 (B3b): zero-init an ARC-element static-array buffer so unassigned elements
    // are null (a valid empty ARC slot), not stack garbage — reading an
    // uninitialised ARC element otherwise segfaults, and a scope-exit release would
    // touch garbage. No-op for POD-element arrays.
    if (::bucle::sem::helpers::transitivelyOwnsArc(semType->params[0]))
      C.B.memset(slot, C.B.const_i64(0),
                 C.B.size_of_ty(sem_to_bir_inline(C, semType)));

    const auto* valNode = child_field(node, valueField);

    // BUCHAR/5-26: an ARC-pointer collection element is null after the zero-init
    // above, and until this phase nothing constructed it — `a[0].add(x)` on an
    // `array[set[T], n]` called the runtime with a null receiver. Construct each
    // element now, but only for a declaration with no initializer: every
    // initializer path below (whole-array copy, bracket literal) writes the whole
    // buffer, so constructing first would leak what it overwrites.
    if (!valNode) construct_arc_value_at(C, slot, semType);

    // Whole static-array copy-by-value (AGGREGATEVALUECOPY): when the RHS is not
    // an array literal but resolves to a StaticArray (an identifier/field/element,
    // or an aggregate rvalue such as `list.pop()`/`lst[i]`), bulk-copy its inline
    // [total x elem] buffer from the source address. A static-array value IS its
    // base address (pop/subscript expose it via C.addr). Without this the RHS
    // falls into the per-leaf path below and a decayed pointer is mis-stored as a
    // scalar into slot[0]. The array-literal case keeps the flatten path.
    if (valNode && C.lowerExprCallback) {
      std::string vtn;
      ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(valNode->nodeTypeId(), vtn);
      const bool isArrayLiteral = vtn.find("ArrayLiteralASTNode") != std::string::npos;
      const ::bucle::sem::Type* rhsTy =
          C.S->resolvedType.count(valNode) ? C.S->resolvedType.at(valNode) : nullptr;
      if (!isArrayLiteral && rhsTy
          && rhsTy->kind == ::bucle::sem::TypeKind::StaticArray) {
        C.lowerExprCallback(valNode);
        ValueId srcAddr = kNoValue;
        auto ait = C.addr.find(valNode);
        if (ait != C.addr.end()) srcAddr = ait->second;
        if (srcAddr == kNoValue) {
          auto vit = C.val.find(valNode);
          if (vit != C.val.end()) srcAddr = vit->second;
        }
        if (srcAddr != kNoValue && srcAddr != slot) {
          C.B.memcpy(slot, srcAddr, C.B.size_of_ty(sem_to_bir_inline(C, semType)));
          // E2/E3: the fresh (zero-init) destination copy-ins its ARC elements —
          // retain string / deep-clone collection — via the per-type witness.
          aggregate_arc_op(C, slot, semType, /*copy-in=*/0);
        }
        return;
      }
    }

    // BUCHAR/5-26: a bracket-constructible element type owns the nesting levels
    // below this array's dimensions, so the literal is filled slot-wise through
    // the shared helper — the same path a static-array record field takes. The
    // flatten below runs straight through the element boundary and produces more
    // leaves than the array has slots, which its own guard then discarded
    // wholesale, leaving the array unwritten.
    if (valNode && C.lowerExprCallback
        && buchar_literal_builds_type(semType->params[0])) {
      std::string vtn;
      ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(valNode->nodeTypeId(), vtn);
      if (vtn.find("ArrayLiteralASTNode") != std::string::npos) {
        store_static_array_literal(C, slot, semType, valNode);
        return;
      }
    }

    // If there is an ArrayLiteralASTNode initializer, flatten it and store
    // each leaf element at the corresponding row-major GEP offset.
    if (valNode && C.lowerExprCallback) {
      // Collect all scalar leaf expressions in row-major order.
      std::vector<const ::bucle::ast::BaseASTNode*> leafExprs;
      std::function<void(const ::bucle::ast::BaseASTNode*)> flatten =
          [&](const ::bucle::ast::BaseASTNode* n) {
        std::string tn;
        ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(n->nodeTypeId(), tn);
        if (tn.find("ArrayLiteralASTNode") != std::string::npos) {
          const ::bucle::ast::BaseASTNode* head = nullptr;
          n->getField("ELEMENTS", head);
          for (const auto* item : collect_sequence_items(head))
            flatten(item);
        } else {
          leafExprs.push_back(n);
        }
      };
      flatten(valNode);

      if (!leafExprs.empty() && static_cast<long long>(leafExprs.size()) <= total) {
        const auto* elemSemTy = semType->params[0];
        const bool elemFixed = elemSemTy &&
            elemSemTy->kind == ::bucle::sem::TypeKind::FixedString;
        long long idx = 0;
        for (const auto* leaf : leafExprs) {
          ValueId idxV = C.B.const_i64(idx);
          ValueId elemPtr = C.B.gep(elemTy, slot, idxV);
          if (elemSemTy
              && elemSemTy->kind == ::bucle::sem::TypeKind::TaggedUnion) {
            (void)buchar_store_variant(C, elemPtr, elemSemTy, leaf,
                                       /*overwrite=*/false);
            ++idx;
            continue;
          }
          if (elemFixed) {
            // FS-6(a): a fixed-string array element is a checked init into the
            // inline element storage, not a struct store of a literal/ARC value.
            ::bucle::lower::ops::impl_initialize_fixed_string(
                C, elemPtr, elemSemTy, leaf);
            ++idx;
            continue;
          }
          C.lowerExprCallback(leaf);
          // FS-6(c): an inline aggregate element (e.g. a record embedding a fixed
          // string) is bulk-copied from its constructed storage into the element
          // slot; record construct exposes only an address (no SSA value).
          if (buchar_copy_aggregate(C, elemSemTy, elemPtr, leaf)) {
            ++idx;
            continue;
          }
          auto vit = C.val.find(leaf);
          if (vit != C.val.end() && vit->second != kNoValue) {
            // 1-11/R1: an OWNED ARC element is MOVED into the array — the store
            // takes the pointer without retaining — so the array owns it and it
            // stops being a frame temporary. Without this,
            // `var t: array[string, 3] = ["a", "b", "c"];` frees its own elements.
            //
            // B3b-(2): a BORROWED element must be copied in instead.
            // `[a, b, c]` over variables stored their pointers unretained, so the
            // array and each variable both released them — one allocation, two
            // frees. copyin_arc_decl_value makes that decision from the registry.
            C.B.store_ty(elemTy, elemPtr,
                         buchar_value_for_typed_store(
                             C, leaf, elemSemTy, vit->second));
          }
          ++idx;
        }
      }
    }
    return;
  }

  // DynArray: the slot holds the ARC-managed pointer; scope exit releases it via
  // isArcOwning. BUCHAR/DYNARRAYVALUEINIT: an array-literal initializer populates
  // the buffer by value and a dynarray-valued initializer deep-copies the source;
  // with no initializer this is a declaration-driven default-zero allocation
  // (mirrors static-array default init — dynarray has no call-style constructor).
  if (semType && semType->kind == ::bucle::sem::TypeKind::DynArray) {
    lower_dynarray_decl_init(C, sym, semType, child_field(node, valueField),
                             typeNode);
    return;
  }

  // List: ARC-managed heap pointer. The slot holds the pointer; an initializer
  // (a `list[T]( … )` constructor expression) supplies its own list, otherwise
  // the declaration default-constructs an empty list. Scope exit releases it
  // via isArcOwning.
  if (semType && semType->kind == ::bucle::sem::TypeKind::List) {
    auto* ptrTy = C.B.typePtr(C.B.typeI8());
    ValueId slot = promoted_slot(C, sym);
    if (slot == kNoValue) slot = C.B.alloca_ty_hoisted(ptrTy, &C.currentFn->blocks.front(),
                                          C.allocaInsertIdx);
    C.slots[sym] = slot;
    // 5-22: hoisted null-init so an untaken-branch / pre-decl slot reads null.
    C.B.store_null_hoisted(ptrTy, slot, &C.currentFn->blocks.front(), C.allocaInsertIdx);
    const auto* valNode = child_field(node, valueField);
    ValueId lst = kNoValue;
    // A bracket-literal initializer `= [ … ]` (BUCHAR/LISTLITERALINIT) lowers via
    // the callback exactly like a `list[T]( … )` constructor: ArrayLiteralASTNode
    // is mapped to buchar_lower_list_construct, which builds an owned list when
    // its resolved type is List. The empty `[]` yields an empty list.
    if (valNode && C.lowerExprCallback) {
      C.lowerExprCallback(valNode);
      auto vit = C.val.find(valNode);
      if (vit != C.val.end()) lst = vit->second;
      // B3b: a borrowed list source (identifier/field/subscript) is deep-cloned;
      // an owned rvalue (list[T](...) / [ … ] literal / call) moves.
      lst = copyin_arc_decl_value(C, valNode, semType, lst);
    }
    if (lst == kNoValue) lst = emit_list_default_alloc(C, semType);
    if (lst == kNoValue) lst = C.B.ptr_null(ptrTy);
    C.B.store_ty(ptrTy, slot, lst);
    return;
  }

  // Set (BUCHAR-5-5): ARC-managed heap pointer. A `set[T]( … )` constructor
  // initializer supplies its own set; with no initializer the declaration
  // default-constructs an empty set. Scope exit releases it via isArcOwning
  // (HashSet). Borrowed-source value-copy (deep clone) is S-5.
  if (semType && semType->kind == ::bucle::sem::TypeKind::HashSet) {
    emit_set_decl_init(C, sym, semType, child_field(node, valueField));
    return;
  }

  if (semType && semType->kind == ::bucle::sem::TypeKind::HashMap) {
    emit_assoc_decl_init(C, sym, semType, child_field(node, valueField));
    return;
  }

  // Sparse (BUCHAR/5-8a): ARC-managed heap pointer, default-constructed empty.
  // The shape comes from the declaration's own type spec, so a runtime extent
  // needs no separate path. Scope exit releases it via isArcOwning.
  if (semType && (semType->kind == ::bucle::sem::TypeKind::SparseArray
                  || semType->kind == ::bucle::sem::TypeKind::SparseMatrix)) {
    auto* ptrTy = C.B.typePtr(C.B.typeI8());
    // promoted_slot, not a raw C.slots lookup: it is gated on symToGlobal, which
    // is what makes a module global initialise into its BIR global rather than a
    // frame local, and stops an ordinary local reusing unrelated storage.
    ValueId slot = promoted_slot(C, sym);
    if (slot == kNoValue)
      slot = C.B.alloca_ty_hoisted(ptrTy, &C.currentFn->blocks.front(),
                                   C.allocaInsertIdx);
    C.slots[sym] = slot;
    C.B.store_null_hoisted(ptrTy, slot, &C.currentFn->blocks.front(),
                           C.allocaInsertIdx);
    // A BORROWED initializer deep-clones (DG-5-N: BUCHAR collections are value
    // types). Aliasing one would be a double free, since both slots are
    // ARC-owning and both release at scope exit — so a missing clone there is not
    // a lost copy, it is a corrupted heap. An OWNED rvalue (the finalisation
    // constructor, an operator result) moves instead: cloning it built a second
    // copy and abandoned the first, which was the 4-block sparse leak (1-11/R2b).
    ValueId sp = kNoValue;
    const auto* spValNode = child_field(node, valueField);
    if (spValNode && C.lowerExprCallback) {
      C.lowerExprCallback(spValNode);
      auto vit = C.val.find(spValNode);
      if (vit != C.val.end() && vit->second != kNoValue)
        sp = copyin_arc_decl_value(C, spValNode, semType, vit->second);
    }
    if (sp == kNoValue)
      sp = emit_sparse_default_alloc(C, semType, child_field(node, "TYPE"));
    if (sp == kNoValue) sp = C.B.ptr_null(ptrTy);
    C.B.store_ty(ptrTy, slot, sp);
    return;
  }

  // Hoist alloca into the entry block at the tracked insertion index so that
  // variable declarations after control-flow statements (while/for/if) still
  // produce valid IR (allocas must precede any branch or phi).
  ValueId slot = promoted_slot(C, sym);
  if (slot == kNoValue) slot = C.B.alloca_ty_hoisted(slotType, &C.currentFn->blocks.front(),
                                        C.allocaInsertIdx);
  C.slots[sym] = slot;
  if (folded_constant_global(C, sym)) return;

  // 5-22: hoist a null-init for an ARC `string` slot so an unassigned slot on any
  // path — an untaken if/else/case branch, or an early return before a later decl
  // — reads null, and the scope-exit / whole-function release arc_release(null)
  // no-ops instead of freeing stack garbage. Supersedes the decl-point null-init
  // below (which only runs when the decl itself executes).
  // BUCHAR/5-38: a `bigint` slot too, where null is also the value zero.
  if (semType && (semType->kind == ::bucle::sem::TypeKind::String
                  || semType->kind == ::bucle::sem::TypeKind::BigInt))
    C.B.store_null_hoisted(birType, slot, &C.currentFn->blocks.front(),
                           C.allocaInsertIdx);
  // 5-22: an inline Record/Tuple owning ARC leaves gets a hoisted zero-init so an
  // untaken-branch / pre-decl slot has null leaves (the scope-exit witness-destroy
  // walks nulls, not garbage). Pointer-ARC (String/List/Set/DynArray) uses the
  // null-store above / their own paths; those are excluded here.
  else if (semType && !::bucle::sem::helpers::isArcOwning(semType) &&
           ::bucle::sem::helpers::transitivelyOwnsArc(semType))
    C.B.memset_zero_hoisted(sem_to_bir_inline(C, semType), slot,
                            &C.currentFn->blocks.front(), C.allocaInsertIdx);

  // Lower VALUE and store, applying source unit scale factor when present (PU-B).
  const auto* valNode = child_field(node, valueField);
  if (buchar_try_lower_key_view(C, sym, semType, slot, birType, valNode))
    return;
  if (semType && semType->kind == ::bucle::sem::TypeKind::TaggedUnion) {
    (void)buchar_store_variant(C, slot, semType, valNode,
                               /*overwrite=*/false);
    return;
  }
  if (semType && semType->kind == ::bucle::sem::TypeKind::FixedString) {
    ::bucle::lower::ops::impl_initialize_fixed_string(
        C, slot, semType, valNode);
    return;
  }
  // 5-12B Slice B0-B: an *uninitialised* ARC-owning local (a bare `var s: string;`
  // or a Record/Tuple with ARC leaves) must have a null/zero slot rather than
  // stack garbage. Both the reassign/unpack "release the old value" step and the
  // scope-exit release read the slot, and releasing a garbage pointer segfaults.
  // (List/Set/DynArray default-construct or null above; StaticArray zero-inits via
  // E1. This "worked" before only because a fresh stack page happened to read as
  // zero — UB that scope-exit release now exercises deterministically.)
  if (!valNode && semType && ::bucle::sem::helpers::transitivelyOwnsArc(semType)) {
    // 5-24: an uninitialised ARC `string` is default-constructed empty, like every
    // other class-1 collection. Leaving it null was safe only for the release
    // paths above — arc_release(null) no-ops — while every *read* of one (print,
    // len, concat) dereferenced null. The hoisted null-init still covers the
    // untaken-branch / pre-declaration slot, which this store cannot reach.
    if (semType->kind == ::bucle::sem::TypeKind::String)
      C.B.store_ty(birType, slot,
                   emit_class1_default_value(C, semType, nullptr, birType));
    // BUCHAR/5-38: an uninitialised `bigint` is zero, and the runtime reads a
    // null handle as zero, so null is already its value - no block to build.
    else if (semType->kind == ::bucle::sem::TypeKind::BigInt)
      C.B.store_ty(birType, slot, C.B.ptr_null(birType));
    else {                     // Record/Tuple: zero every inline ARC-leaf pointer
      C.B.memset(slot, C.B.const_i64(0),
                 C.B.size_of_ty(sem_to_bir_inline(C, semType)));
      // BUCHAR/1-30: and then CONSTRUCT them. The zero above is only the
      // release-safe resting state; it is not a value. `var b: B;` on a record
      // with a `list` field left that field null and `b.items.append(7)`
      // dereferenced it — the same crash 5-26 removed from `B()`, which reached
      // the constructor's own field-default loop and this declaration did not.
      // The static-array declaration a few branches above already took this step;
      // a record and a tuple now take the same one.
      construct_arc_value_at(C, slot, semType);
    }
  }
  if (valNode) {
    if (C.lowerExprCallback) C.lowerExprCallback(valNode);
    // DG-FS6-A: copy a trivially-copyable inline aggregate via bulk MemCopy.
    // 5-26: an owned aggregate rvalue (`var r: R = R();`) is moved, not cloned.
    if (buchar_copy_aggregate(
            C, semType, slot, valNode, arc_init_is_borrowed(C, valNode)))
      return;
    auto it = C.val.find(valNode);
    if (it != C.val.end() && it->second != kNoValue) {
      ValueId storeVal = it->second;
      const auto* valueType = C.S && valNode && C.S->resolvedType.count(valNode)
                                  ? C.S->resolvedType.at(valNode) : nullptr;
      bool ownedByConversion = false;
      if (semType && semType->kind == ::bucle::sem::TypeKind::String &&
          valueType && valueType->kind == ::bucle::sem::TypeKind::FixedString) {
        storeVal = fixed_string_to_arc(C, storeVal);   // fresh owned ARC string
        ownedByConversion = true;
      }
      if (C.S) {
        auto scaleIt = C.S->sourceUnitScales.find(&node);
        if (scaleIt != C.S->sourceUnitScales.end()) {
          ValueId factorV = C.B.const_f64(scaleIt->second);
          storeVal = C.B.mul_f64(storeVal, factorV);
        }
      }
      // BUCHAR/5-38: `var b: bigint = n;` widens FIRST, so the copy-in below
      // finds a registered temporary and moves it.
      storeVal = ::bucle::lower::ops::impl_widen_to_bigint(
          C, semType, valueType, storeVal);
      // BUCHAR/1-96: `let s: string = c;` widens first for the same reason.
      storeVal = ::bucle::lower::ops::impl_widen_char_to_string(
          C, semType, valueType, storeVal);
      // B3b: retain a borrowed `string` (or clone a borrowed `list`) read into an
      // owning var — unless it is a fresh conversion result (already owned).
      if (!ownedByConversion)
        storeVal = copyin_arc_decl_value(C, valNode, semType, storeVal);
      // BUCHAR/1-3B: `let z: complex = 1.;` widens here. Without it the f64 is
      // stored raw into the 16-byte slot and the imaginary half keeps whatever
      // the storage held — zero for a global, stack garbage for a local.
      storeVal = ::bucle::lower::ops::impl_widen_to_complex(
          C, semType, valueType, storeVal);
      ::bucle::lower::ops::impl_store_scalar(C, semType, birType, slot, storeVal);
    }
  }
}

void impl_buchar_lower_grouped_value_decl(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& namesField,
    const std::string& typeField,
    const std::string& valuesField) {

  if (!C.S || !C.currentFn || !C.B.BB) return;

  const auto names = collect_sequence_items(child_field(node, namesField));
  const auto values = collect_sequence_items(child_field(node, valuesField));
  const auto* typeNode = child_field(node, typeField);
  const ::bucle::sem::Type* fallbackType = nullptr;
  if (typeNode) {
    auto tit = C.S->resolvedType.find(typeNode);
    if (tit != C.S->resolvedType.end()) fallbackType = tit->second;
  }

  const std::size_t count = std::min(names.size(), values.size());
  for (std::size_t i = 0; i < count; ++i) {
    const auto* nameNode = names[i];
    const auto* valueNode = values[i];
    if (!nameNode || !valueNode) continue;

    auto symIt = C.S->resolvedSymbol.find(nameNode);
    if (symIt == C.S->resolvedSymbol.end() || !symIt->second) continue;
    const auto* sym = symIt->second;
    const ::bucle::sem::Type* semType = sym->declaredType ? sym->declaredType : fallbackType;

    // DG-5-M: ensure the per-type element-ARC witness for an ARC-owning aggregate
    // local (see impl_buchar_lower_value_decl).
    (void)ensure_buchar_aggregate_elem_witness(C, semType);

    // AGGREGATEVALUECOPY: a static-array element of a grouped declaration needs
    // its inline [total x elem] buffer, not the pointer-sized slot that
    // sem_to_bir(StaticArray) would alloca below. Mirror the single-decl path:
    // allocate the buffer, then initialise from the paired initializer — an
    // array literal via the recursive store helper, a whole-array rvalue
    // (identifier/field/element) via an inline memcpy from the source address.
    if (semType && semType->kind == ::bucle::sem::TypeKind::StaticArray
        && !semType->params.empty()) {
      ::bucle::bir::Type* elemTy = sem_to_bir_inline(C, semType->params[0]);
      long long total = semType->arraySize > 0 ? semType->arraySize : 1;
      ValueId slot = promoted_slot(C, sym);
      if (slot == kNoValue) slot = C.B.alloca_array_const(elemTy, total,
                                            &C.currentFn->blocks.front(),
                                            C.allocaInsertIdx);
      C.slots[sym] = slot;
      // E1 (B3b): zero-init an ARC-element static-array buffer (see value_decl).
      // 5-22: hoisted so an untaken-branch / pre-decl buffer has null leaves.
      if (::bucle::sem::helpers::transitivelyOwnsArc(semType->params[0]))
        C.B.memset_zero_hoisted(sem_to_bir_inline(C, semType), slot,
                                &C.currentFn->blocks.front(), C.allocaInsertIdx);
      std::string vtn;
      ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(valueNode->nodeTypeId(), vtn);
      if (vtn.find("ArrayLiteralASTNode") != std::string::npos) {
        store_static_array_literal(C, slot, semType, valueNode);
      } else {
        if (C.lowerExprCallback) C.lowerExprCallback(valueNode);
        ValueId srcAddr = kNoValue;
        auto ait = C.addr.find(valueNode);
        if (ait != C.addr.end()) srcAddr = ait->second;
        if (srcAddr == kNoValue) {
          auto vit = C.val.find(valueNode);
          if (vit != C.val.end()) srcAddr = vit->second;
        }
        if (srcAddr != kNoValue && srcAddr != slot) {
          C.B.memcpy(slot, srcAddr, C.B.size_of_ty(sem_to_bir_inline(C, semType)));
          aggregate_arc_op(C, slot, semType, /*copy-in=*/0);   // E2/E3
        }
      }
      continue;
    }

    // BUCHAR/DYNARRAYVALUEINIT: a dynarray element of a grouped declaration needs
    // a real ARC allocation stored into its slot, not the bare uninitialised
    // pointer the generic path below would leave (which read as stack garbage and
    // crashed on first access). Route through the same helper as the single-decl
    // path: array-literal init populates by value, an identifier/rvalue deep-copies.
    if (semType && semType->kind == ::bucle::sem::TypeKind::DynArray) {
      lower_dynarray_decl_init(C, sym, semType, valueNode, typeNode);
      continue;
    }

    // BUCHAR/LISTLITERALINIT: a list element of a grouped declaration. A bracket
    // literal `= [ … ]` (incl. empty `[]`) builds an owned list via the callback
    // (ArrayLiteralASTNode → buchar_lower_list_construct), a `list[T]( … )` /
    // identifier / rvalue initializer moves-or-clones — mirrors the single-decl
    // list branch in impl_buchar_lower_value_decl.
    if (semType && semType->kind == ::bucle::sem::TypeKind::List) {
      auto* ptrTy = C.B.typePtr(C.B.typeI8());
      ValueId slot = promoted_slot(C, sym);
      if (slot == kNoValue) slot = C.B.alloca_ty_hoisted(ptrTy, &C.currentFn->blocks.front(),
                                            C.allocaInsertIdx);
      C.slots[sym] = slot;
      // 5-22: hoisted null-init so an untaken-branch / pre-decl slot reads null.
      C.B.store_null_hoisted(ptrTy, slot, &C.currentFn->blocks.front(), C.allocaInsertIdx);
      ValueId lst = kNoValue;
      if (C.lowerExprCallback) {
        C.lowerExprCallback(valueNode);
        auto vit = C.val.find(valueNode);
        if (vit != C.val.end()) lst = vit->second;
        lst = copyin_arc_decl_value(C, valueNode, semType, lst);
      }
      if (lst == kNoValue) lst = emit_list_default_alloc(C, semType);
      if (lst == kNoValue) lst = C.B.ptr_null(ptrTy);
      C.B.store_ty(ptrTy, slot, lst);
      continue;
    }

    // Set (BUCHAR-5-5) in a grouped declaration — mirrors the single-decl branch.
    if (semType && semType->kind == ::bucle::sem::TypeKind::HashSet) {
      emit_set_decl_init(C, sym, semType, valueNode);
      continue;
    }

    if (semType && semType->kind == ::bucle::sem::TypeKind::HashMap) {
      emit_assoc_decl_init(C, sym, semType, valueNode);
      continue;
    }

    ::bucle::bir::Type* birType = sem_to_bir(C, semType);

    ValueId slot = promoted_slot(C, sym);
    if (slot == kNoValue) slot = C.B.alloca_ty_hoisted(
        birType, &C.currentFn->blocks.front(), C.allocaInsertIdx);
    C.slots[sym] = slot;
    if (folded_constant_global(C, sym)) continue;
    // 5-22: hoisted null-init so an untaken-branch / pre-decl string slot reads null.
    if (semType && (semType->kind == ::bucle::sem::TypeKind::String
                    || semType->kind == ::bucle::sem::TypeKind::BigInt))
      C.B.store_null_hoisted(birType, slot, &C.currentFn->blocks.front(),
                             C.allocaInsertIdx);

    if (semType && semType->kind == ::bucle::sem::TypeKind::FixedString) {
      ::bucle::lower::ops::impl_initialize_fixed_string(
          C, slot, semType, valueNode);
      continue;
    }

    if (semType && semType->kind == ::bucle::sem::TypeKind::TaggedUnion) {
      (void)buchar_store_variant(C, slot, semType, valueNode,
                                 /*overwrite=*/false);
      continue;
    }

    if (C.lowerExprCallback) C.lowerExprCallback(valueNode);
    // DG-FS6-A: copy a trivially-copyable inline aggregate via bulk MemCopy.
    // 5-26: an owned aggregate rvalue is moved, not cloned (see the single-decl
    // path above).
    if (buchar_copy_aggregate(
            C, semType, slot, valueNode, arc_init_is_borrowed(C, valueNode)))
      continue;
    auto vit = C.val.find(valueNode);
    if (vit != C.val.end() && vit->second != kNoValue) {
      ValueId storeVal = vit->second;
      const auto* valueType = C.S->resolvedType.count(valueNode)
                                  ? C.S->resolvedType.at(valueNode) : nullptr;
      bool ownedByConversion = false;
      if (semType && semType->kind == ::bucle::sem::TypeKind::String &&
          valueType && valueType->kind == ::bucle::sem::TypeKind::FixedString) {
        storeVal = fixed_string_to_arc(C, storeVal);
        ownedByConversion = true;
      }
      // BUCHAR/5-38: widen before the copy-in, as the single declaration does.
      storeVal = ::bucle::lower::ops::impl_widen_to_bigint(
          C, semType, valueType, storeVal);
      // BUCHAR/1-96: and a `char` into a `string`, likewise.
      storeVal = ::bucle::lower::ops::impl_widen_char_to_string(
          C, semType, valueType, storeVal);
      // B3b: retain a borrowed `string` / clone a borrowed `list` (value semantics).
      if (!ownedByConversion)
        storeVal = copyin_arc_decl_value(C, valueNode, semType, storeVal);
      C.B.store_ty(birType, slot, storeVal);
    }
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// impl_buchar_lower_def_fn
// ─────────────────────────────────────────────────────────────────────────────
void impl_buchar_lower_def_fn(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& nameField,
    const std::string& paramsField,
    const std::string& returnTypeField,
    const std::string& bodyField) {

  if (!C.S) return;
  const auto* nameNode = child_field(node, nameField);
  if (!nameNode) return;
  auto symIt = C.S->resolvedSymbol.find(nameNode);
  if (symIt == C.S->resolvedSymbol.end() || !symIt->second) return;
  const auto* fnSym = symIt->second;

  // Return type
  const auto* retTypeNode = child_field(node, returnTypeField);
  const ::bucle::sem::Type* retSemType = nullptr;
  if (retTypeNode) {
    auto tit = C.S->resolvedType.find(retTypeNode);
    if (tit != C.S->resolvedType.end()) retSemType = tit->second;
  }
  ::bucle::bir::Type* retBirType =
      (retSemType && retSemType->name != "void") ? sem_to_bir(C, retSemType)
                                                 : C.B.typeVoid();

  // Collect params
  struct ParamInfo {
    std::string name;
    const ::bucle::sem::Symbol* sym;
    ::bucle::bir::Type* birType;
    bool fixedBorrow;
    // 5-12B: non-null when this is a static-array parameter (default borrow /
    // `ref` / `own`). All three are passed as an element-zero pointer; the
    // binding below aliases it (borrow/ref) or memcpy-copies it (`own`).
    const ::bucle::sem::Type* arraySemTy;
    // BUCHAR/5-28 (DG-5-28-A): record/tuple value parameters use an
    // address-passed ABI. The caller supplies existing storage (or a spill),
    // and the prologue bulk-copies it into this function's independent slot.
    const ::bucle::sem::Type* inlineAggregateSemTy;
  };
  std::vector<ParamInfo> params;
  {
    std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
    const auto* p = child_field(node, paramsField);
    while (p && seen.insert(p).second) {
      const auto* pNameNode = child_field(*p, "NAME");
      const ::bucle::sem::Symbol* pSym = nullptr;
      if (pNameNode) {
        auto pit = C.S->resolvedSymbol.find(pNameNode);
        if (pit != C.S->resolvedSymbol.end()) pSym = pit->second;
      }
      const auto* pTypeNode = child_field(*p, "TYPE");
      const ::bucle::sem::Type* pt = nullptr;
      if (pTypeNode) {
        auto tit = C.S->resolvedType.find(pTypeNode);
        if (tit != C.S->resolvedType.end()) pt = tit->second;
      }
      if (!pt && pSym) pt = pSym->declaredType;
      // BUCHAR/1-1 (§1-1.6): a `ref x: T` parameter's true type is ref[T] — the
      // symbol's declaredType, which the sem sugar wrapped — not the annotated T
      // on the TYPE node. The by-reference ABI is then just the pointer that
      // sem_to_bir(ref[T]) yields, and the callee body reuses the reference
      // machinery (transparent load / write-through) with the slot holding the
      // caller's address.
      if (pSym && pSym->declaredType
          && pSym->declaredType->kind == ::bucle::sem::TypeKind::Reference)
        pt = pSym->declaredType;
      auto* paramBirType = sem_to_bir(C, pt);
      const bool fixedBorrow = pt && pt->kind == ::bucle::sem::TypeKind::FixedString;
      if (fixedBorrow) paramBirType = C.B.typePtr(paramBirType);
      // 5-12B: a static-array parameter — whether a default borrow, an `own`
      // copy, or a `ref` (whose sugared symbol type is ref[array]) — is passed as
      // the array's decayed element-zero pointer. sem_to_bir(ref[array]) is a
      // double pointer, so override to the array's own decayed pointer to match
      // what the caller passes (slots[arr] == element-zero).
      const ::bucle::sem::Type* arraySemTy = nullptr;
      if (pt && pt->kind == ::bucle::sem::TypeKind::StaticArray)
        arraySemTy = pt;
      else if (pt && pt->kind == ::bucle::sem::TypeKind::Reference
               && !pt->params.empty() && pt->params[0]
               && pt->params[0]->kind == ::bucle::sem::TypeKind::StaticArray)
        arraySemTy = pt->params[0];
      if (arraySemTy) paramBirType = sem_to_bir(C, arraySemTy);
      const ::bucle::sem::Type* inlineAggregateSemTy = nullptr;
      if (pt && (pt->kind == ::bucle::sem::TypeKind::Record
                 || pt->kind == ::bucle::sem::TypeKind::Tuple
                 || pt->kind == ::bucle::sem::TypeKind::TaggedUnion)) {
        inlineAggregateSemTy = pt;
        paramBirType = C.B.typePtr(sem_to_bir(C, pt));
      }
      params.push_back({pSym ? pSym->name : "", pSym, paramBirType, fixedBorrow,
                        arraySemTy, inlineAggregateSemTy});
      p = child_field(*p, "NEXT");
    }
  }

  // FS-7: a fixed-string return uses a hidden caller-provided destination
  // pointer (sret-style); the BIR function returns void and takes the dest as a
  // leading parameter. The inline aggregate is never returned in registers.
  //
  // BUCLE/OPT-1: a static-array return uses the same ABI. Returning one by
  // value handed back the address of this frame's own alloca — dangling as soon
  // as the function returned, and visibly wrong once a middle-end pipeline
  // started treating the dead frame as dead. The destination pointer type
  // differs: sem_to_bir already decays a static array to its element-zero
  // pointer, so retBirType *is* the destination pointer, while a fixed string's
  // retBirType is the struct and needs one more level of indirection.
  const bool fixedRet =
      retSemType && retSemType->kind == ::bucle::sem::TypeKind::FixedString;
  const bool arrayRet =
      retSemType && retSemType->kind == ::bucle::sem::TypeKind::StaticArray;
  const bool variantRet =
      retSemType && retSemType->kind == ::bucle::sem::TypeKind::TaggedUnion;
  const bool destRet = fixedRet || arrayRet || variantRet;
  ::bucle::bir::Type* destPtrType =
      arrayRet ? retBirType
               : ((fixedRet || variantRet) ? C.B.typePtr(retBirType) : nullptr);
  ::bucle::bir::Type* fnRetBirType = destRet ? C.B.typeVoid() : retBirType;

  std::vector<::bucle::bir::Type*> paramBirTypes;
  if (destRet) paramBirTypes.push_back(destPtrType);
  for (const auto& pi : params) paramBirTypes.push_back(pi.birType);

  // Get or create the BIR function. A module export carries its module
  // namespace into the link spelling; source lookup and diagnostics continue
  // to use fnSym->name.
  const bool exported = C.M.isUnit && is_exported_name(fnSym->name);
  if (exported && C.moduleName.empty()) {
    set_lower_error(C, &node,
        "internal: exported BUCHAR function has no owning module name");
    return;
  }
  // BUCHAR/1-42: as for a global — the unexported branch was the bare source
  // spelling, so a `def` could be found by name as a runtime stub of the same
  // spelling and take over its definition.
  const std::string linkName =
      exported ? module_export_link_name(C.moduleName, fnSym->name)
               : ::bucle::lower::ops::impl_source_link_name(fnSym->name);
  // Creating a function may reallocate Module::funcs. Preserve the enclosing
  // function by stable link spelling and reacquire its address afterward;
  // retaining C.currentFn across createFunction leaves a dangling pointer that
  // only becomes visible when later top-level expressions create new blocks.
  const std::string outerFunctionName =
      C.currentFn ? C.currentFn->name : std::string();
  ::bucle::bir::Function* fn = find_function(C.M, linkName);
  if (!fn) {
    auto* ft = C.B.typeFnV(fnRetBirType, paramBirTypes);
    fn = &C.B.createFunction(linkName, ft);
  }
  C.symToFn[fnSym] = fn;

  // BUCHAR/6-5 (DG-6-5-C): an argument is a value the caller could read, so a
  // `dynarray` parameter - borrowed or `own` - receives a whole, non-null
  // header. A `ref` parameter's type is a Reference and states nothing here.
  for (std::size_t i = 0; i < params.size(); ++i) {
    const ::bucle::bir::PointerFacts facts = dynarray_handle_facts(
        params[i].sym ? params[i].sym->declaredType : nullptr);
    if (!facts.any()) continue;
    const std::size_t index = i + (destRet ? 1u : 0u);
    if (fn->paramFacts.size() <= index) fn->paramFacts.resize(index + 1);
    fn->paramFacts[index] = facts;
  }

  // Module export contract: everything is exported except names starting
  // with `_`. bir_to_llvm.cpp applies InternalLinkage (P5) to every function
  // not in exportedFunctions when C.M.isUnit is set.
  if (exported) C.M.exportedFunctions.insert(linkName);

  // BUCLE/CALLBIND-1 (DG-CALLBIND-A = A1): during the declaration pre-pass the
  // signature and the symToFn entry above are the whole job — the body is
  // lowered when the ordinary DECLS walk reaches this same node. Building the
  // signature here rather than deriving it a second time is what keeps the
  // pre-declared function and the definition the same function.
  if (C.declareRoutinesOnly) return;

  if (!fn->blocks.empty()) return; // forward decl already defined

  // Save outer state
  auto* savedFn = outerFunctionName.empty()
      ? nullptr
      : find_function(C.M, outerFunctionName);
  auto* savedBB    = C.B.BB;
  auto  savedRS    = C.resultSlot;
  auto* savedRT    = C.resultType;
  // BUCHAR/1-7: a `def` body is a *new frame*, so the caller's slot map must be
  // moved aside and cleared, not copied — exactly as lower_section_fn does for
  // module init/final. A slot is a BIR ValueId owned by the function that
  // created it; inheriting one across the frame boundary made the backend
  // materialise a fresh, never-stored `alloca` here and silently return
  // uninitialised memory. This also fixed a module global read *before* this
  // `def` was lowered: ensure_slot caches the global's Op::GlobalAddr into
  // C.slots, so the copy carried the caller's address value into this frame.
  // With the map cleared, ensure_slot re-materialises the global address here.
  // An outer *local* has no storage in this frame at all; that is rejected in
  // semantics (hook_buchar_check_cross_frame_read) and caught again by the
  // identifier-read net in impl_buchar_lower_identifier.
  auto  savedSlots = std::move(C.slots);
  auto  savedAllocaIdx = C.allocaInsertIdx;
  auto  savedOwnedValueParams = std::move(C.ownedValueParams);
  auto  savedHeldLoopSources = std::move(C.heldLoopSources);
  // BUCHAR/1-61: and so must the caller's ARC-temporary frames. A `return`
  // releases every frame on the stack, so one the caller left there would be
  // released from this function.
  auto  savedArcTempFrames = std::move(C.arcTempFrames);
  auto  savedArcAggregateTempFrames = std::move(C.arcAggregateTempFrames);
  C.slots.clear();
  C.allocaInsertIdx = 0;
  C.ownedValueParams.clear();
  C.heldLoopSources.clear();
  C.arcTempFrames.clear();
  C.arcAggregateTempFrames.clear();

  C.currentFn = fn;
  ::bucle::bir::BasicBlock& fnEntry = C.B.createBlock(*fn, "entry");
  C.B.positionAtEnd(&fnEntry);

  // Return slot
  // NOTE: Builder::typeVoid() allocates a fresh Type instance on every call
  // (no interning), so `retBirType != C.B.typeVoid()` is a pointer-identity
  // comparison that is always true. Compare by `kind` instead.
  C.resultType = retSemType;
  const int argBase = destRet ? 1 : 0;
  if (destRet) {
    // The hidden leading argument is the caller-provided destination; the
    // return statement constructs (fixed string) or copies (static array) the
    // value directly into it.
    C.resultSlot = C.B.arg(0, destPtrType);
    if (variantRet)
      C.B.memset(C.resultSlot, C.B.const_i64(0),
                 C.B.size_of_ty(retBirType));
  } else if (retBirType->kind != ::bucle::bir::TypeKind::Void) {
    C.resultSlot = C.B.alloca_ty(retBirType);
  } else {
    C.resultSlot = kNoValue;
  }

  // Alloca params; store incoming args (real params follow the hidden sret dest)
  for (int i = 0; i < static_cast<int>(params.size()); ++i) {
    auto* pt = params[i].birType;
    ValueId argV  = C.B.arg(i + argBase, pt);
    if (params[i].fixedBorrow) {
      const auto* psym = params[i].sym;
      // 5-12B (Model B): an `own` (Copy) fixed-string parameter owns
      // callee-local storage. The caller passes the source by pointer — a borrow,
      // exactly like the default mode — and the callee allocates a fresh slot and
      // performs the checked copy-in *here*, so mutating the parameter never
      // reaches the caller's argument. A default borrow instead aliases the
      // caller's storage directly (FS-7 keeps it immutable). Locating the copy-in
      // in the callee prologue makes one copy-in mechanism serve every `own` type.
      if (psym && psym->paramMode == ::bucle::sem::ParamMode::Copy) {
        auto* structTy = sem_to_bir(C, psym->declaredType);
        ValueId ownSlot = C.B.alloca_ty(structTy);
        auto* ptrTy = C.B.typePtr(C.B.typeI8());
        ::bucle::bir::Function* copyFn =
            find_function(C.M, "bucle_fixed_string_copy");
        if (!copyFn)
          copyFn = &C.B.createFunction(
              "bucle_fixed_string_copy",
              C.B.typeFnV(C.B.typeVoid(), {ptrTy, C.B.typeI64(), ptrTy}));
        C.B.call(*copyFn,
                 {ownSlot,
                  C.B.const_i64(psym->declaredType->fixedStringCapacity),
                  argV},
                 C.B.typeVoid());
        C.slots[psym] = ownSlot;
        continue;
      }
      if (psym) C.slots[psym] = argV;
      continue;
    }
    // 5-12B: static-array parameter. The argument is an element-zero pointer.
    if (params[i].arraySemTy) {
      const auto* psym = params[i].sym;
      const ::bucle::sem::Type* arrSemTy = params[i].arraySemTy;
      if (psym && psym->paramMode == ::bucle::sem::ParamMode::Copy) {
        // `own`: an independent callee-local copy (Model B). Allocate a fresh
        // [total x elem] buffer and bulk-copy the borrowed source into it, so
        // mutating the parameter never reaches the caller's array.
        ::bucle::bir::Type* elemTy = sem_to_bir_inline(C, arrSemTy->params[0]);
        long long total = arrSemTy->arraySize > 0 ? arrSemTy->arraySize : 1;
        ValueId buf = C.B.alloca_array_const(
            elemTy, total, &C.currentFn->blocks.front(), C.allocaInsertIdx);
        C.B.memcpy(buf, argV, C.B.size_of_ty(sem_to_bir_inline(C, arrSemTy)));
        // 5-12B Slice B: an ARC-leaf element array's bulk copy shares the leaf
        // references; copy them in (retain string / deep-clone collection) so the
        // callee's array is independent. Scope-exit release (own-mode param in
        // emit_scope_releases) destroys them, balancing the copy-in. No-op for a
        // POD-element array (empty witness).
        if (::bucle::sem::helpers::transitivelyOwnsArc(arrSemTy))
          aggregate_arc_op(C, buf, arrSemTy, /*copy-in=*/0);
        C.slots[psym] = buf;
      } else if (psym && psym->declaredType
                 && psym->declaredType->kind
                        == ::bucle::sem::TypeKind::Reference) {
        // BUCHAR/5-34 (S1, DG-5-34-A): a `ref a: array[T, n]` parameter's slot
        // holds the caller's element-zero pointer, like every other `ref[T]`
        // slot holds its referent's address - it is no longer that pointer.
        //
        // 5-12B bound the slot straight to `argV`, which made this one referent
        // kind the exception every consumer had to know about. Three of them
        // learned it and a fourth did not, which is the whole of S1: a
        // `var h: ref[array[T, n]]` LOCAL allocated a slot and the readers
        // unwrapped nothing, so `h[0]` printed a pointer. Worse, the exception
        // had no storage to rebind INTO, so `v = ref g;` wrote g's address into
        // the caller's element zero and corrupted the array it was handed.
        //
        // Normalising costs one load at the element paths and removes the
        // exception instead of restating it. The calling convention is
        // untouched: the caller still passes an element-zero pointer, and only
        // this slot's own shape changes - to the shape every other referent kind
        // already had.
        ValueId refSlot = C.B.alloca_ty_hoisted(
            sem_to_bir(C, psym->declaredType), &C.currentFn->blocks.front(),
            C.allocaInsertIdx);
        C.B.store_ty(sem_to_bir(C, psym->declaredType), refSlot, argV);
        C.slots[psym] = refSlot;
      } else if (psym) {
        // A DEFAULT borrow is not a reference: its symbol type is the array
        // itself, so the subscript path GEPs from slots[sym] with no unwrap and
        // the sem gate keeps it immutable.
        C.slots[psym] = argV;
      }
      continue;
    }
    if (params[i].inlineAggregateSemTy) {
      const auto* psym = params[i].sym;
      const auto* aggregateSemTy = params[i].inlineAggregateSemTy;
      ::bucle::bir::Type* aggregateTy = sem_to_bir(C, aggregateSemTy);
      ValueId localSlot = C.B.alloca_ty_hoisted(
          aggregateTy, &C.currentFn->blocks.front(), C.allocaInsertIdx);
      C.B.memcpy(localSlot, argV,
                 C.B.size_of_ty(sem_to_bir_inline(C, aggregateSemTy)));
      if (psym) C.slots[psym] = localSlot;
      // Model B remains unchanged: only `own` acquires independent ownership
      // of ARC leaves. A default parameter borrows those leaves for the call's
      // duration, even though its top-level aggregate bytes live in a local slot.
      if (psym && psym->paramMode == ::bucle::sem::ParamMode::Copy
          && ::bucle::sem::helpers::transitivelyOwnsArc(aggregateSemTy))
        aggregate_arc_op(C, localSlot, aggregateSemTy, /*copy-in=*/0);
      // BUCHAR/1-63 (DG-1-63-A): the borrow holds a reference to each leaf for
      // the call, as a top-level ARC parameter does (DG-1-58-A), so a callee
      // that reassigns the global it was passed cannot free what the parameter
      // reads. The witness retain is shallow - a `list` leaf is retained, not
      // cloned - and core's scope-exit walk destroys the leaves on every path.
      else if (psym
               && ::bucle::sem::helpers::transitivelyOwnsArc(aggregateSemTy)) {
        aggregate_arc_op(C, localSlot, aggregateSemTy, /*retain=*/1);
        C.ownedValueParams.insert(psym);
      }
      continue;
    }
    const auto* gsym = params[i].sym;
    const bool gOwn = gsym && gsym->paramMode == ::bucle::sem::ParamMode::Copy;
    // 5-12B Slice C: an `own` *top-level* ARC heap collection param
    // (`string`/`list`/`set`/`dynarray`) is passed as a borrowed pointer; clone it
    // into an owned value so mutating the parameter never reaches the caller. The
    // owned pointer is stored into the slot and released at scope exit (own-mode
    // `isArcOwning` param in emit_scope_releases).
    ValueId storeV = argV;
    if (gOwn && ::bucle::sem::helpers::isArcOwning(gsym->declaredType))
      storeV = clone_own_collection(C, gsym->declaredType, argV);
    // BUCHAR/1-58 (DG-1-58-A): a default parameter still borrows, but holds a
    // reference of its own for the call, so a callee that reassigns the global
    // it was passed, or appends through a `ref` to the same storage, cannot free
    // or edit what the parameter reads. A `ref` parameter's type is a Reference
    // and is not ARC-owning. Core's scope-exit walk releases the reference on
    // every path, as it does for a PASCALLI value string.
    else if (gsym && ::bucle::sem::helpers::isArcOwning(gsym->declaredType)) {
      storeV = C.B.arc_retain(argV);
      C.ownedValueParams.insert(gsym);
    }
    // BUCHAR/1-13: the signature passes a narrow parameter 64-bit wide (invariant
    // W keeps call boundaries uniform), so the prologue truncates it into a slot
    // of the declared width, which is what every later read of the parameter
    // expects to find.
    const ::bucle::sem::Type* pSemTy = gsym ? gsym->declaredType : nullptr;
    ::bucle::bir::Type* pSlotTy =
        ::bucle::lower::ops::impl_narrow_int_bir_type(C, pSemTy);
    ValueId pSlot = C.B.alloca_ty(pSlotTy ? pSlotTy : pt);
    ::bucle::lower::ops::impl_store_scalar(C, pSemTy, pt, pSlot, storeV);
    if (gsym) C.slots[gsym] = pSlot;
    // 5-12B Slice B: an `own` Record/Tuple param that transitively owns ARC is
    // passed by value (leaf references shared with the caller). Copy the leaves in
    // (retain string / deep-clone collection) via the per-type witness so the
    // callee owns an independent aggregate; emit_scope_releases destroys it at
    // scope exit (own-mode predicate), balancing the copy-in. A default (borrow)
    // param is left sharing the caller's leaves and is not released — no copy-in
    // here. No-op for a POD aggregate (empty witness). A *top-level* collection is
    // excluded here (isArcOwning) — it was cloned above, not witness-copied.
    if (gOwn &&
        ::bucle::sem::helpers::transitivelyOwnsArc(gsym->declaredType) &&
        !::bucle::sem::helpers::isArcOwning(gsym->declaredType))
      aggregate_arc_op(C, pSlot, gsym->declaredType, /*copy-in=*/0);
  }

  // Lower body
  const auto* body = child_field(node, bodyField);
  if (body && C.lowerStmtCallback) C.lowerStmtCallback(body);

  // Default return (fall-through, no explicit `return`): nothing is moved out, so
  // release every ARC-owning local at scope exit (5-12B Slice B0).
  if (!has_terminator(C.B.BB)) {
    ::bucle::lower::ops::emit_scope_releases(C, nullptr);
    if (!destRet && C.resultSlot != kNoValue &&
        retBirType->kind != ::bucle::bir::TypeKind::Void)
      C.B.ret_val(retBirType, C.B.load_ty(retBirType, C.resultSlot));
    else
      C.B.ret_void();
  }

  // Restore outer state
  C.currentFn       = savedFn;
  C.B.F             = savedFn;
  C.B.positionAtEnd(savedBB);
  C.resultSlot      = savedRS;
  C.resultType      = savedRT;
  C.slots           = std::move(savedSlots);
  C.allocaInsertIdx = savedAllocaIdx;
  C.ownedValueParams = std::move(savedOwnedValueParams);
  C.heldLoopSources  = std::move(savedHeldLoopSources);
  C.arcTempFrames    = std::move(savedArcTempFrames);
  C.arcAggregateTempFrames = std::move(savedArcAggregateTempFrames);
}

// ─────────────────────────────────────────────────────────────────────────────
// impl_buchar_lower_return
// ─────────────────────────────────────────────────────────────────────────────
void impl_buchar_lower_return(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& valueField) {

  const auto* valNode = child_field(node, valueField);
  // BUCHAR/1-58: a `return` leaves every enclosing `for` at once, past the exit
  // blocks that release what each loop retained, so it releases them here. The
  // value being returned is computed, and copied out of a borrowed source, first.
  auto release_held_loop_sources = [&C]() {
    for (auto it = C.heldLoopSources.rbegin(); it != C.heldLoopSources.rend(); ++it)
      C.B.arc_release(*it);
  };
  // 5-12B Slice B0: BUCHAR now releases ARC-owning locals at scope exit
  // (emit_scope_releases). Emit that release before every `ret` here so early
  // returns free their locals too.
  // BUCHAR/1-61: a bare `return` leaves its enclosing statements' temporaries
  // exactly as `return <expr>` does below.
  if (!valNode) { ::bucle::lower::ops::emit_arc_temp_frames_release_on_exit(C);
                  release_held_loop_sources();
                  ::bucle::lower::ops::emit_scope_releases(C, nullptr);
                  C.B.ret_void(); return; }

  if (C.lowerExprCallback) C.lowerExprCallback(valNode);

  // BUCHAR/1-22: this statement is about to emit its own terminator, after which
  // nothing more can be released — so every temporary the returned expression
  // produced has to be drained HERE, before the `ret`, and the value being handed
  // to the caller withdrawn from the frame first.
  //
  // Every `ret` below is preceded by drain_return_temps(...). `return b - a * x;`
  // is the shape that made this visible: the intermediate `a * x` is registered
  // correctly and was then dropped, once per call.
  //
  // BUCHAR/1-61: and every temporary an ENCLOSING statement still holds, since
  // the `return` leaves those statements too: `for e in mk(): return ...;` left
  // `mk()`'s list behind. Their frames keep the values for the paths that do not
  // return.
  auto drain_return_temps = [&C, &release_held_loop_sources](ValueId keepValue,
                                                             ValueId keepAggregate) {
    C.consumeArcTemp(keepValue);
    C.consumeArcAggregateTemp(keepAggregate);
    ::bucle::lower::ops::emit_arc_temp_frame_drain_in_place(C);
    ::bucle::lower::ops::emit_arc_temp_frames_release_on_exit(C);
    release_held_loop_sources();
  };

  // FS-7: fixed-string return — construct the value directly into the hidden
  // caller-provided destination (C.resultSlot is the dest pointer), then return
  // void. Reuses the shared destination-aware fixed-string initialization so
  // literal, ARC→fixed, and fixed→fixed checked conversions all apply (and a
  // runtime overflow terminates through the one shared capacity-error path).
  if (C.resultType && C.resultType->kind == ::bucle::sem::TypeKind::FixedString &&
      C.resultSlot != kNoValue) {
    ::bucle::lower::ops::impl_initialize_fixed_string(
        C, C.resultSlot, C.resultType, valNode);
    // A fixed string is a non-ARC inline value copied into the caller's dest, so
    // no source is moved — release every ARC local normally.
    //
    // 1-22: and nothing is withdrawn either, precisely because the copy is a byte
    // copy rather than an ownership transfer. `return concat("hi ", name);` into a
    // `string[31]` builds two ARC strings — the fixed-to-ARC view of `name` and
    // the concatenation — and the caller receives neither, so both drain here.
    drain_return_temps(kNoValue, kNoValue);
    ::bucle::lower::ops::emit_scope_releases(C, nullptr);
    C.B.ret_void();
    return;
  }

  // BUCHAR/1-16: variant results use the same hidden-destination discipline as
  // other address-only aggregates. The target-directed store boxes a scalar or
  // copies a variant and establishes one independent ownership set for the
  // caller before this frame is released.
  if (C.resultType
      && C.resultType->kind == ::bucle::sem::TypeKind::TaggedUnion
      && C.resultSlot != kNoValue) {
    (void)buchar_store_variant(C, C.resultSlot, C.resultType, valNode,
                               /*overwrite=*/false);
    drain_return_temps(kNoValue, kNoValue);
    ::bucle::lower::ops::emit_scope_releases(C, nullptr);
    C.B.ret_void();
    return;
  }

  // BUCLE/OPT-1: static-array return — copy the whole aggregate into the hidden
  // caller-provided destination (C.resultSlot is that pointer) and return void.
  // A static array's BIR type is its decayed element-zero pointer, so the
  // by-value path below would have returned the address of this frame's own
  // alloca; the caller then read a dead stack frame. The copy is the same
  // inline memcpy an `own` static-array parameter already performs.
  if (C.resultType && C.resultType->kind == ::bucle::sem::TypeKind::StaticArray &&
      C.resultSlot != kNoValue) {
    ValueId srcPtr = kNoValue;
    auto vit = C.val.find(valNode);
    if (vit != C.val.end()) srcPtr = vit->second;
    if (srcPtr == kNoValue) {
      auto ait = C.addr.find(valNode);
      if (ait != C.addr.end()) srcPtr = ait->second;
    }
    if (srcPtr != kNoValue) {
      C.B.memcpy(C.resultSlot, srcPtr,
                 C.B.size_of_ty(sem_to_bir_inline(C, C.resultType)));
      // The memcpy copies raw element references, so for an ARC-owning element
      // type the caller would hold pointers it does not own — and the scope
      // release below destroys the local's references immediately after. Copy
      // the leaves in (retain string / deep-clone collection) through the
      // per-type witness, exactly as an `own` aggregate parameter does, so the
      // caller's copy is independently owned and the release balances. No-op
      // for a POD element type (empty witness), which is every case in the
      // suite today.
      if (::bucle::sem::helpers::transitivelyOwnsArc(C.resultType) &&
          !::bucle::sem::helpers::isArcOwning(C.resultType))
        aggregate_arc_op(C, C.resultSlot, C.resultType, /*copy-in=*/0);
    }
    // 1-22: the copy-in above gave the caller its own reference per leaf, so the
    // source keeps whatever ownership it had and nothing is withdrawn — a source
    // that was a statement temporary still drains here.
    drain_return_temps(kNoValue, kNoValue);
    ::bucle::lower::ops::emit_scope_releases(C, nullptr);
    C.B.ret_void();
    return;
  }

  auto it = C.val.find(valNode);
  ValueId retVal = (it != C.val.end()) ? it->second : kNoValue;

  // BUCHAR/1-3B: `def f() -> complex: return 1.;` widens to the declared
  // result domain before the value leaves the frame.
  if (C.S && retVal != kNoValue) {
    auto rvit = C.S->resolvedType.find(valNode);
    retVal = ::bucle::lower::ops::impl_widen_to_complex(
        C, C.resultType,
        (rvit != C.S->resolvedType.end()) ? rvit->second : nullptr, retVal);
    // BUCHAR/5-38: and `-> bigint` from a machine integer. The widening is a
    // registered +1, which the withdrawal below hands to the caller.
    retVal = ::bucle::lower::ops::impl_widen_to_bigint(
        C, C.resultType,
        (rvit != C.S->resolvedType.end()) ? rvit->second : nullptr, retVal);
    // BUCHAR/1-96: and `-> string` from a `char`, handed on the same way.
    retVal = ::bucle::lower::ops::impl_widen_char_to_string(
        C, C.resultType,
        (rvit != C.S->resolvedType.end()) ? rvit->second : nullptr, retVal);
  }

  // An aggregate result reaches the by-value return below as a struct value, so
  // one that exposes its result by ADDRESS instead has to be loaded from it.
  // Without this, such a return fell to ret_void despite a non-void struct return
  // type (`func make(): struct Point { … ret.void }` → IR-verify failure).
  //
  // The first arm covers a Record or Tuple result, which BUCHAR/1-24 found needs
  // the address whether or not a value was published; the second covers every
  // other result kind, where an absent value is still the signal. Both are the
  // same load; only the question of when to ask it differs.
  // 1-22: the aggregate the caller receives is whatever this address holds, so
  // the address stops being a statement temporary — the aggregate counterpart of
  // withdrawing a returned pointer below.
  ValueId retAggAddr = kNoValue;
  if (C.resultType && C.resultSlot != kNoValue
      && (C.resultType->kind == ::bucle::sem::TypeKind::Record
          || C.resultType->kind == ::bucle::sem::TypeKind::Tuple)) {
    // BUCHAR/1-24: a Record or Tuple LVALUE publishes its address as its value
    // as well as in `C.addr`, so testing `retVal == kNoValue` first let a
    // sub-object return past this block with the field POINTER in hand. `return
    // r.field;` then stored that pointer into the struct result slot, and the
    // caller read it as the aggregate's first field - garbage for a POD record,
    // a raw pointer printed as a `string` for an ARC one. Resolve the storage
    // first and LOAD from it; only a producer with no storage (a by-value call
    // result, which publishes a genuine struct) keeps the value it published.
    // The three other inline-aggregate kinds are already correct here: a static
    // array returns through the hidden result slot above, and a fixed string and
    // a variant carry their own return paths.
    retAggAddr = buchar_aggregate_lvalue_address(C, valNode);
    if (retAggAddr != kNoValue)
      retVal = C.B.load_ty(sem_to_bir(C, C.resultType), retAggAddr);
  } else if (retVal == kNoValue && C.resultType && C.resultSlot != kNoValue) {
    auto ait = C.addr.find(valNode);
    if (ait != C.addr.end() && ait->second != kNoValue) {
      retAggAddr = ait->second;
      retVal = C.B.load_ty(sem_to_bir(C, C.resultType), retAggAddr);
    }
  }

  // BUCLE/RUNTIME-9: an owned aggregate rvalue that publishes BOTH a struct value
  // and its address — a tuple literal, since it became a registered owned rvalue —
  // hands the caller the leaves it owns, so its address must be withdrawn from the
  // statement frame too. Resolving the address only when C.val was empty missed
  // exactly that shape, and the drain then released what the caller had just been
  // given. A returned variable resolves to its slot, which was never registered,
  // so the withdrawal is a no-op there.
  if (retAggAddr == kNoValue && C.resultType
      && ::bucle::sem::helpers::transitivelyOwnsArc(C.resultType)
      && !::bucle::sem::helpers::isArcOwning(C.resultType)) {
    auto ait = C.addr.find(valNode);
    if (ait != C.addr.end()) retAggAddr = ait->second;
  }

  if (retVal == kNoValue) { drain_return_temps(kNoValue, kNoValue);
                            ::bucle::lower::ops::emit_scope_releases(C, nullptr);
                            C.B.ret_void(); return; }

  // 5-12B Slice B0 / ARC-RESIDUALS Part B — ownership of an ARC-owning return value
  // across the scope-exit release, so the caller receives exactly one owning
  // reference and nothing is double-freed or left dangling:
  //   • owned rvalue (call / literal / constructor): fresh (+1) and not in
  //     C.slots, so releasing every local is safe — no skip, no copy.
  //   • bare identifier bound to an owned local (Variable / `own` param): MOVE —
  //     skip that slot's release so its owning reference transfers to the caller.
  //   • borrowed value (sub-object `r.field`/`a[i]`, a module-global var, or a
  //     borrow/ref parameter by identity): the source is released (or belongs to
  //     the caller), so hand the caller an independently-owned COPY. Covers direct
  //     ARC and ARC-leaf aggregates alike (owned_copy_of_return).
  const ::bucle::sem::Symbol* moveSym = nullptr;
  if (C.resultType &&
      (::bucle::sem::helpers::isArcOwning(C.resultType) ||
       ::bucle::sem::helpers::transitivelyOwnsArc(C.resultType))) {
    const ::bucle::sem::Symbol* retSym = nullptr;
    if (C.S) {
      auto sit = C.S->resolvedSymbol.find(valNode);
      if (sit != C.S->resolvedSymbol.end()) retSym = sit->second;
    }
    std::string vtn;
    ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(valNode->nodeTypeId(), vtn);
    const bool isSubObject = vtn.find("MemberExprASTNode") != std::string::npos
                          || vtn.find("SubscriptASTNode") != std::string::npos;
    // BUCHAR/1-62: a `for` element or index has a slot but owns nothing - it
    // aliases the collection's element, which the collection releases - so it
    // is borrowed below and the caller receives a copy, not the element.
    const bool isMovableLocal =
        retSym && !isSubObject && C.slots.count(retSym) &&
        !C.symToGlobal.count(retSym) && !C.borrowedLocals.count(retSym) &&
        (retSym->kind == ::bucle::sem::SymbolKind::Variable ||
         (retSym->kind == ::bucle::sem::SymbolKind::Parameter &&
          retSym->paramMode == ::bucle::sem::ParamMode::Copy));
    // Borrowed: a sub-object, or an identifier resolving to a variable/parameter
    // we are not moving (a module-global var, or a borrow/ref parameter — an owned
    // local/`own` param is caught by isMovableLocal above; an owned rvalue resolves
    // to no such symbol).
    const bool isBorrowed =
        isSubObject ||
        (retSym && (retSym->kind == ::bucle::sem::SymbolKind::Variable ||
                    retSym->kind == ::bucle::sem::SymbolKind::Parameter));
    if (isMovableLocal)
      moveSym = retSym;                       // transfer ownership to the caller
    else if (isBorrowed)
      retVal = owned_copy_of_return(C, retVal, C.resultType);   // give the caller an owned copy
  }
  // 1-22: withdraw exactly what leaves the frame, then drain the rest before the
  // terminator. An owned rvalue IS the registered temporary, so the withdrawal
  // hands the caller its `+1`; a move resolves to a slot and a borrowed source was
  // independently copied above, so in both of those the withdrawal is a no-op and
  // the intermediates still drain.
  drain_return_temps(retVal, retAggAddr);
  ::bucle::lower::ops::emit_scope_releases(C, moveSym);

  if (C.resultSlot != kNoValue && C.resultType) {
    auto* birType = sem_to_bir(C, C.resultType);
    C.B.store_ty(birType, C.resultSlot, retVal);
    C.B.ret_val(birType, C.B.load_ty(birType, C.resultSlot));
  } else {
    C.B.ret_val(C.B.typeI64(), retVal);
  }
}

// BUCHAR/6-6: defined with the loop hoisting they serve (DG-6-3, DG-6-6).
static bool buchar_header_stable(const Context& C,
                                 const ::bucle::ast::BaseASTNode& node);
static void buchar_note_extent_facts(Context& C,
                                     const ::bucle::ast::BaseASTNode& stmt);

// One statement of a list, keeping C.extentFacts true at the next one. A
// statement that could change a header invalidates every fact before it runs,
// so none reaches its nested blocks; one that cannot leaves them valid
// throughout. Facts its nested blocks add are dropped after it, because they
// hold only on the paths through those blocks.
static void lower_list_stmt(Context& C, const ::bucle::ast::BaseASTNode* stmt) {
  if (!stmt) return;
  if (!C.extentFacts.empty() && !buchar_header_stable(C, *stmt))
    C.extentFacts.clear();
  const std::size_t mark = C.extentFacts.size();
  lower_item(C, stmt);
  if (C.extentFacts.size() > mark) C.extentFacts.resize(mark);
  buchar_note_extent_facts(C, *stmt);
}

// ─────────────────────────────────────────────────────────────────────────────
// impl_buchar_lower_stmt_sequence  (StmtItemASTNode STMT/NEXT chain)
// ─────────────────────────────────────────────────────────────────────────────
void impl_buchar_lower_stmt_sequence(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& stmtField,
    const std::string& nextField) {

  // Lower STMT child of this node.
  // lower_item routes CallASTNode/expression statements to lowerExprCallback
  // so that print(x) and other calls work inside if/while bodies.
  const auto* stmt = child_field(node, stmtField);
  lower_list_stmt(C, stmt);

  // Walk NEXT chain
  std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
  const auto* next = child_field(node, nextField);
  while (next && seen.insert(next).second) {
    lower_list_stmt(C, child_field(*next, stmtField));
    next = child_field(*next, nextField);
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// impl_buchar_lower_seq_item_decl  (SequenceItemASTNode ITEM/NEXT chain)
// ─────────────────────────────────────────────────────────────────────────────
void impl_buchar_lower_seq_item_decl(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& itemField,
    const std::string& nextField) {

  lower_item(C, child_field(node, itemField));

  std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
  const auto* next = child_field(node, nextField);
  while (next && seen.insert(next).second) {
    lower_item(C, child_field(*next, itemField));
    next = child_field(*next, nextField);
  }
}

// Forward declaration: tuple/record construction initialises an inline
// static-array element from an array literal (defined below).
static void store_static_array_literal(Context& C, ValueId basePtr,
                                       const ::bucle::sem::Type* arrSemTy,
                                       const ::bucle::ast::BaseASTNode* litNode);

// ─────────────────────────────────────────────────────────────────────────────
// impl_buchar_lower_tuple_literal
// ─────────────────────────────────────────────────────────────────────────────
void impl_buchar_lower_tuple_literal(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& elemsField) {

  const auto* semTy = C.S ? [&]() -> const ::bucle::sem::Type* {
    auto it = C.S->resolvedType.find(&node);
    return it != C.S->resolvedType.end() ? it->second : nullptr;
  }() : nullptr;
  if (!semTy || semTy->kind != ::bucle::sem::TypeKind::Tuple) return;

  ::bucle::bir::Type* tupleBirTy = sem_to_bir(C, semTy);

  // Alloca the struct in the entry block.
  ValueId structPtr = C.B.alloca_ty_hoisted(
      tupleBirTy, &C.currentFn->blocks.front(), C.allocaInsertIdx);

  // Lower each element and store into the corresponding struct field.
  const auto* head = child_field(node, elemsField);
  std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
  std::size_t idx = 0;
  const auto* cur = head;
  while (cur && seen.insert(cur).second) {
    const ::bucle::ast::BaseASTNode* item = nullptr;
    cur->getField("ITEM", item);
    if (!item) cur->getField("VALUE", item);
    const ::bucle::ast::BaseASTNode* next = nullptr;
    cur->getField("NEXT", next);
    if (item && idx < semTy->params.size()) {
      const auto* elemSemTy = semTy->params[idx];
      ValueId fieldPtr =
          C.B.gep_struct(tupleBirTy, structPtr, static_cast<unsigned>(idx));
      if (elemSemTy
          && elemSemTy->kind == ::bucle::sem::TypeKind::FixedString) {
        // Inline fixed-string element: checked init into the field storage.
        ::bucle::lower::ops::impl_initialize_fixed_string(
            C, fieldPtr, elemSemTy, item);
      } else if (elemSemTy
                 && elemSemTy->kind == ::bucle::sem::TypeKind::TaggedUnion) {
        (void)buchar_store_variant(C, fieldPtr, elemSemTy, item,
                                   /*overwrite=*/false);
      } else if (elemSemTy
                 && elemSemTy->kind == ::bucle::sem::TypeKind::StaticArray) {
        std::string itemTn;
        ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(item->nodeTypeId(), itemTn);
        if (itemTn.find("ArrayLiteralASTNode") != std::string::npos) {
          // Inline static-array element from a bare array literal.
          //
          // BUCHAR/1-22: the engine's post-order walk has ALREADY lowered this
          // literal into a buffer of its own, so re-materialising it here built
          // every element a second time and abandoned the first set unreleased —
          // `(["aa", "bb"], 7)` leaked both strings with no copy, unpack or return
          // in sight. Take the buffer that already exists; its elements are MOVED
          // into the inline field, so the tuple owns them and the abandoned
          // alloca holds nothing. Only a literal the walk did not reach (a caller
          // that bypasses the engine) still materialises here.
          ValueId litAddr = kNoValue;
          auto lait = C.addr.find(item);
          if (lait != C.addr.end()) litAddr = lait->second;
          if (litAddr == kNoValue) {
            auto lvit = C.val.find(item);
            if (lvit != C.val.end()) litAddr = lvit->second;
          }
          if (litAddr != kNoValue) {
            C.B.memcpy(fieldPtr, litAddr,
                       C.B.size_of_ty(sem_to_bir_inline(C, elemSemTy)));
            C.consumeArcAggregateTemp(litAddr);   // moved into the tuple field
          } else {
            store_static_array_literal(C, fieldPtr, elemSemTy, item);
          }
        } else {
          // Static-array lvalue source (variable/field/element): bulk-copy the
          // inline [n x elem] buffer from its base address into the inline tuple
          // field (DG-TLT-B). A static-array lvalue exposes its base address as
          // its value; the tuple unpack side uses the same inline-view memcpy.
          // Done locally (not via impl_copy_aggregate) because a StaticArray's
          // value type decays to a pointer, which the shared helper — relied on
          // by the pointer-based list model — must keep declining.
          lower_operand_once(C, item);
          ValueId srcAddr = kNoValue;
          auto ait = C.addr.find(item);
          if (ait != C.addr.end()) srcAddr = ait->second;
          if (srcAddr == kNoValue) {
            auto vit = C.val.find(item);
            if (vit != C.val.end()) srcAddr = vit->second;
          }
          if (srcAddr != kNoValue) {
            ::bucle::bir::Type* inlineTy = sem_to_bir_inline(C, elemSemTy);
            C.B.memcpy(fieldPtr, srcAddr, C.B.size_of_ty(inlineTy));
            // B3b-(2): the memcpy aliases every ARC leaf the array owns, so a
            // BORROWED source must have its leaves copied in — otherwise the
            // tuple and the source array both released them. An owned rvalue is
            // moved and stops being an aggregate statement temporary. Done
            // locally rather than through impl_copy_aggregate, which declines a
            // top-level StaticArray because its value type decays to a pointer.
            if (::bucle::sem::helpers::transitivelyOwnsArc(elemSemTy)) {
              if (arc_init_is_borrowed(C, item))
                aggregate_arc_op(C, fieldPtr, elemSemTy, /*copy-in=*/0);
              else
                C.consumeArcAggregateTemp(srcAddr);
            }
          }
        }
      } else if (is_inline_aggregate_elem(elemSemTy)) {
        // Inline record/tuple element: bulk aggregate copy from its address.
        lower_operand_once(C, item);
        if (!buchar_copy_aggregate(C, elemSemTy, fieldPtr,
                                                     item)) {
          // BUCHAR/1-24: the core helper resolves an address or declines, and a
          // by-value call result has none - `(make_pt(), 9)` left the element
          // unwritten and read back as zeroes, with no diagnostic. Spill the
          // struct into a temp and bulk-copy from there. Such a source is an
          // owned rvalue, so its leaves are MOVED into the tuple field and
          // nothing is copied in, which is what the core helper does for an
          // unborrowed source too.
          ValueId srcAddr = buchar_inline_aggregate_source_address(
              C, item, elemSemTy);
          if (srcAddr != kNoValue)
            C.B.memcpy(fieldPtr, srcAddr,
                       C.B.size_of_ty(sem_to_bir_inline(C, elemSemTy)));
        }
      } else {
        lower_operand_once(C, item);
        auto vit = C.val.find(item);
        if (vit != C.val.end() && vit->second != kNoValue) {
          // BUCHAR/1-23: a tuple lays its fields out with sem_to_bir_inline, so
          // the store must name the INLINE type. Naming the 64-bit value type
          // wrote eight bytes through a narrow field and past the end of a
          // narrow-only tuple; with the inline type, bir_to_llvm's truncating
          // store backstop narrows the value to the field.
          ::bucle::bir::Type* elemTy = sem_to_bir_inline(C, elemSemTy);
          // 1-11/R1: an OWNED ARC element is MOVED into the tuple's inline field —
          // the pointer is stored without a retain — so the tuple owns it and it
          // stops being a frame temporary. `("x", 10)` against `tuple[string, int]`
          // is that shape.
          //
          // BUCHAR/DYNARRAYVALUEINIT-B3b-(2): but a BORROWED element must be copied
          // in, and this moved unconditionally. `(s, 99)` stored `s`'s own pointer
          // with no retain, so the tuple and `s` both believed they owned it and
          // both released it at scope exit — one allocation, two frees. It read as
          // balanced to a heap-balance probe (allocs == frees) and survived to exit
          // in a standalone process, while under `bucle run` the second release
          // corrupted the heap the compiler itself was using.
          //
          // copyin_arc_decl_value is the one place that decides this, and the
          // record constructor's field arm already routes through it. It withdraws
          // the registration first and moves when that succeeds (1-22/DG-1-22-E:
          // the producer knows what it built, the AST shape does not), and retains
          // a `string` / deep-clones a collection otherwise.
          C.B.store_ty(elemTy, fieldPtr,
                       buchar_value_for_typed_store(
                           C, item, elemSemTy, vit->second));
        }
      }
    }
    ++idx;
    cur = next;
  }

  // BUCLE/RUNTIME-9: expose the literal as an ADDRESS-carrying owned aggregate
  // rvalue, exactly as a record construct already does (5-26). Until now a tuple
  // literal published only its struct VALUE, and every consumer that copies an
  // inline aggregate resolves its source through `C.addr` (or a source symbol's
  // slot) first: `impl_copy_aggregate`, the aggregate-assignment arm, the record
  // field arm, and the list/set staging buffers. With no address to find, each
  // fell through to a scalar struct store — which writes nothing at all for an
  // inline-aggregate FIELD (a nested tuple element was left uninitialised and its
  // leaves leaked), and which overwrites the destination's old ARC leaves without
  // releasing them on the assignment path.
  //
  // Registering the temp is the other half and is what makes the address safe to
  // publish: the literal OWNS every ARC leaf its element arm moved into it (the
  // `copyin_arc_decl_value` call above withdrew each producer's registration), so
  // an unbound literal — `g(("aa", 1))`, `l.append(("aa", 1))` — must release
  // those leaves at the statement boundary. A consumer that MOVES the literal
  // (a declaration, an assignment, an enclosing aggregate) withdraws it with
  // `consumeArcAggregateTemp`, as it already does for a record temp.
  if (::bucle::sem::helpers::transitivelyOwnsArc(semTy)) {
    // The drain dispatches through the per-type witness, which was only ever
    // ensured at an ARC-owning aggregate DECLARATION. A literal that is never
    // declared is exactly the case this registration exists for, so ensure it
    // here; emission is by-name and emit-once.
    (void)ensure_buchar_aggregate_elem_witness(C, semTy);
    C.noteArcAggregateTemp(structPtr, semTy);
  }
  C.addr[&node] = structPtr;

  // Produce the struct VALUE (load from the alloca'd pointer).
  C.val[&node] = C.B.load_ty(tupleBirTy, structPtr);
}

// ─────────────────────────────────────────────────────────────────────────────
// impl_buchar_lower_tuple_unpack
// ─────────────────────────────────────────────────────────────────────────────
void impl_buchar_lower_tuple_unpack(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& targetsField,
    const std::string& valueField) {

  const auto* valueNode = child_field(node, valueField);
  if (!valueNode) return;

  // Lower the VALUE expression.
  if (C.lowerExprCallback) C.lowerExprCallback(valueNode);

  // Determine the tuple type.
  const ::bucle::sem::Type* semTy = nullptr;
  if (C.S) {
    auto tit = C.S->resolvedType.find(valueNode);
    if (tit != C.S->resolvedType.end()) semTy = tit->second;
  }
  if (!semTy || semTy->kind != ::bucle::sem::TypeKind::Tuple) return;
  ::bucle::bir::Type* tupleBirTy = sem_to_bir(C, semTy);

  // The source tuple may be exposed either BY ADDRESS (a subscript/pop/member of
  // an inline-aggregate element stores the element address in C.addr — see
  // is_inline_aggregate_elem) or BY VALUE (a struct SSA, e.g. a plain tuple
  // variable or a function-return value). Prefer the address so an in-place
  // inline tuple element unpacks directly; otherwise materialise the struct
  // value into a temp. (LISTCONSISTENCYFIX: without this, a list/dynarray tuple
  // element — now address-exposed — would be misread as a struct value.)
  ValueId tmpPtr = kNoValue;
  auto ait = C.addr.find(valueNode);
  if (ait != C.addr.end() && ait->second != kNoValue) {
    tmpPtr = ait->second;
  } else {
    auto vit = C.val.find(valueNode);
    if (vit == C.val.end() || vit->second == kNoValue) return;
    tmpPtr = C.B.alloca_ty_hoisted(
        tupleBirTy, &C.currentFn->blocks.front(), C.allocaInsertIdx);
    C.B.store_ty(tupleBirTy, tmpPtr, vit->second);
  }

  // BUCLE/RUNTIME-9: the unpack is a copy out of the source tuple, so it answers
  // the same borrowed/owned question every other ARC copy site answers, through
  // the same classifier. A BORROWED source (`a, n = t`) keeps its leaves, so each
  // target copies one in — retain a `string`, deep-clone a collection, walk an
  // inline aggregate. An OWNED rvalue source (`a, n = ("x", 1)`, `a, n = g()`)
  // owns leaves nothing else will free, so the targets MOVE them and the temp is
  // withdrawn from the statement frame. Retaining unconditionally leaked one
  // reference per ARC element of every rvalue unpack.
  const bool srcBorrowed = arc_init_is_borrowed(C, valueNode);

  // Extract each element and store into the target's slot.
  const auto* head = child_field(node, targetsField);
  std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
  std::size_t idx = 0;
  const auto* cur = head;
  while (cur && seen.insert(cur).second) {
    const ::bucle::ast::BaseASTNode* item = nullptr;
    cur->getField("ITEM", item);
    if (!item) cur->getField("VALUE", item);
    const ::bucle::ast::BaseASTNode* next = nullptr;
    cur->getField("NEXT", next);
    if (item && idx < semTy->params.size()) {
      const auto* sym = C.S ? [&]() -> const ::bucle::sem::Symbol* {
        auto it = C.S->resolvedSymbol.find(item);
        return it != C.S->resolvedSymbol.end() ? it->second : nullptr;
      }() : nullptr;
      const auto* elemSemTy = semTy->params[idx];
      ValueId fieldPtr =
          C.B.gep_struct(tupleBirTy, tmpPtr, static_cast<unsigned>(idx));
      if (is_inline_aggregate_elem(elemSemTy)) {
        // The element is stored inline in the tuple struct; its slot holds the
        // inline aggregate buffer and the value is copied by bulk memory (a
        // load-of-pointer would read only the first word of an [N x elem] slot).
        ::bucle::bir::Type* inlineTy = sem_to_bir_inline(C, elemSemTy);
        const bool preexisting = sym && C.slots.count(sym) != 0;
        // BUCHAR/1-84: a `ref` target's slot holds the caller's address, and
        // the element is written there, not over the address.
        ValueId dstSlot = preexisting
            ? buchar_record_slot_address(C, sym, C.slots.at(sym)) : kNoValue;
        if (dstSlot == kNoValue && sym) {
          dstSlot = C.B.alloca_ty_hoisted(
              inlineTy, &C.currentFn->blocks.front(), C.allocaInsertIdx);
          C.slots[sym] = dstSlot;
        }
        if (dstSlot != kNoValue) {
          // BUCLE/RUNTIME-9 (DYNARRAYVALUEINIT-B3b-(3)): this arm was a bare
          // memcpy, so unpacking `tuple[array[string, 2], int]` left the target
          // array and the source tuple both owning the same string leaves and
          // both releasing them. The scalar arm below has applied the copy-in
          // discipline since B3b; an inline aggregate needs the same three steps
          // through its per-type witness — release the destination's old leaves
          // when the slot already held a value, bulk-copy, then copy in (or move,
          // for an owned source) the new ones.
          const bool elemOwnsArc =
              ::bucle::sem::helpers::transitivelyOwnsArc(elemSemTy);
          if (preexisting && elemOwnsArc)
            aggregate_arc_op(C, dstSlot, elemSemTy, /*destroy=*/2);
          C.B.memcpy(dstSlot, fieldPtr, C.B.size_of_ty(inlineTy));
          if (elemOwnsArc && srcBorrowed)
            aggregate_arc_op(C, dstSlot, elemSemTy, /*copy-in=*/0);
        }
      } else {
        ::bucle::bir::Type* elemTy = sem_to_bir(C, elemSemTy);
        ::bucle::bir::Type* elemSlotTy = sem_to_bir_storage(C, elemSemTy);
        const bool preexisting = sym && C.slots.count(sym) != 0;
        ValueId dstSlot = preexisting
            ? buchar_record_slot_address(C, sym, C.slots.at(sym)) : kNoValue;
        if (dstSlot == kNoValue && sym) {
          // Declaration form: allocate a new slot for the target variable.
          dstSlot = C.B.alloca_ty_hoisted(
              elemSlotTy, &C.currentFn->blocks.front(), C.allocaInsertIdx);
          C.slots[sym] = dstSlot;
        }
        if (dstSlot != kNoValue) {
          ValueId elemVal = ::bucle::lower::ops::impl_load_scalar(
              C, elemSemTy, elemTy, fieldPtr);
          // Unpacking reads the tuple's inline field into an owning target var — a
          // borrowed→owned copy, so apply the ARC copy-in discipline so the target
          // independently owns the value and its scope-exit release cannot free a
          // reference the source tuple still owns (a double-free). `string` →
          // retain (shared-immutable); a value collection → deep clone (value
          // semantics — B3b (1)). POD elements are unchanged.
          // BUCHAR/1-70: every ARC-owning kind, not only `string`/`dynarray`/
          // `list` - a `set` or `assoc` element was shared with the source tuple
          // and released by both.
          const bool elemIsArc = ::bucle::sem::helpers::isArcOwning(elemSemTy);
          // BUCLE/RUNTIME-9: only a BORROWED source is copied in. An owned rvalue
          // tuple hands its leaves over — see the classifier above.
          if (elemIsArc && srcBorrowed) {
            auto* p = C.B.typePtr(C.B.typeI8());
            if (const char* cloneFn = buchar_arc_clone_fn(elemSemTy))
              elemVal = dynarray_rt_call(C, cloneFn, p, {p}, {elemVal});
            else
              elemVal = C.B.arc_retain(elemVal);
          }
          // B3b (4): reassigning a pre-existing owning ARC target releases its old
          // value before overwriting (mirrors the `string` assignment branch); the
          // new value was already retained/cloned above, so aliasing is safe. Fresh
          // declaration-form targets have no prior value and are skipped. ARC var
          // slots are always valid-or-null (the scope-exit release relies on the
          // same invariant), so the release is safe.
          if (preexisting && elemIsArc)
            C.B.arc_release(C.B.load_ty(elemTy, dstSlot));
          ::bucle::lower::ops::impl_store_scalar(C, elemSemTy, elemTy, dstSlot,
                                                 elemVal);
        }
      }
    }
    ++idx;
    cur = next;
  }

  // BUCLE/RUNTIME-9: the targets took an owned source's leaves, so it stops being
  // a statement temporary — the aggregate form of `consumeArcTemp` on a moved
  // pointer. A no-op when the source was never registered (a call result), which
  // is the same conclusion: nothing else was going to free it.
  if (!srcBorrowed && ::bucle::sem::helpers::transitivelyOwnsArc(semTy))
    C.consumeArcAggregateTemp(tmpPtr);
}

void impl_buchar_lower_noop(Context& C, const ::bucle::ast::BaseASTNode&) {
  (void)C; // compile-time-only declaration — produces no BIR
}

// ─────────────────────────────────────────────────────────────────────────────
// impl_buchar_lower_member_expr
// Lowers the BUCHAR member surface after semantics has rejected every unknown
// member. String `.len` reuses the same representation-specific runtime helpers
// as the free `len(s)` builtin.
// ─────────────────────────────────────────────────────────────────────────────
// BUCHAR/1-18B's `.bud` vocabulary, generalized by BUCHAR/1-18C.
//
// HAND-SYNC OBLIGATION: these codes are the FORMAT's, and they are stated
// identically here, in src/compiler/backend/runtime/fragments/bucle_bud_rt.c,
// and in docs/references/architecture/bud_format_reference.md. Nothing generates
// one from another. This is the same trap - and the same answer - that the file
// mode ordinals and the BUCLE_IO_* names already carry from 1-18A.
enum {
    kBudSArray = 0x50, kBudDArray = 0x51,
    kBudList = 0x52, kBudSet = 0x53,
    kBudCoo = 0x54, kBudCsr = 0x55,
    kBudRecord = 0x60, kBudTuple = 0x61,
    kBudI8 = 0x01, kBudI16 = 0x02, kBudI32 = 0x03, kBudI64 = 0x04,
    kBudU8 = 0x05, kBudU16 = 0x06, kBudU32 = 0x07, kBudU64 = 0x08,
    kBudF64 = 0x11, kBudC128 = 0x19, kBudBool = 0x20, kBudChar = 0x21,
    kBudFixStr = 0x30, kBudStr = 0x40
};

// BUCHAR/1-18E: the language's half of the `.bud` serializer.
//
// The descriptor and the per-type witness are core's - see BudRuntimeFns in
// include/bucle/compiler/lowering/ops/lower_ops.hpp for why. All BUCHAR
// contributes is the names of its own collection entry points, so a witness
// core emits can walk a BUCHAR list, dynarray or set without core learning one
// thing about their layouts. Everything else in a BUCHAR value - scalars,
// `string[n]`, records, tuples, static arrays, and a heap `string` through the
// ARC-string adapter - core already walks unaided.
//
// The occupancy encoding is a PARAMETER rather than a constant in core: which
// slot state means occupied is BUCHAR's hash-table policy, and it is stated
// here beside the accessor that returns it.
// An empty, fully marked dynarray of `semTy`.
//
// The declaration path builds one through impl_dynarray_default_alloc with its
// declared extents; a reconstruction has no extents yet - they arrive in the
// record and the walk resizes afterwards - so this is the rank-only twin of it.
// The MARKING is the part that matters and is copied from that path exactly: an
// unmarked dynarray never releases its elements.
static ValueId emit_dynarray_marked_alloc(Context& C,
                                          const ::bucle::sem::Type* semTy) {
    if (!semTy || semTy->kind != ::bucle::sem::TypeKind::DynArray) return kNoValue;
    const ::bucle::sem::Type* elemSemTy =
        semTy->params.empty() ? nullptr : semTy->params[0];
    auto* ptrTy = C.B.typePtr(C.B.typeI8());
    auto* i64Ty = C.B.typeI64();
    const long long rank = semTy->dynArrayRank > 0 ? semTy->dynArrayRank : 1;
    ::bucle::bir::Type* elemBir =
        elemSemTy ? sem_to_bir_inline(C, elemSemTy) : C.B.typeI8();
    ValueId arr = dynarray_rt_call(C, "buchar_dynarray_new", ptrTy,
                                   {i64Ty, i64Ty},
                                   {C.B.const_i64(rank),
                                    C.B.size_of_ty(elemBir)});
    const long long elemKind = elem_arc_kind(elemSemTy);
    if (elemKind != 0) {
        const char* mfn = elemKind == 1 ? "buchar_dynarray_mark_string"
                        : elemKind == 2 ? "buchar_dynarray_mark_dynarray"
                        : elemKind == 3 ? "buchar_dynarray_mark_list"
                        : elemKind == 4 ? "buchar_dynarray_mark_set"
                                        : "buchar_dynarray_mark_assoc";
        dynarray_rt_call(C, mfn, C.B.typeVoid(), {ptrTy}, {arr});
    } else {
        mark_aggregate_elem_witness(C, arr, elemSemTy,
                                    "buchar_dynarray_mark_witness");
    }
    return arr;
}

static const ::bucle::lower::ops::BudRuntimeFns& buchar_bud_fns() {
    static const ::bucle::lower::ops::BudRuntimeFns fns = [] {
        ::bucle::lower::ops::BudRuntimeFns f;
        f.listLen      = "buchar_list_len";
        f.listElemAddr = "buchar_list_addr";
        f.listClear    = "buchar_list_clear";
        f.listReserve  = "buchar_list_reserve";
        f.listAppend   = "buchar_list_append";
        f.arrayLen      = "buchar_dynarray_len";
        f.arrayFlatAddr = "buchar_dynarray_flat_addr";
        f.arrayExtent   = "buchar_dynarray_dimension";
        f.arrayResizeNd = "buchar_dynarray_resize_nd";
        f.setLen       = "buchar_set_len";
        f.setCapacity  = "buchar_set_capacity";
        f.setSlotState = "buchar_set_slot_state";
        f.setSlotKey   = "buchar_set_slot_key";
        f.setAdd       = "buchar_set_add";
        f.setClear     = "buchar_set_clear";
        f.setOccupiedState = 1;
        // BUCHAR/1-36. `put` and not `insert`: the format admits a repeated
        // key and says the last wins, while `buchar_assoc_insert` is strict
        // and aborts the process on one.
        f.mapLen       = "buchar_assoc_len";
        f.mapCapacity  = "buchar_assoc_capacity";
        f.mapSlotState = "buchar_assoc_slot_state";
        f.mapSlotKey   = "buchar_assoc_slot_key";
        f.mapSlotValue = "buchar_assoc_slot_value";
        f.mapPut       = "buchar_assoc_put";
        f.mapClear     = "buchar_assoc_clear";
        f.mapReserve   = "buchar_assoc_reserve";
        f.mapOccupiedState = 1;
        // The one callback. Making a collection is `new` PLUS marking its
        // element's ARC discipline, and that dispatch is BUCHAR's - a list
        // built without it appends strings it will never release.
        f.makeEmpty = [](::bucle::lower::LoweringContext& base,
                         const ::bucle::sem::Type* collectionTy) -> ValueId {
            Context& C = static_cast<Context&>(base);
            if (!collectionTy) return kNoValue;
            switch (collectionTy->kind) {
              case ::bucle::sem::TypeKind::List:
                return emit_list_default_alloc(C, collectionTy);
              case ::bucle::sem::TypeKind::HashSet:
                return emit_set_default_alloc(C, collectionTy);
              case ::bucle::sem::TypeKind::DynArray:
                return emit_dynarray_marked_alloc(C, collectionTy);
              case ::bucle::sem::TypeKind::HashMap:
                return emit_assoc_default_alloc(C, collectionTy);
              default:
                return kNoValue;
            }
        };
        // The second callback, and the last. A set key is built in a staging
        // slot because it must be complete before it can be hashed, and
        // `set_add` copies it in - so the staging slot's own reference has to
        // go. Which release that is depends on the shape: a top-level heap
        // handle is a pointer, an inline aggregate is the per-type ARC witness
        // that already exists for scope exit.
        f.destroyValue = [](::bucle::lower::LoweringContext& base,
                            const ::bucle::sem::Type* ty, ValueId slot) {
            Context& C = static_cast<Context&>(base);
            if (!ty || slot == kNoValue) return;
            if (!::bucle::sem::helpers::transitivelyOwnsArc(ty)) return;
            if (::bucle::sem::helpers::isArcOwning(ty)) {
                auto* ptrTy = C.B.typePtr(C.B.typeI8());
                C.B.arc_release(C.B.load_ty(ptrTy, slot));
                return;
            }
            aggregate_arc_op(C, slot, ty, 2 /* destroy */);
        };
        return f;
    }();
    return fns;
}


// Everything the container needs to know about one BUCHAR value, as neutral
// values: a storage code, an element code, a width, a rank, two extent vectors,
// up to three component runs, and - for the reverse direction - the language's
// own reshape thunk.
//
// BUCLE's runtime learns no BUCHAR layout, and this struct is where that
// boundary is actually kept: everything below is obtained through BUCHAR's own
// collection entry points and handed across as integers and addresses.
struct BucharBudBlock {
    bool     isStatic = false;
    bool     isCoo = false;
    bool     isCsr = false;
    long long storage = 0;
    long long elemCode = 0;
    long long rank = 1;
    ValueId  elemSize = kNoValue;
    ValueId  declaredBuf = kNoValue;   // [rank x i64], the schema's extents
    ValueId  shapeBuf = kNoValue;      // [rank x i64], the actual ones
    ValueId  handle = kNoValue;        // the ARC handle, for a heap collection
    ValueId  values = kNoValue;        // the value run, for a dense value
    ValueId  count = kNoValue;
    ValueId  index0 = kNoValue;
    ValueId  index0Count = kNoValue;
    ValueId  index1 = kNoValue;
    ValueId  index1Count = kNoValue;
    ValueId  reshape = kNoValue;       // the thunk a reconstruction calls back
    // BUCHAR/1-18E: the value's TYPE, as the descriptor block the container
    // parses. It replaces the storage/element/rank/extent scalars the four
    // entry points used to be told separately - those are now derived from this
    // on the runtime side, so a file's schema and a destination's are described
    // to the container in one vocabulary instead of two.
    ValueId  descriptor = kNoValue;
    long long descriptorBytes = 0;
};

// Describe one value for the container. Returns false when the value is one the
// semantic layer already refused, in which case nothing is emitted.
//
// One function for five call sites - savebin, loadbin, binwriter.append,
// binreader.next and binreader.at - because the alternative is five copies of
// the element-code table above, and a table that exists five times is a table
// that will eventually disagree with itself.
//
// `needShape` fills the ACTUAL extents, which a write needs and a read does not:
// a read takes its extents from the file, so asking the destination for its
// current ones would emit a run of dimension calls whose results nothing reads.
// BUCHAR/1-18E: `savebin` / `loadbin` over a walked value.
//
// THE READ DIRECTION RECONSTRUCTS INTO A TEMPORARY, NEVER INTO THE DESTINATION,
// and that is what keeps reader obligation 9 - "a failed load leaves its
// destination as it found it" - true for a payload that is streamed rather than
// buffered. A walked payload's checksum can only be verified after the walk has
// already built the value, so the value it builds must be one nothing else can
// see yet. On success the temporary is MOVED into the destination: the
// destination's own contents are released first, and the bytes are copied
// shallowly, so every ARC leaf the walk installed at +1 transfers ownership
// exactly once. On failure the temporary is destroyed through the type's own
// ARC witness, which frees precisely the leaves the walk had managed to build.
//
// The temporary is zeroed before the walk for the same reason a list element's
// staging slot is: the witness installs a string or a collection by releasing
// what the slot held, so a slot holding stack garbage would release a garbage
// pointer on the very first field.
//
// Returns false when the value is one semantics already refused.
static bool buchar_bud_lower_walked_snapshot(
        Context& C, const ::bucle::ast::BaseASTNode& node, ValueId path,
        const ::bucle::ast::BaseASTNode* operand,
        const ::bucle::sem::Type* valueTy, bool isSave) {
    auto* ptrTy = C.B.typePtr(C.B.typeI8());
    auto* i64Ty = C.B.typeI64();

    std::string descriptorBytes;
    if (!::bucle::lower::ops::impl_bud_descriptor_block(valueTy, descriptorBytes))
        return false;
    const std::string witness =
        ::bucle::lower::ops::impl_ensure_bud_witness(C, valueTy, buchar_bud_fns());
    if (witness.empty()) return false;

    ValueId descriptor = ::bucle::lower::ops::impl_bud_descriptor_addr(
        C, descriptorBytes);
    auto* witnessFnTy = C.B.typeFnV(C.B.typeVoid(), {i64Ty, ptrTy, ptrTy});
    ValueId witnessAddr = C.B.fn_addr(witness, C.B.typePtr(witnessFnTy));

    // The value's STORAGE. BUCHAR/1-24 settled the order this resolves in -
    // exposed address, then symbol slot - and a walked snapshot needs storage
    // rather than a value in both directions: the writer reads fields out of it
    // and the reader writes them back.
    ValueId slot = buchar_aggregate_lvalue_address(C, operand);
    if (slot == kNoValue) return false;

    if (isSave) {
        C.val[&node] = dynarray_rt_call(
            C, "bucle_bud_save_walk", i64Ty,
            {ptrTy, ptrTy, i64Ty, ptrTy, ptrTy},
            {path, descriptor, C.B.const_i64(
                 static_cast<long long>(descriptorBytes.size())),
             slot, witnessAddr});
        return true;
    }

    ::bucle::bir::Type* storageTy = sem_to_bir_inline(C, valueTy);
    ValueId temp = C.B.alloca_ty_hoisted(storageTy,
                                         &C.currentFn->blocks.front(),
                                         C.allocaInsertIdx);
    // Zeroed AT THE CALL, not hoisted into the entry block: a `loadbin` inside a
    // loop reuses one temporary, and a hoisted zero-fill would leave the second
    // iteration's walk releasing the first iteration's leaves.
    C.B.memset(temp, C.B.const_int(C.B.typeI8(), 0), C.B.size_of_ty(storageTy));

    ValueId status = dynarray_rt_call(
        C, "bucle_bud_load_walk", i64Ty,
        {ptrTy, ptrTy, i64Ty, ptrTy, ptrTy},
        {path, descriptor, C.B.const_i64(
             static_cast<long long>(descriptorBytes.size())),
         temp, witnessAddr});

    ValueId statusSlot = C.B.alloca_ty_hoisted(i64Ty,
                                               &C.currentFn->blocks.front(),
                                               C.allocaInsertIdx);
    C.B.store_ty(i64Ty, statusSlot, status);

    // Block names are unique per call site. Two `loadbin` calls in one function
    // would otherwise name the same three blocks twice, and the second set
    // silently reuses the first - which surfaces as an LLVM dominance failure
    // somewhere else entirely, on whatever value the merged control flow
    // stranded.
    static long long walkedLoadSeq = 0;
    const std::string sfx = "_" + std::to_string(walkedLoadSeq++);
    const std::string commitBB = "bud_commit" + sfx;
    const std::string discardBB = "bud_discard" + sfx;
    const std::string joinBB = "bud_join" + sfx;

    auto* fn = C.currentFn;
    ValueId ok = C.B.icmp_i64(::bucle::bir::ICmpPred::EQ, status,
                              C.B.const_i64(0));
    C.B.cond_br(ok, commitBB, discardBB);

    const bool ownsArc = ::bucle::sem::helpers::transitivelyOwnsArc(valueTy);
    const bool topLevelArc = ::bucle::sem::helpers::isArcOwning(valueTy);

    // Release one slot's ARC content, whatever shape it is: a top-level heap
    // handle is a pointer to release, and an inline aggregate goes through the
    // per-type witness that already exists for scope exit.
    auto releaseSlot = [&](ValueId at) {
        if (!ownsArc) return;
        if (topLevelArc) C.B.arc_release(C.B.load_ty(ptrTy, at));
        else aggregate_arc_op(C, at, valueTy, 2 /* destroy */);
    };

    (void)C.B.createBlock(*fn, commitBB);
    releaseSlot(slot);
    C.B.memcpy(slot, temp, C.B.size_of_ty(storageTy));
    C.B.br(joinBB);

    (void)C.B.createBlock(*fn, discardBB);
    releaseSlot(temp);
    C.B.br(joinBB);

    (void)C.B.createBlock(*fn, joinBB);
    C.val[&node] = C.B.load_ty(i64Ty, statusSlot);
    return true;
}

// BUCHAR/1-18E: `binwriter.append` / `binreader.next` / `binreader.read` over a
// walked record.
//
// The read arms reconstruct into a TEMPORARY and commit on success, for the
// reason the snapshot loader does: a walked payload's checksum is verified only
// after the walk has built the value, so the value it builds must be one
// nothing else can see yet.
static void buchar_bud_lower_walked_stream(
        Context& C, const ::bucle::ast::BaseASTNode& node, ValueId handle,
        const ::bucle::ast::BaseASTNode* operand,
        const ::bucle::sem::Type* recTy, ValueId recordIndex,
        bool isAppend, bool isNext) {
    auto* ptrTy = C.B.typePtr(C.B.typeI8());
    auto* i64Ty = C.B.typeI64();

    std::string descriptorBytes;
    if (!::bucle::lower::ops::impl_bud_descriptor_block(recTy, descriptorBytes))
        return;
    const std::string witness =
        ::bucle::lower::ops::impl_ensure_bud_witness(C, recTy, buchar_bud_fns());
    if (witness.empty()) return;

    ValueId descriptor =
        ::bucle::lower::ops::impl_bud_descriptor_addr(C, descriptorBytes);
    ValueId dbytes =
        C.B.const_i64(static_cast<long long>(descriptorBytes.size()));
    auto* witnessFnTy = C.B.typeFnV(C.B.typeVoid(), {i64Ty, ptrTy, ptrTy});
    ValueId witnessAddr = C.B.fn_addr(witness, C.B.typePtr(witnessFnTy));

    if (isAppend) {
        ValueId slot = buchar_aggregate_lvalue_address(C, operand);
        if (slot == kNoValue) return;
        C.val[&node] = dynarray_rt_call(
            C, "bucle_bud_writer_append_walk", i64Ty,
            {ptrTy, ptrTy, i64Ty, ptrTy, ptrTy},
            {handle, descriptor, dbytes, slot, witnessAddr});
        return;
    }

    ValueId destination = buchar_aggregate_lvalue_address(C, operand);
    if (destination == kNoValue) return;

    ::bucle::bir::Type* storageTy = sem_to_bir_inline(C, recTy);
    ValueId temp = C.B.alloca_ty_hoisted(storageTy,
                                         &C.currentFn->blocks.front(),
                                         C.allocaInsertIdx);
    C.B.memset(temp, C.B.const_int(C.B.typeI8(), 0), C.B.size_of_ty(storageTy));

    ValueId result = isNext
        ? dynarray_rt_call(C, "bucle_bud_reader_next_walk", i64Ty,
                           {ptrTy, ptrTy, i64Ty, ptrTy, ptrTy},
                           {handle, descriptor, dbytes, temp, witnessAddr})
        : dynarray_rt_call(C, "bucle_bud_reader_at_walk", i64Ty,
                           {ptrTy, i64Ty, ptrTy, i64Ty, ptrTy, ptrTy},
                           {handle, recordIndex, descriptor, dbytes, temp,
                            witnessAddr});

    // `next` answers 1/0 and `read` answers a status, so "did it work" is the
    // opposite comparison on the two - which is why the commit test is derived
    // here rather than shared with the snapshot loader.
    ValueId resultSlot = C.B.alloca_ty_hoisted(i64Ty,
                                               &C.currentFn->blocks.front(),
                                               C.allocaInsertIdx);
    C.B.store_ty(i64Ty, resultSlot, result);
    ValueId ok = isNext
        ? C.B.icmp_i64(::bucle::bir::ICmpPred::NE, result, C.B.const_i64(0))
        : C.B.icmp_i64(::bucle::bir::ICmpPred::EQ, result, C.B.const_i64(0));

    static long long walkedStreamSeq = 0;
    const std::string sfx = "_" + std::to_string(walkedStreamSeq++);
    const std::string commitBB = "bud_scommit" + sfx;
    const std::string discardBB = "bud_sdiscard" + sfx;
    const std::string joinBB = "bud_sjoin" + sfx;
    auto* fn = C.currentFn;
    C.B.cond_br(ok, commitBB, discardBB);

    const bool ownsArc = ::bucle::sem::helpers::transitivelyOwnsArc(recTy);
    const bool topLevelArc = ::bucle::sem::helpers::isArcOwning(recTy);
    auto releaseSlot = [&](ValueId at) {
        if (!ownsArc) return;
        if (topLevelArc) C.B.arc_release(C.B.load_ty(ptrTy, at));
        else aggregate_arc_op(C, at, recTy, 2 /* destroy */);
    };

    (void)C.B.createBlock(*fn, commitBB);
    releaseSlot(destination);
    C.B.memcpy(destination, temp, C.B.size_of_ty(storageTy));
    C.B.br(joinBB);

    (void)C.B.createBlock(*fn, discardBB);
    releaseSlot(temp);
    C.B.br(joinBB);

    (void)C.B.createBlock(*fn, joinBB);
    ValueId back = C.B.load_ty(i64Ty, resultSlot);
    // `next` is spelled `bool` at the surface and BUCHAR's bool is an i1.
    C.val[&node] = isNext
        ? C.B.icmp_i64(::bucle::bir::ICmpPred::NE, back, C.B.const_i64(0))
        : back;
}

// BUCHAR/1-18E: does this type take the BULK path or the WALK?
//
// The same test the container applies to a parsed descriptor, asked here
// instead, because the compiler selects the entry point: a dense or sparse
// storage class over a scalar whose in-memory width is its encoded width moves
// as one run, and everything else is walked. Asking it in two places is not a
// duplication to remove - the runtime still refuses a descriptor that reaches
// the wrong entry point, which is what makes a disagreement a diagnosed call
// error rather than a corrupt file.
//
// The STORAGE half is this language's - which of its collections are laid out
// as one run - and the ELEMENT half is the format's, so BUCHAR/1-18F stopped
// restating the second here. A scalar qualifies exactly when its canonical
// encoded width is its in-memory width, and that comparison belongs where the
// widths are defined. The list this used to carry excluded `char` for a reason
// no BUCHAR program can reach - `char` is not a BUCHAR type - so nothing in
// this language could have caught the copy drifting from the original.
static bool buchar_bud_is_bulk(const ::bucle::sem::Type* ty) {
    using K = ::bucle::sem::TypeKind;
    if (!ty) return false;
    if (ty->kind != K::StaticArray && ty->kind != K::DynArray
        && ty->kind != K::SparseArray && ty->kind != K::SparseMatrix)
        return false;
    const ::bucle::sem::Type* elem = ty->params.empty() ? nullptr : ty->params[0];
    return ::bucle::lower::ops::impl_bud_scalar_is_dense(elem);
}

// The value's type, however it is spelled at the call site.
static const ::bucle::sem::Type* buchar_bud_value_type(
    Context& C, const ::bucle::ast::BaseASTNode* operand) {
    if (!operand || !C.S) return nullptr;
    auto tit = C.S->resolvedType.find(operand);
    if (tit != C.S->resolvedType.end() && tit->second) return tit->second;
    auto sit = C.S->resolvedSymbol.find(operand);
    if (sit != C.S->resolvedSymbol.end() && sit->second)
        return sit->second->declaredType;
    return nullptr;
}

// The element code for one scalar, and the ONE authority for that table.
//
// Extracted by BUCHAR/1-18G because the text row shape needs the same answer
// per COLUMN that the whole-value paths need per ELEMENT, and a second copy of
// this switch is exactly the drift the `.bud` node codes are pinned against.
//
// A narrow integer's WIDTH decides it, not its kind: BUCHAR spells uint8 as a
// Longword of intWidth 8, so keying on the kind alone would write four bytes
// per element and describe them as one. BUCHAR/1-31 extended that to `Integer`,
// which is width-parameterised too - int8 is an Integer of intWidth 8 - after
// keying on the kind alone described one stored byte as eight and refused the
// value at its own save.
static bool buchar_bud_scalar_code(const ::bucle::sem::Type* elemTy,
                                   long long& code) {
    if (!elemTy) return false;
    switch (elemTy->kind) {
      case ::bucle::sem::TypeKind::Real:        code = kBudF64; return true;
      case ::bucle::sem::TypeKind::Complex:     code = kBudC128; return true;
      case ::bucle::sem::TypeKind::Boolean:     code = kBudBool; return true;
      case ::bucle::sem::TypeKind::Char:        code = kBudChar; return true;
      // BUCHAR/1-18G: the two string spellings, which the `.bud` container has
      // always carried through its walked path and which the text substrate now
      // carries too. Their codes are that table's own, not new ones.
      case ::bucle::sem::TypeKind::String:      code = kBudStr; return true;
      case ::bucle::sem::TypeKind::FixedString: code = kBudFixStr; return true;
      case ::bucle::sem::TypeKind::Integer:
      case ::bucle::sem::TypeKind::Byte:
      case ::bucle::sem::TypeKind::Shortint:
      case ::bucle::sem::TypeKind::Word:
      case ::bucle::sem::TypeKind::Longword: {
        const long long bits = elemTy->intWidth > 0 ? elemTy->intWidth : 64;
        const bool signedKind =
            (elemTy->kind == ::bucle::sem::TypeKind::Integer
             || elemTy->kind == ::bucle::sem::TypeKind::Shortint
             || elemTy->kind == ::bucle::sem::TypeKind::Byte);
        if (bits == 8)       code = signedKind ? kBudI8  : kBudU8;
        else if (bits == 16) code = signedKind ? kBudI16 : kBudU16;
        else if (bits == 32) code = signedKind ? kBudI32 : kBudU32;
        else                 code = signedKind ? kBudI64 : kBudU64;
        return true;
      }
      default: return false;
    }
}

static bool buchar_bud_describe_value(Context& C,
                                      const ::bucle::ast::BaseASTNode* operand,
                                      bool needShape,
                                      BucharBudBlock& out) {
    if (!operand) return false;
    auto* ptrTy = C.B.typePtr(C.B.typeI8());
    auto* i64Ty = C.B.typeI64();

    const ::bucle::sem::Type* valueTy = nullptr;
    {
        auto tit = C.S->resolvedType.find(operand);
        if (tit != C.S->resolvedType.end()) valueTy = tit->second;
        if (!valueTy) {
            auto sit = C.S->resolvedSymbol.find(operand);
            if (sit != C.S->resolvedSymbol.end() && sit->second)
                valueTy = sit->second->declaredType;
        }
    }
    if (!valueTy) return false;

    // BUCHAR/1-18E: the descriptor block, built from the type and emitted as a
    // private constant. Built FIRST, because it is the one description every
    // entry point now takes and because a type whose tree exceeds the
    // container's ceilings is refused here rather than at the call.
    {
        std::string block;
        if (!::bucle::lower::ops::impl_bud_descriptor_block(valueTy, block))
            return false;
        out.descriptor = ::bucle::lower::ops::impl_bud_descriptor_addr(C, block);
        out.descriptorBytes = static_cast<long long>(block.size());
    }

    const ::bucle::sem::Type* elemTy =
        valueTy->params.empty() ? nullptr : valueTy->params[0];
    if (!elemTy) return false;
    if (!buchar_bud_scalar_code(elemTy, out.elemCode))
        return false;           // semantics refused it; emit nothing

    out.isStatic = (valueTy->kind == ::bucle::sem::TypeKind::StaticArray);
    out.isCoo = (valueTy->kind == ::bucle::sem::TypeKind::SparseArray);
    out.isCsr = (valueTy->kind == ::bucle::sem::TypeKind::SparseMatrix);
    out.storage = out.isCoo    ? kBudCoo
                : out.isCsr    ? kBudCsr
                : out.isStatic ? kBudSArray
                               : kBudDArray;

    // The rank, and the DECLARED extents.
    //
    // The two dense storage classes differ here and the difference is the whole
    // of why they are two codes. A compile-time-shaped array guarantees its
    // extents for the life of the value, so they are the schema and a file that
    // disagrees is refused. A heap collection does not - its declared size is an
    // initial extent, it can be resized, and its type is compatible with another
    // of the same rank whatever its extents - so its extents are DYNAMIC and
    // travel with the record. Writing the declared size into the schema there
    // would refuse a legitimately resized value.
    std::vector<long long> declared;
    if (out.isStatic) {
        declared.assign(valueTy->arrayDims.begin(), valueTy->arrayDims.end());
        if (declared.empty()) declared.push_back(0);
        out.rank = static_cast<long long>(declared.size());
    } else if (out.isCsr) {
        // CSR is rank 2 by construction; its dimensions are runtime state.
        out.rank = 2;
        declared.assign(2, 0);
    } else {
        out.rank = valueTy->dynArrayRank > 0 ? valueTy->dynArrayRank : 1;
        declared.assign(static_cast<std::size_t>(out.rank), 0);
    }

    ::bucle::bir::Type* elemBir = sem_to_bir_inline(C, elemTy);
    out.elemSize = C.B.size_of_ty(elemBir);

    // declared[] and shape[], as two int64 runs in the frame. Hoisted, so they
    // precede every use however the surrounding statement is arranged.
    out.declaredBuf = C.B.alloca_array_const(
        i64Ty, out.rank, &C.currentFn->blocks.front(), C.allocaInsertIdx);
    out.shapeBuf = C.B.alloca_array_const(
        i64Ty, out.rank, &C.currentFn->blocks.front(), C.allocaInsertIdx);
    for (long long axis = 0; axis < out.rank; ++axis) {
        C.B.store_ty(i64Ty,
                     C.B.gep(i64Ty, out.declaredBuf, C.B.const_i64(axis)),
                     C.B.const_i64(declared[static_cast<std::size_t>(axis)]));
    }

    out.index0 = C.B.ptr_null(ptrTy);
    out.index1 = C.B.ptr_null(ptrTy);
    out.index0Count = C.B.const_i64(0);
    out.index1Count = C.B.const_i64(0);
    out.reshape = C.B.ptr_null(ptrTy);

    if (out.isCoo || out.isCsr) {
        // The two sparse storage classes, whose payload is component blocks
        // rather than one contiguous run. Their extents are runtime state
        // exactly as a heap array's are, so they are always dynamic and a read
        // always goes through a thunk - which makes them simpler than the dense
        // pair rather than harder: there is no fixed-extent arm to get wrong.
        out.handle = load_dynarray_ptr(C, operand);
        if (out.handle == kNoValue) return false;

        const char* extentFn = out.isCoo ? "buchar_sparsearray_extent"
                                         : "buchar_sparsematrix_extent";
        const char* nnzFn = out.isCoo ? "buchar_sparsearray_nnz"
                                      : "buchar_sparsematrix_nnz";
        if (needShape) {
            for (long long axis = 0; axis < out.rank; ++axis) {
                ValueId extent = dynarray_rt_call(
                    C, extentFn, i64Ty, {ptrTy, i64Ty},
                    {out.handle, C.B.const_i64(axis)});
                C.B.store_ty(i64Ty,
                             C.B.gep(i64Ty, out.shapeBuf, C.B.const_i64(axis)),
                             extent);
            }
        }
        ValueId nnz = dynarray_rt_call(C, nnzFn, i64Ty, {ptrTy}, {out.handle});
        out.count = nnz;

        if (needShape) {
            // COO carries one index block of nnz * rank coordinates; CSR carries
            // two, rows + 1 offsets and nnz column indices. The counts are
            // computed here because the container is told the sizes rather than
            // deriving them from a storage class it would then have to
            // understand twice.
            if (out.isCoo) {
                out.index0 = dynarray_rt_call(C, "buchar_bud_sparsearray_coords",
                                              ptrTy, {ptrTy}, {out.handle});
                out.values = dynarray_rt_call(C, "buchar_bud_sparsearray_values",
                                              ptrTy, {ptrTy}, {out.handle});
                out.index0Count = C.B.mul_i64(nnz, C.B.const_i64(out.rank));
            } else {
                out.index0 = dynarray_rt_call(
                    C, "buchar_bud_sparsematrix_row_offsets", ptrTy,
                    {ptrTy}, {out.handle});
                out.index1 = dynarray_rt_call(
                    C, "buchar_bud_sparsematrix_col_indices", ptrTy,
                    {ptrTy}, {out.handle});
                out.values = dynarray_rt_call(
                    C, "buchar_bud_sparsematrix_values", ptrTy,
                    {ptrTy}, {out.handle});
                ValueId rows = dynarray_rt_call(
                    C, extentFn, i64Ty, {ptrTy, i64Ty},
                    {out.handle, C.B.const_i64(0)});
                out.index0Count = C.B.add_i64(rows, C.B.const_i64(1));
                out.index1Count = nnz;
            }
        }

        ::bucle::bir::Type* sparseFnTy = C.B.typeFnV(
            i64Ty, {ptrTy, ptrTy, i64Ty, i64Ty, i64Ty, i64Ty, ptrTy, ptrTy,
                    ptrTy});
        out.reshape = C.B.fn_addr(
            out.isCoo ? "buchar_bud_reshape_sparsearray"
                      : "buchar_bud_reshape_sparsematrix",
            C.B.typePtr(sparseFnTy));
        return true;
    }

    if (out.isStatic) {
        // Value storage: the address is the operand's own and the extents are
        // known here, so the shape run is constant too. There is no thunk,
        // because there is nothing to resize - obligation 7 has already proved
        // the file's extents equal to these.
        lower_operand_once(C, operand);
        auto ait = C.addr.find(operand);
        if (ait != C.addr.end()) out.values = ait->second;
        if (out.values == kNoValue) {
            auto sit = C.S->resolvedSymbol.find(operand);
            if (sit != C.S->resolvedSymbol.end() && sit->second) {
                auto slotIt = C.slots.find(sit->second);
                if (slotIt != C.slots.end()) out.values = slotIt->second;
            }
        }
        if (out.values == kNoValue) return false;
        long long total = 1;
        for (long long axis = 0; axis < out.rank; ++axis) {
            const long long extent = declared[static_cast<std::size_t>(axis)];
            total *= extent;
            C.B.store_ty(i64Ty,
                         C.B.gep(i64Ty, out.shapeBuf, C.B.const_i64(axis)),
                         C.B.const_i64(extent));
        }
        out.count = C.B.const_i64(total);
        return true;
    }

    // A heap collection: the buffer is what moves and the handle never does.
    out.handle = load_dynarray_ptr(C, operand);
    if (out.handle == kNoValue) return false;
    if (needShape) {
        for (long long axis = 0; axis < out.rank; ++axis) {
            ValueId extent = dynarray_rt_call(
                C, "buchar_dynarray_dimension", i64Ty, {ptrTy, i64Ty},
                {out.handle, C.B.const_i64(axis)});
            C.B.store_ty(i64Ty,
                         C.B.gep(i64Ty, out.shapeBuf, C.B.const_i64(axis)),
                         extent);
        }
    }
    out.count = dynarray_rt_call(C, "buchar_dynarray_len", i64Ty,
                                 {ptrTy}, {out.handle});
    out.values = dynarray_rt_call(C, "buchar_dynarray_flat_addr", ptrTy,
                                  {ptrTy, i64Ty},
                                  {out.handle, C.B.const_i64(0)});
    ::bucle::bir::Type* reshapeFnTy = C.B.typeFnV(
        i64Ty, {ptrTy, ptrTy, i64Ty, i64Ty, i64Ty, i64Ty, ptrTy, ptrTy, ptrTy});
    out.reshape = C.B.fn_addr("buchar_bud_reshape_dynarray",
                              C.B.typePtr(reshapeFnTy));
    return true;
}

// BUCHAR/1-18G - one streamed text row whose columns each have their own type
// (DG-1-18G-B). Emits the two run-time tables `bucle_text_reader_row` takes and
// answers false when the destination is not a record this lowering can describe.
//
// TWO TABLES RATHER THAN ONE, and the split is where the layout authority sits.
// The {class, width} pairs are compile-time constants, so they could have been
// a private global; the ADDRESSES cannot be, because a field's offset is the
// backend's answer and asking for it here would make this file a second
// authority on the record's layout. `gep_struct` asks the backend instead, once
// per column, and the runtime is handed pointers it never has to interpret.
static bool buchar_text_row_columns(Context& C,
                                    const ::bucle::ast::BaseASTNode* operand,
                                    const ::bucle::sem::Type* recTy,
                                    ValueId& columns, ValueId& slots,
                                    long long& ncols) {
    columns = kNoValue;
    slots = kNoValue;
    ncols = 0;
    if (!operand || !recTy || !C.currentFn) return false;
    if (recTy->kind != ::bucle::sem::TypeKind::Record) return false;
    if (recTy->fieldTypes.empty()) return false;

    ValueId base = buchar_aggregate_lvalue_address(C, operand);
    if (base == kNoValue) return false;

    auto* i64Ty = C.B.typeI64();
    auto* ptrTy = C.B.typePtr(C.B.typeI8());
    ::bucle::bir::Type* recBirTy = sem_to_bir_inline(C, recTy);

    ncols = static_cast<long long>(recTy->fieldTypes.size());
    columns = C.B.alloca_array_const(i64Ty, ncols * 2,
                                     &C.currentFn->blocks.front(),
                                     C.allocaInsertIdx);
    slots = C.B.alloca_array_const(ptrTy, ncols,
                                   &C.currentFn->blocks.front(),
                                   C.allocaInsertIdx);

    for (long long i = 0; i < ncols; ++i) {
        const ::bucle::sem::Type* fieldTy =
            recTy->fieldTypes[static_cast<std::size_t>(i)];
        long long code = 0;
        if (!buchar_bud_scalar_code(fieldTy, code)) return false;
        // The field's STORAGE width, which is what the runtime strides and -
        // for a `string[N]` - what it recovers the declared capacity from.
        ValueId width = C.B.size_of_ty(sem_to_bir_inline(C, fieldTy));
        C.B.store_ty(i64Ty, C.B.gep(i64Ty, columns, C.B.const_i64(i * 2)),
                     C.B.const_i64(code));
        C.B.store_ty(i64Ty, C.B.gep(i64Ty, columns, C.B.const_i64(i * 2 + 1)),
                     width);
        C.B.store_ty(ptrTy, C.B.gep(ptrTy, slots, C.B.const_i64(i)),
                     C.B.gep_struct(recBirTy, base, static_cast<unsigned>(i)));
    }
    return true;
}

// The `ref`-unwrapped operand a transfer actually names.
static const ::bucle::ast::BaseASTNode* buchar_bud_operand(
    const ::bucle::ast::BaseASTNode* arg) {
    if (arg && node_type_is(*arg, "RefExprASTNode")) {
        const ::bucle::ast::BaseASTNode* inner = nullptr;
        arg->getField("OPERAND", inner);
        if (inner) return inner;
    }
    return arg;
}

// BUCHAR/1-18D - the folded delimiter, and the digit count.
//
// The delimiter ordinal was validated AND folded by hook_buchar_io_call_type,
// so it arrives as a constant rather than as a second copy of the vocabulary
// living here - the same discipline `open`'s mode and `binwriter`'s take. An
// absent argument is whitespace, which is ordinal 0.
static ValueId buchar_text_delim(Context& C,
                                 const std::vector<const ::bucle::ast::BaseASTNode*>& args,
                                 std::size_t at) {
    if (!C.S || args.size() <= at) return C.B.const_i64(0);
    auto it = C.S->constValue.find(args[at]);
    if (it == C.S->constValue.end()
        || it->second.kind != ::bucle::sem::ConstValue::Kind::Int)
        return C.B.const_i64(0);          // semantics already reported it
    return C.B.const_i64(it->second.intValue);
}

// BUCHAR/1-95 (DG-1-95-D) - the readers' comment prefix, folded by semantics
// to a string constant on the argument, as a C string. Absent - or anything
// semantics refused - is a null pointer, which the runtime reads as `#`.
static ValueId buchar_text_comment(Context& C,
                                   const std::vector<const ::bucle::ast::BaseASTNode*>& args,
                                   std::size_t at) {
    auto* ptrTy = C.B.typePtr(C.B.typeI8());
    if (!C.S || args.size() <= at) return C.B.ptr_null(ptrTy);
    auto it = C.S->constValue.find(args[at]);
    if (it == C.S->constValue.end()
        || it->second.kind != ::bucle::sem::ConstValue::Kind::String
        || it->second.stringValue.empty())
        return C.B.ptr_null(ptrTy);
    return C.B.const_cstr(it->second.stringValue.c_str());
}

// The digit count, which is NOT folded: it is an ordinary integer expression,
// because unlike a delimiter it selects no behaviour the compiler has to know.
// Zero means unspecified, and the runtime reads that as its seventeen-digit
// default (DG-1-18-K3).
static ValueId buchar_text_digits(Context& C,
                                  const std::vector<const ::bucle::ast::BaseASTNode*>& args,
                                  std::size_t at) {
    if (args.size() <= at) return C.B.const_i64(0);
    lower_operand_once(C, args[at]);
    auto it = C.val.find(args[at]);
    if (it == C.val.end() || it->second == kNoValue) return C.B.const_i64(0);
    return it->second;
}

// BUCHAR/1-37's (data, length) view, defined with the string kernels far below
// and needed here by the text cell. Declared rather than moved: it belongs
// beside the kernels that made it, and 1-18G is its second caller rather than
// its owner.
static bool buchar_string_byte_view(Context& C,
                                    const ::bucle::ast::BaseASTNode* srcNode,
                                    const ::bucle::sem::Type* srcTy,
                                    ValueId& data, ValueId& length);

// BUCHAR/1-88's byte read of a string value in hand, defined beside the same
// kernels; the record-field subscript arm is its second caller.
static ValueId buchar_string_value_byte_read(
    Context& C,
    const ::bucle::sem::Type* srcTy,
    ValueId value,
    const ::bucle::ast::BaseASTNode* indexNode);

// One `textwriter.append` cell, dispatched on the argument's own type.
//
// Two entry points rather than one taking a class code, because the caller
// already knows which it holds: widening an integer to a double here would
// print 3 as "3" only by accident of `%g`'s formatting, and a 64-bit integer
// past 2^53 would print wrong outright.
//
// A narrow integer is widened first. The extension's signedness comes from the
// TYPE and not from the value, and the signed set is the one
// buchar_bud_describe_value already uses - `byte` and `shortint` are BUCHAR's
// signed narrow kinds, `word` and `longword` its unsigned ones.
static void buchar_text_append_cell(Context& C,
                                    ValueId handle,
                                    const ::bucle::ast::BaseASTNode* arg) {
    using K = ::bucle::sem::TypeKind;
    auto* ptrTy = C.B.typePtr(C.B.typeI8());
    auto* i64Ty = C.B.typeI64();
    auto* f64Ty = C.B.typeF64();
    auto* voidTy = C.B.typeVoid();

    lower_operand_once(C, arg);
    auto vit = C.val.find(arg);
    if (vit == C.val.end() || vit->second == kNoValue) return;
    ValueId value = vit->second;

    const ::bucle::sem::Type* ty = buchar_bud_value_type(C, arg);
    if (ty && ty->kind == K::Real) {
        dynarray_rt_call(C, "bucle_text_writer_cell_f64", voidTy,
                         {ptrTy, f64Ty}, {handle, value});
        return;
    }

    // BUCHAR/1-18G - the three character spellings, which DG-1-18G-D admitted
    // and DG-1-18G-A gave a quoting rule to.
    //
    // A `char` travels as a CHARACTER and not as its ordinal, which is the
    // whole of what that gate decided: 1-38 made `char` first-class and `s[i]`
    // yields one, so a `char` column printed as a number would be the surprise.
    // It reaches the runtime as the low byte of an i64 because every BUCHAR
    // scalar value is 64 bits in flight (invariant W), not because the field is
    // numeric.
    if (ty && ty->kind == K::Char) {
        dynarray_rt_call(C, "bucle_text_writer_cell_char", voidTy,
                         {ptrTy, i64Ty},
                         {handle, C.B.widen_int(value, /*isUnsigned=*/true)});
        return;
    }

    // A `string` and a `string[N]` differ in where they keep their bytes and in
    // nothing else that this cell cares about, so both go through the view that
    // already answers that question for the byte kernels - and the runtime
    // takes a byte run, so it never learns which of the two it was handed.
    if (ty && (ty->kind == K::String || ty->kind == K::FixedString)) {
        ValueId data = kNoValue, length = kNoValue;
        if (!buchar_string_byte_view(C, arg, ty, data, length)) return;
        dynarray_rt_call(C, "bucle_text_writer_cell_str", voidTy,
                         {ptrTy, ptrTy, i64Ty}, {handle, data, length});
        return;
    }

    if (ty && ty->kind != K::Integer) {
        const long long bits = ty->intWidth > 0 ? ty->intWidth : 64;
        if (bits < 64) {
            const bool isUnsigned =
                !(ty->kind == K::Byte || ty->kind == K::Shortint);
            value = C.B.widen_int(value, isUnsigned);
        }
    }
    dynarray_rt_call(C, "bucle_text_writer_cell_i64", voidTy,
                     {ptrTy, i64Ty}, {handle, value});
}

// The destination half of a read, which is not symmetric with the source half of
// a write. A compile-time-shaped destination is filled in place - its extents are
// fixed and there is nothing to resize - so it passes its own address and
// capacity and no thunk. A heap collection passes no address at all: it is sized
// from the file through the language's own thunk, which is the only way the
// container can reconstruct a shape without knowing what it is reconstructing.
static void buchar_bud_read_destination(Context& C, const BucharBudBlock& block,
                                        ValueId& values, ValueId& capacity,
                                        ValueId& owner, ValueId& reshape) {
    auto* ptrTy = C.B.typePtr(C.B.typeI8());
    if (block.isStatic) {
        values = block.values;
        capacity = block.count;
        owner = C.B.ptr_null(ptrTy);
        reshape = C.B.ptr_null(ptrTy);
        return;
    }
    values = C.B.ptr_null(ptrTy);
    capacity = C.B.const_i64(0);
    owner = block.handle;
    reshape = block.reshape;
}

void impl_buchar_lower_member_expr(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& objectField,
    const std::string& memberField) {

  if (!C.S || !C.currentFn) return;

  const auto* objNode = child_field(node, objectField);
  if (!objNode) return;

  std::string memberName;
  node.getFieldStr(memberField, memberName);
  if (memberName.empty()) return;

  // BUCHAR/3-10: ordinary semantics stamps the selected module export directly
  // on the qualified MemberExpr. Its alias base remains a namespace token and
  // therefore contributes no runtime value of its own.
  auto qualifiedIt = C.S->resolvedSymbol.find(&node);
  const ::bucle::sem::Symbol* qualifiedSymbol =
      qualifiedIt != C.S->resolvedSymbol.end() ? qualifiedIt->second : nullptr;
  if (qualifiedSymbol && qualifiedSymbol->isExternal) {
    std::string bracketKind;
    node.getFieldStr("bracket_kind", bracketKind);
    if (bracketKind == "()") {
      ::bucle::lower::ops::impl_emit_resolved_call(
          C, node, qualifiedSymbol, "ARGS",
          /*addressInlineAggregateArgs=*/true,
          // BUCHAR/1-21: a qualified module export is an ordinary BUCHAR
          // routine, so its ARC-owning result is the same caller-owned +1 as
          // an unqualified call's.
          /*arcOwnedResults=*/true);
    } else if (bracketKind == "[]") {
      impl_buchar_lower_resolved_subscript(C, node, "BRACKET_ARGS");
    } else {
      impl_buchar_lower_identifier(C, node, "role", "qualified_member_lhs", {});
    }
    return;
  }

  // Prefer the expression type stamped by semantics. In particular, an
  // identifier bound to ref[T] resolves transparently as T even though the
  // symbol retains its Reference declaredType for rebinding checks.
  const ::bucle::sem::Type* arrTy = nullptr;
  {
    auto tit = C.S->resolvedType.find(objNode);
    if (tit != C.S->resolvedType.end()) arrTy = tit->second;
  }
  if (!arrTy) {
    auto sit = C.S->resolvedSymbol.find(objNode);
    if (sit != C.S->resolvedSymbol.end() && sit->second)
      arrTy = sit->second->declaredType;
  }
  if (arrTy && arrTy->kind == ::bucle::sem::TypeKind::TaggedUnion
      && memberName == "typename") {
    lower_operand_once(C, objNode);
    ValueId address = buchar_variant_source_address(C, objNode);
    if (address == kNoValue) return;
    auto* ptrTy = C.B.typePtr(C.B.typeI8());
    ValueId result = dynarray_rt_call(
        C, "buchar_variant_typename", ptrTy, {ptrTy}, {address});
    C.val[&node] = result;
    C.noteArcTemp(result);
    return;
  }
  if (arrTy && (arrTy->kind == ::bucle::sem::TypeKind::String
                || arrTy->kind == ::bucle::sem::TypeKind::FixedString)) {
    if (memberName != "len") return;
    lower_operand_once(C, objNode);
    auto vit = C.val.find(objNode);
    if (vit == C.val.end() || vit->second == kNoValue) return;
    auto* ptrTy = C.B.typePtr(C.B.typeI8());
    auto* i64Ty = C.B.typeI64();
    const char* lengthFn =
        arrTy->kind == ::bucle::sem::TypeKind::FixedString
            ? "bucle_fixed_string_length"
            : "buchar_string_length";
    C.val[&node] = dynarray_rt_call(
        C, lengthFn, i64Ty, {ptrTy}, {vit->second});
    return;
  }
  if (arrTy && arrTy->kind == ::bucle::sem::TypeKind::Record) {
    // Find field index by name.
    std::size_t fieldIdx = arrTy->fieldNames.size();
    for (std::size_t i = 0; i < arrTy->fieldNames.size(); ++i) {
      if (arrTy->fieldNames[i] == memberName) { fieldIdx = i; break; }
    }
    if (fieldIdx >= arrTy->fieldNames.size()) return;

    // Object storage address (pointer to the struct). A named record variable
    // uses its stack slot; a record produced by a subscript or other nested
    // access (FS-6: array-of-records element) uses the address that expression
    // exposes in C.addr.
    if (!C.S) return;
    auto sit = C.S->resolvedSymbol.find(objNode);
    const auto* objSym = (sit != C.S->resolvedSymbol.end()) ? sit->second : nullptr;
    ValueId structPtr = kNoValue;
    if (objSym) {
      auto slit = C.slots.find(objSym);
      if (slit != C.slots.end()) structPtr = buchar_record_slot_address(
          C, objSym, slit->second);
    }
    if (structPtr == kNoValue) {
      if (!C.addr.count(objNode) && C.lowerExprCallback)
        C.lowerExprCallback(objNode);
      auto ait = C.addr.find(objNode);
      if (ait != C.addr.end()) structPtr = ait->second;
    }
    if (structPtr == kNoValue) {
      // G7: an aggregate rvalue exposed only as an SSA value with no address —
      // e.g. a by-value record returned from a call, `make().x`. Spill it to a
      // temp alloca so the field GEP below has a base pointer to work from.
      auto vit = C.val.find(objNode);
      if (vit != C.val.end() && vit->second != kNoValue) {
        ::bucle::bir::Type* objBirTy = sem_to_bir(C, arrTy);
        ValueId tmp = C.B.alloca_ty(objBirTy);
        C.B.store_ty(objBirTy, tmp, vit->second);
        structPtr = tmp;
      }
    }
    if (structPtr == kNoValue) return;

    const ::bucle::sem::Type* fieldSemTy = arrTy->fieldTypes[fieldIdx];
    ::bucle::bir::Type* recBirTy = sem_to_bir(C, arrTy);
    ValueId fieldPtr = C.B.gep_struct(recBirTy, structPtr, static_cast<unsigned>(fieldIdx));

    // `obj.field[i, ...]` — the parser folds a trailing subscript on the field
    // into this MemberExpr (bracket_kind="[]"). When the field is an inline
    // static array, GEP into its inline storage to the indexed element.
    std::string bk;
    node.getFieldStr("bracket_kind", bk);

    // BUCHAR/5-26: a `dynarray`/`list` field is an ARC pointer, not inline
    // storage, so the static-array GEP below cannot address it. Before this
    // phase there was no arm for it at all and the folded subscript fell through
    // to the plain field path — which loaded the field's ARC pointer and handed
    // it on as the element value, so `print(r.d[0])` passed a pointer to an i64
    // parameter (an IR verification failure) and `r.d[0] = 7` overwrote the
    // dynarray pointer itself with 7. Load the collection pointer out of the
    // field and index it through the same runtime addressing helpers a plain
    // `d[i]` uses (impl_buchar_lower_subscript), so a field-reached element and
    // a variable-reached one are the same bounds-checked address.
    if (bk == "[]" && fieldSemTy && !fieldSemTy->params.empty()
        && (fieldSemTy->kind == ::bucle::sem::TypeKind::DynArray
            || fieldSemTy->kind == ::bucle::sem::TypeKind::List)) {
      const bool isList = fieldSemTy->kind == ::bucle::sem::TypeKind::List;
      const ::bucle::sem::Type* elemSemTy = fieldSemTy->params[0];
      auto* ptrTy = C.B.typePtr(C.B.typeI8());
      auto* i64Ty = C.B.typeI64();
      ValueId coll = C.B.load_ty(ptrTy, fieldPtr);
      const auto* bargs = child_field(node, "BRACKET_ARGS");
      lower_operand_items_once(C, bargs);
      auto idxItems = collect_sequence_items(bargs);
      if (idxItems.empty() || idxItems.size() > 4) return;
      if (isList && idxItems.size() != 1) return;
      std::vector<ValueId> callArgs{coll};
      std::vector<::bucle::bir::Type*> paramTys{ptrTy};
      for (const auto* item : idxItems) {
        auto iit = C.val.find(item);
        if (iit == C.val.end() || iit->second == kNoValue) return;
        callArgs.push_back(iit->second);
        paramTys.push_back(i64Ty);
      }
      const std::string addrFn =
          isList ? std::string("buchar_list_addr")
                 : "buchar_dynarray_addr" + std::to_string(idxItems.size());
      ValueId elemAddr = dynarray_rt_call(C, addrFn, ptrTy, paramTys, callArgs);
      if (!isList) mark_typed_dynarray_element(C, elemAddr, elemSemTy);
      C.addr[&node] = elemAddr;
      if (is_inline_aggregate_elem(elemSemTy))
        C.val[&node] = elemAddr;
      else
        C.val[&node] = load_element_value(C, elemSemTy, elemAddr);
      return;
    }

    // BUCHAR/1-44: an `assoc` field is an ARC pointer exactly as the dynarray and
    // list above are, and had no arm either — so `r.m[k]` fell through to the
    // plain field path below and took the field's ARC POINTER for the element.
    // A read handed that pointer on where the value's type was expected
    // (`print(r.m[k])` passed a ptr to an i64 parameter: IR verification
    // failure), and a write stored the element over the assoc handle itself,
    // which is the same memory corruption 5-26 removed from the dynarray field
    // and t1029 recorded from the other side without asserting it.
    //
    // The access is the bare `m[k]` one (buchar_lower_subscript_impl's HashMap
    // arm), reached through the field's loaded handle: a key pointer, then the
    // checked `buchar_assoc_value_addr`. Publishing C.addr is what makes the
    // subscript ASSIGNMENT correct as well as the read, and it keeps the
    // language's contract that a subscript write replaces an existing value and
    // stops the program on an absent key — the runtime's check, not a second one
    // here.
    if (bk == "[]" && fieldSemTy
        && fieldSemTy->kind == ::bucle::sem::TypeKind::HashMap
        && fieldSemTy->params.size() >= 2) {
      auto* ptrTy = C.B.typePtr(C.B.typeI8());
      const ::bucle::sem::Type* valueSemTy = fieldSemTy->params[1];
      ValueId assoc = C.B.load_ty(ptrTy, fieldPtr);
      const auto keyItems = collect_sequence_items(child_field(node, "BRACKET_ARGS"));
      if (keyItems.size() != 1) return;
      ValueId key = emit_set_elem_to_ptr(C, fieldSemTy->params[0], keyItems[0]);
      if (key == kNoValue) return;
      ValueId valueAddr = dynarray_rt_call(
          C, "buchar_assoc_value_addr", ptrTy, {ptrTy, ptrTy, ptrTy},
          {assoc, key, assoc_key_witness(C, fieldSemTy->params[0])});
      C.addr[&node] = valueAddr;
      if (is_inline_aggregate_elem(valueSemTy))
        C.val[&node] = valueAddr;
      else
        C.val[&node] = load_element_value(C, valueSemTy, valueAddr);
      return;
    }

    // BUCHAR/5-29: a `sparsematrix` field is an ARC pointer like a dynarray's,
    // but its access is a value-producing runtime read rather than an address, so
    // it needs its own arm. Without one the folded subscript fell through to the
    // plain field path below, which loaded the matrix handle and offered it as
    // the element value — and semantics refused the form before lowering ever
    // saw it, which is what hid this. Same read as a bare `a[i, j]`, reached
    // through the field's loaded handle.
    if (bk == "[]" && fieldSemTy
        && fieldSemTy->kind == ::bucle::sem::TypeKind::SparseMatrix) {
      buchar_lower_sparse_matrix_read(
          C, node, fieldSemTy,
          C.B.load_ty(C.B.typePtr(C.B.typeI8()), fieldPtr),
          child_field(node, "BRACKET_ARGS"));
      return;
    }

    // BUCHAR/1-88: a `string` or `string[N]` field reads one byte, the bare
    // `s[i]` read reached through the field. The field's value is what the
    // plain field path below would publish - a `string` field's loaded handle,
    // a `string[N]` field's inline storage - and the read is the same checked
    // kernel. Semantics refused the form until this phase, which is why there
    // was no arm.
    if (bk == "[]" && fieldSemTy
        && (fieldSemTy->kind == ::bucle::sem::TypeKind::String
            || fieldSemTy->kind == ::bucle::sem::TypeKind::FixedString)) {
      const auto idxItems = collect_sequence_items(child_field(node, "BRACKET_ARGS"));
      if (idxItems.size() != 1) return;
      ValueId value = is_inline_aggregate_elem(fieldSemTy)
          ? fieldPtr
          : ::bucle::lower::ops::impl_load_scalar(
                C, fieldSemTy, sem_to_bir(C, fieldSemTy), fieldPtr);
      ValueId byte =
          buchar_string_value_byte_read(C, fieldSemTy, value, idxItems[0]);
      if (byte == kNoValue) return;
      C.val[&node] = byte;
      return;
    }

    if (bk == "[]" && fieldSemTy
        && fieldSemTy->kind == ::bucle::sem::TypeKind::StaticArray
        && !fieldSemTy->params.empty()) {
      const ::bucle::sem::Type* elemSemTy = fieldSemTy->params[0];
      ::bucle::bir::Type* elemTy = sem_to_bir_inline(C, elemSemTy);
      const auto* bargs = child_field(node, "BRACKET_ARGS");
      lower_operand_items_once(C, bargs);
      // The checked offset a bare `a[i, ...]` takes (BUCHAR/5-36).
      ValueId flatIdx = buchar_static_array_offset(
          C, fieldSemTy, collect_sequence_items(bargs));
      if (flatIdx == kNoValue) return;
      ValueId elemPtr = C.B.gep(elemTy, fieldPtr, flatIdx);
      C.addr[&node] = elemPtr;
      if (is_inline_aggregate_elem(elemSemTy))
        C.val[&node] = elemPtr;
      else
        C.val[&node] = ::bucle::lower::ops::impl_load_scalar(C, elemSemTy,
                                                             elemTy, elemPtr);
      return;
    }

    // BUCHAR/1-44: a `view` field. The descriptor is stored INLINE in the
    // record, so `fieldPtr` already is the descriptor address that
    // buchar_view_addr computes for a bare view - this arm differs from the
    // bare one (buchar_lower_subscript_impl's View arm) in that single step.
    //
    // Semantics has admitted this spelling since 5-23 - `buchar_subscript_elem_type`
    // lists View beside StaticArray, DynArray and List - and lowering never had
    // an arm, so it fell through to the plain field path and published the whole
    // `{ ptr, [N x i64], [N x i64] }` descriptor as the element: `print(h.w[2])`
    // passed that struct to an `i64` parameter. The guard below is what stops a
    // sixth kind repeating this.
    if (bk == "[]" && fieldSemTy
        && fieldSemTy->kind == ::bucle::sem::TypeKind::View
        && !fieldSemTy->params.empty()) {
      const ::bucle::sem::Type* elemSemTy = fieldSemTy->params[0];
      const auto* bargs = child_field(node, "BRACKET_ARGS");
      lower_operand_items_once(C, bargs);
      auto idxItems = collect_sequence_items(bargs);
      if (static_cast<long long>(idxItems.size()) != buchar_view_rank(fieldSemTy))
        return;
      std::vector<ValueId> idxVals;
      idxVals.reserve(idxItems.size());
      for (const auto* item : idxItems) {
        auto iit = C.val.find(item);
        if (iit == C.val.end() || iit->second == kNoValue) return;
        idxVals.push_back(iit->second);
      }
      ValueId elemAddr =
          buchar_view_elem_addr(C, fieldSemTy, fieldPtr, idxVals);
      C.addr[&node] = elemAddr;
      if (is_inline_aggregate_elem(elemSemTy))
        C.val[&node] = elemAddr;
      else
        C.val[&node] = load_element_value(C, elemSemTy, elemAddr);
      return;
    }

    // BUCHAR/1-44: a folded subscript that reached here matched no arm above,
    // and the plain field path below cannot serve one - it publishes the FIELD,
    // so the subscript would be silently discarded and the field's own contents
    // offered as the element. That is not a hypothetical: it is how the `assoc`
    // and `view` arms above came to be missing, and in three of the four cases
    // (`dynarray` at 5-26, `sparsematrix` at 5-29, `view` here) nothing reported
    // it until a read happened to reach IR verification with a mismatched type.
    // A write never got that far and corrupted the field instead.
    //
    // Semantics decides which field kinds are indexable - `buchar_subscript_elem_type`
    // plus the `sparsematrix` and string arms beside it in
    // hook_buchar_resolve_member_type -
    // and this is the other half of that decision. The two lists must agree, and
    // until now nothing made them: semantics admitted a kind and lowering simply
    // had no arm. Refusing here turns the next such gap into a compile error
    // naming the kind, at the site that would have miscompiled it, instead of
    // wrong code. It reports rather than returns silently because a bare `return`
    // is what let the value-less node reach the caller as a mismatched operand
    // in the first place.
    if (bk == "[]") {
      set_lower_error(C, &node,
          "internal: no lowering arm for a subscripted '"
          + (fieldSemTy ? fieldSemTy->name : std::string("<unknown>"))
          + "' field; semantics admits this access, so lowering owes it an arm");
      return;
    }

    ::bucle::bir::Type* fieldBirTy = sem_to_bir(C, fieldSemTy);
    C.addr[&node] = fieldPtr;
    // Inline-aggregate fields expose their address; scalars are loaded by value.
    if (is_inline_aggregate_elem(fieldSemTy))
      C.val[&node] = fieldPtr;
    else
      C.val[&node] = ::bucle::lower::ops::impl_load_scalar(C, fieldSemTy,
                                                          fieldBirTy, fieldPtr);
    return;
  }

  // ── View members (BUCHAR/5-23) ─────────────────────────────────────────
  // A view is a strided descriptor, not a BucharDynArray, so its inspection API
  // reads the descriptor directly. Routing it through the dynarray runtime (as
  // this did before 5-23) reinterpreted the descriptor's data pointer as a
  // BucharDynArray header. `.resize` is absent by design: a view is read-shaped
  // over storage it does not own, and semantics rejects it.
  if (arrTy && arrTy->kind == ::bucle::sem::TypeKind::View) {
    auto* i64Ty = C.B.typeI64();
    const auto args = collect_sequence_items(child_field(node, "ARGS"));
    if (memberName == "rank") {
      C.val[&node] = C.B.const_i64(buchar_view_rank(arrTy));
      return;
    }
    if (memberName == "dimensions" && !args.empty()) {
      ValueId viewAddr = buchar_view_addr(C, objNode);
      if (viewAddr == kNoValue) return;
      lower_operand_once(C, args[0]);
      auto vit = C.val.find(args[0]);
      if (vit == C.val.end() || vit->second == kNoValue) return;
      // shape[i] with a runtime axis index: GEP into the inline shape vector.
      ::bucle::bir::Type* birTy = sem_to_bir(C, arrTy);
      ValueId shapeVec = C.B.gep_struct(birTy, viewAddr, 1);
      C.val[&node] =
          C.B.load_ty(i64Ty, C.B.gep(i64Ty, shapeVec, vit->second));
      return;
    }
    return;
  }

  // ── Sparse members and methods (BUCHAR/5-8a) ───────────────────────────
  if (arrTy && (arrTy->kind == ::bucle::sem::TypeKind::SparseArray
                || arrTy->kind == ::bucle::sem::TypeKind::SparseMatrix)) {
    const bool isCoo = arrTy->kind == ::bucle::sem::TypeKind::SparseArray;
    auto* ptrTy  = C.B.typePtr(C.B.typeI8());
    auto* i64Ty  = C.B.typeI64();
    auto* voidTy = C.B.typeVoid();
    ValueId sp = load_dynarray_ptr(C, objNode);
    if (sp == kNoValue) return;
    const auto args = collect_sequence_items(child_field(node, "ARGS"));
    const long long rank = isCoo ? arrTy->dynArrayRank : 2;

    if (memberName == "rank") {
      C.val[&node] = C.B.const_i64(rank);
      return;
    }
    if (memberName == "nnz") {
      C.val[&node] = dynarray_rt_call(
          C, isCoo ? "buchar_sparsearray_nnz" : "buchar_sparsematrix_nnz",
          i64Ty, {ptrTy}, {sp});
      return;
    }
    if (memberName == "dimensions" && !args.empty()) {
      lower_operand_once(C, args[0]);
      auto vit = C.val.find(args[0]);
      if (vit == C.val.end() || vit->second == kNoValue) return;
      C.val[&node] = dynarray_rt_call(
          C, isCoo ? "buchar_sparsearray_extent" : "buchar_sparsematrix_extent",
          i64Ty, {ptrTy, i64Ty}, {sp, vit->second});
      return;
    }
    // .replace_values(values) preserves the entire CSR structure and replaces
    // only its numerical payload. The runtime validates the source length
    // before its first write, making a dynamic extent failure atomic. A vector
    // is contiguous; a rank-1 view forwards its descriptor's data and stride.
    if (memberName == "replace_values" && !isCoo && args.size() == 1) {
      const auto* valuesNode = args[0];
      auto tit = C.S->resolvedType.find(valuesNode);
      const ::bucle::sem::Type* valuesTy =
          tit != C.S->resolvedType.end() ? tit->second : nullptr;
      ValueId data = kNoValue;
      ValueId stride = kNoValue;
      ValueId count = kNoValue;
      if (valuesTy && valuesTy->kind == ::bucle::sem::TypeKind::View) {
        ValueId viewAddr = buchar_view_addr(C, valuesNode);
        if (viewAddr == kNoValue) return;
        data = buchar_view_data(C, valuesTy, viewAddr);
        stride = buchar_view_axis(C, valuesTy, viewAddr, 2, 0);
        count = buchar_view_axis(C, valuesTy, viewAddr, 1, 0);
      } else {
        lower_operand_once(C, valuesNode);
        auto vit = C.val.find(valuesNode);
        if (vit == C.val.end() || vit->second == kNoValue) return;
        ValueId values = vit->second;
        data = dynarray_rt_call(C, "buchar_dynarray_flat_addr", ptrTy,
                                {ptrTy, i64Ty},
                                {values, C.B.const_i64(0)});
        stride = C.B.const_i64(1);
        count = dynarray_rt_call(C, "buchar_dynarray_dimension", i64Ty,
                                 {ptrTy, i64Ty},
                                 {values, C.B.const_i64(0)});
      }
      dynarray_rt_call(C, "buchar_sparsematrix_replace_values", voidTy,
                       {ptrTy, ptrTy, i64Ty, i64Ty},
                       {sp, data, stride, count});
      return;
    }
    if (memberName == "clear" && isCoo) {
      dynarray_rt_call(C, "buchar_sparsearray_clear", voidTy, {ptrTy}, {sp});
      return;
    }
    // .update(i, j, v) — overwrite an already-stored value; the runtime faults on
    // a coordinate that is not stored, which is the dynamic half of DG-5-AB.
    if (memberName == "update" && !isCoo && args.size() == 3) {
      ValueId iv = kNoValue, jv = kNoValue;
      for (int k = 0; k < 2; ++k) {
        lower_operand_once(C, args[k]);
        auto vit = C.val.find(args[k]);
        if (vit == C.val.end() || vit->second == kNoValue) return;
        (k == 0 ? iv : jv) = vit->second;
      }
      const ::bucle::sem::Type* elemSemTy =
          arrTy->params.empty() ? nullptr : arrTy->params[0];
      lower_operand_once(C, args[2]);
      auto vvit = C.val.find(args[2]);
      if (vvit == C.val.end() || vvit->second == kNoValue) return;
      ::bucle::bir::Type* elemBir =
          elemSemTy ? sem_to_bir_inline(C, elemSemTy) : C.B.typeF64();
      ValueId vslot = C.B.alloca_ty_hoisted(elemBir,
                                            &C.currentFn->blocks.front(),
                                            C.allocaInsertIdx);
      C.B.store_ty(elemBir, vslot,
                   buchar_widen_value_for_typed_store(
                       C, args[2], elemSemTy, vvit->second));
      dynarray_rt_call(C, "buchar_sparsematrix_update", voidTy,
                       {ptrTy, i64Ty, i64Ty, ptrTy}, {sp, iv, jv, vslot});
      return;
    }
    // .add(i1, …, iN, value): pack the N indices into a temp [N x i64] buffer and
    // pass the value by address, so one runtime entry point serves every rank and
    // every element width.
    if (memberName == "add" && isCoo
        && static_cast<long long>(args.size()) == rank + 1) {
      ValueId idx = C.B.alloca_array_const(i64Ty, rank,
                                           &C.currentFn->blocks.front(),
                                           C.allocaInsertIdx);
      for (long long i = 0; i < rank; ++i) {
        lower_operand_once(C, args[i]);
        auto vit = C.val.find(args[i]);
        if (vit == C.val.end() || vit->second == kNoValue) return;
        ValueId slotp = C.B.gep(i64Ty, idx, C.B.const_i64(i));
        C.B.store_ty(i64Ty, slotp, vit->second);
      }
      const ::bucle::sem::Type* elemSemTy =
          arrTy->params.empty() ? nullptr : arrTy->params[0];
      const auto* valNode = args[static_cast<std::size_t>(rank)];
      lower_operand_once(C, valNode);
      auto vvit = C.val.find(valNode);
      if (vvit == C.val.end() || vvit->second == kNoValue) return;
      ::bucle::bir::Type* elemBir =
          elemSemTy ? sem_to_bir_inline(C, elemSemTy) : C.B.typeF64();
      ValueId vslot = C.B.alloca_ty_hoisted(elemBir,
                                            &C.currentFn->blocks.front(),
                                            C.allocaInsertIdx);
      C.B.store_ty(elemBir, vslot,
                   buchar_widen_value_for_typed_store(
                       C, valNode, elemSemTy, vvit->second));
      dynarray_rt_call(C, "buchar_sparsearray_add", voidTy,
                       {ptrTy, ptrTy, ptrTy}, {sp, idx, vslot});
      return;
    }
    return;
  }

  // ── DynArray members and methods (BUCHAR-5-3) ──────────────────────────
  if (arrTy && arrTy->kind == ::bucle::sem::TypeKind::DynArray) {
    auto* ptrTy  = C.B.typePtr(C.B.typeI8());
    auto* i64Ty  = C.B.typeI64();
    auto* voidTy = C.B.typeVoid();
    ValueId arr = load_dynarray_ptr(C, objNode);
    if (arr == kNoValue) return;
    const auto args = collect_sequence_items(child_field(node, "ARGS"));

    // Inspection API mirrors `array`: .rank (compile-time) and .dimensions(i)
    // (current runtime extent of axis i).
    if (memberName == "rank") {
      C.val[&node] = C.B.const_i64(arrTy->dynArrayRank);
      return;
    }
    if (memberName == "dimensions" && !args.empty()) {
      lower_operand_once(C, args[0]);
      auto vit = C.val.find(args[0]);
      if (vit == C.val.end() || vit->second == kNoValue) return;
      C.val[&node] = dynarray_rt_call(C, "buchar_dynarray_dimension", i64Ty,
                                      {ptrTy, i64Ty}, {arr, vit->second});
      return;
    }
    // .resize(p1, …, pn): pack the n new extents into a temp [n x i64] buffer
    // and hand its base pointer to the runtime, which performs the per-dimension
    // truncate and drop. Arity (== rank) is already enforced by semantics.
    //
    // BUCHAR/1-33 (DG-1-33-A): a third argument, the element type's constructor
    // thunk, so a newly exposed slot is BUILT rather than left as the null the
    // allocator's zero makes of an ARC handle. Growth and declaration now answer
    // the same way through the same walk — `var d: dynarray[string, 2]` has
    // constructed both its elements since 1-30, and `d.resize(4)` left slots 2
    // and 3 null, so `d[3]` segfaulted where `d[1]` did not. Null for a POD
    // element, which restores the plain zero-fill exactly.
    if (memberName == "resize") {
      const long long rank = arrTy->dynArrayRank;
      if (rank < 1 || static_cast<long long>(args.size()) != rank) return;
      ValueId sizes = C.B.alloca_array_const(i64Ty, rank,
                                             &C.currentFn->blocks.front(),
                                             C.allocaInsertIdx);
      for (long long i = 0; i < rank; ++i) {
        lower_operand_once(C, args[i]);
        auto vit = C.val.find(args[i]);
        if (vit == C.val.end() || vit->second == kNoValue) return;
        ValueId slotp = C.B.gep(i64Ty, sizes, C.B.const_i64(i));
        C.B.store_ty(i64Ty, slotp, vit->second);
      }
      const ::bucle::sem::Type* elemSemTy =
          arrTy->params.empty() ? nullptr : arrTy->params[0];
      const std::string ctorName =
          ensure_buchar_elem_construct_thunk(C, elemSemTy);
      ValueId ctor = ctorName.empty()
          ? C.B.ptr_null(ptrTy)
          : C.B.fn_addr(ctorName, C.B.typePtr(C.B.typeFnV(voidTy, {ptrTy})));
      dynarray_rt_call(C, "buchar_dynarray_resize_nd", voidTy,
                       {ptrTy, ptrTy, ptrTy}, {arr, sizes, ctor});
      return;
    }
    return;
  }

  // ── Resource (file) members and methods (BUCHAR/1-18A) ─────────────────
  //
  // Every entry point is BUCLE's (DG-1-18-I), so nothing here names a BUCHAR
  // runtime symbol. The receiver is an ARC-managed opaque pointer loaded exactly
  // as a collection handle is.
  //
  // Semantics has already settled arity, the property/method spelling, the byte
  // buffer's element type and the raw transfer's contiguity (SG1), so this arm
  // emits calls and computes byte counts and does no checking of its own.
  if (arrTy && arrTy->kind == ::bucle::sem::TypeKind::Resource) {
    auto* ptrTy  = C.B.typePtr(C.B.typeI8());
    auto* i64Ty  = C.B.typeI64();
    auto* i32Ty  = C.B.typeI32();
    auto* voidTy = C.B.typeVoid();
    ValueId h = load_dynarray_ptr(C, objNode);   // generic ARC-pointer load
    if (h == kNoValue) return;
    const auto args = collect_sequence_items(child_field(node, "ARGS"));

    // BUCHAR/1-18C - the two record-stream families.
    //
    // Dispatched on the RECEIVER's type before the member name is read, which is
    // what makes `out.append(u)` and `things.append(x)` two different operations
    // rather than a collision. Semantics has already settled arity, the
    // property/method spelling, the `ref` positions and the record's
    // transferability (SG1), so this arm emits calls and does no checking.
    const bool isWriter = (arrTy->name == "binwriter");
    const bool isReader = (arrTy->name == "binreader");
    if (isWriter || isReader) {
      const char* prefix = isWriter ? "bucle_bud_writer_" : "bucle_bud_reader_";
      const auto rt = [&](const char* suffix) {
        return std::string(prefix) + suffix;
      };

      // Each arm names the family it belongs to, mirroring the member tables in
      // json_hooks.cpp. Semantics has already rejected a member the receiver
      // does not have, so these guards are never the thing that reports it -
      // they are here because the alternative failure is silent: `r.flush()`
      // would otherwise emit a call to a `bucle_bud_reader_flush` that does not
      // exist, and the two tables would have drifted with nothing to say so.
      if (memberName == "status")
        { C.val[&node] = dynarray_rt_call(C, rt("status"), i64Ty, {ptrTy}, {h}); return; }
      if (memberName == "count")
        { C.val[&node] = dynarray_rt_call(C, rt("count"), i64Ty, {ptrTy}, {h}); return; }
      if (memberName == "close")
        { C.val[&node] = dynarray_rt_call(C, rt("close"), i64Ty, {ptrTy}, {h}); return; }
      if (memberName == "clearstatus")
        { dynarray_rt_call(C, rt("clear_status"), voidTy, {ptrTy}, {h}); return; }
      if (memberName == "index" && isReader)
        { C.val[&node] = dynarray_rt_call(C, rt("index"), i64Ty, {ptrTy}, {h}); return; }
      if (memberName == "flush" && isWriter)
        { C.val[&node] = dynarray_rt_call(C, rt("flush"), i64Ty, {ptrTy}, {h}); return; }

      if (memberName == "seek" && isReader && args.size() == 1) {
        lower_operand_once(C, args[0]);
        auto vit = C.val.find(args[0]);
        if (vit == C.val.end() || vit->second == kNoValue) return;
        C.val[&node] = dynarray_rt_call(C, rt("seek"), i64Ty,
                                        {ptrTy, i64Ty}, {h, vit->second});
        return;
      }

      // append(value) / next(ref dst) / read(index, ref dst). Every one describes
      // its value through the same helper the snapshot pair uses, so the four
      // call sites cannot disagree about a storage code or an element width.
      const bool isAppend = isWriter && (memberName == "append");
      const bool isNext = isReader && (memberName == "next");
      const bool isAt = isReader && (memberName == "read");
      if (!isAppend && !isNext && !isAt) return;
      const std::size_t valueAt = isAt ? 1u : 0u;
      if (args.size() != (isAt ? 2u : 1u)) return;

      ValueId recordIndex = kNoValue;
      if (isAt) {
        lower_operand_once(C, args[0]);
        auto vit = C.val.find(args[0]);
        if (vit == C.val.end() || vit->second == kNoValue) return;
        recordIndex = vit->second;
      }

      // BUCHAR/1-18E: the walked stream trio, selected on the record type
      // exactly as the snapshot pair is.
      const ::bucle::ast::BaseASTNode* recOperand =
          buchar_bud_operand(args[valueAt]);
      const ::bucle::sem::Type* recTy = buchar_bud_value_type(C, recOperand);
      if (recTy && !buchar_bud_is_bulk(recTy)) {
        buchar_bud_lower_walked_stream(C, node, h, recOperand, recTy,
                                       recordIndex, isAppend, isNext);
        return;
      }

      BucharBudBlock block;
      if (!buchar_bud_describe_value(C, buchar_bud_operand(args[valueAt]),
                                     /*needShape=*/isAppend, block))
        return;

      if (isAppend) {
        C.val[&node] = dynarray_rt_call(
            C, "bucle_bud_writer_append", i64Ty,
            {ptrTy, ptrTy, i64Ty, i64Ty, ptrTy, ptrTy, i64Ty, ptrTy,
             i64Ty, ptrTy, i64Ty},
            {h, block.descriptor, C.B.const_i64(block.descriptorBytes),
             block.elemSize, block.shapeBuf, block.values,
             block.count, block.index0, block.index0Count,
             block.index1, block.index1Count});
        return;
      }

      ValueId values = kNoValue, capacity = kNoValue;
      ValueId owner = kNoValue, reshape = kNoValue;
      buchar_bud_read_destination(C, block, values, capacity, owner, reshape);

      if (isNext) {
        // The runtime answers 1 or 0; BUCHAR's bool is an i1, so the result is
        // normalised exactly as set.contains and file.eof already are.
        ValueId r = dynarray_rt_call(
            C, "bucle_bud_reader_next", i64Ty,
            {ptrTy, ptrTy, i64Ty, i64Ty, ptrTy, i64Ty, ptrTy, ptrTy},
            {h, block.descriptor, C.B.const_i64(block.descriptorBytes),
             block.elemSize, values, capacity, owner, reshape});
        C.val[&node] = C.B.icmp_i64(::bucle::bir::ICmpPred::NE, r,
                                    C.B.const_i64(0));
        return;
      }

      C.val[&node] = dynarray_rt_call(
          C, "bucle_bud_reader_at", i64Ty,
          {ptrTy, i64Ty, ptrTy, i64Ty, i64Ty, ptrTy, i64Ty, ptrTy, ptrTy},
          {h, recordIndex, block.descriptor,
           C.B.const_i64(block.descriptorBytes), block.elemSize,
           values, capacity, owner, reshape});
      return;
    }

    // BUCHAR/1-18D - the two text families, dispatched on the RECEIVER's type
    // before the member name is read, for the reason the two stream families
    // are: `log.append(t, e)`, `out.append(u)` and `things.append(x)` are three
    // unrelated operations sharing one spelling.
    const bool isTextWriter = (arrTy->name == "textwriter");
    const bool isTextReader = (arrTy->name == "textreader");
    if (isTextWriter || isTextReader) {
      const char* prefix =
          isTextWriter ? "bucle_text_writer_" : "bucle_text_reader_";
      const auto rt = [&](const char* suffix) {
        return std::string(prefix) + suffix;
      };

      // Semantics has already rejected a member the receiver does not have, so
      // these guards never report anything - they are here because the
      // alternative failure is silent: `w.eof` would otherwise emit a call to a
      // `bucle_text_writer_eof` that does not exist, and the two tables would
      // have drifted with nothing to say so.
      if (memberName == "status")
        { C.val[&node] = dynarray_rt_call(C, rt("status"), i64Ty, {ptrTy}, {h}); return; }
      if (memberName == "close")
        { C.val[&node] = dynarray_rt_call(C, rt("close"), i64Ty, {ptrTy}, {h}); return; }
      if (memberName == "clearstatus")
        { dynarray_rt_call(C, rt("clear_status"), voidTy, {ptrTy}, {h}); return; }
      if (memberName == "count" && isTextWriter)
        { C.val[&node] = dynarray_rt_call(C, rt("count"), i64Ty, {ptrTy}, {h}); return; }
      if (memberName == "flush" && isTextWriter)
        { C.val[&node] = dynarray_rt_call(C, rt("flush"), i64Ty, {ptrTy}, {h}); return; }
      if (memberName == "index" && isTextReader)
        { C.val[&node] = dynarray_rt_call(C, rt("index"), i64Ty, {ptrTy}, {h}); return; }
      if (memberName == "eof" && isTextReader) {
        ValueId r = dynarray_rt_call(C, rt("eof"), i64Ty, {ptrTy}, {h});
        C.val[&node] = C.B.icmp_i64(::bucle::bir::ICmpPred::NE, r,
                                    C.B.const_i64(0));
        return;
      }

      // `append` is variadic and lowers to one cell call per column followed by
      // one row terminator, rather than to a call taking a buffer. The row is
      // built in the handle's own buffer, so no array is materialized to
      // describe it and a mixed integer/float row costs nothing extra.
      if (memberName == "append" && isTextWriter) {
        for (std::size_t i = 0; i < args.size(); ++i)
          buchar_text_append_cell(C, h, args[i]);
        C.val[&node] = dynarray_rt_call(C, rt("endrow"), i64Ty, {ptrTy}, {h});
        return;
      }

      if (memberName == "next" && isTextReader && args.size() == 1) {
        // A RECORD row takes the per-column entry point, and it is the only
        // destination shape that does. Everything else is a rank-1 run of one
        // element type and keeps the path it had.
        const ::bucle::ast::BaseASTNode* rowNode = buchar_bud_operand(args[0]);
        const ::bucle::sem::Type* rowTy = buchar_bud_value_type(C, rowNode);
        if (rowTy && rowTy->kind == ::bucle::sem::TypeKind::Record) {
          ValueId columns = kNoValue, slots = kNoValue;
          long long ncols = 0;
          if (!buchar_text_row_columns(C, rowNode, rowTy, columns, slots,
                                       ncols))
            return;
          ValueId r = dynarray_rt_call(
              C, rt("row"), i64Ty, {ptrTy, ptrTy, i64Ty, ptrTy},
              {h, columns, C.B.const_i64(ncols), slots});
          C.val[&node] = C.B.icmp_i64(::bucle::bir::ICmpPred::NE, r,
                                      C.B.const_i64(0));
          return;
        }

        BucharBudBlock block;
        if (!buchar_bud_describe_value(C, buchar_bud_operand(args[0]),
                                       /*needShape=*/false, block))
          return;
        ValueId values = kNoValue, capacity = kNoValue;
        ValueId owner = kNoValue, reshape = kNoValue;
        buchar_bud_read_destination(C, block, values, capacity, owner, reshape);

        // The declared extent of a rank-1 fixed destination, which is its
        // contract (DG-1-18-K2); a heap destination carries a zero here and is
        // resized through the thunk instead. Read out of the same declared[]
        // run the .bud path fills, so the two formats cannot disagree about
        // which extents are a guarantee.
        ValueId declared = C.B.load_ty(
            i64Ty, C.B.gep(i64Ty, block.declaredBuf, C.B.const_i64(0)));

        ValueId r = dynarray_rt_call(
            C, rt("next"), i64Ty,
            {ptrTy, i64Ty, i64Ty, i64Ty, ptrTy, i64Ty, ptrTy, ptrTy},
            {h, C.B.const_i64(block.elemCode), block.elemSize, declared,
             values, capacity, owner, reshape});
        // The runtime answers 1 or 0; BUCHAR's bool is an i1.
        C.val[&node] = C.B.icmp_i64(::bucle::bir::ICmpPred::NE, r,
                                    C.B.const_i64(0));
        return;
      }
      return;
    }

    // BUCHAR/1-39 - the two socket families, dispatched on the RECEIVER's type
    // for the reason every family above it is: `l.close()`, `f.close()` and
    // `w.close()` are three unrelated operations sharing one spelling.
    //
    // Unlike the four families above, both of these name the SAME runtime
    // symbols. The listener/connection distinction is a language one that
    // semantics has already enforced, and the runtime boxes both in one payload
    // - so the two arms differ in which members semantics let through, not in
    // what they emit.
    const bool isListener   = (arrTy->name == "listener");
    const bool isConnection = (arrTy->name == "connection");
    if (isListener || isConnection) {
      // Semantics has settled arity, the property/method spelling, the `ref`
      // position and every argument type (SG1), so this arm emits calls and
      // checks nothing. The guards are here because the alternative failure is
      // silent - an unrecognised name would emit nothing at all and the member
      // table and this switch would have drifted with nothing to say so.
      if (memberName == "status")
        { C.val[&node] = dynarray_rt_call(C, "buchar_net_status", i64Ty, {ptrTy}, {h}); return; }
      if (memberName == "port" && isListener)
        { C.val[&node] = dynarray_rt_call(C, "buchar_net_port", i64Ty, {ptrTy}, {h}); return; }
      if (memberName == "oserror")
        { C.val[&node] = dynarray_rt_call(C, "buchar_net_os_error", i64Ty, {ptrTy}, {h}); return; }
      if (memberName == "open") {
        ValueId r = dynarray_rt_call(C, "buchar_net_is_open", i64Ty, {ptrTy}, {h});
        C.val[&node] = C.B.icmp_i64(::bucle::bir::ICmpPred::NE, r, C.B.const_i64(0));
        return;
      }
      if (memberName == "statustext") {
        // Composed rather than stored: the runtime holds a category and BUCLE
        // owns the words, so the text is one call over the other and no second
        // copy of the vocabulary exists to drift.
        ValueId st = dynarray_rt_call(C, "buchar_net_status", i64Ty, {ptrTy}, {h});
        C.val[&node] = dynarray_rt_call(C, "buchar_net_status_text", ptrTy,
                                        {i64Ty}, {st});
        C.noteArcTemp(C.val[&node]);
        return;
      }
      if (memberName == "close")
        { C.val[&node] = dynarray_rt_call(C, "buchar_net_close", i64Ty, {ptrTy}, {h}); return; }
      if (memberName == "shutdown" && isConnection)
        { C.val[&node] = dynarray_rt_call(C, "buchar_net_shutdown", i64Ty, {ptrTy}, {h}); return; }
      if (memberName == "clearstatus")
        { dynarray_rt_call(C, "buchar_net_clear_status", voidTy, {ptrTy}, {h}); return; }

      // A connection arrives at +1 and no symbol names it yet, so it is a
      // statement temporary until a declaration or an assignment takes it -
      // exactly as `open`'s file handle is. Without this the +1 leaks when the
      // result is bound, and the frame drain has nothing to release when it is
      // not; a poll loop makes that the difference between a steady program and
      // one leaking a box per iteration.
      if (memberName == "accept" && isListener) {
        C.val[&node] = dynarray_rt_call(C, "buchar_net_accept", ptrTy, {ptrTy}, {h});
        C.noteArcTemp(C.val[&node]);
        return;
      }

      if (memberName == "setblocking" && args.size() == 1) {
        lower_operand_once(C, args[0]);
        auto vit = C.val.find(args[0]);
        if (vit == C.val.end() || vit->second == kNoValue) return;
        // BUCHAR's bool is an i1 and the runtime takes an i64 flag.
        ValueId flag = C.B.widen_int(vit->second, /*isUnsigned=*/true);
        C.val[&node] = dynarray_rt_call(C, "buchar_net_set_blocking", i64Ty,
                                        {ptrTy, i64Ty}, {h, flag});
        return;
      }

      if (!isConnection) return;

      // receive(ref buf). The buffer is `dynarray[uint8, n]`, whose payload is
      // a heap buffer behind an ARC handle, so the base address comes from the
      // runtime and the capacity is the live element count - one byte per
      // element, which is what makes a byte API one a program can reason about.
      if (memberName == "receive" && args.size() == 1) {
        const ::bucle::ast::BaseASTNode* operand = args[0];
        if (operand && node_type_is(*operand, "RefExprASTNode")) {
          const ::bucle::ast::BaseASTNode* inner = nullptr;
          operand->getField("OPERAND", inner);
          if (inner) operand = inner;
        }
        if (!operand) return;
        ValueId buf = load_dynarray_ptr(C, operand);
        if (buf == kNoValue) return;
        ValueId base = dynarray_rt_call(C, "buchar_dynarray_flat_addr", ptrTy,
                                        {ptrTy, i64Ty}, {buf, C.B.const_i64(0)});
        ValueId cap = dynarray_rt_call(C, "buchar_dynarray_len", i64Ty, {ptrTy}, {buf});
        C.val[&node] = dynarray_rt_call(C, "buchar_net_receive", i64Ty,
                                        {ptrTy, ptrTy, i64Ty}, {h, base, cap});
        return;
      }

      // send(buf, offset, length). The offset reaches the runtime rather than
      // being folded into the base address here, so one boundary owns the whole
      // of the bounds question and a negative offset is a net_invalid rather
      // than a pointer behind the buffer.
      if (memberName == "send" && args.size() == 3) {
        ValueId buf = load_dynarray_ptr(C, args[0]);
        if (buf == kNoValue) return;
        ValueId base = dynarray_rt_call(C, "buchar_dynarray_flat_addr", ptrTy,
                                        {ptrTy, i64Ty}, {buf, C.B.const_i64(0)});
        ValueId operands[2];
        for (std::size_t i = 1; i < 3; ++i) {
          lower_operand_once(C, args[i]);
          auto vit = C.val.find(args[i]);
          if (vit == C.val.end() || vit->second == kNoValue) return;
          operands[i - 1] = vit->second;
        }
        C.val[&node] = dynarray_rt_call(C, "buchar_net_send", i64Ty,
                                        {ptrTy, ptrTy, i64Ty, i64Ty},
                                        {h, base, operands[0], operands[1]});
        return;
      }

      // The text pair. Both hand the string HANDLE to the runtime rather than
      // its data pointer, because both need the length too and the runtime
      // reads them from one place - the arrangement that keeps a resumed send
      // from being able to disagree with the string it is resuming.
      if (memberName == "receivetext" && args.size() == 1) {
        lower_operand_once(C, args[0]);
        auto vit = C.val.find(args[0]);
        if (vit == C.val.end() || vit->second == kNoValue) return;
        C.val[&node] = dynarray_rt_call(C, "buchar_net_receive_text", ptrTy,
                                        {ptrTy, i64Ty}, {h, vit->second});
        C.noteArcTemp(C.val[&node]);
        return;
      }

      if (memberName == "sendtext" && args.size() == 2) {
        ValueId text = load_dynarray_ptr(C, args[0]);
        if (text == kNoValue) return;
        lower_operand_once(C, args[1]);
        auto vit = C.val.find(args[1]);
        if (vit == C.val.end() || vit->second == kNoValue) return;
        C.val[&node] = dynarray_rt_call(C, "buchar_net_send_text", i64Ty,
                                        {ptrTy, ptrTy, i64Ty},
                                        {h, text, vit->second});
        return;
      }
      return;
    }

    // The properties. Three return an integer directly; `eof` is spelled `bool`
    // at the surface and BUCHAR's bool is an i1, so the runtime's 0/1 i64 is
    // normalised exactly as set.contains already does.
    if (memberName == "status")
      { C.val[&node] = dynarray_rt_call(C, "bucle_file_status", i64Ty, {ptrTy}, {h}); return; }
    if (memberName == "size")
      { C.val[&node] = dynarray_rt_call(C, "bucle_file_size", i64Ty, {ptrTy}, {h}); return; }
    if (memberName == "position")
      { C.val[&node] = dynarray_rt_call(C, "bucle_file_position", i64Ty, {ptrTy}, {h}); return; }
    if (memberName == "eof") {
      ValueId r = dynarray_rt_call(C, "bucle_file_eof", i64Ty, {ptrTy}, {h});
      C.val[&node] = C.B.icmp_i64(::bucle::bir::ICmpPred::NE, r, C.B.const_i64(0));
      return;
    }

    // The argument-less methods. Each returns its io_status, which the unused
    // result rule has already forced the program to bind or to discard
    // deliberately - so the value is always wanted here.
    if (memberName == "close")
      { C.val[&node] = dynarray_rt_call(C, "bucle_file_close", i64Ty, {ptrTy}, {h}); return; }
    if (memberName == "flush")
      { C.val[&node] = dynarray_rt_call(C, "bucle_file_flush", i64Ty, {ptrTy}, {h}); return; }
    if (memberName == "clearstatus")
      { dynarray_rt_call(C, "bucle_file_clear_status", voidTy, {ptrTy}, {h}); return; }

    if (memberName == "seek" && args.size() == 1) {
      lower_operand_once(C, args[0]);
      auto vit = C.val.find(args[0]);
      if (vit == C.val.end() || vit->second == kNoValue) return;
      C.val[&node] = dynarray_rt_call(C, "bucle_file_seek", i64Ty,
                                      {ptrTy, i64Ty}, {h, vit->second});
      return;
    }

    // The four transfers. Each needs a base address and a byte count, and the
    // two families compute them differently:
    //
    //   readbytes/writebytes take `dynarray[uint8, n]`, whose payload is a heap
    //   buffer behind an ARC handle, so the base address comes from the runtime
    //   and the count is the live element count - one byte per element.
    //
    //   readraw/writeraw take contiguous value storage, so the base address is
    //   the operand's own address and the count is its BIR type's size.
    const bool isByteXfer = (memberName == "readbytes" || memberName == "writebytes");
    const bool isRawXfer  = (memberName == "readraw"   || memberName == "writeraw");
    if ((isByteXfer || isRawXfer) && args.size() == 1) {
      // A `ref x` argument wraps its operand; the transfer wants the operand
      // itself, whose address is the destination to fill.
      const ::bucle::ast::BaseASTNode* operand = args[0];
      if (operand && node_type_is(*operand, "RefExprASTNode")) {
        const ::bucle::ast::BaseASTNode* inner = nullptr;
        operand->getField("OPERAND", inner);
        if (inner) operand = inner;
      }
      if (!operand) return;

      const ::bucle::sem::Type* opTy = nullptr;
      {
        auto tit = C.S->resolvedType.find(operand);
        if (tit != C.S->resolvedType.end()) opTy = tit->second;
        if (!opTy) {
          auto sit2 = C.S->resolvedSymbol.find(operand);
          if (sit2 != C.S->resolvedSymbol.end() && sit2->second)
            opTy = sit2->second->declaredType;
        }
      }
      ValueId base = kNoValue;
      ValueId count = kNoValue;

      if (isByteXfer) {
        ValueId buf = load_dynarray_ptr(C, operand);
        if (buf == kNoValue) return;
        // flat_addr takes (handle, flat index); index 0 is the base address.
        // Declaring it with one parameter creates a SECOND function of the same
        // name, and every call to the real one then resolves to an undef callee -
        // which presents as an IR verification failure on unrelated code lowered
        // earlier, not here.
        base  = dynarray_rt_call(C, "buchar_dynarray_flat_addr", ptrTy,
                                 {ptrTy, i64Ty}, {buf, C.B.const_i64(0)});
        count = dynarray_rt_call(C, "buchar_dynarray_len", i64Ty, {ptrTy}, {buf});
      } else if (opTy && (opTy->kind == ::bucle::sem::TypeKind::DynArray)) {
        // A dynarray of POD elements: the bytes are the heap buffer's, and the
        // count is elements times element width rather than the element count.
        ValueId buf = load_dynarray_ptr(C, operand);
        if (buf == kNoValue) return;
        const ::bucle::sem::Type* elemTy =
            opTy->params.empty() ? nullptr : opTy->params[0];
        ::bucle::bir::Type* elemBir = elemTy ? sem_to_bir_inline(C, elemTy)
                                             : C.B.typeI8();
        base = dynarray_rt_call(C, "buchar_dynarray_flat_addr", ptrTy,
                                {ptrTy, i64Ty}, {buf, C.B.const_i64(0)});
        ValueId n = dynarray_rt_call(C, "buchar_dynarray_len", i64Ty, {ptrTy}, {buf});
        count = C.B.mul_i64(n, C.B.size_of_ty(elemBir));
      } else {
        // Value storage - a scalar, a record, a tuple, a static array, a fixed
        // string. The width is its inline BIR type's; the address takes three
        // tries, and needing all three is the point:
        //
        //   1. C.addr, which an aggregate, an element access or a field access
        //      populates;
        //   2. the symbol's own slot, which is where a plain `var n: int` lives -
        //      a scalar identifier lowers to a VALUE, so C.addr never holds it,
        //      and stopping at step 1 silently emitted nothing for every scalar
        //      and every whole-array operand;
        //   3. for a WRITE only, a temporary holding the lowered value, which is
        //      what makes `f.writeraw(expr)` work at all.
        //
        // A read that reaches none of them has nowhere to put its bytes. That
        // cannot happen - semantics requires `ref` on a read, and a `ref`
        // operand is addressable - but it is spelled as a bail rather than an
        // assumption, because the alternative to bailing is writing bytes over
        // whatever the third try invented.
        lower_operand_once(C, operand);
        ::bucle::bir::Type* valBir = opTy ? sem_to_bir_inline(C, opTy)
                                          : C.B.typeI8();
        auto ait = C.addr.find(operand);
        if (ait != C.addr.end()) base = ait->second;
        if (base == kNoValue) {
          auto sit3 = C.S->resolvedSymbol.find(operand);
          if (sit3 != C.S->resolvedSymbol.end() && sit3->second) {
            auto slotIt = C.slots.find(sit3->second);
            if (slotIt != C.slots.end()) base = slotIt->second;
          }
        }
        const bool isWrite =
            (memberName == "writeraw" || memberName == "writebytes");
        if (base == kNoValue && isWrite) {
          auto vit3 = C.val.find(operand);
          if (vit3 != C.val.end() && vit3->second != kNoValue) {
            ValueId tmp = C.B.alloca_ty_hoisted(valBir,
                                                &C.currentFn->blocks.front(),
                                                C.allocaInsertIdx);
            C.B.store_ty(valBir, tmp, vit3->second);
            base = tmp;
          }
        }
        if (base == kNoValue) return;
        count = C.B.size_of_ty(valBir);
      }
      if (base == kNoValue || count == kNoValue) return;

      const char* fn =
          memberName == "readbytes"  ? "bucle_file_read_bytes"  :
          memberName == "writebytes" ? "bucle_file_write_bytes" :
          memberName == "readraw"    ? "bucle_file_read_raw"    :
                                       "bucle_file_write_raw";
      C.val[&node] = dynarray_rt_call(C, fn, i64Ty, {ptrTy, ptrTy, i64Ty},
                                      {h, base, count});
      return;
    }
    return;
  }

  // ── List members and methods (BUCHAR-5-4) ──────────────────────────────
  if (arrTy && arrTy->kind == ::bucle::sem::TypeKind::List) {
    auto* ptrTy  = C.B.typePtr(C.B.typeI8());
    auto* i64Ty  = C.B.typeI64();
    auto* voidTy = C.B.typeVoid();
    const ::bucle::sem::Type* elemSemTy =
        arrTy->params.empty() ? nullptr : arrTy->params[0];
    // Inline storage type for element temps/slots (LISTCONSISTENCYFIX): a list
    // owns its element bytes, so a static-array element is stored by value as
    // its [n x T] buffer, not a decayed pointer, and a narrow integer element
    // occupies its declared width (BUCHAR/1-13).
    ::bucle::bir::Type* elemInlineBir =
        elemSemTy ? sem_to_bir_inline(C, elemSemTy) : C.B.typeI8();
    ValueId lst = load_dynarray_ptr(C, objNode);   // generic ARC-pointer load
    if (lst == kNoValue) return;
    const auto args = collect_sequence_items(child_field(node, "ARGS"));

    // Lower an element-valued argument into a fresh inline temp slot and return
    // its address (i8*). Stores the element BY VALUE so the list owns its bytes:
    //   • fixed string — checked fixed-string copy into the inline slot
    //     (AGGREGATEVALUECOPY: a fixed string is not an SSA struct, so a plain
    //     store_ty would write garbage);
    //   • static array — bulk-copy the inline [n x T] buffer from its base
    //     address (impl_copy_aggregate declines a StaticArray because its value
    //     type decays to a pointer — mirror the dynarray/tuple inline copy);
    //   • record/tuple — impl_copy_aggregate bulk copy;
    //   • scalar — SSA store.
    auto elemArgToPtr = [&](const ::bucle::ast::BaseASTNode* argN) -> ValueId {
      lower_operand_once(C, argN);
      ValueId tmp = C.B.alloca_ty_hoisted(elemInlineBir,
                                          &C.currentFn->blocks.front(),
                                          C.allocaInsertIdx);
      if (elemSemTy && elemSemTy->kind == ::bucle::sem::TypeKind::FixedString) {
        ::bucle::lower::ops::impl_initialize_fixed_string(
            C, tmp, elemSemTy, argN);
        return tmp;
      }
      if (elemSemTy
          && elemSemTy->kind == ::bucle::sem::TypeKind::TaggedUnion) {
        (void)buchar_store_variant(C, tmp, elemSemTy, argN,
                                   /*overwrite=*/false);
        return tmp;
      }
      if (elemSemTy && elemSemTy->kind == ::bucle::sem::TypeKind::StaticArray
          && !elemSemTy->params.empty()) {
        ValueId srcAddr = kNoValue;
        auto ait = C.addr.find(argN);
        if (ait != C.addr.end()) srcAddr = ait->second;
        if (srcAddr == kNoValue) {
          auto vit = C.val.find(argN);
          if (vit != C.val.end()) srcAddr = vit->second;
        }
        if (srcAddr != kNoValue)
          C.B.memcpy(tmp, srcAddr, C.B.size_of_ty(elemInlineBir));
        return tmp;
      }
      // 1-22 (DG-1-22-C): `tmp` is a staging buffer handed to buchar_list_append /
      // buchar_list_insert, which copy in through the list's marked element
      // witness. Bulk-copy only — copying in here as well retained every ARC leaf
      // twice, and nothing ever destroys this buffer.
      if (buchar_copy_aggregate(
              C, elemSemTy, tmp, argN, /*sourceIsBorrowed=*/true,
              /*destinationIsStagingBuffer=*/true))
        return tmp;
      auto vit = C.val.find(argN);
      if (vit != C.val.end() && vit->second != kNoValue)
        C.B.store_ty(elemInlineBir, tmp,
                     buchar_widen_value_for_typed_store(
                         C, argN, elemSemTy, vit->second));
      return tmp;
    };
    auto destroyElemArgTemp = [&](ValueId tmp) {
      if (elemSemTy
          && elemSemTy->kind == ::bucle::sem::TypeKind::TaggedUnion)
        aggregate_arc_op(C, tmp, elemSemTy, /*destroy=*/2);
    };
    // Lower an integer-valued argument to its i64 SSA value.
    auto intArg = [&](const ::bucle::ast::BaseASTNode* argN) -> ValueId {
      lower_operand_once(C, argN);
      auto vit = C.val.find(argN);
      return (vit != C.val.end()) ? vit->second : kNoValue;
    };

    if (memberName == "len") {
      C.val[&node] = dynarray_rt_call(C, "buchar_list_len", i64Ty, {ptrTy}, {lst});
      return;
    }
    if (memberName == "capacity") {
      C.val[&node] = dynarray_rt_call(C, "buchar_list_capacity", i64Ty, {ptrTy}, {lst});
      return;
    }
    if (memberName == "append" && args.size() == 1) {
      if (append_list_plain_element(C, lst, elemSemTy, args[0])) return;
      ValueId ep = elemArgToPtr(args[0]);
      dynarray_rt_call(C, "buchar_list_append", voidTy, {ptrTy, ptrTy}, {lst, ep});
      destroyElemArgTemp(ep);
      return;
    }
    if (memberName == "insert" && args.size() == 2) {
      ValueId iv = intArg(args[0]);
      ValueId ep = elemArgToPtr(args[1]);
      if (iv == kNoValue) return;
      dynarray_rt_call(C, "buchar_list_insert", voidTy, {ptrTy, i64Ty, ptrTy},
                       {lst, iv, ep});
      destroyElemArgTemp(ep);
      return;
    }
    if (memberName == "pop") {
      // The runtime copies elemSize (inline) bytes into the temp, so the temp
      // must be inline-sized (LISTCONSISTENCYFIX) — a pointer-sized temp would
      // overflow for a static-array element.
      ValueId tmp = C.B.alloca_ty_hoisted(elemInlineBir,
                                          &C.currentFn->blocks.front(),
                                          C.allocaInsertIdx);
      if (args.empty()) {
        dynarray_rt_call(C, "buchar_list_pop_last", voidTy, {ptrTy, ptrTy},
                         {lst, tmp});
      } else {
        ValueId iv = intArg(args[0]);
        if (iv == kNoValue) return;
        dynarray_rt_call(C, "buchar_list_pop_at", voidTy, {ptrTy, i64Ty, ptrTy},
                         {lst, iv, tmp});
      }
      C.addr[&node] = tmp;
      // An inline-aggregate element (static array/record/tuple/fixed string) is
      // returned by address (the temp holds its inline bytes); scalars load.
      if (is_inline_aggregate_elem(elemSemTy))
        C.val[&node] = tmp;
      else
        C.val[&node] = load_element_value(C, elemSemTy, tmp);
      // BUCHAR/1-21: both pops MOVE the element out — `buchar_list_pop_last`
      // shrinks `len` and releases nothing, by its own contract — so an
      // ARC-owning element arrives here as a +1 the caller owns. Unbound
      // (`print(l.pop())`) no symbol names it. A DIRECT ARC element is an ARC
      // pointer and registers as one.
      if (::bucle::sem::helpers::isArcOwning(elemSemTy))
        C.noteArcTemp(C.val[&node]);
      // BUCHAR/1-22: an inline AGGREGATE element moves out exactly the same way,
      // but the temp is an alloca — arc_release is the wrong operation, so it
      // belongs to the aggregate registry 1-21 deferred it to. Its ARC leaves
      // arrive owned and nothing else names them, so without this the leaves of
      // every popped aggregate element leaked: `ps, pn = lst.pop();` retains the
      // string into `ps` and the moved-out reference was simply dropped.
      else if (::bucle::sem::helpers::transitivelyOwnsArc(elemSemTy))
        C.noteArcAggregateTemp(tmp, elemSemTy);
      return;
    }
    if (memberName == "remove" && args.size() == 1) {
      ValueId ep = elemArgToPtr(args[0]);
      // String and variant elements have value equality that cannot be reduced
      // to comparing their inline bytes: strings compare content, and variants
      // compare their tag followed by the active payload.
      const char* removeFn = "buchar_list_remove";
      if (elemSemTy && elemSemTy->kind == ::bucle::sem::TypeKind::String)
        removeFn = "buchar_list_remove_str";
      else if (elemSemTy
               && elemSemTy->kind == ::bucle::sem::TypeKind::TaggedUnion)
        removeFn = "buchar_list_remove_variant";
      // BUCHAR/5-40 (DG-5-40-A): an aggregate or collection element compares by
      // value through its set key witness, so equal string and collection
      // leaves match although they are other objects. Semantics refuses an
      // ARC-owning element no witness covers; any other element the witness
      // does not cover owns no ARC and stays on the byte compare.
      else if (is_inline_aggregate_elem(elemSemTy)
               || ::bucle::sem::helpers::isArcOwning(elemSemTy)) {
        const std::string kw = ::bucle::lower::ops::impl_ensure_set_key_witness(
            C, elemSemTy, buchar_set_key_fns());
        if (!kw.empty()) {
          auto* wPtrTy = C.B.typePtr(C.B.typeFnV(i64Ty, {i64Ty, ptrTy, ptrTy}));
          ValueId waddr = C.B.fn_addr(kw, wPtrTy);
          dynarray_rt_call(C, "buchar_list_remove_with", voidTy,
                           {ptrTy, ptrTy, ptrTy}, {lst, ep, waddr});
          destroyElemArgTemp(ep);
          return;
        }
      }
      dynarray_rt_call(C, removeFn, voidTy, {ptrTy, ptrTy}, {lst, ep});
      destroyElemArgTemp(ep);
      return;
    }
    if (memberName == "extend" && args.size() == 1) {
      ValueId other = load_dynarray_ptr(C, args[0]);
      if (other == kNoValue) return;
      dynarray_rt_call(C, "buchar_list_extend", voidTy, {ptrTy, ptrTy},
                       {lst, other});
      return;
    }
    if (memberName == "reverse") {
      dynarray_rt_call(C, "buchar_list_reverse", voidTy, {ptrTy}, {lst});
      return;
    }
    if (memberName == "clear") {
      dynarray_rt_call(C, "buchar_list_clear", voidTy, {ptrTy}, {lst});
      return;
    }
    return;
  }

  // ── Set members and methods (BUCHAR-5-5) ───────────────────────────────
  if (arrTy && arrTy->kind == ::bucle::sem::TypeKind::HashSet) {
    auto* ptrTy  = C.B.typePtr(C.B.typeI8());
    auto* i64Ty  = C.B.typeI64();
    auto* voidTy = C.B.typeVoid();
    const ::bucle::sem::Type* elemSemTy =
        arrTy->params.empty() ? nullptr : arrTy->params[0];
    ValueId set = load_dynarray_ptr(C, objNode);   // generic ARC-pointer load
    if (set == kNoValue) return;
    const auto args = collect_sequence_items(child_field(node, "ARGS"));
    if (memberName == "len") {
      C.val[&node] = dynarray_rt_call(C, "buchar_set_len", i64Ty, {ptrTy}, {set});
      return;
    }
    if (memberName == "add" && args.size() == 1) {
      ValueId ep = emit_set_elem_to_ptr(C, elemSemTy, args[0]);
      // Runtime returns 1/0 (newly-added?), discarded — the method is void.
      dynarray_rt_call(C, "buchar_set_add", i64Ty, {ptrTy, ptrTy}, {set, ep});
      return;
    }
    if (memberName == "remove" && args.size() == 1) {
      ValueId ep = emit_set_elem_to_ptr(C, elemSemTy, args[0]);
      dynarray_rt_call(C, "buchar_set_remove", i64Ty, {ptrTy, ptrTy}, {set, ep});
      return;
    }
    if (memberName == "contains" && args.size() == 1) {
      ValueId ep = emit_set_elem_to_ptr(C, elemSemTy, args[0]);
      ValueId r = dynarray_rt_call(C, "buchar_set_contains", i64Ty, {ptrTy, ptrTy},
                                   {set, ep});
      // .contains → bool (i1): normalise the runtime's i64 0/1.
      C.val[&node] = C.B.icmp_i64(::bucle::bir::ICmpPred::NE, r, C.B.const_i64(0));
      return;
    }
    if (memberName == "clear") {
      dynarray_rt_call(C, "buchar_set_clear", voidTy, {ptrTy}, {set});
      return;
    }
    return;
  }

  if (arrTy && arrTy->kind == ::bucle::sem::TypeKind::HashMap
      && arrTy->params.size() >= 2) {
    auto* ptrTy = C.B.typePtr(C.B.typeI8());
    auto* i64Ty = C.B.typeI64();
    auto* voidTy = C.B.typeVoid();
    ValueId assoc = load_dynarray_ptr(C, objNode);
    if (assoc == kNoValue) return;
    const auto args = collect_sequence_items(child_field(node, "ARGS"));
    const auto* keyTy = arrTy->params[0];
    const auto* valueTy = arrTy->params[1];
    if (memberName == "len") {
      C.val[&node] = dynarray_rt_call(
          C, "buchar_assoc_len", i64Ty, {ptrTy}, {assoc});
      return;
    }
    if ((memberName == "insert" || memberName == "put")
        && args.size() == 2) {
      ValueId key = buchar_materialize_key_view(C, args[0]);
      if (key == kNoValue) key = emit_set_elem_to_ptr(C, keyTy, args[0]);
      ValueId value = emit_set_elem_to_ptr(C, valueTy, args[1]);
      if (key == kNoValue || value == kNoValue) return;
      if (memberName == "insert") {
        dynarray_rt_call(C, "buchar_assoc_insert", voidTy,
                         {ptrTy, ptrTy, ptrTy}, {assoc, key, value});
      } else {
        ValueId inserted = dynarray_rt_call(
            C, "buchar_assoc_put", i64Ty,
            {ptrTy, ptrTy, ptrTy}, {assoc, key, value});
        C.val[&node] = C.B.icmp_i64(
            ::bucle::bir::ICmpPred::NE, inserted, C.B.const_i64(0));
      }
      return;
    }
    if ((memberName == "remove" || memberName == "contains")
        && args.size() == 1) {
      ValueId key = emit_set_elem_to_ptr(C, keyTy, args[0]);
      if (key == kNoValue) return;
      if (memberName == "remove") {
        dynarray_rt_call(C, "buchar_assoc_remove", voidTy,
                         {ptrTy, ptrTy}, {assoc, key});
      } else {
        ValueId present = dynarray_rt_call(
            C, "buchar_assoc_contains", i64Ty, {ptrTy, ptrTy, ptrTy},
            {assoc, key, assoc_key_witness(C, keyTy)});
        C.val[&node] = C.B.icmp_i64(
            ::bucle::bir::ICmpPred::NE, present, C.B.const_i64(0));
      }
      return;
    }
    if (memberName == "clear") {
      dynarray_rt_call(C, "buchar_assoc_clear", voidTy, {ptrTy}, {assoc});
      return;
    }
    return;
  }

  // ── PhysicalQuantity dot-specifiers (PU-D) ─────────────────────────────
  if (arrTy && arrTy->kind == ::bucle::sem::TypeKind::PhysicalQuantity
      && arrTy->arraySize == 0) {
    // Ensure the object's f64 value is available.
    auto ovIt = C.val.find(objNode);
    if (ovIt == C.val.end() || ovIt->second == kNoValue) {
      if (C.lowerExprCallback) C.lowerExprCallback(objNode);
      ovIt = C.val.find(objNode);
    }
    if (ovIt == C.val.end() || ovIt->second == kNoValue) return;
    ValueId objVal = ovIt->second;

    // String specifiers: value is pre-computed at sem time as a ConstValue::String.
    if (memberName == "dim" || memberName == "unit" || memberName == "baseunit") {
      if (!C.S) return;
      auto cvIt = C.S->constValue.find(&node);
      if (cvIt == C.S->constValue.end() ||
          cvIt->second.kind != ::bucle::sem::ConstValue::Kind::String) return;
      const std::string& strVal = cvIt->second.stringValue;
      // Declare buchar_string_from_literal if not already present.
      auto* fromLitFn = find_function(C.M, "buchar_string_from_literal");
      if (!fromLitFn) {
        fromLitFn = &C.B.createFunction(
            "buchar_string_from_literal",
            C.B.typeFnV(C.B.typePtr(C.B.typeI8()),
                        {C.B.typePtr(C.B.typeI8()), C.B.typeI64()}));
      }
      ValueId raw  = C.B.const_cstr(strVal.c_str());
      ValueId len  = C.B.const_i64(static_cast<long long>(strVal.size()));
      C.val[&node] = C.B.call(*fromLitFn, {raw, len},
                               C.B.typePtr(C.B.typeI8()));
      // BUCHAR/1-21: `buchar_string_from_literal` returns a fresh +1, exactly as
      // it does for a string literal — which core already registers through
      // impl_emit_const_cstr's arcOwned. A specifier read unbound
      // (`print(q.unit)`) had no owner.
      C.noteArcTemp(C.val[&node]);
      return;
    }

    // Physical value = stored f64 * declared type's scale (e.g. 3 km * 1000 = 3000 m).
    double typeScale = arrTy->scale;

    // .basemag — the value in coherent base units.
    if (memberName == "basemag") {
      ValueId physVal = objVal;
      if (std::abs(typeScale - 1.0) > 1e-15)
        physVal = C.B.mul_f64(objVal, C.B.const_f64(typeScale));
      C.val[&node] = physVal;
      return;
    }

    // .mag[U] and .view[U] — look up the unit name stored during sem.
    if (memberName == "mag" || memberName == "view") {
      if (!C.S) return;
      auto unitIt = C.S->dotSpecifierUnits.find(&node);
      if (unitIt == C.S->dotSpecifierUnits.end()) return;
      const std::string& unitName = unitIt->second;

      // factor = typeScale / uScale  (declared-type units → target unit U).
      // U is read as semantics read it: in the node's own system (BUCHAR/2-5).
      double uScale = 1.0;
      {
        const auto unit =
            ::bucle::langs::buchar::sem::buchar_lookup_dim_name(*C.S, &node, unitName);
        if (unit.entry) uScale = unit.entry->scale;
      }
      double factor = typeScale / uScale;
      ValueId scaledVal = objVal;
      if (std::abs(factor - 1.0) > 1e-15) {
        scaledVal = C.B.mul_f64(objVal, C.B.const_f64(factor));
      }

      if (memberName == "mag") {
        C.val[&node] = scaledVal;
        return;
      }

      // .view[U] — format as "value [unit]" string.
      auto* fmtFn = find_function(C.M, "buchar_format_quantity");
      if (!fmtFn) {
        fmtFn = &C.B.createFunction(
            "buchar_format_quantity",
            C.B.typeFnV(C.B.typePtr(C.B.typeI8()),
                        {C.B.typeF64(), C.B.typePtr(C.B.typeI8())}));
      }
      ValueId unitStr = C.B.const_cstr(unitName.c_str());
      C.val[&node] = C.B.call(*fmtFn, {scaledVal, unitStr},
                               C.B.typePtr(C.B.typeI8()));
      C.noteArcTemp(C.val[&node]);   // 1-21: a fresh formatted string
      return;
    }
    return;
  }

  if (!arrTy || arrTy->kind != ::bucle::sem::TypeKind::StaticArray) return;

  const auto& dims = arrTy->arrayDims;
  long long N = static_cast<long long>(dims.size());

  if (memberName == "rank") {
    C.val[&node] = C.B.const_i64(N);
    return;
  }

  if (memberName == "dimensions") {
    const auto* argsNode = child_field(node, "ARGS");
    if (argsNode) {
      // .dimensions(n) — method-call form: emit a single compile-time dimension.
      const auto* argValueNode = child_field(*argsNode, "VALUE");
      if (argValueNode && C.S) {
        if (C.lowerExprCallback) C.lowerExprCallback(argValueNode);
        auto cvIt = C.S->constValue.find(argValueNode);
        if (cvIt != C.S->constValue.end() &&
            cvIt->second.kind == ::bucle::sem::ConstValue::Kind::Int) {
          long long k = cvIt->second.intValue;
          if (k >= 0 && k < N)
            C.val[&node] = C.B.const_i64(dims[static_cast<std::size_t>(k)]);
        } else {
          // Runtime index: build the array and GEP into it.
          ValueId dimsPtr = C.B.alloca_array_const(
              C.B.typeI64(), N, &C.currentFn->blocks.front(), C.allocaInsertIdx);
          for (long long k = 0; k < N; ++k) {
            ValueId kptr = C.B.gep(C.B.typeI64(), dimsPtr, C.B.const_i64(k));
            C.B.store_ty(C.B.typeI64(), kptr, C.B.const_i64(dims[static_cast<std::size_t>(k)]));
          }
          auto idxIt = C.val.find(argValueNode);
          if (idxIt != C.val.end() && idxIt->second != kNoValue) {
            ValueId elemPtr = C.B.gep(C.B.typeI64(), dimsPtr, idxIt->second);
            C.val[&node] = C.B.load_ty(C.B.typeI64(), elemPtr);
          }
        }
      }
      return;
    }
    // Plain .dimensions (no args) — hoist an i64[N] array for downstream use.
    ValueId dimsPtr = C.B.alloca_array_const(
        C.B.typeI64(), N, &C.currentFn->blocks.front(), C.allocaInsertIdx);
    for (long long k = 0; k < N; ++k) {
      ValueId kptr = C.B.gep(C.B.typeI64(), dimsPtr, C.B.const_i64(k));
      C.B.store_ty(C.B.typeI64(), kptr, C.B.const_i64(dims[static_cast<std::size_t>(k)]));
    }
    C.val[&node] = dimsPtr;
    return;
  }
}

// BUCHAR/5-26: a type a bracket literal builds. Mirrors the semantic
// `buchar_literal_nesting_depth > 0` test that decides how a nested literal's
// levels are partitioned; the two must agree or lowering reads a shape semantics
// did not check.
static bool buchar_literal_builds_type(const ::bucle::sem::Type* t) {
  using K = ::bucle::sem::TypeKind;
  return t && (t->kind == K::StaticArray || t->kind == K::DynArray
            || t->kind == K::List || t->kind == K::HashSet
            || t->kind == K::HashMap);
}

// BUCHAR/5-26: fill inline static-array storage whose ELEMENT type is itself
// built from a bracket literal. Walks only this array's own dimension levels and
// hands each slot's sub-literal to the element type's own construction path, so
// an inline `array` element recurses into its buffer while a `dynarray`/`list`/
// `set` element is constructed and its ARC pointer stored.
static void store_static_array_literal_of_collection(
    Context& C, ValueId basePtr,
    const ::bucle::sem::Type* arrSemTy,
    const ::bucle::ast::BaseASTNode* litNode) {
  const ::bucle::sem::Type* elemSemTy = arrSemTy->params[0];
  ::bucle::bir::Type* elemTy = sem_to_bir_inline(C, elemSemTy);
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  const long long rank =
      static_cast<long long>(arrSemTy->arrayDims.empty() ? 1
                                                         : arrSemTy->arrayDims.size());
  const long long total = arrSemTy->arraySize > 0 ? arrSemTy->arraySize : 0;

  // Collect the element slots in row-major order: the nodes sitting exactly
  // `rank` bracket levels down. Semantics has already checked every extent at
  // those levels (buchar_claim_dense_literal_of_collection), so a shape that
  // reaches here is well formed; the `total` guard stays as a defensive clamp.
  std::vector<const ::bucle::ast::BaseASTNode*> slots;
  std::function<void(const ::bucle::ast::BaseASTNode*, long long)> walk =
      [&](const ::bucle::ast::BaseASTNode* n, long long level) {
    if (!n) return;
    std::string tn;
    ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(n->nodeTypeId(), tn);
    if (level < rank && tn.find("ArrayLiteralASTNode") != std::string::npos) {
      const ::bucle::ast::BaseASTNode* head = nullptr;
      n->getField("ELEMENTS", head);
      for (const auto* item : collect_sequence_items(head)) walk(item, level + 1);
      return;
    }
    slots.push_back(n);
  };
  walk(litNode, 0);

  long long idx = 0;
  for (const auto* slot : slots) {
    if (idx >= total) break;
    ValueId elemPtr = C.B.gep(elemTy, basePtr, C.B.const_i64(idx));
    if (elemSemTy->kind == ::bucle::sem::TypeKind::StaticArray) {
      // Inline element: recurse into its own buffer at this slot's address.
      store_static_array_literal(C, elemPtr, elemSemTy, slot);
    } else {
      // ARC-pointer element: build the collection from its sub-literal and MOVE
      // the result in. Semantics stamped the sub-literal with the element type,
      // which is what lets the generic expression path build a list or set from
      // it; a dynarray goes through its own constructor so extents are applied.
      ValueId v = kNoValue;
      if (elemSemTy->kind == ::bucle::sem::TypeKind::DynArray) {
        v = construct_dynarray_value(C, elemSemTy, slot, ptrTy, nullptr);
      } else if (C.lowerExprCallback) {
        C.lowerExprCallback(slot);
        auto vit = C.val.find(slot);
        if (vit != C.val.end()) v = vit->second;
        // The array owns what it stores, so an OWNED value stops being a
        // statement temporary — the same move the scalar-leaf path makes
        // (1-11/R1). B3b-(2): a BORROWED collection slot is deep-cloned instead,
        // because storing its pointer unretained left the array and the source
        // variable each releasing the one allocation.
        v = copyin_arc_decl_value(C, slot, elemSemTy, v);
      }
      if (v == kNoValue) v = emit_class1_default_value(C, elemSemTy, nullptr, ptrTy);
      if (v != kNoValue) C.B.store_ty(ptrTy, elemPtr, v);
    }
    ++idx;
  }

  // DG-INIT-B: `[]` is the zero-fill shorthand and names no slots at all, so
  // every element is the empty collection its own declaration would have built.
  // Without this the elements keep the null the zero-init wrote and the first
  // runtime call on one dereferences it — the same silent failure slice 1 fixed
  // for an uninitialised array, reached here through the literal instead.
  for (; idx < total; ++idx) {
    if (elemSemTy->kind == ::bucle::sem::TypeKind::StaticArray) continue;
    ValueId v = emit_class1_default_value(C, elemSemTy, nullptr, ptrTy);
    if (v != kNoValue)
      C.B.store_ty(ptrTy, C.B.gep(elemTy, basePtr, C.B.const_i64(idx)), v);
  }
}

// Store an array-literal (possibly nested) into inline static-array storage at
// `basePtr`, row-major. Mirrors the static-array variable initializer path so a
// static-array record field (`Row(values=[1, 2])`) is initialised inline rather
// than silently dropped.
static void store_static_array_literal(
    Context& C, ValueId basePtr,
    const ::bucle::sem::Type* arrSemTy,
    const ::bucle::ast::BaseASTNode* litNode) {
  if (!C.lowerExprCallback || !litNode || !arrSemTy
      || arrSemTy->kind != ::bucle::sem::TypeKind::StaticArray
      || arrSemTy->params.empty())
    return;
  const ::bucle::sem::Type* elemSemTy = arrSemTy->params[0];
  // Storage type: this drives both the GEP stride and the element store, and a
  // narrow element buffer is packed at its declared width (BUCHAR/1-13).
  ::bucle::bir::Type* elemTy = sem_to_bir_storage(C, elemSemTy);
  const long long total = arrSemTy->arraySize > 0 ? arrSemTy->arraySize : 1;

  // BUCHAR/5-26: an element type built from its own bracket literal owns the
  // nesting levels below this array's dimensions, so each slot is one sub-literal
  // rather than a run of scalars. The flatten below would run straight through
  // that boundary and produce more leaves than the array has slots, which the
  // overlong guard then discarded wholesale — the silent garbage read for
  // `array[array[int, 2], 2] = [[1, 2], [3, 4]]`.
  if (buchar_literal_builds_type(elemSemTy)) {
    store_static_array_literal_of_collection(C, basePtr, arrSemTy, litNode);
    return;
  }

  std::vector<const ::bucle::ast::BaseASTNode*> leaves;
  std::function<void(const ::bucle::ast::BaseASTNode*)> flatten =
      [&](const ::bucle::ast::BaseASTNode* n) {
    std::string tn;
    ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(n->nodeTypeId(), tn);
    if (tn.find("ArrayLiteralASTNode") != std::string::npos) {
      const ::bucle::ast::BaseASTNode* head = nullptr;
      n->getField("ELEMENTS", head);
      for (const auto* item : collect_sequence_items(head)) flatten(item);
    } else {
      leaves.push_back(n);
    }
  };
  flatten(litNode);
  if (leaves.empty() || static_cast<long long>(leaves.size()) > total) return;

  const bool elemFixed =
      elemSemTy && elemSemTy->kind == ::bucle::sem::TypeKind::FixedString;
  long long idx = 0;
  for (const auto* leaf : leaves) {
    ValueId elemPtr = C.B.gep(elemTy, basePtr, C.B.const_i64(idx));
    if (elemSemTy
        && elemSemTy->kind == ::bucle::sem::TypeKind::TaggedUnion) {
      (void)buchar_store_variant(C, elemPtr, elemSemTy, leaf,
                                 /*overwrite=*/false);
      ++idx;
      continue;
    }
    if (elemFixed) {
      ::bucle::lower::ops::impl_initialize_fixed_string(
          C, elemPtr, elemSemTy, leaf);
      ++idx;
      continue;
    }
    C.lowerExprCallback(leaf);
    if (buchar_copy_aggregate(C, elemSemTy, elemPtr, leaf)) {
      ++idx;
      continue;
    }
    auto vit = C.val.find(leaf);
    if (vit != C.val.end() && vit->second != kNoValue) {
      // 1-11/R1: an OWNED ARC element is MOVED into the array — the store takes
      // the pointer without retaining — so the array now owns it and it stops
      // being a frame temporary. `var t: array[string, 3] = ["a", "b", "c"];` is
      // exactly that shape: without this the literals are freed and the array
      // reads back garbage.
      //
      // B3b-(2): withdrawing a borrowed element WAS a no-op, and then its pointer
      // was stored unretained anyway — the array and the variable both owned it
      // and both released it. copyin_arc_decl_value moves an owned rvalue and
      // retains / deep-clones a borrowed one, from the registry rather than the
      // expression's shape.
      ::bucle::lower::ops::impl_store_scalar(
          C, elemSemTy, elemTy, elemPtr,
          buchar_value_for_typed_store(C, leaf, elemSemTy, vit->second));
    }
    ++idx;
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// impl_buchar_lower_record_construct  (BUCHAR-5-6 Sub-phase C)
//
// Lowers Point(x=1.0, y=2.0) when the callee is a TypeName with Record type:
//   1. Alloca a struct of the record type in the entry block.
//   2. For each named arg: find the field index by name, lower the value,
//      GEP to the field pointer, and store the value.
//   3. C.addr[node] = the alloca; consumers keep the aggregate address-only.
// Positional args are matched left-to-right against the field order.
// ─────────────────────────────────────────────────────────────────────────────
static void impl_buchar_lower_record_construct(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& calleeField,
    const std::string& argumentsField) {

    if (!C.S || !C.currentFn) return;

    const auto* calleeNode = child_field(node, calleeField);
    if (!calleeNode) return;
    auto sit = C.S->resolvedSymbol.find(calleeNode);
    if (sit == C.S->resolvedSymbol.end() || !sit->second) return;
    const auto* recTy = sit->second->declaredType;
    if (!recTy || recTy->kind != ::bucle::sem::TypeKind::Record) return;

    ::bucle::bir::Type* recBirTy = sem_to_bir(C, recTy);
    ValueId structPtr = C.B.alloca_ty_hoisted(
        recBirTy, &C.currentFn->blocks.front(), C.allocaInsertIdx);

    // BUCHAR/5-26: the construct temp is a bare alloca, so any field neither
    // defaulted nor passed keeps stack garbage — and the consumer memcpys the
    // whole struct out. That is harmless for a POD field but not for an
    // ARC-owning one, whose scope-exit witness would release a garbage pointer.
    // Zero the temp first so every unwritten ARC leaf reads null, mirroring the
    // hoisted zero-init a declared aggregate local already gets (5-22).
    if (::bucle::sem::helpers::transitivelyOwnsArc(recTy))
        C.B.memset(structPtr, C.B.const_i64(0),
                   C.B.size_of_ty(sem_to_bir_inline(C, recTy)));

    // BUCHAR/5-26: which fields the default and argument passes below actually
    // write. A collection field left unwritten by both must be default-
    // constructed (it is an ARC pointer, and null is not an empty collection);
    // constructing it up front instead would leak whatever those passes store
    // over it. `fieldNames` and `fieldTypes` are filled in lockstep by the record
    // declaration hook; sizing to the longer of the two keeps the default pass
    // (which walks names) and the construction pass (which walks types) in range
    // whatever happens upstream.
    std::vector<bool> fieldWritten(
        std::max(recTy->fieldNames.size(), recTy->fieldTypes.size()), false);

    // Emit default values for all fields first; provided args will overwrite later.
    if (C.lowerExprCallback && sit->second->declNode) {
        const ::bucle::ast::BaseASTNode* bodyNode = nullptr;
        sit->second->declNode->getField("BODY", bodyNode);
        if (bodyNode) {
            const ::bucle::ast::BaseASTNode* fdn = nullptr;
            bodyNode->getField("FIELDS", fdn);
            std::size_t fi = 0;
            std::unordered_set<const ::bucle::ast::BaseASTNode*> seenFd;
            while (fdn && seenFd.insert(fdn).second && fi < recTy->fieldNames.size()) {
                const ::bucle::ast::BaseASTNode* defNode = nullptr;
                fdn->getField("DEFAULT", defNode);
                if (defNode) {
                    const auto* fSemTy = recTy->fieldTypes[fi];
                    fieldWritten[fi] = true;
                    ValueId fp = C.B.gep_struct(recBirTy, structPtr, static_cast<unsigned>(fi));
                    if (fSemTy
                        && fSemTy->kind == ::bucle::sem::TypeKind::TaggedUnion) {
                        (void)buchar_store_variant(C, fp, fSemTy, defNode,
                                                   /*overwrite=*/false);
                    } else if (fSemTy
                               && fSemTy->kind == ::bucle::sem::TypeKind::FixedString) {
                        // FS-6(a): a fixed-string field default is a checked init
                        // into the inline field storage, not a struct store.
                        ::bucle::lower::ops::impl_initialize_fixed_string(
                            C, fp, fSemTy, defNode);
                    } else if (fSemTy
                               && fSemTy->kind == ::bucle::sem::TypeKind::StaticArray) {
                        store_static_array_literal(C, fp, fSemTy, defNode);
                    } else if (fSemTy
                               && (fSemTy->kind == ::bucle::sem::TypeKind::Record
                                   || fSemTy->kind == ::bucle::sem::TypeKind::Tuple)) {
                        // BUCLE/RUNTIME-9: an inline record/tuple field DEFAULT
                        // takes the same bulk-copy discipline the argument arm
                        // below already applies. The scalar store beneath used to
                        // cover it because a tuple literal published no address
                        // and owned nothing that outlived the store; now that it
                        // is a registered owned aggregate rvalue, storing its
                        // struct value moved the leaves into the field while
                        // leaving the literal on the statement frame, and the
                        // drain released what the record had just taken.
                        C.lowerExprCallback(defNode);
                        // BUCHAR/1-24: a named record/tuple default (`inner: Inner
                        // = base;`) exposes no address of its own, so this arm used
                        // to find none and emit no copy at all, leaving the field
                        // holding stack garbage.
                        ValueId srcAddr =
                            buchar_inline_aggregate_source_address(
                                C, defNode, fSemTy);
                        if (srcAddr != kNoValue && srcAddr != fp) {
                            C.B.memcpy(fp, srcAddr,
                                       C.B.size_of_ty(sem_to_bir_inline(C, fSemTy)));
                            if (arc_init_is_borrowed(C, defNode))
                                aggregate_arc_op(C, fp, fSemTy, /*copy-in=*/0);
                            else
                                C.consumeArcAggregateTemp(srcAddr);
                        }
                    } else {
                        C.lowerExprCallback(defNode);
                        auto dv = C.val.find(defNode);
                        if (dv != C.val.end() && dv->second != kNoValue) {
                            ::bucle::bir::Type* ft = sem_to_bir(C, fSemTy);
                            // 5-26: the temp must genuinely OWN every ARC field
                            // it stores, because the consumer now moves it
                            // rather than copying it in. A raw store left an
                            // owned rvalue (a string literal) still registered
                            // as a statement temp, so the statement boundary
                            // freed the value the record had just taken — and a
                            // borrowed source was stored without a retain.
                            C.B.store_ty(ft, fp,
                                buchar_value_for_typed_store(
                                    C, defNode, fSemTy, dv->second));
                        }
                    }
                }
                const ::bucle::ast::BaseASTNode* nxt = nullptr;
                fdn->getField("NEXT", nxt);
                fdn = nxt;
                ++fi;
            }
        }
    }

    const auto* argNode = child_field(node, argumentsField);
    std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
    std::size_t positionalIdx = 0;
    while (argNode && seen.insert(argNode).second) {
        const auto* argNameNode = child_field(*argNode, "NAME");
        const auto* valueNode   = child_field(*argNode, "VALUE");

        std::size_t fieldIdx = recTy->fieldNames.size(); // sentinel = not found
        if (argNameNode) {
            // Named argument: look up by name
            std::string argName;
            argNameNode->getFieldStr("name", argName);
            for (std::size_t i = 0; i < recTy->fieldNames.size(); ++i) {
                if (recTy->fieldNames[i] == argName) { fieldIdx = i; break; }
            }
        } else {
            // Positional argument
            if (positionalIdx < recTy->fieldNames.size())
                fieldIdx = positionalIdx;
            ++positionalIdx;
        }

        if (fieldIdx < recTy->fieldNames.size() && valueNode) {
            const auto* fSemTy = recTy->fieldTypes[fieldIdx];
            // BUCHAR/1-22 (DG-1-22-D): a field the DEFAULT loop above already
            // wrote holds a value this temp owns — `name: string = ""` was
            // materialised through copyin_arc_decl_value. Storing an argument over
            // it dropped that reference with nothing left to release it, so
            // `Person(name = "Ada")` leaked the `""` it never used. Release the old
            // value first, the same release-before-overwrite discipline
            // reassignment uses; the field is then written exactly as before.
            const bool overwritesDefault = fieldWritten[fieldIdx];
            fieldWritten[fieldIdx] = true;
            ValueId fieldPtr = C.B.gep_struct(recBirTy, structPtr,
                static_cast<unsigned>(fieldIdx));
            if (overwritesDefault && fSemTy) {
                if (::bucle::sem::helpers::isArcOwning(fSemTy)) {
                    auto* fptrTy = C.B.typePtr(C.B.typeI8());
                    C.B.arc_release(C.B.load_ty(fptrTy, fieldPtr));
                } else if (::bucle::sem::helpers::transitivelyOwnsArc(fSemTy)) {
                    aggregate_arc_op(C, fieldPtr, fSemTy, /*destroy=*/2);
                }
            }
            if (fSemTy
                && fSemTy->kind == ::bucle::sem::TypeKind::TaggedUnion) {
                // The default payload, if any, was released above. Build the
                // replacement in-place without asking the variant store to
                // release it a second time.
                (void)buchar_store_variant(C, fieldPtr, fSemTy, valueNode,
                                           /*overwrite=*/false);
            } else if (fSemTy
                       && fSemTy->kind == ::bucle::sem::TypeKind::FixedString) {
                // FS-6(a): a fixed-string field argument is a checked init into
                // the inline field storage (length + payload + terminator), with
                // compile-/run-time overflow handling, not a struct store.
                ::bucle::lower::ops::impl_initialize_fixed_string(
                    C, fieldPtr, fSemTy, valueNode);
            } else if (fSemTy
                       && fSemTy->kind == ::bucle::sem::TypeKind::StaticArray) {
                // A static-array field argument (`Row(values=[1, 2])`) initialises
                // the inline array storage element-by-element.
                //
                // BUCHAR/1-70: semantics now types this literal against the field,
                // so the engine's post-order walk has already built it into a
                // buffer of its own, as it does a tuple literal's element
                // (BUCHAR/1-22). Re-materialising it built every element twice and
                // leaked the first set; take the buffer and move its leaves in.
                ValueId litAddr = kNoValue;
                if (node_type_is(*valueNode, "ArrayLiteralASTNode")) {
                    auto lait = C.addr.find(valueNode);
                    if (lait != C.addr.end()) litAddr = lait->second;
                    if (litAddr == kNoValue) {
                        auto lvit = C.val.find(valueNode);
                        if (lvit != C.val.end()) litAddr = lvit->second;
                    }
                }
                if (litAddr != kNoValue) {
                    C.B.memcpy(fieldPtr, litAddr,
                               C.B.size_of_ty(sem_to_bir_inline(C, fSemTy)));
                    C.consumeArcAggregateTemp(litAddr);
                } else {
                    store_static_array_literal(C, fieldPtr, fSemTy, valueNode);
                }
            } else if (fSemTy
                       && (fSemTy->kind == ::bucle::sem::TypeKind::Record
                           || fSemTy->kind == ::bucle::sem::TypeKind::Tuple)) {
                // B3b Stage D3: an inline record/tuple field argument is bulk-copied
                // from the argument's exposed address (a scalar store would write a
                // decayed pointer, corrupting the inline struct — the record-in-
                // record bug). The arg is typically an owned rvalue (`Inner(...)`),
                // so move (memcpy); copy-in its ARC leaves via the per-type witness
                // only for a borrowed arg (identifier/field/subscript), so a whole
                // record copy still deep-clones recursively.
                lower_operand_once(C, valueNode);
                // BUCHAR/1-24: resolve the source address through the shared
                // helper. A bare identifier (`Outer(inner=bound)`) exposes no
                // `C.addr`, and the old addr-then-val order handed the memcpy the
                // loaded struct SSA value instead of its slot, which BIR
                // verification rejects.
                ValueId srcAddr =
                    buchar_inline_aggregate_source_address(
                        C, valueNode, fSemTy);
                if (srcAddr != kNoValue && srcAddr != fieldPtr) {
                    C.B.memcpy(fieldPtr, srcAddr,
                               C.B.size_of_ty(sem_to_bir_inline(C, fSemTy)));
                    if (arc_init_is_borrowed(C, valueNode))
                        aggregate_arc_op(C, fieldPtr, fSemTy, /*copy-in=*/0);
                    else
                        // 5-26: an owned inner-record rvalue is moved into this
                        // field, so it stops being a statement temporary.
                        C.consumeArcAggregateTemp(srcAddr);
                }
            } else {
                lower_operand_once(C, valueNode);
                auto vit = C.val.find(valueNode);
                if (vit != C.val.end() && vit->second != kNoValue) {
                    ::bucle::bir::Type* fieldBirTy = sem_to_bir(C, fSemTy);
                    // 5-26: same ownership rule as the field-default path above —
                    // the temp owns what it stores, so a borrowed argument is
                    // retained/cloned and an owned one stops being a statement
                    // temp. Previously the consumer's unconditional copy-in
                    // covered both, at the cost of a leaked original.
                    ::bucle::lower::ops::impl_store_scalar(
                        C, fSemTy, fieldBirTy, fieldPtr,
                        buchar_value_for_typed_store(
                            C, valueNode, fSemTy, vit->second));
                }
            }
        }

        argNode = child_field(*argNode, "NEXT");
    }

    // BUCHAR/5-26: default-construct every collection field the passes above left
    // unwritten, so `R()` on a record with a `dynarray`/`list`/`set` field yields
    // an empty collection rather than the null the zero-init leaves. A nested
    // inline aggregate field is walked too, so a record of records composes.
    for (std::size_t fi = 0; fi < recTy->fieldTypes.size(); ++fi) {
        if (fieldWritten[fi]) continue;
        const auto* fSemTy = recTy->fieldTypes[fi];
        if (!::bucle::sem::helpers::transitivelyOwnsArc(fSemTy)) continue;
        // 1-30: one call for every leaf kind. The leaf/aggregate split used to be
        // repeated here, and it disagreed with the walker about `string`, so a
        // `string` field left unbound by the constructor stayed null.
        construct_arc_value_at(
            C, C.B.gep_struct(recBirTy, structPtr, static_cast<unsigned>(fi)),
            fSemTy);
    }

    // BUCHAR/5-26: the temp now OWNS every ARC field it holds, so an unbound
    // record rvalue — `print(R().l.len)`, where nothing binds the record — must
    // release those fields at the statement boundary. Registering it here is the
    // aggregate counterpart of `noteArcTemp` on a collection constructor's
    // result; a consumer that MOVES the temp (a declaration, an assignment, an
    // enclosing aggregate) withdraws it with `consumeArcAggregateTemp`, exactly
    // as a moved pointer is withdrawn. Registration is opt-in, so a site that
    // forgets to withdraw leaks in the pre-existing direction rather than
    // freeing a value its new owner still holds.
    if (::bucle::sem::helpers::transitivelyOwnsArc(recTy)) {
        // The drain dispatches through the per-type witness, and until now the
        // witness was only ever ensured at an ARC-owning aggregate DECLARATION.
        // A record that is constructed but never declared — exactly the unbound
        // rvalue this registration exists for — had none, so the drain would
        // find nothing to call and the fields would leak anyway. Emission is
        // by-name and emit-once, so ensuring it here costs nothing when a
        // declaration already did.
        (void)ensure_buchar_aggregate_elem_witness(C, recTy);
        C.noteArcAggregateTemp(structPtr, recTy);
    }

    // DG-FS6-A: expose the constructed record as an address-only inline
    // aggregate. Consumers (declaration/assignment initialisers) copy it with a
    // single bulk MemCopy via impl_copy_aggregate; do not materialise the whole
    // struct as a first-class SSA value (which would be multi-megabyte for a
    // record embedding a large fixed string).
    C.addr[&node] = structPtr;
}

// ─────────────────────────────────────────────────────────────────────────────
// SEX-4: compile-time symbolic-expression body expansion.
//
// A symbolic expression (`let f(x, y) = body;`) carries TypeKind::Expression and
// lowers to no storage. A call `f(a, b)` used as a value-decl initializer is
// expanded inline at the call site: each actual argument is lowered to a BIR
// value and substituted for the matching formal parameter while the body is
// lowered.
//
// The body's own nodes carry SymbolicExpr resolvedType (SEX-2 contamination),
// so the generic emitters — which choose int vs. float operations from a node's
// resolvedType — cannot be reused for formal-containing nodes. Instead we expand
// such nodes structurally as f64 arithmetic (physical quantities lower to f64).
// Any subtree whose resolvedType is NOT SymbolicExpr cannot transitively contain
// a formal, so it is delegated to the generic lowering path unchanged.
// ─────────────────────────────────────────────────────────────────────────────

// Detect a surviving symbolic-operator node (`@d`, `@simplify`, …) in a body.
//
// Since BUCHAR-3-1 the Symbolic VM eliminates every such node before semantic
// analysis, and a survivor is caught by the sem backstop
// (hook_buchar_check_symbolic_op) well before lowering runs — so this should be
// unreachable. It is kept as the last line of defence because the failure it
// guards against is the worst kind: this used to lower a symbolic body to a
// defined stub value, which is a silently wrong number rather than an error.
static bool body_has_symbolic_op(const ::bucle::ast::BaseASTNode* n) {
  if (!n) return false;
  struct SymScan : ::bucle::ast::BaseASTNode::IVisitor {
    bool found = false;
    ::bucle::ast::BaseASTNode::VisitCtl::Action pre(
        const ::bucle::ast::BaseASTNode& node, int) override {
      std::string tn;
      ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node.nodeTypeId(), tn);
      // Symbolic operator node names start with "Sym" but exclude the
      // declaration node itself (SymbolicDeclASTNode / ExpressionDeclASTNode).
      const std::size_t colon = tn.rfind("::");
      const std::string bare = (colon == std::string::npos) ? tn : tn.substr(colon + 2);
      if (bare.rfind("Sym", 0) == 0 && bare.find("Decl") == std::string::npos &&
          bare.find("ASTNode") != std::string::npos) {
        found = true;
        return ::bucle::ast::BaseASTNode::VisitCtl::Stop;
      }
      return ::bucle::ast::BaseASTNode::VisitCtl::Continue;
    }
  } scan;
  n->traverse(scan);
  return scan.found;
}

// ─────────────────────────────────────────────────────────────────────────────
// BUCHAR/3-11 barrier 3: a symbolic body whose operands are complex.
//
// The structural expansion below cannot read a node's type to choose its
// arithmetic — that is the whole reason it exists, since a formal-containing
// node carries SymbolicExpr resolvedType (SEX-2 contamination). So the DOMAIN
// travels with the value instead of being looked up from it: every lowered
// subexpression is a value plus, when it is complex, the sem type that says how
// to split and pack it. A null `cplx` means "real, handled by the f64 path
// exactly as before", so the pre-3-11 behaviour is what happens whenever nothing
// complex is present.
//
// The complex arithmetic itself is NOT reimplemented here. It is the same
// buchar_complex_* layer the ordinary binary-operator path uses, declared
// forward because it is defined with the other linear-algebra helpers further
// down. Two spellings of complex multiplication in one file is how the symbolic
// and the ordinary paths would come to disagree about a value.
// ─────────────────────────────────────────────────────────────────────────────
namespace {
struct SymbolicValue {
  ValueId v = kNoValue;
  // Non-null exactly when `v` is a complex aggregate, and then it is the sem
  // type to split and pack it with.
  const ::bucle::sem::Type* cplx = nullptr;
};

// Defined beside the other complex helpers below. `lhsInt`/`rhsInt` say which
// operands still need `sitofp` before they can join the complex domain, which
// the caller knows and this cannot: an integer-typed node inside a symbolic body
// may carry SymbolicExpr instead of Integer.
static ValueId buchar_symbolic_complex_binary(Context& C, const std::string& oper,
                                              const SymbolicValue& L,
                                              const SymbolicValue& R,
                                              const ::bucle::sem::Type* cplxTy);
static ValueId buchar_symbolic_complex_negate(Context& C, const SymbolicValue& v);
// Repeated complex multiplication for `z ^ n` with a known non-negative n, which
// is the only complex power DG-1-3-A admits and the only one
// inferSymbolicBodyType reports a complex type for.
static ValueId buchar_symbolic_complex_int_pow(Context& C, const SymbolicValue& base,
                                               long long n);
} // namespace

// Coerce a lowered operand value to f64 when its source node is integer-typed.
// Formal substitutions and concrete physical quantities are already f64.
static ValueId coerce_to_f64(Context& C, const ::bucle::ast::BaseASTNode* n,
                             ValueId v) {
  if (v == kNoValue || !n || !C.S) return v;
  auto it = C.S->resolvedType.find(n);
  if (it != C.S->resolvedType.end() && it->second &&
      it->second->kind == ::bucle::sem::TypeKind::Integer)
    return C.B.sitofp(v);
  return v;
}

// True when any node in the subtree resolves to a formal parameter present in
// the substitution map. Untyped formals are SymbolicExpr-typed and contaminate
// their ancestors, but typed formals are concrete and do not — so a formal
// reference must be detected directly rather than inferred from resolvedType.
static bool subtree_references_formal(
    Context& C, const ::bucle::ast::BaseASTNode& node,
    const std::unordered_map<const ::bucle::sem::Symbol*, SymbolicValue>& substMap) {
  if (!C.S) return false;
  struct FormalScan : ::bucle::ast::BaseASTNode::IVisitor {
    const ::bucle::sem::Context* S = nullptr;
    const std::unordered_map<const ::bucle::sem::Symbol*, SymbolicValue>* sub = nullptr;
    bool found = false;
    ::bucle::ast::BaseASTNode::VisitCtl::Action pre(
        const ::bucle::ast::BaseASTNode& n, int) override {
      auto it = S->resolvedSymbol.find(&n);
      if (it != S->resolvedSymbol.end() && it->second && sub->count(it->second)) {
        found = true;
        return ::bucle::ast::BaseASTNode::VisitCtl::Stop;
      }
      return ::bucle::ast::BaseASTNode::VisitCtl::Continue;
    }
  } scan;
  scan.S = C.S;
  scan.sub = &substMap;
  node.traverse(scan);
  return scan.found;
}

// True when the arithmetic spine of a subtree holds a `/` that ordinary lowering
// would truncate: one typed as an integer (BUCHAR/3-16, DG-3-16-B).
//
// An `expr` body is the Symbolic VM's algebra, and the VM reads `1/2` as the
// fraction one half - `@text`, `@d` and `@simplify` all do. Ordinary code reads
// it as 0. A formal-free subtree used to be handed to the generic lowering
// whole, so `(1/2)*k*x^2` evaluated to 0 while its own derivative was exact. A
// subtree this answers true for is expanded structurally instead, whose `/` is
// real division.
//
// The walk follows only what the structural expansion itself expands - the
// operands of a binary or unary operator and the arguments of a builtin call
// its call arm emits - so anything else keeps its ordinary meaning: a
// subscript `xs[n/2]` is still an integer index.
static bool subtree_has_truncating_quotient(
    Context& C, const ::bucle::ast::BaseASTNode& node) {
  if (!C.S) return false;
  if (node_type_is(node, "BinaryOpASTNode")) {
    std::string op;
    node.getField("op", op);
    if (op == "/") {
      auto it = C.S->resolvedType.find(&node);
      if (it != C.S->resolvedType.end() && it->second
          && ::bucle::sem::helpers::isIntegerFamilyKind(it->second->kind))
        return true;
    }
    const auto* lhs = child_field(node, "LHS");
    const auto* rhs = child_field(node, "RHS");
    return (lhs && subtree_has_truncating_quotient(C, *lhs))
        || (rhs && subtree_has_truncating_quotient(C, *rhs));
  }
  if (node_type_is(node, "UnaryOpASTNode")) {
    const auto* operand = child_field(node, "OPERAND");
    return operand && subtree_has_truncating_quotient(C, *operand);
  }
  if (node_type_is(node, "CallASTNode")) {
    auto callIt = C.S->resolvedCall.find(&node);
    if (callIt == C.S->resolvedCall.end()
        || !::bucle::langs::buchar::sem::buchar_symbolic_body_builtin(
               callIt->second.builtin))
      return false;
    for (const auto* arg : collect_sequence_items(child_field(node, "ARGS")))
      if (arg && subtree_has_truncating_quotient(C, *arg)) return true;
  }
  return false;
}

// The complex sem type carried by a node, or null. Read from resolvedType, so
// it answers only for a node that is NOT formal-contaminated — which is exactly
// the set of nodes whose value the generic path produces.
static const ::bucle::sem::Type* symbolic_complex_type(
    Context& C, const ::bucle::ast::BaseASTNode& n) {
  if (!C.S) return nullptr;
  auto it = C.S->resolvedType.find(&n);
  if (it == C.S->resolvedType.end() || !it->second) return nullptr;
  return (it->second->kind == ::bucle::sem::TypeKind::Complex) ? it->second
                                                               : nullptr;
}

// The Tier-B builtin runtime names the language's call op carries (BUCHAR/3-16).
// The expansion's call arm emits a builtin under the same names
// `impl_emit_call` would, so one call means one runtime function whether or not
// it stands in an `expr` body.
struct SymbolicBuiltinNames {
  const std::vector<std::pair<std::string, std::string>>& fns;
  const std::vector<std::string>& pure;
};

// One f64 builtin call on already-expanded f64 arguments (BUCHAR/3-16,
// DG-3-16-C). The domain is f64 by construction: the expansion computes in
// f64, and body inference answers `float` for every dimensionless call, so
// `abs` and `min` take their real arms here whatever an argument's own type
// was. Returns kNoValue for a builtin the arm does not emit, or a missing name.
static ValueId buchar_symbolic_builtin_call(
    Context& C, ::bucle::sem::BuiltinKind builtin,
    const std::vector<ValueId>& args, const SymbolicBuiltinNames& names) {
  using BK = ::bucle::sem::BuiltinKind;
  if (args.empty()) return kNoValue;
  // abs2 is the square, as buchar_lower_real_magnitude emits it; norm of a
  // scalar is its absolute value.
  if (builtin == BK::AbsSquared)
    return args.size() == 1 ? C.B.mul_f64(args[0], args[0]) : kNoValue;
  const char* key =
        builtin == BK::Sqrt  ? "Sqrt"  : builtin == BK::Abs   ? "AbsReal"
      : builtin == BK::Norm  ? "AbsReal" : builtin == BK::Min ? "Min"
      : builtin == BK::Max   ? "Max"   : builtin == BK::Atan2 ? "Atan2"
      : builtin == BK::Sin   ? "Sin"   : builtin == BK::Cos   ? "Cos"
      : builtin == BK::Tan   ? "Tan"   : builtin == BK::Asin  ? "Asin"
      : builtin == BK::Acos  ? "Acos"  : builtin == BK::Atan  ? "Atan"
      : builtin == BK::Exp   ? "Exp"   : builtin == BK::Ln    ? "Ln"
      : builtin == BK::Log2  ? "Log2"  : builtin == BK::Log10 ? "Log10"
      : builtin == BK::Expm1 ? "Expm1" : builtin == BK::Log1p ? "Log1p"
      : builtin == BK::Floor ? "Floor" : builtin == BK::Ceil  ? "Ceil"
      : nullptr;
  if (!key) return kNoValue;
  const bool binary =
      builtin == BK::Min || builtin == BK::Max || builtin == BK::Atan2;
  if (args.size() != (binary ? 2u : 1u)) return kNoValue;
  std::string fn;
  for (const auto& [k, name] : names.fns)
    if (k == key) fn = name;
  if (fn.empty()) return kNoValue;
  std::vector<::bucle::bir::Type*> params(args.size(), C.B.typeF64());
  const ValueId out = dynarray_rt_call(C, fn, C.B.typeF64(), params, args);
  if (auto* f = find_function(C.M, fn);
      f && std::find(names.pure.begin(), names.pure.end(), fn) != names.pure.end())
    f->isPure = true;
  return out;
}

// BUCHAR/3-19: defined below, beside lower_symbolic_call, which is its other
// caller; declared here because a body that calls another `expr` expands that
// callee's body through it.
static SymbolicValue expand_symbolic_expression(
    Context& C, const ::bucle::ast::BaseASTNode& callNode,
    const ::bucle::sem::Symbol* calleeSym,
    const std::vector<SymbolicValue>& actuals,
    const SymbolicBuiltinNames& names);

static SymbolicValue lower_symbolic_body_with_subst(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::unordered_map<const ::bucle::sem::Symbol*, SymbolicValue>& substMap,
    const SymbolicBuiltinNames& names) {

  // 1. Formal-parameter substitution: a node resolving to a formal symbol is
  //    replaced by the corresponding already-lowered actual argument value,
  //    carrying that actual's domain with it (BUCHAR/3-11).
  if (C.S) {
    auto symIt = C.S->resolvedSymbol.find(&node);
    if (symIt != C.S->resolvedSymbol.end() && symIt->second) {
      auto sub = substMap.find(symIt->second);
      if (sub != substMap.end()) return sub->second;
    }
  }

  // 2. Formal-free subtree: delegate to the generic lowering. A subtree that
  //    references no formal has only captured variables / literals as leaves —
  //    all concrete-typed with slots — so the standard, fully-typed emitters
  //    produce correct IR for it. (Subtrees that DO contain a formal are
  //    expanded structurally below, since the formal has no slot.)
  //
  //    Its domain is readable here for the same reason its value is: the node
  //    is not contaminated. `I` in an `expr` body arrives through this branch,
  //    which is how a body that never mentions a complex FORMAL can still be a
  //    complex body.
  //
  //    A subtree whose `/` the generic path would truncate is the exception
  //    (BUCHAR/3-16, DG-3-16-B): it is expanded below, where `/` is the VM's
  //    exact division, exactly as a formal-containing subtree is.
  if (!subtree_references_formal(C, node, substMap)
      && !subtree_has_truncating_quotient(C, node)) {
    if (C.lowerExprCallback) C.lowerExprCallback(&node);
    auto vit = C.val.find(&node);
    SymbolicValue out;
    out.v = (vit != C.val.end()) ? vit->second : kNoValue;
    out.cplx = symbolic_complex_type(C, node);
    return out;
  }

  // 3. SymbolicExpr (formal-containing) node: structural expansion, in f64
  //    unless an operand brought the complex domain with it.
  if (node_type_is(node, "BinaryOpASTNode")) {
    std::string op;
    node.getField("op", op);
    const auto* lhs = child_field(node, "LHS");
    const auto* rhs = child_field(node, "RHS");
    SymbolicValue L;
    if (lhs) {
      L = lower_symbolic_body_with_subst(C, *lhs, substMap, names);
      if (!L.cplx) L.v = coerce_to_f64(C, lhs, L.v);
    }

    if (op == "^") {
      // Constant non-negative integer exponent → repeated multiplication
      // (dependency-free, exact). Other exponents → pow(base, exp).
      //
      // BUCHAR/3-16 (DG-3-16-A): the exponent is semantics' decision, read from
      // `powerExponent` - the reading that typed this node's dimension. The
      // exponent's folded `constValue` is NOT that decision: `3/2` folds to 1
      // and `1/2` to 0, which is how `x^(3/2)` used to compute `x^1` under a
      // meter^3 dimension.
      bool known = false;
      long long n = 0;
      bool exactKnown = false;
      double exact = 0.0;
      if (C.S) {
        auto pe = C.S->powerExponent.find(&node);
        if (pe != C.S->powerExponent.end()) {
          exactKnown = true;
          exact = pe->second.to_double();
          if (pe->second.is_integer()) {
            n = pe->second.num;
            known = true;
          }
        }
      }
      if (L.v == kNoValue) return {};
      // A complex base takes ONLY this arm: `z ^ n` is integer-exponent only
      // (DG-1-3-A), and inferSymbolicBodyType reports a complex type for a
      // complex-based power only when the exponent is a known non-negative
      // integer, so the two agree by construction rather than by coincidence.
      if (L.cplx) {
        if (!known || n < 0) return {};
        return { buchar_symbolic_complex_int_pow(C, L, n), L.cplx };
      }
      if (known && n >= 0 && n <= 16) {
        if (n == 0) return { C.B.const_f64(1.0), nullptr };
        ValueId acc = L.v;
        for (long long i = 1; i < n; ++i) acc = C.B.mul_f64(acc, L.v);
        return { acc, nullptr };
      }
      SymbolicValue R;
      if (exactKnown) {
        R.v = C.B.const_f64(exact);
      } else if (rhs) {
        R = lower_symbolic_body_with_subst(C, *rhs, substMap, names);
        if (!R.cplx) R.v = coerce_to_f64(C, rhs, R.v);
      }
      // A complex EXPONENT has no expansion here and none in semantics either;
      // the body was reported uninferable, so this is unreachable rather than a
      // silent real answer.
      if (R.cplx) return {};
      if (R.v == kNoValue) return L;
      // bucle_math_pow, the kernel core `^` lowering calls, and not the bare
      // libm `pow` (BUCLE/RUNTIME-7): one power operator, one runtime symbol,
      // whether or not the power stands in an `expr` body.
      ::bucle::bir::Function* powFn = find_function(C.M, "bucle_math_pow");
      if (!powFn)
        powFn = &C.B.createFunction(
            "bucle_math_pow",
            C.B.typeFn(C.B.typeF64(), {C.B.typeF64(), C.B.typeF64()}));
      return { C.B.call_v(*powFn, std::vector<ValueId>{L.v, R.v}, C.B.typeF64()),
               nullptr };
    }

    SymbolicValue R;
    if (rhs) {
      R = lower_symbolic_body_with_subst(C, *rhs, substMap, names);
      if (!R.cplx) R.v = coerce_to_f64(C, rhs, R.v);
    }
    if (L.v == kNoValue || R.v == kNoValue) return (L.v != kNoValue) ? L : R;

    // The join: either operand's complex domain governs the node, exactly as
    // inferSymbolicBodyType's Integer < Real < Complex rank does at the
    // semantic site. The two must agree about the RESULT type of this node, or
    // the value and its slot disagree.
    if (const ::bucle::sem::Type* cplxTy = L.cplx ? L.cplx : R.cplx)
      return { buchar_symbolic_complex_binary(C, op, L, R, cplxTy), cplxTy };

    if (op == "*") return { C.B.mul_f64(L.v, R.v), nullptr };
    if (op == "/") return { C.B.fdiv_f64(L.v, R.v), nullptr };
    if (op == "+") return { C.B.add_f64(L.v, R.v), nullptr };
    if (op == "-") return { C.B.sub_f64(L.v, R.v), nullptr };
    return L; // unsupported operator in a symbolic body — best effort
  }

  if (node_type_is(node, "UnaryOpASTNode")) {
    std::string op;
    node.getField("op", op);
    const auto* operand = child_field(node, "OPERAND");
    SymbolicValue v;
    if (operand) {
      v = lower_symbolic_body_with_subst(C, *operand, substMap, names);
      if (!v.cplx) v.v = coerce_to_f64(C, operand, v.v);
    }
    if (op == "-" && v.v != kNoValue) {
      if (v.cplx) return { buchar_symbolic_complex_negate(C, v), v.cplx };
      return { C.B.sub_f64(C.B.const_f64(-0.0), v.v), nullptr };  // IEEE negation
    }
    return v;
  }

  // BUCHAR/3-16 (DG-3-16-C): a builtin with a dimension rule, emitted on its
  // substituted arguments. The generic call lowering cannot take this node: it
  // would reach a formal as if it were storage, and it chooses a domain from
  // the arguments' own types, which for a formal is `expr_var`. Semantics typed
  // the call under the actuals by the same admission rule, and reported a
  // complex argument uninferable, so a complex operand is unreachable here.
  if (node_type_is(node, "CallASTNode") && C.S) {
    auto callIt = C.S->resolvedCall.find(&node);
    if (callIt != C.S->resolvedCall.end()
        && ::bucle::langs::buchar::sem::buchar_symbolic_body_builtin(
               callIt->second.builtin)) {
      std::vector<ValueId> args;
      for (const auto* arg : collect_sequence_items(child_field(node, "ARGS"))) {
        if (!arg) return {};
        SymbolicValue a = lower_symbolic_body_with_subst(C, *arg, substMap, names);
        if (a.cplx || a.v == kNoValue) return {};
        args.push_back(coerce_to_f64(C, arg, a.v));
      }
      const ValueId out =
          buchar_symbolic_builtin_call(C, callIt->second.builtin, args, names);
      if (out == kNoValue) return {};
      return { out, nullptr };
    }
  }

  // BUCHAR/3-19: a call to another `expr`, expanded on its substituted
  // arguments as body inference typed it. The generic call lowering would
  // reach a formal as if it were storage. An actual keeps the domain it
  // carries, as at a call outside a body.
  if (node_type_is(node, "CallASTNode") && C.S) {
    const auto* callee = child_field(node, "CALLEE");
    auto sit = callee ? C.S->resolvedSymbol.find(callee)
                      : C.S->resolvedSymbol.end();
    const ::bucle::sem::Symbol* calleeSym =
        sit != C.S->resolvedSymbol.end() ? sit->second : nullptr;
    if (calleeSym && calleeSym->declaredType
        && calleeSym->declaredType->kind == ::bucle::sem::TypeKind::Expression) {
      std::vector<SymbolicValue> actuals;
      for (const auto* arg : collect_sequence_items(child_field(node, "ARGS"))) {
        if (!arg) return {};
        SymbolicValue a = lower_symbolic_body_with_subst(C, *arg, substMap, names);
        if (a.v == kNoValue) return {};
        if (!a.cplx) a.v = coerce_to_f64(C, arg, a.v);
        actuals.push_back(a);
      }
      return expand_symbolic_expression(C, node, calleeSym, actuals, names);
    }
  }

  // 4. Fallback — delegate to the generic lowering path.
  if (C.lowerExprCallback) C.lowerExprCallback(&node);
  auto vit = C.val.find(&node);
  SymbolicValue out;
  out.v = (vit != C.val.end()) ? vit->second : kNoValue;
  out.cplx = symbolic_complex_type(C, node);
  return out;
}

// The body of `calleeSym` expanded with its formals bound, in order, to
// `actuals`; an empty value when it cannot be. `callNode` is where an error is
// reported. A call outside a body (lower_symbolic_call) and one inside another
// `expr`'s body (BUCHAR/3-19) both expand here.
static SymbolicValue expand_symbolic_expression(
    Context& C, const ::bucle::ast::BaseASTNode& callNode,
    const ::bucle::sem::Symbol* calleeSym,
    const std::vector<SymbolicValue>& actuals,
    const SymbolicBuiltinNames& names) {

  // Locate the declaration node carrying FORMALS and BODY.
  //
  // BUCHAR/3-6: an IMPORTED `expr` names its declaration directly — `inject_symbol`
  // records the ExpressionDeclASTNode as the symbol's declNode and writes no
  // `resolvedSymbol` entry at all, so the reverse scan below cannot find it. The
  // semantic site gained this direct case in 3-3; this one did not, and the bare
  // `return` under a null declNode is the original silent-no-op defect exactly:
  // `print(area(2.))` compiled clean, emitted no call, and printed nothing.
  //
  // In-module, `declNode` is the NAME node instead, which is why the scan exists
  // and why checking the direct case first lets one site serve both.
  const ::bucle::ast::BaseASTNode* declNode = nullptr;
  if (calleeSym->declNode && node_type_is(*calleeSym->declNode, "ExpressionDeclASTNode"))
    declNode = calleeSym->declNode;
  for (const auto& [nd, sy] : C.S->resolvedSymbol) {
    if (declNode) break;
    if (sy == calleeSym && nd && node_type_is(*nd, "ExpressionDeclASTNode")) {
      declNode = nd;
      break;
    }
  }
  if (!declNode) return {};

  const ::bucle::ast::BaseASTNode* formalsHead = nullptr;
  const ::bucle::ast::BaseASTNode* bodyNode = nullptr;
  declNode->getField("FORMALS", formalsHead);
  declNode->getField("BODY", bodyNode);
  if (!bodyNode) return {};

  // The Symbolic VM (BUCHAR-3-1) eliminates every `@...` node before semantics,
  // so reaching this is an internal defect. Fail loudly: the previous behaviour
  // — lowering the body to const_f64(0.0) — produced a plausible-looking wrong
  // answer with no diagnostic anywhere.
  if (body_has_symbolic_op(bodyNode)) {
    set_lower_error(C, &callNode,
                    "internal error: a symbolic operator survived the Symbolic "
                    "VM stage and reached lowering");
    return {};
  }

  // Build the formal-symbol → actual-value substitution map.
  std::unordered_map<const ::bucle::sem::Symbol*, SymbolicValue> substMap;
  {
    std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
    const auto* fp = formalsHead;
    std::size_t i = 0;
    while (fp && seen.insert(fp).second && i < actuals.size()) {
      auto fsit = C.S->resolvedSymbol.find(fp);
      if (fsit != C.S->resolvedSymbol.end() && fsit->second)
        substMap[fsit->second] = actuals[i];
      ++i;
      fp = child_field(*fp, "NEXT");
    }
  }

  return lower_symbolic_body_with_subst(C, *bodyNode, substMap, names);
}

// Expand a symbolic-expression call (callee declaredType == Expression) inline.
static void lower_symbolic_call(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& calleeField,
    const std::string& argumentsField,
    const ::bucle::sem::Symbol* calleeSym,
    const SymbolicBuiltinNames& names) {

  // The actual-argument values, already lowered in postorder. An actual
  // argument node is NOT formal-contaminated, so its declared domain is
  // readable here — which is where a complex actual enters a symbolic body
  // (BUCHAR/3-11), and why a complex value must not be coerced to f64 on the
  // way in.
  std::vector<SymbolicValue> actuals;
  {
    std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
    const auto* arg = child_field(node, argumentsField);
    while (arg && seen.insert(arg).second) {
      const ::bucle::ast::BaseASTNode* v = nullptr;
      arg->getField("VALUE", v);
      if (v) {
        auto vit = C.val.find(v);
        ValueId av = (vit != C.val.end()) ? vit->second : kNoValue;
        SymbolicValue actual;
        actual.cplx = symbolic_complex_type(C, *v);
        actual.v = actual.cplx ? av : coerce_to_f64(C, v, av);
        actuals.push_back(actual);
      }
      arg = child_field(*arg, "NEXT");
    }
  }

  const SymbolicValue result =
      expand_symbolic_expression(C, node, calleeSym, actuals, names);
  if (result.v != kNoValue) C.val[&node] = result.v;
}

// ─────────────────────────────────────────────────────────────────────────────
// impl_buchar_lower_call  (BUCHAR-5-6 Sub-phase C)
//
// Tier C wrapper around the generic impl_emit_call. Detects record constructor
// calls (callee resolves to a TypeName symbol with Record declaredType) and
// dispatches to impl_buchar_lower_record_construct; symbolic-expression calls
// (callee declaredType == Expression) are expanded inline by lower_symbolic_call
// (SEX-4); otherwise forwards to the generic call lowering path unchanged.
// ─────────────────────────────────────────────────────────────────────────────
namespace {
// BUCHAR/5-8b: defined with the other linear-algebra lowering helpers below,
// which it depends on; declared here because impl_buchar_lower_call must
// consult it before the generic builtin path.
static bool buchar_lower_linalg_call(Context& C,
                                     const ::bucle::ast::BaseASTNode& node,
                                     const std::string& calleeField,
                                     const std::string& argumentsField);

// BUCHAR/7-2B2: direct sparse analysis, factorization, solve, and release.
// Defined beside the linalg storage helpers that provide its CSR and dense
// buffer views.
static bool buchar_lower_direct_call(Context& C,
                                     const ::bucle::ast::BaseASTNode& node,
                                     const std::string& argumentsField);

// BUCHAR/1-3B: `complex(re, im)`. Tier C — the spelling, the argument
// contract, and the component order are BUCHAR policy (LA1), and the value
// must never reach a generic arithmetic op (isGenericArithmeticDomain).
static bool buchar_lower_make_complex(Context& C,
                                      const ::bucle::ast::BaseASTNode& node,
                                      const std::string& argumentsField);

// BUCHAR/1-3D: type-directed complex builtin lowering. Defined beside the
// component split/pack helpers below and tried before generic/linalg dispatch.
static bool buchar_lower_complex_builtin(
    Context& C, const ::bucle::ast::BaseASTNode& node,
    const std::string& argumentsField);

// BUCHAR/5-38: the casts into and out of `bigint`. Defined with the rest of
// the arbitrary-precision lowering, before the unary operator.
static bool buchar_lower_bigint_builtin(
    Context& C, const ::bucle::ast::BaseASTNode& node,
    const std::string& argumentsField);

// BUCHAR/2-1: the real reading of `abs2` and `norm`. Defined beside the complex
// reading it completes, and tried before the linalg dispatch for the same
// reason: that one reads every `norm` as the vector 2-norm.
static bool buchar_lower_real_magnitude(
    Context& C, const ::bucle::ast::BaseASTNode& node,
    const std::string& argumentsField,
    const std::vector<std::pair<std::string, std::string>>& builtinFns,
    const std::vector<std::string>& pureFns);

// BUCLE/RUNTIME-7 (7-G): `swap(ref a, ref b)`. Declared here for the reason the
// linear-algebra call is: it consults helpers defined below and must be tried
// before the generic builtin path, which would look for a runtime name it has
// none of.
static bool buchar_lower_swap_call(Context& C,
                                   const ::bucle::ast::BaseASTNode& node,
                                   const std::string& argumentsField);

// BUCHAR/1-20: register a linear-algebra result as a statement temporary.
//
// Every linalg path that produces a COLLECTION allocates it — a fresh dynarray
// from buchar_linalg_alloc_result, a CSR object from buchar_sparsematrix_adopt,
// or a clone for the sparse scale arms — so the result is a +1 that no symbol
// names. A bound result balances because the binding takes the +1 through
// copyin_arc_decl_value / impl_dynarray_value_from_init, both of which withdraw
// the registration; an unbound one — `(a + b) + b`, `print((a + b)[0,0])`,
// `let r = b - a * x;` inside a loop — had no owner and no release at all.
//
// Applied at the two DISPATCH sites rather than at each of the seventeen result
// assignments, and gated on the result type being ARC-owning. That gate is what
// makes it exact: the reduction arms (`dot`, `norm`, `sum`, the rank-1 × rank-1
// inner product) publish a loaded scalar, and the `_into` family publishes no
// value at all. Every ARC-typed result in both functions was verified owned, so
// a future arm inherits the registration instead of repeating the omission this
// phase exists to fix.
static void buchar_note_linalg_result(Context& C,
                                      const ::bucle::ast::BaseASTNode& node) {
  if (!C.S) return;
  auto tit = C.S->resolvedType.find(&node);
  if (tit == C.S->resolvedType.end()
      || !::bucle::sem::helpers::isArcOwning(tit->second))
    return;
  auto vit = C.val.find(&node);
  if (vit != C.val.end()) C.noteArcTemp(vit->second);
}
} // namespace

// BUCHAR/1-13: defined with the other runtime guards below.
static void buchar_emit_narrow_cast_guard(Context& C, ValueId value,
                                          const ::bucle::sem::Type* target);

// A string argument as the NUL-terminated C string the runtime takes. Every
// BUCHAR string payload maintains a trailing NUL (bucle_rt_string.h states that
// invariant), so the data pointer is directly usable and nothing has to be
// copied. BUCHAR/1-95 named it when `rename` became the first call with two
// paths; kNoValue when the operand produced nothing.
static ValueId buchar_io_path_arg(Context& C,
                                  const ::bucle::ast::BaseASTNode* arg) {
    auto* ptrTy = C.B.typePtr(C.B.typeI8());
    lower_operand_once(C, arg);
    auto pit = C.val.find(arg);
    if (pit == C.val.end() || pit->second == kNoValue) return kNoValue;
    const ::bucle::sem::Type* pathTy = nullptr;
    {
        auto tit = C.S->resolvedType.find(arg);
        if (tit != C.S->resolvedType.end()) pathTy = tit->second;
    }
    const bool fixed = pathTy
        && pathTy->kind == ::bucle::sem::TypeKind::FixedString;
    return dynarray_rt_call(
        C, fixed ? "bucle_fixed_string_data" : "bucle_string_arc_data",
        ptrTy, {ptrTy}, {pit->second});
}

// BUCHAR/1-18A - the three free-function I/O builtins.
//
// They need a special case rather than a `builtinFns` table entry because each
// takes a PATH, and the runtime takes a C string where BUCHAR has an ARC string
// handle. The generic emitter would pass the handle itself, which the runtime
// would read as a character pointer - a segfault on the first open.
//
// Returns true when it claimed the call.
static bool buchar_lower_io_call(Context& C,
                                 const ::bucle::ast::BaseASTNode& node,
                                 const std::string& argumentsField) {
    if (!C.S) return false;
    auto cit = C.S->resolvedCall.find(&node);
    if (cit == C.S->resolvedCall.end()) return false;

    using BK = ::bucle::sem::BuiltinKind;
    const BK bk = cit->second.builtin;
    if (bk != BK::FileOpen && bk != BK::FileExists && bk != BK::FileRemove
        && bk != BK::SaveBin && bk != BK::LoadBin
        && bk != BK::BinWriter && bk != BK::BinReader
        && bk != BK::SaveTxt && bk != BK::LoadTxt
        && bk != BK::TextWriter && bk != BK::TextReader
        && bk != BK::DirectoryTest && bk != BK::FileTest
        && bk != BK::DirectoryMake && bk != BK::DirectoryMakePath
        && bk != BK::FileRename && bk != BK::DirectoryList
        && bk != BK::Sha256 && bk != BK::Sha256File
        && bk != BK::LocalTime && bk != BK::EnvironmentGet)
        return false;

    const auto args = collect_sequence_items(child_field(node, argumentsField));
    auto* ptrTy = C.B.typePtr(C.B.typeI8());
    auto* i64Ty = C.B.typeI64();

    // BUCHAR/1-95 - the two that take no path, claimed before the path is
    // lowered. Both answer a fresh +1 string, registered as a temporary so an
    // assignment adopts it and an unused one is released.
    if (bk == BK::LocalTime) {
        C.val[&node] = dynarray_rt_call(C, "bucle_time_local_iso", ptrTy,
                                        {}, {});
        C.noteArcTemp(C.val[&node]);
        return true;
    }
    if (bk == BK::Sha256) {
        if (args.size() != 1) return true;   // semantics reported the arity
        lower_operand_once(C, args[0]);
        ValueId data = kNoValue, length = kNoValue;
        const ::bucle::sem::Type* textTy = nullptr;
        {
            auto tit = C.S->resolvedType.find(args[0]);
            if (tit != C.S->resolvedType.end()) textTy = tit->second;
        }
        if (!buchar_string_byte_view(C, args[0], textTy, data, length))
            return true;
        C.val[&node] = dynarray_rt_call(C, "bucle_sha256_hex", ptrTy,
                                        {ptrTy, i64Ty}, {data, length});
        C.noteArcTemp(C.val[&node]);
        return true;
    }

    if (args.empty()) return true;   // semantics already reported the arity

    // The path, as a NUL-terminated C string. Every BUCHAR string payload
    // maintains a trailing NUL (bucle_rt_string.h states that invariant), so the
    // data pointer is directly usable and nothing has to be copied.
    ValueId path = buchar_io_path_arg(C, args[0]);
    if (path == kNoValue) return true;

    // BUCHAR/1-18B - the snapshot pair, and BUCHAR/1-18C - the two stream
    // constructors. All four describe one BUCHAR value to the container through
    // buchar_bud_describe_value, which is where the boundary is kept: BUCLE's
    // runtime receives a storage code, an element code, a width, a rank, two
    // extent vectors and up to three component runs, and learns no BUCHAR
    // layout at all.
    auto* i32Ty = C.B.typeI32();

    if (bk == BK::SaveBin || bk == BK::LoadBin) {
        if (args.size() < 2) return true;

        // The value, past a `ref` wrapper. Semantics has already required `ref`
        // on a load and forbidden it on a save, so this only unwraps.
        const ::bucle::ast::BaseASTNode* operand = buchar_bud_operand(args[1]);

        // BUCHAR/1-18E - the walked pair, for a value whose payload size is
        // data rather than schema. Selected on the TYPE, statically, so the
        // dense fast path is never entered through a walker and never left by
        // one either.
        const ::bucle::sem::Type* valueTy = buchar_bud_value_type(C, operand);
        if (valueTy && !buchar_bud_is_bulk(valueTy)) {
            if (!buchar_bud_lower_walked_snapshot(C, node, path, operand,
                                                  valueTy, bk == BK::SaveBin))
                return true;
            return true;
        }

        BucharBudBlock block;
        if (!buchar_bud_describe_value(C, operand, bk == BK::SaveBin, block))
            return true;

        if (bk == BK::SaveBin) {
            C.val[&node] = dynarray_rt_call(
                C, "bucle_bud_save", i64Ty,
                {ptrTy, ptrTy, i64Ty, i64Ty, ptrTy, ptrTy, i64Ty,
                 ptrTy, i64Ty, ptrTy, i64Ty},
                {path, block.descriptor,
                 C.B.const_i64(block.descriptorBytes), block.elemSize,
                 block.shapeBuf,
                 block.values, block.count,
                 block.index0, block.index0Count,
                 block.index1, block.index1Count});
            return true;
        }

        ValueId values = kNoValue, capacity = kNoValue;
        ValueId owner = kNoValue, reshape = kNoValue;
        buchar_bud_read_destination(C, block, values, capacity, owner, reshape);
        C.val[&node] = dynarray_rt_call(
            C, "bucle_bud_load", i64Ty,
            {ptrTy, ptrTy, i64Ty, i64Ty, ptrTy, i64Ty, ptrTy, ptrTy},
            {path, block.descriptor,
             C.B.const_i64(block.descriptorBytes), block.elemSize,
             values, capacity, owner, reshape});
        return true;
    }

    // BUCHAR/1-18C - `binwriter(path, prototype [, mode])`.
    //
    // The prototype is SCHEMA-ONLY: only its type reaches the runtime, and its
    // value is never read, so nothing about it is lowered beyond what describing
    // its shape requires. `needShape` is false for exactly that reason - the
    // extents that matter are the DECLARED ones, and the actual extents of a
    // value that is never written would be a run of dimension calls nothing
    // reads.
    if (bk == BK::BinWriter) {
        if (args.size() < 2) return true;

        // BUCHAR/1-18E: a walked prototype describes a stream just as a dense
        // one does - the descriptor block is the whole schema, and `elemSize`
        // is meaningful only to the bulk path. The runtime decides which append
        // the stream takes from the descriptor it is handed here.
        const ::bucle::sem::Type* protoTy =
            buchar_bud_value_type(C, buchar_bud_operand(args[1]));
        BucharBudBlock block;
        if (protoTy && !buchar_bud_is_bulk(protoTy)) {
            std::string protoBytes;
            if (!::bucle::lower::ops::impl_bud_descriptor_block(protoTy,
                                                                protoBytes))
                return true;
            // Ensure the witness exists in this module: `append` will take its
            // address, and a stream opened in one function and appended to in
            // another must not depend on which one the compiler saw first.
            if (::bucle::lower::ops::impl_ensure_bud_witness(
                    C, protoTy, buchar_bud_fns()).empty())
                return true;
            block.descriptor =
                ::bucle::lower::ops::impl_bud_descriptor_addr(C, protoBytes);
            block.descriptorBytes = static_cast<long long>(protoBytes.size());
            // The record's own inline width. Meaningless to a walked stream -
            // only the bulk path reads it - but not zero: the open validates it
            // as a width, and bud_dense_dest compares it against the element's
            // canonical width to decide which append the stream takes. A
            // walked root fails that test on its node code alone, so the value
            // here only has to be honest, not load-bearing.
            block.elemSize = C.B.size_of_ty(sem_to_bir_inline(C, protoTy));
        } else if (!buchar_bud_describe_value(C, buchar_bud_operand(args[1]),
                                              /*needShape=*/false, block)) {
            return true;
        }

        // The mode ordinal was validated AND folded by hook_buchar_io_call_type,
        // so it arrives as a constant rather than as a second copy of the mode
        // table living here. Absent means create.
        long long mode = 0;
        if (args.size() >= 3) {
            auto mit = C.S->constValue.find(args[2]);
            if (mit == C.S->constValue.end()
                || mit->second.kind != ::bucle::sem::ConstValue::Kind::Int)
                return true;              // semantics already reported it
            mode = mit->second.intValue;
        }

        C.val[&node] = dynarray_rt_call(
            C, "bucle_bud_writer_open", ptrTy,
            {ptrTy, i64Ty, ptrTy, i64Ty, i64Ty},
            {path, C.B.const_i64(mode), block.descriptor,
             C.B.const_i64(block.descriptorBytes), block.elemSize});
        C.noteArcTemp(C.val[&node]);
        return true;
    }

    if (bk == BK::BinReader) {
        // No prototype: a reader takes its schema from the file, and each read
        // checks its own destination against it.
        C.val[&node] = dynarray_rt_call(C, "bucle_bud_reader_open", ptrTy,
                                        {ptrTy}, {path});
        C.noteArcTemp(C.val[&node]);
        return true;
    }

    // BUCHAR/1-18D - the text substrate's four.
    //
    // The one-shot pair describes its value through buchar_bud_describe_value,
    // the SAME helper the `.bud` pair uses, so the storage code, the element
    // code, the width and the two extent vectors exist once for both formats. A
    // text file needs less of that block than a binary one does - no descriptor
    // tree, no component runs - but taking a narrower description from a second
    // helper is how the element-code table would eventually come to disagree
    // with itself.
    if (bk == BK::SaveTxt || bk == BK::LoadTxt) {
        if (args.size() < 2) return true;
        const bool isSave = (bk == BK::SaveTxt);
        const ::bucle::ast::BaseASTNode* operand = buchar_bud_operand(args[1]);

        BucharBudBlock block;
        if (!buchar_bud_describe_value(C, operand, /*needShape=*/isSave, block))
            return true;

        ValueId delim = buchar_text_delim(C, args, 2);

        if (isSave) {
            C.val[&node] = dynarray_rt_call(
                C, "bucle_text_save", i64Ty,
                {ptrTy, i64Ty, i64Ty, i64Ty, i64Ty, i64Ty, ptrTy, ptrTy, i64Ty},
                {path, delim, buchar_text_digits(C, args, 3),
                 C.B.const_i64(block.elemCode), block.elemSize,
                 C.B.const_i64(block.rank), block.shapeBuf,
                 block.values, block.count});
            return true;
        }

        ValueId values = kNoValue, capacity = kNoValue;
        ValueId owner = kNoValue, reshape = kNoValue;
        buchar_bud_read_destination(C, block, values, capacity, owner, reshape);
        // `declared[]` rather than `shape[]`: it carries the compile-time
        // extents of a fixed destination and zeros for a heap one, which is
        // exactly the distinction DG-1-18-K2 turns on, and it is filled
        // regardless of `needShape`.
        C.val[&node] = dynarray_rt_call(
            C, "bucle_text_load", i64Ty,
            {ptrTy, i64Ty, ptrTy, i64Ty, i64Ty, i64Ty, ptrTy, ptrTy, i64Ty,
             ptrTy, ptrTy},
            {path, delim, buchar_text_comment(C, args, 3),
             C.B.const_i64(block.elemCode), block.elemSize,
             C.B.const_i64(block.rank), block.declaredBuf,
             values, capacity, owner, reshape});
        return true;
    }

    // The two text handles. Neither takes a prototype: a text file states no
    // schema, so a writer latches its column count at run time and a reader
    // checks each destination as it fills it.
    if (bk == BK::TextWriter) {
        C.val[&node] = dynarray_rt_call(
            C, "bucle_text_writer_open", ptrTy, {ptrTy, i64Ty, i64Ty},
            {path, buchar_text_delim(C, args, 1),
             buchar_text_digits(C, args, 2)});
        C.noteArcTemp(C.val[&node]);
        return true;
    }

    if (bk == BK::TextReader) {
        C.val[&node] = dynarray_rt_call(
            C, "bucle_text_reader_open", ptrTy, {ptrTy, i64Ty, ptrTy},
            {path, buchar_text_delim(C, args, 1),
             buchar_text_comment(C, args, 2)});
        C.noteArcTemp(C.val[&node]);
        return true;
    }

    if (bk == BK::FileExists) {
        // `exists` is spelled `bool`, and BUCHAR's bool is an i1.
        ValueId r = dynarray_rt_call(C, "bucle_file_exists", i64Ty,
                                     {ptrTy}, {path});
        C.val[&node] = C.B.icmp_i64(::bucle::bir::ICmpPred::NE, r,
                                    C.B.const_i64(0));
        return true;
    }
    if (bk == BK::FileRemove) {
        C.val[&node] = dynarray_rt_call(C, "bucle_file_remove", i64Ty,
                                        {ptrTy}, {path});
        return true;
    }

    // BUCHAR/1-95 (DG-1-95-B). The two predicates are `bool`s, an i1, as
    // `exists` is; the rest answer the io_status ordinal the runtime returns.
    if (bk == BK::DirectoryTest || bk == BK::FileTest) {
        ValueId r = dynarray_rt_call(
            C, bk == BK::DirectoryTest ? "bucle_file_is_dir"
                                       : "bucle_file_is_file",
            i64Ty, {ptrTy}, {path});
        C.val[&node] = C.B.icmp_i64(::bucle::bir::ICmpPred::NE, r,
                                    C.B.const_i64(0));
        return true;
    }
    if (bk == BK::DirectoryMake || bk == BK::DirectoryMakePath) {
        C.val[&node] = dynarray_rt_call(
            C, bk == BK::DirectoryMake ? "bucle_dir_make"
                                       : "bucle_dir_make_path",
            i64Ty, {ptrTy}, {path});
        return true;
    }
    if (bk == BK::EnvironmentGet) {
        C.val[&node] = dynarray_rt_call(C, "bucle_env_get", ptrTy,
                                        {ptrTy}, {path});
        C.noteArcTemp(C.val[&node]);
        return true;
    }
    if (bk == BK::FileRename) {
        if (args.size() < 2) return true;
        ValueId to = buchar_io_path_arg(C, args[1]);
        if (to == kNoValue) return true;
        C.val[&node] = dynarray_rt_call(C, "bucle_file_rename", i64Ty,
                                        {ptrTy, ptrTy}, {path, to});
        return true;
    }
    // The listing writes a `list[string]` the caller holds. The collection is
    // emptied here and filled by the runtime through the collection's own
    // append, so BUCLE learns no list layout and a failed listing - which
    // appends nothing - leaves it empty rather than holding a stale one.
    if (bk == BK::DirectoryList) {
        if (args.size() < 2) return true;
        ValueId list = load_dynarray_ptr(C, buchar_bud_operand(args[1]));
        if (list == kNoValue) return true;
        dynarray_rt_call(C, "buchar_list_clear", C.B.typeVoid(), {ptrTy},
                         {list});
        ::bucle::bir::Type* appendTy =
            C.B.typeFnV(C.B.typeVoid(), {ptrTy, ptrTy});
        if (!find_function(C.M, "buchar_list_append"))
            C.B.createFunction("buchar_list_append", appendTy);
        ValueId append = C.B.fn_addr("buchar_list_append",
                                     C.B.typePtr(appendTy));
        C.val[&node] = dynarray_rt_call(C, "bucle_dir_list", i64Ty,
                                        {ptrTy, ptrTy, ptrTy},
                                        {path, list, append});
        return true;
    }
    // The file digest writes a `string` the caller holds: `ref hex` lowers to
    // the address of its slot, and the runtime releases what the slot held
    // and stores the new string - the assignment, performed where the value
    // is made.
    if (bk == BK::Sha256File) {
        if (args.size() < 2) return true;
        lower_operand_once(C, args[1]);
        auto sit = C.val.find(args[1]);
        if (sit == C.val.end() || sit->second == kNoValue) return true;
        C.val[&node] = dynarray_rt_call(C, "bucle_sha256_file", i64Ty,
                                        {ptrTy, ptrTy}, {path, sit->second});
        return true;
    }

    // FileOpen. The mode ordinal was validated AND folded by
    // hook_buchar_io_call_type, so it arrives as a constant on the mode argument
    // rather than as a second copy of the mode table living here.
    if (args.size() < 2) return true;
    long long mode = 0;
    {
        auto mit = C.S->constValue.find(args[1]);
        if (mit == C.S->constValue.end()
            || mit->second.kind != ::bucle::sem::ConstValue::Kind::Int)
            return true;                 // semantics already reported it
        mode = mit->second.intValue;
    }
    C.val[&node] = dynarray_rt_call(C, "bucle_file_open", ptrTy,
                                    {ptrTy, i64Ty},
                                    {path, C.B.const_i64(mode)});

    // The handle arrives at +1 and no symbol names it yet, so it is a statement
    // temporary until a declaration or assignment takes it - exactly as an
    // ARC-owning string or collection result is. Without this the +1 leaks when
    // the result is bound, and the frame drain has nothing to release when it is
    // not.
    C.noteArcTemp(C.val[&node]);
    return true;
}

// BUCHAR/1-39 - `listen(port, backlog)`, the socket surface's one free
// function.
//
// A special case rather than a `builtinFns` table entry for the reason the I/O
// constructors are one: the generic emitter has no way to say that the result
// arrives at +1 and must be noted as an ARC temporary. Everything else about
// this call is ordinary - two integers in, a handle out - which is exactly why
// it is four lines and `buchar_lower_io_call` is a hundred.
//
// Returns true when it claimed the call.
static bool buchar_lower_net_call(Context& C,
                                  const ::bucle::ast::BaseASTNode& node,
                                  const std::string& argumentsField) {
    if (!C.S) return false;
    auto cit = C.S->resolvedCall.find(&node);
    if (cit == C.S->resolvedCall.end()) return false;
    if (cit->second.builtin != ::bucle::sem::BuiltinKind::NetListen) return false;

    const auto args = collect_sequence_items(child_field(node, argumentsField));
    if (args.size() != 2) return true;   // semantics already reported the arity

    ValueId operands[2];
    for (std::size_t i = 0; i < 2; ++i) {
        lower_operand_once(C, args[i]);
        auto vit = C.val.find(args[i]);
        if (vit == C.val.end() || vit->second == kNoValue) return true;
        operands[i] = vit->second;
    }

    auto* ptrTy = C.B.typePtr(C.B.typeI8());
    auto* i64Ty = C.B.typeI64();
    C.val[&node] = dynarray_rt_call(C, "buchar_net_listen", ptrTy,
                                    {i64Ty, i64Ty}, {operands[0], operands[1]});
    C.noteArcTemp(C.val[&node]);
    return true;
}

// BUCHAR/1-83 (DG-1-83-A): a by-value `variant` parameter boxes its argument as
// an initializer does. Core passes a variant parameter by address, so a scalar
// argument is boxed here into a staging buffer whose address the core call then
// passes; the statement drain releases the buffer's copy-in after the call.
static void buchar_box_variant_arguments(Context& C,
                                         const ::bucle::ast::BaseASTNode& node,
                                         const std::string& calleeField,
                                         const std::string& argumentsField) {
    using K = ::bucle::sem::TypeKind;
    if (!C.S || !C.currentFn) return;
    const auto* calleeNode = child_field(node, calleeField);
    if (!calleeNode) return;
    auto sit = C.S->resolvedSymbol.find(calleeNode);
    if (sit == C.S->resolvedSymbol.end() || !sit->second) return;
    const ::bucle::sem::Type* calleeTy = sit->second->declaredType;
    if (!calleeTy || (calleeTy->kind != K::Function
                      && calleeTy->kind != K::Procedure))
        return;
    const std::size_t offset = calleeTy->kind == K::Function ? 1 : 0;
    const auto args = collect_sequence_items(child_field(node, argumentsField));
    for (std::size_t i = 0; i < args.size(); ++i) {
        const std::size_t paramIdx = offset + i;
        if (paramIdx >= calleeTy->params.size()) break;
        const ::bucle::sem::Type* paramTy = calleeTy->params[paramIdx];
        if (!paramTy || paramTy->kind != K::TaggedUnion) continue;
        if (i < calleeTy->paramModes.size()
            && (calleeTy->paramModes[i] == ::bucle::sem::ParamMode::Reference
                || calleeTy->paramModes[i] == ::bucle::sem::ParamMode::Out))
            continue;
        const auto* argTy = resolved_type(C, args[i]);
        if (!argTy || argTy->kind == K::TaggedUnion) continue;
        ValueId tmp = C.B.alloca_ty_hoisted(sem_to_bir_inline(C, paramTy),
                                            &C.currentFn->blocks.front(),
                                            C.allocaInsertIdx);
        if (!buchar_store_variant_staging(C, tmp, paramTy, args[i])) continue;
        C.noteArcAggregateTemp(tmp, paramTy);
        C.addr[args[i]] = tmp;
    }
}

void impl_buchar_lower_call(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& calleeField,
    const std::string& argumentsField,
    const std::vector<std::pair<std::string, std::string>>& builtinFns,
    const std::vector<std::string>& pureFns) {

    if (buchar_lower_direct_call(C, node, argumentsField)) return;
    if (buchar_lower_complex_builtin(C, node, argumentsField)) return;
    if (buchar_lower_bigint_builtin(C, node, argumentsField)) return;
    if (buchar_lower_real_magnitude(C, node, argumentsField, builtinFns,
                                    pureFns)) return;
    if (buchar_lower_linalg_call(C, node, calleeField, argumentsField)) {
        buchar_note_linalg_result(C, node);   // 1-20
        return;
    }
    if (buchar_lower_swap_call(C, node, argumentsField)) return;
    if (buchar_lower_io_call(C, node, argumentsField)) return;
    if (buchar_lower_net_call(C, node, argumentsField)) return;
    if (buchar_lower_make_complex(C, node, argumentsField)) return;

    if (C.S) {
        const auto* calleeNode = child_field(node, calleeField);
        if (calleeNode) {
            auto sit = C.S->resolvedSymbol.find(calleeNode);
            if (sit != C.S->resolvedSymbol.end() && sit->second &&
                sit->second->declaredType) {
                const auto kind = sit->second->declaredType->kind;
                if (sit->second->kind == ::bucle::sem::SymbolKind::TypeName &&
                    kind == ::bucle::sem::TypeKind::Record) {
                    impl_buchar_lower_record_construct(C, node, calleeField, argumentsField);
                    return;
                }
                if (kind == ::bucle::sem::TypeKind::Expression) {
                    lower_symbolic_call(C, node, calleeField, argumentsField,
                                        sit->second, {builtinFns, pureFns});
                    return;
                }
            }
        }
    }
    buchar_box_variant_arguments(C, node, calleeField, argumentsField);
    ::bucle::lower::ops::impl_emit_call(
        C, node, calleeField, argumentsField, builtinFns, pureFns,
        /*preferStringViews=*/true,
        /*addressInlineAggregateArgs=*/true,
        // BUCHAR/1-21: BUCHAR's `return` hands the caller exactly one owning
        // reference for an ARC-owning result type — a move for an owned local,
        // an owned copy for a borrowed sub-object or borrow/ref parameter
        // (impl_buchar_lower_return) — and its string builtins allocate. So an
        // unbound call result here is a +1 that no symbol names.
        /*arcOwnedResults=*/true);

    // BUCHAR/1-24: the by-value aggregate half of that same `+1`.
    //
    // `arcOwnedResults` registers an owned call result so the statement boundary
    // can release it, and core carries two arms of it: a top-level ARC pointer
    // (`noteArcTemp`) and a hidden-destination sret result (`noteArcAggregateTemp`
    // on the destination it allocated). A Record or Tuple falls between them. It
    // is returned BY VALUE, so there is no destination to register, and it is not
    // itself an ARC pointer, so the pointer arm declines it — yet the callee's
    // `return` copied one owning reference into each of its ARC leaves.
    //
    // Nothing released those. A consumer that MOVES the struct (a declaration, an
    // assignment) took them and stayed balanced, which is what hid this; a
    // consumer that COPIES IN did not, and never could, because there was no
    // registration for the statement drain to find. `list[T](f())`,
    // `l.append(f())`, `m.put(k, f())`, `r.field = f()`, `a[i] = f()` and an
    // `own` parameter each leaked one reference per ARC leaf, every call.
    //
    // Give the result the storage the contract needs: spill the struct into a
    // temp, publish it as the call's address, and register it. Every consumer is
    // already prepared — `impl_copy_aggregate` and the core aggregate-assignment
    // arm both withdraw an unborrowed aggregate source with
    // `consumeArcAggregateTemp`, and a container's staging buffer deliberately
    // leaves it registered so the drain releases it after the runtime has copied
    // it in.
    //
    // This lives here rather than beside its two siblings in `impl_emit_call`
    // because the drain dispatches through the per-type ARC witness, and only the
    // language can emit one: `ensure_buchar_aggregate_elem_witness` supplies the
    // clone-fn names core has no vocabulary for. Registering without it would
    // hand the drain a type it cannot walk.
    if (C.S && C.currentFn) {
        auto tit = C.S->resolvedType.find(&node);
        const ::bucle::sem::Type* callTy =
            (tit != C.S->resolvedType.end()) ? tit->second : nullptr;
        auto vit = C.val.find(&node);
        const bool byValueAggregate =
            callTy
            && (callTy->kind == ::bucle::sem::TypeKind::Record
                || callTy->kind == ::bucle::sem::TypeKind::Tuple)
            && ::bucle::sem::helpers::transitivelyOwnsArc(callTy)
            && !C.addr.count(&node)
            && vit != C.val.end() && vit->second != kNoValue;
        if (byValueAggregate) {
            ::bucle::bir::Type* inlineTy = sem_to_bir_inline(C, callTy);
            ValueId dest = C.B.alloca_ty_hoisted(
                inlineTy, &C.currentFn->blocks.front(), C.allocaInsertIdx);
            C.B.store_ty(inlineTy, dest, vit->second);
            C.addr[&node] = dest;
            (void)ensure_buchar_aggregate_elem_witness(C, callTy);
            C.noteArcAggregateTemp(dest, callTy);
        }
    }

    // BUCHAR/1-13 (DG-1-13-B): a checked narrow cast — `int8(x)` … `uint64(x)` —
    // is the generic CastInt conversion followed by the range assertion its
    // spelling makes. Sem has already decided a constant operand and stamped the
    // call with the narrow type, so a guard here is emitted only for the operand
    // that could not be decided at compile time. The value itself is unchanged:
    // the assertion bounds it, and the eventual store truncates it to storage.
    if (C.S) {
        auto tit = C.S->resolvedType.find(&node);
        const ::bucle::sem::Type* resTy =
            (tit != C.S->resolvedType.end()) ? tit->second : nullptr;
        auto vit = C.val.find(&node);
        if (::bucle::lower::ops::impl_is_narrow_int(resTy)
            && vit != C.val.end() && vit->second != kNoValue) {
            auto cit = C.S->resolvedCall.find(&node);
            if (cit != C.S->resolvedCall.end()
                && cit->second.builtin == ::bucle::sem::BuiltinKind::CastInt)
                buchar_emit_narrow_cast_guard(C, vit->second, resTy);
        }
    }
}

// ─────────────────────────────────────────────────────────────────────────────
// impl_buchar_lower_binary_op  (BUCHAR-5-6 — field-wise record equality)
//
// Tier C wrapper around the generic impl_emit_binary_op. For `record == record`
// / `record != record` (both operands the same record type, guaranteed by
// hook_buchar_record_binary_op) emits a field-by-field compare chain AND-reduced
// to i1. Every other operator / operand kind forwards unchanged to the core op.
// ─────────────────────────────────────────────────────────────────────────────
namespace {

// Address of the struct backing a record-typed operand: a named record variable
// uses its stack slot; a constructed/temporary record uses the address its
// expression exposes in C.addr (lowered on demand). Mirrors the acquisition in
// impl_buchar_lower_member_expr.
static ValueId buchar_record_operand_addr(
    Context& C, const ::bucle::ast::BaseASTNode* opNode) {
  if (!opNode || !C.S) return kNoValue;
  ValueId structPtr = kNoValue;
  auto sit = C.S->resolvedSymbol.find(opNode);
  const auto* sym = (sit != C.S->resolvedSymbol.end()) ? sit->second : nullptr;
  if (sym) {
    auto slit = C.slots.find(sym);
    // BUCHAR/1-34: a `ref[record]` operand's slot holds the referent's address,
    // not the struct. Without the unwrap the comparison walked the slot itself as
    // if it were the record, so `ref a == b` answered from the held pointer's
    // bytes — a plausible-looking `true` for two records that differ.
    if (slit != C.slots.end())
      structPtr = buchar_record_slot_address(C, sym, slit->second);
  }
  if (structPtr == kNoValue) {
    if (!C.addr.count(opNode) && C.lowerExprCallback) C.lowerExprCallback(opNode);
    auto ait = C.addr.find(opNode);
    if (ait != C.addr.end()) structPtr = ait->second;
  }
  return structPtr;
}

// AND-reduced field equality of two record structs. Recurses into nested record
// fields; real/quantity fields compare with fcmp, complex fields compare both
// f64 components, and integer/bool fields compare with icmp.
// Returns an i1 (true == all fields equal). Non-comparable field types are
// rejected in sem (hook_buchar_record_binary_op), so none reach here.
static ValueId buchar_emit_record_eq(
    Context& C, const ::bucle::sem::Type* recTy, ValueId lhsAddr, ValueId rhsAddr) {
  ::bucle::bir::Type* recBirTy = sem_to_bir(C, recTy);
  ValueId acc = C.B.const_i1(true);
  for (std::size_t i = 0; i < recTy->fieldTypes.size(); ++i) {
    const auto* ft = recTy->fieldTypes[i];
    ValueId lp = C.B.gep_struct(recBirTy, lhsAddr, static_cast<unsigned>(i));
    ValueId rp = C.B.gep_struct(recBirTy, rhsAddr, static_cast<unsigned>(i));
    ValueId eq = kNoValue;
    if (ft && ft->kind == ::bucle::sem::TypeKind::Record) {
      eq = buchar_emit_record_eq(C, ft, lp, rp);
    } else if (ft && ft->kind == ::bucle::sem::TypeKind::Complex) {
      ::bucle::bir::Type* fbt = sem_to_bir(C, ft);
      ::bucle::bir::Type* f64Ty = C.B.typeF64();
      ValueId lre = C.B.load_ty(f64Ty, C.B.gep_struct(fbt, lp, 0));
      ValueId lim = C.B.load_ty(f64Ty, C.B.gep_struct(fbt, lp, 1));
      ValueId rre = C.B.load_ty(f64Ty, C.B.gep_struct(fbt, rp, 0));
      ValueId rim = C.B.load_ty(f64Ty, C.B.gep_struct(fbt, rp, 1));
      eq = C.B.and_i64(C.B.fcmp_f64(ICmpPred::EQ, lre, rre),
                       C.B.fcmp_f64(ICmpPred::EQ, lim, rim));
    } else {
      ::bucle::bir::Type* fbt = sem_to_bir(C, ft);
      ValueId lv = C.B.load_ty(fbt, lp);
      ValueId rv = C.B.load_ty(fbt, rp);
      const bool fp = ft && (ft->kind == ::bucle::sem::TypeKind::Real
                          || ft->kind == ::bucle::sem::TypeKind::PhysicalQuantity);
      eq = fp ? C.B.fcmp_f64(ICmpPred::EQ, lv, rv)
              : C.B.icmp_i64(ICmpPred::EQ, lv, rv);
    }
    acc = C.B.and_i64(acc, eq);
  }
  return acc;
}

} // namespace

// BUCLE/RUNTIME-7 (7-F): the view descriptor readers, declared here because the
// linear-algebra block below needs them and their definitions sit with the rest
// of the 5-23 view lowering further down. They are file-scope statics, so the
// declaration has to be file-scope too — repeating it inside the anonymous
// namespace would declare a different function that never gets defined.
static ValueId buchar_view_addr(Context& C, const ::bucle::ast::BaseASTNode* node);
static ValueId buchar_view_axis(Context& C, const ::bucle::sem::Type* viewTy,
                                ValueId viewAddr, unsigned field, long long k);
static ValueId buchar_view_data(Context& C, const ::bucle::sem::Type* viewTy,
                                ValueId viewAddr);

// ─────────────────────────────────────────────────────────────────────────────
// BUCHAR/5-8b — linear-algebra operator lowering (DG-5-Y as amended)
//
// The numeric work lives in the C kernels embedded as bitcode
// (languages/buchar/lowering/runtime/buchar_linalg_rt.c); this side extracts the
// raw buffers from the ARC payloads, allocates the result, and calls one kernel.
// Every reference-counting decision stays here, and the kernels stay ignorant of
// the payload layout — the split that keeps the struct stated in one place.
// ─────────────────────────────────────────────────────────────────────────────
namespace {

// BUCHAR/1-41 (DG-1-41-A): the twin of the semantic predicate, and it carried
// the same rank bound for the same non-reason. Nothing below it needs one —
// `buchar_linalg_alloc_result` takes extents of any length, the elementwise arm
// folds every axis into one flat element count, and the kernels are handed a
// base pointer, a stride and a length whatever shape produced them. Lifting it
// here costs no kernel work at all.
//
// `*` above rank 2 never reaches this file: semantics refuses it by name, which
// is where SG1 puts the refusal. The matmul and SpMV arms below therefore still
// see rank 1 and rank 2 only, and are left exactly as they were.
static bool buchar_linalg_is_collection(const ::bucle::sem::Type* t) {
  if (!t) return false;
  if (t->kind == ::bucle::sem::TypeKind::SparseMatrix) return true;
  return t->kind == ::bucle::sem::TypeKind::DynArray && t->dynArrayRank >= 1;
}

// Elements are numeric by construction (semantics rejects anything else), and a
// PhysicalQuantity lowers to plain f64 — which is the whole reason dimension
// propagation costs nothing at the backend (DG-5-X).
static ::bucle::sem::NumericDomain buchar_linalg_domain(
    const ::bucle::sem::Type* ty) {
  if (ty && ty->kind == ::bucle::sem::TypeKind::Reference
      && !ty->params.empty())
    ty = ty->params[0];
  if (ty && (ty->kind == ::bucle::sem::TypeKind::DynArray
             || ty->kind == ::bucle::sem::TypeKind::SparseMatrix
             || ty->kind == ::bucle::sem::TypeKind::View)
      && !ty->params.empty())
    ty = ty->params[0];
  return ::bucle::sem::domainOf(ty);
}

// BUCHAR/1-76: whether a collection's elements are integers read unsigned
// across 64 bits. A reduction whose answer depends on the top bit - an
// extremum, or a norm's conversion to double - then takes its `_u64` kernel;
// one that only wraps, as `sum` and `dot` do, keeps the single integer kernel.
static bool buchar_linalg_is_u64(const Context& C,
                                 const ::bucle::sem::Type* ty) {
  if (ty && ty->kind == ::bucle::sem::TypeKind::Reference
      && !ty->params.empty())
    ty = ty->params[0];
  if (ty && (ty->kind == ::bucle::sem::TypeKind::DynArray
             || ty->kind == ::bucle::sem::TypeKind::View)
      && !ty->params.empty())
    ty = ty->params[0];
  return ::bucle::lower::ops::impl_is_unsigned_wide(C, ty);
}

static bool buchar_linalg_is_f64(const ::bucle::sem::Type* ty) {
  return buchar_linalg_domain(ty) == ::bucle::sem::NumericDomain::Real;
}

static ValueId buchar_linalg_domain_tag(Context& C,
                                        const ::bucle::sem::Type* ty) {
  using D = ::bucle::sem::NumericDomain;
  switch (buchar_linalg_domain(ty)) {
    case D::Integer: return C.B.const_i64(0);
    case D::Real:    return C.B.const_i64(1);
    case D::Complex: return C.B.const_i64(2);
    case D::None:    return C.B.const_i64(-1);
  }
  return C.B.const_i64(-1);
}

static ValueId buchar_linalg_scalar_addr(Context& C,
                                         const ::bucle::sem::Type* ty,
                                         ValueId value) {
  if (!ty || value == kNoValue) return kNoValue;
  ::bucle::bir::Type* birTy = sem_to_bir_inline(C, ty);
  ValueId addr = C.B.alloca_ty(birTy);
  C.B.store_ty(birTy, addr, value);
  return addr;
}

// BUCLE/RUNTIME-7 (7-K): the elementwise map family's kernel stem.
//
// One row per member, and one column: lowering needs the kernel's name and
// nothing else. The semantic side keeps its own table in
// languages/buchar/sem/src/json_hooks.cpp with the columns IT needs - the
// diagnostic spelling and the three dimension classes - so the two are not
// copies and neither is the membership authority. `isMapIntoBuiltin` is, and it
// lives with the enum in include/bucle/compiler/sem/builtin.hpp.
//
// The stem is the language's own name for the function, not the CRT's: `ln`
// rather than `log`, matching the builtin the programmer wrote and matching
// how `divide`/`scale` are named after `divide_into`/`scale_into`.
static const char* buchar_map_kernel_stem(::bucle::sem::BuiltinKind bk) {
  using BK = ::bucle::sem::BuiltinKind;
  switch (bk) {
    case BK::SqrtInto:  return "sqrt";
    case BK::AbsInto:   return "abs";
    case BK::FloorInto: return "floor";
    case BK::CeilInto:  return "ceil";
    case BK::SinInto:   return "sin";
    case BK::CosInto:   return "cos";
    case BK::TanInto:   return "tan";
    case BK::AsinInto:  return "asin";
    case BK::AcosInto:  return "acos";
    case BK::AtanInto:  return "atan";
    case BK::ExpInto:   return "exp";
    case BK::LnInto:    return "ln";
    case BK::Log10Into: return "log10";
    case BK::Expm1Into: return "expm1";
    case BK::Log1pInto: return "log1p";
    default: return nullptr;
  }
}

static ValueId buchar_linalg_operand(Context& C,
                                     const ::bucle::ast::BaseASTNode* n) {
  if (!n) return kNoValue;
  if (!C.val.count(n) && C.lowerExprCallback) C.lowerExprCallback(n);
  auto it = C.val.find(n);
  return (it != C.val.end()) ? it->second : kNoValue;
}

// Flat element buffer of a dynarray payload.
static ValueId buchar_linalg_data(Context& C, ValueId arr) {
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  return dynarray_rt_call(C, "buchar_dynarray_flat_addr", ptrTy,
                          {ptrTy, C.B.typeI64()}, {arr, C.B.const_i64(0)});
}

// Runtime extent of axis `i`. Read from the payload rather than from the sem
// type's arrayDims because extents are runtime state (DG-5-P): the compile-time
// value is an initial extent, and a resize since then would make it a lie.
static ValueId buchar_linalg_extent(Context& C, ValueId arr, long long axis) {
  return dynarray_rt_call(C, "buchar_dynarray_dimension", C.B.typeI64(),
                          {C.B.typePtr(C.B.typeI8()), C.B.typeI64()},
                          {arr, C.B.const_i64(axis)});
}

// BUCLE/RUNTIME-7 (7-F): a rank-1 kernel operand, resolved to the three things
// the kernels actually take — a base pointer, an element stride, and a length.
//
// A `vector` and a rank-1 `view` are the same operand to semantics but not to
// lowering: a vector is an ARC payload whose elements are contiguous, while a
// view is a borrowed { data, shape, stride } descriptor living in a frame slot.
// Resolving both to this one shape is what lets every call site below emit one
// call rather than branching on the operand kind.
struct LinalgVec {
  // The dynarray payload pointer, or the address of the view descriptor.
  ValueId handle = kNoValue;
  // Non-null exactly when `handle` is a view descriptor address.
  const ::bucle::sem::Type* viewTy = nullptr;
};

// Resolve one argument. `refPosition` says the argument is spelled `ref x`,
// which lowers to the address of the caller's storage: for a vector that is the
// ARC handle slot and has to be loaded to reach the payload, while for a view it
// is already the descriptor address and must NOT be — loading there would read
// field 0 and silently discard the shape and stride.
static LinalgVec buchar_linalg_vec(Context& C,
                                   const ::bucle::ast::BaseASTNode* n,
                                   const ::bucle::sem::Type* semTy,
                                   bool refPosition) {
  LinalgVec r;
  const ::bucle::sem::Type* t = semTy;
  if (t && t->kind == ::bucle::sem::TypeKind::Reference && !t->params.empty())
    t = t->params[0];
  if (t && t->kind == ::bucle::sem::TypeKind::View) {
    r.viewTy = t;
    // A view *variable* is addressable through its symbol slot; a view
    // *construct* used inline exposes its descriptor through C.addr. C.val
    // holds the loaded struct in the second case, which is why this asks for
    // the address rather than reading C.val the way the vector path does.
    r.handle = refPosition ? buchar_linalg_operand(C, n)
                           : buchar_view_addr(C, n);
    return r;
  }
  r.handle = buchar_linalg_operand(C, n);
  if (r.handle != kNoValue && refPosition)
    r.handle = C.B.load_ty(C.B.typePtr(C.B.typeI8()), r.handle);
  return r;
}

static ValueId buchar_linalg_vec_data(Context& C, const LinalgVec& v) {
  if (v.handle == kNoValue) return kNoValue;
  return v.viewTy ? buchar_view_data(C, v.viewTy, v.handle)
                  : buchar_linalg_data(C, v.handle);
}

// Element stride of an operand. A dynarray payload is contiguous, so this is
// the literal 1 — which is also what lets the kernels' unit-stride guard fold
// away entirely at every contiguous call site once the fragment is inlined.
static ValueId buchar_linalg_vec_stride(Context& C, const LinalgVec& v) {
  if (!v.viewTy) return C.B.const_i64(1);
  return v.handle == kNoValue ? kNoValue
                              : buchar_view_axis(C, v.viewTy, v.handle, 2, 0);
}

// Length of a rank-1 operand: shape[0] for a view, axis 0 of the payload
// otherwise. Runtime state on both sides, for the reason DG-5-P records.
static ValueId buchar_linalg_vec_len(Context& C, const LinalgVec& v) {
  if (v.handle == kNoValue) return kNoValue;
  return v.viewTy ? buchar_view_axis(C, v.viewTy, v.handle, 1, 0)
                  : buchar_linalg_extent(C, v.handle, 0);
}

// BUCLE/RUNTIME-7 (7-B, DG-RT-H): trap when a runtime extent does not match the
// length this call derived from another operand.
//
// Lowering owns the check because lowering is the only side that *can* make it.
// A kernel receives raw buffers and one length: `scale_into` is handed the
// source length and writes that many elements into whatever the destination
// pointer addresses, and `spmv` is never given the matrix's column count at
// all, so neither could detect the mismatch even if it wanted to. Semantics
// rejects a mismatch between two compile-time extents, but an extent is runtime
// state (DG-5-P) — `.resize()` changes one and a `vector[T, 1]` parameter
// carries a rank marker rather than a length — so the static rule was never the
// whole answer, and `buchar_linalg_extents_conflict` has always named a runtime
// conformance trap as the rest of it. This is that trap.
//
// Every other element access BUCHAR owns is bounds-checked; before this, the
// kernel boundary was the one place a whole buffer was written without one.
static void buchar_linalg_require_extent(Context& C, const char* op,
                                         const char* role,
                                         ValueId required, ValueId actual) {
  if (!C.currentFn || required == kNoValue || actual == kNoValue) return;
  auto* i64Ty = C.B.typeI64();
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  ValueId bad = C.B.icmp_i64(ICmpPred::NE, actual, required);

  // createBlock moves the insertion point, so branch from the captured
  // predecessor rather than from whichever block was created last.
  auto* preBB = C.B.BB;
  auto& errBB = C.B.createBlock(*C.currentFn, C.freshLabel("linalg.extent.err"));
  auto& okBB  = C.B.createBlock(*C.currentFn, C.freshLabel("linalg.extent.ok"));
  C.B.positionAtEnd(preBB);
  C.B.cond_br(bad, errBB.name, okBB.name);
  C.B.positionAtEnd(&errBB);
  dynarray_rt_call(C, "buchar_linalg_extent_error", C.B.typeVoid(),
                   {ptrTy, ptrTy, i64Ty, i64Ty},
                   {C.B.const_cstr(op), C.B.const_cstr(role), required, actual});
  C.B.br(okBB.name);  // the helper exits(1); keep the CFG well-formed
  C.B.positionAtEnd(&okBB);
}

// BUCLE/RUNTIME-7 (7-G): trap when a reduction with no identity is handed an
// empty operand.
//
// `sum` answers 0 and needs none of this; `minimum` and `maximum` have no
// identity, and a kernel that invented one - the largest representable value,
// say - would be manufacturing an answer the data never held. The test is here
// for DG-RT-H's reason rather than a new one: lowering already holds the
// operand's runtime length, while the kernel would have to read a[0] to
// discover there was nothing to read.
static void buchar_linalg_require_nonempty(Context& C, const char* op,
                                           ValueId length) {
  if (!C.currentFn || length == kNoValue) return;
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  ValueId empty = C.B.icmp_i64(ICmpPred::SLE, length, C.B.const_i64(0));

  auto* preBB = C.B.BB;
  auto& errBB = C.B.createBlock(*C.currentFn, C.freshLabel("linalg.empty.err"));
  auto& okBB  = C.B.createBlock(*C.currentFn, C.freshLabel("linalg.empty.ok"));
  C.B.positionAtEnd(preBB);
  C.B.cond_br(empty, errBB.name, okBB.name);
  C.B.positionAtEnd(&errBB);
  dynarray_rt_call(C, "buchar_linalg_empty_error", C.B.typeVoid(), {ptrTy},
                   {C.B.const_cstr(op)});
  C.B.br(okBB.name);  // the helper exits(1); keep the CFG well-formed
  C.B.positionAtEnd(&okBB);
}

// One CSR field of a sparsematrix payload, by index (0 rowOffsets, 1 colIndices,
// 2 values, 3 rows, 4 cols, 5 nnz, 6 elemSize).
static ValueId buchar_linalg_csr_field(Context& C, ValueId mat, unsigned idx,
                                       ::bucle::bir::Type* fieldTy) {
  auto* i64Ty = C.B.typeI64();
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  ::bucle::bir::Type* csrTy = C.B.typeStruct(
      "BucharSparseMatrix", {ptrTy, ptrTy, ptrTy, i64Ty, i64Ty, i64Ty, i64Ty});
  return C.B.load_ty(fieldTy, C.B.gep_struct(csrTy, mat, idx));
}

// BUCLE/RUNTIME-7 (7-C, DG-RT-D): the layout of bucle_rt_status.
//
// This is the compiler-side authority that header names: it must stay
// {i32 category, i64 position}, because the slot allocated here is the memory
// the compiled kernel writes its return value into.
static ::bucle::bir::Type* buchar_linalg_status_ty(Context& C) {
  return C.B.typeStruct("BucleRtStatus", {C.B.typeI32(), C.B.typeI64()});
}

// BUCLE/RUNTIME-7 (7-C, DG-RT-D): trap on a failed kernel status.
//
// Deliberately ignorant of the category vocabulary. The only value from
// bucle_rt_status.h that appears in C++ is zero, meaning success; the raw pair
// goes to buchar_linalg_status_error, which owns the mapping to text. That is
// what keeps the two sides from drifting - there is no table here to drift.
//
// The reporting policy 7-C pins keys on the call site rather than the category:
// this helper serves the sparse operators, which have no surface channel for a
// status, so every non-zero category traps. A future factorization builtin
// declared to return `numerical_status` converts the pair to that enum instead
// and does not come through here.
static void buchar_linalg_trap_on_status(Context& C, const char* op,
                                         ValueId statusSlot) {
  if (!C.currentFn || statusSlot == kNoValue) return;
  auto* i32Ty = C.B.typeI32();
  auto* i64Ty = C.B.typeI64();
  auto* ptrTy = C.B.typePtr(C.B.typeI8());

  auto* statusTy = buchar_linalg_status_ty(C);
  // The category is passed to the reporter at its declared i32 width and
  // widened only for the comparison, the builder's integer compare being
  // 64-bit. Signedness is irrelevant to a test against zero; sext is the
  // honest choice for a signed field.
  const ValueId category =
      C.B.load_ty(i32Ty, C.B.gep_struct(statusTy, statusSlot, 0));
  const ValueId position =
      C.B.load_ty(i64Ty, C.B.gep_struct(statusTy, statusSlot, 1));
  const ValueId bad = C.B.icmp_i64(ICmpPred::NE, C.B.widen_int(category, false),
                                   C.B.const_i64(0));

  // createBlock moves the insertion point, so branch from the captured
  // predecessor rather than from whichever block was created last.
  auto* preBB = C.B.BB;
  auto& errBB = C.B.createBlock(*C.currentFn, C.freshLabel("linalg.status.err"));
  auto& okBB  = C.B.createBlock(*C.currentFn, C.freshLabel("linalg.status.ok"));
  C.B.positionAtEnd(preBB);
  C.B.cond_br(bad, errBB.name, okBB.name);
  C.B.positionAtEnd(&errBB);
  dynarray_rt_call(C, "buchar_linalg_status_error", C.B.typeVoid(),
                   {ptrTy, i32Ty, i64Ty},
                   {C.B.const_cstr(op), category, position});
  C.B.br(okBB.name);  // the reporter exits(1); keep the CFG well-formed
  C.B.positionAtEnd(&okBB);
}

// Recoverable sparse kernels return their status as BUCHAR's tuple[int, int].
// Allocation failure is the one category the language cannot recover from, so
// it retains the established positioned trap while every numerical category is
// copied through unchanged for sparse.bu to map to numerical_status.
static ValueId buchar_linalg_recover_status(
    Context& C, const char* op, ValueId statusSlot,
    const ::bucle::sem::Type* resultTy) {
  if (!C.currentFn || statusSlot == kNoValue || !resultTy) return kNoValue;
  auto* i32Ty = C.B.typeI32();
  auto* i64Ty = C.B.typeI64();
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  auto* statusTy = buchar_linalg_status_ty(C);
  const ValueId category =
      C.B.load_ty(i32Ty, C.B.gep_struct(statusTy, statusSlot, 0));
  const ValueId position =
      C.B.load_ty(i64Ty, C.B.gep_struct(statusTy, statusSlot, 1));
  const ValueId category64 = C.B.widen_int(category, false);
  const ValueId allocationFailed =
      C.B.icmp_i64(ICmpPred::EQ, category64, C.B.const_i64(1));

  auto* preBB = C.B.BB;
  auto& errBB = C.B.createBlock(*C.currentFn,
                                C.freshLabel("linalg.alloc.err"));
  auto& okBB = C.B.createBlock(*C.currentFn,
                               C.freshLabel("linalg.alloc.ok"));
  C.B.positionAtEnd(preBB);
  C.B.cond_br(allocationFailed, errBB.name, okBB.name);
  C.B.positionAtEnd(&errBB);
  dynarray_rt_call(C, "buchar_linalg_status_error", C.B.typeVoid(),
                   {ptrTy, i32Ty, i64Ty},
                   {C.B.const_cstr(op), category, position});
  C.B.br(okBB.name);
  C.B.positionAtEnd(&okBB);

  auto* tupleTy = sem_to_bir(C, resultTy);
  const ValueId tupleSlot = C.B.alloca_ty_hoisted(
      tupleTy, &C.currentFn->blocks.front(), C.allocaInsertIdx);
  C.B.store_ty(i64Ty, C.B.gep_struct(tupleTy, tupleSlot, 0), category64);
  C.B.store_ty(i64Ty, C.B.gep_struct(tupleTy, tupleSlot, 1), position);
  return C.B.load_ty(tupleTy, tupleSlot);
}

static ValueId buchar_linalg_factor_kernel(
    Context& C, const std::string& kernel, const char* op,
    ValueId source, ValueId destinationSlot,
    const ::bucle::sem::Type* resultTy) {
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  auto* i64Ty = C.B.typeI64();
  auto slot = [&](::bucle::bir::Type* ty) {
    return C.currentFn
        ? C.B.alloca_ty_hoisted(ty, &C.currentFn->blocks.front(),
                                C.allocaInsertIdx)
        : C.B.alloca_ty(ty);
  };
  const ValueId status = slot(buchar_linalg_status_ty(C));
  const ValueId outRp = slot(ptrTy);
  const ValueId outCi = slot(ptrTy);
  const ValueId outVal = slot(ptrTy);
  const ValueId outNnz = slot(i64Ty);
  const ValueId n = buchar_linalg_csr_field(C, source, 3, i64Ty);
  dynarray_rt_call(
      C, kernel, C.B.typeVoid(),
      {ptrTy, ptrTy, ptrTy, ptrTy, ptrTy, ptrTy, ptrTy, ptrTy, i64Ty},
      {status, outRp, outCi, outVal, outNnz,
       buchar_linalg_csr_field(C, source, 0, ptrTy),
       buchar_linalg_csr_field(C, source, 1, ptrTy),
       buchar_linalg_csr_field(C, source, 2, ptrTy), n});

  auto* statusTy = buchar_linalg_status_ty(C);
  const ValueId category = C.B.load_ty(
      C.B.typeI32(), C.B.gep_struct(statusTy, status, 0));
  const ValueId success = C.B.icmp_i64(
      ICmpPred::EQ, C.B.widen_int(category, false), C.B.const_i64(0));
  auto* preBB = C.B.BB;
  auto& adoptBB = C.B.createBlock(*C.currentFn,
                                  C.freshLabel("linalg.factor.adopt"));
  auto& doneBB = C.B.createBlock(*C.currentFn,
                                 C.freshLabel("linalg.factor.done"));
  C.B.positionAtEnd(preBB);
  C.B.cond_br(success, adoptBB.name, doneBB.name);
  C.B.positionAtEnd(&adoptBB);
  const ValueId adopted = dynarray_rt_call(
      C, "buchar_sparsematrix_adopt", ptrTy,
      {ptrTy, ptrTy, ptrTy, i64Ty, i64Ty, i64Ty, i64Ty},
      {C.B.load_ty(ptrTy, outRp), C.B.load_ty(ptrTy, outCi),
       C.B.load_ty(ptrTy, outVal), n, n, C.B.load_ty(i64Ty, outNnz),
       C.B.const_i64(8)});
  C.B.arc_release(C.B.load_ty(ptrTy, destinationSlot));
  C.B.store_ty(ptrTy, destinationSlot, adopted);
  C.B.br(doneBB.name);
  C.B.positionAtEnd(&doneBB);
  return buchar_linalg_recover_status(C, op, status, resultTy);
}

// Call a sparse kernel that allocates its own CSR result, then adopt the three
// buffers it returns into an ARC sparsematrix. `extraArgs` follows the four
// out-parameter slots the kernels share; `rows`/`cols` describe the result.
//
// The kernels report failure through a bucle_rt_status, which is 16 bytes and
// therefore returned in memory on this target: the slot is the call's hidden
// leading pointer argument, and the LLVM declaration is a void function whose
// first parameter is that slot. gen_runtime_abi.py and the ABI audit perform
// the same rewrite from the `status` spelling, so all three agree.
//
// Before 7-C the bare `int` these kernels returned was discarded here, and the
// null out parameters an allocation failure leaves behind were adopted into an
// ARC matrix - so running out of memory produced a silently empty result. It
// now traps.
static ValueId buchar_linalg_sparse_kernel(
    Context& C, const std::string& kernel, const char* op,
    const std::vector<::bucle::bir::Type*>& extraTys,
    const std::vector<ValueId>& extraArgs,
    ValueId rows, ValueId cols, long long elemBytes = 8) {
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  auto* i64Ty = C.B.typeI64();

  // Hoisted to the entry block, which is what every other slot-allocating site
  // in this file already does. These five were the exception, and a plain
  // alloca in an expression's own block is inside the loop when the expression
  // is: `for i in range(n): let s = p + q;` grew the stack by a frame's worth of
  // slots per iteration and exhausted it, measured to die between 1e3 and 5e4
  // iterations, at -O 0 and -O 2 alike - the optimizer does not hoist a
  // non-entry alloca. That predates 7-C, which found it by adding a fifth slot
  // to the four already there; the slots are written by the call and read
  // immediately after, so sharing one set across iterations is what they always
  // wanted.
  auto slot = [&](::bucle::bir::Type* ty) {
    return C.currentFn
        ? C.B.alloca_ty_hoisted(ty, &C.currentFn->blocks.front(),
                                C.allocaInsertIdx)
        : C.B.alloca_ty(ty);
  };
  const ValueId status = slot(buchar_linalg_status_ty(C));
  const ValueId outRp  = slot(ptrTy);
  const ValueId outCi  = slot(ptrTy);
  const ValueId outVal = slot(ptrTy);
  const ValueId outNnz = slot(i64Ty);

  std::vector<::bucle::bir::Type*> tys{ptrTy, ptrTy, ptrTy, ptrTy, ptrTy};
  std::vector<ValueId> args{status, outRp, outCi, outVal, outNnz};
  tys.insert(tys.end(), extraTys.begin(), extraTys.end());
  args.insert(args.end(), extraArgs.begin(), extraArgs.end());
  dynarray_rt_call(C, kernel, C.B.typeVoid(), tys, args);
  buchar_linalg_trap_on_status(C, op, status);

  return dynarray_rt_call(
      C, "buchar_sparsematrix_adopt", ptrTy,
      {ptrTy, ptrTy, ptrTy, i64Ty, i64Ty, i64Ty, i64Ty},
      {C.B.load_ty(ptrTy, outRp), C.B.load_ty(ptrTy, outCi),
       C.B.load_ty(ptrTy, outVal), rows, cols,
       C.B.load_ty(i64Ty, outNnz), C.B.const_i64(elemBytes)});
}

// Allocate the result collection for a linalg operator, sized from the extents
// the operands actually hold at run time.
//
// Deliberately NOT impl_dynarray_default_alloc: that helper honours a supplied
// runtime extent only where the sem type's arrayDims carries the runtime
// sentinel, and falls back to the compile-time constant otherwise. For a linalg
// result the compile-time extent is derived from the operands' *declared* types,
// which is exactly the thing that cannot be trusted — `a: sparsematrix[float,1,1]`
// bound to a 3x3 argument would size the result 1 while the kernel writes 3, and
// a resized dynarray breaks the same way. Extents are runtime state (DG-5-P), so
// the runtime value is the only correct source and is used unconditionally here.
static ValueId buchar_linalg_alloc_result(
    Context& C, const ::bucle::sem::Type* resTy,
    const std::vector<ValueId>& extents) {
  if (!resTy || extents.empty()) return kNoValue;
  auto* ptrTy  = C.B.typePtr(C.B.typeI8());
  auto* i64Ty  = C.B.typeI64();

  const ::bucle::sem::Type* elemSemTy =
      resTy->params.empty() ? nullptr : resTy->params[0];
  // Linalg elements are numeric scalars (semantics rejects anything else), so
  // the BIR type is the whole storage and its size is the element stride. It
  // must be the *inline* type, matching every other collection allocation and
  // subscript: a narrow element strides at its declared width (BUCHAR/1-13),
  // and an allocation that disagreed with the subscript would mis-address.
  ValueId elemSize = C.B.size_of_ty(
      elemSemTy ? sem_to_bir_inline(C, elemSemTy) : C.B.typeI64());

  const long long rank = static_cast<long long>(extents.size());
  ValueId shape = C.B.alloca_array_const(i64Ty, rank,
                                         &C.currentFn->blocks.front(),
                                         C.allocaInsertIdx);
  for (long long i = 0; i < rank; ++i)
    C.B.store_ty(i64Ty, C.B.gep(i64Ty, shape, C.B.const_i64(i)),
                 extents[static_cast<std::size_t>(i)]);
  return dynarray_rt_call(C, "buchar_dynarray_new_shaped", ptrTy,
                          {i64Ty, i64Ty, ptrTy},
                          {C.B.const_i64(rank), elemSize, shape});
}

// Emit the linear-algebra arm for `node` when either operand is a collection.
// Returns false when the node is not ours, so the caller falls through to the
// ordinary scalar path unchanged.
static bool buchar_lower_linalg_binary(Context& C,
                                       const ::bucle::ast::BaseASTNode& node,
                                       const std::string& oper,
                                       const std::string& lhsField,
                                       const std::string& rhsField) {
  if (!C.S) return false;
  const auto* lhsNode = child_field(node, lhsField);
  const auto* rhsNode = child_field(node, rhsField);
  if (!lhsNode || !rhsNode) return false;

  auto lit = C.S->resolvedType.find(lhsNode);
  auto rit = C.S->resolvedType.find(rhsNode);
  auto nit = C.S->resolvedType.find(&node);
  const ::bucle::sem::Type* lTy = (lit != C.S->resolvedType.end()) ? lit->second : nullptr;
  const ::bucle::sem::Type* rTy = (rit != C.S->resolvedType.end()) ? rit->second : nullptr;
  const ::bucle::sem::Type* resTy = (nit != C.S->resolvedType.end()) ? nit->second : nullptr;

  const bool lColl = buchar_linalg_is_collection(lTy);
  const bool rColl = buchar_linalg_is_collection(rTy);
  if (!lColl && !rColl) return false;
  if (!resTy) return false;

  const bool lSparse = lColl && lTy->kind == ::bucle::sem::TypeKind::SparseMatrix;
  const bool rSparse = rColl && rTy->kind == ::bucle::sem::TypeKind::SparseMatrix;

  const ::bucle::sem::Type* resultElem =
      buchar_linalg_is_collection(resTy) && !resTy->params.empty()
          ? resTy->params[0] : resTy;
  const auto resultDomain = buchar_linalg_domain(resultElem);
  const bool complex = resultDomain == ::bucle::sem::NumericDomain::Complex;
  const bool f64 = resultDomain == ::bucle::sem::NumericDomain::Real;
  auto* ptrTy  = C.B.typePtr(C.B.typeI8());
  auto* i64Ty  = C.B.typeI64();
  auto* f64Ty  = C.B.typeF64();
  auto* voidTy = C.B.typeVoid();
  auto* elemTy = complex ? sem_to_bir_inline(C, resultElem)
                         : (f64 ? f64Ty : i64Ty);
  const char* sfx = complex ? "_c128" : (f64 ? "_f64" : "_i64");

  const ValueId lv = buchar_linalg_operand(C, lhsNode);
  const ValueId rv = buchar_linalg_operand(C, rhsNode);
  if (lv == kNoValue || rv == kNoValue) return false;

  const long long lRank = lColl ? lTy->dynArrayRank : 0;
  const long long rRank = rColl ? rTy->dynArrayRank : 0;

  // ── scale: collection with scalar ───────────────────────────────────────
  if ((oper == "*" || oper == "/") && (lColl != rColl)) {
    const ValueId coll   = lColl ? lv : rv;
    ValueId       scalar = lColl ? rv : lv;
    // BUCLE/RUNTIME-7 (7-J): `A / s` DIVIDES. It used to be spelled `A * (1/s)`
    // - one kernel for both operators, one division instead of one per element -
    // and that is the trade 7-F rejected by name for the two loops that
    // normalise a GMRES basis vector: `x * (1/b)` is not `x / b` in binary64,
    // and a compiler must not spend a program's arithmetic on its own speed.
    // The reals lost their last bits to it; the INTEGERS lost everything, since
    // the reciprocal of any |s| > 1 truncates to zero and `v / 2` answered a
    // vector of zeros. `buchar_linalg_divide_f64` and `_i64` already exist -
    // 7-F added them for `divide_into` - so this is a routing change at no ABI
    // cost, and the divisor reaches the kernel as itself.
    const char* kernel = (oper == "/") ? "buchar_linalg_divide"
                                       : "buchar_linalg_scale";
    // 7-J, DG-RT-J: the integer kernel's `a[i] / s` is undefined for a zero `s`.
    // One test at the call site, where the divisor is still a scalar.
    const auto* scalarNode = lColl ? rhsNode : lhsNode;
    if (oper == "/" && resultDomain == ::bucle::sem::NumericDomain::Integer
        && !::bucle::lower::ops::impl_divisor_is_proven_nonzero(C, scalarNode))
      ::bucle::lower::ops::impl_emit_nonzero_divisor_guard(C, "/", scalar);

    if (lSparse || rSparse) {
      if (complex) {
        const ValueId rows = buchar_linalg_csr_field(C, coll, 3, i64Ty);
        const ValueId cols = buchar_linalg_csr_field(C, coll, 4, i64Ty);
        const auto* scalarTy = lColl ? rTy : lTy;
        const ValueId scalarAddr =
            buchar_linalg_scalar_addr(C, scalarTy, scalar);
        C.val[&node] = buchar_linalg_sparse_kernel(
            C, oper == "/" ? "buchar_linalg_spdivide_c128"
                            : "buchar_linalg_spscale_c128",
            oper.c_str(),
            {ptrTy, ptrTy, ptrTy, i64Ty, ptrTy, i64Ty, i64Ty},
            {buchar_linalg_csr_field(C, coll, 0, ptrTy),
             buchar_linalg_csr_field(C, coll, 1, ptrTy),
             buchar_linalg_csr_field(C, coll, 2, ptrTy),
             buchar_linalg_domain_tag(C, lColl ? lTy : rTy), scalarAddr,
             buchar_linalg_domain_tag(C, scalarTy), rows},
            rows, cols, 16);
        return true;
      }
      // Scaling preserves the pattern exactly, so the cheapest correct result is
      // a clone with its values rewritten in place — no merge, no reallocation,
      // and the clone already owns buffers the destructor will free.
      const ValueId cl = dynarray_rt_call(C, "buchar_sparsematrix_clone", ptrTy,
                                          {ptrTy}, {coll});
      // 7-J: the sparse arm divides too. It is f64-only, so `spdivide` has no
      // integer twin and no guard - a real zero divisor is IEEE here as it is
      // for every other real division in this runtime.
      dynarray_rt_call(C, (oper == "/") ? "buchar_linalg_spdivide_f64"
                                        : "buchar_linalg_spscale_f64", voidTy,
                       {ptrTy, ptrTy, f64Ty, i64Ty},
                       {buchar_linalg_csr_field(C, cl, 2, ptrTy),
                        buchar_linalg_csr_field(C, cl, 2, ptrTy), scalar,
                        buchar_linalg_csr_field(C, cl, 5, i64Ty)});
      C.val[&node] = cl;
      return true;
    }
    const long long rank = lColl ? lRank : rRank;
    std::vector<ValueId> ext;
    for (long long i = 0; i < rank; ++i)
      ext.push_back(buchar_linalg_extent(C, coll, i));
    ValueId n = ext[0];
    for (std::size_t i = 1; i < ext.size(); ++i) n = C.B.mul_i64(n, ext[i]);

    const ValueId out  = buchar_linalg_alloc_result(C, resTy, ext);
    const ValueId outD = buchar_linalg_data(C, out);
    const ValueId inD  = buchar_linalg_data(C, coll);
    // 7-F: the operators stay dynarray-only, so every buffer here is a
    // contiguous payload and the stride is the literal 1.
    const ValueId one = C.B.const_i64(1);
    if (complex) {
      const auto* scalarTy = lColl ? rTy : lTy;
      const ValueId scalarAddr =
          buchar_linalg_scalar_addr(C, scalarTy, scalar);
      dynarray_rt_call(C, std::string(kernel) + sfx, voidTy,
                       {ptrTy, i64Ty, ptrTy, i64Ty, i64Ty,
                        ptrTy, i64Ty, i64Ty},
                       {outD, one, inD, one,
                        buchar_linalg_domain_tag(C, lColl ? lTy : rTy),
                        scalarAddr, buchar_linalg_domain_tag(C, scalarTy), n});
      C.val[&node] = out;
      return true;
    }
    dynarray_rt_call(C, std::string(kernel) + sfx, voidTy,
                     {ptrTy, i64Ty, ptrTy, i64Ty, elemTy, i64Ty},
                     {outD, one, inD, one, scalar, n});
    C.val[&node] = out;
    return true;
  }

  if (!lColl || !rColl) return false;

  // ── elementwise: v +/- w, A +/- B (dense; sparse pair declined above) ────
  if (oper == "+" || oper == "-") {
    if (lSparse && rSparse) {
      // Pattern union by row-wise merge; an exactly cancelling entry is dropped
      // so the "no stored zero" invariant 5-8a's finalisation established holds
      // for computed matrices too.
      const ValueId rows = buchar_linalg_csr_field(C, lv, 3, i64Ty);
      const ValueId cols = buchar_linalg_csr_field(C, lv, 4, i64Ty);
      // 7-B: the row-wise merge walks both operands' row-offset arrays to the
      // LEFT operand's row count, so a shorter right operand is read past its
      // end. Columns are checked too: a merged entry keeps its column index,
      // and the result is described with the left operand's shape.
      buchar_linalg_require_extent(C, oper.c_str(), "right operand rows", rows,
                                   buchar_linalg_csr_field(C, rv, 3, i64Ty));
      buchar_linalg_require_extent(C, oper.c_str(), "right operand columns",
                                   cols,
                                   buchar_linalg_csr_field(C, rv, 4, i64Ty));
      if (complex) {
        C.val[&node] = buchar_linalg_sparse_kernel(
            C, "buchar_linalg_spadd_c128", oper.c_str(),
            {ptrTy, ptrTy, ptrTy, i64Ty, ptrTy, ptrTy, ptrTy, i64Ty,
             f64Ty, i64Ty},
            {buchar_linalg_csr_field(C, lv, 0, ptrTy),
             buchar_linalg_csr_field(C, lv, 1, ptrTy),
             buchar_linalg_csr_field(C, lv, 2, ptrTy),
             buchar_linalg_domain_tag(C, lTy),
             buchar_linalg_csr_field(C, rv, 0, ptrTy),
             buchar_linalg_csr_field(C, rv, 1, ptrTy),
             buchar_linalg_csr_field(C, rv, 2, ptrTy),
             buchar_linalg_domain_tag(C, rTy),
             C.B.const_f64(oper == "-" ? -1.0 : 1.0), rows},
            rows, cols, 16);
      } else {
        C.val[&node] = buchar_linalg_sparse_kernel(
            C, "buchar_linalg_spadd_f64", oper.c_str(),
            {ptrTy, ptrTy, ptrTy, ptrTy, ptrTy, ptrTy, f64Ty, i64Ty},
            {buchar_linalg_csr_field(C, lv, 0, ptrTy),
             buchar_linalg_csr_field(C, lv, 1, ptrTy),
             buchar_linalg_csr_field(C, lv, 2, ptrTy),
             buchar_linalg_csr_field(C, rv, 0, ptrTy),
             buchar_linalg_csr_field(C, rv, 1, ptrTy),
             buchar_linalg_csr_field(C, rv, 2, ptrTy),
             C.B.const_f64(oper == "-" ? -1.0 : 1.0), rows},
            rows, cols);
      }
      return true;
    }
    if (lSparse || rSparse) return false;   // mixed storage: rejected in sem
    std::vector<ValueId> ext;
    for (long long i = 0; i < lRank; ++i)
      ext.push_back(buchar_linalg_extent(C, lv, i));
    ValueId n = ext[0];
    for (std::size_t i = 1; i < ext.size(); ++i) n = C.B.mul_i64(n, ext[i]);
    // 7-B: the element count comes from the left operand and the kernel reads
    // that many from the right, so the right is checked per axis rather than on
    // the product — a 2x6 and a 3x4 hold the same number of elements and are
    // still not the same shape.
    for (long long i = 0; i < lRank && i < rRank; ++i)
      buchar_linalg_require_extent(C, oper.c_str(), "right operand", ext[i],
                                   buchar_linalg_extent(C, rv, i));

    const ValueId s = complex ? kNoValue : (oper == "-")
        ? (f64 ? C.B.const_f64(-1.0) : C.B.const_i64(-1))
        : (f64 ? C.B.const_f64(1.0)  : C.B.const_i64(1));
    const ValueId out = buchar_linalg_alloc_result(C, resTy, ext);
    // 7-G: the kernel now carries a stride per buffer, because `axpby_into`
    // reaches the same one and a view is a legal operand there. The operators
    // still take collections only, so all three strides are the literal 1 — and
    // that is exactly what folds the kernel's unit-stride guard away at this
    // call site, leaving the loop this operator emitted before.
    const ValueId unit = C.B.const_i64(1);
    if (complex) {
      const ValueId scale = C.B.alloca_ty(f64Ty);
      C.B.store_ty(f64Ty, scale,
                   C.B.const_f64(oper == "-" ? -1.0 : 1.0));
      dynarray_rt_call(
          C, "buchar_linalg_axpby_c128", voidTy,
          {ptrTy, i64Ty, ptrTy, i64Ty, i64Ty, ptrTy, i64Ty,
           ptrTy, i64Ty, i64Ty, i64Ty},
          {buchar_linalg_data(C, out), unit,
           buchar_linalg_data(C, lv), unit, buchar_linalg_domain_tag(C, lTy),
           scale, C.B.const_i64(1), buchar_linalg_data(C, rv), unit,
           buchar_linalg_domain_tag(C, rTy), n});
      C.val[&node] = out;
      return true;
    }
    dynarray_rt_call(C, std::string("buchar_linalg_axpby") + sfx, voidTy,
                     {ptrTy, i64Ty, ptrTy, i64Ty, ptrTy, i64Ty, elemTy, i64Ty},
                     {buchar_linalg_data(C, out), unit,
                      buchar_linalg_data(C, lv), unit,
                      buchar_linalg_data(C, rv), unit, s, n});
    C.val[&node] = out;
    return true;
  }

  // ── BUCHAR/5-25: `><` outer product, rank 1 with rank 1 ─────────────────
  // Emits exactly what `outer(a, b)` emits in buchar_lower_linalg_call: the
  // operator is sugar, so it shares the builtin's kernel rather than acquiring
  // one of its own. Sem has already declined every other shape, sparse
  // included, so the two extents are the result's and nothing contracts.
  if (oper == "><") {
    const ValueId aLen = buchar_linalg_extent(C, lv, 0);
    const ValueId bLen = buchar_linalg_extent(C, rv, 0);
    const ValueId out  = buchar_linalg_alloc_result(C, resTy, {aLen, bLen});
    const ValueId one = C.B.const_i64(1);
    if (complex) {
      dynarray_rt_call(
          C, "buchar_linalg_outer_c128", voidTy,
          {ptrTy, ptrTy, i64Ty, i64Ty, ptrTy, i64Ty, i64Ty, i64Ty, i64Ty},
          {buchar_linalg_data(C, out), buchar_linalg_data(C, lv), one,
           buchar_linalg_domain_tag(C, lTy), buchar_linalg_data(C, rv), one,
           buchar_linalg_domain_tag(C, rTy), aLen, bLen});
      C.val[&node] = out;
      return true;
    }
    dynarray_rt_call(C, std::string("buchar_linalg_outer") + sfx, voidTy,
                     {ptrTy, ptrTy, i64Ty, ptrTy, i64Ty, i64Ty, i64Ty},
                     {buchar_linalg_data(C, out), buchar_linalg_data(C, lv), one,
                      buchar_linalg_data(C, rv), one, aLen, bLen});
    C.val[&node] = out;
    return true;
  }

  if (oper != "*") return false;

  // ── SpMV: sparse matrix times dense vector ──────────────────────────────
  if (lSparse && rRank == 1) {
    const ValueId rows = buchar_linalg_csr_field(C, lv, 3, i64Ty);
    // 7-B: the kernel gathers x[colidx[p]] and is never told the column bound,
    // so a vector shorter than the matrix is an out-of-bounds read the kernel
    // structurally cannot detect.
    buchar_linalg_require_extent(C, "*", "vector operand",
                                 buchar_linalg_csr_field(C, lv, 4, i64Ty),
                                 buchar_linalg_extent(C, rv, 0));
    const ValueId out  = buchar_linalg_alloc_result(C, resTy, {rows});
    const ValueId one = C.B.const_i64(1);
    if (complex) {
      dynarray_rt_call(
          C, "buchar_linalg_spmv_c128", voidTy,
          {ptrTy, i64Ty, ptrTy, ptrTy, ptrTy, i64Ty,
           ptrTy, i64Ty, i64Ty, i64Ty},
          {buchar_linalg_data(C, out), one,
           buchar_linalg_csr_field(C, lv, 0, ptrTy),
           buchar_linalg_csr_field(C, lv, 1, ptrTy),
           buchar_linalg_csr_field(C, lv, 2, ptrTy),
           buchar_linalg_domain_tag(C, lTy), buchar_linalg_data(C, rv), one,
           buchar_linalg_domain_tag(C, rTy), rows});
    } else {
      dynarray_rt_call(C, std::string("buchar_linalg_spmv") + sfx, voidTy,
                       {ptrTy, i64Ty, ptrTy, ptrTy, ptrTy, ptrTy, i64Ty, i64Ty},
                       {buchar_linalg_data(C, out), one,
                        buchar_linalg_csr_field(C, lv, 0, ptrTy),
                        buchar_linalg_csr_field(C, lv, 1, ptrTy),
                        buchar_linalg_csr_field(C, lv, 2, ptrTy),
                        buchar_linalg_data(C, rv), one, rows});
    }
    C.val[&node] = out;
    return true;
  }
  // ── sparse matmul: Gustavson, two passes, exact result size before writing ─
  if (lSparse && rSparse) {
    const ValueId rows = buchar_linalg_csr_field(C, lv, 3, i64Ty);
    const ValueId cols = buchar_linalg_csr_field(C, rv, 4, i64Ty);
    // 7-B: Gustavson's inner pass indexes B's row-offset array with A's column
    // indices, so B must have exactly as many rows as A has columns.
    buchar_linalg_require_extent(C, "*", "right operand rows",
                                 buchar_linalg_csr_field(C, lv, 4, i64Ty),
                                 buchar_linalg_csr_field(C, rv, 3, i64Ty));
    if (complex) {
      C.val[&node] = buchar_linalg_sparse_kernel(
          C, "buchar_linalg_spmm_c128", "*",
          {ptrTy, ptrTy, ptrTy, i64Ty, ptrTy, ptrTy, ptrTy, i64Ty,
           i64Ty, i64Ty},
          {buchar_linalg_csr_field(C, lv, 0, ptrTy),
           buchar_linalg_csr_field(C, lv, 1, ptrTy),
           buchar_linalg_csr_field(C, lv, 2, ptrTy),
           buchar_linalg_domain_tag(C, lTy),
           buchar_linalg_csr_field(C, rv, 0, ptrTy),
           buchar_linalg_csr_field(C, rv, 1, ptrTy),
           buchar_linalg_csr_field(C, rv, 2, ptrTy),
           buchar_linalg_domain_tag(C, rTy), rows, cols},
          rows, cols, 16);
    } else {
      C.val[&node] = buchar_linalg_sparse_kernel(
          C, "buchar_linalg_spmm_f64", "*",
          {ptrTy, ptrTy, ptrTy, ptrTy, ptrTy, ptrTy, i64Ty, i64Ty},
          {buchar_linalg_csr_field(C, lv, 0, ptrTy),
           buchar_linalg_csr_field(C, lv, 1, ptrTy),
           buchar_linalg_csr_field(C, lv, 2, ptrTy),
           buchar_linalg_csr_field(C, rv, 0, ptrTy),
           buchar_linalg_csr_field(C, rv, 1, ptrTy),
           buchar_linalg_csr_field(C, rv, 2, ptrTy),
           rows, cols},
          rows, cols);
    }
    return true;
  }
  if (lSparse || rSparse) return false;   // mixed storage: rejected in sem

  // ── dense contraction. One rule, four shapes (DG-5-Y as amended) ────────
  // The contracted extent is the left operand's last axis; what each operand
  // does not contribute survives, left operand's leading axes first.
  const ValueId inner = buchar_linalg_extent(C, lv, lRank == 2 ? 1 : 0);
  // 7-B: the contracted extent is the left operand's, and every shape below
  // reads the right operand along it — as a length when the right is rank 1,
  // as its row count when the right is rank 2.
  buchar_linalg_require_extent(C, "*", "contracted extent of the right operand",
                               inner, buchar_linalg_extent(C, rv, 0));

  if (lRank == 1 && rRank == 1) {
    // Inner product: matvec with a single output row, so no separate kernel is
    // needed and the scalar is read straight back out of the one-element result.
    const ValueId out = C.B.alloca_ty(elemTy);
    if (complex) {
      dynarray_rt_call(
          C, "buchar_linalg_dot_c128", voidTy,
          {ptrTy, ptrTy, i64Ty, i64Ty, ptrTy, i64Ty, i64Ty, i64Ty},
          {out, buchar_linalg_data(C, lv), C.B.const_i64(1),
           buchar_linalg_domain_tag(C, lTy), buchar_linalg_data(C, rv),
           C.B.const_i64(1), buchar_linalg_domain_tag(C, rTy), inner});
      C.val[&node] = C.B.load_ty(elemTy, out);
      return true;
    }
    dynarray_rt_call(C, std::string("buchar_linalg_matvec") + sfx, voidTy,
                     {ptrTy, ptrTy, ptrTy, i64Ty, i64Ty},
                     {out, buchar_linalg_data(C, lv), buchar_linalg_data(C, rv),
                      C.B.const_i64(1), inner});
    C.val[&node] = C.B.load_ty(elemTy, out);
    return true;
  }

  if (lRank == 2 && rRank == 1) {
    const ValueId rows = buchar_linalg_extent(C, lv, 0);
    const ValueId out  = buchar_linalg_alloc_result(C, resTy, {rows});
    if (complex) {
      dynarray_rt_call(
          C, "buchar_linalg_matvec_c128", voidTy,
          {ptrTy, ptrTy, i64Ty, ptrTy, i64Ty, i64Ty, i64Ty},
          {buchar_linalg_data(C, out), buchar_linalg_data(C, lv),
           buchar_linalg_domain_tag(C, lTy), buchar_linalg_data(C, rv),
           buchar_linalg_domain_tag(C, rTy), rows, inner});
      C.val[&node] = out;
      return true;
    }
    dynarray_rt_call(C, std::string("buchar_linalg_matvec") + sfx, voidTy,
                     {ptrTy, ptrTy, ptrTy, i64Ty, i64Ty},
                     {buchar_linalg_data(C, out), buchar_linalg_data(C, lv),
                      buchar_linalg_data(C, rv), rows, inner});
    C.val[&node] = out;
    return true;
  }

  if (lRank == 1 && rRank == 2) {
    // v * A contracts v against A's rows, which is matmul with a 1-by-k left
    // operand: the same kernel, with the result read as a rank-1 collection.
    const ValueId cols = buchar_linalg_extent(C, rv, 1);
    const ValueId out  = buchar_linalg_alloc_result(C, resTy, {cols});
    if (complex) {
      dynarray_rt_call(
          C, "buchar_linalg_matmul_c128", voidTy,
          {ptrTy, ptrTy, i64Ty, ptrTy, i64Ty, i64Ty, i64Ty, i64Ty},
          {buchar_linalg_data(C, out), buchar_linalg_data(C, lv),
           buchar_linalg_domain_tag(C, lTy), buchar_linalg_data(C, rv),
           buchar_linalg_domain_tag(C, rTy), C.B.const_i64(1), inner, cols});
      C.val[&node] = out;
      return true;
    }
    dynarray_rt_call(C, std::string("buchar_linalg_matmul") + sfx, voidTy,
                     {ptrTy, ptrTy, ptrTy, i64Ty, i64Ty, i64Ty},
                     {buchar_linalg_data(C, out), buchar_linalg_data(C, lv),
                      buchar_linalg_data(C, rv), C.B.const_i64(1), inner, cols});
    C.val[&node] = out;
    return true;
  }

  // A * B
  const ValueId rows = buchar_linalg_extent(C, lv, 0);
  const ValueId cols = buchar_linalg_extent(C, rv, 1);
  const ValueId out  = buchar_linalg_alloc_result(C, resTy, {rows, cols});
  if (complex) {
    dynarray_rt_call(
        C, "buchar_linalg_matmul_c128", voidTy,
        {ptrTy, ptrTy, i64Ty, ptrTy, i64Ty, i64Ty, i64Ty, i64Ty},
        {buchar_linalg_data(C, out), buchar_linalg_data(C, lv),
         buchar_linalg_domain_tag(C, lTy), buchar_linalg_data(C, rv),
         buchar_linalg_domain_tag(C, rTy), rows, inner, cols});
    C.val[&node] = out;
    return true;
  }
  dynarray_rt_call(C, std::string("buchar_linalg_matmul") + sfx, voidTy,
                   {ptrTy, ptrTy, ptrTy, i64Ty, i64Ty, i64Ty},
                   {buchar_linalg_data(C, out), buchar_linalg_data(C, lv),
                    buchar_linalg_data(C, rv), rows, inner, cols});
  C.val[&node] = out;
  return true;
}

// BUCHAR/5-8b (DG-5-Z): emission for the linear-algebra builtins. Tier C rather
// than a `builtinFns` table entry because one name is not enough — the kernel is
// selected by element type (_f64 / _i64), and the arguments are payload buffers
// that must be extracted first. Returns false when the call is not one of these.
// ─────────────────────────────────────────────────────────────────────────────
// buchar_lower_make_complex  (BUCHAR/1-3B)
//
// `complex(re, im)` builds the inline { real, imaginary } binary64 pair.
//
// BIR has no `insertvalue`: aggregates are built through memory. The temporary
// is an ordinary alloca, both components are stored through typed field GEPs,
// and the whole struct is loaded back as one SSA value. The address is also
// published in C.addr, because a complex is an inline aggregate and the sites
// that copy one (a declaration into a global, later an aggregate member) want
// an address rather than a re-materialised value.
//
// Integer arguments widen here rather than in sem: the declared contract is
// that each argument widens to float, and `sitofp` is that widening. The
// domain is asked of the 1-3A lattice so the narrow integer spellings widen
// too — a plain `kind == Integer` test would silently pass an int8 through as
// a raw i64 bit pattern reinterpreted as a double.
// ─────────────────────────────────────────────────────────────────────────────
static bool buchar_lower_make_complex(Context& C,
                                      const ::bucle::ast::BaseASTNode& node,
                                      const std::string& argumentsField) {
  if (!C.S) return false;
  auto cit = C.S->resolvedCall.find(&node);
  if (cit == C.S->resolvedCall.end()) return false;
  if (cit->second.builtin != ::bucle::sem::BuiltinKind::MakeComplex) return false;

  std::vector<const ::bucle::ast::BaseASTNode*> args;
  for (const auto* cur = child_field(node, argumentsField); cur; ) {
    const ::bucle::ast::BaseASTNode* v = nullptr;
    if (cur->getField("VALUE", v) && v) args.push_back(v);
    const ::bucle::ast::BaseASTNode* nx = nullptr;
    cur->getField("NEXT", nx);
    cur = nx;
  }
  // Arity is a semantic error reported by hook_buchar_validate_complex_builtin,
  // which has the source location. Declining here leaves the already-reported
  // program to fail compilation rather than emitting a malformed value.
  if (args.size() != 2) return false;

  ValueId comp[2] = {kNoValue, kNoValue};
  for (std::size_t i = 0; i < 2; ++i) {
    ValueId v = buchar_linalg_operand(C, args[i]);
    if (v == kNoValue) return false;
    auto tit = C.S->resolvedType.find(args[i]);
    const ::bucle::sem::Type* aTy =
        (tit != C.S->resolvedType.end()) ? tit->second : nullptr;
    if (::bucle::sem::domainOf(aTy) == ::bucle::sem::NumericDomain::Integer)
      v = ::bucle::lower::ops::impl_int_to_f64(C, aTy, v);
    comp[i] = v;
  }

  // The layout comes from sem_to_bir rather than being restated here, so this
  // site cannot drift from the mapping the storage and copy paths use. A node
  // sem did not type as complex is declined instead of fabricated.
  auto nit = C.S->resolvedType.find(&node);
  const ::bucle::sem::Type* resTy =
      (nit != C.S->resolvedType.end()) ? nit->second : nullptr;
  if (!resTy || resTy->kind != ::bucle::sem::TypeKind::Complex) return false;
  ::bucle::bir::Type* f64Ty  = C.B.typeF64();
  ::bucle::bir::Type* cplxTy = sem_to_bir(C, resTy);

  ValueId tmp = C.B.alloca_ty(cplxTy);
  C.B.store_ty(f64Ty, C.B.gep_struct(cplxTy, tmp, 0), comp[0]);
  C.B.store_ty(f64Ty, C.B.gep_struct(cplxTy, tmp, 1), comp[1]);
  C.addr[&node] = tmp;
  C.val[&node]  = C.B.load_ty(cplxTy, tmp);
  return true;
}

// BUCLE/RUNTIME-7 (7-G): `swap(ref a, ref b)` — two loads and two crossed
// stores, and nothing else.
//
// Every kind semantics admits here is one ARC handle in one frame slot, so the
// exchange is the pointers' and never the elements'. No reference count moves
// either: each object keeps the single reference it had, in the other variable,
// so scope exit still releases each object exactly once. That is what makes the
// operation O(1) in the collection's size rather than merely cheaper than a
// copy — MINRES rotates five whole vectors per iteration where the algorithm
// only ever wanted to rename them.
//
// A `ref` argument lowers to the address of the caller's handle storage, which
// is precisely what has to be written, so nothing here needs the payload and no
// runtime symbol is involved. A `ref` parameter forwards the caller's slot, so
// swapping through one writes the caller's variables rather than local copies.
static bool buchar_lower_swap_call(Context& C,
                                   const ::bucle::ast::BaseASTNode& node,
                                   const std::string& argumentsField) {
  if (!C.S) return false;
  auto cit = C.S->resolvedCall.find(&node);
  if (cit == C.S->resolvedCall.end()) return false;
  if (cit->second.builtin != ::bucle::sem::BuiltinKind::Swap) return false;

  std::vector<const ::bucle::ast::BaseASTNode*> args;
  for (const auto* cur = child_field(node, argumentsField); cur; ) {
    const ::bucle::ast::BaseASTNode* v = nullptr;
    if (cur->getField("VALUE", v) && v) args.push_back(v);
    const ::bucle::ast::BaseASTNode* nx = nullptr;
    cur->getField("NEXT", nx);
    cur = nx;
  }
  if (args.size() != 2) return false;

  const ValueId aAddr = buchar_linalg_operand(C, args[0]);
  const ValueId bAddr = buchar_linalg_operand(C, args[1]);
  if (aAddr == kNoValue || bAddr == kNoValue) return false;

  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  const ValueId aVal = C.B.load_ty(ptrTy, aAddr);
  const ValueId bVal = C.B.load_ty(ptrTy, bAddr);
  C.B.store_ty(ptrTy, aAddr, bVal);
  C.B.store_ty(ptrTy, bAddr, aVal);
  return true;
}

static bool buchar_lower_direct_call(Context& C,
                                     const ::bucle::ast::BaseASTNode& node,
                                     const std::string& argumentsField) {
  if (!C.S) return false;
  auto callIt = C.S->resolvedCall.find(&node);
  if (callIt == C.S->resolvedCall.end()) return false;

  using BK = ::bucle::sem::BuiltinKind;
  const BK bk = callIt->second.builtin;
  if (bk != BK::DirectAnalyzeInto && bk != BK::DirectFactorInto
      && bk != BK::DirectSolveInto && bk != BK::DirectRelease)
    return false;

  const auto args = collect_sequence_items(child_field(node, argumentsField));
  // BUCHAR/7-2C (DG-7-2-C-C): analyze alone carries the provider policy, so it
  // is the one arity that differs.
  const std::size_t want = bk == BK::DirectRelease ? 1u
      : bk == BK::DirectAnalyzeInto ? 4u : 3u;
  if (args.size() != want) return true;  // semantics owns the diagnostic

  auto typeOf = [&](const ::bucle::ast::BaseASTNode* arg)
      -> const ::bucle::sem::Type* {
    auto it = C.S->resolvedType.find(arg);
    return it == C.S->resolvedType.end() ? nullptr : it->second;
  };
  auto slot = [&](::bucle::bir::Type* ty) {
    return C.currentFn
        ? C.B.alloca_ty_hoisted(ty, &C.currentFn->blocks.front(),
                                C.allocaInsertIdx)
        : C.B.alloca_ty(ty);
  };
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  auto* i64Ty = C.B.typeI64();
  auto* voidTy = C.B.typeVoid();

  if (bk == BK::DirectRelease) {
    const ValueId destination = buchar_linalg_operand(C, args[0]);
    if (destination == kNoValue) return true;
    C.B.arc_release(C.B.load_ty(ptrTy, destination));
    C.B.store_ty(ptrTy, destination, C.B.ptr_null(ptrTy));
    return true;
  }

  std::vector<ValueId> values;
  values.reserve(args.size());
  for (const auto* arg : args) values.push_back(buchar_linalg_operand(C, arg));
  for (const ValueId value : values)
    if (value == kNoValue) return true;

  auto resultType = [&]() -> const ::bucle::sem::Type* {
    auto it = C.S->resolvedType.find(&node);
    return it == C.S->resolvedType.end() ? nullptr : it->second;
  };
  auto adoptOnSuccess = [&](ValueId status, ValueId output,
                            ValueId destination, const char* label) {
    auto* statusTy = buchar_linalg_status_ty(C);
    const ValueId category = C.B.load_ty(
        C.B.typeI32(), C.B.gep_struct(statusTy, status, 0));
    const ValueId success = C.B.icmp_i64(
        ICmpPred::EQ, C.B.widen_int(category, false), C.B.const_i64(0));
    auto* predecessor = C.B.BB;
    auto& adoptBB = C.B.createBlock(
        *C.currentFn, C.freshLabel(std::string(label) + ".adopt"));
    auto& doneBB = C.B.createBlock(
        *C.currentFn, C.freshLabel(std::string(label) + ".done"));
    C.B.positionAtEnd(predecessor);
    C.B.cond_br(success, adoptBB.name, doneBB.name);
    C.B.positionAtEnd(&adoptBB);
    C.B.arc_release(C.B.load_ty(ptrTy, destination));
    C.B.store_ty(ptrTy, destination, C.B.load_ty(ptrTy, output));
    C.B.br(doneBB.name);
    C.B.positionAtEnd(&doneBB);
  };

  const ValueId status = slot(buchar_linalg_status_ty(C));
  if (bk == BK::DirectAnalyzeInto) {
    const ValueId output = slot(ptrTy);
    C.B.store_ty(ptrTy, output, C.B.ptr_null(ptrTy));
    // values[1] is the factor class and values[2] the provider policy; both are
    // predeclared enumerators, which the shared identifier path already folds to
    // their ordinal, so neither needs a case here.
    dynarray_rt_call(
        C, "buchar_direct_analyze", voidTy,
        {ptrTy, ptrTy, ptrTy, ptrTy, i64Ty, i64Ty, i64Ty, i64Ty, i64Ty, i64Ty},
        {status, output,
         buchar_linalg_csr_field(C, values[0], 0, ptrTy),
         buchar_linalg_csr_field(C, values[0], 1, ptrTy),
         buchar_linalg_csr_field(C, values[0], 3, i64Ty),
         buchar_linalg_csr_field(C, values[0], 4, i64Ty),
         buchar_linalg_csr_field(C, values[0], 5, i64Ty), values[1],
         values[2], C.B.const_i64(64)});
    adoptOnSuccess(status, output, values[3], "direct.analyze");
    C.val[&node] = buchar_linalg_recover_status(
        C, "direct_analyze_into", status, resultType());
    return true;
  }

  if (bk == BK::DirectFactorInto) {
    const ValueId output = slot(ptrTy);
    C.B.store_ty(ptrTy, output, C.B.ptr_null(ptrTy));
    dynarray_rt_call(
        C, "buchar_direct_factor", voidTy,
        {ptrTy, ptrTy, ptrTy, ptrTy, ptrTy, ptrTy, i64Ty, i64Ty, i64Ty},
        {status, output, values[0],
         buchar_linalg_csr_field(C, values[1], 0, ptrTy),
         buchar_linalg_csr_field(C, values[1], 1, ptrTy),
         buchar_linalg_csr_field(C, values[1], 2, ptrTy),
         buchar_linalg_csr_field(C, values[1], 3, i64Ty),
         buchar_linalg_csr_field(C, values[1], 4, i64Ty),
         buchar_linalg_csr_field(C, values[1], 5, i64Ty)});
    adoptOnSuccess(status, output, values[2], "direct.factor");
    C.val[&node] = buchar_linalg_recover_status(
        C, "direct_factor_into", status, resultType());
    return true;
  }

  const auto* rhsTy = typeOf(args[1]);
  const bool vector = rhsTy && rhsTy->dynArrayRank == 1;

  ValueId rhsData = kNoValue;
  ValueId rhsRowStride = kNoValue;
  ValueId rhsColStride = kNoValue;
  ValueId rhsRows = kNoValue;
  ValueId rhsCount = kNoValue;
  ValueId solutionData = kNoValue;
  ValueId solutionRowStride = kNoValue;
  ValueId solutionColStride = kNoValue;
  ValueId solutionRows = kNoValue;
  if (vector) {
    const LinalgVec rhs = buchar_linalg_vec(C, args[1], rhsTy, false);
    const LinalgVec solution =
        buchar_linalg_vec(C, args[2], typeOf(args[2]), true);
    rhsData = buchar_linalg_vec_data(C, rhs);
    rhsRowStride = buchar_linalg_vec_stride(C, rhs);
    rhsColStride = C.B.const_i64(0);
    rhsRows = buchar_linalg_vec_len(C, rhs);
    rhsCount = C.B.const_i64(1);
    solutionData = buchar_linalg_vec_data(C, solution);
    solutionRowStride = buchar_linalg_vec_stride(C, solution);
    solutionColStride = C.B.const_i64(0);
    solutionRows = buchar_linalg_vec_len(C, solution);
  } else {
    const ValueId rhs = values[1];
    const ValueId solution = C.B.load_ty(ptrTy, values[2]);
    rhsData = buchar_linalg_data(C, rhs);
    rhsRows = buchar_linalg_extent(C, rhs, 0);
    rhsCount = buchar_linalg_extent(C, rhs, 1);
    rhsRowStride = rhsCount;
    rhsColStride = C.B.const_i64(1);
    solutionData = buchar_linalg_data(C, solution);
    solutionRows = buchar_linalg_extent(C, solution, 0);
    solutionRowStride = buchar_linalg_extent(C, solution, 1);
    solutionColStride = C.B.const_i64(1);
  }
  dynarray_rt_call(
      C, "buchar_direct_solve", voidTy,
      {ptrTy, ptrTy, ptrTy, i64Ty, i64Ty, i64Ty, i64Ty,
       ptrTy, i64Ty, i64Ty, i64Ty},
      {status, values[0], rhsData, rhsRowStride, rhsColStride, rhsRows,
       rhsCount, solutionData, solutionRowStride, solutionColStride,
       solutionRows});
  C.val[&node] = buchar_linalg_recover_status(
      C, "direct_solve_into", status, resultType());
  return true;
}

static bool buchar_lower_linalg_call(Context& C,
                                     const ::bucle::ast::BaseASTNode& node,
                                     const std::string& calleeField,
                                     const std::string& argumentsField) {
  if (!C.S) return false;
  (void)calleeField;   // resolvedCall is keyed on the call node, not the callee
  auto cit = C.S->resolvedCall.find(&node);
  if (cit == C.S->resolvedCall.end()) return false;

  using BK = ::bucle::sem::BuiltinKind;
  const BK bk = cit->second.builtin;
  const bool triangular =
      bk == BK::SptrsvLowerInto || bk == BK::SptrsvUnitLowerInto
      || bk == BK::SptrsvDiagonalInto || bk == BK::SptrsvUpperInto
      || bk == BK::SptrsvLowerTransposeInto
      || bk == BK::SptrsvUnitLowerTransposeInto
      || bk == BK::SptrsvDiagonalTransposeInto
      || bk == BK::SptrsvUpperTransposeInto;
  const bool factorBuild = bk == BK::Ilu0Into || bk == BK::Ic0Into;
  const bool factorApply = bk == BK::Ilu0ApplyInto || bk == BK::Ic0ApplyInto;
  const bool sparseStatus = triangular || factorBuild || factorApply;
  const bool permutation =
      bk == BK::PermuteRows || bk == BK::PermuteColumns;
  const bool axisScale = bk == BK::ScaleRows || bk == BK::ScaleColumns;
  const bool inversePermutation = bk == BK::InversePermutation;
  const bool sparseTransform = permutation || axisScale || inversePermutation;
  if (bk != BK::Dot && bk != BK::Outer && bk != BK::Norm
      && bk != BK::Transpose && bk != BK::Adjoint
      && bk != BK::Axpy && bk != BK::Hadamard
      && bk != BK::ScaleInto && bk != BK::DivideInto && bk != BK::HadamardInto
      && bk != BK::SpmvInto && bk != BK::SpmvTransposeInto
      && bk != BK::FillInto
      && bk != BK::CopyInto && bk != BK::AxpbyInto && bk != BK::Sum
      && bk != BK::Minimum && bk != BK::Maximum
      && !sparseStatus
      && !sparseTransform
      && !::bucle::sem::isMapIntoBuiltin(bk)) return false;

  // BUCLE/RUNTIME-7 (7-K): non-null exactly for the fifteen map members, which
  // reach every switch below through this one value rather than through fifteen
  // labels each.
  const char* mapStem = buchar_map_kernel_stem(bk);

  // Argument value nodes, in source order.
  std::vector<const ::bucle::ast::BaseASTNode*> args;
  for (const auto* cur = child_field(node, argumentsField); cur; ) {
    const ::bucle::ast::BaseASTNode* v = nullptr;
    if (cur->getField("VALUE", v) && v) args.push_back(v);
    const ::bucle::ast::BaseASTNode* nx = nullptr;
    cur->getField("NEXT", nx);
    cur = nx;
  }
  if (args.empty()) return false;

  auto typeOf = [&](const ::bucle::ast::BaseASTNode* n) -> const ::bucle::sem::Type* {
    auto it = C.S->resolvedType.find(n);
    return (it != C.S->resolvedType.end()) ? it->second : nullptr;
  };
  auto nit = C.S->resolvedType.find(&node);
  const ::bucle::sem::Type* resTy =
      (nit != C.S->resolvedType.end()) ? nit->second : nullptr;

  // The scalar factor of axpy sits at position 0; every other builtin's
  // collection arguments start there. BUCLE/RUNTIME-7 (7-D): `fill_into` has no
  // source collection at all, so both its element type and its length come from
  // the destination - the only kernel here that reads neither from an operand.
  const std::size_t firstVec =
      (bk == BK::Axpy || bk == BK::ScaleInto || bk == BK::SpmvInto
       || bk == BK::SpmvTransposeInto || triangular || factorApply) ? 1u
      : (bk == BK::FillInto) ? 1u : 0u;
  // A `ref` argument's sem type is a Reference wrapping the collection, so the
  // element lives one level deeper than buchar_linalg_is_f64 expects.
  const ::bucle::sem::Type* firstVecTy = typeOf(args[firstVec]);
  if (bk == BK::FillInto && firstVecTy
      && firstVecTy->kind == ::bucle::sem::TypeKind::Reference
      && !firstVecTy->params.empty()) {
    firstVecTy = firstVecTy->params[0];
  }
  const ::bucle::sem::Type* kernelTy = firstVecTy;
  auto refTargetTy = [](const ::bucle::sem::Type* ty) {
    return ty && ty->kind == ::bucle::sem::TypeKind::Reference
               && !ty->params.empty() ? ty->params[0] : ty;
  };
  const std::size_t domainRefPos =
      (bk == BK::Axpy || bk == BK::ScaleInto || bk == BK::DivideInto
       || bk == BK::HadamardInto || bk == BK::SpmvInto
       || bk == BK::SpmvTransposeInto) ? 2u
      : (bk == BK::FillInto || bk == BK::CopyInto || mapStem) ? 1u
      : (bk == BK::AxpbyInto) ? 3u : args.size();
  if (domainRefPos < args.size()) kernelTy = refTargetTy(typeOf(args[domainRefPos]));
  else if (resTy && resTy->kind != ::bucle::sem::TypeKind::Void) kernelTy = resTy;
  const auto kernelDomain = buchar_linalg_domain(kernelTy);
  const bool complex = kernelDomain == ::bucle::sem::NumericDomain::Complex;
  const bool f64 = kernelDomain == ::bucle::sem::NumericDomain::Real;
  const char* sfx = complex ? "_c128" : (f64 ? "_f64" : "_i64");

  auto* ptrTy  = C.B.typePtr(C.B.typeI8());
  auto* i64Ty  = C.B.typeI64();
  auto* f64Ty  = C.B.typeF64();
  auto* voidTy = C.B.typeVoid();
  const ::bucle::sem::Type* kernelElem =
      kernelTy && (kernelTy->kind == ::bucle::sem::TypeKind::DynArray
                   || kernelTy->kind == ::bucle::sem::TypeKind::SparseMatrix
                   || kernelTy->kind == ::bucle::sem::TypeKind::View)
          && !kernelTy->params.empty() ? kernelTy->params[0] : kernelTy;
  auto* elemTy = complex ? sem_to_bir_inline(C, kernelElem)
                         : (f64 ? f64Ty : i64Ty);

  std::vector<ValueId> v;
  for (const auto* a : args) v.push_back(buchar_linalg_operand(C, a));
  for (ValueId id : v) if (id == kNoValue) return false;

  if (factorBuild) {
    const char* op = bk == BK::Ilu0Into ? "ilu0_into" : "ic0_into";
    C.val[&node] = buchar_linalg_factor_kernel(
        C, bk == BK::Ilu0Into ? "buchar_linalg_ilu0_f64"
                              : "buchar_linalg_ic0_f64",
        op, v[0], v[1], resTy);
    return true;
  }

  if (inversePermutation) {
    const LinalgVec permutationVec =
        buchar_linalg_vec(C, args[0], typeOf(args[0]), false);
    if (permutationVec.handle == kNoValue) return false;
    const ValueId n = buchar_linalg_vec_len(C, permutationVec);
    const ValueId out = buchar_linalg_alloc_result(C, resTy, {n});
    const ValueId status = C.currentFn
        ? C.B.alloca_ty_hoisted(buchar_linalg_status_ty(C),
                                &C.currentFn->blocks.front(), C.allocaInsertIdx)
        : C.B.alloca_ty(buchar_linalg_status_ty(C));
    dynarray_rt_call(
        C, "buchar_linalg_inverse_permutation_i64", voidTy,
        {ptrTy, ptrTy, i64Ty, ptrTy, i64Ty, i64Ty},
        {status, buchar_linalg_data(C, out), C.B.const_i64(1),
         buchar_linalg_vec_data(C, permutationVec),
         buchar_linalg_vec_stride(C, permutationVec), n});
    buchar_linalg_trap_on_status(C, "inverse_permutation", status);
    C.val[&node] = out;
    return true;
  }

  if (permutation || axisScale) {
    const LinalgVec transformVec =
        buchar_linalg_vec(C, args[1], typeOf(args[1]), false);
    if (transformVec.handle == kNoValue) return false;
    const ValueId rows = buchar_linalg_csr_field(C, v[0], 3, i64Ty);
    const ValueId cols = buchar_linalg_csr_field(C, v[0], 4, i64Ty);
    const bool byRows = bk == BK::PermuteRows || bk == BK::ScaleRows;
    const char* op =
        bk == BK::PermuteRows ? "permute_rows" :
        bk == BK::PermuteColumns ? "permute_columns" :
        bk == BK::ScaleRows ? "scale_rows" : "scale_columns";
    buchar_linalg_require_extent(C, op, "vector", byRows ? rows : cols,
                                 buchar_linalg_vec_len(C, transformVec));
    const char* stem =
        bk == BK::PermuteRows ? "sppermute_rows" :
        bk == BK::PermuteColumns ? "sppermute_columns" :
        bk == BK::ScaleRows ? "spscale_rows" : "spscale_columns";
    C.val[&node] = buchar_linalg_sparse_kernel(
        C, std::string("buchar_linalg_") + stem + sfx, op,
        {ptrTy, ptrTy, ptrTy, ptrTy, i64Ty, i64Ty, i64Ty},
        {buchar_linalg_csr_field(C, v[0], 0, ptrTy),
         buchar_linalg_csr_field(C, v[0], 1, ptrTy),
         buchar_linalg_csr_field(C, v[0], 2, ptrTy),
         buchar_linalg_vec_data(C, transformVec),
         buchar_linalg_vec_stride(C, transformVec), rows, cols},
        rows, cols);
    return true;
  }

  // Sparse transpose is structural: the kernel allocates a new canonical CSR
  // triple and lowering adopts it as an ordinary sparsematrix. Handle it before
  // rank-1 operand resolution, which intentionally knows only vectors/views.
  if ((bk == BK::Transpose || bk == BK::Adjoint) && firstVecTy
      && firstVecTy->kind == ::bucle::sem::TypeKind::SparseMatrix) {
    const ValueId rows = buchar_linalg_csr_field(C, v[0], 3, i64Ty);
    const ValueId cols = buchar_linalg_csr_field(C, v[0], 4, i64Ty);
    if (complex) {
      C.val[&node] = buchar_linalg_sparse_kernel(
          C, "buchar_linalg_sptranspose_c128",
          bk == BK::Adjoint ? "adjoint" : "transpose",
          {ptrTy, ptrTy, ptrTy, i64Ty, i64Ty, i64Ty},
          {buchar_linalg_csr_field(C, v[0], 0, ptrTy),
           buchar_linalg_csr_field(C, v[0], 1, ptrTy),
           buchar_linalg_csr_field(C, v[0], 2, ptrTy), rows, cols,
           C.B.const_i64(bk == BK::Adjoint ? 1 : 0)},
          cols, rows, 16);
    } else {
      C.val[&node] = buchar_linalg_sparse_kernel(
          C, std::string("buchar_linalg_sptranspose") + sfx,
          bk == BK::Adjoint ? "adjoint" : "transpose",
          {ptrTy, ptrTy, ptrTy, i64Ty, i64Ty},
          {buchar_linalg_csr_field(C, v[0], 0, ptrTy),
           buchar_linalg_csr_field(C, v[0], 1, ptrTy),
           buchar_linalg_csr_field(C, v[0], 2, ptrTy), rows, cols},
          cols, rows);
    }
    return true;
  }

  // BUCLE/RUNTIME-7 (7-F): every rank-1 position is resolved through
  // buchar_linalg_vec, which takes a `vector` and a `view` to the same
  // { data, stride, length } triple. The destination of a mutating builtin is
  // the `ref` position, and it is the one place where the two kinds differ in
  // how the address is reached — see buchar_linalg_vec.
  //
  // A scalar factor, and spmv_into's sparse matrix, keep reading `v` directly:
  // neither is a rank-1 buffer and neither carries a stride.
  const std::size_t refPos =
      (bk == BK::Axpy || bk == BK::ScaleInto || bk == BK::DivideInto
       || bk == BK::HadamardInto || bk == BK::SpmvInto
       || bk == BK::SpmvTransposeInto || triangular || factorApply) ? 2u
      : (bk == BK::FillInto || bk == BK::CopyInto || mapStem) ? 1u
      : (bk == BK::AxpbyInto) ? 3u
      : args.size();   // no destination argument at all
  std::vector<LinalgVec> vec(args.size());
  for (std::size_t i = 0; i < args.size(); ++i)
    vec[i] = buchar_linalg_vec(C, args[i], typeOf(args[i]), i == refPos);
  for (std::size_t i = 0; i < args.size(); ++i)
    if (vec[i].handle == kNoValue) return false;

  const ValueId aLen = buchar_linalg_vec_len(C, vec[firstVec]);

  // 7-B: `aLen` is derived from one operand and then applied to every other
  // buffer the kernel touches, so each of those is checked against it before
  // the kernel sees a raw pointer. `spmv_into` is checked against the matrix
  // instead, on both sides: the kernel gathers x through column indices it is
  // never told the bound of, and writes one element per row.
  const char* opName =
      bk == BK::Dot ? "dot" : bk == BK::Hadamard ? "hadamard" :
      bk == BK::Axpy ? "axpy" : bk == BK::ScaleInto ? "scale_into" :
      bk == BK::DivideInto ? "divide_into" :
      bk == BK::HadamardInto ? "hadamard_into" :
      bk == BK::SpmvInto ? "spmv_into" :
      bk == BK::SpmvTransposeInto ? "spmv_transpose_into" :
      bk == BK::CopyInto ? "copy_into" :
      bk == BK::AxpbyInto ? "axpby_into" :
      bk == BK::Minimum ? "minimum" :
      bk == BK::Maximum ? "maximum" : nullptr;
  if (triangular || factorApply) {
    opName =
        bk == BK::SptrsvLowerInto ? "sptrsv_lower_into" :
        bk == BK::SptrsvUnitLowerInto ? "sptrsv_unit_lower_into" :
        bk == BK::SptrsvDiagonalInto ? "sptrsv_diagonal_into" :
        bk == BK::SptrsvUpperInto ? "sptrsv_upper_into" :
        bk == BK::SptrsvLowerTransposeInto
            ? "sptrsv_lower_transpose_into" :
        bk == BK::SptrsvUnitLowerTransposeInto
            ? "sptrsv_unit_lower_transpose_into" :
        bk == BK::SptrsvDiagonalTransposeInto
            ? "sptrsv_diagonal_transpose_into" :
        bk == BK::SptrsvUpperTransposeInto
            ? "sptrsv_upper_transpose_into" :
        bk == BK::Ilu0ApplyInto ? "ilu0_apply_into" : "ic0_apply_into";
  }
  // 7-K: the map family's extent diagnostic names the builtin the programmer
  // wrote, so the stem grows the suffix back here rather than being stored twice.
  std::string mapOpName;
  if (mapStem) {
    mapOpName = std::string(mapStem) + "_into";
    opName = mapOpName.c_str();
  }
  // 7-K: the map family's one conformance rule, and 7-B's rule unchanged - the
  // length comes from the source and the kernel writes that many elements into
  // the destination, exactly as copy_into does. The switch below leaves the
  // family to its `default`, which is correct: there is nothing else to check.
  if (mapStem)
    buchar_linalg_require_extent(C, opName, "destination", aLen,
                                 buchar_linalg_vec_len(C, vec[1]));

  switch (bk) {
    case BK::Dot:
    case BK::Hadamard:
      buchar_linalg_require_extent(C, opName, "second operand", aLen,
                                   buchar_linalg_vec_len(C, vec[1]));
      break;
    case BK::Axpy:
    case BK::ScaleInto:
    case BK::DivideInto:
      buchar_linalg_require_extent(C, opName, "destination", aLen,
                                   buchar_linalg_vec_len(C, vec[2]));
      break;
    case BK::CopyInto:
      // 7-B's rule applies unchanged: the length comes from the source and the
      // kernel writes that many elements into the destination.
      buchar_linalg_require_extent(C, opName, "destination", aLen,
                                   buchar_linalg_vec_len(C, vec[1]));
      break;
    case BK::FillInto:
      break;   // the length IS the destination's; there is nothing to compare

    case BK::HadamardInto:
      buchar_linalg_require_extent(C, opName, "second operand", aLen,
                                   buchar_linalg_vec_len(C, vec[1]));
      buchar_linalg_require_extent(C, opName, "destination", aLen,
                                   buchar_linalg_vec_len(C, vec[2]));
      break;
    case BK::AxpbyInto:
      // 7-B unchanged: the length comes from the first operand and reaches
      // three buffers, so the other two are checked against it. The scalar sits
      // between them, which is why the operand indices are 2 and 3.
      buchar_linalg_require_extent(C, opName, "second operand", aLen,
                                   buchar_linalg_vec_len(C, vec[2]));
      buchar_linalg_require_extent(C, opName, "destination", aLen,
                                   buchar_linalg_vec_len(C, vec[3]));
      break;
    case BK::Minimum:
    case BK::Maximum:
      // Not an extent conformance: nothing here is derived from another
      // operand. A reduction with no identity simply has no answer for an
      // empty operand, and lowering is where that is knowable.
      buchar_linalg_require_nonempty(C, opName, aLen);
      break;
    case BK::SpmvInto:
      buchar_linalg_require_extent(C, opName, "operand",
                                   buchar_linalg_csr_field(C, v[0], 4, i64Ty),
                                   aLen);
      buchar_linalg_require_extent(C, opName, "destination",
                                   buchar_linalg_csr_field(C, v[0], 3, i64Ty),
                                   buchar_linalg_vec_len(C, vec[2]));
      break;
    case BK::SpmvTransposeInto:
      buchar_linalg_require_extent(C, opName, "operand",
                                   buchar_linalg_csr_field(C, v[0], 3, i64Ty),
                                   aLen);
      buchar_linalg_require_extent(C, opName, "destination",
                                   buchar_linalg_csr_field(C, v[0], 4, i64Ty),
                                   buchar_linalg_vec_len(C, vec[2]));
      break;
    case BK::SptrsvLowerInto:
    case BK::SptrsvUnitLowerInto:
    case BK::SptrsvDiagonalInto:
    case BK::SptrsvUpperInto:
    case BK::SptrsvLowerTransposeInto:
    case BK::SptrsvUnitLowerTransposeInto:
    case BK::SptrsvDiagonalTransposeInto:
    case BK::SptrsvUpperTransposeInto:
    case BK::Ilu0ApplyInto:
    case BK::Ic0ApplyInto:
      buchar_linalg_require_extent(C, opName, "operand",
                                   buchar_linalg_csr_field(C, v[0], 3, i64Ty),
                                   aLen);
      buchar_linalg_require_extent(C, opName, "destination",
                                   buchar_linalg_csr_field(C, v[0], 3, i64Ty),
                                   buchar_linalg_vec_len(C, vec[2]));
      break;
    default: break;   // norm, outer and transpose derive nothing from another
  }

  // 7-F: a freshly allocated result is a contiguous dynarray payload, so the
  // destination stride of the two allocating builtins is the literal 1.
  const ValueId one = C.B.const_i64(1);

  // 7-K: `<fn>_into(v, ref d)` is copy_into's call shape with the function in
  // the kernel's name. Emitted here rather than as fifteen `case` labels below,
  // because every member emits the same instruction and differs only in `sfx`
  // and the stem - and `abs` is the only member that ever reaches `_i64`, the
  // semantic arm having declined an int operand for the other fourteen.
  if (mapStem) {
    dynarray_rt_call(C, std::string("buchar_linalg_") + mapStem + sfx, voidTy,
                     {ptrTy, i64Ty, ptrTy, i64Ty, i64Ty},
                     {buchar_linalg_vec_data(C, vec[1]),
                      buchar_linalg_vec_stride(C, vec[1]),
                      buchar_linalg_vec_data(C, vec[0]),
                      buchar_linalg_vec_stride(C, vec[0]), aLen});
    return true;
  }

  switch (bk) {
    case BK::Dot: {
      if (complex) {
        const ValueId out = C.B.alloca_ty(elemTy);
        dynarray_rt_call(
            C, "buchar_linalg_dot_c128", voidTy,
            {ptrTy, ptrTy, i64Ty, i64Ty, ptrTy, i64Ty, i64Ty, i64Ty},
            {out, buchar_linalg_vec_data(C, vec[0]),
             buchar_linalg_vec_stride(C, vec[0]),
             buchar_linalg_domain_tag(C, typeOf(args[0])),
             buchar_linalg_vec_data(C, vec[1]),
             buchar_linalg_vec_stride(C, vec[1]),
             buchar_linalg_domain_tag(C, typeOf(args[1])), aLen});
        C.val[&node] = C.B.load_ty(elemTy, out);
        return true;
      }
      C.val[&node] = dynarray_rt_call(
          C, std::string("buchar_linalg_dot") + sfx, elemTy,
          {ptrTy, i64Ty, ptrTy, i64Ty, i64Ty},
          {buchar_linalg_vec_data(C, vec[0]), buchar_linalg_vec_stride(C, vec[0]),
           buchar_linalg_vec_data(C, vec[1]), buchar_linalg_vec_stride(C, vec[1]),
           aLen});
      return true;
    }
    case BK::Norm: {
      // Always f64 out, whatever the element width: a 2-norm is a square root.
      const auto normDomain = buchar_linalg_domain(typeOf(args[0]));
      if (normDomain == ::bucle::sem::NumericDomain::Complex) {
        C.val[&node] = dynarray_rt_call(
            C, "buchar_linalg_norm_c128", f64Ty,
            {ptrTy, i64Ty, i64Ty},
            {buchar_linalg_vec_data(C, vec[0]),
             buchar_linalg_vec_stride(C, vec[0]), aLen});
        return true;
      }
      // BUCHAR/1-76: the kernel follows the OPERAND's elements. The shared
      // suffix reads the result, which is `float` for every norm that is not a
      // quantity's, so an `int` vector reached the f64 kernel and its integer
      // bits were summed as doubles.
      const char* normSfx =
          normDomain == ::bucle::sem::NumericDomain::Real ? "_f64"
          : buchar_linalg_is_u64(C, typeOf(args[0]))      ? "_u64"
                                                          : "_i64";
      C.val[&node] = dynarray_rt_call(
          C, std::string("buchar_linalg_norm") + normSfx, f64Ty,
          {ptrTy, i64Ty, i64Ty},
          {buchar_linalg_vec_data(C, vec[0]),
           buchar_linalg_vec_stride(C, vec[0]), aLen});
      return true;
    }
    case BK::Hadamard: {
      const ValueId out = buchar_linalg_alloc_result(C, resTy, {aLen});
      if (complex) {
        dynarray_rt_call(
            C, "buchar_linalg_hadamard_c128", voidTy,
            {ptrTy, i64Ty, ptrTy, i64Ty, i64Ty,
             ptrTy, i64Ty, i64Ty, i64Ty},
            {buchar_linalg_data(C, out), one,
             buchar_linalg_vec_data(C, vec[0]),
             buchar_linalg_vec_stride(C, vec[0]),
             buchar_linalg_domain_tag(C, typeOf(args[0])),
             buchar_linalg_vec_data(C, vec[1]),
             buchar_linalg_vec_stride(C, vec[1]),
             buchar_linalg_domain_tag(C, typeOf(args[1])), aLen});
        C.val[&node] = out;
        return true;
      }
      dynarray_rt_call(C, std::string("buchar_linalg_hadamard") + sfx, voidTy,
                       {ptrTy, i64Ty, ptrTy, i64Ty, ptrTy, i64Ty, i64Ty},
                       {buchar_linalg_data(C, out), one,
                        buchar_linalg_vec_data(C, vec[0]),
                        buchar_linalg_vec_stride(C, vec[0]),
                        buchar_linalg_vec_data(C, vec[1]),
                        buchar_linalg_vec_stride(C, vec[1]), aLen});
      C.val[&node] = out;
      return true;
    }
    case BK::Outer: {
      const ValueId bLen = buchar_linalg_vec_len(C, vec[1]);
      const ValueId out  = buchar_linalg_alloc_result(C, resTy, {aLen, bLen});
      if (complex) {
        dynarray_rt_call(
            C, "buchar_linalg_outer_c128", voidTy,
            {ptrTy, ptrTy, i64Ty, i64Ty, ptrTy, i64Ty, i64Ty, i64Ty, i64Ty},
            {buchar_linalg_data(C, out),
             buchar_linalg_vec_data(C, vec[0]),
             buchar_linalg_vec_stride(C, vec[0]),
             buchar_linalg_domain_tag(C, typeOf(args[0])),
             buchar_linalg_vec_data(C, vec[1]),
             buchar_linalg_vec_stride(C, vec[1]),
             buchar_linalg_domain_tag(C, typeOf(args[1])), aLen, bLen});
        C.val[&node] = out;
        return true;
      }
      dynarray_rt_call(C, std::string("buchar_linalg_outer") + sfx, voidTy,
                       {ptrTy, ptrTy, i64Ty, ptrTy, i64Ty, i64Ty, i64Ty},
                       {buchar_linalg_data(C, out),
                        buchar_linalg_vec_data(C, vec[0]),
                        buchar_linalg_vec_stride(C, vec[0]),
                        buchar_linalg_vec_data(C, vec[1]),
                        buchar_linalg_vec_stride(C, vec[1]), aLen, bLen});
      C.val[&node] = out;
      return true;
    }
    case BK::Transpose:
    case BK::Adjoint: {
      const ValueId rows = buchar_linalg_extent(C, v[0], 0);
      const ValueId cols = buchar_linalg_extent(C, v[0], 1);
      const ValueId out  = buchar_linalg_alloc_result(C, resTy, {cols, rows});
      if (complex) {
        dynarray_rt_call(
            C, "buchar_linalg_transpose_c128", voidTy,
            {ptrTy, ptrTy, i64Ty, i64Ty, i64Ty},
            {buchar_linalg_data(C, out), buchar_linalg_data(C, v[0]),
             rows, cols, C.B.const_i64(bk == BK::Adjoint ? 1 : 0)});
        C.val[&node] = out;
        return true;
      }
      dynarray_rt_call(C, std::string("buchar_linalg_transpose") + sfx, voidTy,
                       {ptrTy, ptrTy, i64Ty, i64Ty},
                       {buchar_linalg_data(C, out), buchar_linalg_data(C, v[0]),
                        rows, cols});
      C.val[&node] = out;
      return true;
    }
    case BK::Axpy: {
      // In place: no result allocation, and the third argument's buffer is both
      // read and written. This is the only builtin here that mutates, which is
      // the whole reason it exists — a Krylov iteration that allocated a fresh
      // vector per update would spend its time in the allocator.
      if (complex) {
        const ValueId scalar =
            buchar_linalg_scalar_addr(C, typeOf(args[0]), v[0]);
        dynarray_rt_call(
            C, "buchar_linalg_axpy_c128", voidTy,
            {ptrTy, i64Ty, ptrTy, i64Ty, ptrTy, i64Ty, i64Ty, i64Ty},
            {buchar_linalg_vec_data(C, vec[2]),
             buchar_linalg_vec_stride(C, vec[2]), scalar,
             buchar_linalg_domain_tag(C, typeOf(args[0])),
             buchar_linalg_vec_data(C, vec[1]),
             buchar_linalg_vec_stride(C, vec[1]),
             buchar_linalg_domain_tag(C, typeOf(args[1])), aLen});
        return true;
      }
      dynarray_rt_call(C, std::string("buchar_linalg_axpy") + sfx, voidTy,
                       {ptrTy, i64Ty, ptrTy, i64Ty, elemTy, i64Ty},
                       {buchar_linalg_vec_data(C, vec[2]),
                        buchar_linalg_vec_stride(C, vec[2]),
                        buchar_linalg_vec_data(C, vec[1]),
                        buchar_linalg_vec_stride(C, vec[1]), v[0], aLen});
      return true;
    }
    case BK::ScaleInto: {
      if (complex) {
        const ValueId scalar =
            buchar_linalg_scalar_addr(C, typeOf(args[0]), v[0]);
        dynarray_rt_call(
            C, "buchar_linalg_scale_c128", voidTy,
            {ptrTy, i64Ty, ptrTy, i64Ty, i64Ty, ptrTy, i64Ty, i64Ty},
            {buchar_linalg_vec_data(C, vec[2]),
             buchar_linalg_vec_stride(C, vec[2]),
             buchar_linalg_vec_data(C, vec[1]),
             buchar_linalg_vec_stride(C, vec[1]),
             buchar_linalg_domain_tag(C, typeOf(args[1])), scalar,
             buchar_linalg_domain_tag(C, typeOf(args[0])), aLen});
        return true;
      }
      dynarray_rt_call(C, std::string("buchar_linalg_scale") + sfx, voidTy,
                       {ptrTy, i64Ty, ptrTy, i64Ty, elemTy, i64Ty},
                       {buchar_linalg_vec_data(C, vec[2]),
                        buchar_linalg_vec_stride(C, vec[2]),
                        buchar_linalg_vec_data(C, vec[1]),
                        buchar_linalg_vec_stride(C, vec[1]), v[0], aLen});
      return true;
    }
    case BK::DivideInto: {
      // The divisor is argument 1 and the source argument 0, the mirror of
      // scale_into - so the kernel's operand order is the same and only the
      // call site's indices differ.
      //
      // 7-J: the integer kernel's `a[i] / s` was undefined for a zero `s`, which
      // the kernel's own comment recorded as DG-RT-J's to answer. The divisor is
      // a scalar, so the answer is one test at the call site rather than one per
      // element - the same reason DG-RT-H put the extent test here.
      if (kernelDomain == ::bucle::sem::NumericDomain::Integer
          && !::bucle::lower::ops::impl_divisor_is_proven_nonzero(C, args[1]))
        ::bucle::lower::ops::impl_emit_nonzero_divisor_guard(
            C, "divide_into", v[1]);
      if (complex) {
        const ValueId scalar =
            buchar_linalg_scalar_addr(C, typeOf(args[1]), v[1]);
        dynarray_rt_call(
            C, "buchar_linalg_divide_c128", voidTy,
            {ptrTy, i64Ty, ptrTy, i64Ty, i64Ty, ptrTy, i64Ty, i64Ty},
            {buchar_linalg_vec_data(C, vec[2]),
             buchar_linalg_vec_stride(C, vec[2]),
             buchar_linalg_vec_data(C, vec[0]),
             buchar_linalg_vec_stride(C, vec[0]),
             buchar_linalg_domain_tag(C, typeOf(args[0])), scalar,
             buchar_linalg_domain_tag(C, typeOf(args[1])), aLen});
        return true;
      }
      dynarray_rt_call(C, std::string("buchar_linalg_divide") + sfx, voidTy,
                       {ptrTy, i64Ty, ptrTy, i64Ty, elemTy, i64Ty},
                       {buchar_linalg_vec_data(C, vec[2]),
                        buchar_linalg_vec_stride(C, vec[2]),
                        buchar_linalg_vec_data(C, vec[0]),
                        buchar_linalg_vec_stride(C, vec[0]), v[1], aLen});
      return true;
    }
    case BK::FillInto: {
      if (complex) {
        const ValueId scalar =
            buchar_linalg_scalar_addr(C, typeOf(args[0]), v[0]);
        dynarray_rt_call(
            C, "buchar_linalg_fill_c128", voidTy,
            {ptrTy, i64Ty, ptrTy, i64Ty, i64Ty},
            {buchar_linalg_vec_data(C, vec[1]),
             buchar_linalg_vec_stride(C, vec[1]), scalar,
             buchar_linalg_domain_tag(C, typeOf(args[0])), aLen});
        return true;
      }
      dynarray_rt_call(C, std::string("buchar_linalg_fill") + sfx, voidTy,
                       {ptrTy, i64Ty, elemTy, i64Ty},
                       {buchar_linalg_vec_data(C, vec[1]),
                        buchar_linalg_vec_stride(C, vec[1]), v[0], aLen});
      return true;
    }
    case BK::CopyInto: {
      if (complex) {
        dynarray_rt_call(
            C, "buchar_linalg_copy_c128", voidTy,
            {ptrTy, i64Ty, ptrTy, i64Ty, i64Ty, i64Ty},
            {buchar_linalg_vec_data(C, vec[1]),
             buchar_linalg_vec_stride(C, vec[1]),
             buchar_linalg_vec_data(C, vec[0]),
             buchar_linalg_vec_stride(C, vec[0]),
             buchar_linalg_domain_tag(C, typeOf(args[0])), aLen});
        return true;
      }
      dynarray_rt_call(C, std::string("buchar_linalg_copy") + sfx, voidTy,
                       {ptrTy, i64Ty, ptrTy, i64Ty, i64Ty},
                       {buchar_linalg_vec_data(C, vec[1]),
                        buchar_linalg_vec_stride(C, vec[1]),
                        buchar_linalg_vec_data(C, vec[0]),
                        buchar_linalg_vec_stride(C, vec[0]), aLen});
      return true;
    }
    case BK::AxpbyInto: {
      // d = x + s*y, one pass. The destination is the `ref` argument and may
      // alias the second operand - `axpby_into(r, beta, d, ref d)` is the
      // direction update every Krylov solver in the standard library performs -
      // which is why neither buffer in this kernel carries `restrict`.
      if (complex) {
        const ValueId scalar =
            buchar_linalg_scalar_addr(C, typeOf(args[1]), v[1]);
        dynarray_rt_call(
            C, "buchar_linalg_axpby_c128", voidTy,
            {ptrTy, i64Ty, ptrTy, i64Ty, i64Ty, ptrTy, i64Ty,
             ptrTy, i64Ty, i64Ty, i64Ty},
            {buchar_linalg_vec_data(C, vec[3]),
             buchar_linalg_vec_stride(C, vec[3]),
             buchar_linalg_vec_data(C, vec[0]),
             buchar_linalg_vec_stride(C, vec[0]),
             buchar_linalg_domain_tag(C, typeOf(args[0])), scalar,
             buchar_linalg_domain_tag(C, typeOf(args[1])),
             buchar_linalg_vec_data(C, vec[2]),
             buchar_linalg_vec_stride(C, vec[2]),
             buchar_linalg_domain_tag(C, typeOf(args[2])), aLen});
        return true;
      }
      dynarray_rt_call(C, std::string("buchar_linalg_axpby") + sfx, voidTy,
                       {ptrTy, i64Ty, ptrTy, i64Ty, ptrTy, i64Ty, elemTy, i64Ty},
                       {buchar_linalg_vec_data(C, vec[3]),
                        buchar_linalg_vec_stride(C, vec[3]),
                        buchar_linalg_vec_data(C, vec[0]),
                        buchar_linalg_vec_stride(C, vec[0]),
                        buchar_linalg_vec_data(C, vec[2]),
                        buchar_linalg_vec_stride(C, vec[2]), v[1], aLen});
      return true;
    }
    case BK::Sum:
    case BK::Minimum:
    case BK::Maximum: {
      // Whole-vector reductions, the same { data, stride, length } triple `norm`
      // takes. The element type is the answer's type - a sum of `int` is `int` -
      // so unlike `norm` these do not widen.
      const char* kernel = (bk == BK::Sum) ? "buchar_linalg_sum"
                         : (bk == BK::Minimum) ? "buchar_linalg_min"
                                               : "buchar_linalg_max";
      // BUCHAR/1-76: an extremum of `uint64` elements compares by magnitude.
      const char* reduceSfx =
          bk != BK::Sum && buchar_linalg_is_u64(C, typeOf(args[0])) ? "_u64"
                                                                     : sfx;
      C.val[&node] = dynarray_rt_call(
          C, std::string(kernel) + reduceSfx, elemTy, {ptrTy, i64Ty, i64Ty},
          {buchar_linalg_vec_data(C, vec[0]),
           buchar_linalg_vec_stride(C, vec[0]), aLen});
      return true;
    }
    case BK::HadamardInto: {
      if (complex) {
        dynarray_rt_call(
            C, "buchar_linalg_hadamard_c128", voidTy,
            {ptrTy, i64Ty, ptrTy, i64Ty, i64Ty,
             ptrTy, i64Ty, i64Ty, i64Ty},
            {buchar_linalg_vec_data(C, vec[2]),
             buchar_linalg_vec_stride(C, vec[2]),
             buchar_linalg_vec_data(C, vec[0]),
             buchar_linalg_vec_stride(C, vec[0]),
             buchar_linalg_domain_tag(C, typeOf(args[0])),
             buchar_linalg_vec_data(C, vec[1]),
             buchar_linalg_vec_stride(C, vec[1]),
             buchar_linalg_domain_tag(C, typeOf(args[1])), aLen});
        return true;
      }
      dynarray_rt_call(C, std::string("buchar_linalg_hadamard") + sfx, voidTy,
                       {ptrTy, i64Ty, ptrTy, i64Ty, ptrTy, i64Ty, i64Ty},
                       {buchar_linalg_vec_data(C, vec[2]),
                        buchar_linalg_vec_stride(C, vec[2]),
                        buchar_linalg_vec_data(C, vec[0]),
                        buchar_linalg_vec_stride(C, vec[0]),
                        buchar_linalg_vec_data(C, vec[1]),
                        buchar_linalg_vec_stride(C, vec[1]), aLen});
      return true;
    }
    case BK::SpmvInto: {
      const ValueId rows = buchar_linalg_csr_field(C, v[0], 3, i64Ty);
      if (complex) {
        dynarray_rt_call(
            C, "buchar_linalg_spmv_c128", voidTy,
            {ptrTy, i64Ty, ptrTy, ptrTy, ptrTy, i64Ty,
             ptrTy, i64Ty, i64Ty, i64Ty},
            {buchar_linalg_vec_data(C, vec[2]),
             buchar_linalg_vec_stride(C, vec[2]),
             buchar_linalg_csr_field(C, v[0], 0, ptrTy),
             buchar_linalg_csr_field(C, v[0], 1, ptrTy),
             buchar_linalg_csr_field(C, v[0], 2, ptrTy),
             buchar_linalg_domain_tag(C, typeOf(args[0])),
             buchar_linalg_vec_data(C, vec[1]),
             buchar_linalg_vec_stride(C, vec[1]),
             buchar_linalg_domain_tag(C, typeOf(args[1])), rows});
      } else {
        dynarray_rt_call(C, std::string("buchar_linalg_spmv") + sfx, voidTy,
                         {ptrTy, i64Ty, ptrTy, ptrTy, ptrTy, ptrTy, i64Ty, i64Ty},
                         {buchar_linalg_vec_data(C, vec[2]),
                          buchar_linalg_vec_stride(C, vec[2]),
                          buchar_linalg_csr_field(C, v[0], 0, ptrTy),
                          buchar_linalg_csr_field(C, v[0], 1, ptrTy),
                          buchar_linalg_csr_field(C, v[0], 2, ptrTy),
                          buchar_linalg_vec_data(C, vec[1]),
                          buchar_linalg_vec_stride(C, vec[1]), rows});
      }
      return true;
    }
    case BK::SpmvTransposeInto: {
      const ValueId rows = buchar_linalg_csr_field(C, v[0], 3, i64Ty);
      const ValueId cols = buchar_linalg_csr_field(C, v[0], 4, i64Ty);
      dynarray_rt_call(C, "buchar_linalg_require_no_overlap", voidTy,
                       {ptrTy, ptrTy, i64Ty, i64Ty, ptrTy, i64Ty, i64Ty, i64Ty},
                       {C.B.const_cstr("spmv_transpose_into"),
                        buchar_linalg_vec_data(C, vec[1]),
                        buchar_linalg_vec_stride(C, vec[1]), rows,
                        buchar_linalg_vec_data(C, vec[2]),
                        buchar_linalg_vec_stride(C, vec[2]), cols,
                        C.B.size_of_ty(elemTy)});
      if (complex) {
        dynarray_rt_call(
            C, "buchar_linalg_spmvt_c128", voidTy,
            {ptrTy, i64Ty, ptrTy, ptrTy, ptrTy, i64Ty,
             ptrTy, i64Ty, i64Ty, i64Ty, i64Ty},
            {buchar_linalg_vec_data(C, vec[2]),
             buchar_linalg_vec_stride(C, vec[2]),
             buchar_linalg_csr_field(C, v[0], 0, ptrTy),
             buchar_linalg_csr_field(C, v[0], 1, ptrTy),
             buchar_linalg_csr_field(C, v[0], 2, ptrTy),
             buchar_linalg_domain_tag(C, typeOf(args[0])),
             buchar_linalg_vec_data(C, vec[1]),
             buchar_linalg_vec_stride(C, vec[1]),
             buchar_linalg_domain_tag(C, typeOf(args[1])), rows, cols});
      } else {
        dynarray_rt_call(C, std::string("buchar_linalg_spmvt") + sfx, voidTy,
                         {ptrTy, i64Ty, ptrTy, ptrTy, ptrTy, ptrTy, i64Ty,
                          i64Ty, i64Ty},
                         {buchar_linalg_vec_data(C, vec[2]),
                          buchar_linalg_vec_stride(C, vec[2]),
                          buchar_linalg_csr_field(C, v[0], 0, ptrTy),
                          buchar_linalg_csr_field(C, v[0], 1, ptrTy),
                          buchar_linalg_csr_field(C, v[0], 2, ptrTy),
                          buchar_linalg_vec_data(C, vec[1]),
                          buchar_linalg_vec_stride(C, vec[1]), rows, cols});
      }
      return true;
    }
    case BK::SptrsvLowerInto:
    case BK::SptrsvUnitLowerInto:
    case BK::SptrsvDiagonalInto:
    case BK::SptrsvUpperInto:
    case BK::SptrsvLowerTransposeInto:
    case BK::SptrsvUnitLowerTransposeInto:
    case BK::SptrsvDiagonalTransposeInto:
    case BK::SptrsvUpperTransposeInto:
    case BK::Ilu0ApplyInto:
    case BK::Ic0ApplyInto: {
      const char* stem =
          bk == BK::SptrsvLowerInto ? "sptrsv_lower" :
          bk == BK::SptrsvUnitLowerInto ? "sptrsv_unit_lower" :
          bk == BK::SptrsvDiagonalInto ? "sptrsv_diagonal" :
          bk == BK::SptrsvUpperInto ? "sptrsv_upper" :
          bk == BK::SptrsvLowerTransposeInto ? "sptrsv_lower_transpose" :
          bk == BK::SptrsvUnitLowerTransposeInto
              ? "sptrsv_unit_lower_transpose" :
          bk == BK::SptrsvDiagonalTransposeInto
              ? "sptrsv_diagonal_transpose" :
          bk == BK::SptrsvUpperTransposeInto ? "sptrsv_upper_transpose" :
          bk == BK::Ilu0ApplyInto ? "ilu0_apply" : "ic0_apply";
      const ValueId n = buchar_linalg_csr_field(C, v[0], 3, i64Ty);
      dynarray_rt_call(C, "buchar_linalg_require_no_overlap", voidTy,
                       {ptrTy, ptrTy, i64Ty, i64Ty, ptrTy, i64Ty, i64Ty, i64Ty},
                       {C.B.const_cstr(opName),
                        buchar_linalg_vec_data(C, vec[1]),
                        buchar_linalg_vec_stride(C, vec[1]), n,
                        buchar_linalg_vec_data(C, vec[2]),
                        buchar_linalg_vec_stride(C, vec[2]), n,
                        C.B.size_of_ty(f64Ty)});
      const ValueId status = C.currentFn
          ? C.B.alloca_ty_hoisted(buchar_linalg_status_ty(C),
                                  &C.currentFn->blocks.front(),
                                  C.allocaInsertIdx)
          : C.B.alloca_ty(buchar_linalg_status_ty(C));
      dynarray_rt_call(
          C, std::string("buchar_linalg_") + stem + "_f64", voidTy,
          {ptrTy, ptrTy, i64Ty, ptrTy, ptrTy, ptrTy, ptrTy, i64Ty, i64Ty},
          {status, buchar_linalg_vec_data(C, vec[2]),
           buchar_linalg_vec_stride(C, vec[2]),
           buchar_linalg_csr_field(C, v[0], 0, ptrTy),
           buchar_linalg_csr_field(C, v[0], 1, ptrTy),
           buchar_linalg_csr_field(C, v[0], 2, ptrTy),
           buchar_linalg_vec_data(C, vec[1]),
           buchar_linalg_vec_stride(C, vec[1]), n});
      C.val[&node] = buchar_linalg_recover_status(C, opName, status, resTy);
      return true;
    }
    default:
      return false;
  }
}

} // namespace


// ─────────────────────────────────────────────────────────────────────────────
// BUCHAR/1-3C — complex scalar algebra
//
// This is Tier C by necessity rather than by preference, and the reason is the
// one 1-3A recorded in `isGenericArithmeticDomain`. The generic BIR arithmetic
// ops carry no domain: `add_i64` and `add_f64` are the same opcode, and
// `bir_to_llvm.cpp` chooses `fadd` over `add` by asking the LLVM *operand* type
// `isFloatingPointTy()`. A complex value is a `{ f64, f64 }` struct, for which
// that predicate is false, so a complex operand reaching a generic op emits
// integer instructions over an aggregate. Expanding the algebra into component
// operations here is what makes that guard unnecessary rather than merely
// correct.
//
// Components are read and written through a stack temporary and typed field
// GEPs, because BIR has neither `extractvalue` nor `insertvalue`. Construction
// and printing already use that idiom; the layout always comes from
// `sem_to_bir`, never restated, so no site here can drift from the mapping the
// storage and copy paths use.
// ─────────────────────────────────────────────────────────────────────────────
namespace {

struct ComplexParts {
  ValueId re = kNoValue;
  ValueId im = kNoValue;
};

// The complex sem type governing an expression: the node's own type for
// arithmetic, or whichever operand is complex for a comparison, whose node type
// is bool. Returns null when neither is complex, which is how every entry point
// below declines a node that is not its business.
static const ::bucle::sem::Type* buchar_complex_type_of(
    const ::bucle::sem::Type* a, const ::bucle::sem::Type* b) {
  if (a && a->kind == ::bucle::sem::TypeKind::Complex) return a;
  if (b && b->kind == ::bucle::sem::TypeKind::Complex) return b;
  return nullptr;
}

// Split a complex SSA value into its two components.
static ComplexParts buchar_complex_split(Context& C,
                                         const ::bucle::sem::Type* cplxTy,
                                         ValueId v) {
  ComplexParts p;
  if (v == kNoValue || !cplxTy) return p;
  ::bucle::bir::Type* f64Ty = C.B.typeF64();
  ::bucle::bir::Type* birTy = sem_to_bir(C, cplxTy);
  ValueId tmp = C.B.alloca_ty(birTy);
  C.B.store_ty(birTy, tmp, v);
  p.re = C.B.load_ty(f64Ty, C.B.gep_struct(birTy, tmp, 0));
  p.im = C.B.load_ty(f64Ty, C.B.gep_struct(birTy, tmp, 1));
  return p;
}

// Assemble a complex value from two components. The backing temporary is
// returned through `addrOut` when the caller wants it: a complex is an inline
// aggregate, and the sites that copy one into a global or an aggregate member
// want an address rather than a re-materialised value.
static ValueId buchar_complex_pack(Context& C,
                                   const ::bucle::sem::Type* cplxTy,
                                   ValueId re, ValueId im,
                                   ValueId* addrOut = nullptr) {
  if (re == kNoValue || im == kNoValue || !cplxTy) return kNoValue;
  ::bucle::bir::Type* f64Ty = C.B.typeF64();
  ::bucle::bir::Type* birTy = sem_to_bir(C, cplxTy);
  ValueId tmp = C.B.alloca_ty(birTy);
  C.B.store_ty(f64Ty, C.B.gep_struct(birTy, tmp, 0), re);
  C.B.store_ty(f64Ty, C.B.gep_struct(birTy, tmp, 1), im);
  if (addrOut) *addrOut = tmp;
  return C.B.load_ty(birTy, tmp);
}

// The components of an operand of any numeric domain, widened into the complex
// domain: an integer is `sitofp`'d, a real is taken as it stands, and either
// gets a zero imaginary part. This is `impl_widen_to_complex` expressed on
// components rather than on the packed value, because the arithmetic below
// wants the components separately anyway — routing through the packed helper
// would pack a pair only to split it again on the next line.
static ComplexParts buchar_complex_operand(Context& C,
                                           const ::bucle::sem::Type* opTy,
                                           const ::bucle::sem::Type* cplxTy,
                                           ValueId v) {
  ComplexParts p;
  if (v == kNoValue) return p;
  if (opTy && opTy->kind == ::bucle::sem::TypeKind::Complex)
    return buchar_complex_split(C, cplxTy, v);
  if (::bucle::sem::domainOf(opTy) == ::bucle::sem::NumericDomain::Integer)
    v = ::bucle::lower::ops::impl_int_to_f64(C, opTy, v);
  p.re = v;
  p.im = C.B.const_f64(0.0);
  return p;
}

// A complex-valued runtime helper taking the two operands' components and an
// out pointer. The destination is allocated here, handed over, and read back —
// the same memory round-trip every aggregate takes, so the helper makes no
// by-value aggregate ABI promise (1-3B made none).
static ValueId buchar_complex_rt_binary(Context& C,
                                        const std::string& name,
                                        const ::bucle::sem::Type* cplxTy,
                                        const std::vector<ValueId>& scalarArgs,
                                        const std::vector<::bucle::bir::Type*>& scalarTys,
                                        ValueId* addrOut) {
  ::bucle::bir::Type* birTy = sem_to_bir(C, cplxTy);
  ValueId dst = C.B.alloca_ty(birTy);
  std::vector<ValueId> args = scalarArgs;
  args.push_back(dst);
  std::vector<::bucle::bir::Type*> tys = scalarTys;
  tys.push_back(C.B.typePtr(C.B.typeF64()));
  dynarray_rt_call(C, name, C.B.typeVoid(), tys, args);
  if (addrOut) *addrOut = dst;
  return C.B.load_ty(birTy, dst);
}

// Lower `oper` over two operands already reduced to components. Returns
// kNoValue when the operator has no complex meaning, which cannot happen for a
// node semantics accepted — hook_buchar_operand_type_error rejects the others
// with a positioned diagnostic before lowering runs (SG1).
static ValueId buchar_complex_arith(Context& C,
                                    const std::string& oper,
                                    const ::bucle::sem::Type* cplxTy,
                                    const ComplexParts& a,
                                    const ComplexParts& b,
                                    ValueId* addrOut) {
  auto* f64Ty = C.B.typeF64();
  if (oper == "+")
    return buchar_complex_pack(C, cplxTy, C.B.add_f64(a.re, b.re),
                               C.B.add_f64(a.im, b.im), addrOut);
  if (oper == "-")
    return buchar_complex_pack(C, cplxTy, C.B.sub_f64(a.re, b.re),
                               C.B.sub_f64(a.im, b.im), addrOut);
  // (ar + ai i)(br + bi i) = (ar*br - ai*bi) + (ar*bi + ai*br) i
  if (oper == "*")
    return buchar_complex_pack(
        C, cplxTy,
        C.B.sub_f64(C.B.mul_f64(a.re, b.re), C.B.mul_f64(a.im, b.im)),
        C.B.add_f64(C.B.mul_f64(a.re, b.im), C.B.mul_f64(a.im, b.re)),
        addrOut);
  // Division goes to the runtime rather than inline, because the numerically
  // safe form branches on which denominator component is larger; inlining it
  // would put a two-armed control-flow graph into every quotient's goldens for
  // no gain over one call.
  if (oper == "/")
    return buchar_complex_rt_binary(C, "buchar_complex_div", cplxTy,
                                    {a.re, a.im, b.re, b.im},
                                    {f64Ty, f64Ty, f64Ty, f64Ty}, addrOut);
  return kNoValue;
}

// Componentwise equality, AND-reduced, mirroring the record-equality shape
// above. Returns kNoValue for any other operator.
static ValueId buchar_complex_compare(Context& C,
                                      const std::string& oper,
                                      const ComplexParts& a,
                                      const ComplexParts& b) {
  if (oper != "==" && oper != "!=") return kNoValue;
  ValueId reEq = C.B.fcmp_f64(ICmpPred::EQ, a.re, b.re);
  ValueId imEq = C.B.fcmp_f64(ICmpPred::EQ, a.im, b.im);
  ValueId both = C.B.and_i64(reEq, imEq);
  if (oper == "!=")
    return C.B.icmp_i64(ICmpPred::EQ, both, C.B.const_i1(false));
  return both;
}

// `z ^ n`. The exponent is an integer-domain value, so it is already an i64 in
// BIR; semantics has rejected a complex or fractional exponent with a located
// message (hook_buchar_complex_binary_op), so no arm is needed for one here.
static ValueId buchar_complex_pow(Context& C,
                                  const ::bucle::sem::Type* cplxTy,
                                  const ComplexParts& base,
                                  ValueId exponent,
                                  ValueId* addrOut) {
  if (exponent == kNoValue) return kNoValue;
  return buchar_complex_rt_binary(C, "buchar_complex_pow_int", cplxTy,
                                  {base.re, base.im, exponent},
                                  {C.B.typeF64(), C.B.typeF64(), C.B.typeI64()},
                                  addrOut);
}

// ── BUCHAR/3-11 barrier 3: the symbolic-body callers ────────────────────────
//
// Declared far above, beside lower_symbolic_body_with_subst, and defined here
// because the layer they delegate to is defined here. They exist so that the
// symbolic expansion states its DOMAIN JOIN and nothing else: the arithmetic
// itself is buchar_complex_arith, unchanged and shared, so the inline expansion
// of `f(w)` and the ordinary lowering of the same expression written by hand
// cannot come to disagree about a value.

// The components of a symbolic operand. Unlike buchar_complex_operand, which
// reads the operand's declared type, this one is told the domain: a
// formal-containing node's resolvedType is SymbolicExpr and says nothing.
static ComplexParts buchar_symbolic_parts(Context& C, const SymbolicValue& x,
                                          const ::bucle::sem::Type* cplxTy) {
  if (x.cplx) return buchar_complex_split(C, x.cplx, x.v);
  // Already f64: the caller coerced every real operand on the way out of the
  // recursion, exactly as the pre-3-11 expansion did.
  ComplexParts p;
  p.re = x.v;
  p.im = C.B.const_f64(0.0);
  (void)cplxTy;
  return p;
}

static ValueId buchar_symbolic_complex_binary(Context& C, const std::string& oper,
                                              const SymbolicValue& L,
                                              const SymbolicValue& R,
                                              const ::bucle::sem::Type* cplxTy) {
  const ComplexParts a = buchar_symbolic_parts(C, L, cplxTy);
  const ComplexParts b = buchar_symbolic_parts(C, R, cplxTy);
  if (a.re == kNoValue || b.re == kNoValue) return kNoValue;
  return buchar_complex_arith(C, oper, cplxTy, a, b, /*addrOut*/nullptr);
}

static ValueId buchar_symbolic_complex_negate(Context& C, const SymbolicValue& v) {
  if (!v.cplx || v.v == kNoValue) return kNoValue;
  const ComplexParts z = buchar_complex_split(C, v.cplx, v.v);
  const ValueId negZero = C.B.const_f64(-0.0);  // -0.0 - x is IEEE negation
  return buchar_complex_pack(C, v.cplx, C.B.sub_f64(negZero, z.re),
                             C.B.sub_f64(negZero, z.im));
}

static ValueId buchar_symbolic_complex_int_pow(Context& C, const SymbolicValue& base,
                                               long long n) {
  if (!base.cplx || base.v == kNoValue) return kNoValue;
  // n == 0 is the complex 1, not the real one: the node's slot is complex, so a
  // bare const_f64(1.0) would store a scalar into an aggregate.
  if (n == 0)
    return buchar_complex_pack(C, base.cplx, C.B.const_f64(1.0),
                               C.B.const_f64(0.0));
  // Repeated multiplication rather than buchar_complex_pow_int, for the reason
  // the real arm above uses repeated multiplication too: the count is known at
  // compile time, so the expansion is dependency-free and exact, and it keeps
  // the symbolic body free of a runtime call it does not need. The real arm caps
  // this at 16; the same cap applies, and inferSymbolicBodyType is what admits
  // the node in the first place.
  if (n > 16) return kNoValue;
  ComplexParts acc = buchar_complex_split(C, base.cplx, base.v);
  const ComplexParts z = acc;
  for (long long i = 1; i < n; ++i) {
    ComplexParts next;
    next.re = C.B.sub_f64(C.B.mul_f64(acc.re, z.re), C.B.mul_f64(acc.im, z.im));
    next.im = C.B.add_f64(C.B.mul_f64(acc.re, z.im), C.B.mul_f64(acc.im, z.re));
    acc = next;
  }
  return buchar_complex_pack(C, base.cplx, acc.re, acc.im);
}

// Entry point: claim a binary node with a complex operand. Returns true when it
// produced the node's value.
static bool buchar_lower_complex_binary(Context& C,
                                        const ::bucle::ast::BaseASTNode& node,
                                        const std::string& oper,
                                        const std::string& lhsField,
                                        const std::string& rhsField) {
  if (!C.S) return false;
  const auto* lhsNode = child_field(node, lhsField);
  const auto* rhsNode = child_field(node, rhsField);
  if (!lhsNode || !rhsNode) return false;

  auto lit = C.S->resolvedType.find(lhsNode);
  auto rit = C.S->resolvedType.find(rhsNode);
  const ::bucle::sem::Type* lTy =
      (lit != C.S->resolvedType.end()) ? lit->second : nullptr;
  const ::bucle::sem::Type* rTy =
      (rit != C.S->resolvedType.end()) ? rit->second : nullptr;
  const ::bucle::sem::Type* cplxTy = buchar_complex_type_of(lTy, rTy);
  if (!cplxTy) return false;

  ValueId L = buchar_linalg_operand(C, lhsNode);
  ValueId R = buchar_linalg_operand(C, rhsNode);
  if (L == kNoValue || R == kNoValue) return false;

  // `z ^ n` keeps its exponent as a plain integer rather than widening it into
  // the complex domain: it counts multiplications, it is not an operand of one.
  if (oper == "^") {
    if (!lTy || lTy->kind != ::bucle::sem::TypeKind::Complex) return false;
    ComplexParts base = buchar_complex_split(C, cplxTy, L);
    ValueId addr = kNoValue;
    ValueId v = buchar_complex_pow(C, cplxTy, base, R, &addr);
    if (v == kNoValue) return false;
    C.val[&node] = v;
    if (addr != kNoValue) C.addr[&node] = addr;
    return true;
  }

  ComplexParts a = buchar_complex_operand(C, lTy, cplxTy, L);
  ComplexParts b = buchar_complex_operand(C, rTy, cplxTy, R);
  if (a.re == kNoValue || b.re == kNoValue) return false;

  ValueId cmp = buchar_complex_compare(C, oper, a, b);
  if (cmp != kNoValue) {
    C.val[&node] = cmp;
    return true;
  }
  ValueId addr = kNoValue;
  ValueId v = buchar_complex_arith(C, oper, cplxTy, a, b, &addr);
  if (v == kNoValue) return false;
  C.val[&node] = v;
  if (addr != kNoValue) C.addr[&node] = addr;
  return true;
}

// A complex builtin is selected by both its call identity and its operand
// type. Reusing Abs/Sqrt/Exp/etc. preserves every existing real path; only a
// complex operand is claimed here. Complex-valued helpers use the same trailing
// out-pointer ABI as division and integer power, so no C aggregate ABI leaks
// into BIR.
static bool buchar_lower_complex_builtin(
    Context& C, const ::bucle::ast::BaseASTNode& node,
    const std::string& argumentsField) {
  if (!C.S) return false;
  const auto callIt = C.S->resolvedCall.find(&node);
  if (callIt == C.S->resolvedCall.end()) return false;

  using BK = ::bucle::sem::BuiltinKind;
  const BK builtin = callIt->second.builtin;
  const bool candidate = builtin == BK::RealPart || builtin == BK::ImagPart
      || builtin == BK::Conjugate || builtin == BK::Argument
      || builtin == BK::AbsSquared || builtin == BK::Abs
      || builtin == BK::Norm || builtin == BK::Sqrt || builtin == BK::Exp
      || builtin == BK::Ln || builtin == BK::Sin || builtin == BK::Cos
      || builtin == BK::Tan || builtin == BK::CastStr;
  if (!candidate) return false;

  const auto args = collect_sequence_items(child_field(node, argumentsField));
  if (args.size() != 1u || !args.front()) return false;
  const auto typeIt = C.S->resolvedType.find(args.front());
  const ::bucle::sem::Type* argTy =
      typeIt != C.S->resolvedType.end() ? typeIt->second : nullptr;
  if (!argTy || argTy->kind != ::bucle::sem::TypeKind::Complex) return false;

  lower_operand_once(C, args.front());
  const auto valueIt = C.val.find(args.front());
  if (valueIt == C.val.end() || valueIt->second == kNoValue) return true;
  const ComplexParts parts = buchar_complex_split(C, argTy, valueIt->second);
  if (parts.re == kNoValue || parts.im == kNoValue) return true;

  const char* scalarFn = builtin == BK::RealPart ? "buchar_complex_real"
      : builtin == BK::ImagPart ? "buchar_complex_imag"
      : builtin == BK::Argument ? "buchar_complex_arg"
      : builtin == BK::AbsSquared ? "buchar_complex_abs2"
      : builtin == BK::Abs || builtin == BK::Norm ? "buchar_complex_abs"
      : nullptr;
  if (scalarFn) {
    C.val[&node] = dynarray_rt_call(
        C, scalarFn, C.B.typeF64(), {C.B.typeF64(), C.B.typeF64()},
        {parts.re, parts.im});
    return true;
  }

  if (builtin == BK::CastStr) {
    auto* stringTy = C.B.typePtr(C.B.typeI8());
    C.val[&node] = dynarray_rt_call(
        C, "buchar_complex_to_str", stringTy,
        {C.B.typeF64(), C.B.typeF64()}, {parts.re, parts.im});
    C.noteArcTemp(C.val[&node]);
    return true;
  }

  const char* complexFn = builtin == BK::Conjugate ? "buchar_complex_conj"
      : builtin == BK::Sqrt ? "buchar_complex_sqrt"
      : builtin == BK::Exp ? "buchar_complex_exp"
      : builtin == BK::Ln ? "buchar_complex_ln"
      : builtin == BK::Sin ? "buchar_complex_sin"
      : builtin == BK::Cos ? "buchar_complex_cos"
      : builtin == BK::Tan ? "buchar_complex_tan" : nullptr;
  if (!complexFn) return false;

  ValueId addr = kNoValue;
  const ValueId value = buchar_complex_rt_binary(
      C, complexFn, argTy, {parts.re, parts.im},
      {C.B.typeF64(), C.B.typeF64()}, &addr);
  C.val[&node] = value;
  if (addr != kNoValue) C.addr[&node] = addr;
  return true;
}

// A real or dimensioned operand is one f64 magnitude, an integer one widened to
// it: `abs2(x)` is `x * x`, and `norm(x)` is what `abs` of a real emits, through
// the same runtime name the language's lowering JSON gives that arm. A quantity
// needs no arm of its own, its dimension having been settled in semantics.
static bool buchar_lower_real_magnitude(
    Context& C, const ::bucle::ast::BaseASTNode& node,
    const std::string& argumentsField,
    const std::vector<std::pair<std::string, std::string>>& builtinFns,
    const std::vector<std::string>& pureFns) {
  if (!C.S) return false;
  const auto callIt = C.S->resolvedCall.find(&node);
  if (callIt == C.S->resolvedCall.end()) return false;

  using BK = ::bucle::sem::BuiltinKind;
  const BK builtin = callIt->second.builtin;
  if (builtin != BK::AbsSquared && builtin != BK::Norm) return false;

  const auto args = collect_sequence_items(child_field(node, argumentsField));
  if (args.size() != 1u || !args.front()) return false;
  const auto typeIt = C.S->resolvedType.find(args.front());
  const ::bucle::sem::Type* argTy =
      typeIt != C.S->resolvedType.end() ? typeIt->second : nullptr;
  if (!argTy) return false;
  const bool integer =
      ::bucle::sem::helpers::isIntegerFamilyKind(argTy->kind);
  if (!integer && argTy->kind != ::bucle::sem::TypeKind::Real
      && argTy->kind != ::bucle::sem::TypeKind::PhysicalQuantity)
    return false;

  lower_operand_once(C, args.front());
  const auto valueIt = C.val.find(args.front());
  if (valueIt == C.val.end() || valueIt->second == kNoValue) return true;
  const ValueId x = integer
      ? ::bucle::lower::ops::impl_int_to_f64(C, argTy, valueIt->second)
      : valueIt->second;

  if (builtin == BK::AbsSquared) {
    C.val[&node] = C.B.mul_f64(x, x);
    return true;
  }

  std::string absFn;
  for (const auto& [key, fn] : builtinFns)
    if (key == "AbsReal") absFn = fn;
  if (absFn.empty()) return true;
  C.val[&node] =
      dynarray_rt_call(C, absFn, C.B.typeF64(), {C.B.typeF64()}, {x});
  if (auto* fn = find_function(C.M, absFn);
      fn && std::find(pureFns.begin(), pureFns.end(), absFn) != pureFns.end())
    fn->isPure = true;
  return true;
}

} // namespace

// ─────────────────────────────────────────────────────────────────────────────
// impl_buchar_lower_unary_op  (BUCHAR/1-3C)
//
// Unary minus on a complex negates both components. The generic op cannot: it
// picks `sub_f64` when the result kind is Real and `sub_i64` otherwise, so a
// complex operand took the integer arm and emitted `sub i64 0, { double,
// double }` — an IR verification failure rather than a wrong answer, which is
// the one mercy in that particular defect.
//
// Unary plus is the identity in every domain, so it needs no arm here; the
// generic op already returns the operand untouched.
// ─────────────────────────────────────────────────────────────────────────────
// ─────────────────────────────────────────────────────────────────────────────
// BUCHAR/5-38 — the arbitrary-precision integer `bigint`
//
// Tier C, for the reason complex is: a `bigint` is an ARC handle, and every
// generic arithmetic op computes on machine words. Each operation is one call
// into buchar_bigint_rt.c, and each result is a fresh +1 registered as a
// statement temporary - the same contract a string concatenation keeps - so a
// declaration or an assignment moves it and the statement drain frees the
// intermediates of `a * b + c`. A machine-integer operand is widened first,
// through core's impl_widen_to_bigint, and drains the same way.
//
// A result that is an OPERAND rather than a fresh value - `+b`, `bigint(b)` -
// is retained and registered, because a consumer asks the AST whether its
// source is borrowed, and a unary node or a call reads as an owned rvalue: one
// that passed the operand through unretained would be moved out from under
// its owner.
// ─────────────────────────────────────────────────────────────────────────────
namespace {

static ValueId buchar_bigint_rt(Context& C, const char* name,
                                ::bucle::bir::Type* retTy,
                                const std::vector<ValueId>& args) {
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  std::vector<::bucle::bir::Type*> tys(args.size(), ptrTy);
  return dynarray_rt_call(C, name, retTy, tys, args);
}

// A fresh handle the expression owns until a consumer moves it.
static ValueId buchar_bigint_fresh(Context& C, ValueId v) {
  C.noteArcTemp(v);
  return v;
}

// The handle of an operand of any integer type, given the `bigint` type the
// operation computes in.
static ValueId buchar_bigint_operand(Context& C,
                                     const ::bucle::sem::Type* bigTy,
                                     const ::bucle::sem::Type* opTy,
                                     ValueId v) {
  if (v == kNoValue || !opTy) return kNoValue;
  if (opTy->kind == ::bucle::sem::TypeKind::BigInt) return v;
  const ValueId widened =
      ::bucle::lower::ops::impl_widen_to_bigint(C, bigTy, opTy, v);
  return widened != v ? widened : kNoValue;
}

static bool buchar_lower_bigint_binary(Context& C,
                                       const ::bucle::ast::BaseASTNode& node,
                                       const std::string& oper,
                                       const std::string& lhsField,
                                       const std::string& rhsField) {
  if (!C.S) return false;
  const auto* lhsNode = child_field(node, lhsField);
  const auto* rhsNode = child_field(node, rhsField);
  if (!lhsNode || !rhsNode) return false;
  const ::bucle::sem::Type* lTy = resolved_type(C, lhsNode);
  const ::bucle::sem::Type* rTy = resolved_type(C, rhsNode);
  const ::bucle::sem::Type* bigTy =
      (lTy && lTy->kind == ::bucle::sem::TypeKind::BigInt) ? lTy
      : (rTy && rTy->kind == ::bucle::sem::TypeKind::BigInt) ? rTy : nullptr;
  if (!bigTy) return false;

  const ValueId a = buchar_bigint_operand(
      C, bigTy, lTy, buchar_linalg_operand(C, lhsNode));
  const ValueId b = buchar_bigint_operand(
      C, bigTy, rTy, buchar_linalg_operand(C, rhsNode));
  if (a == kNoValue || b == kNoValue) return false;

  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  const char* fn = oper == "+"  ? "buchar_bigint_add"
                 : oper == "-"  ? "buchar_bigint_sub"
                 : oper == "*"  ? "buchar_bigint_mul"
                 : oper == "//" ? "buchar_bigint_div"
                 : oper == "%"  ? "buchar_bigint_mod"
                 : oper == "^"  ? "buchar_bigint_pow" : nullptr;
  if (fn) {
    C.val[&node] = buchar_bigint_fresh(C, buchar_bigint_rt(C, fn, ptrTy, {a, b}));
    return true;
  }
  const ICmpPred pred = oper == "==" ? ICmpPred::EQ
                      : oper == "!=" ? ICmpPred::NE
                      : oper == "<"  ? ICmpPred::SLT
                      : oper == ">"  ? ICmpPred::SGT
                      : oper == "<=" ? ICmpPred::SLE
                      : oper == ">=" ? ICmpPred::SGE : ICmpPred::EQ;
  const bool comparison = oper == "==" || oper == "!=" || oper == "<"
                       || oper == ">" || oper == "<=" || oper == ">=";
  if (!comparison) return false;
  const ValueId order =
      buchar_bigint_rt(C, "buchar_bigint_cmp", C.B.typeI64(), {a, b});
  C.val[&node] = C.B.icmp_i64(pred, order, C.B.const_i64(0));
  return true;
}

static bool buchar_lower_bigint_unary(Context& C,
                                      const ::bucle::ast::BaseASTNode& node,
                                      const std::string& oper,
                                      const ::bucle::ast::BaseASTNode* operandNode) {
  if (!C.S || !operandNode) return false;
  const ::bucle::sem::Type* opTy = resolved_type(C, operandNode);
  if (!opTy || opTy->kind != ::bucle::sem::TypeKind::BigInt) return false;
  const ValueId v = buchar_linalg_operand(C, operandNode);
  if (v == kNoValue) return false;
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  if (oper == "-") {
    C.val[&node] =
        buchar_bigint_fresh(C, buchar_bigint_rt(C, "buchar_bigint_neg", ptrTy, {v}));
    return true;
  }
  if (oper == "+") {
    C.val[&node] = buchar_bigint_fresh(C, C.B.arc_retain(v));
    return true;
  }
  return false;
}

static bool buchar_lower_bigint_builtin(
    Context& C, const ::bucle::ast::BaseASTNode& node,
    const std::string& argumentsField) {
  if (!C.S) return false;
  const auto callIt = C.S->resolvedCall.find(&node);
  if (callIt == C.S->resolvedCall.end()) return false;
  using BK = ::bucle::sem::BuiltinKind;
  const BK builtin = callIt->second.builtin;
  if (builtin != BK::CastBigInt && builtin != BK::CastInt
      && builtin != BK::CastFloat && builtin != BK::CastStr)
    return false;
  const auto args = collect_sequence_items(child_field(node, argumentsField));
  if (args.size() != 1u || !args.front()) return false;
  const ::bucle::sem::Type* argTy = resolved_type(C, args.front());
  const ::bucle::sem::Type* resTy = resolved_type(C, &node);
  if (!argTy || !resTy) return false;
  const bool bigArg = argTy->kind == ::bucle::sem::TypeKind::BigInt;
  if (builtin != BK::CastBigInt && !bigArg) return false;

  lower_operand_once(C, args.front());
  const auto valueIt = C.val.find(args.front());
  if (valueIt == C.val.end() || valueIt->second == kNoValue) return false;
  const ValueId v = valueIt->second;
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  auto* i64Ty = C.B.typeI64();

  if (builtin == BK::CastBigInt) {
    if (bigArg) {
      // A literal past int64 is already the fresh value; anything else is an
      // operand, retained so the call result is one the consumer may move.
      C.val[&node] = C.consumeArcTemp(v) ? buchar_bigint_fresh(C, v)
                                         : buchar_bigint_fresh(C, C.B.arc_retain(v));
      return true;
    }
    if (::bucle::sem::helpers::isIntegerFamilyKind(argTy->kind)) {
      const ValueId widened =
          ::bucle::lower::ops::impl_widen_to_bigint(C, resTy, argTy, v);
      if (widened == v) return false;
      C.val[&node] = widened;   // already a registered +1
      return true;
    }
    ValueId text = v;
    if (argTy->kind == ::bucle::sem::TypeKind::FixedString)
      text = buchar_bigint_fresh(C, fixed_string_to_arc(C, v));
    else if (argTy->kind != ::bucle::sem::TypeKind::String)
      return false;
    C.val[&node] = buchar_bigint_fresh(
        C, buchar_bigint_rt(C, "buchar_bigint_from_string", ptrTy, {text}));
    return true;
  }

  if (builtin == BK::CastFloat) {
    C.val[&node] =
        buchar_bigint_rt(C, "buchar_bigint_to_f64", C.B.typeF64(), {v});
    return true;
  }
  if (builtin == BK::CastStr) {
    C.val[&node] = buchar_bigint_fresh(
        C, buchar_bigint_rt(C, "buchar_bigint_to_str", ptrTy, {v}));
    return true;
  }
  // CastInt: every integer spelling, checked against the range of the type
  // the call names. A `uint64` is the one whose range leaves int64.
  const bool isUnsigned = ::bucle::sem::helpers::isUnsignedIntKind(resTy->kind);
  const unsigned bits = resTy->intWidth;
  const ValueId typeName = C.B.const_cstr(resTy->name);
  if (isUnsigned && bits >= 64) {
    C.val[&node] = dynarray_rt_call(C, "buchar_bigint_to_u64", i64Ty,
                                    {ptrTy, ptrTy}, {v, typeName});
    return true;
  }
  const long long low = isUnsigned ? 0LL
      : bits >= 64 ? std::numeric_limits<long long>::min()
                   : -(1LL << (bits - 1));
  const long long high = isUnsigned ? ((1LL << bits) - 1)
      : bits >= 64 ? std::numeric_limits<long long>::max()
                   : ((1LL << (bits - 1)) - 1);
  C.val[&node] = dynarray_rt_call(
      C, "buchar_bigint_to_i64", i64Ty, {ptrTy, i64Ty, i64Ty, ptrTy},
      {v, C.B.const_i64(low), C.B.const_i64(high), typeName});
  return true;
}

} // namespace

void impl_buchar_lower_unary_op(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& operField,
    const std::string& operandField) {
  std::string oper;
  node.getFieldStr(operField, oper);
  const auto* operandNode = child_field(node, operandField);

  // BUCHAR/5-38.
  if (buchar_lower_bigint_unary(C, node, oper, operandNode)) return;

  if (C.S && oper == "-" && operandNode) {
    const auto tyIt = C.S->resolvedType.find(operandNode);
    const ::bucle::sem::Type* opTy =
        (tyIt != C.S->resolvedType.end()) ? tyIt->second : nullptr;
    if (opTy && opTy->kind == ::bucle::sem::TypeKind::Complex) {
      ValueId v = buchar_linalg_operand(C, operandNode);
      if (v != kNoValue) {
        ComplexParts p = buchar_complex_split(C, opTy, v);
        if (p.re != kNoValue) {
          ValueId negZero = C.B.const_f64(-0.0);  // IEEE negation
          ValueId addr = kNoValue;
          ValueId neg = buchar_complex_pack(C, opTy,
                                            C.B.sub_f64(negZero, p.re),
                                            C.B.sub_f64(negZero, p.im), &addr);
          if (neg != kNoValue) {
            C.val[&node] = neg;
            if (addr != kNoValue) C.addr[&node] = addr;
            return;
          }
        }
      }
    }
  }

  ::bucle::lower::ops::impl_emit_unary_op(C, node, operField, operandField);
}

void impl_buchar_lower_variant_is(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& valueField,
    const std::string& typeField) {
  const auto* valueNode = child_field(node, valueField);
  const auto* typeNode = child_field(node, typeField);
  if (!valueNode || !typeNode || !C.S) return;
  if (!C.addr.count(valueNode) && C.lowerExprCallback)
    C.lowerExprCallback(valueNode);
  ValueId address = buchar_variant_source_address(C, valueNode);
  const ::bucle::sem::Type* targetType = resolved_type(C, typeNode);
  const ::bucle::sem::Type* variantType = resolved_type(C, valueNode);
  const long long tag = buchar_variant_tag(targetType);
  if (address == kNoValue || tag < 0 || !variantType) return;
  Type* variantBir = sem_to_bir(C, variantType);
  ValueId activeTag = C.B.load_ty(
      C.B.typeI64(), C.B.gep_struct(variantBir, address, 0));
  C.val[&node] = C.B.icmp_i64(
      ICmpPred::EQ, activeTag, C.B.const_i64(tag));
}

void impl_buchar_lower_variant_as(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& valueField,
    const std::string& typeField) {
  const auto* valueNode = child_field(node, valueField);
  const auto* typeNode = child_field(node, typeField);
  if (!valueNode || !typeNode || !C.S) return;
  if (!C.addr.count(valueNode) && C.lowerExprCallback)
    C.lowerExprCallback(valueNode);
  ValueId address = buchar_variant_source_address(C, valueNode);
  const ::bucle::sem::Type* targetType = resolved_type(C, typeNode);
  const ::bucle::sem::Type* variantType = resolved_type(C, valueNode);
  const long long expectedTag = buchar_variant_tag(targetType);
  if (address == kNoValue || expectedTag < 0 || !variantType) return;

  Type* variantBir = sem_to_bir(C, variantType);
  ValueId activeTag = C.B.load_ty(
      C.B.typeI64(), C.B.gep_struct(variantBir, address, 0));
  ValueId matches = C.B.icmp_i64(
      ICmpPred::EQ, activeTag, C.B.const_i64(expectedTag));
  const std::string okLabel = C.freshLabel("variant_as_ok_");
  const std::string failLabel = C.freshLabel("variant_as_fail_");
  C.B.cond_br(matches, okLabel, failLabel);
  (void)C.B.createBlock(*C.B.F, failLabel);
  (void)dynarray_rt_call(
      C, "buchar_variant_type_error", C.B.typeVoid(),
      {C.B.typeI64(), C.B.typeI64()},
      {activeTag, C.B.const_i64(expectedTag)});
  C.B.br(okLabel);
  (void)C.B.createBlock(*C.B.F, okLabel);

  ValueId payloadAddress = C.B.gep_struct(variantBir, address, 1);
  Type* resultBir = sem_to_bir(C, targetType);
  ValueId result = C.B.load_ty(resultBir, payloadAddress);
  if (targetType->kind == ::bucle::sem::TypeKind::String) {
    // Projection does not consume the variant. Materialise an independently
    // owned result so binding/return can move it and an unbound expression can
    // drain at the statement boundary without touching the source.
    result = C.B.arc_retain(result);
    C.noteArcTemp(result);
  }
  C.val[&node] = result;
}

void impl_buchar_lower_match(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& valueField,
    const std::string& itemsField,
    const std::string& selectorsField,
    const std::string& bodyField,
    const std::string& otherwiseField) {
  const auto* itemsHead = child_field(node, itemsField);
  const auto items = collect_sequence_items(itemsHead);
  if (items.empty() || !node_type_is(*items.front(), "TypeCaseItemASTNode")) {
    ::bucle::lower::ops::impl_lower_case(
        C, node, valueField, itemsField, selectorsField, bodyField,
        otherwiseField);
    return;
  }

  const auto* valueNode = child_field(node, valueField);
  if (!valueNode || !C.S || !C.currentFn) return;
  lower_operand_once(C, valueNode);
  const ::bucle::sem::Type* variantType = resolved_type(C, valueNode);
  ValueId variantAddress = buchar_variant_source_address(C, valueNode);
  if (variantAddress == kNoValue) {
    auto vit = C.val.find(valueNode);
    if (vit != C.val.end() && vit->second != kNoValue && variantType) {
      Type* variantBir = sem_to_bir(C, variantType);
      variantAddress = C.B.alloca_ty(variantBir);
      C.B.store_ty(variantBir, variantAddress, vit->second);
    }
  }
  if (variantAddress == kNoValue || !variantType) return;

  Type* variantBir = sem_to_bir(C, variantType);
  ValueId activeTag = C.B.load_ty(
      C.B.typeI64(), C.B.gep_struct(variantBir, variantAddress, 0));
  BasicBlock* preBlock = C.B.BB;
  BasicBlock& mergeBlock =
      C.B.createBlock(*C.currentFn, C.freshLabel("variant.match.merge."));

  const auto* otherwiseNode = child_field(node, otherwiseField);
  BasicBlock* otherwiseBlock = nullptr;
  if (otherwiseNode)
    otherwiseBlock = &C.B.createBlock(
        *C.currentFn, C.freshLabel("variant.match.otherwise."));

  struct Arm {
    const ::bucle::ast::BaseASTNode* item = nullptr;
    BasicBlock* check = nullptr;
    BasicBlock* body = nullptr;
  };
  std::vector<Arm> arms;
  arms.reserve(items.size());
  for (const auto* item : items) {
    Arm arm;
    arm.item = item;
    arm.check = &C.B.createBlock(
        *C.currentFn, C.freshLabel("variant.match.check."));
    arm.body = &C.B.createBlock(
        *C.currentFn, C.freshLabel("variant.match.body."));
    arms.push_back(arm);
  }

  C.B.positionAtEnd(preBlock);
  C.B.br(arms.front().check->name);
  for (std::size_t i = 0; i < arms.size(); ++i) {
    C.B.positionAtEnd(arms[i].check);
    const auto* typeNode = child_field(*arms[i].item, "TYPE");
    const auto* armType = resolved_type(C, typeNode);
    const long long tag = buchar_variant_tag(armType);
    BasicBlock* next = i + 1 < arms.size()
        ? arms[i + 1].check
        : (otherwiseBlock ? otherwiseBlock : &mergeBlock);
    ValueId matches = C.B.icmp_i64(
        ICmpPred::EQ, activeTag, C.B.const_i64(tag));
    C.B.cond_br(matches, arms[i].body->name, next->name);
  }

  for (const Arm& arm : arms) {
    C.B.positionAtEnd(arm.body);
    const auto* typeNode = child_field(*arm.item, "TYPE");
    const auto* nameNode = child_field(*arm.item, "NAME");
    const auto* armType = resolved_type(C, typeNode);
    const auto* symbol = resolved_symbol(C, nameNode);
    if (symbol && armType) {
      Type* armBir = sem_to_bir(C, armType);
      ValueId slot = C.B.alloca_ty_hoisted(
          armBir, &C.currentFn->blocks.front(), C.allocaInsertIdx);
      C.slots[symbol] = slot;
      if (armType->kind == ::bucle::sem::TypeKind::String)
        C.B.store_null_hoisted(
            armBir, slot, &C.currentFn->blocks.front(), C.allocaInsertIdx);
      ValueId payloadAddress = C.B.gep_struct(variantBir, variantAddress, 1);
      ValueId payload = C.B.load_ty(armBir, payloadAddress);
      if (armType->kind == ::bucle::sem::TypeKind::String)
        payload = C.B.arc_retain(payload);
      C.B.store_ty(armBir, slot, payload);
    }

    const ::bucle::sem::Scope* armScope = nullptr;
    auto scopeIt = C.S->owningScope.find(arm.item);
    if (scopeIt != C.S->owningScope.end()) armScope = scopeIt->second;
    if (armScope) C.pushCleanupScope(armScope, /*isLoop=*/false);
    const auto* bodyNode = child_field(*arm.item, bodyField);
    if (bodyNode && C.lowerStmtCallback) C.lowerStmtCallback(bodyNode);
    if (armScope) C.popCleanupScope();
    if (!has_terminator(C.B.BB)) {
      if (armScope)
        ::bucle::lower::ops::emit_scope_releases_for(C, armScope);
      C.B.br(mergeBlock.name);
    }
  }

  if (otherwiseBlock && otherwiseNode) {
    C.B.positionAtEnd(otherwiseBlock);
    const ::bucle::sem::Scope* otherwiseScope = nullptr;
    auto scopeIt = C.S->owningScope.find(otherwiseNode);
    if (scopeIt != C.S->owningScope.end()) otherwiseScope = scopeIt->second;
    if (otherwiseScope) C.pushCleanupScope(otherwiseScope, /*isLoop=*/false);
    if (C.lowerStmtCallback) C.lowerStmtCallback(otherwiseNode);
    if (otherwiseScope) C.popCleanupScope();
    if (!has_terminator(C.B.BB)) {
      if (otherwiseScope)
        ::bucle::lower::ops::emit_scope_releases_for(C, otherwiseScope);
      C.B.br(mergeBlock.name);
    }
  }
  C.B.positionAtEnd(&mergeBlock);
}

void impl_buchar_lower_binary_op(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& operField,
    const std::string& lhsField,
    const std::string& rhsField,
    const std::string& stringConcatFn,
    const std::string& stringEqFn) {

  std::string oper;
  node.getFieldStr(operField, oper);

  // 5-8b: linear algebra claims the node before the scalar arms see it.
  if (buchar_lower_linalg_binary(C, node, oper, lhsField, rhsField)) {
    buchar_note_linalg_result(C, node);   // 1-20
    return;
  }
  // 1-3C: so does complex scalar algebra, and for a sharper reason than
  // precedence. The generic op below selects its machine instruction from the
  // LLVM operand type, and a `{ f64, f64 }` struct is not floating-point by that
  // test, so a complex operand reaching it emits integer arithmetic over an
  // aggregate. This claim is what keeps that unreachable.
  if (buchar_lower_complex_binary(C, node, oper, lhsField, rhsField)) return;
  // BUCHAR/5-38: and arbitrary-precision arithmetic, for complex's reason.
  if (buchar_lower_bigint_binary(C, node, oper, lhsField, rhsField)) return;
  if (C.S && (oper == "==" || oper == "!=")) {
    const auto* lhsNode = child_field(node, lhsField);
    const auto* rhsNode = child_field(node, rhsField);
    auto lit = lhsNode ? C.S->resolvedType.find(lhsNode) : C.S->resolvedType.end();
    const ::bucle::sem::Type* lTy =
        (lit != C.S->resolvedType.end()) ? lit->second : nullptr;
    if (lTy && lTy->kind == ::bucle::sem::TypeKind::TaggedUnion) {
      ValueId lhsAddr = buchar_record_operand_addr(C, lhsNode);
      ValueId rhsAddr = buchar_record_operand_addr(C, rhsNode);
      if (lhsAddr != kNoValue && rhsAddr != kNoValue) {
        auto* ptrTy = C.B.typePtr(C.B.typeI8());
        ValueId equalI64 = dynarray_rt_call(
            C, "buchar_variant_eq", C.B.typeI64(), {ptrTy, ptrTy},
            {lhsAddr, rhsAddr});
        ValueId equal = C.B.icmp_i64(
            ICmpPred::NE, equalI64, C.B.const_i64(0));
        C.val[&node] = oper == "!="
            ? C.B.icmp_i64(ICmpPred::EQ, equal, C.B.const_i1(false))
            : equal;
        return;
      }
    }
    if (lTy && lTy->kind == ::bucle::sem::TypeKind::Record) {
      ValueId lhsAddr = buchar_record_operand_addr(C, lhsNode);
      ValueId rhsAddr = buchar_record_operand_addr(C, rhsNode);
      if (lhsAddr != kNoValue && rhsAddr != kNoValue) {
        ValueId eqAll = buchar_emit_record_eq(C, lTy, lhsAddr, rhsAddr);
        C.val[&node] = (oper == "!=")
            ? C.B.icmp_i64(ICmpPred::EQ, eqAll, C.B.const_i1(false))
            : eqAll;
        return;
      }
    }
  }

  // 5-16: mixed string + numeric concatenation is handled by the generic core op
  // (Tier B): it stringifies the numeric operand with the BUCHAR str() cast
  // helpers below and concatenates through the representation-neutral view path,
  // so both ARC and fixed string operands work. The cast-helper names are the
  // same ones the print/str() path materialises.
  // 1-11/R1: BUCHAR string concatenation returns an owned +1 that no symbol
  // names, so the results are registered as frame temporaries (Tier B — the flag
  // is a parameter of the generic op; PASCALLI and BUBAS leave it false).
  ::bucle::lower::ops::impl_emit_binary_op(C, node, operField, lhsField, rhsField,
      stringConcatFn, stringEqFn,
      "buchar_cast_i64_to_str", "buchar_cast_f64_to_str",
      /*preferStringViews=*/true, /*arcOwnedStrings=*/true);
}

// ─────────────────────────────────────────────────────────────────────────────
// impl_buchar_lower_identifier
// IdentifierASTNode: emit compile-time f64 constant for Pi and Euler built-in
// identifiers bound via the valueBuiltins sem table; delegate to the generic
// load-from-slot path for all other identifiers.
// ─────────────────────────────────────────────────────────────────────────────
void impl_buchar_lower_identifier(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& roleField,
    const std::string& addrRole,
    const std::vector<std::pair<::bucle::sem::BuiltinKind, std::string>>& inputFns) {
  if (C.S) {
    // BUCHAR/1-1: transparent dereference of a `ref[T]` identifier (§1-1.4). The
    // slot holds the referent's address (T*); a value use loads through it to
    // yield the referent, and its address (for a write-through target) is that
    // held pointer. Rebinding (`= ref …`) is handled in impl_buchar_lower_assign,
    // which targets the slot itself rather than the referent.
    {
      auto rit = C.S->resolvedSymbol.find(&node);
      if (rit != C.S->resolvedSymbol.end() && rit->second
          && rit->second->declaredType
          && rit->second->declaredType->kind == ::bucle::sem::TypeKind::Reference
          && !rit->second->declaredType->params.empty()) {
        const auto* sym = rit->second;
        ValueId slot = C.slots.count(sym) ? C.slots.at(sym) : kNoValue;
        if (slot == kNoValue) return;
        // BUCHAR/5-34 (S3): one unwrap for every referent kind. Until this phase
        // a static-array `ref` was exempt - 5-12B bound its slot straight to the
        // caller's element-zero pointer - and this site had to know. It no
        // longer does; the exemption is gone rather than restated, and the
        // whole-array write-through BUCHAR/5-33 repaired here still reaches its
        // store because the address it needs is what the load now yields.
        const ::bucle::sem::Type* referentTy = sym->declaredType->params[0];
        const bool inlineArrayRef =
            referentTy
            && referentTy->kind == ::bucle::sem::TypeKind::StaticArray;
        ValueId refAddr = buchar_record_slot_address(C, sym, slot);
        C.addr[&node] = refAddr;
        std::string role;
        node.getFieldStr(roleField, role);
        if (role != addrRole) {
          // A static array's VALUE is its decayed base pointer — the same thing
          // every non-reference static-array read publishes — so there is
          // nothing to load through.
          C.val[&node] = inlineArrayRef
              ? refAddr
              : C.B.load_ty(sem_to_bir(C, referentTy), refAddr);
        }
        return;
      }
    }
    // SEX-4: a symbolic-expression name (TypeKind::Expression) has no runtime
    // value — it is expanded inline at the call site by lower_symbolic_call.
    // Leave it unlowered so the generic slot-load path is never reached.
    {
      auto eit = C.S->resolvedSymbol.find(&node);
      if (eit != C.S->resolvedSymbol.end() && eit->second &&
          eit->second->declaredType &&
          eit->second->declaredType->kind == ::bucle::sem::TypeKind::Expression)
        return;
    }

    // BUCHAR: Function symbol in value position (not callee) → take its address.
    // The generic impl_load_symbol_value emits a zero-arg call (Pascal idiom),
    // which is wrong for BUCHAR where a function name is a first-class reference.
    auto sit = C.S->resolvedSymbol.find(&node);
    // BUCHAR/1-2: enum values are compile-time constants, not stored variables.
    // The generic identifier loader has the same declNode -> constValue fallback,
    // but BUCHAR's cross-frame safety net below intentionally runs before that
    // loader. Materialise enum ordinals here so the net does not misclassify an
    // unqualified enumerator as missing program-lifetime storage.
    if (sit != C.S->resolvedSymbol.end() && sit->second
        && sit->second->kind == ::bucle::sem::SymbolKind::Constant
        && sit->second->declaredType
        && sit->second->declaredType->kind == ::bucle::sem::TypeKind::Enum) {
      if (sit->second->declNode) {
        auto valueIt = C.S->constValue.find(sit->second->declNode);
        if (valueIt != C.S->constValue.end()
            && valueIt->second.kind == ::bucle::sem::ConstValue::Kind::Int) {
          C.val[&node] = C.B.const_i64(valueIt->second.intValue);
          return;
        }
      }
      // BUCHAR/1-18A: a PREDECLARED enumerator has no declaring node to hang a
      // folded constant on - `io_status`'s eight values are interned by
      // hook_buchar_declare_io_names, not written in the program - so the
      // constValue path above cannot reach them and the cross-frame safety net
      // below would report them as missing program-lifetime storage.
      //
      // The enum type already carries its value names in declaration order, so
      // the ordinal is recoverable from the type and the symbol's own name with
      // no second table to keep in sync. This is deliberately general rather
      // than keyed on "io_status": any predeclared enumerator any later phase
      // adds folds the same way, and one that is genuinely unknown still falls
      // through to the diagnostic below rather than silently becoming zero.
      const int ordinal = ::bucle::sem::helpers::getEnumOrdinal(
          sit->second->declaredType, sit->second->name);
      if (ordinal >= 0) {
        C.val[&node] = C.B.const_i64(ordinal);
        return;
      }
    }

    if (sit != C.S->resolvedSymbol.end() && sit->second &&
        sit->second->kind == ::bucle::sem::SymbolKind::Function) {
      std::string role;
      node.getFieldStr(roleField, role);
      if (role != "func_callee" && role != "procedure_callee") {
        auto fnIt = C.symToFn.find(sit->second);
        if (fnIt != C.symToFn.end()) {
          ::bucle::bir::Type* fnPtrTy = sem_to_bir(C, sit->second->declaredType);
          C.val[&node] = C.B.fn_addr(fnIt->second->name, fnPtrTy);
        } else {
          // BUCLE/CALLBIND-1: a def used as a value whose BIR function was never
          // declared produced no value at all, and whatever consumed it read an
          // uninitialised slot.
          set_lower_error(C, &node,
              "internal: no BIR function was declared for def '"
              + sit->second->name + "' before a use of it was lowered");
        }
        return;
      }
    }

    auto it = C.S->resolvedCall.find(&node);
    if (it != C.S->resolvedCall.end()) {
      if (it->second.builtin == ::bucle::sem::BuiltinKind::Pi) {
        C.val[&node] = C.B.const_f64(3.141592653589793238462643383279502884);
        return;
      }
      if (it->second.builtin == ::bucle::sem::BuiltinKind::Euler) {
        C.val[&node] = C.B.const_f64(2.718281828459045235360287471352662498);
        return;
      }
      // BUCHAR/1-3C: `I` is the imaginary unit, a value builtin beside Pi and
      // Euler rather than a grammar token. The constant is the pair {0., 1.},
      // so unlike its two neighbours it is an aggregate and is assembled
      // through a temporary — BIR has no `insertvalue`. The address is
      // published for the same reason construction publishes one: a complex is
      // an inline aggregate, and a site copying it into a global wants an
      // address rather than a re-materialised value.
      if (it->second.builtin == ::bucle::sem::BuiltinKind::ImaginaryUnit) {
        const auto tyIt = C.S->resolvedType.find(&node);
        const ::bucle::sem::Type* cplxTy =
            (tyIt != C.S->resolvedType.end()) ? tyIt->second : nullptr;
        if (cplxTy && cplxTy->kind == ::bucle::sem::TypeKind::Complex) {
          ValueId addr = kNoValue;
          ValueId v = buchar_complex_pack(C, cplxTy, C.B.const_f64(0.0),
                                          C.B.const_f64(1.0), &addr);
          if (v != kNoValue) {
            C.val[&node] = v;
            if (addr != kNoValue) C.addr[&node] = addr;
          }
        }
        return;
      }
    }

    // BUCHAR/1-7 safety net. This is BUCHAR's sole identifier-read funnel, and in
    // BUCHAR every stored value is materialised by its own declaration — either a
    // slot in this frame or a BIR global. A value symbol that has neither would
    // fall through to the generic ensure_slot, whose alloca fallback exists for
    // languages that materialise variables on first use (PASCALLI var sections).
    // Here that fallback fabricates storage nothing ever wrote, which is precisely
    // the silent corruption 1-7 closed.
    //
    // Since a program's top level is promoted to program-lifetime storage, the
    // only value that still reaches this point is one whose type cannot be given
    // static storage — a borrowed `view`/`ref` descriptor, which belongs to the
    // frame it borrows into, or a Function value. Those keep an ordinary frame
    // local, so reading one from another frame is reported here rather than
    // silently returning garbage. Recommending a module would be wrong: a module
    // declines the same types (t522).
    if (sit != C.S->resolvedSymbol.end() && sit->second) {
      const auto* sym = sit->second;
      const bool storedValue =
          sym->kind == ::bucle::sem::SymbolKind::Variable ||
          sym->kind == ::bucle::sem::SymbolKind::Constant ||
          sym->kind == ::bucle::sem::SymbolKind::Parameter;
      if (storedValue && !C.slots.count(sym) && !C.symToGlobal.count(sym)) {
        set_lower_error(C, &node,
            "'" + sym->name + "' has a type that cannot be given program-lifetime "
            "storage (a borrowed view/ref descriptor belongs to the frame it "
            "borrows into), so it stays a local of the frame that declares it and "
            "cannot be read here; pass it as a parameter");
        return;
      }
    }

    // BUCHAR/1-89: a function-typed variable or parameter in value position is
    // a reference, exactly like a def name above, so its value is the pointer
    // its slot holds. The generic loader applies PASCALLI's auto-call idiom to
    // every zero-parameter one instead: `var h: SFn = g;` stored g's RESULT in
    // h, so `h()` jumped to a string; `h = g` and `apply_fn(g)` stored the right
    // pointer but made one discarded call of g first, whose result leaked.
    // Semantics already types the bare name as the function type and refuses
    // every use that would need the result, so no accepted program relies on
    // the call. Callee and assignment-target roles keep the generic path, which
    // does not call.
    if (sit != C.S->resolvedSymbol.end() && sit->second
        && (sit->second->kind == ::bucle::sem::SymbolKind::Variable
            || sit->second->kind == ::bucle::sem::SymbolKind::Parameter)
        && sit->second->declaredType
        && sit->second->declaredType->kind == ::bucle::sem::TypeKind::Function) {
      std::string role;
      node.getFieldStr(roleField, role);
      if (role != addrRole && role != "func_callee"
          && role != "procedure_callee") {
        const auto* sym = sit->second;
        (void)::bucle::lower::ops::impl_materialize_global_slot(C, sym);
        ValueId slot = C.slots.count(sym) ? C.slots.at(sym) : kNoValue;
        if (slot != kNoValue)
          C.val[&node] = C.B.load_ty(sem_to_bir(C, sym->declaredType), slot);
        return;
      }
    }
  }
  ::bucle::lower::ops::impl_load_symbol_value(C, node, roleField, addrRole, inputFns);
}

static ValueId buchar_symbol_slot_for_node(
    Context& C, const ::bucle::ast::BaseASTNode* node) {
  if (!C.S || !node) return kNoValue;
  auto sit = C.S->resolvedSymbol.find(node);
  if (sit == C.S->resolvedSymbol.end() || !sit->second) return kNoValue;
  auto slotIt = C.slots.find(sit->second);
  return slotIt != C.slots.end() ? slotIt->second : kNoValue;
}

static ValueId buchar_expr_addr_or_value(
    Context& C, const ::bucle::ast::BaseASTNode* node, bool preferAddr) {
  if (!node) return kNoValue;
  if (preferAddr) {
    ValueId symSlot = buchar_symbol_slot_for_node(C, node);
    if (symSlot != kNoValue) return symSlot;
    auto ait = C.addr.find(node);
    if (ait != C.addr.end() && ait->second != kNoValue) return ait->second;
  }
  auto vit = C.val.find(node);
  if (vit != C.val.end() && vit->second != kNoValue) return vit->second;
  if (C.lowerExprCallback) C.lowerExprCallback(node);
  if (preferAddr) {
    ValueId symSlot = buchar_symbol_slot_for_node(C, node);
    if (symSlot != kNoValue) return symSlot;
    auto ait = C.addr.find(node);
    if (ait != C.addr.end() && ait->second != kNoValue) return ait->second;
  }
  vit = C.val.find(node);
  return (vit != C.val.end()) ? vit->second : kNoValue;
}

static long long buchar_static_array_element_count(const ::bucle::sem::Type* ty) {
  if (!ty || ty->kind != ::bucle::sem::TypeKind::StaticArray) return 0;
  long long total = 1;
  if (!ty->arrayDims.empty()) {
    for (long long d : ty->arrayDims) {
      if (d <= 0) return 0;
      total *= d;
    }
    return total;
  }
  return ty->arraySize > 0 ? ty->arraySize : 0;
}

// ── BUCHAR/5-23: non-owning rank-N strided views ─────────────────────────────
// Descriptor layout (see sem_to_bir): { T* data, [N x i64] shape, [N x i64] stride }.
// Field 0 is the element-typed base pointer of the slice; shape[k] is the extent
// of result axis k; stride[k] is the step, IN ELEMENTS, between consecutive
// indices along that axis in the *source* storage. Rank reduction simply omits
// the fixed axes from both vectors and folds their offset into `data`.

static long long buchar_view_rank(const ::bucle::sem::Type* ty) {
  if (!ty || ty->kind != ::bucle::sem::TypeKind::View) return 0;
  return ty->dynArrayRank > 0 ? ty->dynArrayRank : 1;
}

// Address of a view descriptor (its alloca / storage slot), or kNoValue.
//
// A `ref v: view[T, n]` parameter needs one more step, and it is the one every
// other collection kind does not. The subscript path unwraps the Reference
// *type* so this branch fires at all, but `slots[sym]` for a `ref` parameter is
// the reference slot - an `alloca ptr` holding the caller's descriptor address -
// rather than the descriptor. The comment beside that unwrap explained why the
// omission looked right: for `ref a: array[T, n]` the prologue bound the slot
// straight to the caller's element-zero pointer, so no load was wanted. A view's
// prologue stores a pointer, so a load is. BUCHAR/5-34 (S3) removed that
// asymmetry - every referent kind stores a pointer now - and this load is
// simply the one every reference slot takes.
//
// Without it, field 0 read the descriptor's own address as if it were `data`
// and field 2 read sixteen bytes past an eight-byte alloca, so the garbage
// there scaled the element offset - an out-of-bounds stack read that happened
// to fault rather than corrupt. Every view site funnels through here, so
// subscripting, `for … in`, `.dimensions()`, view-of-view construction and the
// linear-algebra kernel operands are all fixed at once.
static ValueId buchar_view_addr(Context& C, const ::bucle::ast::BaseASTNode* node) {
  ValueId addr = buchar_expr_addr_or_value(C, node, /*preferAddr=*/true);
  if (addr == kNoValue || !C.S || !node) return addr;
  auto sit = C.S->resolvedSymbol.find(node);
  if (sit == C.S->resolvedSymbol.end() || !sit->second) return addr;
  const ::bucle::sem::Type* declTy = sit->second->declaredType;
  if (declTy && declTy->kind == ::bucle::sem::TypeKind::Reference
      && !declTy->params.empty() && declTy->params[0]
      && declTy->params[0]->kind == ::bucle::sem::TypeKind::View)
    addr = C.B.load_ty(C.B.typePtr(C.B.typeI8()), addr);
  return addr;
}

// Load shape[k] (axisIdx 1) or stride[k] (axisIdx 2) from a view descriptor.
static ValueId buchar_view_axis(Context& C, const ::bucle::sem::Type* viewTy,
                                ValueId viewAddr, unsigned field, long long k) {
  ::bucle::bir::Type* birTy = sem_to_bir(C, viewTy);
  ValueId vecPtr = C.B.gep_struct(birTy, viewAddr, field);
  ValueId slot = C.B.gep(C.B.typeI64(), vecPtr, C.B.const_i64(k));
  return C.B.load_ty(C.B.typeI64(), slot);
}

static ValueId buchar_view_data(Context& C, const ::bucle::sem::Type* viewTy,
                                ValueId viewAddr) {
  ::bucle::bir::Type* birTy = sem_to_bir(C, viewTy);
  const ::bucle::sem::Type* elemSemTy =
      viewTy->params.empty() ? nullptr : viewTy->params[0];
  // BUCHAR/1-23: a view's strides are in ELEMENTS, so the type this pointer is
  // GEP'd with is the element's storage width, not the width its value travels
  // in. Every view address helper below reads this same type for that reason.
  ::bucle::bir::Type* elemBir =
      elemSemTy ? sem_to_bir_inline(C, elemSemTy) : C.B.typeI8();
  return C.B.load_ty(C.B.typePtr(elemBir), C.B.gep_struct(birTy, viewAddr, 0));
}

// Total element count of a view: product(shape).
static ValueId buchar_view_length(Context& C, const ::bucle::sem::Type* viewTy,
                                  ValueId viewAddr) {
  const long long rank = buchar_view_rank(viewTy);
  ValueId total = buchar_view_axis(C, viewTy, viewAddr, 1, 0);
  for (long long k = 1; k < rank; ++k)
    total = C.B.mul_i64(total, buchar_view_axis(C, viewTy, viewAddr, 1, k));
  return total;
}

// Element address inside a view: data + Sum idx[k] * stride[k].
static ValueId buchar_view_elem_addr(Context& C, const ::bucle::sem::Type* viewTy,
                                     ValueId viewAddr,
                                     const std::vector<ValueId>& idx) {
  const ::bucle::sem::Type* elemSemTy =
      viewTy->params.empty() ? nullptr : viewTy->params[0];
  ::bucle::bir::Type* elemBir =
      elemSemTy ? sem_to_bir_inline(C, elemSemTy) : C.B.typeI8();
  ValueId data = buchar_view_data(C, viewTy, viewAddr);
  ValueId flat = kNoValue;
  for (std::size_t k = 0; k < idx.size(); ++k) {
    ValueId term = C.B.mul_i64(idx[k],
        buchar_view_axis(C, viewTy, viewAddr, 2, static_cast<long long>(k)));
    flat = (flat == kNoValue) ? term : C.B.add_i64(flat, term);
  }
  if (flat == kNoValue) flat = C.B.const_i64(0);
  return C.B.gep(elemBir, data, flat);
}

// Element address for a *flat* iteration index into a view. A view is generally
// non-contiguous, so the flat index must be decomposed row-major over `shape`
// and re-composed against `stride`:
//   rem = flat;  for k = rank-1 .. 0: off += (rem % shape[k]) * stride[k];
//                                     rem /= shape[k]
// Rank 1 degenerates to `flat * stride[0]`, which is still not `flat` alone —
// a rank-1 view of a column has a stride greater than one.
static ValueId buchar_view_flat_elem_addr(Context& C,
                                          const ::bucle::sem::Type* viewTy,
                                          ValueId viewAddr, ValueId flatIdx) {
  const ::bucle::sem::Type* elemSemTy =
      viewTy->params.empty() ? nullptr : viewTy->params[0];
  ::bucle::bir::Type* elemBir =
      elemSemTy ? sem_to_bir_inline(C, elemSemTy) : C.B.typeI8();
  const long long rank = buchar_view_rank(viewTy);
  ValueId data = buchar_view_data(C, viewTy, viewAddr);
  if (rank == 1) {
    ValueId off = C.B.mul_i64(flatIdx, buchar_view_axis(C, viewTy, viewAddr, 2, 0));
    return C.B.gep(elemBir, data, off);
  }
  ValueId rem = flatIdx;
  ValueId off = C.B.const_i64(0);
  for (long long k = rank - 1; k >= 0; --k) {
    ValueId ext = buchar_view_axis(C, viewTy, viewAddr, 1, k);
    ValueId coord = C.B.srem_i64(rem, ext);
    off = C.B.add_i64(off,
        C.B.mul_i64(coord, buchar_view_axis(C, viewTy, viewAddr, 2, k)));
    if (k > 0) rem = C.B.sdiv_i64(rem, ext);
  }
  return C.B.gep(elemBir, data, off);
}

// Per-axis extent of a slice *source*: a compile-time constant for a static
// array, a runtime `buchar_dynarray_dimension` read for a dynarray. Tier B: the
// accessor name is the one the language already supplies for dynarray addressing.
static ValueId buchar_source_extent(Context& C, const ::bucle::sem::Type* srcTy,
                                    ValueId dynColl, long long axis) {
  auto* i64Ty = C.B.typeI64();
  if (srcTy->kind == ::bucle::sem::TypeKind::StaticArray) {
    const long long d =
        (axis < static_cast<long long>(srcTy->arrayDims.size()))
            ? srcTy->arrayDims[static_cast<std::size_t>(axis)] : 0;
    return C.B.const_i64(d);
  }
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  return dynarray_rt_call(C, "buchar_dynarray_dimension", i64Ty,
                          {ptrTy, i64Ty}, {dynColl, C.B.const_i64(axis)});
}

// BUCHAR/5-11E: bind the `at <idx-list>` index coordinates from the flat
// iteration index. Rank 1 stores the flat index directly; rank > 1 decomposes it
// row-major using compile-time extents (static array) or runtime extents
// (dynarray, via buchar_dynarray_dimension), matching the subscript stride
// convention flat = ((i0*d1 + i1)*d2 + i2)...  Slots that are kNoValue (a missing
// symbol) are skipped.
static void buchar_bind_foreach_indices(
    Context& C, const ::bucle::sem::Type* collTy, ValueId dynColl,
    ValueId flatIdx, const std::vector<ValueId>& idxSlots) {
  const std::size_t rank = idxSlots.size();
  if (rank == 0) return;
  auto* i64Ty = C.B.typeI64();
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  auto store = [&](std::size_t k, ValueId v) {
    if (idxSlots[k] != kNoValue) C.B.store_ty(i64Ty, idxSlots[k], v);
  };
  if (rank == 1) { store(0, flatIdx); return; }

  std::vector<ValueId> dims(rank, kNoValue);
  if (collTy && collTy->kind == ::bucle::sem::TypeKind::StaticArray) {
    for (std::size_t k = 0; k < rank; ++k) {
      long long d = (k < collTy->arrayDims.size()) ? collTy->arrayDims[k] : 1;
      dims[k] = C.B.const_i64(d);
    }
  } else if (collTy && collTy->kind == ::bucle::sem::TypeKind::DynArray) {
    if (dynColl == kNoValue) return;
    for (std::size_t k = 0; k < rank; ++k)
      dims[k] = dynarray_rt_call(C, "buchar_dynarray_dimension", i64Ty,
                                 {ptrTy, i64Ty},
                                 {dynColl, C.B.const_i64((long long)k)});
  } else {
    store(0, flatIdx);
    return;
  }

  // strides[k] = product(dims[k+1 .. rank-1]); strides[rank-1] = 1.
  std::vector<ValueId> strides(rank, kNoValue);
  strides[rank - 1] = C.B.const_i64(1);
  for (std::size_t k = rank - 1; k-- > 0; )
    strides[k] = C.B.mul_i64(strides[k + 1], dims[k + 1]);

  for (std::size_t k = 0; k < rank; ++k) {
    ValueId q = C.B.sdiv_i64(flatIdx, strides[k]);
    store(k, (k == 0) ? q : C.B.srem_i64(q, dims[k]));
  }
}

// ── BUCHAR/6-3: loop-entry dynarray header hoisting (DG-6-3) ────────────────
//
// `a[i]` addresses through the header - store pointer, extents, element size -
// and an element store may alias any of it, so inside a loop every access read
// the header again after every store, and kept a bounds check LLVM could not
// fold. A loop whose header CANNOT change instead reads it once, on entry, and
// its accesses take buchar_dynarray_atK, which reads no memory.
//
// "Cannot change" is decided here from the loop's own syntax, and every rule
// answers "change possible" when unsure, which costs only the old code:
//
//   - every node is of a kind known to touch no header; anything else - a `ref`,
//     a `with`, a constructor, an operator form this list does not name - makes
//     the loop unstable;
//   - a call is a builtin whose every argument is header-inert (below). A user
//     function cannot be allowed at all: a by-value dynarray argument SHARES
//     the caller's handle, so the callee can resize it, and it can reach any
//     global without being handed anything;
//   - a method call is `.dimensions`, the one that only reads;
//   - an assignment writes a header-inert target. A whole-dynarray assignment
//     replaces the variable's handle, and a hoisted one would then be stale.
//
// A hoisted array is a plain name, declared outside the loop, holding a dynarray
// of the rank its subscripts use. Its values are emitted where the loop
// statement starts, which dominates every block of the loop.

// A value of this kind holds no collection, so writing one, or handing one to a
// builtin, cannot reach a dynarray header.
static bool buchar_header_inert_type(const ::bucle::sem::Type* ty) {
  if (!ty) return false;
  switch (ty->kind) {
    case ::bucle::sem::TypeKind::Integer:
    case ::bucle::sem::TypeKind::Real:
    case ::bucle::sem::TypeKind::Boolean:
    case ::bucle::sem::TypeKind::String:
    case ::bucle::sem::TypeKind::FixedString:
    case ::bucle::sem::TypeKind::Enum:
    case ::bucle::sem::TypeKind::Char:
    case ::bucle::sem::TypeKind::Byte:
    case ::bucle::sem::TypeKind::Shortint:
    case ::bucle::sem::TypeKind::Word:
    case ::bucle::sem::TypeKind::Longword:
    case ::bucle::sem::TypeKind::Subrange:
    case ::bucle::sem::TypeKind::PhysicalQuantity:
    case ::bucle::sem::TypeKind::Complex:
      return true;
    default:
      return false;
  }
}

static const ::bucle::sem::Type* buchar_node_sem_type(
    const Context& C, const ::bucle::ast::BaseASTNode* node) {
  if (const auto* ty = resolved_type(C, node)) return ty;
  const auto* sym = resolved_symbol(C, node);
  return sym ? sym->declaredType : nullptr;
}

// The dynarray symbol `a` of a subscript `a[i, ...]` written on a plain name,
// with a `ref` parameter's type unwrapped to its referent; null otherwise.
static const ::bucle::sem::Symbol* buchar_subscripted_dynarray(
    const Context& C, const ::bucle::ast::BaseASTNode* objNode,
    std::size_t rank) {
  if (!objNode || !node_type_is(*objNode, "IdentifierASTNode")) return nullptr;
  const auto* sym = resolved_symbol(C, objNode);
  if (!sym || !sym->declaredType) return nullptr;
  const ::bucle::sem::Type* ty = sym->declaredType;
  if (ty->kind == ::bucle::sem::TypeKind::Reference && !ty->params.empty())
    ty = ty->params[0];
  if (!ty || ty->kind != ::bucle::sem::TypeKind::DynArray) return nullptr;
  if (rank < 1 || rank > 4 || static_cast<long long>(rank) != ty->dynArrayRank)
    return nullptr;
  return sym;
}

namespace {

struct LoopHeaderScan : ::bucle::ast::BaseASTNode::IVisitor {
  using Action = ::bucle::ast::BaseASTNode::VisitCtl::Action;
  const Context* C = nullptr;
  bool stable = true;
  std::unordered_set<const ::bucle::ast::BaseASTNode*> inside;
  std::unordered_set<const ::bucle::sem::Symbol*> boundInside;
  // First subscripted name per symbol, in source order, with its rank.
  std::vector<std::pair<const ::bucle::ast::BaseASTNode*, std::size_t>> names;
  std::unordered_set<const ::bucle::sem::Symbol*> seen;

  Action unstable() {
    stable = false;
    return ::bucle::ast::BaseASTNode::VisitCtl::Stop;
  }

  // BUCHAR/6-13: `l.append(x)` on a `list` writes the list and nothing else,
  // and an argument that holds no collection is copied in without touching
  // one - the rule a builtin call meets below. The receiver and the argument
  // are walked as operands.
  bool list_append_inert(const ::bucle::ast::BaseASTNode& n) const {
    const auto* recvTy = buchar_node_sem_type(*C, child_field(n, "OBJECT"));
    if (!recvTy || recvTy->kind != ::bucle::sem::TypeKind::List) return false;
    for (const auto* arg : collect_sequence_items(child_field(n, "ARGS")))
      if (!buchar_header_inert_type(buchar_node_sem_type(*C, arg)))
        return false;
    return true;
  }

  Action pre(const ::bucle::ast::BaseASTNode& n, int) override {
    using VisitCtl = ::bucle::ast::BaseASTNode::VisitCtl;
    inside.insert(&n);
    static const char* const kInert[] = {
        "SequenceItemASTNode", "NumberLiteralASTNode", "StringLiteralASTNode",
        "CharLiteralASTNode",  "BoolLiteralASTNode",   "IdentifierASTNode",
        "UnaryOpASTNode",      "BinaryOpASTNode",      "ArgItemASTNode",
        "ArrayLiteralASTNode", "IfASTNode",            "WhileASTNode",
        "StmtItemASTNode",     "LoopControlASTNode",   "ReturnASTNode",
        "MatchASTNode",        "CaseItemASTNode",      "LetValueDeclASTNode",
        "VarValueDeclASTNode"};
    for (const char* kind : kInert)
      if (node_type_is(n, kind)) return VisitCtl::Continue;
    // A type spelling evaluates nothing but its extent expressions, which a
    // declaration lowers and which this walk would see as ordinary operands -
    // but it holds none a loop could hoist through, so it is skipped whole.
    if (node_type_is(n, "TypeASTNode")) return VisitCtl::SkipChildren;
    // A type written by name - an enum, a record, an alias, a dimension - and a
    // declaration's `in` source unit parse as a dimension expression. Semantics
    // resolves it and lowering emits nothing for it, so it is a type spelling
    // too (BUCHAR/6-10).
    static const char* const kDimSpelling[] = {
        "DimNameASTNode", "DimBinaryOpASTNode", "DimUnaryOpASTNode",
        "DimPowerASTNode", "DimNumberASTNode"};
    for (const char* kind : kDimSpelling)
      if (node_type_is(n, kind)) return VisitCtl::SkipChildren;

    if (node_type_is(n, "ForASTNode")) {
      // The loop variable and `at` locators are rebound every iteration.
      if (const auto* s = resolved_symbol(*C, child_field(n, "NAME")))
        boundInside.insert(s);
      for (const auto* item : collect_sequence_items(child_field(n, "INDICES")))
        if (const auto* s = resolved_symbol(*C, item)) boundInside.insert(s);
      return VisitCtl::Continue;
    }
    if (node_type_is(n, "SubscriptASTNode")) {
      const auto* obj = child_field(n, "OBJECT");
      const std::size_t rank =
          collect_sequence_items(child_field(n, "INDICES")).size();
      const auto* sym = buchar_subscripted_dynarray(*C, obj, rank);
      if (sym && seen.insert(sym).second) names.emplace_back(obj, rank);
      return VisitCtl::Continue;
    }
    if (node_type_is(n, "AssignmentASTNode")
        || node_type_is(n, "AugAssignASTNode")) {
      if (!buchar_header_inert_type(
              buchar_node_sem_type(*C, child_field(n, "TARGET"))))
        return unstable();
      return VisitCtl::Continue;
    }
    if (node_type_is(n, "CallASTNode")) {
      const auto* callee = child_field(n, "CALLEE");
      const auto* sym = resolved_symbol(*C, callee);
      std::string name;
      if (callee) callee->getFieldStr("name", name);
      const bool builtin = sym ? sym->kind == ::bucle::sem::SymbolKind::Builtin
                               : name == "range";
      if (!builtin) return unstable();
      for (const auto* arg : collect_sequence_items(child_field(n, "ARGS")))
        if (!buchar_header_inert_type(buchar_node_sem_type(*C, arg)))
          return unstable();
      return VisitCtl::Continue;
    }
    if (node_type_is(n, "MemberExprASTNode")) {
      std::string bracket, member;
      n.getFieldStr("bracket_kind", bracket);
      n.getFieldStr("member_name", member);
      if (bracket == "()" && member == "append")
        return list_append_inert(n) ? VisitCtl::Continue : unstable();
      if (bracket == "()" && member != "dimensions") return unstable();
      return VisitCtl::Continue;
    }
    return unstable();
  }
};

} // namespace

// Whether nothing in `node` can change any dynarray header.
static bool buchar_header_stable(const Context& C,
                                 const ::bucle::ast::BaseASTNode& node) {
  LoopHeaderScan scan;
  scan.C = &C;
  node.traverse(scan);
  return scan.stable;
}

// ── BUCHAR/6-6: extent facts and in-range accesses (DG-6-6-A) ───────────────
//
// 6-3's hoisted extent is a header read on loop entry. When an opaque call ran
// before it - `new_shaped`, creating the very result the loop fills - LLVM
// cannot equate that read with the value the source already holds, so every
// `i < extent` survived a loop over `range(n)`, and a checked store in each arm
// of an `if` kept the arms from becoming a select. Lowering states the equality
// itself, two ways:
//
//   - a hoisted axis whose extent is known to equal a local `let` or a
//     constant uses that value instead of reading the header. LLVM then folds
//     the check wherever the loop bound or a guard such as `if i < nb:`
//     proves it;
//   - an access whose every index is the variable of an enclosing
//     `for v in range(E)`, with E provably bounding that axis, is addressed
//     with no check at all. Only this covers `dynarray[int, n + 1]` over
//     `range(n)`: BUCHAR integers wrap, so nothing lets LLVM prove n < n + 1.
//
// A fact comes from a statement that dominates the loop and is carried forward
// only past statements the 6-3 allowlist calls stable (lower_list_stmt). Every
// rule answers "unknown" when unsure, which costs only the old check.

// The value of a decimal integer literal. At most 18 digits, so it fits.
static bool buchar_int_literal(const ::bucle::ast::BaseASTNode* node,
                               long long& out) {
  if (!node || !node_type_is(*node, "NumberLiteralASTNode")) return false;
  std::string text;
  if (!node->getFieldStr("text", text) || text.empty() || text.size() > 18)
    return false;
  long long value = 0;
  for (char c : text) {
    if (c < '0' || c > '9') return false;
    value = value * 10 + (c - '0');
  }
  out = value;
  return true;
}

// The symbol of a name that is a local `int` let: bound once per execution of
// its declaration and never assigned, so a read anywhere in its scope answers
// what the declaration stored. A plain parameter has the same property since
// BUCHAR/1-53 but is not admitted; DG-6-6-A names lets.
static const ::bucle::sem::Symbol* buchar_local_int_let(
    const Context& C, const ::bucle::ast::BaseASTNode* node) {
  if (!node || !node_type_is(*node, "IdentifierASTNode")) return nullptr;
  const auto* sym = resolved_symbol(C, node);
  return sym && C.intLets.count(sym) ? sym : nullptr;
}

static bool buchar_extent_op(const ::bucle::ast::BaseASTNode& node,
                             std::string& op) {
  if (!node_type_is(node, "BinaryOpASTNode")) return false;
  node.getFieldStr("op", op);
  return op == "+" || op == "-" || op == "*";
}

// A pure extent expression: integer literals and local `int` lets under `+`,
// `-` and `*`. It has one value wherever its names are in scope.
static bool buchar_pure_extent(const Context& C,
                               const ::bucle::ast::BaseASTNode* node) {
  long long literal = 0;
  if (buchar_int_literal(node, literal) || buchar_local_int_let(C, node))
    return true;
  std::string op;
  if (!node || !buchar_extent_op(*node, op)) return false;
  return buchar_pure_extent(C, child_field(*node, "LHS"))
      && buchar_pure_extent(C, child_field(*node, "RHS"));
}

// Two pure extent expressions spelled alike, name for name.
static bool buchar_same_extent(const Context& C,
                               const ::bucle::ast::BaseASTNode* a,
                               const ::bucle::ast::BaseASTNode* b) {
  if (!a || !b) return false;
  long long la = 0, lb = 0;
  if (buchar_int_literal(a, la)) return buchar_int_literal(b, lb) && la == lb;
  if (const auto* let = buchar_local_int_let(C, a))
    return buchar_local_int_let(C, b) == let;
  std::string opA, opB;
  if (!buchar_extent_op(*a, opA) || !buchar_extent_op(*b, opB) || opA != opB)
    return false;
  return buchar_same_extent(C, child_field(*a, "LHS"), child_field(*b, "LHS"))
      && buchar_same_extent(C, child_field(*a, "RHS"), child_field(*b, "RHS"));
}

// The dynarray a plain name holds, with a `ref` parameter unwrapped; null for
// anything else.
static const ::bucle::sem::Type* buchar_named_dynarray_type(
    const ::bucle::sem::Symbol* sym) {
  const ::bucle::sem::Type* ty = sym ? sym->declaredType : nullptr;
  if (ty && ty->kind == ::bucle::sem::TypeKind::Reference && !ty->params.empty())
    ty = ty->params[0];
  return ty && ty->kind == ::bucle::sem::TypeKind::DynArray ? ty : nullptr;
}

// `x.dimensions(axis)` read off the dynarray `array` by name.
static bool buchar_dimensions_of(const Context& C,
                                 const ::bucle::ast::BaseASTNode* node,
                                 const ::bucle::sem::Symbol* array,
                                 std::size_t axis) {
  if (!node || !node_type_is(*node, "MemberExprASTNode")) return false;
  std::string bracket, member;
  node->getFieldStr("bracket_kind", bracket);
  node->getFieldStr("member_name", member);
  if (bracket != "()" || member != "dimensions") return false;
  const auto* obj = child_field(*node, "OBJECT");
  if (!obj || !node_type_is(*obj, "IdentifierASTNode")
      || resolved_symbol(C, obj) != array)
    return false;
  const auto args = collect_sequence_items(child_field(*node, "ARGS"));
  long long k = 0;
  return args.size() == 1 && buchar_int_literal(args[0], k)
      && k == static_cast<long long>(axis);
}

// Record what `stmt`, just lowered, establishes about an extent:
//   - `let n: int = x.dimensions(k)` - axis k of x is n;
//   - a dynarray declaration with no initializer - each axis is its declared
//     extent, a compile-time constant or a pure expression. impl_dynarray_
//     default_alloc creates it at exactly those, and takes the runtime ones
//     only when every runtime extent lowered, so a fact needs the same.
// Only arrays with a slot here are recorded, since only those are hoisted.
static void buchar_note_extent_facts(Context& C,
                                     const ::bucle::ast::BaseASTNode& stmt) {
  if (!C.S || !C.currentFn) return;
  const bool isLet = node_type_is(stmt, "LetValueDeclASTNode");
  if (!isLet && !node_type_is(stmt, "VarValueDeclASTNode")) return;
  const auto* sym = resolved_symbol(C, child_field(stmt, "NAME"));
  if (!sym || !C.slots.count(sym)) return;
  const auto* valNode = child_field(stmt, "VALUE");
  const bool intLet = isLet && !sym->isMutable && sym->declaredType
      && sym->declaredType->kind == ::bucle::sem::TypeKind::Integer;
  if (intLet) C.intLets.insert(sym);

  Context::ExtentFact fact;
  fact.fn = C.currentFn;
  if (valNode) {
    if (!intLet || !node_type_is(*valNode, "MemberExprASTNode")) return;
    const auto* array = resolved_symbol(C, child_field(*valNode, "OBJECT"));
    const auto* arrTy = buchar_named_dynarray_type(array);
    if (!arrTy || !C.slots.count(array)) return;
    for (long long k = 0; k < arrTy->dynArrayRank; ++k) {
      if (!buchar_dimensions_of(C, valNode, array, static_cast<std::size_t>(k)))
        continue;
      fact.array = array;
      fact.axis = static_cast<std::size_t>(k);
      fact.let = sym;
      C.extentFacts.push_back(fact);
    }
    return;
  }

  const auto* typeNode = child_field(stmt, "TYPE");
  const ::bucle::sem::Type* semType = resolved_type(C, typeNode);
  if (!semType) semType = sym->declaredType;
  if (!semType || semType->kind != ::bucle::sem::TypeKind::DynArray
      || semType->dynArrayRank < 1
      || static_cast<long long>(semType->arrayDims.size())
             != semType->dynArrayRank)
    return;
  std::vector<const ::bucle::ast::BaseASTNode*> items;
  if (typeNode) items = collect_sequence_items(child_field(*typeNode, "DIMS"));
  bool runtimeLowered = items.size() == semType->arrayDims.size();
  for (std::size_t k = 0; runtimeLowered && k < items.size(); ++k) {
    if (semType->arrayDims[k] >= 0) continue;
    auto vit = C.val.find(items[k]);
    runtimeLowered = vit != C.val.end() && vit->second != kNoValue;
  }
  fact.array = sym;
  for (std::size_t k = 0; k < semType->arrayDims.size(); ++k) {
    fact.axis = k;
    fact.isConstant = semType->arrayDims[k] >= 0;
    fact.constant = semType->arrayDims[k];
    fact.expr = nullptr;
    if (!fact.isConstant) {
      if (!runtimeLowered || !buchar_pure_extent(C, items[k])) continue;
      fact.expr = items[k];
    }
    C.extentFacts.push_back(fact);
  }
}

// The latest fact about axis `axis` of `array` holding here, or one with a null
// `array`.
static Context::ExtentFact buchar_extent_fact(const Context& C,
                                              const ::bucle::sem::Symbol* array,
                                              std::size_t axis) {
  for (auto it = C.extentFacts.rbegin(); it != C.extentFacts.rend(); ++it)
    if (it->fn == C.currentFn && it->array == array && it->axis == axis)
      return *it;
  return {};
}

// The value an extent fact names, when it is a single local let or a constant;
// kNoValue for an expression, which only an in-range proof can use.
static ValueId buchar_extent_fact_value(Context& C,
                                        const Context::ExtentFact& fact) {
  if (!fact.array) return kNoValue;
  if (fact.isConstant) return C.B.const_i64(fact.constant);
  long long literal = 0;
  if (fact.expr && buchar_int_literal(fact.expr, literal))
    return C.B.const_i64(literal);
  const auto* let = fact.let ? fact.let : buchar_local_int_let(C, fact.expr);
  if (!let) return kNoValue;
  auto* slotTy = sem_to_bir_storage(C, let->declaredType);
  if (!slotTy || slotTy->kind != ::bucle::bir::TypeKind::I || slotTy->bits != 64)
    return kNoValue;
  return C.B.load_ty(slotTy, C.slots.at(let));
}

// Whether every value of a loop variable bounded by `upper` - which lies in
// [0, upper) - indexes axis `axis` of `array` in range, given what its extent
// is known to equal.
static bool buchar_extent_bounds(const Context& C,
                                 const Context::ExtentFact& fact,
                                 const ::bucle::sem::Symbol* array,
                                 std::size_t axis, std::size_t rank,
                                 const ::bucle::ast::BaseASTNode* upper) {
  if (buchar_dimensions_of(C, upper, array, axis)) return true;
  if (!fact.array) return false;
  long long literal = 0;
  if (fact.isConstant)
    return buchar_int_literal(upper, literal) && literal <= fact.constant;
  if (fact.let) return buchar_local_int_let(C, upper) == fact.let;
  if (buchar_same_extent(C, fact.expr, upper)) return true;
  // extent == upper + c, c >= 0. A rank-1 extent is never negative - creation
  // and resize both refuse one - so the sum did not wrap, and upper <= extent.
  std::string op;
  if (rank != 1 || !buchar_extent_op(*fact.expr, op) || op != "+") return false;
  const auto* lhs = child_field(*fact.expr, "LHS");
  const auto* rhs = child_field(*fact.expr, "RHS");
  return (buchar_int_literal(rhs, literal) && buchar_same_extent(C, lhs, upper))
      || (buchar_int_literal(lhs, literal) && buchar_same_extent(C, rhs, upper));
}

// Whether `array[idxItems...]`, hoisted as `h` in frame `frame`, is in range on
// every axis by construction: each index is the variable of a `for v in
// range(E)` that runs inside the frame - so the extent is the one `h` holds -
// and E bounds that axis.
static bool buchar_access_in_range(
    const Context& C, const Context::HoistedDynArray& h, std::size_t frame,
    const ::bucle::sem::Symbol* array,
    const std::vector<const ::bucle::ast::BaseASTNode*>& idxItems) {
  if (idxItems.size() != h.known.size()) return false;
  for (std::size_t k = 0; k < idxItems.size(); ++k) {
    const auto* idx = idxItems[k];
    if (!idx || !node_type_is(*idx, "IdentifierASTNode")) return false;
    const auto* var = resolved_symbol(C, idx);
    const Context::RangeLoop* loop = nullptr;
    for (auto it = C.rangeLoops.rbegin(); it != C.rangeLoops.rend(); ++it)
      if (it->var == var) { loop = &*it; break; }
    if (!var || !loop || loop->hoistDepth <= frame) return false;
    if (!buchar_extent_bounds(C, h.known[k], array, k, idxItems.size(),
                              loop->upper))
      return false;
  }
  return true;
}

// Hoist the header of every dynarray `loop` subscripts, when nothing in `loop`
// can change one. True when a frame was pushed onto C.hoistedDynArrays.
static bool buchar_hoist_loop_dynarrays(Context& C,
                                        const ::bucle::ast::BaseASTNode& loop) {
  if (!C.S || !C.currentFn) return false;
  LoopHeaderScan scan;
  scan.C = &C;
  loop.traverse(scan);
  if (!scan.stable || scan.names.empty()) return false;

  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  auto* i64Ty = C.B.typeI64();
  std::unordered_map<const ::bucle::sem::Symbol*, Context::HoistedDynArray> frame;
  for (const auto& [obj, rank] : scan.names) {
    const auto* sym = resolved_symbol(C, obj);
    if (!sym || scan.boundInside.count(sym) || !C.slots.count(sym)) continue;
    if (sym->declNode && scan.inside.count(sym->declNode)) continue;
    bool enclosing = false;
    for (const auto& outer : C.hoistedDynArrays)
      if (outer.count(sym)) enclosing = true;
    if (enclosing) continue;   // an enclosing loop's values already dominate
    ValueId arr = load_dynarray_ptr(C, obj);
    if (arr == kNoValue) continue;
    Context::HoistedDynArray h;
    h.fn = C.currentFn;
    h.data = dynarray_rt_call(C, "buchar_dynarray_data", ptrTy, {ptrTy}, {arr});
    // BUCHAR/6-6: an axis whose extent is known to equal a let or a constant
    // takes that value, which LLVM can relate to the loop bound; the rest read
    // the header.
    for (std::size_t k = 0; k < rank; ++k) {
      h.known.push_back(buchar_extent_fact(C, sym, k));
      ValueId extent = buchar_extent_fact_value(C, h.known.back());
      if (extent == kNoValue)
        extent = dynarray_rt_call(
            C, "buchar_dynarray_dimension_or", i64Ty, {ptrTy, i64Ty, i64Ty},
            {arr, C.B.const_i64(static_cast<long long>(k)), C.B.const_i64(0)});
      h.extents.push_back(extent);
    }
    frame.emplace(sym, std::move(h));
  }
  if (frame.empty()) return false;
  C.hoistedDynArrays.push_back(std::move(frame));
  return true;
}

// The hoisted header of the rank-`rank` dynarray `objNode` names, if a loop
// being lowered in the current function hoisted it, with the index of the frame
// that holds it in `frameOut`.
static const Context::HoistedDynArray* buchar_hoisted_dynarray(
    const Context& C, const ::bucle::ast::BaseASTNode* objNode,
    std::size_t rank, std::size_t* frameOut = nullptr) {
  if (C.hoistedDynArrays.empty()) return nullptr;
  const auto* sym = buchar_subscripted_dynarray(C, objNode, rank);
  if (!sym) return nullptr;
  for (std::size_t f = C.hoistedDynArrays.size(); f-- > 0; ) {
    auto hit = C.hoistedDynArrays[f].find(sym);
    if (hit != C.hoistedDynArrays[f].end() && hit->second.fn == C.currentFn) {
      if (frameOut) *frameOut = f;
      return &hit->second;
    }
  }
  return nullptr;
}

// The hoist frame of one loop statement, popped when its lowering returns.
namespace {
struct LoopHoistFrame {
  Context& C;
  const bool pushed;
  LoopHoistFrame(Context& ctx, const ::bucle::ast::BaseASTNode& loop)
      : C(ctx), pushed(buchar_hoist_loop_dynarrays(ctx, loop)) {}
  ~LoopHoistFrame() {
    if (pushed) C.hoistedDynArrays.pop_back();
  }
  LoopHoistFrame(const LoopHoistFrame&) = delete;
  LoopHoistFrame& operator=(const LoopHoistFrame&) = delete;
};
} // namespace

// BUCHAR/6-6: a `for v in range(upper)` or `range(lo, upper)` with a literal
// lo >= 0, recorded in C.rangeLoops while its lowering runs. impl_lower_for_range
// counts v up from lo while v < upper, and a `borrow` loop variable cannot be
// assigned, so v lies in [0, upper) in the body. Any other shape records nothing.
namespace {
struct RangeLoopScope {
  Context& C;
  bool pushed = false;
  RangeLoopScope(Context& ctx, const ::bucle::ast::BaseASTNode& loop,
                 const std::string& varField,
                 const ::bucle::ast::BaseASTNode* rangeNode)
      : C(ctx) {
    std::string mutability, callee;
    loop.getFieldStr("mutability", mutability);
    if (mutability != "borrow" || child_field(loop, "INDICES") || !rangeNode
        || !node_type_is(*rangeNode, "CallASTNode"))
      return;
    const auto* calleeNode = child_field(*rangeNode, "CALLEE");
    if (calleeNode) calleeNode->getFieldStr("name", callee);
    const auto* calleeSym = resolved_symbol(C, calleeNode);
    if (callee != "range"
        || (calleeSym && calleeSym->kind != ::bucle::sem::SymbolKind::Builtin))
      return;
    const auto args = collect_sequence_items(child_field(*rangeNode, "ARGS"));
    long long lo = 0;
    if (args.empty() || args.size() > 2
        || (args.size() == 2 && !buchar_int_literal(args[0], lo)))
      return;
    const auto* var = resolved_symbol(C, child_field(loop, varField));
    if (!var) return;
    C.rangeLoops.push_back({var, args.back(), C.hoistedDynArrays.size()});
    pushed = true;
  }
  ~RangeLoopScope() {
    if (pushed) C.rangeLoops.pop_back();
  }
  RangeLoopScope(const RangeLoopScope&) = delete;
  RangeLoopScope& operator=(const RangeLoopScope&) = delete;
};
} // namespace

// WhileASTNode (BUCHAR/6-3): the core loop, inside this language's hoist frame.
void impl_buchar_lower_while(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& conditionField,
    const std::string& bodyField) {
  const LoopHoistFrame hoist(C, node);
  ::bucle::lower::ops::impl_lower_while(C, node, conditionField, bodyField);
}

void impl_buchar_lower_for_in(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& varField,
    const std::string& rangeField,
    const std::string& bodyField) {
  if (!C.S || !C.currentFn) return;
  const LoopHoistFrame hoist(C, node);

  const ::bucle::ast::BaseASTNode* rangeNode = child_field(node, rangeField);
  const ::bucle::sem::IterationInfo* info = nullptr;
  auto fit = C.S->iterationInfo.find(&node);
  if (fit != C.S->iterationInfo.end()) info = &fit->second;
  if (!info && rangeNode) {
    auto rit = C.S->iterationInfo.find(rangeNode);
    if (rit != C.S->iterationInfo.end()) info = &rit->second;
  }
  if (!info || info->kind == ::bucle::sem::IterationKind::IntegerRange) {
    const RangeLoopScope range(C, node, varField, rangeNode);
    ::bucle::lower::ops::impl_lower_for_range(C, node, varField, rangeField, bodyField);
    return;
  }

  const auto* varNode = child_field(node, varField);
  const ::bucle::sem::Symbol* varSym = nullptr;
  auto vsit = C.S->resolvedSymbol.find(varNode);
  if (vsit != C.S->resolvedSymbol.end()) varSym = vsit->second;
  if (!varSym || !info->collectionType || !info->elementType) return;

  const auto* sourceNode = rangeNode;
  const auto* collTy = info->collectionType;
  const auto* elemTy = info->elementType;

  // 1-11/R1: iterating an rvalue collection (`for x in make_list():`) produces an
  // ARC temporary the whole loop reads. It needs no special handling: the
  // collection is not a control-flow test, so it is never marked for root release
  // and its temporaries stay in the statement frame, freed after the loop. Only
  // the `where` predicate below is marked, because that one is per-iteration.
  auto* i64Ty = C.B.typeI64();
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  // BUCHAR/1-23: storage width. This types the static-array element GEP, the
  // element variable's own slot, and the element read/write below — every one of
  // them a layout question, and every one of them wrong at the 64-bit value type
  // for a narrow element.
  ::bucle::bir::Type* elemBirTy = sem_to_bir_inline(C, elemTy);

  struct SavedSlot {
    bool had = false;
    ValueId value = kNoValue;
  } savedSlot;
  auto oldSlotIt = C.slots.find(varSym);
  if (oldSlotIt != C.slots.end()) {
    savedSlot.had = true;
    savedSlot.value = oldSlotIt->second;
  }

  // BUCHAR/5-11E: gather the `at <idx-list>` index symbols and give each a
  // hoisted i64 slot, saving any shadowed slot for restore after the body.
  std::vector<const ::bucle::sem::Symbol*> idxSyms;
  for (const auto* item : collect_sequence_items(child_field(node, "INDICES"))) {
    auto sit = C.S->resolvedSymbol.find(item);
    idxSyms.push_back(sit != C.S->resolvedSymbol.end() ? sit->second : nullptr);
  }
  std::vector<ValueId> idxSlots(idxSyms.size(), kNoValue);
  std::vector<SavedSlot> savedIdxSlots(idxSyms.size());
  for (std::size_t k = 0; k < idxSyms.size(); ++k) {
    if (!idxSyms[k]) continue;
    auto oit = C.slots.find(idxSyms[k]);
    if (oit != C.slots.end()) savedIdxSlots[k] = {true, oit->second};
    ::bucle::bir::Type* locatorBirTy = idxSyms[k]->declaredType
        ? sem_to_bir(C, idxSyms[k]->declaredType) : i64Ty;
    if (!locatorBirTy) locatorBirTy = i64Ty;
    idxSlots[k] = C.B.alloca_ty_hoisted(locatorBirTy,
                                        &C.currentFn->blocks.front(),
                                        C.allocaInsertIdx);
    C.slots[idxSyms[k]] = idxSlots[k];
  }

  ValueId bound = kNoValue;
  ValueId collection = kNoValue;
  ValueId staticBase = kNoValue;
  // 5-23: holds the view DESCRIPTOR address (not a raw data pointer) — a view
  // is strided, so element addresses need shape+stride, not just the base.
  ValueId viewBase = kNoValue;
  ValueId stringBase = kNoValue;
  bool usesBorrowedElementAddress = true;
  bool usesHashSetSlots = false;
  bool usesAssocSlots = false;
  bool usesSparseEntries = false;

  switch (collTy->kind) {
    case ::bucle::sem::TypeKind::StaticArray:
      staticBase = buchar_expr_addr_or_value(C, sourceNode, true);
      if (staticBase != kNoValue)
        bound = C.B.const_i64(buchar_static_array_element_count(collTy));
      break;
    case ::bucle::sem::TypeKind::DynArray:
      collection = load_dynarray_ptr(C, sourceNode);
      if (collection != kNoValue)
        bound = dynarray_rt_call(C, "buchar_dynarray_len", i64Ty, {ptrTy}, {collection});
      break;
    case ::bucle::sem::TypeKind::View: {
      // 5-23: iteration bound is product(shape); the descriptor address is kept so
      // each element address can be recomputed through the stride vector.
      viewBase = buchar_view_addr(C, sourceNode);
      if (viewBase != kNoValue)
        bound = buchar_view_length(C, collTy, viewBase);
      break;
    }
    case ::bucle::sem::TypeKind::List:
      collection = load_dynarray_ptr(C, sourceNode);
      if (collection != kNoValue)
        bound = dynarray_rt_call(C, "buchar_list_len", i64Ty, {ptrTy}, {collection});
      break;
    case ::bucle::sem::TypeKind::HashSet:
      collection = load_dynarray_ptr(C, sourceNode);
      if (collection != kNoValue) {
        bound = dynarray_rt_call(C, "buchar_set_capacity", i64Ty, {ptrTy}, {collection});
        usesHashSetSlots = true;
      }
      break;
    case ::bucle::sem::TypeKind::HashMap:
      collection = load_dynarray_ptr(C, sourceNode);
      if (collection != kNoValue) {
        bound = dynarray_rt_call(C, "buchar_assoc_capacity", i64Ty,
                                 {ptrTy}, {collection});
        usesAssocSlots = true;
      }
      break;
    case ::bucle::sem::TypeKind::SparseMatrix:
      collection = load_dynarray_ptr(C, sourceNode);
      if (collection != kNoValue) {
        bound = dynarray_rt_call(C, "buchar_sparsematrix_nnz", i64Ty,
                                 {ptrTy}, {collection});
        usesBorrowedElementAddress = false;
        usesSparseEntries = true;
      }
      break;
    case ::bucle::sem::TypeKind::String:
      stringBase = load_dynarray_ptr(C, sourceNode);
      if (stringBase != kNoValue) {
        bound = dynarray_rt_call(C, "bucle_string_arc_length", i64Ty, {ptrTy},
                                 {stringBase});
        usesBorrowedElementAddress = false;
      }
      break;
    case ::bucle::sem::TypeKind::FixedString:
      stringBase = buchar_expr_addr_or_value(C, sourceNode, true);
      if (stringBase != kNoValue) {
        bound = dynarray_rt_call(C, "bucle_fixed_string_length", i64Ty,
                                 {ptrTy}, {stringBase});
        usesBorrowedElementAddress = false;
      }
      break;
    default:
      ::bucle::lower::ops::impl_lower_for_range(C, node, varField, rangeField, bodyField);
      return;
  }
  if (bound == kNoValue) return;

  // BUCHAR/1-58 (DG-1-58-A): a borrowed source is read through a handle loaded
  // once, above, so the loop takes a reference of its own. Without it the body's
  // `y = ...` released the payload the next iteration read. The handle keeps its
  // value, because a retain returns its argument; only an rvalue source, which
  // the statement frame already owns, needs none.
  ValueId heldSource = kNoValue;
  if (::bucle::sem::helpers::isArcOwning(collTy)
      && arc_init_is_borrowed(C, sourceNode)) {
    heldSource = C.B.arc_retain(collTy->kind == ::bucle::sem::TypeKind::String
                                    ? stringBase : collection);
    C.heldLoopSources.push_back(heldSource);
  }

  ValueId indexSlot = C.B.alloca_ty_hoisted(i64Ty, &C.currentFn->blocks.front(),
                                            C.allocaInsertIdx);
  C.B.store_ty(i64Ty, indexSlot, C.B.const_i64(0));
  ValueId valueSlot = kNoValue;
  if (!usesBorrowedElementAddress) {
    valueSlot = C.B.alloca_ty_hoisted(elemBirTy, &C.currentFn->blocks.front(),
                                      C.allocaInsertIdx);
    C.slots[varSym] = valueSlot;
  }

  auto* preBB = C.B.BB;
  auto& headerBB = C.B.createBlock(*C.currentFn, C.freshLabel("foreach.header"));
  auto& probeBB = C.B.createBlock(*C.currentFn, C.freshLabel("foreach.probe"));
  auto& elementBB = C.B.createBlock(*C.currentFn, C.freshLabel("foreach.element"));
  auto& bodyBB = C.B.createBlock(*C.currentFn, C.freshLabel("foreach.body"));
  auto& stepBB = C.B.createBlock(*C.currentFn, C.freshLabel("foreach.step"));
  auto& exitBB = C.B.createBlock(*C.currentFn, C.freshLabel("foreach.exit"));

  C.B.positionAtEnd(preBB);
  if (!has_terminator(preBB)) C.B.br(headerBB.name);

  C.B.positionAtEnd(&headerBB);
  ValueId idx = C.B.load_ty(i64Ty, indexSlot);
  ValueId inRange = C.B.icmp_i64(ICmpPred::SLT, idx, bound);
  C.B.cond_br(inRange, probeBB.name, exitBB.name);

  C.B.positionAtEnd(&probeBB);
  if (usesHashSetSlots) {
    ValueId state = dynarray_rt_call(C, "buchar_set_slot_state", i64Ty,
                                     {ptrTy, i64Ty}, {collection, idx});
    ValueId occupied = C.B.icmp_i64(ICmpPred::EQ, state, C.B.const_i64(1));
    C.B.cond_br(occupied, elementBB.name, stepBB.name);
  } else if (usesAssocSlots) {
    ValueId state = dynarray_rt_call(C, "buchar_assoc_slot_state", i64Ty,
                                     {ptrTy, i64Ty}, {collection, idx});
    ValueId occupied = C.B.icmp_i64(ICmpPred::EQ, state, C.B.const_i64(1));
    C.B.cond_br(occupied, elementBB.name, stepBB.name);
  } else {
    C.B.br(elementBB.name);
  }

  C.B.positionAtEnd(&elementBB);
  ValueId elemAddr = kNoValue;
  ValueId elemVal = kNoValue;
  switch (collTy->kind) {
    case ::bucle::sem::TypeKind::StaticArray:
      elemAddr = C.B.gep(elemBirTy, staticBase, idx);
      break;
    case ::bucle::sem::TypeKind::DynArray:
      elemAddr = dynarray_rt_call(C, "buchar_dynarray_flat_addr", ptrTy,
                                  {ptrTy, i64Ty}, {collection, idx});
      break;
    case ::bucle::sem::TypeKind::View:
      elemAddr = buchar_view_flat_elem_addr(C, collTy, viewBase, idx);
      break;
    case ::bucle::sem::TypeKind::List:
      elemAddr = dynarray_rt_call(C, "buchar_list_addr", ptrTy,
                                  {ptrTy, i64Ty}, {collection, idx});
      break;
    case ::bucle::sem::TypeKind::HashSet:
      elemAddr = dynarray_rt_call(C, "buchar_set_slot_key", ptrTy,
                                  {ptrTy, i64Ty}, {collection, idx});
      break;
    case ::bucle::sem::TypeKind::HashMap:
      elemAddr = dynarray_rt_call(C, "buchar_assoc_slot_value", ptrTy,
                                  {ptrTy, i64Ty}, {collection, idx});
      if (!idxSyms.empty() && idxSyms[0])
        C.slots[idxSyms[0]] = dynarray_rt_call(
            C, "buchar_assoc_slot_key", ptrTy,
            {ptrTy, i64Ty}, {collection, idx});
      break;
    case ::bucle::sem::TypeKind::SparseMatrix:
      if (valueSlot != kNoValue && idxSlots.size() == 2
          && idxSlots[0] != kNoValue && idxSlots[1] != kNoValue) {
        ValueId col = dynarray_rt_call(
            C, "buchar_sparsematrix_entry_at", i64Ty,
            {ptrTy, i64Ty, ptrTy, ptrTy},
            {collection, idx, valueSlot, idxSlots[0]});
        C.B.store_ty(i64Ty, idxSlots[1], col);
      }
      break;
    case ::bucle::sem::TypeKind::String:
      elemVal = dynarray_rt_call(C, "buchar_string_byte_at", i64Ty,
                                 {ptrTy, i64Ty}, {stringBase, idx});
      break;
    case ::bucle::sem::TypeKind::FixedString:
      elemVal = dynarray_rt_call(C, "buchar_fixed_string_byte_at", i64Ty,
                                 {ptrTy, i64Ty}, {stringBase, idx});
      break;
    default:
      break;
  }

  if (usesBorrowedElementAddress) {
    if (elemAddr == kNoValue) return;
    C.slots[varSym] = elemAddr;
    if (!is_inline_aggregate_elem(elemTy))
      elemVal = load_element_value(C, elemTy, elemAddr);
  } else if (!usesSparseEntries
             && valueSlot != kNoValue && elemVal != kNoValue) {
    ::bucle::lower::ops::impl_store_scalar(C, elemTy, elemBirTy, valueSlot,
                                           elemVal);
  }

  // BUCHAR/5-11E: bind `at` index coordinates before the body (and predicate).
  if (!idxSyms.empty() && !usesSparseEntries && !usesAssocSlots)
    buchar_bind_foreach_indices(C, collTy, collection, idx, idxSlots);

  // BUCHAR/5-17C: evaluate the optional `where <expr>` predicate after the
  // element and indices are bound; a false predicate skips straight to the step.
  const auto* whereNode = child_field(node, "WHERE");
  if (whereNode && C.lowerExprCallback) {
    // 1-11/R1: the predicate is evaluated once per element, in the header block,
    // so it releases there rather than after the loop.
    C.releaseExprRootTemps = true;
    C.lowerExprCallback(whereNode);
    auto wit = C.val.find(whereNode);
    ValueId keep = (wit != C.val.end()) ? wit->second : kNoValue;
    if (keep == kNoValue) keep = C.B.const_i1(true);
    C.B.cond_br(keep, bodyBB.name, stepBB.name);
  } else {
    C.B.br(bodyBB.name);
  }

  C.B.positionAtEnd(&bodyBB);
  // 5-22: the for-in element/index bindings alias the iterated collection's
  // storage, so mark them borrowed — no scope release may ever free them. The
  // for-in body then owns a cleanup frame like any other loop, so its own ARC
  // locals are freed each iteration (and on break/continue via cleanupDepth),
  // while the borrowed bindings are left intact. cleanupDepth is captured before
  // the frame push so an early exit unwinds this frame too.
  C.borrowedLocals.insert(varSym);
  for (const auto* isym : idxSyms) if (isym) C.borrowedLocals.insert(isym);
  const ::bucle::sem::Scope* forScope =
      C.S ? ::bucle::sem::helpers::scopeByOwner(*C.S, &node) : nullptr;
  C.loopStack.push_back({&stepBB, &exitBB, C.cleanupStack.size()});
  if (forScope) C.pushCleanupScope(forScope, /*isLoop=*/true);
  const auto* bodyNode = child_field(node, bodyField);
  if (bodyNode && C.lowerStmtCallback) C.lowerStmtCallback(bodyNode);
  if (forScope) C.popCleanupScope();
  C.loopStack.pop_back();
  if (!has_terminator(C.B.BB)) {
    if (forScope)
      ::bucle::lower::ops::emit_scope_releases_for(C, forScope);  // 5-22: per-iteration free
    C.B.br(stepBB.name);
  }

  if (savedSlot.had)
    C.slots[varSym] = savedSlot.value;
  else
    C.slots.erase(varSym);

  for (std::size_t k = 0; k < idxSyms.size(); ++k) {
    if (!idxSyms[k]) continue;
    if (savedIdxSlots[k].had) C.slots[idxSyms[k]] = savedIdxSlots[k].value;
    else C.slots.erase(idxSyms[k]);
  }

  C.B.positionAtEnd(&stepBB);
  ValueId next = C.B.add_i64(C.B.load_ty(i64Ty, indexSlot), C.B.const_i64(1));
  C.B.store_ty(i64Ty, indexSlot, next);
  C.B.br(headerBB.name);

  C.B.positionAtEnd(&exitBB);
  if (heldSource != kNoValue) {
    C.B.arc_release(heldSource);
    C.heldLoopSources.pop_back();
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// impl_buchar_lower_using
// Lower UsingDeclASTNode: just lower the BODY child; the scope itself has no
// runtime representation.
// ─────────────────────────────────────────────────────────────────────────────
void impl_buchar_lower_using(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& bodyField) {
  const auto* body = child_field(node, bodyField);
  if (body && C.lowerStmtCallback) C.lowerStmtCallback(body);
}

// ─────────────────────────────────────────────────────────────────────────────
// impl_buchar_lower_with  (5-7 — `with [bindings]:` scope binding)
// ─────────────────────────────────────────────────────────────────────────────
// The `with` block opens a fresh sem Block scope (with_block_scope rule). Each
// binding in the BINDINGS chain is a reused LetValueDeclASTNode, so lowering it
// through the ordinary statement callback runs impl_buchar_lower_value_decl —
// hoisted slot + initializer + element-ARC witness — exactly like a `let`. After
// the bindings are materialized we lower the body. 5-22: the `with` block owns a
// sem Block scope (with_block_scope), so its ARC-owning bindings/locals are freed
// on the fall-through exit of `::` via emit_scope_releases_for. Every binding is
// an owned `let` (copy-in), so per-scope release is a plain free — no borrowed
// aliasing hazard. A cleanup frame is pushed for break/continue/return unwinding
// (Phase D); an early terminator inside the body is still covered by the
// whole-function release until D lands. (Also covers the bare `with:` scope —
// a WithASTNode with empty BINDINGS.)
void impl_buchar_lower_with(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& bindingsField,
    const std::string& bodyField) {
  if (!C.lowerStmtCallback) return;
  const ::bucle::sem::Scope* withScope =
      C.S ? ::bucle::sem::helpers::scopeByOwner(*C.S, &node) : nullptr;
  if (withScope) C.pushCleanupScope(withScope, /*isLoop=*/false);
  for (const auto* binding : collect_sequence_items(child_field(node, bindingsField)))
    if (binding) C.lowerStmtCallback(binding);
  const auto* body = child_field(node, bodyField);
  if (body) C.lowerStmtCallback(body);
  if (withScope) C.popCleanupScope();
  if (withScope && !has_terminator(C.B.BB))
    ::bucle::lower::ops::emit_scope_releases_for(C, withScope);  // 5-22: scope-exit free
}

// B3b Stage A: mark a dynarray/list whose element is a string-leaf inline
// aggregate (tuple/record/static-array owning `string`) with its per-type
// element-ARC witness. The witness is emitted on demand by the core Tier-A helper
// impl_ensure_aggregate_elem_witness; its address is installed into the
// container's elemDesc via the generic runtime marker (mark_witness). Returns true
// when a witness was installed (the element is such an aggregate). Non-aggregate
// and POD elements return false and are handled by the fixed per-kind markers.
// BUCHAR/1-77: a bare sparse element is installed here too, through the witness
// `ensure_buchar_sparse_elem_witness` emits, since no fixed marker covers it.
static bool mark_aggregate_elem_witness(Context& C, ValueId coll,
                                        const ::bucle::sem::Type* elemSemTy,
                                        const char* markWitnessFn) {
  if (coll == kNoValue) return false;
  // BUCHAR deep-clone runtime helpers for collection leaves (Tier B — LA4).
  std::string wname = ensure_buchar_elem_witness(C, elemSemTy);
  if (wname.empty()) return false;
  auto* i64Ty   = C.B.typeI64();
  auto* ptrTy   = C.B.typePtr(C.B.typeI8());
  auto* fnPtrTy = C.B.typePtr(C.B.typeFnV(C.B.typeVoid(), {i64Ty, ptrTy}));
  ValueId waddr = C.B.fn_addr(wname, fnPtrTy);
  dynarray_rt_call(C, markWitnessFn, C.B.typeVoid(), {ptrTy, ptrTy}, {coll, waddr});
  return true;
}

// BUCHAR/5-26: true when an initializer names no element at all — absent, or the
// `[]` zero-fill shorthand. Those are exactly the forms that leave a container's
// slots for the declaration to fill; any other initializer owns every slot.
static bool buchar_literal_names_no_elements(
    const ::bucle::ast::BaseASTNode* valNode) {
  if (!valNode) return true;
  std::string tn;
  ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(valNode->nodeTypeId(), tn);
  if (tn.find("ArrayLiteralASTNode") == std::string::npos) return false;
  const ::bucle::ast::BaseASTNode* head = nullptr;
  valNode->getField("ELEMENTS", head);
  return collect_sequence_items(head).empty();
}

// BUCHAR/5-26: store a freshly constructed empty collection into every slot of an
// already-allocated dynarray, as a runtime loop over its length.
//
// A static array knows its slot count at compile time and is filled by an
// unrolled loop; a dynarray does not — its extent may be a runtime expression —
// so the count is read back from the allocated array. `createBlock` moves the
// insertion point, so each branch is emitted from the block captured before the
// blocks were created, not from whichever was made last.
static void emit_dynarray_element_construct_loop(
    Context& C, ValueId arr, const ::bucle::sem::Type* elemSemTy) {
  if (!C.currentFn || arr == kNoValue) return;
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  auto* i64Ty = C.B.typeI64();

  ValueId len = dynarray_rt_call(C, "buchar_dynarray_len", i64Ty, {ptrTy}, {arr});
  if (len == kNoValue) return;
  ValueId iv = C.B.alloca_ty_hoisted(i64Ty, &C.currentFn->blocks.front(),
                                     C.allocaInsertIdx);
  C.B.store_ty(i64Ty, iv, C.B.const_i64(0));

  auto* preBB = C.B.BB;
  auto& condBB = C.B.createBlock(*C.currentFn, C.freshLabel("elemctor.cond"));
  auto& bodyBB = C.B.createBlock(*C.currentFn, C.freshLabel("elemctor.body"));
  auto& endBB  = C.B.createBlock(*C.currentFn, C.freshLabel("elemctor.end"));

  C.B.positionAtEnd(preBB);
  C.B.br(condBB.name);

  C.B.positionAtEnd(&condBB);
  ValueId cur = C.B.load_ty(i64Ty, iv);
  ValueId more = C.B.icmp_i64(::bucle::bir::ICmpPred::SLT, cur, len);
  C.B.cond_br(more, bodyBB.name, endBB.name);

  C.B.positionAtEnd(&bodyBB);
  ValueId idx = C.B.load_ty(i64Ty, iv);
  ValueId dst = dynarray_rt_call(C, "buchar_dynarray_flat_addr", ptrTy,
                                 {ptrTy, i64Ty}, {arr, idx});
  // 1-30: the one constructor, so an inline-aggregate element is walked to its
  // leaves rather than skipped for want of a class-1 default value.
  construct_arc_value_at(C, dst, elemSemTy);
  C.B.store_ty(i64Ty, iv, C.B.add_i64(idx, C.B.const_i64(1)));
  C.B.br(condBB.name);

  C.B.positionAtEnd(&endBB);
}

// BUCHAR/1-33: the structural key of a constructor thunk's name.
//
// NOT core's `witness_type_key`, and the difference is the whole reason this is
// here. That key is injective over types with the same ARC *leaf layout*, which
// is all a witness body depends on: a witness walks and retains and releases,
// and `dynarray[int, 2]` and `dynarray[int, 3]` are one pointer either way, so
// both mangle to `dynarray_int` there and correctly share one body. A
// CONSTRUCTOR body depends on the extents too — it allocates — so that key is
// not injective over what this family emits, and emit-once by name would give
// the second type the first type's extents. Same trap RUNTIME-9 found for
// `tuple`, one level out: two types whose bodies differ sharing a name.
//
// So the rank and the interned extents are folded in wherever a `dynarray`
// appears, at any depth. A Record is nominal and already unique; a StaticArray
// carries its own count; every other structured kind is spelled from its kind
// tag and its element keys. A runtime extent interns as a negative dimension and
// is spelled as such: semantics refuses one below a declaration site (SG1), so a
// thunk never sees one, and folding it in costs nothing and cannot collide with
// a compile-time extent of the same magnitude.
static std::string buchar_construct_thunk_key(const ::bucle::sem::Type* t) {
  using K = ::bucle::sem::TypeKind;
  if (!t) return "void";
  auto sanitize = [](const std::string& in) {
    std::string s;
    s.reserve(in.size());
    for (char c : in)
      s += (std::isalnum(static_cast<unsigned char>(c)) || c == '_') ? c : '_';
    return s.empty() ? std::string{"anon"} : s;
  };
  auto composite = [&t](const char* tag) {
    std::string s = tag;
    for (const ::bucle::sem::Type* p : t->params) {
      s += '_';
      s += buchar_construct_thunk_key(p);
    }
    return s;
  };
  switch (t->kind) {
    case K::Record:   return sanitize(t->name);
    case K::Tuple:    return composite("tuple");
    case K::List:     return composite("list");
    case K::HashSet:  return composite("hashset");
    case K::HashMap:  return composite("hashmap");
    case K::DynArray: {
      std::string s = composite("dynarray");
      s += "_r";
      s += std::to_string(t->dynArrayRank > 0 ? t->dynArrayRank : 1);
      for (long long d : t->arrayDims) {
        s += d < 0 ? "_n" : "_";
        s += std::to_string(d < 0 ? -d : d);
      }
      return s;
    }
    case K::StaticArray: {
      std::string s = "array_";
      s += t->params.empty() ? std::string{"void"}
                             : buchar_construct_thunk_key(t->params[0]);
      s += '_';
      s += std::to_string(t->arraySize > 0 ? t->arraySize : 0);
      return s;
    }
    default: return sanitize(t->name);
  }
}

// See the declaration at the top of this file for why a growth path is handed a
// function address rather than a description of the element type.
static std::string ensure_buchar_elem_construct_thunk(
    Context& C, const ::bucle::sem::Type* elemSemTy) {
  if (!elemSemTy || !::bucle::sem::helpers::transitivelyOwnsArc(elemSemTy))
    return {};

  const std::string name =
      "__arc_elem_construct_" + buchar_construct_thunk_key(elemSemTy);
  for (const auto& f : C.M.funcs)
    if (f.name == name && !f.blocks.empty()) return name;   // emit-once

  // The thunk is a standalone function, so the builder cursor is saved and so is
  // the lowering cursor. `currentFn` and `allocaInsertIdx` are set rather than
  // merely restored: the walk hoists into `currentFn->blocks.front()` — a
  // `dynarray` element's own element loop needs an index slot — and leaving them
  // pointing at the enclosing function would put that alloca in one function
  // while its uses went to another.
  auto* savedF   = C.B.F;
  auto* savedBB  = C.B.BB;
  auto* savedFn  = C.currentFn;
  const auto savedAllocaIdx = C.allocaInsertIdx;

  ::bucle::bir::Type* ptrTy = C.B.typePtr(C.B.typeI8());
  ::bucle::bir::Type* fnTy  = C.B.typeFnV(C.B.typeVoid(), {ptrTy});
  ::bucle::bir::Function& W = C.B.createFunction(name, fnTy);
  (void)C.B.createBlock(W, "entry");
  C.currentFn      = &W;
  C.allocaInsertIdx = 0;
  ValueId slot = C.B.arg(0, ptrTy);
  construct_arc_value_at(C, slot, elemSemTy);
  C.B.ret_void();

  C.B.F             = savedF;
  C.B.BB            = savedBB;
  C.currentFn       = savedFn;
  C.allocaInsertIdx = savedAllocaIdx;
  return name;
}

// ─────────────────────────────────────────────────────────────────────────────
// construct_dynarray_value (5-11c G3)
// Build a dynarray value from its initializer via the shared core Tier-B helper
// impl_dynarray_value_from_init (array-literal population, borrowed-source clone,
// owned rvalue move, default-zero alloc), then apply the per-element ARC marking
// (string=retain, dynarray/list/set=deep-clone; string-leaf inline aggregate →
// per-type witness). Returns the owning i8* pointer, or a null ptr of `birType`
// when there is no value. Shared by the local dynarray decl and the module-global
// deferred-init paths so both construct identically.
// ─────────────────────────────────────────────────────────────────────────────
static ValueId construct_variant_dynarray_literal(
    Context& C, const ::bucle::sem::Type* semType,
    const ::bucle::ast::BaseASTNode* literal,
    const std::vector<ValueId>* runtimeExtents) {
  if (!semType || semType->params.empty() || !literal) return kNoValue;
  const auto* variantType = semType->params[0];
  if (!variantType
      || variantType->kind != ::bucle::sem::TypeKind::TaggedUnion)
    return kNoValue;

  ValueId array = ::bucle::lower::ops::impl_dynarray_default_alloc(
      C, semType, buchar_dynarray_fns(), runtimeExtents);
  if (array == kNoValue) return kNoValue;

  std::vector<const ::bucle::ast::BaseASTNode*> leaves;
  std::function<void(const ::bucle::ast::BaseASTNode*)> flatten =
      [&](const ::bucle::ast::BaseASTNode* current) {
        if (!current) return;
        std::string typeName;
        ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(
            current->nodeTypeId(), typeName);
        if (typeName.find("ArrayLiteralASTNode") != std::string::npos) {
          const auto* elements = child_field(*current, "ELEMENTS");
          for (const auto* item : collect_sequence_items(elements)) flatten(item);
          return;
        }
        leaves.push_back(current);
      };
  flatten(literal);

  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  auto* i64Ty = C.B.typeI64();
  // BUCHAR/1-93: a runtime extent is known only once the array is allocated, so
  // the leaf count is checked against it here, by the trap core's literal
  // population uses (DG-INIT-B). `buchar_dynarray_flat_addr` checks no bound, and
  // without this a literal longer than its runtime extent wrote past the buffer.
  // A compile-time extent is checked by sem; `[]` stores nothing.
  if (runtimeExtents && !leaves.empty() && C.currentFn) {
    ValueId have = dynarray_rt_call(C, "buchar_dynarray_len", i64Ty, {ptrTy},
                                    {array});
    ValueId want = C.B.const_i64(static_cast<long long>(leaves.size()));
    ValueId ne = C.B.icmp_i64(::bucle::bir::ICmpPred::NE, want, have);
    // createBlock moves the insertion point, so branch from the captured block.
    auto* preBB = C.B.BB;
    auto& errBB = C.B.createBlock(*C.currentFn, C.freshLabel("initlen.err"));
    auto& okBB  = C.B.createBlock(*C.currentFn, C.freshLabel("initlen.ok"));
    C.B.positionAtEnd(preBB);
    C.B.cond_br(ne, errBB.name, okBB.name);
    C.B.positionAtEnd(&errBB);
    (void)dynarray_rt_call(C, "buchar_collection_convert_length_error",
                           C.B.typeVoid(), {i64Ty, i64Ty}, {want, have});
    C.B.br(okBB.name);  // the helper exits(1); keep the CFG well-formed
    C.B.positionAtEnd(&okBB);
  }
  for (std::size_t index = 0; index < leaves.size(); ++index) {
    ValueId destination = dynarray_rt_call(
        C, "buchar_dynarray_flat_addr", ptrTy, {ptrTy, i64Ty},
        {array, C.B.const_i64(static_cast<long long>(index))});
    (void)buchar_store_variant(C, destination, variantType, leaves[index],
                               /*overwrite=*/false);
  }
  return array;
}

static ValueId construct_dynarray_value(Context& C,
                                        const ::bucle::sem::Type* semType,
                                        const ::bucle::ast::BaseASTNode* valNode,
                                        ::bucle::bir::Type* birType,
                                        const ::bucle::ast::BaseASTNode* typeNode,
                                        const std::vector<ValueId>* knownExtents) {
  // 5-19: if the declaration's dynarray type carries any runtime extent
  // (arrayDims[i] < 0), lower every DIMS expression of its type-spec node to a
  // runtime i64 and hand the full extent vector to the core allocator. A purely
  // compile-time-extent type (or no type node — e.g. the module-global path)
  // passes nullptr and lowers exactly as before (no golden churn).
  // BUCHAR/1-93: an assignment has no type node; it passes the extents it read
  // off the array it replaces as `knownExtents`, which are used as given.
  std::vector<ValueId> extents;
  const std::vector<ValueId>* extentsPtr = knownExtents;
  if (!extentsPtr && typeNode && semType
      && semType->kind == ::bucle::sem::TypeKind::DynArray
      && C.lowerExprCallback) {
    // BUCHAR/5-47: an axis written `..` (kDynExtentUnstated) has no extent
    // expression to lower - its DIMS item is the whole-axis marker - and starts
    // at extent 0, which is what core allocates for a negative axis it is given
    // no runtime value for. Semantics admits `..` on every axis or on none.
    bool anyRuntime = false;
    for (long long d : semType->arrayDims)
      if (d == ::bucle::langs::buchar::sem::kDynExtentRuntime) {
        anyRuntime = true;
        break;
      }
    if (anyRuntime) {
      bool ok = true;
      const auto* dimsNode = child_field(*typeNode, "DIMS");
      for (const ::bucle::ast::BaseASTNode* cur = dimsNode; cur; ) {
        const ::bucle::ast::BaseASTNode* itemNode = nullptr;
        cur->getField("ITEM", itemNode);
        if (itemNode) {
          C.lowerExprCallback(itemNode);
          auto vit = C.val.find(itemNode);
          ValueId v = (vit != C.val.end()) ? vit->second : kNoValue;
          if (v == kNoValue) ok = false;
          extents.push_back(v);
        }
        const ::bucle::ast::BaseASTNode* next = nullptr;
        cur->getField("NEXT", next);
        cur = next;
      }
      if (ok && extents.size() == semType->arrayDims.size())
        extentsPtr = &extents;
    }
  }
  const ::bucle::sem::Type* elemSemTy =
      semType && !semType->params.empty() ? semType->params[0] : nullptr;
  const bool variantLiteral =
      valNode && node_type_is(*valNode, "ArrayLiteralASTNode")
      && elemSemTy
      && elemSemTy->kind == ::bucle::sem::TypeKind::TaggedUnion;
  // BUCHAR/1-79: core copies a borrowed aggregate element of the literal in
  // through the element type's witness, which it finds by name and never emits.
  // The marker below emits it, but only after population, so a `def` lowered
  // before any other site had emitted it copied `[src[0], src[1]]` as bytes:
  // the array aliased its source's leaves and released them a second time.
  (void)ensure_buchar_aggregate_elem_witness(C, elemSemTy);
  ValueId arr = variantLiteral
      ? construct_variant_dynarray_literal(C, semType, valNode, extentsPtr)
      : ::bucle::lower::ops::impl_dynarray_value_from_init(
            C, semType, valNode, kNoValue, buchar_dynarray_fns(), extentsPtr);
  // 1-11/R1: the declaration owns what it stores. When the initializer was an
  // owned rvalue the core helper moves it, so `arr` is the very value a linalg
  // producer registered; withdraw it. When the helper cloned a borrowed source,
  // `arr` is fresh and unregistered and this does nothing.
  C.consumeArcTemp(arr);
  const long long elemKind = elem_arc_kind(elemSemTy);
  if (arr != kNoValue && elemKind != 0) {
    auto* ptrTy = C.B.typePtr(C.B.typeI8());
    const char* mfn = elemKind == 1 ? "buchar_dynarray_mark_string"
                    : elemKind == 2 ? "buchar_dynarray_mark_dynarray"
                    : elemKind == 3 ? "buchar_dynarray_mark_list"
                    : elemKind == 4 ? "buchar_dynarray_mark_set"
                                    : "buchar_dynarray_mark_assoc";
    dynarray_rt_call(C, mfn, C.B.typeVoid(), {ptrTy}, {arr});
  } else if (arr != kNoValue) {
    // B3b Stage A: string-leaf inline-aggregate element → per-type witness.
    mark_aggregate_elem_witness(C, arr, elemSemTy, "buchar_dynarray_mark_witness");
  }
  // BUCHAR/5-26: a dynarray whose ELEMENT owns ARC has one null pointer per leaf
  // after allocation, exactly as a record field and a static-array element did
  // before slice 1 constructed them. Construct each element here, but only when
  // the initializer named none: a populated literal already owns every slot, and
  // constructing first would leak what it stores over. The loop runs over the
  // allocated length rather than a compile-time count, so a runtime extent is
  // covered by the same code.
  //
  // BUCHAR/1-30 widened the element set from the four collections to every
  // ARC-owning element, for the reason the leaf set was widened in
  // `construct_arc_value_at`: `dynarray[string, 2]` and `dynarray[R, 2]` for an
  // ARC-owning `R` are declarations of their elements just as much as
  // `dynarray[list[int], 2]` is, and each left them null and crashed on first read.
  if (arr != kNoValue && elemSemTy
      && ::bucle::sem::helpers::transitivelyOwnsArc(elemSemTy)
      && buchar_literal_names_no_elements(valNode))
    emit_dynarray_element_construct_loop(C, arr, elemSemTy);
  if (arr == kNoValue) arr = C.B.ptr_null(birType);
  return arr;
}

// ─────────────────────────────────────────────────────────────────────────────
// lower_dynarray_decl_init (BUCHAR/DYNARRAYVALUEINIT, DG-5-K)
// Allocate the pointer slot for a dynarray declaration and initialise it via the
// shared construct_dynarray_value helper (so declaration, module-global, and
// assignment copy all lower identically). This wrapper owns only the slot alloca.
// ─────────────────────────────────────────────────────────────────────────────
static void lower_dynarray_decl_init(Context& C, const ::bucle::sem::Symbol* sym,
                                     const ::bucle::sem::Type* semType,
                                     const ::bucle::ast::BaseASTNode* valNode,
                                     const ::bucle::ast::BaseASTNode* typeNode) {
  ::bucle::bir::Type* birType = sem_to_bir(C, semType);
  ValueId slot = promoted_slot(C, sym);
  if (slot == kNoValue) slot = C.B.alloca_ty_hoisted(birType, &C.currentFn->blocks.front(),
                                        C.allocaInsertIdx);
  C.slots[sym] = slot;
  // 5-22: hoisted null-init so an untaken-branch / pre-decl slot reads null.
  C.B.store_null_hoisted(birType, slot, &C.currentFn->blocks.front(), C.allocaInsertIdx);
  ValueId arr = construct_dynarray_value(C, semType, valNode, birType, typeNode);
  state_dynarray_origin_facts(C, arr, semType);
  C.B.store_ty(birType, slot, arr);
}

// ─────────────────────────────────────────────────────────────────────────────
// emit_list_default_alloc
// Allocate an empty, ARC-managed BucharList for a List sem type:
// buchar_list_new(elemSize). Returns the list pointer (i8*), or kNoValue if
// `semTy` is not a List. (Reuses dynarray_rt_call: a generic named-runtime-call
// emitter.)
// ─────────────────────────────────────────────────────────────────────────────
static ValueId emit_list_default_alloc(Context& C,
                                       const ::bucle::sem::Type* semTy) {
  if (!semTy || semTy->kind != ::bucle::sem::TypeKind::List) return kNoValue;
  const ::bucle::sem::Type* elemSemTy =
      semTy->params.empty() ? nullptr : semTy->params[0];
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  auto* i64Ty = C.B.typeI64();
  // Inline element sizing (LISTCONSISTENCYFIX): a list stores each element BY
  // VALUE in its slot buffer, so a static-array element occupies its inline
  // [n x T] size, not a decayed pointer — mirroring dynarray/record layout.
  // Identical to sem_to_bir for scalars/records/tuples/strings.
  ::bucle::bir::Type* elemBir =
      elemSemTy ? sem_to_bir_inline(C, elemSemTy) : C.B.typeI8();
  ValueId elemSize = C.B.size_of_ty(elemBir);
  ValueId lst = dynarray_rt_call(C, "buchar_list_new", ptrTy, {i64Ty}, {elemSize});
  // Element-ARC (B2/B3): an ARC-element list co-owns each element; tag it with the
  // copy-in kind (string=retain, dynarray/list=deep-clone) so append / pop /
  // remove / clear / destructor / clone apply the right discipline. Done before
  // any element is appended (list_construct appends after this).
  const long long elemKind = elem_arc_kind(elemSemTy);
  if (elemKind != 0) {
    const char* mfn = elemKind == 1 ? "buchar_list_mark_string"
                    : elemKind == 2 ? "buchar_list_mark_dynarray"
                    : elemKind == 3 ? "buchar_list_mark_list"
                    : elemKind == 4 ? "buchar_list_mark_set"
                                    : "buchar_list_mark_assoc";
    dynarray_rt_call(C, mfn, C.B.typeVoid(), {ptrTy}, {lst});
  } else {
    // B3b Stage A: string-leaf inline-aggregate element → per-type witness.
    mark_aggregate_elem_witness(C, lst, elemSemTy, "buchar_list_mark_witness");
  }
  return lst;
}

// ─────────────────────────────────────────────────────────────────────────────
// append_list_elements (BUCHAR/LISTLITERALINIT)
// Append each element node to an already-allocated ARC list, each stored BY
// VALUE. Shared by the `list[T]( … )` constructor and the `= [ … ]` bracket
// literal (declaration init / assignment). See emit_list_default_alloc for the
// inline-element-storage rationale (LISTCONSISTENCYFIX).
// ─────────────────────────────────────────────────────────────────────────────
static void append_list_elements(
    Context& C, ValueId lst, const ::bucle::sem::Type* elemSemTy,
    const std::vector<const ::bucle::ast::BaseASTNode*>& elems) {
  if (lst == kNoValue) return;
  ::bucle::bir::Type* elemInlineBir =
      elemSemTy ? sem_to_bir_inline(C, elemSemTy) : C.B.typeI8();
  auto* ptrTy  = C.B.typePtr(C.B.typeI8());
  auto* voidTy = C.B.typeVoid();
  for (const auto* argN : elems) {
    if (!argN) continue;
    lower_operand_once(C, argN);
    if (append_list_plain_element(C, lst, elemSemTy, argN)) continue;
    ValueId tmp = C.B.alloca_ty_hoisted(elemInlineBir,
                                        &C.currentFn->blocks.front(),
                                        C.allocaInsertIdx);
    // Store the initializer element BY VALUE: a fixed string does a checked
    // fixed-string copy into the inline slot (AGGREGATEVALUECOPY); a static
    // array bulk-copies its inline [n x T] buffer (impl_copy_aggregate declines
    // a StaticArray, whose value type decays to a pointer); record/tuple use the
    // bulk-copy helper; scalars SSA-store.
    if (elemSemTy && elemSemTy->kind == ::bucle::sem::TypeKind::FixedString) {
      ::bucle::lower::ops::impl_initialize_fixed_string(
          C, tmp, elemSemTy, argN);
    } else if (elemSemTy
               && elemSemTy->kind == ::bucle::sem::TypeKind::TaggedUnion) {
      (void)buchar_store_variant(C, tmp, elemSemTy, argN,
                                 /*overwrite=*/false);
    } else if (elemSemTy && elemSemTy->kind == ::bucle::sem::TypeKind::StaticArray
        && !elemSemTy->params.empty()) {
      ValueId srcAddr = kNoValue;
      auto ait = C.addr.find(argN);
      if (ait != C.addr.end()) srcAddr = ait->second;
      if (srcAddr == kNoValue) {
        auto vit = C.val.find(argN);
        if (vit != C.val.end()) srcAddr = vit->second;
      }
      if (srcAddr != kNoValue)
        C.B.memcpy(tmp, srcAddr, C.B.size_of_ty(elemInlineBir));
    } else if (!buchar_copy_aggregate(
                   C, elemSemTy, tmp, argN, /*sourceIsBorrowed=*/true,
                   /*destinationIsStagingBuffer=*/true)) {
      auto vit = C.val.find(argN);
      if (vit != C.val.end() && vit->second != kNoValue)
        C.B.store_ty(elemInlineBir, tmp,
                     buchar_widen_value_for_typed_store(
                         C, argN, elemSemTy, vit->second));
    }
    // 1-22 (DG-1-22-C): staging buffer, as in elemArgToPtr — the runtime copies in.
    dynarray_rt_call(C, "buchar_list_append", voidTy, {ptrTy, ptrTy}, {lst, tmp});
    if (elemSemTy
        && elemSemTy->kind == ::bucle::sem::TypeKind::TaggedUnion)
      aggregate_arc_op(C, tmp, elemSemTy, /*destroy=*/2);
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// BUCHAR/5-18 collection retyping / conversion
//
// A collection constructor-call whose single argument is itself a collection
// (`list[T](src)`, `set[T](src)`, and — after Slice B — `array`/`dynarray`) is a
// *conversion*: the source is flattened row-major and each element inserted into a
// fresh target. Sem detects this by the same predicate (single collection-typed
// arg); lowering re-derives it from the arg's resolved type below, so no context
// flag is needed.
// ─────────────────────────────────────────────────────────────────────────────

// Whether `argTy` is directly storable as a single element of type `elemTy`.
// Mirrors the sem-side buchar_list_elem_compatible so lowering makes the exact
// same conversion-vs-element-init decision (else the modes would disagree).
static bool buchar_elem_compatible_lower(const ::bucle::sem::Type* argTy,
                                         const ::bucle::sem::Type* elemTy) {
  using K = ::bucle::sem::TypeKind;
  if (!argTy || !elemTy) return true;
  if (argTy->kind == K::Error || elemTy->kind == K::Error) return true;
  if (elemTy->kind == K::TaggedUnion)
    return argTy->kind == K::TaggedUnion || buchar_variant_tag(argTy) >= 0;
  if (::bucle::sem::helpers::areTypesStructurallyEquivalent(argTy, elemTy))
    return true;
  const auto argDomain = ::bucle::sem::domainOf(argTy);
  const auto elemDomain = ::bucle::sem::domainOf(elemTy);
  if (argDomain == ::bucle::sem::NumericDomain::None
      || elemDomain == ::bucle::sem::NumericDomain::None)
    return false;
  // BUCHAR/1-12 (DG-INIT-C): mirrors sem's buchar_numeric_assignable exactly —
  // widening implicit, narrowing explicit — so both modes make the same
  // conversion-versus-element decision.
  return ::bucle::sem::domainWidensTo(argDomain, elemDomain);
}

// If `args` is exactly one argument whose resolved type is a collection
// (StaticArray/DynArray/List/HashSet/View) that is NOT itself a valid single
// element `targetElemTy`, return that source type — this is a conversion. Mirrors
// the sem-side buchar_detect_collection_conversion predicate exactly.
static const ::bucle::sem::Type* buchar_single_collection_arg_type(
    Context& C, const std::vector<const ::bucle::ast::BaseASTNode*>& args,
    const ::bucle::sem::Type* targetElemTy) {
  if (!C.S || args.size() != 1 || !args[0]) return nullptr;
  auto it = C.S->resolvedType.find(args[0]);
  const ::bucle::sem::Type* t =
      (it != C.S->resolvedType.end()) ? it->second : nullptr;
  using K = ::bucle::sem::TypeKind;
  if (!t || !(t->kind == K::StaticArray || t->kind == K::DynArray
              || t->kind == K::List || t->kind == K::HashSet
              || t->kind == K::View))
    return nullptr;
  if (buchar_elem_compatible_lower(t, targetElemTy)) return nullptr;
  return t;
}

// Store a source element (at `srcAddr`, sem type `srcElemTy`) into `dstAddr` in the
// *target* element layout. An inline-aggregate / fixed-string element is bulk-copied
// (sem requires structural equivalence for an aggregate conversion, so the byte copy
// is exact); a scalar is loaded and, when the target kind differs, converted
// int<->float before the store.
//
// BUCLE/RUNTIME-9: `destinationOwns` says whether the destination OWNS what it is
// given. A staging buffer handed to `buchar_list_append` / `buchar_set_add` does
// not: the runtime copies in through the container's marked element witness
// (DG-1-22-C), so a copy-in here would retain every leaf twice. An
// `array[T, n](src)` buffer and a `dynarray[T, d](src)` flat slot do, and take the
// full three-step reassignment discipline — release the slot's current value,
// store, copy the new one in. Without the copy-in the source collection and the
// converted one both released the same ARC leaves; without the release the
// dynarray's default-constructed element was dropped unreleased, which is why the
// two halves belong to one flag rather than two.
static void buchar_store_converted_elem(
    Context& C, const ::bucle::sem::Type* dstElemTy,
    const ::bucle::sem::Type* srcElemTy, ValueId dstAddr, ValueId srcAddr,
    bool destinationOwns = false) {
  ::bucle::bir::Type* dstBir =
      dstElemTy ? sem_to_bir_inline(C, dstElemTy) : C.B.typeI8();
  const bool releaseOld =
      destinationOwns && ::bucle::sem::helpers::transitivelyOwnsArc(dstElemTy);
  if (is_inline_aggregate_elem(dstElemTy)) {
    if (releaseOld) aggregate_arc_op(C, dstAddr, dstElemTy, /*destroy=*/2);
    C.B.memcpy(dstAddr, srcAddr, C.B.size_of_ty(dstBir));
    if (destinationOwns) aggregate_arc_op(C, dstAddr, dstElemTy, /*copy-in=*/0);
    return;
  }
  ::bucle::bir::Type* srcBir =
      srcElemTy ? sem_to_bir_inline(C, srcElemTy) : dstBir;
  // BUCHAR/1-23: read at the SOURCE's storage width and widen, so the value
  // reaching the destination store is 64-bit whatever the two widths are. A bare
  // load left a narrow value in flight, which a wider destination slot then took
  // unextended.
  ValueId v = ::bucle::lower::ops::impl_load_scalar(C, srcElemTy, srcBir,
                                                    srcAddr);
  v = ::bucle::lower::ops::impl_widen_to_complex(
      C, dstElemTy, srcElemTy, v);
  if (dstElemTy && srcElemTy
      && ::bucle::sem::domainOf(dstElemTy) == ::bucle::sem::NumericDomain::Real
      && ::bucle::sem::domainOf(srcElemTy)
             == ::bucle::sem::NumericDomain::Integer
      // BUCHAR/1-52: impl_widen_to_complex above already converted an
      // unsigned 64-bit element, with uitofp.
      && !::bucle::lower::ops::impl_is_unsigned_wide(C, srcElemTy))
    v = C.B.sitofp(v);
  // A top-level ARC element is a pointer in the slot: retain a shared-immutable
  // `string`, deep-clone a collection, exactly as `clone_own_collection` does for
  // an `own` parameter.
  if (destinationOwns && ::bucle::sem::helpers::isArcOwning(dstElemTy)) {
    v = clone_own_collection(C, dstElemTy, v);
    if (releaseOld) C.B.arc_release(C.B.load_ty(dstBir, dstAddr));
  }
  C.B.store_ty(dstBir, dstAddr, v);
}

// Materialise a source element into a fresh inline temp of the *target* element
// layout and return the temp's address, ready to hand to buchar_list_append /
// buchar_set_add (which copy-in / retain per the target's marked element-ARC
// witness).
static ValueId buchar_convert_elem_to_temp(
    Context& C, const ::bucle::sem::Type* dstElemTy,
    const ::bucle::sem::Type* srcElemTy, ValueId srcAddr) {
  ::bucle::bir::Type* dstBir =
      dstElemTy ? sem_to_bir_inline(C, dstElemTy) : C.B.typeI8();
  ValueId tmp = C.B.alloca_ty_hoisted(dstBir, &C.currentFn->blocks.front(),
                                      C.allocaInsertIdx);
  buchar_store_converted_elem(C, dstElemTy, srcElemTy, tmp, srcAddr);
  return tmp;
}

// Walk every element of a source collection expression row-major, invoking
// `perElem(elemAddr)` with the (by-value) address of each element in a minimal
// self-contained loop. Reuses the per-kind bound/addr computation of the foreach
// substrate (impl_buchar_lower_for_in) without its element-var binding, `at`
// indices, or `where` predicate. String sources are out of scope (deferred).
// Returns false (nothing meaningful emitted) if the source kind is unsupported.
static bool buchar_walk_source_elements(
    Context& C,
    const ::bucle::ast::BaseASTNode* sourceNode,
    const ::bucle::sem::Type* collTy,
    const std::function<void(ValueId elemAddr)>& perElem) {
  if (!C.currentFn || !collTy) return false;
  const ::bucle::sem::Type* elemTy =
      collTy->params.empty() ? nullptr : collTy->params[0];
  auto* i64Ty = C.B.typeI64();
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  // BUCHAR/1-23: storage width — this is the static-array element GEP stride.
  ::bucle::bir::Type* elemBirTy =
      elemTy ? sem_to_bir_inline(C, elemTy) : C.B.typeI8();

  ValueId bound = kNoValue;
  ValueId collection = kNoValue;
  ValueId staticBase = kNoValue;
  // 5-23: holds the view DESCRIPTOR address (not a raw data pointer) — a view
  // is strided, so element addresses need shape+stride, not just the base.
  ValueId viewBase = kNoValue;
  bool usesHashSetSlots = false;

  switch (collTy->kind) {
    case ::bucle::sem::TypeKind::StaticArray:
      staticBase = buchar_expr_addr_or_value(C, sourceNode, true);
      if (staticBase != kNoValue)
        bound = C.B.const_i64(buchar_static_array_element_count(collTy));
      break;
    case ::bucle::sem::TypeKind::DynArray:
      collection = load_dynarray_ptr(C, sourceNode);
      if (collection != kNoValue)
        bound = dynarray_rt_call(C, "buchar_dynarray_len", i64Ty, {ptrTy}, {collection});
      break;
    case ::bucle::sem::TypeKind::View: {
      // 5-23: iteration bound is product(shape); the descriptor address is kept so
      // each element address can be recomputed through the stride vector.
      viewBase = buchar_view_addr(C, sourceNode);
      if (viewBase != kNoValue)
        bound = buchar_view_length(C, collTy, viewBase);
      break;
    }
    case ::bucle::sem::TypeKind::List:
      collection = load_dynarray_ptr(C, sourceNode);
      if (collection != kNoValue)
        bound = dynarray_rt_call(C, "buchar_list_len", i64Ty, {ptrTy}, {collection});
      break;
    case ::bucle::sem::TypeKind::HashSet:
      collection = load_dynarray_ptr(C, sourceNode);
      if (collection != kNoValue) {
        bound = dynarray_rt_call(C, "buchar_set_capacity", i64Ty, {ptrTy}, {collection});
        usesHashSetSlots = true;
      }
      break;
    default:
      return false;
  }
  if (bound == kNoValue) return false;

  ValueId indexSlot = C.B.alloca_ty_hoisted(i64Ty, &C.currentFn->blocks.front(),
                                            C.allocaInsertIdx);
  C.B.store_ty(i64Ty, indexSlot, C.B.const_i64(0));

  auto* preBB = C.B.BB;
  auto& headerBB  = C.B.createBlock(*C.currentFn, C.freshLabel("convert.header"));
  auto& probeBB   = C.B.createBlock(*C.currentFn, C.freshLabel("convert.probe"));
  auto& elementBB = C.B.createBlock(*C.currentFn, C.freshLabel("convert.element"));
  auto& stepBB    = C.B.createBlock(*C.currentFn, C.freshLabel("convert.step"));
  auto& exitBB    = C.B.createBlock(*C.currentFn, C.freshLabel("convert.exit"));

  C.B.positionAtEnd(preBB);
  if (!has_terminator(preBB)) C.B.br(headerBB.name);

  C.B.positionAtEnd(&headerBB);
  ValueId idx = C.B.load_ty(i64Ty, indexSlot);
  ValueId inRange = C.B.icmp_i64(ICmpPred::SLT, idx, bound);
  C.B.cond_br(inRange, probeBB.name, exitBB.name);

  C.B.positionAtEnd(&probeBB);
  if (usesHashSetSlots) {
    ValueId state = dynarray_rt_call(C, "buchar_set_slot_state", i64Ty,
                                     {ptrTy, i64Ty}, {collection, idx});
    ValueId occupied = C.B.icmp_i64(ICmpPred::EQ, state, C.B.const_i64(1));
    C.B.cond_br(occupied, elementBB.name, stepBB.name);
  } else {
    C.B.br(elementBB.name);
  }

  C.B.positionAtEnd(&elementBB);
  ValueId elemAddr = kNoValue;
  switch (collTy->kind) {
    case ::bucle::sem::TypeKind::StaticArray:
      elemAddr = C.B.gep(elemBirTy, staticBase, idx);
      break;
    case ::bucle::sem::TypeKind::DynArray:
      elemAddr = dynarray_rt_call(C, "buchar_dynarray_flat_addr", ptrTy,
                                  {ptrTy, i64Ty}, {collection, idx});
      break;
    case ::bucle::sem::TypeKind::View:
      elemAddr = buchar_view_flat_elem_addr(C, collTy, viewBase, idx);
      break;
    case ::bucle::sem::TypeKind::List:
      elemAddr = dynarray_rt_call(C, "buchar_list_addr", ptrTy,
                                  {ptrTy, i64Ty}, {collection, idx});
      break;
    case ::bucle::sem::TypeKind::HashSet:
      elemAddr = dynarray_rt_call(C, "buchar_set_slot_key", ptrTy,
                                  {ptrTy, i64Ty}, {collection, idx});
      break;
    default:
      break;
  }
  if (elemAddr != kNoValue) perElem(elemAddr);
  if (!has_terminator(C.B.BB)) C.B.br(stepBB.name);

  C.B.positionAtEnd(&stepBB);
  ValueId next = C.B.add_i64(C.B.load_ty(i64Ty, indexSlot), C.B.const_i64(1));
  C.B.store_ty(i64Ty, indexSlot, next);
  C.B.br(headerBB.name);

  C.B.positionAtEnd(&exitBB);
  return true;
}

// ─────────────────────────────────────────────────────────────────────────────
// impl_buchar_lower_list_construct
// Lowers `list[T]( e1, …, en )` — and, via the ArrayLiteralASTNode → this-op
// mapping, the bracket literal `[ e1, …, en ]` when its resolved type is List:
// allocate an empty ARC-managed list, then
// append each positional initializer element. The result (i8*) is exposed in
// C.val[node] as an rvalue with refcount 1 (balanced by scope-exit release).
// ─────────────────────────────────────────────────────────────────────────────
static ValueId lower_assoc_construct_items(
    Context& C, const ::bucle::sem::Type* semTy,
    const ::bucle::ast::BaseASTNode* itemsHead) {
  if (!semTy || semTy->kind != ::bucle::sem::TypeKind::HashMap
      || semTy->params.size() < 2)
    return kNoValue;
  ValueId assoc = emit_assoc_default_alloc(C, semTy);
  if (assoc == kNoValue) return kNoValue;
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  for (const auto* pairNode : collect_sequence_items(itemsHead)) {
    if (!pairNode) continue;
    const auto pairItems = collect_sequence_items(child_field(*pairNode, "ELEMENTS"));
    if (pairItems.size() != 2) continue;
    ValueId key = emit_set_elem_to_ptr(C, semTy->params[0], pairItems[0]);
    ValueId value = emit_set_elem_to_ptr(C, semTy->params[1], pairItems[1]);
    if (key == kNoValue || value == kNoValue) continue;
    dynarray_rt_call(C, "buchar_assoc_insert", C.B.typeVoid(),
                     {ptrTy, ptrTy, ptrTy}, {assoc, key, value});
  }
  return assoc;
}

void impl_buchar_lower_list_construct(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& argumentsField) {
  if (!C.S) return;
  const ::bucle::sem::Type* semTy = nullptr;
  auto it = C.S->resolvedType.find(&node);
  if (it != C.S->resolvedType.end()) semTy = it->second;

  // BUCHAR/1-12 (D4/D5): a bracket literal standing on its own — an argument, a
  // return value — is now typed by sem against the dense slot it fills, so it
  // must also produce a value here. Previously only a List-typed literal did,
  // and a dense one lowered to nothing: the argument was dropped from the call
  // and the return emitted `ret void`. A declaration or assignment still routes
  // through its own copy-in path and never reaches this op.
  if (semTy && semTy->kind == ::bucle::sem::TypeKind::StaticArray
      && !semTy->params.empty() && C.currentFn) {
    // BUCHAR/1-14: the enclosing assignment fills the target's inline buffer from
    // this same node, so building a scratch buffer here only to abandon it costs
    // an alloca and a duplicate store per element. Same duplicate-materialisation
    // rule as the DynArray branch below; harmless on the stack rather than a leak,
    // which is why it survived unnoticed.
    if (C.assignOwnedCollectionLiterals.count(&node)) return;
    ::bucle::bir::Type* elemInlineBir = sem_to_bir_inline(C, semTy->params[0]);
    const long long total = semTy->arraySize > 0 ? semTy->arraySize : 1;
    ValueId buf = C.B.alloca_array_const(elemInlineBir, total,
                                         &C.currentFn->blocks.front(),
                                         C.allocaInsertIdx);
    if (::bucle::sem::helpers::transitivelyOwnsArc(semTy->params[0]))
      C.B.memset(buf, C.B.const_i64(0), C.B.size_of_ty(sem_to_bir_inline(C, semTy)));
    store_static_array_literal(C, buf, semTy, &node);
    // BUCHAR/1-91: the element stores MOVED every owned ARC element into this
    // buffer, so it owns them and is an owned aggregate rvalue exactly as the
    // `array[T, n](…)` constructor's buffer is. Unregistered, nothing released
    // them: `return ["abc", "defg"];` copies its leaves out to the caller and an
    // argument is only borrowed, so each left the literal's own references
    // behind, once per evaluation. A consumer that moves the buffer (a tuple
    // element) withdraws it with consumeArcAggregateTemp.
    if (::bucle::sem::helpers::transitivelyOwnsArc(semTy)) {
      (void)ensure_buchar_aggregate_elem_witness(C, semTy);
      C.noteArcAggregateTemp(buf, semTy);
    }
    C.addr[&node] = buf;
    C.val[&node] = buf;   // a static array's value IS its base address
    return;
  }
  if (semTy && semTy->kind == ::bucle::sem::TypeKind::DynArray) {
    // BUCHAR/1-14: the enclosing assignment builds this array itself, from the
    // target's current extents, which are not visible from the literal alone.
    // Building one here too produced a second, empty array that tripped the 1-12
    // length guard first (runtime extent) or was silently leaked (compile-time
    // extent). Leaving C.val unset is what routes the node to the assignment's
    // own value-from-init path, which materialises it from this same AST node.
    if (C.assignOwnedCollectionLiterals.count(&node)) return;
    ::bucle::bir::Type* birType = sem_to_bir(C, semTy);
    ValueId arr = construct_dynarray_value(C, semTy, &node, birType,
                                           /*typeNode=*/nullptr);
    if (arr == kNoValue) return;
    // 1-11/R1: a +1 no symbol names — the enclosing frame releases it unless a
    // site takes ownership and withdraws it with consumeArcTemp.
    C.noteArcTemp(arr);
    C.val[&node] = arr;
    return;
  }

  // BUCHAR/1-12 (DG-INIT-D): `var s: set[int] = [1, 2, 3];`. A set literal is an
  // element sequence exactly as a list literal is, so it builds through the same
  // add-each path the `set[T](…)` constructor uses; the set deduplicates.
  if (semTy && semTy->kind == ::bucle::sem::TypeKind::HashSet) {
    ValueId set = emit_set_default_alloc(C, semTy);
    if (set == kNoValue) return;
    const ::bucle::sem::Type* elemSemTy =
        semTy->params.empty() ? nullptr : semTy->params[0];
    auto* ptrTy = C.B.typePtr(C.B.typeI8());
    auto* i64Ty = C.B.typeI64();
    for (const auto* argN : collect_sequence_items(child_field(node, argumentsField))) {
      if (!argN) continue;
      ValueId ep = emit_set_elem_to_ptr(C, elemSemTy, argN);
      dynarray_rt_call(C, "buchar_set_add", i64Ty, {ptrTy, ptrTy}, {set, ep});
    }
    C.noteArcTemp(set);   // 1-11/R1: a +1 that no symbol names
    C.val[&node] = set;
    return;
  }

  if (semTy && semTy->kind == ::bucle::sem::TypeKind::HashMap) {
    ValueId assoc = lower_assoc_construct_items(
        C, semTy, child_field(node, argumentsField));
    if (assoc == kNoValue) return;
    C.noteArcTemp(assoc);
    C.val[&node] = assoc;
    return;
  }

  if (!semTy || semTy->kind != ::bucle::sem::TypeKind::List) return;

  ValueId lst = emit_list_default_alloc(C, semTy);
  if (lst == kNoValue) return;

  const ::bucle::sem::Type* elemSemTy =
      semTy->params.empty() ? nullptr : semTy->params[0];
  auto args = collect_sequence_items(child_field(node, argumentsField));

  // BUCHAR/5-18: single collection-typed arg → flatten the source and append.
  if (const ::bucle::sem::Type* srcColl =
          buchar_single_collection_arg_type(C, args, elemSemTy)) {
    const ::bucle::sem::Type* srcElem =
        srcColl->params.empty() ? nullptr : srcColl->params[0];
    auto* ptrTy  = C.B.typePtr(C.B.typeI8());
    auto* voidTy = C.B.typeVoid();
    buchar_walk_source_elements(
        C, args[0], srcColl, [&](ValueId elemAddr) {
          ValueId tmp =
              buchar_convert_elem_to_temp(C, elemSemTy, srcElem, elemAddr);
          dynarray_rt_call(C, "buchar_list_append", voidTy, {ptrTy, ptrTy},
                           {lst, tmp});
        });
    // 1-11/R1: `buchar_list_new` returns a +1 no symbol names. Register it so the
    // enclosing frame releases it; a site that takes ownership (declaration
    // copy-in, whole-list assignment) withdraws it with consumeArcTemp.
    C.noteArcTemp(lst);
    C.val[&node] = lst;
    return;
  }

  append_list_elements(C, lst, elemSemTy, args);
  C.noteArcTemp(lst);   // 1-11/R1: as above
  C.val[&node] = lst;
}

// ─────────────────────────────────────────────────────────────────────────────
// set[T] lowering (BUCHAR-5-5, S-4). A set is an ARC-managed BucharSet* built by
// buchar_set_new(elemSize, elemDesc, keyWitness): `keyWitness` is the per-type
// hash/eq witness (core Tier-B impl_ensure_set_key_witness, S-2/S-2b) and
// `elemDesc` is the per-element ARC witness (copy-in/destroy of an ARC key), or
// null for a POD key. Elements are stored BY VALUE in the slot buffer, so a key
// is materialised into an inline temp and added by address — exactly like list.
// ─────────────────────────────────────────────────────────────────────────────

// BUCHAR runtime fn names threaded to the core set key witness (Tier B — LA4).
static ::bucle::lower::ops::SetKeyRuntimeFns buchar_set_key_fns() {
  ::bucle::lower::ops::SetKeyRuntimeFns f;
  f.stringHash       = "buchar_string_hash";
  f.stringEq         = "buchar_string_eq";
  f.listHashWith     = "buchar_list_hash_with";
  f.listEqWith       = "buchar_list_eq_with";
  f.dynarrayHashWith = "buchar_dynarray_hash_with";
  f.dynarrayEqWith   = "buchar_dynarray_eq_with";
  f.bigintHash       = "buchar_bigint_hash";   // BUCHAR/5-38
  f.bigintEq         = "buchar_bigint_eq";
  return f;
}

// Install the per-element ARC witness `void(i64 op, i8* slot)` (op 0 copy-in /
// 2 destroy) into a freshly-allocated set's elemDesc (field 5), so an ARC key is
// retained/cloned on add and released on remove/clear/free. String/dynarray/list
// keys install a FIXED runtime witness via a per-kind marker (never a BIR fn_addr
// — the runtime witness is a runtime-only fn, so a BIR fn_addr would insert a
// wrong-signature stub the runtime pass then miscompiles). An inline aggregate
// key owning ARC uses its per-type witness (a BIR fn, so fn_addr is valid) via
// the generic mark_witness. A POD key installs nothing. Mirrors the list markers.
static void set_install_elem_witness(Context& C, ValueId set,
                                     const ::bucle::sem::Type* elemSemTy) {
  auto* ptrTy  = C.B.typePtr(C.B.typeI8());
  auto* voidTy = C.B.typeVoid();
  const long long k = elem_arc_kind(elemSemTy);
  const char* mfn = k == 1 ? "buchar_set_mark_string"
                  : k == 2 ? "buchar_set_mark_dynarray"
                  : k == 3 ? "buchar_set_mark_list"
                           : nullptr;
  if (mfn) {
    dynarray_rt_call(C, mfn, voidTy, {ptrTy}, {set});
    return;
  }
  std::string agg = ensure_buchar_elem_witness(C, elemSemTy);
  if (!agg.empty()) {
    auto* wPtrTy = C.B.typePtr(C.B.typeFnV(voidTy, {C.B.typeI64(), ptrTy}));
    ValueId waddr = C.B.fn_addr(agg, wPtrTy);   // per-type BIR witness → valid fn_addr
    dynarray_rt_call(C, "buchar_set_mark_witness", voidTy, {ptrTy, ptrTy},
                     {set, waddr});
  }
  // else POD key → no per-element ARC.
}

// Allocate an empty ARC-managed BucharSet for a HashSet sem type. Ensures the key
// witness (and, recursively, any element witnesses) are emitted, then calls
// buchar_set_new(elemSize, elemDesc, keyWitness). Returns kNoValue if not HashSet.
static ValueId emit_set_default_alloc(Context& C, const ::bucle::sem::Type* semTy) {
  if (!semTy || semTy->kind != ::bucle::sem::TypeKind::HashSet) return kNoValue;
  const ::bucle::sem::Type* elemSemTy =
      semTy->params.empty() ? nullptr : semTy->params[0];
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  auto* i64Ty = C.B.typeI64();
  ::bucle::bir::Type* elemBir =
      elemSemTy ? sem_to_bir_inline(C, elemSemTy) : C.B.typeI8();
  ValueId elemSize = C.B.size_of_ty(elemBir);
  auto* keyWPtrTy = C.B.typePtr(C.B.typeFnV(i64Ty, {i64Ty, ptrTy, ptrTy}));
  std::string kw = ::bucle::lower::ops::impl_ensure_set_key_witness(
      C, elemSemTy, buchar_set_key_fns());
  ValueId keyWitness = kw.empty() ? C.B.ptr_null(keyWPtrTy)
                                  : C.B.fn_addr(kw, keyWPtrTy);
  // elemDesc is installed via a runtime marker below (not fn_addr'd here).
  ValueId set = dynarray_rt_call(C, "buchar_set_new", ptrTy, {i64Ty, ptrTy, ptrTy},
                                 {elemSize, C.B.ptr_null(ptrTy), keyWitness});
  set_install_elem_witness(C, set, elemSemTy);
  return set;
}

// The element-ARC witness ADDRESS for an assoc key or value, or a null pointer
// for a POD one (BUCHAR/1-36, DG-1-36-D).
//
// It used to answer a kind code that `assoc_resolve_elem_desc` in the runtime
// translated back into one of these addresses - a 0..5 numbering stated in two
// files and checked in none, and the only place any of the four collections
// sent a number where the other three send a name. The fixed witnesses are
// ordinary module symbols, so the address is available here exactly as the
// per-type aggregate witness's already was.
static ValueId assoc_elem_desc(Context& C, const ::bucle::sem::Type* semTy) {
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  auto* witnessFnTy = C.B.typeFnV(C.B.typeVoid(), {C.B.typeI64(), ptrTy});
  auto* witnessPtrTy = C.B.typePtr(witnessFnTy);

  // A collection or string element takes one of the five fixed witnesses, whose
  // bodies `buchar_runtime.cpp` fills after the fragment link.
  //
  // Their addresses are taken without declaring them here first. Until
  // BUCLE/LOWER-1 that was a segfault: `fn_addr` on a name the BIR module does
  // not carry reached bir_to_llvm's fallback, which declared `void()`, and the
  // definer then asked that function for two arguments it did not have. The
  // fallback now declares the name with the signature `fn_addr` was already
  // given, so this is an ordinary external reference and the pre-declaration
  // that used to stand here is gone. This site is the one that exercises it.
  const char* fixed = nullptr;
  switch (elem_arc_kind(semTy)) {
    case 1: fixed = "buchar_elem_witness_string";   break;
    case 2: fixed = "buchar_elem_witness_dynarray"; break;
    case 3: fixed = "buchar_elem_witness_list";     break;
    case 4: fixed = "buchar_elem_witness_set";      break;
    case 5: fixed = "buchar_elem_witness_assoc";    break;
    default: break;
  }
  if (fixed) return C.B.fn_addr(fixed, witnessPtrTy);

  // An inline aggregate that owns ARC, or a sparse value (1-77), gets a witness
  // emitted by lowering; anything else is POD and installs nothing, which is
  // what keeps a POD map paying nothing for the discipline.
  const std::string witness = ensure_buchar_elem_witness(C, semTy);
  if (witness.empty()) return C.B.ptr_null(ptrTy);
  return C.B.fn_addr(witness, witnessPtrTy);
}

// The hash/equality witness ADDRESS for an assoc key type, or null when none is
// emitted. `buchar_assoc_new` installs it in the table, and since BUCHAR/5-41 the
// probes a loop inlines - `contains` and `value_addr` - receive it again at each
// call: a constant there makes the inlined probe call it directly, where the
// copy in the table is a load the optimizer cannot see through.
static ValueId assoc_key_witness(Context& C, const ::bucle::sem::Type* keyTy) {
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  auto* i64Ty = C.B.typeI64();
  auto* keyWitnessPtrTy = C.B.typePtr(
      C.B.typeFnV(i64Ty, {i64Ty, ptrTy, ptrTy}));
  const std::string keyWitnessName =
      ::bucle::lower::ops::impl_ensure_set_key_witness(
          C, keyTy, buchar_set_key_fns());
  return keyWitnessName.empty() ? C.B.ptr_null(keyWitnessPtrTy)
                                : C.B.fn_addr(keyWitnessName, keyWitnessPtrTy);
}

static ValueId emit_assoc_default_alloc(Context& C,
                                        const ::bucle::sem::Type* semTy) {
  if (!semTy || semTy->kind != ::bucle::sem::TypeKind::HashMap
      || semTy->params.size() < 2)
    return kNoValue;
  const auto* keyTy = semTy->params[0];
  const auto* valueTy = semTy->params[1];
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  auto* i64Ty = C.B.typeI64();
  ValueId keySize = C.B.size_of_ty(sem_to_bir_inline(C, keyTy));
  ValueId valueSize = C.B.size_of_ty(sem_to_bir_inline(C, valueTy));
  const ValueId keyDesc = assoc_elem_desc(C, keyTy);
  const ValueId valueDesc = assoc_elem_desc(C, valueTy);
  const ValueId keyWitness = assoc_key_witness(C, keyTy);
  return dynarray_rt_call(
      C, "buchar_assoc_new", ptrTy,
      {i64Ty, i64Ty, ptrTy, ptrTy, ptrTy},
      {keySize, valueSize, keyDesc, valueDesc, keyWitness});
}

// ─────────────────────────────────────────────────────────────────────────────
// BUCHAR/5-8a — sparse allocation at declaration (DG-5-C)
//
// Extents reach the runtime the same way for both kinds and for both constant and
// runtime forms: the declaration's own DIMS expressions are lowered through the
// expression callback and the resulting values are passed on. That is what makes
// `sparsearray[float, n, n]` with a runtime `n` work without a second code path —
// a compile-time extent simply lowers to a constant.
// ─────────────────────────────────────────────────────────────────────────────

// Lower the k-th DIMS item of a sparse type-spec node to a value; falls back to
// the interned compile-time extent, then to 0, when there is no expression to
// lower (e.g. an imported declaration carrying no AST).
static ValueId emit_sparse_extent_value(Context& C,
                                        const ::bucle::ast::BaseASTNode* typeNode,
                                        const ::bucle::sem::Type* semTy,
                                        std::size_t k) {
  auto* i64Ty = C.B.typeI64();
  // BUCHAR/5-48: an axis written `..` has no extent expression - its DIMS item
  // is the whole-axis marker - and starts at extent 0.
  const bool unstated = semTy && k < semTy->arrayDims.size()
      && semTy->arrayDims[k] == ::bucle::langs::buchar::sem::kDynExtentUnstated;
  if (typeNode && C.lowerExprCallback && !unstated) {
    const auto* cur = child_field(*typeNode, "DIMS");
    for (std::size_t i = 0; cur; ++i) {
      const auto* item = child_field(*cur, "ITEM");
      if (i == k && item) {
        C.lowerExprCallback(item);
        auto it = C.val.find(item);
        if (it != C.val.end() && it->second != kNoValue) return it->second;
        break;
      }
      cur = child_field(*cur, "NEXT");
    }
  }
  const long long known =
      (semTy && k < semTy->arrayDims.size()) ? semTy->arrayDims[k] : 0;
  (void)i64Ty;
  return C.B.const_i64(known < 0 ? 0 : known);
}

// The element descriptor `buchar_sparse_rt.c` decodes: the numeric domain in
// the low byte, the declared storage width in bytes above it, and an unsigned
// flag above that (BUCHAR/1-31). Three facts describe a sparse element, and
// they travel as one i64 so the ABI keeps one parameter per element.
//
// The width comes from core's `impl_scalar_storage_bytes`, which is the same
// number the layout sites stride the value buffers at. Recomputing it from the
// sem kind here would give the width model a second opinion, and a sparse
// buffer whose stride and whose description disagree is precisely the defect
// DG-1-23-A refused the type over.
//
// That helper answers 0 for a type that is not a scalar, which no sparse
// element can be: semantics refuses a non-numeric element where it is written,
// and every numeric kind it admits — integer at any width, real, complex, a
// scalar quantity — has a width there. The guard keeps the encoded size out of
// the one state the runtime cannot survive rather than describing a case that
// reaches it, because a zero stride would put every entry in slot 0.
static long long buchar_sparse_element_tag(const ::bucle::sem::Type* elemSemTy) {
  long long domain = 0;
  switch (::bucle::sem::domainOf(elemSemTy)) {
    case ::bucle::sem::NumericDomain::Integer: domain = 0; break;
    case ::bucle::sem::NumericDomain::Real:    domain = 1; break;
    case ::bucle::sem::NumericDomain::Complex: domain = 2; break;
    case ::bucle::sem::NumericDomain::None:    domain = 0; break;
  }
  const long long bytes =
      ::bucle::lower::ops::impl_scalar_storage_bytes(elemSemTy);
  const bool isUnsigned =
      elemSemTy && ::bucle::sem::helpers::isUnsignedIntKind(elemSemTy->kind);
  return domain | ((bytes > 0 ? bytes : 8) << 8) | (isUnsigned ? 1LL << 16 : 0LL);
}

// Allocate a default-empty, ARC-managed sparse value for a SparseArray or
// SparseMatrix sem type. `typeNode` is the declaration's type spec when available.
static ValueId emit_sparse_default_alloc(Context& C,
                                         const ::bucle::sem::Type* semTy,
                                         const ::bucle::ast::BaseASTNode* typeNode) {
  if (!semTy) return kNoValue;
  const bool isArray = semTy->kind == ::bucle::sem::TypeKind::SparseArray;
  const bool isMatrix = semTy->kind == ::bucle::sem::TypeKind::SparseMatrix;
  if (!isArray && !isMatrix) return kNoValue;

  const ::bucle::sem::Type* elemSemTy =
      semTy->params.empty() ? nullptr : semTy->params[0];
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  auto* i64Ty = C.B.typeI64();
  ::bucle::bir::Type* elemBir =
      elemSemTy ? sem_to_bir_inline(C, elemSemTy) : C.B.typeI8();
  ValueId elemSize = C.B.size_of_ty(elemBir);

  if (isMatrix) {
    // Rank is 2 by construction, so the two extents are positional and there is
    // no shape vector to fill afterwards.
    ValueId rows = emit_sparse_extent_value(C, typeNode, semTy, 0);
    ValueId cols = emit_sparse_extent_value(C, typeNode, semTy, 1);
    return dynarray_rt_call(C, "buchar_sparsematrix_new", ptrTy,
                            {i64Ty, i64Ty, i64Ty}, {rows, cols, elemSize});
  }

  const long long rank = semTy->dynArrayRank > 0 ? semTy->dynArrayRank : 1;
  ValueId sa = dynarray_rt_call(C, "buchar_sparsearray_new", ptrTy,
                                {i64Ty, i64Ty},
                                {C.B.const_i64(rank), elemSize});
  for (long long d = 0; d < rank; ++d) {
    ValueId ext = emit_sparse_extent_value(C, typeNode, semTy,
                                           static_cast<std::size_t>(d));
    dynarray_rt_call(C, "buchar_sparsearray_set_extent", C.B.typeVoid(),
                     {ptrTy, i64Ty, i64Ty},
                     {sa, C.B.const_i64(d), ext});
  }
  return sa;
}

// ─────────────────────────────────────────────────────────────────────────────
// BUCHAR/5-24 — default construction for an initializer-less class-1 declaration
//
// One dispatch over the ARC-pointer collection kinds, delegating to the same
// allocator each kind's local declaration path calls. Both callers — the local
// value-decl branches and the module-global deferred initializer — reach the
// collection through this, so "a global constructs like a local" holds because
// there is one construction site per kind, not because two sites were written to
// match. A kind that has no default form returns kNoValue and the caller leaves
// the storage as it found it.
// ─────────────────────────────────────────────────────────────────────────────
static ValueId emit_empty_arc_string(Context& C) {
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  auto* fn = find_function(C.M, "buchar_string_from_literal");
  if (!fn)
    fn = &C.B.createFunction(
        "buchar_string_from_literal",
        C.B.typeFnV(ptrTy, {ptrTy, C.B.typeI64()}));
  return C.B.call(*fn, {C.B.const_cstr(""), C.B.const_i64(0)}, ptrTy);
}

static ValueId emit_class1_default_value(Context& C,
                                         const ::bucle::sem::Type* semTy,
                                         const ::bucle::ast::BaseASTNode* typeNode,
                                         ::bucle::bir::Type* birType) {
  if (!semTy) return kNoValue;
  using K = ::bucle::sem::TypeKind;
  switch (semTy->kind) {
    case K::String:      return emit_empty_arc_string(C);
    case K::List:        return emit_list_default_alloc(C, semTy);
    case K::HashSet:     return emit_set_default_alloc(C, semTy);
    case K::HashMap:     return emit_assoc_default_alloc(C, semTy);
    case K::DynArray:
      // No initializer node: the core helper default-allocates a zeroed buffer,
      // shaped by the type's extents (runtime ones read from `typeNode`'s DIMS).
      return construct_dynarray_value(C, semTy, nullptr, birType, typeNode);
    case K::SparseArray:
    case K::SparseMatrix: return emit_sparse_default_alloc(C, semTy, typeNode);
    default:             return kNoValue;
  }
}

// BUCHAR/5-26 and BUCHAR/1-30: see the declaration near the top of this file.
//
// The walk mirrors emit_aggregate_arc_walk's addressing exactly — a Record/Tuple
// member is a gep_struct on the aggregate's BIR struct, a StaticArray element a
// gep_array on its inline [n x elem] buffer — so every member is constructed at
// the very address the copy-in and destroy witnesses later visit. Diverging here
// would construct one slot and release another.
//
// Every ARC-pointer leaf is constructed: the four collections, since 1-30
// `string`, and since 1-77 the two sparse kinds. An `array` member is an inline
// value needing no allocation of its own (its elements are visited). A sparse
// member was once left out on the grounds that semantics refuses to index one
// through a member, but `.nnz`, `.add` and every other member call reach it, so a
// null sparse leaf segfaulted on first use exactly as a null collection did.
//
// `typeNode` is deliberately null: a member has no declaration-site type spec to
// read runtime extents from, because a runtime extent expression belongs to the
// aggregate's *declaration* scope, not to the construction site. Semantics
// rejects a runtime-extent dynarray member (SG1) before lowering, so this walk
// only ever sees compile-time extents, which the core allocator reads from the
// interned `arrayDims`.
static void construct_arc_value_at(Context& C, ValueId addr,
                                   const ::bucle::sem::Type* semTy) {
  using K = ::bucle::sem::TypeKind;
  if (!semTy || addr == kNoValue) return;
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  switch (semTy->kind) {
    case K::String:
    case K::DynArray:
    case K::List:
    case K::HashSet:
    case K::HashMap:
    case K::SparseArray:
    case K::SparseMatrix: {
      ValueId v = emit_class1_default_value(C, semTy, nullptr,
                                            sem_to_bir(C, semTy));
      if (v != kNoValue) C.B.store_ty(ptrTy, addr, v);
      break;
    }
    case K::Record: {
      ::bucle::bir::Type* birTy = sem_to_bir(C, semTy);
      for (std::size_t i = 0; i < semTy->fieldTypes.size(); ++i) {
        const auto* ft = semTy->fieldTypes[i];
        if (!ft || !::bucle::sem::helpers::transitivelyOwnsArc(ft)) continue;
        construct_arc_value_at(
            C, C.B.gep_struct(birTy, addr, static_cast<unsigned>(i)), ft);
      }
      break;
    }
    case K::Tuple: {
      ::bucle::bir::Type* birTy = sem_to_bir(C, semTy);
      for (std::size_t i = 0; i < semTy->params.size(); ++i) {
        const auto* et = semTy->params[i];
        if (!et || !::bucle::sem::helpers::transitivelyOwnsArc(et)) continue;
        construct_arc_value_at(
            C, C.B.gep_struct(birTy, addr, static_cast<unsigned>(i)), et);
      }
      break;
    }
    case K::StaticArray: {
      const auto* elemTy = semTy->params.empty() ? nullptr : semTy->params[0];
      if (!elemTy || !::bucle::sem::helpers::transitivelyOwnsArc(elemTy)) break;
      ::bucle::bir::Type* inlineTy = sem_to_bir_inline(C, semTy);
      const long long n = semTy->arraySize > 0 ? semTy->arraySize : 0;
      for (long long i = 0; i < n; ++i)
        construct_arc_value_at(
            C, C.B.gep_array(inlineTy, addr, C.B.const_i64(i)), elemTy);
      break;
    }
    default: break;
  }
}

// Materialise an element-valued argument into a fresh inline temp slot (stored BY
// VALUE) and return its address (i8*). Mirrors the list elemArgToPtr discipline.
static ValueId emit_set_elem_to_ptr(Context& C, const ::bucle::sem::Type* elemSemTy,
                                    const ::bucle::ast::BaseASTNode* argN) {
  ::bucle::bir::Type* elemInlineBir =
      elemSemTy ? sem_to_bir_inline(C, elemSemTy) : C.B.typeI8();
  lower_operand_once(C, argN);
  ValueId tmp = C.B.alloca_ty_hoisted(elemInlineBir,
                                      &C.currentFn->blocks.front(),
                                      C.allocaInsertIdx);
  if (elemSemTy && elemSemTy->kind == ::bucle::sem::TypeKind::TaggedUnion) {
    if (buchar_store_variant_staging(C, tmp, elemSemTy, argN))
      C.noteArcAggregateTemp(tmp, elemSemTy);
  } else if (elemSemTy && elemSemTy->kind == ::bucle::sem::TypeKind::FixedString) {
    ::bucle::lower::ops::impl_initialize_fixed_string(
        C, tmp, elemSemTy, argN);
  } else if (elemSemTy && elemSemTy->kind == ::bucle::sem::TypeKind::StaticArray
             && !elemSemTy->params.empty()) {
    ValueId srcAddr = kNoValue;
    auto ait = C.addr.find(argN);
    if (ait != C.addr.end()) srcAddr = ait->second;
    if (srcAddr == kNoValue) {
      auto vit = C.val.find(argN);
      if (vit != C.val.end()) srcAddr = vit->second;
    }
    if (srcAddr != kNoValue)
      C.B.memcpy(tmp, srcAddr, C.B.size_of_ty(elemInlineBir));
  } else if (!buchar_copy_aggregate(
                 C, elemSemTy, tmp, argN, /*sourceIsBorrowed=*/true,
                 /*destinationIsStagingBuffer=*/true)) {
    // 1-22 (DG-1-22-C): staging buffer — the set runtime copies in through the
    // element witness it was marked with, exactly as the list path does.
    // BUCHAR/5-38: through the same widening the list staging takes, so an
    // integer key of a `bigint` set or assoc is a handle, not a machine word.
    auto vit = C.val.find(argN);
    if (vit != C.val.end() && vit->second != kNoValue)
      C.B.store_ty(elemInlineBir, tmp,
                   buchar_widen_value_for_typed_store(
                       C, argN, elemSemTy, vit->second));
  }
  return tmp;
}

// Declaration init for a `set[T]` local: allocate the pointer slot, then use a
// constructor/initializer's value (owned rvalue → move) or default-construct an
// empty set. Shared by the single- and grouped-declaration branches.
static void emit_set_decl_init(Context& C, const ::bucle::sem::Symbol* sym,
                               const ::bucle::sem::Type* semType,
                               const ::bucle::ast::BaseASTNode* valNode) {
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  ValueId slot = promoted_slot(C, sym);
  if (slot == kNoValue) slot = C.B.alloca_ty_hoisted(ptrTy, &C.currentFn->blocks.front(),
                                        C.allocaInsertIdx);
  C.slots[sym] = slot;
  // 5-22: hoisted null-init so an untaken-branch / pre-decl slot reads null.
  C.B.store_null_hoisted(ptrTy, slot, &C.currentFn->blocks.front(), C.allocaInsertIdx);
  ValueId set = kNoValue;
  if (valNode && C.lowerExprCallback) {
    C.lowerExprCallback(valNode);
    auto vit = C.val.find(valNode);
    if (vit != C.val.end()) set = vit->second;
    // Owned rvalue (set[T](...)) moves; borrowed-source deep clone is S-5
    // (copyin_arc_decl_value passes HashSet through unchanged for now).
    set = copyin_arc_decl_value(C, valNode, semType, set);
  }
  if (set == kNoValue) set = emit_set_default_alloc(C, semType);
  if (set == kNoValue) set = C.B.ptr_null(ptrTy);
  C.B.store_ty(ptrTy, slot, set);
}

static void emit_assoc_decl_init(Context& C, const ::bucle::sem::Symbol* sym,
                                 const ::bucle::sem::Type* semType,
                                 const ::bucle::ast::BaseASTNode* valNode) {
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  ValueId slot = promoted_slot(C, sym);
  if (slot == kNoValue)
    slot = C.B.alloca_ty_hoisted(ptrTy, &C.currentFn->blocks.front(),
                                 C.allocaInsertIdx);
  C.slots[sym] = slot;
  C.B.store_null_hoisted(ptrTy, slot, &C.currentFn->blocks.front(),
                         C.allocaInsertIdx);
  ValueId assoc = kNoValue;
  if (valNode && C.lowerExprCallback) {
    C.lowerExprCallback(valNode);
    auto it = C.val.find(valNode);
    if (it != C.val.end()) assoc = it->second;
    assoc = copyin_arc_decl_value(C, valNode, semType, assoc);
  }
  if (assoc == kNoValue) assoc = emit_assoc_default_alloc(C, semType);
  if (assoc == kNoValue) assoc = C.B.ptr_null(ptrTy);
  C.B.store_ty(ptrTy, slot, assoc);
}

// ─────────────────────────────────────────────────────────────────────────────
// impl_buchar_lower_sparsematrix_construct  (BUCHAR/5-8a)
// `sparsematrix[T, n, m](k)` — finalise a COO `sparsearray` into CSR. With no
// argument this is the empty-matrix form and is identical to a declaration.
//
// Source and destination ELEMENT DESCRIPTORS are passed rather than inferred
// from element width: i64 and f64 are both eight bytes, while widening into a
// complex destination changes the payload width to sixteen. The fragment owns
// these language-local tags and converts each source value before CSR merging.
//
// BUCHAR/1-31: a descriptor is (domain, declared storage bytes, signedness),
// not the domain alone. The domain used to be the whole of it, which is exactly
// why a narrow integer element was refused (DG-1-23-A) — the fragment sized
// every buffer from the domain and copied one int64 or one double per element,
// while every other collection strides its buffer at the declared width. Width
// and signedness ride in the high bits of the same i64 the domain always
// occupied, so the ABI keeps one parameter per element.
// ─────────────────────────────────────────────────────────────────────────────
void impl_buchar_lower_sparsematrix_construct(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& argumentsField) {
  if (!C.S) return;
  const ::bucle::sem::Type* semTy = nullptr;
  auto it = C.S->resolvedType.find(&node);
  if (it != C.S->resolvedType.end()) semTy = it->second;
  if (!semTy || semTy->kind != ::bucle::sem::TypeKind::SparseMatrix) return;

  const auto* typeNode = child_field(node, "TYPE");
  const auto args = collect_sequence_items(child_field(node, argumentsField));
  // BUCHAR/1-77: both results are a +1 no symbol names, as a collection
  // constructor's is (1-11/R1), so the enclosing frame releases them unless a
  // site that takes ownership withdraws them with consumeArcTemp. Unregistered,
  // every use that only borrowed the value - a member read, an operand, a
  // container insertion, which copies its argument in - leaked it.
  if (args.empty()) {
    C.val[&node] = emit_sparse_default_alloc(C, semTy, typeNode);
    C.noteArcTemp(C.val[&node]);
    return;
  }
  if (C.lowerExprCallback) C.lowerExprCallback(args[0]);
  auto vit = C.val.find(args[0]);
  if (vit == C.val.end() || vit->second == kNoValue) return;

  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  auto* i64Ty = C.B.typeI64();
  ValueId rows = emit_sparse_extent_value(C, typeNode, semTy, 0);
  ValueId cols = emit_sparse_extent_value(C, typeNode, semTy, 1);
  const ::bucle::sem::Type* destinationElemTy =
      semTy->params.empty() ? nullptr : semTy->params[0];
  const ::bucle::sem::Type* sourceTy = nullptr;
  auto sourceIt = C.S->resolvedType.find(args[0]);
  if (sourceIt != C.S->resolvedType.end()) sourceTy = sourceIt->second;
  const ::bucle::sem::Type* sourceElemTy =
      sourceTy && !sourceTy->params.empty() ? sourceTy->params[0] : nullptr;
  C.val[&node] = dynarray_rt_call(
      C, "buchar_sparsematrix_finalize", ptrTy,
      {ptrTy, i64Ty, i64Ty, i64Ty, i64Ty},
      {vit->second, rows, cols,
       C.B.const_i64(buchar_sparse_element_tag(sourceElemTy)),
       C.B.const_i64(buchar_sparse_element_tag(destinationElemTy))});
  C.noteArcTemp(C.val[&node]);
}

// ─────────────────────────────────────────────────────────────────────────────
// impl_buchar_lower_set_construct
// Lowers `set[T]( e1, …, en )`: allocate an empty ARC-managed set, then add each
// positional initializer element (value-copied in). The result (i8*) is exposed
// in C.val[node] as an rvalue with refcount 1 (balanced by scope-exit release).
// ─────────────────────────────────────────────────────────────────────────────
void impl_buchar_lower_set_construct(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& argumentsField) {
  if (!C.S) return;
  const ::bucle::sem::Type* semTy = nullptr;
  auto it = C.S->resolvedType.find(&node);
  if (it != C.S->resolvedType.end()) semTy = it->second;
  if (!semTy || semTy->kind != ::bucle::sem::TypeKind::HashSet) return;

  ValueId set = emit_set_default_alloc(C, semTy);
  if (set == kNoValue) return;

  const ::bucle::sem::Type* elemSemTy =
      semTy->params.empty() ? nullptr : semTy->params[0];
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  auto* i64Ty = C.B.typeI64();
  auto args = collect_sequence_items(child_field(node, argumentsField));

  // BUCHAR/5-18: single collection-typed arg → flatten the source and add
  // (the set deduplicates as it inserts).
  if (const ::bucle::sem::Type* srcColl =
          buchar_single_collection_arg_type(C, args, elemSemTy)) {
    const ::bucle::sem::Type* srcElem =
        srcColl->params.empty() ? nullptr : srcColl->params[0];
    buchar_walk_source_elements(
        C, args[0], srcColl, [&](ValueId elemAddr) {
          ValueId ep =
              buchar_convert_elem_to_temp(C, elemSemTy, srcElem, elemAddr);
          dynarray_rt_call(C, "buchar_set_add", i64Ty, {ptrTy, ptrTy}, {set, ep});
        });
    C.noteArcTemp(set);   // 1-11/R1: `buchar_set_new` returns a +1 no symbol names
    C.val[&node] = set;
    return;
  }

  for (const auto* argN : args) {
    if (!argN) continue;
    ValueId ep = emit_set_elem_to_ptr(C, elemSemTy, argN);
    dynarray_rt_call(C, "buchar_set_add", i64Ty, {ptrTy, ptrTy}, {set, ep});
  }
  C.noteArcTemp(set);   // 1-11/R1: as above
  C.val[&node] = set;
}

void impl_buchar_lower_assoc_construct(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& argumentsField) {
  const auto* semTy = resolved_type(C, &node);
  if (!semTy || semTy->kind != ::bucle::sem::TypeKind::HashMap) return;
  ValueId assoc = lower_assoc_construct_items(
      C, semTy, child_field(node, argumentsField));
  if (assoc == kNoValue) return;
  C.noteArcTemp(assoc);
  C.val[&node] = assoc;
}

// ─────────────────────────────────────────────────────────────────────────────
// BUCHAR/5-18 array / dynarray conversion constructors
// `array[T, d…](src)` / `dynarray[T, d…](src)` flatten a source collection into a
// fixed-shape target. The static-array form exposes its filled inline buffer via
// C.addr[node] so the existing decl-init "whole static-array copy-by-value" path
// copies it into the slot; the dynarray form produces an owned pointer in
// C.val[node] which the dynarray decl-init moves.
// ─────────────────────────────────────────────────────────────────────────────

// The exact runtime element count of a source collection (for the length guard).
// StaticArray is a compile-time constant; the others load the collection and query
// its runtime length (a set reports its distinct-element count).
static ValueId buchar_source_element_count(
    Context& C, const ::bucle::ast::BaseASTNode* srcNode,
    const ::bucle::sem::Type* collTy) {
  auto* i64Ty = C.B.typeI64();
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  switch (collTy->kind) {
    case ::bucle::sem::TypeKind::StaticArray:
      return C.B.const_i64(buchar_static_array_element_count(collTy));
    case ::bucle::sem::TypeKind::DynArray: {
      ValueId p = load_dynarray_ptr(C, srcNode);
      return p == kNoValue ? kNoValue
          : dynarray_rt_call(C, "buchar_dynarray_len", i64Ty, {ptrTy}, {p});
    }
    case ::bucle::sem::TypeKind::List: {
      ValueId p = load_dynarray_ptr(C, srcNode);
      return p == kNoValue ? kNoValue
          : dynarray_rt_call(C, "buchar_list_len", i64Ty, {ptrTy}, {p});
    }
    case ::bucle::sem::TypeKind::HashSet: {
      ValueId p = load_dynarray_ptr(C, srcNode);
      return p == kNoValue ? kNoValue
          : dynarray_rt_call(C, "buchar_set_len", i64Ty, {ptrTy}, {p});
    }
    case ::bucle::sem::TypeKind::View: {
      // 5-23: a view's length is product(shape), not a single `len` field.
      ValueId addr = buchar_view_addr(C, srcNode);
      if (addr == kNoValue) return kNoValue;
      return buchar_view_length(C, collTy, addr);
    }
    default:
      return kNoValue;
  }
}

// Trap at runtime when a conversion source length (`got`) does not match the
// fixed target element count (`want`). Emitted only when at least one side is a
// runtime value (a fully static mismatch is an SG1 compile-time diagnostic).
static void buchar_emit_convert_length_guard(Context& C, ValueId got,
                                             ValueId want) {
  if (got == kNoValue || want == kNoValue || !C.currentFn) return;
  auto* i64Ty = C.B.typeI64();
  ValueId ne = C.B.icmp_i64(ICmpPred::NE, got, want);
  // createBlock moves the builder's insertion point, so branch from the captured
  // predecessor, not from whichever block was created last.
  auto* preBB = C.B.BB;
  auto& errBB = C.B.createBlock(*C.currentFn, C.freshLabel("convert.len.err"));
  auto& okBB  = C.B.createBlock(*C.currentFn, C.freshLabel("convert.len.ok"));
  C.B.positionAtEnd(preBB);
  C.B.cond_br(ne, errBB.name, okBB.name);
  C.B.positionAtEnd(&errBB);
  dynarray_rt_call(C, "buchar_collection_convert_length_error", C.B.typeVoid(),
                   {i64Ty, i64Ty}, {got, want});
  C.B.br(okBB.name);  // the helper exits(1); keep the CFG well-formed
  C.B.positionAtEnd(&okBB);
}

// BUCHAR/1-13 (DG-1-13-B): trap at run time when the operand of a checked
// narrow cast does not fit the type it names. Emitted only when the operand is
// not a compile-time constant — a constant is decided in sem
// (buchar_check_narrow_int_literal), so a program that reaches here genuinely
// could not be decided earlier. The value flows through unchanged: the cast
// asserts a range, it does not reduce one.
static void buchar_emit_narrow_cast_guard(Context& C, ValueId value,
                                          const ::bucle::sem::Type* target) {
  if (value == kNoValue || !C.currentFn || !target) return;
  auto* i64Ty = C.B.typeI64();
  const bool isUnsigned =
      ::bucle::sem::helpers::isUnsignedIntKind(target->kind);
  const unsigned bits = target->intWidth;
  const long long low  = isUnsigned ? 0LL : -(1LL << (bits - 1));
  const long long high = isUnsigned ? ((1LL << bits) - 1)
                                    : ((1LL << (bits - 1)) - 1);

  // out = value < low || value > high
  ValueId tooLow  = C.B.icmp_i64(ICmpPred::SLT, value, C.B.const_i64(low));
  ValueId tooHigh = C.B.icmp_i64(ICmpPred::SGT, value, C.B.const_i64(high));
  ValueId out = C.B.or_i64(tooLow, tooHigh);

  // createBlock moves the insertion point, so branch from the captured
  // predecessor rather than from whichever block was created last.
  auto* preBB = C.B.BB;
  auto& errBB = C.B.createBlock(*C.currentFn, C.freshLabel("narrow.cast.err"));
  auto& okBB  = C.B.createBlock(*C.currentFn, C.freshLabel("narrow.cast.ok"));
  C.B.positionAtEnd(preBB);
  C.B.cond_br(out, errBB.name, okBB.name);
  C.B.positionAtEnd(&errBB);
  dynarray_rt_call(C, "buchar_narrow_cast_range_error", C.B.typeVoid(),
                   {i64Ty, i64Ty, i64Ty, C.B.typePtr(C.B.typeI8())},
                   {value, C.B.const_i64(low), C.B.const_i64(high),
                    C.B.const_cstr(target->name)});
  C.B.br(okBB.name);  // the helper exits(1); keep the CFG well-formed
  C.B.positionAtEnd(&okBB);
}

// impl_buchar_lower_array_construct — `array[T, d…](src)`. Allocate the inline
// target buffer, flatten the source into it row-major (with a runtime length
// guard for dynamic sources), and expose the buffer address for the decl copy.
void impl_buchar_lower_array_construct(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& argumentsField) {
  if (!C.S || !C.currentFn) return;
  const ::bucle::sem::Type* semTy = nullptr;
  auto it = C.S->resolvedType.find(&node);
  if (it != C.S->resolvedType.end()) semTy = it->second;
  if (!semTy || semTy->kind != ::bucle::sem::TypeKind::StaticArray
      || semTy->params.empty())
    return;
  const ::bucle::sem::Type* elemSemTy = semTy->params[0];
  ::bucle::bir::Type* elemBir = sem_to_bir_storage(C, elemSemTy);
  long long total = semTy->arraySize > 0 ? semTy->arraySize : 1;
  ValueId buf = C.B.alloca_array_const(elemBir, total,
                                       &C.currentFn->blocks.front(),
                                       C.allocaInsertIdx);
  auto args = collect_sequence_items(child_field(node, argumentsField));
  // Zero-init an ARC-element buffer so the later decl copy-in sees valid slots.
  // BUCHAR/1-10: also zero-init when there are NO arguments. Sem treats the
  // no-argument form as a default-zero target
  // (buchar_check_collection_ctor_conversion returns early on argCount == 0), but
  // nothing filled the buffer, so a POD-element `array[int, 3]()` handed the decl
  // copy whatever the stack held — a silent wrong answer, not a crash. A source
  // argument always covers the whole buffer (the conversion is length-guarded), so
  // the memset is confined to the case that needs it.
  if (::bucle::sem::helpers::transitivelyOwnsArc(elemSemTy) || args.empty())
    C.B.memset(buf, C.B.const_i64(0), C.B.size_of_ty(sem_to_bir_inline(C, semTy)));

  if (const ::bucle::sem::Type* srcColl =
          buchar_single_collection_arg_type(C, args, elemSemTy)) {
    const ::bucle::sem::Type* srcElem =
        srcColl->params.empty() ? nullptr : srcColl->params[0];
    // Dynamic-length sources need a runtime count == total guard (a static
    // source's mismatch is already an SG1 compile-time error).
    if (srcColl->kind != ::bucle::sem::TypeKind::StaticArray) {
      ValueId srcCount = buchar_source_element_count(C, args[0], srcColl);
      buchar_emit_convert_length_guard(C, srcCount, C.B.const_i64(total));
    }
    auto* i64Ty = C.B.typeI64();
    ValueId destIdxSlot = C.B.alloca_ty_hoisted(i64Ty, &C.currentFn->blocks.front(),
                                                C.allocaInsertIdx);
    C.B.store_ty(i64Ty, destIdxSlot, C.B.const_i64(0));
    buchar_walk_source_elements(
        C, args[0], srcColl, [&](ValueId elemAddr) {
          ValueId di = C.B.load_ty(i64Ty, destIdxSlot);
          ValueId dst = C.B.gep(elemBir, buf, di);
          buchar_store_converted_elem(C, elemSemTy, srcElem, dst, elemAddr,
                                      /*destinationOwns=*/true);
          C.B.store_ty(i64Ty, destIdxSlot, C.B.add_i64(di, C.B.const_i64(1)));
        });
  }
  // BUCLE/RUNTIME-9: the conversion now copies its ARC elements in, so this buffer
  // OWNS them and is an owned aggregate rvalue like a record construct temp — it
  // must release them at the statement boundary unless a consumer moves it. The
  // declaration path copies in from here and leaves the temp to drain; the tuple
  // and record field arms classify the constructor as owned and withdraw it.
  if (::bucle::sem::helpers::transitivelyOwnsArc(semTy)) {
    (void)ensure_buchar_aggregate_elem_witness(C, semTy);
    C.noteArcAggregateTemp(buf, semTy);
  }
  C.addr[&node] = buf;
  C.val[&node] = buf;
}

// impl_buchar_lower_dynarray_construct — `dynarray[T, d…](src)`. Allocate the
// shaped (default-zero) dynarray, flatten the source into its flat storage (with a
// runtime length guard), and expose the owned pointer as an rvalue.
void impl_buchar_lower_dynarray_construct(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& argumentsField) {
  if (!C.S || !C.currentFn) return;
  const ::bucle::sem::Type* semTy = nullptr;
  auto it = C.S->resolvedType.find(&node);
  if (it != C.S->resolvedType.end()) semTy = it->second;
  if (!semTy || semTy->kind != ::bucle::sem::TypeKind::DynArray
      || semTy->params.empty())
    return;
  const ::bucle::sem::Type* elemSemTy = semTy->params[0];
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  auto* i64Ty = C.B.typeI64();
  ::bucle::bir::Type* birType = sem_to_bir(C, semTy);
  // Allocate a shaped, default-zero dynarray (reusing the 5-19 extent lowering via
  // the constructor's TYPE child), then fill it in place.
  ValueId arr = construct_dynarray_value(C, semTy, /*valNode=*/nullptr, birType,
                                         child_field(node, "TYPE"));
  ValueId total = dynarray_rt_call(C, "buchar_dynarray_len", i64Ty, {ptrTy}, {arr});

  auto args = collect_sequence_items(child_field(node, argumentsField));
  if (const ::bucle::sem::Type* srcColl =
          buchar_single_collection_arg_type(C, args, elemSemTy)) {
    const ::bucle::sem::Type* srcElem =
        srcColl->params.empty() ? nullptr : srcColl->params[0];
    ValueId srcCount = buchar_source_element_count(C, args[0], srcColl);
    buchar_emit_convert_length_guard(C, srcCount, total);
    ValueId destIdxSlot = C.B.alloca_ty_hoisted(i64Ty, &C.currentFn->blocks.front(),
                                                C.allocaInsertIdx);
    C.B.store_ty(i64Ty, destIdxSlot, C.B.const_i64(0));
    buchar_walk_source_elements(
        C, args[0], srcColl, [&](ValueId elemAddr) {
          ValueId di = C.B.load_ty(i64Ty, destIdxSlot);
          ValueId dst = dynarray_rt_call(C, "buchar_dynarray_flat_addr", ptrTy,
                                         {ptrTy, i64Ty}, {arr, di});
          buchar_store_converted_elem(C, elemSemTy, srcElem, dst, elemAddr,
                                      /*destinationOwns=*/true);
          C.B.store_ty(i64Ty, destIdxSlot, C.B.add_i64(di, C.B.const_i64(1)));
        });
  }
  C.val[&node] = arr;
}

// ─────────────────────────────────────────────────────────────────────────────
// impl_buchar_lower_view_construct — `view[T, s1…sM](src)` (BUCHAR/5-23).
// Builds a non-owning strided descriptor over `src`'s existing storage. Nothing
// is allocated for the elements and no ARC traffic is emitted: a view never owns.
//
// Source strides are row-major and derived from the source's own extents, which
// is where the Tier B split lands — the *extent accessor* is language-supplied
// (`buchar_dynarray_dimension` / compile-time `arrayDims`), while the offset and
// stride arithmetic below is generic.
//
//   srcStride[M-1] = 1,  srcStride[k] = srcStride[k+1] * extent[k+1]
//   data           = base + Sum lower[k] * srcStride[k]
//   a range axis contributes shape = upper - lower + 1 (CLOSED bounds, DG-5-W)
//                              and stride = srcStride[k]
//   a fixed axis contributes nothing but its offset term (rank reduction)
//
// Lifetime is unchecked by design (DG-5-S option 1): the descriptor borrows the
// source's buffer, so a later `resize` or scope exit of the source dangles it.
void impl_buchar_lower_view_construct(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& argumentsField) {
  if (!C.S) return;
  auto tit = C.S->resolvedType.find(&node);
  const ::bucle::sem::Type* viewTy =
      (tit != C.S->resolvedType.end()) ? tit->second : nullptr;
  if (!viewTy || viewTy->kind != ::bucle::sem::TypeKind::View) return;

  const auto args = collect_sequence_items(child_field(node, argumentsField));
  if (args.size() != 1) return;
  const ::bucle::ast::BaseASTNode* srcNode = args[0];

  const ::bucle::sem::Type* srcTy = nullptr;
  {
    auto it = C.S->resolvedType.find(srcNode);
    if (it != C.S->resolvedType.end()) srcTy = it->second;
    if (!srcTy) {
      auto sit = C.S->resolvedSymbol.find(srcNode);
      if (sit != C.S->resolvedSymbol.end() && sit->second)
        srcTy = sit->second->declaredType;
    }
  }
  if (!srcTy) return;

  auto* i64Ty = C.B.typeI64();
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  const ::bucle::sem::Type* elemSemTy =
      viewTy->params.empty() ? nullptr : viewTy->params[0];
  // BUCHAR/1-23: storage width — this types both the descriptor's data pointer
  // and the GEP that offsets it to the slice origin.
  ::bucle::bir::Type* elemBir =
      elemSemTy ? sem_to_bir_inline(C, elemSemTy) : C.B.typeI8();

  // Source base pointer and (for a dynarray) its handle.
  ValueId dynColl = kNoValue;
  ValueId base = kNoValue;
  long long srcRank = 0;
  if (srcTy->kind == ::bucle::sem::TypeKind::StaticArray) {
    srcRank = static_cast<long long>(srcTy->arrayDims.size());
    base = buchar_expr_addr_or_value(C, srcNode, /*preferAddr=*/true);
  } else if (srcTy->kind == ::bucle::sem::TypeKind::DynArray) {
    srcRank = srcTy->dynArrayRank;
    dynColl = load_dynarray_ptr(C, srcNode);
    if (dynColl == kNoValue) return;
    base = dynarray_rt_call(C, "buchar_dynarray_flat_addr", ptrTy,
                            {ptrTy, i64Ty}, {dynColl, C.B.const_i64(0)});
  }
  if (base == kNoValue || srcRank <= 0) return;

  const auto specs = collect_sequence_items(child_field(node, "SPECS"));
  if (static_cast<long long>(specs.size()) != srcRank) return;

  // Row-major source strides, innermost axis first.
  std::vector<ValueId> srcStride(static_cast<std::size_t>(srcRank), kNoValue);
  srcStride[static_cast<std::size_t>(srcRank - 1)] = C.B.const_i64(1);
  for (long long k = srcRank - 2; k >= 0; --k) {
    ValueId nextExtent = buchar_source_extent(C, srcTy, dynColl, k + 1);
    srcStride[static_cast<std::size_t>(k)] =
        C.B.mul_i64(srcStride[static_cast<std::size_t>(k + 1)], nextExtent);
  }

  auto lowerBound = [&](const ::bucle::ast::BaseASTNode* b) -> ValueId {
    if (!b) return kNoValue;
    if (C.lowerExprCallback) C.lowerExprCallback(b);
    auto it = C.val.find(b);
    return (it != C.val.end()) ? it->second : kNoValue;
  };

  ValueId offset = C.B.const_i64(0);
  std::vector<ValueId> outShape;
  std::vector<ValueId> outStride;
  for (long long k = 0; k < srcRank; ++k) {
    const ::bucle::ast::BaseASTNode* spec = specs[static_cast<std::size_t>(k)];
    std::string isRange;
    spec->getFieldStr("is_range", isRange);
    const ::bucle::ast::BaseASTNode* loN = child_field(*spec, "LOWER");
    const ::bucle::ast::BaseASTNode* hiN = child_field(*spec, "UPPER");

    ValueId lo = lowerBound(loN);
    if (lo == kNoValue) lo = C.B.const_i64(0);
    offset = C.B.add_i64(offset,
        C.B.mul_i64(lo, srcStride[static_cast<std::size_t>(k)]));

    if (isRange != "true") continue;          // fixed index: axis dropped
    ValueId hi = lowerBound(hiN);
    if (hi == kNoValue)                        // open upper end: last valid index
      hi = C.B.sub_i64(buchar_source_extent(C, srcTy, dynColl, k), C.B.const_i64(1));
    // Closed bounds: extent = hi - lo + 1. A reversed range yields <= 0, which the
    // foreach/length paths treat as empty (minor rule, 5-23).
    outShape.push_back(C.B.add_i64(C.B.sub_i64(hi, lo), C.B.const_i64(1)));
    outStride.push_back(srcStride[static_cast<std::size_t>(k)]);
  }
  if (outShape.empty()) return;                // rank 0 — rejected by semantics

  // Materialize the descriptor.
  ::bucle::bir::Type* birTy = sem_to_bir(C, viewTy);
  ValueId slot = C.B.alloca_ty_hoisted(birTy, &C.currentFn->blocks.front(),
                                       C.allocaInsertIdx);
  C.B.store_ty(C.B.typePtr(elemBir), C.B.gep_struct(birTy, slot, 0),
               C.B.gep(elemBir, base, offset));
  ValueId shapeVec  = C.B.gep_struct(birTy, slot, 1);
  ValueId strideVec = C.B.gep_struct(birTy, slot, 2);
  for (std::size_t j = 0; j < outShape.size(); ++j) {
    C.B.store_ty(i64Ty, C.B.gep(i64Ty, shapeVec,
                                C.B.const_i64(static_cast<long long>(j))),
                 outShape[j]);
    C.B.store_ty(i64Ty, C.B.gep(i64Ty, strideVec,
                                C.B.const_i64(static_cast<long long>(j))),
                 outStride[j]);
  }
  C.addr[&node] = slot;
  C.val[&node]  = C.B.load_ty(birTy, slot);
}

// BUCHAR/1-37: the (data, length) view both string kinds present to the checked
// byte kernels. An ARC string's value is its handle; a fixed-capacity string's
// is the address of its inline storage. Both answers are kNoValue on failure.
//
// BUCHAR/1-88: split from its node-lowering caller below, because a string
// reached through a member is a value in hand - a field's loaded handle or
// inline storage, an export's global - and has no node of its own to lower.
static bool buchar_string_value_byte_view(Context& C,
                                          const ::bucle::sem::Type* srcTy,
                                          ValueId value,
                                          ValueId& data, ValueId& length) {
  data = kNoValue;
  length = kNoValue;
  if (!srcTy || value == kNoValue) return false;
  const bool fixed = srcTy->kind == ::bucle::sem::TypeKind::FixedString;
  if (!fixed && srcTy->kind != ::bucle::sem::TypeKind::String) return false;
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  auto* i64Ty = C.B.typeI64();
  data = dynarray_rt_call(
      C, fixed ? "bucle_fixed_string_data" : "bucle_string_arc_data",
      ptrTy, {ptrTy}, {value});
  length = dynarray_rt_call(
      C, fixed ? "bucle_fixed_string_length" : "buchar_string_length",
      i64Ty, {ptrTy}, {value});
  return true;
}

static bool buchar_string_byte_view(Context& C,
                                    const ::bucle::ast::BaseASTNode* srcNode,
                                    const ::bucle::sem::Type* srcTy,
                                    ValueId& data, ValueId& length) {
  data = kNoValue;
  length = kNoValue;
  if (!srcNode || !srcTy) return false;
  if (srcTy->kind != ::bucle::sem::TypeKind::FixedString
      && srcTy->kind != ::bucle::sem::TypeKind::String) return false;
  lower_operand_once(C, srcNode);
  auto vit = C.val.find(srcNode);
  if (vit == C.val.end()) return false;
  return buchar_string_value_byte_view(C, srcTy, vit->second, data, length);
}

// A byte index or slice bound as the kernels' i64. Semantics admits every
// integer kind, so a narrow one is widened by its signedness first.
static ValueId buchar_string_index_i64(Context& C,
                                       const ::bucle::ast::BaseASTNode* n) {
  if (!n) return kNoValue;
  lower_operand_once(C, n);
  auto vit = C.val.find(n);
  if (vit == C.val.end() || vit->second == kNoValue) return kNoValue;
  ValueId value = vit->second;
  const ::bucle::sem::Type* ty = resolved_type(C, n);
  if (ty && ty->kind != ::bucle::sem::TypeKind::Integer
      && ty->intWidth > 0 && ty->intWidth < 64) {
    const bool isUnsigned = !(ty->kind == ::bucle::sem::TypeKind::Byte
                              || ty->kind == ::bucle::sem::TypeKind::Shortint);
    value = C.B.widen_int(value, isUnsigned);
  }
  return value;
}

// BUCHAR/5-36: an `array` element offset is
//   ((i0 * d1 + i1) * d2 + i2) * ... * dN + iN
// with each index first passed through bucle_array_index against its own
// axis's extent - per axis rather than the flat offset against the product,
// because `a[0, 5]` of an `array[int, 2, 3]` lands inside the buffer and is
// still out of range, exactly as dynarray addressing checks it. Before this
// phase the offset was unchecked, so a run-time index past the extent read
// whatever followed the array and the program went on. Semantics has already
// required one integer index per axis; kNoValue when an index has no value.
static ValueId buchar_static_array_offset(
    Context& C, const ::bucle::sem::Type* arrayTy,
    const std::vector<const ::bucle::ast::BaseASTNode*>& indexItems) {
  const auto& dims = arrayTy->arrayDims;
  if (indexItems.empty() || indexItems.size() != dims.size()) return kNoValue;
  auto* i64Ty = C.B.typeI64();
  ValueId offset = kNoValue;
  for (std::size_t k = 0; k < indexItems.size(); ++k) {
    ValueId index = buchar_string_index_i64(C, indexItems[k]);
    if (index == kNoValue) return kNoValue;
    ValueId extent = C.B.const_i64(dims[k]);
    // BUCLE's since PASCALLI/ARRAY-BOUNDS; BUCHAR's first index is 0.
    ValueId checked = dynarray_rt_call(C, "bucle_array_index", i64Ty,
                                       {i64Ty, i64Ty, i64Ty},
                                       {index, C.B.const_i64(0), extent});
    offset = k == 0 ? checked
                    : C.B.add_i64(C.B.mul_i64(offset, extent), checked);
  }
  return offset;
}

// BUCHAR/1-88: one string byte read, `s[i]`, of a string value in hand - the
// bare spelling's lowered operand, a field's value, or an export's global.
// Value only, through the checked kernel; semantics made every reach an RValue,
// so no caller asks for an address. kNoValue on failure.
static ValueId buchar_string_value_byte_read(
    Context& C,
    const ::bucle::sem::Type* srcTy,
    ValueId value,
    const ::bucle::ast::BaseASTNode* indexNode) {
  ValueId data = kNoValue;
  ValueId length = kNoValue;
  if (!buchar_string_value_byte_view(C, srcTy, value, data, length))
    return kNoValue;
  ValueId index = buchar_string_index_i64(C, indexNode);
  if (index == kNoValue) return kNoValue;
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  auto* i64Ty = C.B.typeI64();
  // The kernel is BUCLE's since PASCALLI/STR-PLUS; BUCHAR's first byte is 0.
  return dynarray_rt_call(C, "bucle_string_view_index", i64Ty,
                          {ptrTy, i64Ty, i64Ty, i64Ty},
                          {data, length, index, C.B.const_i64(0)});
}

// ─────────────────────────────────────────────────────────────────────────────
// BUCHAR/5-41 (DG-5-41-A) - key views
//
// `let key: string = string[i..j](seq);` used only to look a table up built a
// heap string - two blocks, a copy, a destructor and two frees - for every key,
// and that was two thirds of k-nucleotide's time. When every use of the `let`
// borrows it as an assoc key, it is lowered instead to a VIEW: a stack block
// laid out as an ARC string - header, then { len, cap, data } - whose `data`
// points into the bytes of the string it slices. The key witnesses read only
// `len` and `data`, so hashing and comparison are unchanged; the header carries
// a refcount no release can bring to zero, so the scope-exit walk, which
// releases every string slot it owns, releases this one harmlessly. A view is
// not NUL-terminated and owns nothing, so it may reach only a position that
// reads it in place. `insert` and `put` retain their key, so there it is first
// copied into a real string (buchar_materialize_key_view).
//
// The analysis refuses rather than guesses: anything it cannot prove keeps the
// ordinary string. The source must not change while the view lives, so it is an
// immutable `let` or a parameter no write can reach.
// ─────────────────────────────────────────────────────────────────────────────

// Whether a use of a key-view candidate is one of the positions that borrow it:
// the first argument of `contains`, `remove`, `insert` or `put` on an assoc with
// `string` keys, the single index of a subscript of such an assoc, or `.len`.
static bool key_view_use_admitted(
    Context& C, const ::bucle::ast::BaseASTNode* use,
    const std::unordered_map<const ::bucle::ast::BaseASTNode*,
        std::pair<const ::bucle::ast::BaseASTNode*, std::string>>& parent) {
  auto up = [&](const ::bucle::ast::BaseASTNode* n)
      -> const std::pair<const ::bucle::ast::BaseASTNode*, std::string>* {
    auto it = parent.find(n);
    return it == parent.end() ? nullptr : &it->second;
  };
  auto stringKeyedAssoc = [&](const ::bucle::ast::BaseASTNode* objNode) {
    const ::bucle::sem::Type* ty = objNode ? resolved_type(C, objNode) : nullptr;
    return ty && ty->kind == ::bucle::sem::TypeKind::HashMap
        && ty->params.size() >= 2 && ty->params[0]
        && ty->params[0]->kind == ::bucle::sem::TypeKind::String;
  };
  const auto* p = up(use);
  if (!p || !p->first) return false;
  const ::bucle::ast::BaseASTNode& holder = *p->first;

  // m.contains(key) / m.remove(key) / m.insert(key, v) / m.put(key, v): the
  // first ArgItem hangs from the call's `args`, a later one from `next`.
  if (node_type_is(holder, "ArgItemASTNode") && p->second == "value") {
    const auto* g = up(&holder);
    if (!g || !g->first || g->second != "args"
        || !node_type_is(*g->first, "MemberExprASTNode"))
      return false;
    std::string member;
    g->first->getField("member_name", member);
    if (member != "contains" && member != "remove" && member != "insert"
        && member != "put")
      return false;
    return stringKeyedAssoc(child_field(*g->first, "OBJECT"));
  }
  // m[key]: the one item of a subscript's index sequence. Read, written or
  // compound-assigned, it is `buchar_assoc_value_addr`, which only looks up.
  if (node_type_is(holder, "SequenceItemASTNode") && p->second == "item") {
    if (child_field(holder, "NEXT")) return false;
    const auto* g = up(&holder);
    if (!g || !g->first || g->second != "indices"
        || !node_type_is(*g->first, "SubscriptASTNode"))
      return false;
    return stringKeyedAssoc(child_field(*g->first, "OBJECT"));
  }
  // key.len
  if (node_type_is(holder, "MemberExprASTNode") && p->second == "object") {
    std::string member;
    holder.getField("member_name", member);
    return member == "len" && !child_field(holder, "ARGS");
  }
  return false;
}

static bool key_view_source_admitted(Context& C,
                                     const ::bucle::ast::BaseASTNode* srcNode) {
  if (!srcNode || !node_type_is(*srcNode, "IdentifierASTNode")) return false;
  const ::bucle::sem::Type* srcTy = resolved_type(C, srcNode);
  if (!srcTy || srcTy->kind != ::bucle::sem::TypeKind::String) return false;
  auto it = C.S->resolvedSymbol.find(srcNode);
  if (it == C.S->resolvedSymbol.end() || !it->second) return false;
  const ::bucle::sem::Symbol* src = it->second;
  if (src->isMutable) return false;
  if (src->kind != ::bucle::sem::SymbolKind::Variable
      && src->kind != ::bucle::sem::SymbolKind::Parameter)
    return false;
  return src->paramMode != ::bucle::sem::ParamMode::Reference
      && src->paramMode != ::bucle::sem::ParamMode::Out;
}

static bool key_view_candidate(Context& C, const ::bucle::sem::Symbol* sym,
                               const ::bucle::sem::Type* semType,
                               const ::bucle::ast::BaseASTNode* valNode) {
  if (!C.S || !sym || !semType || !valNode) return false;
  if (semType->kind != ::bucle::sem::TypeKind::String) return false;
  if (sym->isMutable || sym->kind != ::bucle::sem::SymbolKind::Variable)
    return false;
  if (C.symToGlobal.count(sym)) return false;   // a promoted top-level value
  if (!sym->scope || !sym->scope->owner) return false;
  if (!node_type_is(*valNode, "StringSliceASTNode")) return false;
  if (collect_sequence_items(child_field(*valNode, "SPECS")).size() != 1)
    return false;
  if (!key_view_source_admitted(C, child_field(*valNode, "SOURCE")))
    return false;

  // Every use lies in the scope that owns the declaration; walk it once, noting
  // each node's holder, and admit the binding only if every use is admitted and
  // none sits inside a nested function, which could outlive the stack block.
  struct Scan : ::bucle::ast::BaseASTNode::IVisitor {
    const ::bucle::sem::Context* S = nullptr;
    const ::bucle::sem::Symbol* sym = nullptr;
    std::unordered_map<const ::bucle::ast::BaseASTNode*,
        std::pair<const ::bucle::ast::BaseASTNode*, std::string>> parent;
    std::vector<const ::bucle::ast::BaseASTNode*> uses;
    void edge(const ::bucle::ast::BaseASTNode& n, std::string_view field,
              const ::bucle::ast::BaseASTNode& child, int) override {
      parent[&child] = {&n, std::string(field)};
    }
    ::bucle::ast::BaseASTNode::VisitCtl::Action pre(
        const ::bucle::ast::BaseASTNode& n, int) override {
      auto it = S->resolvedSymbol.find(&n);
      if (it != S->resolvedSymbol.end() && it->second == sym
          && &n != sym->declNode)
        uses.push_back(&n);
      return ::bucle::ast::BaseASTNode::VisitCtl::Continue;
    }
  } scan;
  scan.S = C.S;
  scan.sym = sym;
  sym->scope->owner->traverse(scan);
  if (scan.uses.empty()) return false;
  for (const auto* use : scan.uses) {
    if (!key_view_use_admitted(C, use, scan.parent)) return false;
    for (const auto* n = use; n && n != sym->scope->owner;) {
      auto it = scan.parent.find(n);
      if (it == scan.parent.end()) break;
      n = it->second.first;
      if (n && n != sym->scope->owner && node_type_is(*n, "DefFunctionDeclASTNode"))
        return false;
    }
  }
  return true;
}

static bool buchar_try_lower_key_view(Context& C, const ::bucle::sem::Symbol* sym,
                                      const ::bucle::sem::Type* semType,
                                      ValueId slot, ::bucle::bir::Type* birType,
                                      const ::bucle::ast::BaseASTNode* valNode) {
  if (slot == kNoValue || !key_view_candidate(C, sym, semType, valNode))
    return false;
  const auto* srcNode = child_field(*valNode, "SOURCE");
  const auto specs = collect_sequence_items(child_field(*valNode, "SPECS"));
  ValueId data = kNoValue;
  ValueId length = kNoValue;
  if (!buchar_string_byte_view(C, srcNode, resolved_type(C, srcNode), data, length))
    return false;
  ValueId lo = buchar_string_index_i64(C, child_field(*specs[0], "LOWER"));
  if (lo == kNoValue) lo = C.B.const_i64(0);
  ValueId hi = buchar_string_index_i64(C, child_field(*specs[0], "UPPER"));
  if (hi == kNoValue) hi = C.B.sub_i64(length, C.B.const_i64(1));

  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  auto* i64Ty = C.B.typeI64();

  // The slice kernel's bounds, as unsigned compares: `lo` in 0..len and `hi` in
  // -1..len-1. Out of range, the kernel itself is called, so the program stops
  // with the message an allocating slice gives.
  ValueId hiNext = C.B.add_i64(hi, C.B.const_i64(1));
  auto* preBB = C.B.BB;
  auto& hiBB = C.B.createBlock(*C.currentFn, C.freshLabel("keyview.hi"));
  auto& badBB = C.B.createBlock(*C.currentFn, C.freshLabel("keyview.bad"));
  auto& okBB = C.B.createBlock(*C.currentFn, C.freshLabel("keyview.ok"));
  C.B.positionAtEnd(preBB);
  C.B.cond_br(C.B.icmp_i64(::bucle::bir::ICmpPred::UGT, lo, length),
              badBB.name, hiBB.name);
  C.B.positionAtEnd(&hiBB);
  C.B.cond_br(C.B.icmp_i64(::bucle::bir::ICmpPred::UGT, hiNext, length),
              badBB.name, okBB.name);
  C.B.positionAtEnd(&badBB);
  dynarray_rt_call(C, "buchar_string_slice", ptrTy,
                   {ptrTy, i64Ty, i64Ty, i64Ty}, {data, length, lo, hi});
  C.B.br(okBB.name);   // the kernel exits(1); keep the CFG well-formed
  C.B.positionAtEnd(&okBB);

  // An inverted range is the empty string: max(hi - lo + 1, 0), branch-free.
  ValueId count = C.B.sub_i64(hiNext, lo);
  count = C.B.and_i64(
      count, C.B.not_i64(C.B.ashr_i64(count, C.B.const_i64(63))));

  // { refcount, type id + pad | len, cap, data }: the BucleString payload after
  // the 16-byte ARC header, which is where a string pointer points.
  ValueId block = C.B.alloca_array_const(i64Ty, 5, &C.currentFn->blocks.front(),
                                         C.allocaInsertIdx);
  auto word = [&](long long i) { return C.B.gep(i64Ty, block, C.B.const_i64(i)); };
  C.B.store_ty(i64Ty, word(0), C.B.const_i64(1LL << 62));
  C.B.store_ty(i64Ty, word(1), C.B.const_i64(0));
  C.B.store_ty(i64Ty, word(2), count);
  C.B.store_ty(i64Ty, word(3), count);
  C.B.store_ty(ptrTy, word(4), C.B.gep(C.B.typeI8(), data, lo));
  C.B.store_ty(birType, slot, word(2));
  C.keyViews.insert(sym);
  return true;
}

// A key view handed to `insert` or `put` is retained by the table, so it is
// copied into a real string here and staged like any other key. The fresh
// string is a statement temporary: the table's copy-in retains it and the
// statement boundary releases this reference. Returns kNoValue for an argument
// that is not a key view.
static ValueId buchar_materialize_key_view(Context& C,
                                           const ::bucle::ast::BaseASTNode* argN) {
  if (!C.S || !argN || C.keyViews.empty()) return kNoValue;
  auto it = C.S->resolvedSymbol.find(argN);
  if (it == C.S->resolvedSymbol.end() || !C.keyViews.count(it->second))
    return kNoValue;
  lower_operand_once(C, argN);
  auto vit = C.val.find(argN);
  if (vit == C.val.end() || vit->second == kNoValue) return kNoValue;
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  auto* i64Ty = C.B.typeI64();
  ValueId payload = vit->second;
  ValueId length = C.B.load_ty(i64Ty, payload);
  ValueId data = C.B.load_ty(
      ptrTy, C.B.gep(C.B.typeI8(), payload, C.B.const_i64(16)));
  ValueId fresh = dynarray_rt_call(C, "bucle_string_arc_from_bytes", ptrTy,
                                   {ptrTy, i64Ty}, {data, length});
  C.noteArcTemp(fresh);
  ValueId tmp = C.B.alloca_ty_hoisted(ptrTy, &C.currentFn->blocks.front(),
                                      C.allocaInsertIdx);
  C.B.store_ty(ptrTy, tmp, fresh);
  return tmp;
}

// ─────────────────────────────────────────────────────────────────────────────
// BUCHAR/5-42 (DG-5-42-A) - `m[k]` paired with the `contains` that guards it
//
// After `m.contains(k)` the table remembers the slot it found (DG-5-41-B), and
// `m[k]` takes that slot after one comparison of `k` with the key stored there.
// That comparison is all the second lookup still costs, and when `k` is one
// immutable binding alive since the `contains` it can only succeed: the subscript
// then calls `buchar_assoc_value_addr_paired`, which takes the slot when the key
// word `contains` recorded is `k`'s. The proof is lexical and refuses rather
// than guesses:
//
//   - the subscript lies in the then-branch of `if m.contains(k):`, the whole
//     condition, with no function definition in between;
//   - `k` is an identifier naming an immutable `let` or a parameter no write
//     reaches, so its bytes and its payload stay as they were;
//   - `m` is an identifier naming a local or a by-value parameter, and inside the
//     branch every use of it is the table of a subscript or of a member access,
//     so nothing in the branch can rebind it to another table, whose memo could
//     name a key from before `k` existed.
//
// Everything else the branch may do to the table - another `contains`, a
// rehash, a `remove` - the runtime sees: the word no longer matches or the memo
// is gone, and the lookup is the ordinary one.
// ─────────────────────────────────────────────────────────────────────────────

static const ::bucle::sem::Symbol* resolved_symbol_of(
    Context& C, const ::bucle::ast::BaseASTNode* n) {
  if (!C.S || !n || !node_type_is(*n, "IdentifierASTNode")) return nullptr;
  auto it = C.S->resolvedSymbol.find(n);
  return it == C.S->resolvedSymbol.end() ? nullptr : it->second;
}

static const std::unordered_map<const ::bucle::ast::BaseASTNode*,
                                const ::bucle::ast::BaseASTNode*>&
scope_parent_edges(Context& C, const ::bucle::ast::BaseASTNode& owner) {
  auto found = C.scopeParents.find(&owner);
  if (found != C.scopeParents.end()) return found->second;
  struct Edges : ::bucle::ast::BaseASTNode::IVisitor {
    std::unordered_map<const ::bucle::ast::BaseASTNode*,
                       const ::bucle::ast::BaseASTNode*> parent;
    void edge(const ::bucle::ast::BaseASTNode& n, std::string_view,
              const ::bucle::ast::BaseASTNode& child, int) override {
      parent[&child] = &n;
    }
  } edges;
  owner.traverse(edges);
  return C.scopeParents.emplace(&owner, std::move(edges.parent)).first->second;
}

// Whether `cond` is exactly `m.contains(k)` for these two symbols.
static bool is_contains_of(Context& C, const ::bucle::ast::BaseASTNode* cond,
                           const ::bucle::sem::Symbol* table,
                           const ::bucle::sem::Symbol* key) {
  if (!cond || !node_type_is(*cond, "MemberExprASTNode")) return false;
  std::string member;
  cond->getField("member_name", member);
  if (member != "contains") return false;
  if (resolved_symbol_of(C, child_field(*cond, "OBJECT")) != table) return false;
  const auto* arg = child_field(*cond, "ARGS");
  if (!arg || !node_type_is(*arg, "ArgItemASTNode")
      || child_field(*arg, "NAME") || child_field(*arg, "NEXT"))
    return false;
  return resolved_symbol_of(C, child_field(*arg, "VALUE")) == key;
}

// Whether every use of `table` inside `body` is the table of a subscript or of a
// member access - the positions that read or update it in place.
static bool table_only_accessed_in(
    Context& C, const ::bucle::ast::BaseASTNode& body,
    const ::bucle::sem::Symbol* table,
    const std::unordered_map<const ::bucle::ast::BaseASTNode*,
                             const ::bucle::ast::BaseASTNode*>& parent) {
  struct Uses : ::bucle::ast::BaseASTNode::IVisitor {
    const ::bucle::sem::Context* S = nullptr;
    const ::bucle::sem::Symbol* table = nullptr;
    std::vector<const ::bucle::ast::BaseASTNode*> found;
    ::bucle::ast::BaseASTNode::VisitCtl::Action pre(
        const ::bucle::ast::BaseASTNode& n, int) override {
      auto it = S->resolvedSymbol.find(&n);
      if (it != S->resolvedSymbol.end() && it->second == table)
        found.push_back(&n);
      return ::bucle::ast::BaseASTNode::VisitCtl::Continue;
    }
  } uses;
  uses.S = C.S;
  uses.table = table;
  body.traverse(uses);
  for (const auto* use : uses.found) {
    if (!node_type_is(*use, "IdentifierASTNode")) return false;
    auto it = parent.find(use);
    if (it == parent.end() || !it->second) return false;
    const ::bucle::ast::BaseASTNode& holder = *it->second;
    if (!node_type_is(holder, "SubscriptASTNode")
        && !node_type_is(holder, "MemberExprASTNode"))
      return false;
    if (child_field(holder, "OBJECT") != use) return false;
  }
  return true;
}

static bool assoc_subscript_paired_with_contains(
    Context& C, const ::bucle::ast::BaseASTNode& subscript,
    const ::bucle::ast::BaseASTNode* objNode,
    const ::bucle::ast::BaseASTNode* keyNode) {
  const ::bucle::sem::Symbol* table = resolved_symbol_of(C, objNode);
  const ::bucle::sem::Symbol* key = resolved_symbol_of(C, keyNode);
  if (!table || !key || table == key) return false;
  auto byValue = [](const ::bucle::sem::Symbol* s) {
    return (s->kind == ::bucle::sem::SymbolKind::Variable
            || s->kind == ::bucle::sem::SymbolKind::Parameter)
        && s->paramMode != ::bucle::sem::ParamMode::Reference
        && s->paramMode != ::bucle::sem::ParamMode::Out;
  };
  if (key->isMutable || !byValue(key)) return false;
  if (!byValue(table) || C.symToGlobal.count(table)) return false;
  if (!key->scope || !key->scope->owner) return false;

  const auto& parent = scope_parent_edges(C, *key->scope->owner);
  const ::bucle::ast::BaseASTNode* from = &subscript;
  for (auto it = parent.find(from); it != parent.end() && it->second;
       from = it->second, it = parent.find(from)) {
    const ::bucle::ast::BaseASTNode& n = *it->second;
    if (node_type_is(n, "DefFunctionDeclASTNode")) return false;
    if (node_type_is(n, "IfASTNode") && child_field(n, "THEN_BODY") == from
        && is_contains_of(C, child_field(n, "COND"), table, key))
      return table_only_accessed_in(C, *from, table, parent);
  }
  return false;
}

// impl_buchar_lower_string_slice — `string[a..b](s)` (BUCHAR/1-37).
// Omitted bounds default to 0 and `len - 1`, as a view's do; the kernel checks
// both against the length and returns a fresh +1 string, which no symbol names
// yet, so it is noted on the statement's ARC temp frame (1-20/1-21): a binding
// or return withdraws it, and an unbound use is released at the boundary.
void impl_buchar_lower_string_slice(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& specsField,
    const std::string& sourceField) {
  if (!C.S) return;
  const auto* srcNode = child_field(node, sourceField);
  const auto specs = collect_sequence_items(child_field(node, specsField));
  if (!srcNode || specs.size() != 1) return;

  ValueId data = kNoValue;
  ValueId length = kNoValue;
  if (!buchar_string_byte_view(C, srcNode, resolved_type(C, srcNode),
                               data, length))
    return;

  ValueId lo = buchar_string_index_i64(C, child_field(*specs[0], "LOWER"));
  if (lo == kNoValue) lo = C.B.const_i64(0);
  ValueId hi = buchar_string_index_i64(C, child_field(*specs[0], "UPPER"));
  if (hi == kNoValue) hi = C.B.sub_i64(length, C.B.const_i64(1));

  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  auto* i64Ty = C.B.typeI64();
  ValueId result = dynarray_rt_call(C, "buchar_string_slice", ptrTy,
                                    {ptrTy, i64Ty, i64Ty, i64Ty},
                                    {data, length, lo, hi});
  C.val[&node] = result;
  C.noteArcTemp(result);
}

// ─────────────────────────────────────────────────────────────────────────────
// impl_buchar_lower_subscript
// Handles a[i] for 1-D static arrays, and a[i, j, ...] (via multiple
// chained subscript nodes) for N-D. Computes a flat GEP offset, stores the
// element address in C.addr[node] (for LHS use) and the loaded value in
// C.val[node] (for RHS use). Non-static-array objects fall through as noops.
// ─────────────────────────────────────────────────────────────────────────────
void impl_buchar_lower_subscript(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& objectField,
    const std::string& indexField) {

  if (!C.S || !C.lowerExprCallback) return;

  const auto* objNode   = child_field(node, objectField);
  const auto* idxNode   = child_field(node, indexField);
  if (!objNode || !idxNode) return;

  buchar_lower_subscript_impl(C, node, objNode, idxNode);
}

void impl_buchar_lower_resolved_subscript(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& indexField) {
  if (!C.S || !C.lowerExprCallback) return;
  const auto* idxNode = child_field(node, indexField);
  if (!idxNode) return;

  // BUCHAR/1-44: the qualified spelling is its OWN object node — the subscript
  // below is handed `&node` for both — so every route it takes to a base
  // pointer must find one without lowering the object first. A module export
  // reaches this with `C.symToGlobal` registered by
  // predeclare_external_function_stubs but no `C.slots` entry: establishing one
  // is reached from `ensure_slot`, and only an identifier lowering calls that.
  // The unqualified `data[i]` lowers an identifier and so arrives with the slot
  // primed; `t.data[i]` never lowers one, so `C.slots.count` missed, and both
  // routes to a base pointer — the static-array one here and load_dynarray_ptr
  // for a dynarray — fell through to `C.lowerExprCallback(objNode)`. With
  // objNode == &node that re-entered this same member expression, and the
  // compiler died of STATUS_STACK_OVERFLOW with nothing printed. A method call
  // on the same export was unaffected: it never asks for a base pointer.
  //
  // BUCLE/LOWER-2: the priming below is core's own step, called rather than
  // restated — `impl_materialize_global_slot` is what `ensure_slot` reaches for
  // the same symbol, so the pointer type a global's address takes is stated in
  // one place and this spelling cannot drift from it. It declines silently for a
  // symbol with no registered global, which the guard further down reports.
  // Both spellings then compute the base pointer identically, which is the
  // property that matters: the unqualified one is known good.
  auto symIt = C.S->resolvedSymbol.find(&node);
  const ::bucle::sem::Symbol* exportSym =
      symIt != C.S->resolvedSymbol.end() ? symIt->second : nullptr;
  ::bucle::lower::ops::impl_materialize_global_slot(C, exportSym);

  // The priming above removes the recursion's CAUSE; this removes its
  // possibility, which is a different thing and the one that survives a change
  // elsewhere. `buchar_lower_subscript_impl` reaches a base pointer by four
  // routes - the static-array slot read, load_dynarray_ptr, buchar_view_addr and
  // the sparse handle - and every one of them ends the same way when it finds
  // nothing: `C.lowerExprCallback(objNode)`. That is the right fallback for a
  // nested object expression and a guaranteed infinite recursion for this
  // caller, the only one that passes the node as its own object, because
  // re-lowering the node re-enters this function.
  //
  // All four routes consult `C.slots` for the object's symbol first, so the slot
  // is the single precondition that decides whether any of them can terminate.
  // Testing it here - once, before delegating - is therefore equivalent to
  // testing all four, and it is the only place the answer is knowable without
  // duplicating their dispatch. The caller has already established that this
  // node resolves to an external symbol, so a slot that is still missing means
  // the symbol reached lowering without a global registered for it, which is an
  // internal inconsistency rather than a program error. Report it as one: a
  // stack overflow names no symbol, no file and no line, which is what made the
  // original defect cost a debugger to find.
  if (!exportSym || !C.slots.count(exportSym)) {
    set_lower_error(C, &node,
        "internal: qualified export '"
        + (exportSym ? exportSym->name : std::string("<unresolved>"))
        + "' reached a subscript with no storage registered for it");
    return;
  }

  buchar_lower_subscript_impl(C, node, &node, idxNode);
}

static void buchar_lower_subscript_impl(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const ::bucle::ast::BaseASTNode* objNode,
    const ::bucle::ast::BaseASTNode* idxNode) {
  if (!C.S || !C.lowerExprCallback || !objNode || !idxNode) return;

  // Determine the element type and base pointer from the object.
  // The object's sem type must be StaticArray.
  const ::bucle::sem::Type* objSemTy = nullptr;
  {
    // Resolve via the symbol's declared type (covers identifier references).
    // BUCHAR/1-90: except for a qualified call `m.f()`, which carries its
    // callee's symbol on itself (BUCHAR/3-10): that symbol's type is the
    // function's, so no arm below matched and `m.f()[i]` lowered to nothing.
    // Its result's type is read instead, as for `f()`, which has no symbol.
    const ::bucle::sem::Symbol* sym = nullptr;
    auto sit = C.S->resolvedSymbol.find(objNode);
    if (sit != C.S->resolvedSymbol.end()) sym = sit->second;
    std::string objBracket;
    if (node_type_is(*objNode, "MemberExprASTNode"))
      objNode->getFieldStr("bracket_kind", objBracket);
    if (sym && objBracket != "()") objSemTy = sym->declaredType;
    if (!objSemTy) {
        auto tit = C.S->resolvedType.find(objNode);
        if (tit != C.S->resolvedType.end()) objSemTy = tit->second;
    }
    // 5-12B: a `ref a: array[T,n]` parameter's symbol type is ref[array]; unwrap
    // to the referent so the static-array path applies. BUCHAR/5-34 (S1): the
    // base pointer below then takes the load this unwrap used to make
    // unnecessary - the slot holds the address now, for this referent kind as
    // for every other.
    if (objSemTy && objSemTy->kind == ::bucle::sem::TypeKind::Reference
        && !objSemTy->params.empty() && objSemTy->params[0])
      objSemTy = objSemTy->params[0];
  }

  // String byte read (BUCHAR/1-37): value only, through the checked kernel.
  // Semantics made it an RValue, so no caller asks for an address.
  if (objSemTy && (objSemTy->kind == ::bucle::sem::TypeKind::String
                   || objSemTy->kind == ::bucle::sem::TypeKind::FixedString)) {
    const auto idxItems = collect_sequence_items(idxNode);
    if (idxItems.size() != 1) return;
    ValueId value = kNoValue;
    if (objNode == &node) {
      // BUCHAR/1-88: a qualified export, `m.s[i]`, is its own object, so
      // lowering it as the operand would re-enter this subscript - see
      // impl_buchar_lower_resolved_subscript, which primed the slot. The slot
      // is the global: an ARC string's holds its handle, and a fixed-capacity
      // string's IS its inline storage, as an identifier reads them.
      const auto* sym = resolved_symbol(C, objNode);
      if (!sym || !C.slots.count(sym)) return;
      ValueId slot = C.slots.at(sym);
      value = objSemTy->kind == ::bucle::sem::TypeKind::FixedString
          ? slot : C.B.load_ty(C.B.typePtr(C.B.typeI8()), slot);
    } else {
      lower_operand_once(C, objNode);
      auto vit = C.val.find(objNode);
      if (vit == C.val.end()) return;
      value = vit->second;
    }
    ValueId byte = buchar_string_value_byte_read(C, objSemTy, value, idxItems[0]);
    if (byte == kNoValue) return;
    C.val[&node] = byte;
    return;
  }

  // SparseMatrix subscript (BUCHAR/5-8a), bare-variable spelling. See
  // buchar_lower_sparse_matrix_read for the contract.
  if (objSemTy && objSemTy->kind == ::bucle::sem::TypeKind::SparseMatrix) {
    buchar_lower_sparse_matrix_read(C, node, objSemTy,
                                    load_dynarray_ptr(C, objNode), idxNode);
    return;
  }

  // View subscript (BUCHAR/5-23): a view is a strided descriptor, not a
  // BucharDynArray, so it must NOT go through the dynarray addrK helpers — doing
  // so reinterpreted the descriptor's data pointer as a BucharDynArray header
  // (silent type confusion; the defect this phase replaces). Address is computed
  // directly from the descriptor: data + Sum idx[k] * stride[k].
  if (objSemTy && objSemTy->kind == ::bucle::sem::TypeKind::View
      && !objSemTy->params.empty()) {
    const ::bucle::sem::Type* elemSemTy = objSemTy->params[0];
    ValueId viewAddr = buchar_view_addr(C, objNode);
    if (viewAddr == kNoValue) return;
    lower_operand_items_once(C, idxNode);
    auto idxItems = collect_sequence_items(idxNode);
    const long long rank = buchar_view_rank(objSemTy);
    if (static_cast<long long>(idxItems.size()) != rank) return;
    std::vector<ValueId> idx;
    idx.reserve(idxItems.size());
    for (const auto* item : idxItems) {
      auto iit = C.val.find(item);
      if (iit == C.val.end() || iit->second == kNoValue) return;
      idx.push_back(iit->second);
    }
    ValueId elemAddr = buchar_view_elem_addr(C, objSemTy, viewAddr, idx);
    C.addr[&node] = elemAddr;
    if (is_inline_aggregate_elem(elemSemTy))
      C.val[&node] = elemAddr;
    else
      C.val[&node] = load_element_value(C, elemSemTy, elemAddr);
    return;
  }

  // DynArray subscript: index through the runtime addrK helper (row-major,
  // bounds-checked), exposing the element address (LHS) and its loaded value.
  if (objSemTy && objSemTy->kind == ::bucle::sem::TypeKind::DynArray
      && !objSemTy->params.empty()) {
    auto* ptrTy = C.B.typePtr(C.B.typeI8());
    auto* i64Ty = C.B.typeI64();
    const ::bucle::sem::Type* elemSemTy = objSemTy->params[0];
    std::size_t hoistFrame = 0;
    const auto* hoisted = buchar_hoisted_dynarray(
        C, objNode, collect_sequence_items(idxNode).size(), &hoistFrame);
    ValueId arr = hoisted ? hoisted->data : load_dynarray_ptr(C, objNode);
    if (arr == kNoValue) return;
    lower_operand_items_once(C, idxNode);
    auto idxItems = collect_sequence_items(idxNode);
    if (idxItems.empty() || idxItems.size() > 4) return;
    std::vector<ValueId> callArgs;
    std::vector<::bucle::bir::Type*> paramTys;
    callArgs.push_back(arr);
    paramTys.push_back(ptrTy);
    for (const auto* item : idxItems) {
      auto iit = C.val.find(item);
      if (iit == C.val.end() || iit->second == kNoValue) return;
      callArgs.push_back(iit->second);
      paramTys.push_back(i64Ty);
    }
    ValueId elemAddr = kNoValue;
    if (hoisted
        && buchar_access_in_range(C, *hoisted, hoistFrame,
                                  resolved_symbol(C, objNode), idxItems)) {
      // BUCHAR/6-6: in range by construction, so addressed row-major over the
      // hoisted extents with no check - the same address atK computes.
      ValueId flat = callArgs[1];
      for (std::size_t k = 1; k < idxItems.size(); ++k)
        flat = C.B.add_i64(C.B.mul_i64(flat, hoisted->extents[k]),
                           callArgs[1 + k]);
      ValueId bytes = C.B.mul_i64(
          flat, C.B.size_of_ty(sem_to_bir_inline(C, elemSemTy)));
      elemAddr = C.B.gep(C.B.typeI8(), arr, bytes);
    } else {
      // BUCHAR/6-3: inside a loop that hoisted this array's header, the store
      // and extents are the loop-entry values and the element size is the
      // static one, so the access reads nothing the loop's stores could clobber.
      if (hoisted) {
        for (ValueId extent : hoisted->extents) {
          callArgs.push_back(extent);
          paramTys.push_back(i64Ty);
        }
        callArgs.push_back(C.B.size_of_ty(sem_to_bir_inline(C, elemSemTy)));
        paramTys.push_back(i64Ty);
      }
      const std::string addrFn =
          (hoisted ? "buchar_dynarray_at" : "buchar_dynarray_addr")
          + std::to_string(idxItems.size());
      elemAddr = dynarray_rt_call(C, addrFn, ptrTy, paramTys, callArgs);
    }
    mark_typed_dynarray_element(C, elemAddr, elemSemTy);
    C.addr[&node] = elemAddr;
    // An inline-aggregate element (static array, record, ...) is stored by value
    // in the buffer: expose its address as the element value so a chained
    // subscript/member access GEPs into it. Scalars are loaded by value.
    if (is_inline_aggregate_elem(elemSemTy))
      C.val[&node] = elemAddr;
    else
      C.val[&node] = load_element_value(C, elemSemTy, elemAddr);
    return;
  }

  // List subscript: lst[i] → bounds-checked element address (LHS) + value (RHS).
  if (objSemTy && objSemTy->kind == ::bucle::sem::TypeKind::HashMap
      && objSemTy->params.size() >= 2) {
    auto* ptrTy = C.B.typePtr(C.B.typeI8());
    const auto* valueTy = objSemTy->params[1];
    ValueId assoc = load_dynarray_ptr(C, objNode);
    if (assoc == kNoValue) return;
    const auto indexItems = collect_sequence_items(idxNode);
    if (indexItems.size() != 1) return;
    ValueId key = emit_set_elem_to_ptr(C, objSemTy->params[0], indexItems[0]);
    if (key == kNoValue) return;
    const char* addrFn =
        assoc_subscript_paired_with_contains(C, node, objNode, indexItems[0])
            ? "buchar_assoc_value_addr_paired"
            : "buchar_assoc_value_addr";
    ValueId valueAddr = dynarray_rt_call(
        C, addrFn, ptrTy, {ptrTy, ptrTy, ptrTy},
        {assoc, key, assoc_key_witness(C, objSemTy->params[0])});
    C.addr[&node] = valueAddr;
    if (is_inline_aggregate_elem(valueTy))
      C.val[&node] = valueAddr;
    else
      C.val[&node] = load_element_value(C, valueTy, valueAddr);
    return;
  }

  if (objSemTy && objSemTy->kind == ::bucle::sem::TypeKind::List
      && !objSemTy->params.empty()) {
    auto* ptrTy = C.B.typePtr(C.B.typeI8());
    auto* i64Ty = C.B.typeI64();
    const ::bucle::sem::Type* elemSemTy = objSemTy->params[0];
    ValueId lst = load_dynarray_ptr(C, objNode);
    if (lst == kNoValue) return;
    lower_operand_items_once(C, idxNode);
    auto idxItems = collect_sequence_items(idxNode);
    if (idxItems.size() != 1) return;
    auto iit = C.val.find(idxItems[0]);
    if (iit == C.val.end() || iit->second == kNoValue) return;
    ValueId elemAddr = dynarray_rt_call(C, "buchar_list_addr", ptrTy,
                                        {ptrTy, i64Ty}, {lst, iit->second});
    C.addr[&node] = elemAddr;
    // Inline-aggregate elements (static array/record/tuple/fixed string) are
    // stored by value in the slot: expose the address so a chained subscript /
    // member access GEPs into it. Scalars load by value. (LISTCONSISTENCYFIX —
    // matches the dynarray branch above.)
    if (is_inline_aggregate_elem(elemSemTy))
      C.val[&node] = elemAddr;
    else
      C.val[&node] = load_element_value(C, elemSemTy, elemAddr);
    return;
  }

  if (!objSemTy || objSemTy->kind != ::bucle::sem::TypeKind::StaticArray
      || objSemTy->params.empty()) {
    // Not a static array — leave noop (C.val[node] unset).
    return;
  }

  // Storage type: it is both the GEP stride over the element buffer and the
  // width the element load reads (BUCHAR/1-13).
  const ::bucle::sem::Type* elemSemTy = objSemTy->params[0];
  ::bucle::bir::Type* elemTy = sem_to_bir_inline(C, elemSemTy);

  // Lower the object to obtain the base pointer from C.slots (do NOT load it) -
  // unless the symbol is a `ref[array[T, n]]`, whose slot HOLDS that pointer.
  // BUCHAR/5-34 (S1): this is the fourth consumer the old per-site convention
  // never reached, and the one that made `h[0]` on a reference local print an
  // address. buchar_record_slot_address answers for every referent kind now, so
  // the question is asked once here rather than restated.
  const ::bucle::sem::Symbol* arrSym = nullptr;
  {
    auto sit = C.S->resolvedSymbol.find(objNode);
    if (sit != C.S->resolvedSymbol.end()) arrSym = sit->second;
  }
  ValueId basePtr = (arrSym && C.slots.count(arrSym))
      ? buchar_record_slot_address(C, arrSym, C.slots.at(arrSym))
      : kNoValue;
  if (basePtr == kNoValue) {
    // Check if the object was already lowered (e.g. MemberExprASTNode in
    // postorder before this SubscriptASTNode) — avoids double-lowering.
    auto vit = C.val.find(objNode);
    if (vit != C.val.end() && vit->second != kNoValue) {
      basePtr = vit->second;
    } else {
      C.lowerExprCallback(objNode);
      vit = C.val.find(objNode);
      if (vit != C.val.end()) basePtr = vit->second;
    }
  }
  if (basePtr == kNoValue) return;

  // Lower indices — idxNode is a SequenceItemASTNode chain whose ITEM children
  // are the actual index expressions. The engine's postorder walk has normally
  // lowered them already (as it has the object above), so each ITEM is lowered
  // only if it is not: re-lowering re-emitted the index expression and ran its
  // side effects a second time — `arr[g()]` called `g` twice (1-11/R2a).
  lower_operand_items_once(C, idxNode);

  // Checked flat row-major offset from the per-dimension ITEM children.
  ValueId flatIdx =
      buchar_static_array_offset(C, objSemTy, collect_sequence_items(idxNode));
  if (flatIdx == kNoValue) return;

  ValueId elemPtr = C.B.gep(elemTy, basePtr, flatIdx);

  // Expose both the address (for assignment target) and the loaded value.
  C.addr[&node] = elemPtr;
  if (is_inline_aggregate_elem(elemSemTy))
    C.val[&node] = elemPtr;
  else
    C.val[&node] = ::bucle::lower::ops::impl_load_scalar(
        C, elemSemTy, elemTy, elemPtr);
}

// impl_buchar_lower_rebase
// Shadow-variable approach: for each tracked quantity in the using-scope
// inventory, compute the conversion factor, store the converted value in a
// shadow slot, run the BODY with shadow slots, then restore original slots.
// ─────────────────────────────────────────────────────────────────────────────
void impl_buchar_lower_rebase(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& bodyField) {

  const auto* body = child_field(node, bodyField);
  if (!body || !C.S) {
    if (body && C.lowerStmtCallback) C.lowerStmtCallback(body);
    return;
  }

  std::string targetName;
  node.getFieldStr("target_name", targetName);

  // BUCHAR/2-4: the source system is the enclosing `using` block's own.
  const auto* usingScope =
      ::bucle::langs::buchar::sem::buchar_enclosing_using_scope(*C.S, &node);
  if (!usingScope || !usingScope->owner) {
    if (C.lowerStmtCallback) C.lowerStmtCallback(body);
    return;
  }
  std::string srcName;
  usingScope->owner->getFieldStr("system_name", srcName);

  // Find the rule set.
  auto ruleKey = std::make_pair(srcName, targetName);
  auto rit = C.S->conversionRules.find(ruleKey);
  if (rit == C.S->conversionRules.end()) {
    // No rules — just lower the body as-is.
    if (C.lowerStmtCallback) C.lowerStmtCallback(body);
    return;
  }
  const auto& ruleMap = rit->second;

  // The quantities of the enclosing `using` block, visible from here.
  const auto inventory =
      ::bucle::langs::buchar::sem::buchar_conversion_inventory(*C.S, &node);

  // Build shadow slots for each quantity in the inventory.
  // Each entry: (sym, origSlot, totalFactor) — factor is needed for back-conversion on exit.
  struct ShadowEntry { const ::bucle::sem::Symbol* sym; ValueId origSlot; double totalFactor; };
  std::vector<ShadowEntry> shadows;

  for (const auto* sym : inventory) {
    if (!sym || !sym->declaredType) continue;
    const auto* qty = sym->declaredType;
    if (qty->kind != ::bucle::sem::TypeKind::PhysicalQuantity) continue;

    auto slotIt = C.slots.find(sym);
    if (slotIt == C.slots.end() || slotIt->second == kNoValue) continue;
    ValueId origSlot = slotIt->second;

    // Compute total conversion factor via compound + simple rule matching.
    // Phase 1: compound rules (srcDimVec.size() > 1) via proportional matching.
    // Phase 2: simple positional rules on residual dims.
    // Phase 3: residual check — any remaining dim → lowering error.
    double totalFactor = qty->scale;
    std::map<std::string, ::bucle::sem::Rational> D(qty->dimVec);
    std::vector<std::pair<std::string, ::bucle::sem::Rational>> components;
    bool convFailed = false;

    auto srcSysIt = C.S->dimSystems.find(srcName);
    auto dstSysIt = C.S->dimSystems.find(targetName);
    if (srcSysIt != C.S->dimSystems.end() && dstSysIt != C.S->dimSystems.end()) {
      // Phase 1: compound rules.
      for (const auto& [ruleDstName, entry] : ruleMap) {
        if (entry.srcDimVec.size() <= 1) continue;
        ::bucle::sem::Rational k;
        bool k_set = false;
        bool proportional = true;
        for (const auto& [dim, e] : entry.srcDimVec) {
          if (e.is_zero()) continue;
          auto dIt = D.find(dim);
          if (dIt == D.end() || dIt->second.is_zero()) { proportional = false; break; }
          ::bucle::sem::Rational ratio = dIt->second / e;
          if (!k_set) { k = ratio; k_set = true; }
          else if (ratio != k) { proportional = false; break; }
        }
        if (!proportional || !k_set || k.is_zero()) continue;
        if (entry.factor != 0.0)
          totalFactor *= ::bucle::runtime::libm::pow(1.0 / entry.factor, k.to_double());
        for (const auto& [dim, e] : entry.srcDimVec) {
          auto& slot = D[dim];
          slot = slot - k * e;
          if (slot.is_zero()) D.erase(dim);
        }
        components.push_back({ruleDstName, k});
      }

      // Phase 2: simple positional rules on residual dims.
      const auto& srcBases = srcSysIt->second;
      const auto& dstBases = dstSysIt->second;
      const std::size_t n = std::min(srcBases.size(), dstBases.size());
      for (std::size_t i = 0; i < n; ++i) {
        const std::string& srcBase = srcBases[i];
        const std::string& dstBase = dstBases[i];
        auto dIt = D.find(srcBase);
        if (dIt == D.end() || dIt->second.is_zero()) continue;
        auto ruleIt = ruleMap.find(dstBase);
        if (ruleIt == ruleMap.end()) continue;
        ::bucle::sem::Rational exp = dIt->second;
        if (ruleIt->second.factor != 0.0)
          totalFactor *= ::bucle::runtime::libm::pow(1.0 / ruleIt->second.factor, exp.to_double());
        components.push_back({dstBase, exp});
        D.erase(dIt);
      }

      // Phase 3: residual check.
      for (const auto& [dimKey, exp] : D) {
        if (exp.is_zero()) continue;
        set_lower_error(C, &node, "cannot fully convert '" + sym->name +
            "' to '" + targetName + "': no rule maps dimension '" + dimKey + "'");
        convFailed = true;
        break;
      }
    }

    if (convFailed) continue;

    // Build target display unit name from matched components.
    std::string targetUnitName;
    for (const auto& [uname, exp] : components) {
      if (exp.is_zero()) continue;
      if (!targetUnitName.empty()) targetUnitName += "*";
      targetUnitName += uname;
      if (exp != ::bucle::sem::Rational(1)) {
        targetUnitName += "^" + (exp.is_integer()
            ? std::to_string(exp.num)
            : "(" + exp.to_string() + ")");
      }
    }

    // Alloca shadow slot in entry block.
    ValueId shadowSlot = C.B.alloca_ty_hoisted(
        C.B.typeF64(), &C.currentFn->blocks.front(), C.allocaInsertIdx);

    // Load original value, multiply by factor, store into shadow.
    ValueId origVal = C.B.load_ty(C.B.typeF64(), origSlot);
    ValueId factorV = C.B.const_f64(totalFactor);
    ValueId convVal = C.B.mul_f64(origVal, factorV);
    C.B.store_ty(C.B.typeF64(), shadowSlot, convVal);

    shadows.push_back({sym, origSlot, totalFactor});
    C.slots[sym] = shadowSlot;
    // Override display unit name for this shadow.
    if (!targetUnitName.empty())
        C.unitNameOverrides[sym] = targetUnitName;
  }

  // Lower the BODY with shadow slots active.
  if (C.lowerStmtCallback) C.lowerStmtCallback(body);

  // Back-convert shadow values to the source system and restore original slots.
  // For each quantity: shadowValue * (1 / totalFactor) → original-system value.
  // This makes modifications made inside rebase persist back-converted.
  for (auto& e : shadows) {
    ValueId shadowSlot = C.slots[e.sym];  // currently pointing at the shadow
    if (e.totalFactor != 0.0) {
      ValueId shadowVal = C.B.load_ty(C.B.typeF64(), shadowSlot);
      ValueId invFactor = C.B.const_f64(1.0 / e.totalFactor);
      ValueId backVal   = C.B.mul_f64(shadowVal, invFactor);
      C.B.store_ty(C.B.typeF64(), e.origSlot, backVal);
    }
    C.slots[e.sym] = e.origSlot;
    C.unitNameOverrides.erase(e.sym);
  }
}

// impl_buchar_lower_show
// Display-only variant of rebase: shadow slots are created with converted
// values so that `write` picks up the correct display unit and numeric value,
// but values are NOT back-converted on exit — writes inside a show block are
// intentionally discarded.
// ─────────────────────────────────────────────────────────────────────────────
void impl_buchar_lower_show(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& bodyField) {

  const auto* body = child_field(node, bodyField);
  if (!body || !C.S) {
    if (body && C.lowerStmtCallback) C.lowerStmtCallback(body);
    return;
  }

  std::string targetName;
  node.getFieldStr("target_name", targetName);

  const auto* usingScope =
      ::bucle::langs::buchar::sem::buchar_enclosing_using_scope(*C.S, &node);
  if (!usingScope || !usingScope->owner) {
    if (C.lowerStmtCallback) C.lowerStmtCallback(body);
    return;
  }
  std::string srcName;
  usingScope->owner->getFieldStr("system_name", srcName);

  auto ruleKey = std::make_pair(srcName, targetName);
  auto rit = C.S->conversionRules.find(ruleKey);
  if (rit == C.S->conversionRules.end()) {
    if (C.lowerStmtCallback) C.lowerStmtCallback(body);
    return;
  }
  const auto& ruleMap = rit->second;

  const auto inventory =
      ::bucle::langs::buchar::sem::buchar_conversion_inventory(*C.S, &node);

  struct ShadowEntry { const ::bucle::sem::Symbol* sym; ValueId origSlot; };
  std::vector<ShadowEntry> shadows;

  for (const auto* sym : inventory) {
    if (!sym || !sym->declaredType) continue;
    const auto* qty = sym->declaredType;
    if (qty->kind != ::bucle::sem::TypeKind::PhysicalQuantity) continue;

    auto slotIt = C.slots.find(sym);
    if (slotIt == C.slots.end() || slotIt->second == kNoValue) continue;
    ValueId origSlot = slotIt->second;

    double totalFactor = qty->scale;
    std::map<std::string, ::bucle::sem::Rational> D(qty->dimVec);
    std::vector<std::pair<std::string, ::bucle::sem::Rational>> components;
    bool convFailed = false;

    auto srcSysIt = C.S->dimSystems.find(srcName);
    auto dstSysIt = C.S->dimSystems.find(targetName);
    if (srcSysIt != C.S->dimSystems.end() && dstSysIt != C.S->dimSystems.end()) {
      // Phase 1: compound rules via proportional matching.
      for (const auto& [ruleDstName, entry] : ruleMap) {
        if (entry.srcDimVec.size() <= 1) continue;
        ::bucle::sem::Rational k;
        bool k_set = false;
        bool proportional = true;
        for (const auto& [dim, e] : entry.srcDimVec) {
          if (e.is_zero()) continue;
          auto dIt = D.find(dim);
          if (dIt == D.end() || dIt->second.is_zero()) { proportional = false; break; }
          ::bucle::sem::Rational ratio = dIt->second / e;
          if (!k_set) { k = ratio; k_set = true; }
          else if (ratio != k) { proportional = false; break; }
        }
        if (!proportional || !k_set || k.is_zero()) continue;
        if (entry.factor != 0.0)
          totalFactor *= ::bucle::runtime::libm::pow(1.0 / entry.factor, k.to_double());
        for (const auto& [dim, e] : entry.srcDimVec) {
          auto& slot = D[dim];
          slot = slot - k * e;
          if (slot.is_zero()) D.erase(dim);
        }
        components.push_back({ruleDstName, k});
      }

      // Phase 2: simple positional rules on residual dims.
      const auto& srcBases = srcSysIt->second;
      const auto& dstBases = dstSysIt->second;
      const std::size_t n = std::min(srcBases.size(), dstBases.size());
      for (std::size_t i = 0; i < n; ++i) {
        const std::string& srcBase = srcBases[i];
        const std::string& dstBase = dstBases[i];
        auto dIt = D.find(srcBase);
        if (dIt == D.end() || dIt->second.is_zero()) continue;
        auto ruleIt = ruleMap.find(dstBase);
        if (ruleIt == ruleMap.end()) continue;
        ::bucle::sem::Rational exp = dIt->second;
        if (ruleIt->second.factor != 0.0)
          totalFactor *= ::bucle::runtime::libm::pow(1.0 / ruleIt->second.factor, exp.to_double());
        components.push_back({dstBase, exp});
        D.erase(dIt);
      }

      // Phase 3: residual check.
      for (const auto& [dimKey, exp] : D) {
        if (exp.is_zero()) continue;
        set_lower_error(C, &node, "cannot fully convert '" + sym->name +
            "' to '" + targetName + "': no rule maps dimension '" + dimKey + "'");
        convFailed = true;
        break;
      }
    }

    if (convFailed) continue;

    // Build target display unit name from matched components.
    std::string targetUnitName;
    for (const auto& [uname, exp] : components) {
      if (exp.is_zero()) continue;
      if (!targetUnitName.empty()) targetUnitName += "*";
      targetUnitName += uname;
      if (exp != ::bucle::sem::Rational(1)) {
        targetUnitName += "^" + (exp.is_integer()
            ? std::to_string(exp.num)
            : "(" + exp.to_string() + ")");
      }
    }

    ValueId shadowSlot = C.B.alloca_ty_hoisted(
        C.B.typeF64(), &C.currentFn->blocks.front(), C.allocaInsertIdx);

    ValueId origVal = C.B.load_ty(C.B.typeF64(), origSlot);
    ValueId factorV = C.B.const_f64(totalFactor);
    ValueId convVal = C.B.mul_f64(origVal, factorV);
    C.B.store_ty(C.B.typeF64(), shadowSlot, convVal);

    shadows.push_back({sym, origSlot});
    C.slots[sym] = shadowSlot;
    if (!targetUnitName.empty())
        C.unitNameOverrides[sym] = targetUnitName;
  }

  // Lower the BODY with shadow slots active.
  if (C.lowerStmtCallback) C.lowerStmtCallback(body);

  // Restore original slots and clear overrides. No back-conversion — this is
  // display-only; any writes made inside the show block are discarded.
  for (auto& e : shadows) {
    C.slots[e.sym] = e.origSlot;
    C.unitNameOverrides.erase(e.sym);
  }
}

// BUCHAR/6-9: what `s += t` and `s = s + t` append through - BUCLE's in-place
// append (BUCLE/STR-APPEND-1), given BUCHAR's spelling of the binary node and
// the numeric casts its binary `+` stringifies with (5-16). BUCHAR/1-55: a
// `char` operand appends from either spelling.
static ::bucle::lower::ops::StringAppendSpec buchar_string_append_spec() {
  ::bucle::lower::ops::StringAppendSpec spec;
  spec.intToStrFn = "buchar_cast_i64_to_str";
  spec.floatToStrFn = "buchar_cast_f64_to_str";
  spec.binaryNode = "BinaryOpASTNode";
  spec.operField = "op";
  return spec;
}

// BUCHAR/1-54: true when `target` is a qualified element, `alias.name[i]`. Its
// node carries the export's symbol (BUCHAR/3-10), but what it names is an
// element, so a write treats it as the symbol-less target an unqualified
// `name[i]` is: the address its lowering leaves in `C.addr`, at the element type
// semantics stamped on it. Read as the symbol, the store took the whole
// collection's type and overwrote the collection's handle with the element.
static bool buchar_is_qualified_element_target(
    const Context& C, const ::bucle::ast::BaseASTNode* target) {
  if (!C.S || !target || !node_type_is(*target, "MemberExprASTNode"))
    return false;
  std::string bracketKind;
  target->getFieldStr("bracket_kind", bracketKind);
  if (bracketKind != "[]") return false;
  const auto* sym = resolved_symbol(C, target);
  return sym && sym->isExternal;
}

// BUCHAR/5-34 (S2): the arm of an augmented assignment whose target the scalar
// read-modify-write below cannot express.
//
// `s += t` MEANS `s = s + t` - the decision this phase records - so a target
// whose `+` is a runtime call rather than a machine instruction takes that call
// and then the ordinary assignment engine, which is the pair the binary
// spelling has always emitted. Before this, every such target reached the
// i64/f64 selector and emitted `add ptr`; semantics now refuses the kinds that
// have no `+` at all, so only the kinds that DO arrive here.
//
// Two of them. A linear-algebra collection hands the node to the same 5-8b
// lowerer the binary operator uses, which reads the result type this node now
// carries. A string-like target concatenates through the shared view kernel,
// which is representation-neutral: an ARC `string` and an inline `string[N]`
// both present as (data, length), and a numeric operand is stringified first
// exactly as 5-16 does for the binary form.
//
// The store is impl_assign_value_at, not a bare store_ty. The result is an owned
// +1 and the target holds a value that must be released before it is
// overwritten; BUCHAR/5-33 recorded, at a neighbouring site, precisely what a
// bare store costs - the caller kept a string of the right length and someone
// else's bytes.
static bool buchar_lower_aug_assign_as_binary(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const ::bucle::sem::Type* targetSemTy,
    ValueId storeAddr,
    const std::string& targetField,
    const std::string& valueField,
    const std::string& binOp,
    const std::string& setFillRangeFn,
    const std::vector<std::pair<std::string, std::string>>& collectionCloneFns) {
  if (!C.S || !targetSemTy || storeAddr == kNoValue) return false;
  const auto* targetNode = child_field(node, targetField);
  const auto* valueNode  = child_field(node, valueField);
  if (!targetNode || !valueNode) return false;

  // 5-8b claims the node before the scalar arms see it, as it does for `+`.
  if (buchar_lower_linalg_binary(C, node, binOp, targetField, valueField)) {
    buchar_note_linalg_result(C, node);   // 1-20
    ::bucle::lower::ops::impl_assign_value_at(
        C, &node, storeAddr, targetSemTy, setFillRangeFn, collectionCloneFns);
    return true;
  }

  // BUCHAR/5-38: `b += x` is `b = b + x` on an arbitrary-precision integer,
  // whose `+` is a runtime call. The result is a registered +1, which the
  // assignment engine moves into the target after releasing the old value.
  if (targetSemTy->kind == ::bucle::sem::TypeKind::BigInt) {
    if (!buchar_lower_bigint_binary(C, node, binOp, targetField, valueField))
      return false;
    ::bucle::lower::ops::impl_assign_value_at(
        C, &node, storeAddr, targetSemTy, setFillRangeFn, collectionCloneFns);
    return true;
  }

  const bool fixedTarget =
      targetSemTy->kind == ::bucle::sem::TypeKind::FixedString;
  if (!fixedTarget && targetSemTy->kind != ::bucle::sem::TypeKind::String)
    return false;
  // Semantics has already refused every other operator on a string, so `+` is
  // the only one that reaches a string target.
  if (binOp != "+") return false;

  // BUCHAR/6-9: an ARC `string` appends in place. A `string[N]` keeps the
  // concatenation below, whose result the fixed-string arm copies into the
  // inline bytes, because its capacity is a property of its type rather than
  // something to grow.
  if (!fixedTarget)
    return ::bucle::lower::ops::impl_lower_string_append(
        C, storeAddr, valueNode, buchar_string_append_spec());

  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  auto* i64Ty = C.B.typeI64();

  ValueId lhsData = kNoValue, lhsLen = kNoValue;
  if (!buchar_string_byte_view(C, targetNode, targetSemTy, lhsData, lhsLen))
    return false;

  const ::bucle::sem::Type* valueSemTy = resolved_type(C, valueNode);
  ValueId rhsData = kNoValue, rhsLen = kNoValue;
  if (!buchar_string_byte_view(C, valueNode, valueSemTy, rhsData, rhsLen)) {
    // 5-16: `s += 3` concatenates the stringified number, as `s + 3` does. The
    // cast helpers are the ones the print/str() path materialises.
    if (!valueSemTy) return false;
    const bool isInt =
        ::bucle::sem::helpers::isIntegerFamilyKind(valueSemTy->kind);
    const bool isReal = valueSemTy->kind == ::bucle::sem::TypeKind::Real;
    if (!isInt && !isReal) return false;
    lower_operand_once(C, valueNode);
    auto vit = C.val.find(valueNode);
    if (vit == C.val.end() || vit->second == kNoValue) return false;
    ValueId numStr = dynarray_rt_call(
        C, isReal ? "buchar_cast_f64_to_str" : "buchar_cast_i64_to_str",
        ptrTy, {isReal ? C.B.typeF64() : i64Ty}, {vit->second});
    C.noteArcTemp(numStr);            // 1-11/R1: a fresh +1 no symbol names
    rhsData = dynarray_rt_call(C, "bucle_string_arc_data", ptrTy, {ptrTy},
                               {numStr});
    rhsLen  = dynarray_rt_call(C, "buchar_string_length", i64Ty, {ptrTy},
                               {numStr});
  }
  if (lhsData == kNoValue || rhsData == kNoValue) return false;

  ValueId joined = dynarray_rt_call(
      C, "bucle_string_view_concat", ptrTy,
      {ptrTy, i64Ty, ptrTy, i64Ty}, {lhsData, lhsLen, rhsData, rhsLen});
  C.noteArcTemp(joined);              // 1-11/R1
  C.val[&node] = joined;

  // The result's own type is what the engine stores, and for a `string[N]`
  // target that is the ARC string the kernel returned, copied into the inline
  // bytes by the fixed-string arm.
  ::bucle::lower::ops::impl_assign_value_at(
      C, &node, storeAddr, targetSemTy, setFillRangeFn, collectionCloneFns);
  return true;
}

void impl_buchar_lower_aug_assign(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& opField,
    const std::string& targetField,
    const std::string& valueField,
    const std::string& setFillRangeFn,
    const std::vector<std::pair<std::string, std::string>>& collectionCloneFns) {

  const auto* targetNode = child_field(node, targetField);
  const auto* valueNode  = child_field(node, valueField);
  if (!targetNode || !valueNode) return;

  auto symIt = C.S ? C.S->resolvedSymbol.find(targetNode)
                   : decltype(C.S->resolvedSymbol)::iterator{};
  // BUCHAR/1-54: a qualified element `alias.name[i]` is an element target
  // whose node carries the export's symbol; it takes the symbol-less path.
  const ::bucle::sem::Symbol* sym =
      (C.S && symIt != C.S->resolvedSymbol.end()
       && !buchar_is_qualified_element_target(C, targetNode))
          ? symIt->second : nullptr;

  // BUCHAR/1-40: an element or member target has no symbol of its own, and
  // returning here on that account is what made `a[0] += 5` store nothing at
  // all - no diagnostic, no write, and `print(a[0])` still answering 1. The
  // address it needs is the one the target expression already computes for the
  // left-hand side of a plain assignment: `impl_buchar_lower_subscript` and the
  // member path both leave it in `C.addr`, which is how `a[0] = a[0] + 5` has
  // always worked. Reading it here is the whole of the repair.
  //
  // A target that yields no address is left alone rather than half-written; that
  // is an unsupported spelling, and SG1 puts its refusal in semantics, where
  // `hook_buchar_validate_aug_assignment_target` owns it.
  ValueId storeAddr = kNoValue;
  const ::bucle::sem::Type* semType = nullptr;

  if (!sym) {
    // Through `lower_operand_once`, so the index is evaluated once however many
    // arms below also ask for the target: the guard is `C.val`/`C.addr` already
    // holding the node, which is the same guard every other consumer uses.
    lower_operand_once(C, targetNode);
    auto ait = C.addr.find(targetNode);
    if (ait == C.addr.end() || ait->second == kNoValue) return;
    storeAddr = ait->second;
    semType = resolved_type(C, targetNode);
    if (!semType) return;
  } else {
    // BUCHAR/1-59: a module global named inside a `def` has no slot in this
    // frame until one is materialised, and returning on its absence is what
    // made `gn += 1` store nothing. A local already has its slot, so this is a
    // no-op for every other symbol - the self-append arm of
    // impl_buchar_lower_assign establishes it the same way.
    (void)::bucle::lower::ops::impl_materialize_global_slot(C, sym);
    ValueId slot = C.slots.count(sym) ? C.slots.at(sym) : kNoValue;
    if (slot == kNoValue) return;

    // BUCHAR/1-1: read-modify-write through a `ref[T]` target operates on the
    // referent (§1-1.4). The slot holds the referent address; a reference is
    // always writable-through, so the binding-rebindability guard does not apply.
    const bool isRef =
        sym->declaredType
        && sym->declaredType->kind == ::bucle::sem::TypeKind::Reference
        && !sym->declaredType->params.empty();
    if (!isRef && !sym->isMutable) return;

    semType = isRef ? sym->declaredType->params[0] : sym->declaredType;
    storeAddr = slot;
    if (isRef) {
      ::bucle::bir::Type* ptrTy = sem_to_bir(C, sym->declaredType);
      storeAddr = C.B.load_ty(ptrTy, slot);   // the referent's address
    }
  }

  ::bucle::bir::Type* birType = sem_to_bir(C, semType);
  // BUCHAR/1-3C: a complex target's read-modify-write is expanded into
  // component arithmetic rather than handed to the f64/i64 pair below, for the
  // reason 1-3A recorded here: a two-field struct takes the integer arm of
  // every generic selector. `v += z` is `v = v + z`, so the augmented form
  // reuses the same component algebra the binary operator does — one
  // implementation, and no way for the two spellings to disagree.
  const bool complexTarget =
      ::bucle::sem::domainOf(semType) == ::bucle::sem::NumericDomain::Complex;
  const bool fp = semType && semType->kind == ::bucle::sem::TypeKind::Real;

  // BUCHAR/5-34 (S2): a target whose `+` is a runtime call, not an instruction,
  // takes its binary spelling's route. Read the operator before the arms below,
  // which need it too, and strip the `=` the augmented form carries.
  std::string binOp;
  node.getFieldStr(opField, binOp);
  if (binOp.size() >= 2 && binOp.back() == '=') binOp.pop_back();
  if (buchar_lower_aug_assign_as_binary(C, node, semType, storeAddr, targetField,
                                        valueField, binOp, setFillRangeFn,
                                        collectionCloneFns))
    return;

  // BUCHAR/1-68: the target is read and written at its storage width. A narrow
  // integer occupies its declared bytes and `birType` is its 64-bit value type,
  // so a plain i64 load read the next element into the high bytes and the i64
  // store wrote seven bytes past the target - `a[0] += a[0]` over
  // `dynarray[uint8]` changed `a[1]`. The two core helpers are the ones every
  // other narrow access already uses; for any other target they are the plain
  // load and store this arm always made.
  ValueId lhsV = ::bucle::lower::ops::impl_load_scalar(C, semType, birType,
                                                       storeAddr);

  if (C.lowerExprCallback) C.lowerExprCallback(valueNode);
  auto it = C.val.find(valueNode);
  if (it == C.val.end() || it->second == kNoValue) return;
  ValueId rhsV = it->second;

  std::string op;
  node.getFieldStr(opField, op);

  ValueId result = kNoValue;
  if (complexTarget) {
    // The value operand widens into the complex domain exactly as it does at a
    // declaration or an assignment, so `v += 1` and `v += 1.` mean what they
    // say. `%=` has no complex meaning and is not reachable: the `%` row is
    // spelled `integer`, so semantics has already refused it.
    auto vtIt = C.S ? C.S->resolvedType.find(valueNode)
                    : decltype(C.S->resolvedType)::iterator{};
    const ::bucle::sem::Type* valTy =
        (C.S && vtIt != C.S->resolvedType.end()) ? vtIt->second : nullptr;
    ComplexParts a = buchar_complex_split(C, semType, lhsV);
    ComplexParts b = buchar_complex_operand(C, valTy, semType, rhsV);
    if (a.re == kNoValue || b.re == kNoValue) return;
    const std::string binOp = op.substr(0, 1);
    result = buchar_complex_arith(C, binOp, semType, a, b, nullptr);
  }
  else if (op == "+=") result = fp ? C.B.add_f64(lhsV, rhsV) : C.B.add_i64(lhsV, rhsV);
  else if (op == "-=") result = fp ? C.B.sub_f64(lhsV, rhsV) : C.B.sub_i64(lhsV, rhsV);
  else if (op == "*=") result = fp ? C.B.mul_f64(lhsV, rhsV) : C.B.mul_i64(lhsV, rhsV);
  // 7-J: a compound assignment divides exactly as its binary spelling does, so
  // it carries the same guard. `a /= b` and `a = a / b` must not differ in
  // whether a zero divisor is reported. The test is the operand's own integer
  // kind rather than `!fp`: a PhysicalQuantity is not Real, arrives here on the
  // non-`fp` path, and still divides in floating point.
  else if (op == "/=" || op == "%=") {
    const bool intDivisor =
        semType && ::bucle::sem::helpers::isIntegerFamilyKind(semType->kind)
        && !::bucle::lower::ops::impl_divisor_is_proven_nonzero(C, valueNode);
    if (intDivisor)
      ::bucle::lower::ops::impl_emit_nonzero_divisor_guard(C, op.c_str(), rhsV);
    // BUCHAR/1-52: unsigned exactly when the binary spelling would be - an
    // integer operation either of whose operands is an unsigned 64-bit value.
    const ::bucle::sem::Type* valueTy = nullptr;
    if (C.S) {
      auto vt = C.S->resolvedType.find(valueNode);
      if (vt != C.S->resolvedType.end()) valueTy = vt->second;
    }
    const bool asUnsigned = semType && valueTy
        && ::bucle::sem::helpers::isIntegerFamilyKind(semType->kind)
        && ::bucle::sem::helpers::isIntegerFamilyKind(valueTy->kind)
        && (::bucle::lower::ops::impl_is_unsigned_wide(C, semType)
            || ::bucle::lower::ops::impl_is_unsigned_wide(C, valueTy));
    if (op == "%=") result = asUnsigned ? C.B.urem_i64(lhsV, rhsV)
                                        : C.B.srem_i64(lhsV, rhsV);
    else            result = fp ? C.B.fdiv_f64(lhsV, rhsV)
                         : asUnsigned ? C.B.udiv_i64(lhsV, rhsV)
                                      : C.B.sdiv_i64(lhsV, rhsV);
  }
  if (result == kNoValue) return;

  ::bucle::lower::ops::impl_store_scalar(C, semType, birType, storeAddr, result);
}

// ─────────────────────────────────────────────────────────────────────────────
// impl_buchar_lower_ref_expr — `ref <lvalue>` yields the operand's address.
// The reference *value* is that pointer; it is stored into a `ref[T]` slot at a
// declaration/rebind, or forwarded to a `ref` parameter (Stage 2).
// ─────────────────────────────────────────────────────────────────────────────
void impl_buchar_lower_ref_expr(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& operandField) {
  const auto* operand = child_field(node, operandField);
  if (!operand || !C.S) return;

  // BUCHAR/1-54: a qualified element names an element, not the export whose
  // symbol its node carries, so it takes the element-address path below.
  const ::bucle::sem::Symbol* opSym = nullptr;
  if (!buchar_is_qualified_element_target(C, operand)) {
    auto it = C.S->resolvedSymbol.find(operand);
    if (it != C.S->resolvedSymbol.end()) opSym = it->second;
  }

  // §1-1.5: `ref` of an existing reference yields the SAME held address (a
  // reference to the same ultimate referent), i.e. the pointer loaded from the
  // source reference's slot.
  if (opSym && opSym->declaredType
      && opSym->declaredType->kind == ::bucle::sem::TypeKind::Reference) {
    ValueId slot = C.slots.count(opSym) ? C.slots.at(opSym) : kNoValue;
    if (slot != kNoValue) {
      ::bucle::bir::Type* ptrTy = sem_to_bir(C, opSym->declaredType);
      C.val[&node] = C.B.load_ty(ptrTy, slot);
    }
    return;
  }

  // Plain variable/parameter: the reference value is its storage slot address.
  if (opSym) {
    ValueId slot = C.slots.count(opSym) ? C.slots.at(opSym) : kNoValue;
    if (slot != kNoValue) C.val[&node] = slot;
    return;
  }

  // Member/array-element operand (Stage 3): lower it for its element address.
  if (C.lowerExprCallback) C.lowerExprCallback(operand);
  auto ait = C.addr.find(operand);
  if (ait != C.addr.end() && ait->second != kNoValue)
    C.val[&node] = ait->second;
}

// BUCHAR/1-93: `c = [s, 4]` into a `dynarray[variant, …]` is built by the
// declaration's construction, which boxes each leaf through
// `buchar_store_variant`. Core's literal population stored each scalar raw,
// because boxing is BUCHAR's, and the first read found no valid tag. `c = []`
// names no element to box and stays on core's path.
static bool buchar_assigns_variant_dynarray_literal(
    const ::bucle::sem::Type* targetType,
    const ::bucle::ast::BaseASTNode* rhsNode) {
  return targetType && targetType->kind == ::bucle::sem::TypeKind::DynArray
      && !targetType->params.empty() && targetType->params[0]
      && targetType->params[0]->kind == ::bucle::sem::TypeKind::TaggedUnion
      && rhsNode && node_type_is(*rhsNode, "ArrayLiteralASTNode")
      && !buchar_literal_names_no_elements(rhsNode);
}

// The rest is core's whole-dynarray assignment, restated at `address`: a
// runtime-extent target keeps the shape it has now (1-14), read before the RHS
// is lowered, and the old array is released only after the new one is built,
// so `c = [c[1], c[0]]` reads the old elements.
static void buchar_assign_variant_dynarray_literal(
    Context& C, ValueId address, const ::bucle::sem::Type* targetType,
    const ::bucle::ast::BaseASTNode* rhsNode) {
  auto* ptrTy = C.B.typePtr(C.B.typeI8());
  auto* i64Ty = C.B.typeI64();
  std::vector<ValueId> extents;
  const std::vector<ValueId>* extentsPtr = nullptr;
  const long long rank =
      targetType->dynArrayRank >= 1 ? targetType->dynArrayRank : 1;
  const bool anyRuntime = std::any_of(
      targetType->arrayDims.begin(), targetType->arrayDims.end(),
      [](long long d) { return d < 0; });
  if (anyRuntime
      && static_cast<long long>(targetType->arrayDims.size()) == rank) {
    ValueId shapeSrc = C.B.load_ty(ptrTy, address);
    for (long long i = 0; i < rank; ++i) {
      // A null target falls back to the declared extent, as in core.
      const long long declared =
          targetType->arrayDims[i] < 0 ? 0 : targetType->arrayDims[i];
      extents.push_back(dynarray_rt_call(
          C, "buchar_dynarray_dimension_or", i64Ty, {ptrTy, i64Ty, i64Ty},
          {shapeSrc, C.B.const_i64(i), C.B.const_i64(declared)}));
    }
    extentsPtr = &extents;
  }
  ValueId owned = construct_dynarray_value(
      C, targetType, rhsNode, ptrTy, /*typeNode=*/nullptr, extentsPtr);
  ValueId oldV = C.B.load_ty(ptrTy, address);
  C.B.arc_release(oldV);
  C.B.store_ty(ptrTy, address, owned);
}

// BUCHAR/1-14: claim an array-literal RHS before core lowers it. Core allocates
// the replacement itself — only it knows the target's current extents — so the
// literal op must not build a second, differently-shaped array from the same
// node. Marking here rather than in core keeps the policy (which target kinds
// own their literal) in the language, as LA1 requires; core never sees the mark.
//
// Both aggregate kinds whose assignment path materialises the literal itself:
// core fills a StaticArray target's inline buffer element by element, and
// allocates a DynArray target's replacement from the target's own extents.
// `list` and `set` are absent deliberately — core moves the value the literal
// op produced for those, so their single construction is the right one.
//
// BUCHAR/1-99: `targetTy` is the type core stores, so a `ref[T]` write-through
// passes the referent's type. That arm used to lower its RHS unclaimed, and for
// a runtime-extent referent the literal op's own array, allocated at the
// declared extent 0, tripped the length guard before core ever read the
// referent's extents.
static void buchar_claim_assigned_literal(
    Context& C, const ::bucle::ast::BaseASTNode* rhsNode,
    const ::bucle::sem::Type* targetTy) {
  if (!rhsNode || !targetTy || !node_type_is(*rhsNode, "ArrayLiteralASTNode"))
    return;
  if (targetTy->kind == ::bucle::sem::TypeKind::DynArray
      || targetTy->kind == ::bucle::sem::TypeKind::StaticArray)
    C.assignOwnedCollectionLiterals.insert(rhsNode);
}

// BUCHAR/5-26 (DG-INIT-B): `a = []` on a static array whose elements own ARC.
// Core zeroes the buffer, which is the right resting state for a language that
// leaves an uninitialised ARC slot null — but BUCHAR default-CONSTRUCTS one
// (5-24 for `string`, slice 1 for the collections), so a null element would be
// the very unconstructed state slice 1 removed. Releasing the old elements and
// rebuilding them keeps `a = []` meaning "a is now empty" rather than "a now
// holds freed pointers". BUCHAR/1-99: a `ref[T]` write-through is the same
// assignment at the referent's address, and skipping this there left null
// elements that the next read dereferenced.
static bool buchar_empties_arc_static_array(
    const ::bucle::sem::Type* targetTy,
    const ::bucle::ast::BaseASTNode* rhsNode) {
  return targetTy && targetTy->kind == ::bucle::sem::TypeKind::StaticArray
      && !targetTy->params.empty()
      && ::bucle::sem::helpers::transitivelyOwnsArc(targetTy)
      && rhsNode && node_type_is(*rhsNode, "ArrayLiteralASTNode")
      && buchar_literal_names_no_elements(rhsNode);
}

static void buchar_empty_arc_static_array(
    Context& C, ValueId addrV, const ::bucle::sem::Type* targetTy) {
  aggregate_arc_op(C, addrV, targetTy, /*destroy=*/2);
  C.B.memset(addrV, C.B.const_i64(0),
             C.B.size_of_ty(sem_to_bir_inline(C, targetTy)));
  construct_arc_value_at(C, addrV, targetTy);
}

// ─────────────────────────────────────────────────────────────────────────────
// impl_buchar_lower_assign — assignment with `ref[T]` target awareness.
// A reference target is either written through (RHS is a value of type T) or
// rebound (RHS is a `ref …` expression, §1-1.5); all other targets forward to
// the generic core assignment.
// ─────────────────────────────────────────────────────────────────────────────
void impl_buchar_lower_assign(
    Context& C,
    const ::bucle::ast::BaseASTNode& node,
    const std::string& lhsField,
    const std::string& rhsField,
    const std::string& setFillRangeFn,
    const std::vector<std::pair<std::string, std::string>>& collectionCloneFns) {
  const auto* lhsNode = child_field(node, lhsField);
  const auto* rhsNode = child_field(node, rhsField);

  const bool qualifiedElement = buchar_is_qualified_element_target(C, lhsNode);
  const ::bucle::sem::Symbol* lhsSym = nullptr;
  if (lhsNode && C.S && !qualifiedElement) {
    auto it = C.S->resolvedSymbol.find(lhsNode);
    if (it != C.S->resolvedSymbol.end()) lhsSym = it->second;
  }

  // BUCHAR/6-9: `s = s + t` appends, as `s += t` does. buchar_record_slot_address
  // answers the referent's address for a `ref string` and the slot otherwise,
  // so a write-through takes the same path; a rebind has a `ref` RHS and is
  // never this shape. A module global named inside a `def` has no slot until one
  // is materialised for this frame, so the lookup establishes it first.
  const auto appendSpec = buchar_string_append_spec();
  if (const auto* operand = ::bucle::lower::ops::impl_self_append_operand(
          C, lhsNode, lhsSym, rhsNode, appendSpec)) {
    (void)::bucle::lower::ops::impl_materialize_global_slot(C, lhsSym);
    ValueId slot = C.slots.count(lhsSym) ? C.slots.at(lhsSym) : kNoValue;
    if (slot != kNoValue
        && ::bucle::lower::ops::impl_lower_string_append(
               C, buchar_record_slot_address(C, lhsSym, slot), operand,
               appendSpec))
      return;
  }

  if (lhsSym && lhsSym->declaredType
      && lhsSym->declaredType->kind == ::bucle::sem::TypeKind::Reference
      && !lhsSym->declaredType->params.empty() && rhsNode) {
    ValueId slot = C.slots.count(lhsSym) ? C.slots.at(lhsSym) : kNoValue;
    if (slot == kNoValue) return;
    ::bucle::bir::Type* ptrTy = sem_to_bir(C, lhsSym->declaredType);

    // Rebind ⟺ RHS is a `ref …` expression; a bare reference RHS reads
    // transparently and is a write-through (§1-1.5).
    std::string rtn;
    ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(rhsNode->nodeTypeId(), rtn);
    const bool rebind = rtn.find("RefExprASTNode") != std::string::npos;

    const ::bucle::sem::Type* referentType = lhsSym->declaredType->params[0];
    if (!rebind && referentType
        && referentType->kind == ::bucle::sem::TypeKind::TaggedUnion) {
      ValueId refAddr = C.B.load_ty(ptrTy, slot);
      (void)buchar_store_variant(C, refAddr, referentType, rhsNode,
                                 /*overwrite=*/true);
      return;
    }
    if (!rebind
        && buchar_assigns_variant_dynarray_literal(referentType, rhsNode)) {
      buchar_assign_variant_dynarray_literal(
          C, buchar_record_slot_address(C, lhsSym, slot), referentType,
          rhsNode);
      return;
    }

    // BUCHAR/1-99: the write-through takes the plain-target path's two literal
    // steps below at the referent's address and type, before the RHS is lowered.
    if (!rebind) {
      buchar_claim_assigned_literal(C, rhsNode, referentType);
      if (buchar_empties_arc_static_array(referentType, rhsNode)) {
        buchar_empty_arc_static_array(
            C, buchar_record_slot_address(C, lhsSym, slot), referentType);
        return;
      }
    }

    if (C.lowerExprCallback) C.lowerExprCallback(rhsNode);

    if (rebind) {
      ValueId rhsV = C.val.count(rhsNode) ? C.val.at(rhsNode) : kNoValue;
      if (rhsV == kNoValue) return;
      C.B.store_ty(ptrTy, slot, rhsV);           // overwrite the held address
      return;
    }

    // BUCHAR/5-33: a write-through (§1-1.5) is an ordinary assignment into the
    // referent's storage, so it goes through the core assignment engine at the
    // referent's address and the referent's type. It used to be a bare
    // `store_ty` here, which took none of the ownership that engine applies:
    // the overwritten value was never released and the new one was still a
    // statement temporary, so the statement-boundary drain freed exactly what
    // the caller now named. `t = t + "ab";` through a `ref string` handed the
    // caller a string of the right LENGTH and someone else's BYTES.
    //
    // The bare store also skipped everything else an assignment means, so the
    // defect was never confined to `string`: `z = 1.` through a `ref complex`
    // wrote the real part and left the old imaginary one, a `ref string[15]`
    // stored an ARC pointer into inline bytes, a record leaked its old ARC
    // leaves, and a `ref array[T, n]` stored a pointer into element 0. One
    // store, every kind, and the engine already had a correct arm for each.
    //
    // Which of the two meanings an assignment to a `ref[T]` has — rebind the
    // binding or write through it — stays here, because it is BUCHAR's (§1-1.5)
    // and is read off the RHS. So does the rule that a `let`-bound reference is
    // still writable-through: its immutability governs rebinding, and core's
    // own immutable-binding rejection would refuse it.
    ValueId refAddr = buchar_record_slot_address(C, lhsSym, slot);
    ::bucle::lower::ops::impl_assign_value_at(
        C, rhsNode, refAddr, referentType, setFillRangeFn, collectionCloneFns);
    return;
  }

  const ::bucle::sem::Type* targetType = nullptr;
  if (lhsSym) {
    targetType = lhsSym->declaredType;
  } else if (lhsNode && C.S) {
    auto tit = C.S->resolvedType.find(lhsNode);
    if (tit != C.S->resolvedType.end()) targetType = tit->second;
  }
  if (targetType
      && targetType->kind == ::bucle::sem::TypeKind::TaggedUnion
      && lhsNode && rhsNode) {
    ValueId address = kNoValue;
    auto ait = C.addr.find(lhsNode);
    if (ait != C.addr.end()) address = ait->second;
    // BUCHAR/1-76: a module global has no slot in a function frame until its
    // address is materialized there. Without this the lookup missed, the store
    // below declined, and core wrote the raw scalar over the tag/payload pair.
    if (address == kNoValue && lhsSym) {
      (void)::bucle::lower::ops::impl_materialize_global_slot(C, lhsSym);
      address = slot_for(C, lhsSym);
    }
    if (address == kNoValue && C.lowerExprCallback) {
      C.lowerExprCallback(lhsNode);
      ait = C.addr.find(lhsNode);
      if (ait != C.addr.end()) address = ait->second;
    }
    if (buchar_store_variant(C, address, targetType, rhsNode,
                             /*overwrite=*/true))
      return;
  }

  if (buchar_assigns_variant_dynarray_literal(targetType, rhsNode) && lhsNode) {
    ValueId address = kNoValue;
    auto ait = C.addr.find(lhsNode);
    if (ait != C.addr.end()) address = ait->second;
    if (address == kNoValue && lhsSym) {
      (void)::bucle::lower::ops::impl_materialize_global_slot(C, lhsSym);
      address = slot_for(C, lhsSym);
    }
    if (address == kNoValue && C.lowerExprCallback) {
      C.lowerExprCallback(lhsNode);
      ait = C.addr.find(lhsNode);
      if (ait != C.addr.end()) address = ait->second;
    }
    if (address != kNoValue) {
      buchar_assign_variant_dynarray_literal(C, address, targetType, rhsNode);
      return;
    }
  }

  // The target type resolves exactly as core's `storeSemTy` does, so a field or
  // element target (`r.f = [...]`, `a[i] = [...]`) — which names no symbol — is
  // claimed too, not just a plain variable.
  if (rhsNode && lhsNode && node_type_is(*rhsNode, "ArrayLiteralASTNode")) {
    const ::bucle::sem::Type* targetTy = nullptr;
    if (lhsSym) {
      targetTy = lhsSym->declaredType;
    } else if (C.S) {
      auto tit = C.S->resolvedType.find(lhsNode);
      if (tit != C.S->resolvedType.end()) targetTy = tit->second;
    }
    buchar_claim_assigned_literal(C, rhsNode, targetTy);

    if (buchar_empties_arc_static_array(targetTy, rhsNode)) {
      if (C.lowerExprCallback) C.lowerExprCallback(lhsNode);
      ValueId addrV = kNoValue;
      auto ait = C.addr.find(lhsNode);
      if (ait != C.addr.end()) addrV = ait->second;
      if (addrV == kNoValue && lhsSym && C.slots.count(lhsSym))
        addrV = C.slots.at(lhsSym);
      if (addrV != kNoValue) {
        buchar_empty_arc_static_array(C, addrV, targetTy);
        return;
      }
    }
  }

  // BUCHAR/1-54: core's assignment path reads the target's symbol for itself,
  // which for a qualified element is the export, so the element is stored here
  // the way core stores any symbol-less target: RHS, then the target's address.
  if (qualifiedElement) {
    if (!rhsNode || !C.lowerExprCallback) return;
    C.lowerExprCallback(rhsNode);
    lower_operand_once(C, lhsNode);
    auto ait = C.addr.find(lhsNode);
    if (ait == C.addr.end() || ait->second == kNoValue) {
      set_lower_error(C, lhsNode,
          "internal: qualified element target yielded no address");
      return;
    }
    ::bucle::lower::ops::impl_assign_value_at(
        C, rhsNode, ait->second, targetType, setFillRangeFn,
        collectionCloneFns);
    return;
  }

  // Non-reference target: the generic core assignment path.
  ::bucle::lower::ops::impl_lower_assign(
      C, node, lhsField, rhsField, setFillRangeFn, collectionCloneFns);
}

} // namespace bucle::langs::buchar::lowering::ops
