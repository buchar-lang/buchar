// =============================================
// File: languages\buchar\sem\include\bucle\langs\buchar\sem\variant_type.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research
//
// BUCHAR/1-36 - the one place BUCHAR's closed `variant` type is built.
//
// The four alternatives and the inline payload width are BUCHAR's ABI (1-16,
// A1/B6/C1/E2), and before this header they were written twice: once in the
// semantic hooks and once in the module resolver, which resolves `variant` in
// an imported unit's annotation. Two statements of one closed alternative list
// is the C5 defect class 1-36 exists to remove, and DG-1-36-A adds a payload
// width that would otherwise have been a third and a fourth.
//
// Header-only because it is one call over an interned type: `ensureTaggedUnion
// Type` already deduplicates, so both callers reach the identical `Type*`.

#ifndef LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SEM_VARIANT_TYPE_HPP
#define LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SEM_VARIANT_TYPE_HPP

#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/sem/helpers.hpp>
#include <bucle/compiler/sem/type.hpp>

#include <cstdint>
#include <vector>

namespace bucle::langs::buchar::sem {

// BUCHAR's variant is `{ i64 tag, [2 x i64] payload }`, so sixteen payload
// bytes beside the tag. The number is stated HERE and nowhere else on the
// compiler side; `buchar_variant_rt.c` states the C half of the same ABI, and
// `check_vocabulary_agreement.py` is what proves the two agree (DG-1-36-E).
//
// Sixteen is what `complex` needs — two binary64 components — and it is the
// widest alternative; the other three are eight, a `string` being a handle.
//
// THAT THE WIDEST ALTERNATIVE FITS IS AUDITED, NOT DIAGNOSED. A located
// semantic diagnostic would need a source that can reach the failure, and a
// closed four-alternative union has none: the list is chosen here, in C++, so a
// program cannot widen it. The failure it guards against is a future edit
// adding a fifth alternative, and the thing that catches an edit is a check
// over the sources it would have to change — which is what
// `check_vocabulary_agreement.py` does for this constant and for the tag order
// below.
inline constexpr std::uint32_t kVariantPayloadBytes = 16;

// The alternatives, in TAG ORDER. The order is the ABI: a tag is an index into
// this list, which is what lets core walk a union without learning one BUCHAR
// name, and what `buchar_variant_rt.c`'s BUCHAR_VARIANT_* ordinals restate.
inline std::vector<const ::bucle::sem::Type*> variantAlternatives(
    ::bucle::sem::Context& sem) {
  return {::bucle::sem::helpers::ensureBuiltinType(sem, "int"),
          ::bucle::sem::helpers::ensureBuiltinType(sem, "float"),
          ::bucle::sem::helpers::ensureBuiltinType(sem, "complex"),
          ::bucle::sem::helpers::ensureBuiltinType(sem, "string")};
}

// BUCLE/VARIANT-1 (DG-VARIANT-1-A): the alternative a value of `source` is
// BOXED into when it fills `variant`, as its tag, or -1 when no alternative
// accepts it. This is BUCHAR's boxing rule, stated once: semantics asks it to
// accept a value and records its answer in `taggedUnionAlternative`, which is
// the only place lowering learns it. A value boxes by its existing domain and
// never widens to reach an alternative: a narrow integer selects the `int`
// alternative and a fixed string the ARC `string` one. A variant source is
// copied whole, not boxed, and so answers -1 here.
inline int variantAcceptingAlternative(const ::bucle::sem::Type* variant,
                                       const ::bucle::sem::Type* source) {
  if (!variant || variant->kind != ::bucle::sem::TypeKind::TaggedUnion
      || !source || source->kind == ::bucle::sem::TypeKind::TaggedUnion)
    return -1;
  for (std::size_t i = 0; i < variant->params.size(); ++i) {
    const auto* alternative = variant->params[i];
    if (!alternative) continue;
    if (alternative == source
        || (alternative->kind == ::bucle::sem::TypeKind::Integer
            && ::bucle::sem::helpers::isIntegerFamilyKind(source->kind))
        || (alternative->kind == ::bucle::sem::TypeKind::String
            && ::bucle::sem::helpers::isStringLike(source)))
      return static_cast<int>(i);
  }
  return -1;
}

// The interned `variant` type. Every reach — an annotation, an imported unit's
// annotation, a `case type` arm — must come through here, so that one payload
// width and one alternative order describe every variant in the program.
inline const ::bucle::sem::Type* ensureVariantType(::bucle::sem::Context& sem) {
  return ::bucle::sem::helpers::ensureTaggedUnionType(
      sem, "variant", variantAlternatives(sem), kVariantPayloadBytes);
}

} // namespace bucle::langs::buchar::sem

#endif // LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SEM_VARIANT_TYPE_HPP
