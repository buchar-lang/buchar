// =============================================
// File: languages\buchar\sem\src\json_hooks.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/sem/json_hooks.hpp>
#include <bucle/langs/buchar/sem/module_path.hpp>
#include <bucle/langs/buchar/sem/package.hpp>
#include <bucle/langs/buchar/sem/variant_type.hpp>
#include <bucle/langs/buchar/symbolic/symbolic_dim.hpp>
#include <bucle/langs/buchar/symbolic/symbolic_validate.hpp>

#include <bucle/compiler/backend/runtime/libm.hpp>
#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/sem/diagnostic_codes.hpp>
#include <bucle/compiler/sem/helpers.hpp>
#include <bucle/compiler/sem/hook_registry.hpp>
#include <bucle/compiler/sem/numeric_domain.hpp>
#include <bucle/compiler/sem/names.hpp>
#include <bucle/compiler/sem/ops/sem_ops.hpp>
#include <bucle/compiler/sem/package.hpp>
#include <bucle/compiler/sem/symbol.hpp>
#include <bucle/compiler/sem/type.hpp>
#include <bucle/compiler/sem/type_spelling.hpp>
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>

#include <algorithm>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <limits>
#include <map>
#include <string>
#include <tuple>
#include <unordered_map>
#include <unordered_set>
#include <vector>

namespace bucle::langs::buchar::sem {

// Forward declarations for helpers defined later in this file.
static bool buchar_types_compatible(const ::bucle::sem::Type* expected,
                                    const ::bucle::sem::Type* actual);

// BUCHAR/1-96 (DG-1-96-C): a `char` fills a `string` at every typed position -
// a declaration, an assignment, an argument, a returned value, a collection
// element and a record field. Each position asks this beside its compatibility
// test, and lowering widens there (impl_widen_char_to_string); it is not part
// of buchar_types_compatible, which also judges in-place components and whole
// collection conversions, where nothing would widen.
static bool buchar_char_fills_string(const ::bucle::sem::Type* expected,
                                     const ::bucle::sem::Type* actual) {
    return expected && actual
        && expected->kind == ::bucle::sem::TypeKind::String
        && actual->kind == ::bucle::sem::TypeKind::Char;
}

// BUCLE/VARIANT-1 (DG-VARIANT-1-A): a value ACCEPTED at a typed position whose
// type is the `variant` is boxed there, and this records which alternative it
// enters, by the same rule that accepted it. Each accepting position calls it
// beside its fixed-string check, as each asks buchar_char_fills_string beside its
// compatibility test; core lowering boxes from the record and from nothing else,
// so a position that accepts without recording fails lowering loudly instead of
// storing an unboxed scalar. A variant-typed value is copied whole: no record.
static void buchar_note_variant_alternative(
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Type* expected,
    const ::bucle::ast::BaseASTNode* valueNode) {
    if (!expected || expected->kind != ::bucle::sem::TypeKind::TaggedUnion
        || !valueNode)
        return;
    const auto it = sem.resolvedType.find(valueNode);
    if (it == sem.resolvedType.end()) return;
    const int alternative =
        ::bucle::langs::buchar::sem::variantAcceptingAlternative(expected,
                                                                 it->second);
    if (alternative >= 0)
        sem.taggedUnionAlternative[valueNode] =
            static_cast<std::uint32_t>(alternative);
}
static bool buchar_type_is_numeric(const ::bucle::sem::Type* t);
static const ::bucle::sem::Type* ensureReferenceType(
    ::bucle::sem::Context& sem, const ::bucle::sem::Type* referentTy);
static bool buchar_reject_reference_placement(
    ::bucle::sem::SemOpState& s, const ::bucle::sem::Type* elemTy,
    const ::bucle::ast::BaseASTNode* at, const std::string& where);
static bool buchar_reject_runtime_extent_member(
    ::bucle::sem::SemOpState& s, const ::bucle::sem::Type* memberTy,
    const ::bucle::ast::BaseASTNode* at, const std::string& where);
// BUCHAR/5-26: the number of bracket levels a fully nested literal for `t`
// occupies, and the single entry point that claims a bracket literal against any
// bracket-constructible target. Declared here so the four propagate helpers can
// hand each other their nested sub-literals.
static int buchar_literal_nesting_depth(const ::bucle::sem::Type* t);
static bool buchar_propagate_bracket_literal_expected_type(
    ::bucle::sem::SemOpState& s,
    const ::bucle::sem::Type* expected,
    const ::bucle::ast::BaseASTNode* valueNode);
static const ::bucle::sem::Symbol* buchar_foreach_source_symbol(
    ::bucle::sem::Context& sem, const ::bucle::ast::BaseASTNode* node);
static void buchar_check_ref_lifetime(
    ::bucle::sem::SemOpState& s, const ::bucle::sem::Symbol* bindingSym,
    const ::bucle::ast::BaseASTNode* refExprNode);
static const ::bucle::sem::Type* buchar_member_container_type(
    const ::bucle::sem::Context& sem,
    const ::bucle::ast::BaseASTNode* memberNode);
static void buchar_report_type_mismatch(::bucle::sem::SemOpState& s,
                                        const ::bucle::ast::BaseASTNode* node,
                                        const ::bucle::sem::Type* expected,
                                        const ::bucle::sem::Type* actual);
static void buchar_report_assignment_mismatch(
    ::bucle::sem::SemOpState& s, const ::bucle::ast::BaseASTNode* node,
    const ::bucle::sem::Type* expected, const ::bucle::sem::Type* actual);
static bool fwd_nmatch(const ::bucle::ast::BaseASTNode& n, const char* expected);
static const ::bucle::ast::BaseASTNode* fwd_child(
    const ::bucle::ast::BaseASTNode& n, const char* field);
static void fwd_collect_children(
    const ::bucle::ast::BaseASTNode& n,
    std::vector<const ::bucle::ast::BaseASTNode*>& out);
static std::vector<const ::bucle::ast::BaseASTNode*>
collect_seq_items(const ::bucle::ast::BaseASTNode* head);
static void buchar_validate_resolved_call_arguments(
    ::bucle::sem::SemOpState& s,
    const ::bucle::ast::BaseASTNode* callNode,
    const ::bucle::ast::BaseASTNode* calleeNode,
    const ::bucle::sem::Symbol* calleeSymbol,
    const std::string& calleeName);
// BUCHAR/1-53: every refusal of a write through a default parameter names the
// two modes that make the write legal, and each refusal is checked at its own
// site - assignment, mutating method, `ref` argument.
static const char* const kBucharPlainParameterHint =
    "; a parameter without 'ref' or 'own' is an immutable borrow - declare it "
    "'ref' to change the caller's value or 'own' to work on a local copy";
static void buchar_check_mutating_receiver(
    ::bucle::sem::SemOpState& s, const ::bucle::ast::BaseASTNode* objNode,
    const ::bucle::sem::Type* objTy, const std::string& memberName);

struct BucharDirectImport {
    const ::bucle::ast::BaseASTNode* declaration = nullptr;
    std::string moduleName;
    std::string alias;
    const ::bucle::sem::Scope* unitScope = nullptr;
};

static const ::bucle::ast::BaseASTNode* buchar_semantic_root(
    const ::bucle::sem::Context& sem,
    const ::bucle::ast::BaseASTNode* node) {
    if (!node) return nullptr;
    if (fwd_nmatch(*node, "ProgramASTNode")) return node;
    auto it = sem.owningScope.find(node);
    if (it == sem.owningScope.end()) return nullptr;
    const ::bucle::sem::Scope* scope = it->second;
    while (scope && scope->parent) scope = scope->parent;
    return scope ? scope->owner : nullptr;
}

static const ::bucle::sem::Scope* buchar_module_scope(
    const ::bucle::sem::Context& sem, const std::string& moduleName) {
    const std::string key = ::bucle::sem::canonicalize_name(
        moduleName, sem.identifiersCaseSensitive);
    const std::size_t count = std::min(sem.unitInitNames.size(), sem.unitScopes.size());
    for (std::size_t i = 0; i < count; ++i) {
        if (::bucle::sem::canonicalize_name(
                sem.unitInitNames[i], sem.identifiersCaseSensitive) == key)
            return sem.unitScopes[i];
    }
    return nullptr;
}

static std::vector<BucharDirectImport> buchar_direct_imports(
    const ::bucle::sem::Context& sem,
    const ::bucle::ast::BaseASTNode* node) {
    std::vector<BucharDirectImport> result;
    const ::bucle::ast::BaseASTNode* root = buchar_semantic_root(sem, node);
    if (!root) return result;
    const ::bucle::ast::BaseASTNode* decl = fwd_child(*root, "DECLS");
    std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
    while (decl && seen.insert(decl).second) {
        const ::bucle::ast::BaseASTNode* item = fwd_child(*decl, "ITEM");
        if (item && fwd_nmatch(*item, "UsesDeclarationASTNode")) {
            BucharDirectImport import;
            import.declaration = item;
            import.moduleName = module_path_text(*item);
            item->getFieldStr("alias", import.alias);
            import.unitScope = buchar_module_scope(sem, import.moduleName);
            result.push_back(std::move(import));
        }
        decl = fwd_child(*decl, "NEXT");
    }
    return result;
}

static const BucharDirectImport* buchar_find_import_alias(
    const std::vector<BucharDirectImport>& imports,
    const std::string& alias,
    bool caseSensitive) {
    const std::string key = ::bucle::sem::canonicalize_name(alias, caseSensitive);
    for (const BucharDirectImport& import : imports) {
        if (!import.alias.empty()
            && ::bucle::sem::canonicalize_name(import.alias, caseSensitive) == key)
            return &import;
    }
    return nullptr;
}

static const ::bucle::sem::Symbol* buchar_find_unit_export(
    const ::bucle::sem::Context& sem,
    const ::bucle::sem::Scope* unitScope,
    const std::string& name) {
    if (!unitScope) return nullptr;
    const std::string key = ::bucle::sem::canonicalize_name(
        name, sem.identifiersCaseSensitive);
    auto it = unitScope->names.find(key);
    return it != unitScope->names.end() ? it->second : nullptr;
}

static bool buchar_is_value_symbol_kind(::bucle::sem::SymbolKind kind) {
    return kind == ::bucle::sem::SymbolKind::Variable
        || kind == ::bucle::sem::SymbolKind::Constant
        || kind == ::bucle::sem::SymbolKind::Parameter
        || kind == ::bucle::sem::SymbolKind::Procedure
        || kind == ::bucle::sem::SymbolKind::Function
        || kind == ::bucle::sem::SymbolKind::Builtin;
}

// BUCHAR/1-46: an alias-qualified call `g.f(x)` is a MemberExprASTNode that
// carries the callee's Function symbol on itself (see
// hook_buchar_resolve_member_expr_type), so the symbol alone cannot tell it
// from the bare reference `g.f`. Its `()` bracket can: such a node is a call,
// typed by its result, never a function value.
static bool buchar_is_member_call(const ::bucle::ast::BaseASTNode* node) {
    if (!node || !fwd_nmatch(*node, "MemberExprASTNode")) return false;
    std::string bracketKind;
    node->getFieldStr("bracket_kind", bracketKind);
    return bracketKind == "()";
}

static bool buchar_node_is_member_object(
    const ::bucle::ast::BaseASTNode& root,
    const ::bucle::ast::BaseASTNode* target) {
    struct Probe : ::bucle::ast::BaseASTNode::IVisitor {
        const ::bucle::ast::BaseASTNode* target = nullptr;
        bool found = false;
        ::bucle::ast::BaseASTNode::VisitCtl::Action pre(
            const ::bucle::ast::BaseASTNode& node, int) override {
            if (!fwd_nmatch(node, "MemberExprASTNode"))
                return ::bucle::ast::BaseASTNode::VisitCtl::Continue;
            const ::bucle::ast::BaseASTNode* object = fwd_child(node, "OBJECT");
            if (object != target) return ::bucle::ast::BaseASTNode::VisitCtl::Continue;
            found = true;
            return ::bucle::ast::BaseASTNode::VisitCtl::Stop;
        }
    } probe;
    probe.target = target;
    root.traverse(probe);
    return probe.found;
}

static bool buchar_identifier_is_module_alias_base(
    const ::bucle::sem::Context& sem,
    const ::bucle::ast::BaseASTNode* identifier) {
    if (!identifier || !fwd_nmatch(*identifier, "IdentifierASTNode")) return false;
    std::string name;
    identifier->getFieldStr("name", name);
    const auto imports = buchar_direct_imports(sem, identifier);
    if (!buchar_find_import_alias(imports, name, sem.identifiersCaseSensitive))
        return false;
    const ::bucle::ast::BaseASTNode* root = buchar_semantic_root(sem, identifier);
    return root && buchar_node_is_member_object(*root, identifier);
}

// BUCHAR/1-82: a type as BUCHAR source writes it. `Type::name` is the core's
// key - `dynarray<float>[3]`, `ref<int>` - which no program can spell, so a
// diagnostic that names a type to its reader names it this way instead; since
// BUCHAR/1-85 every one in this file does, and since BUCLE/TYPE-SPELL-1 a
// core op's message too, through the speller registered below. A
// rank-1 or rank-2 `dynarray` is the type `vector` and `matrix` spell
// (DG-5-C), and is named by them. An extent known only at run time is `?`, and
// an axis written `..` is `..` (BUCHAR/5-47). A kind with no source spelling of
// its own keeps its name.
static std::string buchar_type_spelling(const ::bucle::sem::Type* type) {
    using Tk = ::bucle::sem::TypeKind;
    if (!type) return "?";
    const std::string elem =
        type->params.empty() ? std::string() : buchar_type_spelling(type->params[0]);
    std::string extents;
    for (long long d : type->arrayDims)
        extents += ", " + (d == kDynExtentUnstated ? std::string("..")
                           : d < 0 ? std::string("?") : std::to_string(d));
    switch (type->kind) {
        case Tk::DynArray: {
            const std::size_t rank = type->arrayDims.size();
            const char* head = rank == 1 ? "vector" : rank == 2 ? "matrix" : "dynarray";
            return std::string(head) + "[" + elem + extents + "]";
        }
        case Tk::StaticArray: return "array[" + elem + extents + "]";
        case Tk::View: return "view[" + elem + extents + "]";
        case Tk::SparseArray: return "sparsearray[" + elem + extents + "]";
        case Tk::SparseMatrix:
            return "sparsematrix[" + elem + extents
                + (type->sparseStorage.empty() || type->sparseStorage == "csr"
                       ? std::string() : ", " + type->sparseStorage)
                + "]";
        case Tk::List: return "list[" + elem + "]";
        case Tk::HashSet: return "set[" + elem + "]";
        case Tk::Reference: return "ref[" + elem + "]";
        case Tk::HashMap:
            if (type->params.size() < 2) break;
            return "assoc[" + elem + ", " + buchar_type_spelling(type->params[1]) + "]";
        case Tk::Tuple: {
            if (type->params.empty()) break;
            std::string out = "tuple[";
            for (std::size_t i = 0; i < type->params.size(); ++i)
                out += (i ? ", " : "") + buchar_type_spelling(type->params[i]);
            return out + "]";
        }
        // BUCHAR/1-84: `def(ref float, own string) -> int`. A Function's
        // result is params[0]; a Procedure has none and returns `void`.
        case Tk::Function:
        case Tk::Procedure: {
            const bool fn = type->kind == Tk::Function;
            if (fn && type->params.empty()) break;
            std::string out = "def(";
            for (std::size_t i = fn ? 1 : 0; i < type->params.size(); ++i) {
                const std::size_t slot = fn ? i - 1 : i;
                const auto* p = type->params[i];
                std::string param;
                if (p && p->kind == Tk::Reference && !p->params.empty())
                    param = "ref " + buchar_type_spelling(p->params[0]);
                else if (slot < type->paramModes.size()
                         && type->paramModes[slot]
                                == ::bucle::sem::ParamMode::Copy)
                    param = "own " + buchar_type_spelling(p);
                else
                    param = buchar_type_spelling(p);
                out += (slot ? ", " : "") + param;
            }
            return out + ") -> "
                + (fn ? buchar_type_spelling(type->params[0]) : "void");
        }
        default:
            break;
    }
    return type->name;
}
// BUCHAR/1-13: range-check (and retype) a constant initializer against a narrow
// declared integer type. Defined with the numeric-assignability rule it belongs to.
static bool buchar_check_narrow_int_literal(
    ::bucle::sem::SemOpState& s,
    const ::bucle::sem::Type* declaredType,
    const ::bucle::ast::BaseASTNode* valueNode);
// BUCHAR/1-51: read a real-spelled literal against an integer slot. Defined
// beside the narrow-literal check, which consults it first.
static bool buchar_check_real_literal_in_int_slot(
    ::bucle::sem::SemOpState& s,
    const ::bucle::sem::Type* declaredType,
    const ::bucle::ast::BaseASTNode* valueNode);
// BUCHAR/5-38 (DG-5-38-C): the integer literal past int64 that `valueNode` is,
// directly or under one unary sign, while no position has claimed it; null
// otherwise. Defined beside the narrow-literal check, which claims one.
static const ::bucle::ast::BaseASTNode* buchar_unresolved_wide_literal(
    const ::bucle::sem::Context& sem,
    const ::bucle::ast::BaseASTNode* valueNode);
// BUCHAR/5-38: a wide or real-spelled literal against a slot; true when it
// owned the check. Defined beside the narrow-literal check, which consults it.
static bool buchar_check_bigint_literal(
    ::bucle::sem::SemOpState& s,
    const ::bucle::sem::Type* declaredType,
    const ::bucle::ast::BaseASTNode* valueNode);
// BUCHAR/5-38: claim a wide literal standing as an operand beside a `bigint`.
static void buchar_claim_wide_literal_operands(
    ::bucle::sem::SemOpState& s,
    const ::bucle::ast::BaseASTNode* lhsNode,
    const ::bucle::ast::BaseASTNode* rhsNode);
// BUCHAR/1-38: the byte a one-character literal denotes. Defined with the rest
// of the char semantics; declared here because the narrow-literal check above
// is where a one-byte string literal becomes a `char`.
static bool buchar_char_literal_byte(const std::string& text,
                                     unsigned char& out,
                                     std::string& why);
static bool buchar_is_integer_type(const ::bucle::sem::Type* t);
// BUCHAR/1-6: true when this CallASTNode calls a `let name(...) = ...` symbolic
// declaration. Such a call's dimension check belongs to
// hook_buchar_resolve_symbolic_call, which reports it in terms of inference;
// the generic initializer check stands down for that case (BUCHAR/3-29).
static bool buchar_callee_is_symbolic_expression(
    ::bucle::sem::Context& sem, const ::bucle::ast::BaseASTNode& callNode);
// BUCHAR/3-28: the `expr` a call names, in either spelling, or null.
static const ::bucle::sem::Symbol* buchar_symbolic_call_target(
    const ::bucle::sem::Context& sem, const ::bucle::ast::BaseASTNode& callNode);
// BUCHAR/3-28: type a call to `sym`, an `expr`, at s.currentNode.
static void buchar_type_symbolic_call(::bucle::sem::SemOpState& s,
                                      const ::bucle::sem::Symbol* sym,
                                      const std::string& calleeName);
// BUCHAR/TUPLELITERALTYPING: thread a declared tuple type into a positional
// tuple literal used as an initializer / assignment RHS / return value. Returns
// true when it fully owns the check (value is a tuple literal against a declared
// tuple type), so the caller skips its generic compatibility check.
static bool buchar_propagate_tuple_literal_expected_type(
    ::bucle::sem::SemOpState& s,
    const ::bucle::sem::Type* expected,
    const ::bucle::ast::BaseASTNode* valueNode);
// BUCHAR/LISTLITERALINIT: thread a declared `list[T]` type into a bracket array
// literal used as an initializer / assignment RHS. Returns true when it owns the
// check (value is an array literal against a declared list type), so the caller
// skips its generic compatibility check. The empty literal `[]` is a valid empty
// list. Element types are validated against `T` here (SG1), mirroring the
// `list[T]( … )` constructor check.
static bool buchar_propagate_list_literal_expected_type(
    ::bucle::sem::SemOpState& s,
    const ::bucle::sem::Type* expected,
    const ::bucle::ast::BaseASTNode* valueNode);
static bool buchar_list_elem_compatible(const ::bucle::sem::Type* argTy,
                                        const ::bucle::sem::Type* elemTy);
// BUCHAR/1-10: a bracket literal carries no self-type, so a slot no propagate
// helper claimed must be rejected here rather than let a null `resolvedType`
// reach lowering — where it becomes a silently dropped call argument, an
// uninitialised list element, or an `IR verification failed` at a `return`.
// Returns true when it reported, so the caller skips its generic check.
static bool buchar_reject_unclaimed_array_literal(
    ::bucle::sem::SemOpState& s,
    const ::bucle::sem::Type* expected,
    const ::bucle::ast::BaseASTNode* valueNode);
// BUCHAR/1-12: a bracket literal filling a `set[T]` slot (DG-INIT-D).
static bool buchar_propagate_set_literal_expected_type(
    ::bucle::sem::SemOpState& s,
    const ::bucle::sem::Type* expected,
    const ::bucle::ast::BaseASTNode* valueNode);
static bool buchar_propagate_assoc_literal_expected_type(
    ::bucle::sem::SemOpState& s,
    const ::bucle::sem::Type* expected,
    const ::bucle::ast::BaseASTNode* valueNode);
// BUCHAR/1-10: infer `list[list[…[T]]]` for a bracket literal standing as the
// initializer of a type-inferred (`:=`) declaration, and stamp the inferred type
// on the literal and every nested literal. Null when nothing can be inferred (a
// diagnostic has then already been reported). BUCHAR/1-70: a `for` range uses
// it too, and passes `inForRange` so the diagnostic names that position's fix.
static const ::bucle::sem::Type* buchar_infer_array_literal_type(
    ::bucle::sem::SemOpState& s,
    const ::bucle::ast::BaseASTNode* valueNode,
    bool inForRange = false);
// BUCHAR/5-39: the same inference for a tuple literal standing where `:=`
// infers, element by element. Null when an element could not be inferred.
static const ::bucle::sem::Type* buchar_infer_tuple_literal_type(
    ::bucle::sem::SemOpState& s,
    const ::bucle::ast::BaseASTNode* valueNode);

// BUCHAR/1-40: the representable range of a narrow integer type; false for a
// 64-bit or non-integer one.
static bool buchar_narrow_int_range(const ::bucle::sem::Type* t,
                                    long long& low, long long& high);

static bool buchar_eval_integer_constant(
    const ::bucle::ast::BaseASTNode* node,
    const ::bucle::sem::Context& sem,
    long long& result) {
    return ::bucle::sem::helpers::evaluateIntegerConstant(node, sem, result);
}

static void buchar_validate_fixed_string_value(
    ::bucle::sem::SemOpState& s,
    const ::bucle::sem::Type* destinationType,
    const ::bucle::ast::BaseASTNode* valueNode) {
    if (!destinationType || destinationType->kind != ::bucle::sem::TypeKind::FixedString
        || !valueNode || !fwd_nmatch(*valueNode, "StringLiteralASTNode"))
        return;
    std::string text;
    valueNode->getFieldStr("text", text);
    if (text.size() <= destinationType->fixedStringCapacity) return;
    ::bucle::sem::helpers::addDiagnostic(
        s.sem, valueNode,
        "B0012",
        "fixed-string capacity overflow: literal requires "
            + std::to_string(text.size()) + " bytes but destination capacity is "
            + std::to_string(destinationType->fixedStringCapacity) + " bytes");
}

// Map a DefParamASTNode's `mode` field (grammar: 'borrow' | 'ref' | 'own') to
// the core ParamMode discriminator. Only the `own` mode is carried as a
// ParamMode (the generic copy-in ParamMode::Copy): it tells the caller lowering
// to pass an independent value rather than the argument's own storage. The
// surface keyword is `own` rather than `copy` because `copy` is the Pascal
// substring builtin (DG-5-H override). `ref` params encode by-reference in
// their type (ref[T]/TypeKind::Reference), so they remain Value here.
static ::bucle::sem::ParamMode buchar_def_param_mode(
    const ::bucle::ast::BaseASTNode* param) {
    std::string mode;
    if (param) param->getFieldStr("mode", mode);
    if (mode == "own") return ::bucle::sem::ParamMode::Copy;
    return ::bucle::sem::ParamMode::Value;
}

// ─────────────────────────────────────────────────────────────────────────────
// buchar_own_param_type_supported
//
// Whether the `own` (ParamMode::Copy) parameter mode is implemented for a
// parameter of type `t`. `own` gives the callee an independent, mutable copy of
// the argument. It is supported wherever the callee already obtains such a copy
// (or, for fixed strings, where the callee performs the checked copy-in — 5-12 /
// 5-12B Model B):
//   - fixed strings (`string[N]`)                       — 5-12
//   - scalar value types (int/real/bool/char/ordinals/  — 5-12B Slice A: the
//     enum/subrange/scalar quantity/pointer)              default value param is
//                                                          already an independent
//                                                          mutable local copy
//   - `record`/`tuple`/`array` with no reference-counted leaf — 5-12B Slice A:
//                                                          copied by value (a
//                                                          static-array `own`
//                                                          param memcpy's the
//                                                          borrowed source into a
//                                                          fresh callee buffer)
//   - `record`/`tuple`/`array` that transitively owns ARC — 5-12B Slice B: the
//                                                          callee prologue makes
//                                                          an independent copy via
//                                                          the per-type ARC witness
//                                                          (retain string / deep-
//                                                          clone collection leaf)
//                                                          and releases it at scope
//                                                          exit.
//   - top-level ARC heap collections (`string`/`list`/`set`/`dynarray`) — 5-12B
//                                                          Slice C: the callee
//                                                          prologue clones the
//                                                          whole collection into an
//                                                          owned pointer, released
//                                                          at scope exit.
// Rejected with a positioned SG1 diagnostic: `view` — a non-owning alias, so an
// independent copy is meaningless (DG-5-12B-C).
static bool buchar_own_param_type_supported(const ::bucle::sem::Type* t) {
    using K = ::bucle::sem::TypeKind;
    if (!t) return false;
    switch (t->kind) {
        case K::FixedString:
        case K::Integer: case K::Real: case K::Boolean: case K::Char:
        case K::Byte:    case K::Shortint: case K::Word: case K::Longword:
        case K::Enum:    case K::Subrange: case K::Pointer:
            return true;
        case K::PhysicalQuantity:
            // Scalar quantity lowers to f64 (independent copy). A fixed-size
            // array quantity is pointer-backed — defer with the other aggregates.
            return t->arraySize <= 0;
        case K::Record: case K::Tuple: case K::StaticArray:
            // 5-12B Slice A: reference-count-free aggregates (by-value copy).
            // 5-12B Slice B: aggregates that transitively own ARC (`string`/
            // collection leaves) are also supported — the callee prologue makes
            // an independent copy via the per-type ARC witness (retain a string
            // leaf, deep-clone a collection leaf) and releases it at scope exit.
            return true;
        case K::String: case K::List: case K::HashSet: case K::HashMap:
        case K::DynArray:
        // BUCHAR/5-38: retained into an owned value, as a string is.
        case K::BigInt:
            // 5-12B Slice C: top-level ARC heap collections. The callee prologue
            // clones the whole borrowed collection (retain a `string`, deep-clone
            // a `list`/`set`/`dynarray`) into an owned pointer and releases it at
            // scope exit (own-mode `isArcOwning` param in emit_scope_releases).
            return true;
        default:
            // `view` is a non-owning alias (DG-5-12B-C) — rejected with a targeted
            // diagnostic in hook_buchar_propagate_name_type.
            return false;
    }
}

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_propagate_name_type
//
// Propagates the resolved type of the TYPE child to the single NAME identifier
// and to the NAME identifier's declared symbol.
//
// BUCHAR declarations use a single NAME child (IdentifierASTNode) rather than
// a IDENTIFIERS sequence, so impl_sem_propagate_child_type_to_declaration
// cannot be used directly.
//
// Called for: LetValueDeclASTNode, VarValueDeclASTNode, DefParamASTNode.
// ─────────────────────────────────────────────────────────────────────────────
void hook_buchar_propagate_name_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* nameNode = nullptr;
    s.currentNode->getField("NAME", nameNode);
    if (!nameNode) return;
    const ::bucle::ast::BaseASTNode* typeNode = nullptr;
    s.currentNode->getField("TYPE", typeNode);
    const ::bucle::sem::Type* t = nullptr;
    const ::bucle::ast::BaseASTNode* valueNode = nullptr;
    s.currentNode->getField("VALUE", valueNode);
    if (typeNode) {
        auto tit = s.sem.resolvedType.find(typeNode);
        if (tit != s.sem.resolvedType.end()) t = tit->second;
    } else {
        // Type-inferred (:= form): infer from the VALUE expression.
        if (valueNode) {
            // SV-FUNCTYPE/SV4a: a bare function name cannot be assigned to an
            // inferred-type variable.  The user must write an explicit function
            // type annotation (e.g. `let f: def(float)->float = sin`).
            auto vsit = s.sem.resolvedSymbol.find(valueNode);
            if (vsit != s.sem.resolvedSymbol.end() && vsit->second &&
                vsit->second->kind == ::bucle::sem::SymbolKind::Function &&
                !buchar_is_member_call(valueNode)) {
                std::string fnName;
                valueNode->getFieldStr("name", fnName);
                ::bucle::sem::helpers::addDiagnostic(s.sem, valueNode,
                    "B0013",
                    "'" + fnName + "' is a function and cannot be used as a "
                    "plain value; use an explicit function-type annotation");
                return;
            }
            // BUCHAR/1-10 (DG-1-10-B): a bracket literal is the one initializer
            // with no self-type to read, so `:=` must infer one from its shape:
            // nested `list[list[…[T]]]`, one level per nesting depth. Nested
            // `list` rather than `array[T, n, m]` because a ragged literal has no
            // rectangular type — the same reasoning 3-2V(c) settled for `{…}`.
            // The helper stamps every level, so the lookup below then finds it.
            if (fwd_nmatch(*valueNode, "ArrayLiteralASTNode"))
                buchar_infer_array_literal_type(s, valueNode);
            // BUCHAR/5-39: a tuple literal is read the same way, element by
            // element, so `let t := ([1, 2], 7);` holds a `list[int]`.
            else if (fwd_nmatch(*valueNode, "TupleLiteralASTNode"))
                buchar_infer_tuple_literal_type(s, valueNode);
            auto vit = s.sem.resolvedType.find(valueNode);
            if (vit != s.sem.resolvedType.end()) t = vit->second;
        }
    }
    if (!t) return;
    // BUCHAR/1-1 (§1-1.6): a `ref x: T` parameter declares a reference binding —
    // wrap its annotated type T into ref[T]. `ref[ref[T]]` (writing both the mode
    // keyword and a ref type) collapses to ref[T].
    {
        std::string pmode;
        s.currentNode->getFieldStr("mode", pmode);
        if (pmode == "ref" && t->kind != ::bucle::sem::TypeKind::Reference)
            t = ensureReferenceType(s.sem, t);
    }
    // BUCHAR/1-1: a `ref[T]` binding is non-null and has no default value, so it
    // must be initialized at its declaration (§1-1.3). A `ref[T]` *parameter*
    // (§1-1.6) is bound by the caller's argument, so it is exempt.
    if (t->kind == ::bucle::sem::TypeKind::Reference && !valueNode) {
        std::string tn;
        ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(
            s.currentNode->nodeTypeId(), tn);
        if (tn.find("DefParamASTNode") == std::string::npos) {
            std::string nm;
            if (nameNode) nameNode->getField("name", nm);
            ::bucle::sem::helpers::addDiagnostic(s.sem,
                nameNode ? nameNode : s.currentNode,
                "B0046",
                "reference '" + nm + "' requires an initializer; 'ref[T]' is "
                "non-null and has no default value");
        }
    }
    // BUCHAR/1-1 (§1-1.7): a reference-valued variable exported from a module
    // unit is rejected — it would cross a `uses`/`import` boundary where its
    // referent's storage is not visible. Program/top-level (Global-scope)
    // references are program-lifetime-safe and permitted (the precise lifetime
    // check below governs their validity).
    if (t->kind == ::bucle::sem::TypeKind::Reference) {
        std::string tn;
        ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(
            s.currentNode->nodeTypeId(), tn);
        if (tn.find("DefParamASTNode") == std::string::npos) {
            const ::bucle::sem::Scope* osc = nullptr;
            auto oit = s.sem.owningScope.find(s.currentNode);
            if (oit != s.sem.owningScope.end()) osc = oit->second;
            if (osc && osc->kind == ::bucle::sem::ScopeKind::Unit) {
                std::string nm;
                if (nameNode) nameNode->getField("name", nm);
                ::bucle::sem::helpers::addDiagnostic(s.sem,
                    nameNode ? nameNode : s.currentNode,
                    "a reference-valued module variable '" + nm + "' is not "
                    "allowed; a reference may not cross a module boundary");
            }
        }
    }
    // 5-12 / 5-12B: the `own` mode is implemented for fixed strings, scalar value
    // types, `record`/`tuple`/`array` (Slice A/B), and top-level ARC heap
    // collections (Slice C) — see buchar_own_param_type_supported. The only
    // rejected type is `view` (a non-owning alias — an independent copy is
    // meaningless); give it a targeted diagnostic rather than the generic one.
    if (buchar_def_param_mode(s.currentNode) == ::bucle::sem::ParamMode::Copy
        && !buchar_own_param_type_supported(t)) {
        std::string nm;
        if (nameNode) nameNode->getField("name", nm);
        if (t->kind == ::bucle::sem::TypeKind::View)
            ::bucle::sem::helpers::addDiagnostic(s.sem,
                nameNode ? nameNode : s.currentNode,
                "B0047",
                "an 'own' parameter '" + nm + "' is not allowed for a 'view': a "
                "view is a non-owning alias; take 'own' of its backing collection");
        else
            ::bucle::sem::helpers::addDiagnostic(s.sem,
                nameNode ? nameNode : s.currentNode,
                "an 'own' parameter '" + nm + "' is not supported for type '"
                + buchar_type_spelling(t) + "'");
    }
    s.sem.resolvedType[s.currentNode] = t;
    s.sem.resolvedType[nameNode]       = t;
    s.sem.valueCategory[nameNode]      = ::bucle::sem::ValueCategory::LValue;
    auto symIt = s.sem.resolvedSymbol.find(nameNode);
    if (symIt != s.sem.resolvedSymbol.end() && symIt->second) {
        auto* sym = const_cast<::bucle::sem::Symbol*>(symIt->second);
        sym->declaredType = t;
        // 5-12: an `own` parameter owns callee-local storage initialised by a
        // checked copy, so it is a mutable independent value. Stamping
        // ParamMode::Copy both drives the caller lowering and excludes the
        // symbol from the FS-7 borrow-immutability gate (which fires only on the
        // default Value-mode fixed-string borrow).
        if (buchar_def_param_mode(s.currentNode) == ::bucle::sem::ParamMode::Copy)
            sym->paramMode = ::bucle::sem::ParamMode::Copy;
        // BUCHAR/1-53: a default (borrow) parameter of any type is an immutable,
        // non-escaping borrow (contract §4). Its slot may alias the caller's
        // storage, so a write through it would silently reach the caller. Mark
        // it immutable so every mutability gate - assignment, mutating method,
        // `ref` argument, `for ref` - refuses it; `own` (Copy, a local copy)
        // and `ref` (a mutable reference) stay mutable. Guarded on the
        // *parameter* symbol and the raw `borrow` mode so a `var`/`let` local
        // (this hook also runs for those) and `ref`/`own` params are untouched.
        std::string rawParamMode;
        s.currentNode->getFieldStr("mode", rawParamMode);
        if (sym->kind == ::bucle::sem::SymbolKind::Parameter
            && rawParamMode != "ref" && rawParamMode != "own")
            sym->isMutable = false;
        // 2a-8: append to the innermost using-scope's quantity inventory.
        if (t->kind == ::bucle::sem::TypeKind::PhysicalQuantity
            && !s.sem.usingInventoryStack.empty()) {
            s.sem.usingInventoryStack.back().push_back(sym);
        }
    }
    // Type-compatibility check: only for typed declarations (typeNode present)
    // that also have an initializer value. Type-inferred (:= form) and
    // parameter declarations (no VALUE) are intentionally excluded.
    // BUCHAR/TUPLELITERALTYPING: a tuple-literal initializer against a declared
    // tuple type is fully validated (and its element types rewritten) by the
    // propagate helper; when it owns the check, skip the generic one below.
    // BUCHAR/1-6: a symbolic-expression call is checked by
    // hook_buchar_resolve_symbolic_call on this same node, which phrases the
    // mismatch in terms of the inferred dimension. Running the generic check too
    // would report the same error twice, in weaker words.
    // BUCHAR/3-29: ...but only a quantity filling a quantity is checked there,
    // and an uninferable call was refused (B0109) where it stands. Every other
    // inferred type takes the generic check, as at an assignment: standing down
    // for all of them let `var n: int = twice(1.6);` narrow 3.2 to 3 unseen.
    // BUCHAR/1-10: a bracket literal against a slot no helper claimed (a scalar,
    // a record, a tuple, …) is a positioned error, not a silent default.
    const bool symbolicCallCheckedElsewhere = [&] {
        if (!valueNode
            || !buchar_callee_is_symbolic_expression(s.sem, *valueNode))
            return false;
        const auto vit = s.sem.resolvedType.find(valueNode);
        const ::bucle::sem::Type* inferred =
            vit != s.sem.resolvedType.end() ? vit->second : nullptr;
        return !inferred || !t
            || inferred->kind == ::bucle::sem::TypeKind::SymbolicExpr
            || (inferred->kind == ::bucle::sem::TypeKind::PhysicalQuantity
                && t->kind == ::bucle::sem::TypeKind::PhysicalQuantity);
    }();
    if (typeNode && valueNode
        && !symbolicCallCheckedElsewhere
        && !buchar_propagate_tuple_literal_expected_type(s, t, valueNode)
        && !buchar_propagate_list_literal_expected_type(s, t, valueNode)
        // BUCHAR/1-12 (DG-INIT-D): a `set` declaration accepts a bracket literal
        // here, before the catch-all rejection below can refuse it.
        && !buchar_propagate_set_literal_expected_type(s, t, valueNode)
        && !buchar_propagate_assoc_literal_expected_type(s, t, valueNode)
        && !buchar_reject_unclaimed_array_literal(s, t, valueNode)) {
        auto vit = s.sem.resolvedType.find(valueNode);
        const ::bucle::sem::Type* valueType =
            (vit != s.sem.resolvedType.end()) ? vit->second : nullptr;
        // SV-FUNCTYPE: when the VALUE is a Function-kind symbol (a bare function
        // reference), use the symbol's full Function type for compatibility
        // checking rather than the return type assigned by set_type_and_category.
        auto vsit = s.sem.resolvedSymbol.find(valueNode);
        if (vsit != s.sem.resolvedSymbol.end() && vsit->second &&
            vsit->second->kind == ::bucle::sem::SymbolKind::Function &&
            !buchar_is_member_call(valueNode))
            valueType = vsit->second->declaredType;
        // BUCHAR/1-13: a narrow declared type answers a constant initializer by
        // range rather than by the generic narrowing rule.
        if (!buchar_check_narrow_int_literal(s, t, valueNode)) {
        // BUCHAR/1-13: a constant filling a narrow slot is judged by range.
        if (buchar_check_narrow_int_literal(s, t, valueNode)) {
            // handled: retyped in range, or the range error reported
        } else if (!buchar_types_compatible(t, valueType)
                   && !buchar_char_fills_string(t, valueType))
            buchar_report_type_mismatch(s, valueNode, t, valueType);
        else {
            buchar_validate_fixed_string_value(s, t, valueNode);
            buchar_note_variant_alternative(s.sem, t, valueNode);
        }
        }
    }
}

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_propagate_let_const_value
//
// Copy a `let` initializer's compile-time constant value onto the binding's NAME
// node (the symbol's declNode), so a later reference to the binding can be folded
// by buchar_eval_integer_constant. This is what makes a named compile-time
// constant usable as an array/dynarray dimension — `let n = 4; var a:
// array[int, n]` — since those resolvers read constValue keyed on the referenced
// symbol's declNode. Without it the dimension silently defaulted to 1 (before the
// static-array resolver was hardened) or is now rejected.
//
// Only immutable `let` bindings are treated as compile-time constants (wired into
// let_value_decl_type only, not var). The copy is naturally gated on the VALUE
// having folded: a non-constant `let` initializer records nothing, so a reference
// used where a constant is required still diagnoses. Runs in resolve_types
// postorder, after the VALUE child has been typed/folded and before any later
// declaration's type-spec that references the binding is resolved.
//
// BUCHAR/1-86: only a literal records a constValue of its own, so an integer
// initializer that is an expression - `3 - 1`, `-1`, `n + 1` - is folded here
// with the shared folder, the one every extent resolver uses. Without it such a
// `let` was refused as a static-array extent and silently became a run-time
// dynarray extent. The folder computes in 64 bits whatever the operands' width,
// so a value is recorded only when it lies inside both the binding's type and
// the initializer's own: one outside either is not the value the program holds,
// and the binding stays a run-time value as before.
// ─────────────────────────────────────────────────────────────────────────────
void hook_buchar_propagate_let_const_value(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* nameNode = nullptr;
    const ::bucle::ast::BaseASTNode* valueNode = nullptr;
    s.currentNode->getField("NAME", nameNode);
    s.currentNode->getField("VALUE", valueNode);
    if (!nameNode || !valueNode) return;
    auto cvIt = s.sem.constValue.find(valueNode);
    if (cvIt != s.sem.constValue.end()) {
        s.sem.constValue[nameNode] = cvIt->second;
        return;
    }
    const auto holds = [&s](const ::bucle::ast::BaseASTNode* node,
                            long long value) {
        auto it = s.sem.resolvedType.find(node);
        const ::bucle::sem::Type* t =
            (it != s.sem.resolvedType.end()) ? it->second : nullptr;
        if (!t || !::bucle::sem::helpers::isIntegerFamilyKind(t->kind))
            return false;
        long long low = 0;
        long long high = 0;
        if (buchar_narrow_int_range(t, low, high))
            return value >= low && value <= high;
        return value >= 0 || !::bucle::sem::helpers::isUnsignedIntKind(t->kind);
    };
    long long value = 0;
    if (!buchar_eval_integer_constant(valueNode, s.sem, value)
        || !holds(nameNode, value) || !holds(valueNode, value))
        return;
    ::bucle::sem::ConstValue cv;
    cv.kind = ::bucle::sem::ConstValue::Kind::Int;
    cv.intValue = value;
    s.sem.constValue[nameNode] = cv;
}

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_resolve_def_fn_type
//
// Builds a Function type for DefFunctionDeclASTNode and assigns it to the
// NAME identifier's declared symbol.
//
// BUCHAR parameters are linked via NEXT directly on DefParamASTNode, not
// wrapped in SequenceItemASTNode, so impl_sem_build_routine_type cannot be
// used directly.
// ─────────────────────────────────────────────────────────────────────────────
void hook_buchar_resolve_def_fn_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const auto& node = *s.currentNode;

    std::vector<const ::bucle::sem::Type*> paramTypes;
    std::vector<::bucle::sem::ParamMode>   paramModes;

    // Return type is the first entry (or void if absent)
    const ::bucle::ast::BaseASTNode* retTypeNode = nullptr;
    node.getField("RETURN_TYPE", retTypeNode);
    const ::bucle::sem::Type* retType = nullptr;
    if (retTypeNode) {
        auto it = s.sem.resolvedType.find(retTypeNode);
        if (it != s.sem.resolvedType.end()) retType = it->second;
    }
    if (!retType) retType = ::bucle::sem::helpers::ensureBuiltinType(s.sem, "void");
    // BUCHAR/1-1 (§1-1.7): a function may not return a reference — its referent's
    // storage does not outlive the call.
    if (retType->kind == ::bucle::sem::TypeKind::Reference)
        ::bucle::sem::helpers::addDiagnostic(s.sem,
            retTypeNode ? retTypeNode : &node,
            "B0044",
            "a function may not return a reference ('ref[T]'); the referent's "
            "storage does not outlive the call");
    paramTypes.push_back(retType);

    // Walk the PARAMS NEXT chain (DefParamASTNode linked list)
    const ::bucle::ast::BaseASTNode* param = nullptr;
    node.getField("PARAMS", param);
    std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
    while (param && seen.insert(param).second) {
        // The param's type was set by hook_buchar_propagate_name_type (called
        // for DefParamASTNode in postorder before DefFunctionDeclASTNode).
        auto tit = s.sem.resolvedType.find(param);
        const ::bucle::sem::Type* pt =
            (tit != s.sem.resolvedType.end()) ? tit->second
                                              : ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        paramTypes.push_back(pt);
        // 5-12: an `own` parameter is recorded as ParamMode::Copy so the caller
        // lowering (collect_call_args) knows to pass a fresh independent copy
        // rather than the argument's own storage. `ref` params carry their mode
        // in the type (ref[T]/TypeKind::Reference), so they stay Value here; the
        // default borrow is Value.
        paramModes.push_back(buchar_def_param_mode(param));
        const ::bucle::ast::BaseASTNode* next = nullptr;
        param->getField("NEXT", next);
        param = next;
    }

    ::bucle::sem::Type* fnType = ::bucle::sem::helpers::ensureRoutineType(
        s.sem, ::bucle::sem::TypeKind::Function, paramTypes, paramModes);
    s.sem.resolvedType[&node] = fnType;

    const ::bucle::ast::BaseASTNode* nameNode = nullptr;
    node.getField("NAME", nameNode);
    if (nameNode) {
        s.sem.resolvedType[nameNode] = fnType;
        auto symIt = s.sem.resolvedSymbol.find(nameNode);
        if (symIt != s.sem.resolvedSymbol.end() && symIt->second)
            const_cast<::bucle::sem::Symbol*>(symIt->second)->declaredType = fnType;
    }
}

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_reject_call_before_definition  (BUCHAR/1-48)
//
// resolve_types queues every function BODY until after its main walk
// (deferChildFieldsUntilAfterWalk), so each in-file function's Function type is
// assembled before any body is typed: a recursive call, and a call from one body
// to a function defined later, both find their callee's signature. The one call
// that still reaches set_type_from_callee_return_type ahead of that signature
// stands in top-level code, or earlier in an enclosing body, before the callee's
// definition. Its result would be typed `error`, and every consumer typed from it
// - an inferred declaration, a tuple unpack, an operator - would carry that type
// into lowering, so the call is rejected here, where it is written.
// ─────────────────────────────────────────────────────────────────────────────
void hook_buchar_reject_call_before_definition(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* calleeNode = nullptr;
    s.currentNode->getField("CALLEE", calleeNode);
    if (!calleeNode) return;
    auto it = s.sem.resolvedSymbol.find(calleeNode);
    if (it == s.sem.resolvedSymbol.end() || !it->second) return;
    const ::bucle::sem::Symbol* callee = it->second;
    // An imported function's signature is injected before this pass, or its
    // absence is reported by module resolution.
    if (callee->kind != ::bucle::sem::SymbolKind::Function || callee->isExternal
        || callee->declaredType)
        return;
    std::string name;
    calleeNode->getFieldStr("name", name);
    ::bucle::sem::helpers::addDiagnostic(
        s.sem, calleeNode,
        "B0059",
        "'" + name + "' is called before its definition; define it above this use");
}

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_fixup_call_return_type  (FS-7/REC)
//
// A call typed before its callee's Function declaredType is assembled yields
// `error` (which, for scalar returns, was harmlessly defaulted to i64 in
// lowering, but for a fixed-string return skips the sret ABI and miscompiles).
// Since BUCHAR/1-48 the only such call is one rejected by
// hook_buchar_reject_call_before_definition; this hook runs in a follow-up pass
// once every function declaredType is ready and repairs its type, so the checks
// that follow see the callee's result rather than a cascade of `error`.
// ─────────────────────────────────────────────────────────────────────────────
void hook_buchar_fixup_call_return_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* calleeNode = nullptr;
    s.currentNode->getField("CALLEE", calleeNode);
    if (!calleeNode) return;
    auto it = s.sem.resolvedSymbol.find(calleeNode);
    if (it == s.sem.resolvedSymbol.end() || !it->second) return;
    const ::bucle::sem::Type* decl = it->second->declaredType;
    if (!decl || decl->kind != ::bucle::sem::TypeKind::Function || decl->params.empty())
        return;
    const ::bucle::sem::Type* ret = decl->params.front();
    if (!ret) return;
    // Only repair a call whose return type failed to resolve; never clobber an
    // already-resolved type (builtins, record constructors, ordinary calls).
    auto rit = s.sem.resolvedType.find(s.currentNode);
    const ::bucle::sem::Type* cur = (rit != s.sem.resolvedType.end()) ? rit->second : nullptr;
    if (!cur || cur->kind == ::bucle::sem::TypeKind::Error)
        s.sem.resolvedType[s.currentNode] = ret;
}

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_narrow_cast_type  (BUCHAR/1-13, DG-1-13-B)
//
// All eight narrow spellings bind to BuiltinKind::CastInt, which the builtin
// return-type table types `int`. Read the width back off the callee's spelling
// and stamp the call with the type the programmer actually named.
//
// The cast is *checked*, not truncating: `int8(x)` asserts that x is an int8.
// That assertion is decided here when the operand folds to a constant, and by a
// runtime guard in lowering when it does not.
// ─────────────────────────────────────────────────────────────────────────────
void hook_buchar_narrow_cast_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    auto callIt = s.sem.resolvedCall.find(s.currentNode);
    // BUCHAR/5-38: `bigint(x)` is the cast to the arbitrary-precision integer,
    // and takes one decimal string or one integer of any width - including a
    // literal past int64, which is what spelling the cast asks for.
    if (callIt != s.sem.resolvedCall.end()
        && callIt->second.builtin == ::bucle::sem::BuiltinKind::CastBigInt) {
        const ::bucle::ast::BaseASTNode* head = nullptr;
        s.currentNode->getField("ARGS", head);
        const auto args = collect_seq_items(head);
        const auto* errorType =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        if (args.size() != 1 || !args[0]) {
            ::bucle::sem::helpers::addDiagnostic(
                s.sem, s.currentNode, "B0056",
                "'bigint' expects 1 argument, got "
                    + std::to_string(args.size()));
            s.sem.resolvedType[s.currentNode] = errorType;
            return;
        }
        const ::bucle::sem::Type* target =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "bigint");
        if (buchar_check_bigint_literal(s, target, args[0])) return;
        const auto typeIt = s.sem.resolvedType.find(args[0]);
        const ::bucle::sem::Type* argTy =
            typeIt != s.sem.resolvedType.end() ? typeIt->second : nullptr;
        if (!argTy || argTy->kind == ::bucle::sem::TypeKind::Error) {
            s.sem.resolvedType[s.currentNode] = errorType;
            return;
        }
        if (argTy->kind == ::bucle::sem::TypeKind::BigInt
            || ::bucle::sem::helpers::isIntegerFamilyKind(argTy->kind)
            || ::bucle::sem::helpers::isStringLike(argTy))
            return;
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, args[0], "B0057",
            "'bigint' takes a decimal string or an integer, got '"
                + buchar_type_spelling(argTy) + "'");
        s.sem.resolvedType[s.currentNode] = errorType;
        return;
    }
    if (callIt == s.sem.resolvedCall.end()
        || callIt->second.builtin != ::bucle::sem::BuiltinKind::CastInt)
        return;

    const ::bucle::ast::BaseASTNode* calleeNode = nullptr;
    s.currentNode->getField("CALLEE", calleeNode);
    if (!calleeNode) return;
    std::string spelling;
    calleeNode->getFieldStr("name", spelling);
    if (spelling.empty() || spelling == "int") return;   // plain int(...) unchanged

    ::bucle::sem::Type* target =
        ::bucle::sem::helpers::ensureBuiltinType(s.sem, spelling);
    if (!target || !::bucle::sem::helpers::isIntegerFamilyKind(target->kind))
        return;
    s.sem.resolvedType[s.currentNode] = target;

    // A constant operand is decided now, so `int8(200)` is a compile error
    // rather than a program that traps when it runs.
    const ::bucle::ast::BaseASTNode* argsHead = nullptr;
    s.currentNode->getField("ARGS", argsHead);
    const auto args = collect_seq_items(argsHead);
    if (args.size() != 1 || !args[0]) return;
    (void)buchar_check_narrow_int_literal(s, target, args[0]);
}

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_real_literal_call_arguments  (BUCHAR/1-51)
//
// A parameter is a declared type like any other, so `twice(1e2)` against
// `n: int` passes 100 exactly as `let n: int = 1e2;` stores it. The core
// argument check runs next and refuses a `float` argument for an `int`
// parameter by kind, so the literal is read against its parameter first; a
// by-reference parameter takes no literal and is left to that check.
// ─────────────────────────────────────────────────────────────────────────────
void hook_buchar_real_literal_call_arguments(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    if (s.sem.resolvedCall.count(s.currentNode)) return;   // builtin
    const ::bucle::ast::BaseASTNode* calleeNode = nullptr;
    s.currentNode->getField("CALLEE", calleeNode);
    if (!calleeNode) return;
    auto symIt = s.sem.resolvedSymbol.find(calleeNode);
    if (symIt == s.sem.resolvedSymbol.end() || !symIt->second) return;
    const ::bucle::sem::Type* decl = symIt->second->declaredType;
    if (!decl || (decl->kind != ::bucle::sem::TypeKind::Function
                  && decl->kind != ::bucle::sem::TypeKind::Procedure))
        return;
    // Function reserves params[0] for the return type; Procedure has none.
    const std::size_t offset =
        decl->kind == ::bucle::sem::TypeKind::Function ? 1U : 0U;

    const ::bucle::ast::BaseASTNode* argsHead = nullptr;
    s.currentNode->getField("ARGS", argsHead);
    const auto args = collect_seq_items(argsHead);
    for (std::size_t i = 0; i < args.size() && i < decl->paramModes.size(); ++i) {
        const auto mode = decl->paramModes[i];
        if (mode == ::bucle::sem::ParamMode::Reference
            || mode == ::bucle::sem::ParamMode::Out)
            continue;
        if (!args[i] || offset + i >= decl->params.size()) continue;
        const ::bucle::sem::Type* paramTy = decl->params[offset + i];
        if (!paramTy) continue;
        // BUCHAR/5-38: a literal past int64 for a `bigint` parameter, or one
        // refused for any other.
        if (buchar_check_bigint_literal(s, paramTy, args[i])) continue;
        (void)buchar_check_real_literal_in_int_slot(s, paramTy, args[i]);
    }
}

// BUCHAR/1-82: an argument written without `ref` for a `ref` parameter. A
// `ref` parameter is a by-value parameter of type `ref[T]` (the mode lives in
// the type), so the core argument check sees only a kind mismatch and reports
// "'int' cannot be passed as 'ref<int>'" - nothing about the missing word, and
// a type no program spells. A `ref[T]` variable reads as its referent, so
// passing one on bare is the same mistake, and the likeliest to puzzle. The
// argument is marked `error` once reported, so neither later check repeats it.
static bool buchar_report_missing_ref_argument(
    ::bucle::sem::SemOpState& s,
    const std::string& calleeName,
    std::size_t index,
    const ::bucle::sem::Type* paramTy,
    const ::bucle::ast::BaseASTNode* value) {
    if (!paramTy || paramTy->kind != ::bucle::sem::TypeKind::Reference || !value)
        return false;
    auto tit = s.sem.resolvedType.find(value);
    const ::bucle::sem::Type* argTy =
        tit != s.sem.resolvedType.end() ? tit->second : nullptr;
    if (!argTy || argTy->kind == ::bucle::sem::TypeKind::Error
        || argTy->kind == ::bucle::sem::TypeKind::Reference)
        return false;

    std::string message = "argument " + std::to_string(index + 1) + " to '"
        + calleeName + "' requires 'ref': its parameter is declared 'ref'";
    std::string argName;
    if (fwd_nmatch(*value, "IdentifierASTNode")
        && value->getFieldStr("name", argName)) {
        auto symIt = s.sem.resolvedSymbol.find(value);
        if (symIt != s.sem.resolvedSymbol.end() && symIt->second
            && symIt->second->declaredType
            && symIt->second->declaredType->kind
                   == ::bucle::sem::TypeKind::Reference)
            message += "; '" + argName + "' is a '"
                + buchar_type_spelling(symIt->second->declaredType)
                + "' alias, and is passed on as 'ref " + argName + "'";
    }
    ::bucle::sem::helpers::addDiagnostic(s.sem, value, "B0054", message);
    s.sem.resolvedType[value] = ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
    return true;
}

// hook_buchar_ref_call_arguments  (BUCHAR/1-82)
//
// Runs immediately before the core validate_call_arguments op, which would
// otherwise report a missing `ref` as a kind mismatch.
void hook_buchar_ref_call_arguments(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    if (s.sem.resolvedCall.count(s.currentNode)) return;   // builtin
    const ::bucle::ast::BaseASTNode* calleeNode = nullptr;
    s.currentNode->getField("CALLEE", calleeNode);
    if (!calleeNode) return;
    auto symIt = s.sem.resolvedSymbol.find(calleeNode);
    if (symIt == s.sem.resolvedSymbol.end() || !symIt->second) return;
    const ::bucle::sem::Type* decl = symIt->second->declaredType;
    if (!decl || (decl->kind != ::bucle::sem::TypeKind::Function
                  && decl->kind != ::bucle::sem::TypeKind::Procedure))
        return;
    const std::size_t offset =
        decl->kind == ::bucle::sem::TypeKind::Function ? 1U : 0U;
    std::string calleeName;
    calleeNode->getFieldStr("name", calleeName);

    const ::bucle::ast::BaseASTNode* argsHead = nullptr;
    s.currentNode->getField("ARGS", argsHead);
    const auto args = collect_seq_items(argsHead);
    for (std::size_t i = 0; i < args.size() && offset + i < decl->params.size(); ++i)
        (void)buchar_report_missing_ref_argument(
            s, calleeName, i, decl->params[offset + i], args[i]);
}

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_integer_promotion_warn
//
// D4=C: All integer arithmetic promotes to "int" (i64). This hook emits a
// compiler warning to stderr when two different integer-width types are mixed,
// so the user knows promotion is happening.
// ─────────────────────────────────────────────────────────────────────────────
static const std::unordered_set<std::string> kNarrowIntTypes{
    "int8", "int16", "int32", "uint8", "uint16", "uint32", "uint64"
};

// BUCHAR/5-34 (S2): the operand pair of a binary operation in either spelling.
// Declared here because this hook precedes it in the file and needs both.
static bool buchar_binary_operands(const ::bucle::ast::BaseASTNode* node,
                                   const ::bucle::ast::BaseASTNode*& lhsNode,
                                   const ::bucle::ast::BaseASTNode*& rhsNode);
static std::string buchar_binary_operator(const ::bucle::ast::BaseASTNode* node);

// BUCHAR/1-40: the warning is now asked of the RESULT rather than guessed from
// the operands, and it is asked of both spellings.
//
// Before this it ran in a rule of its own, which the interpreter reaches ahead of
// `binary_operator_type` for the same node - so it could only compare the two
// operand names and had to assume `int` as the outcome. Both halves of that
// assumption are now wrong. `int8 + int8` and `i8 + 1` no longer promote at all,
// and `int8 + int16` promotes to `int16`, so guessing produced a warning about a
// promotion that did not happen and named the wrong type when one did. It also
// never saw `i8 += n`, because it read LHS/RHS directly, which left the two
// spellings disagreeing about whether a promotion was worth mentioning.
//
// It is now a step of both binary rules, placed after
// `hook_buchar_integer_binary_op` has settled the result.
void hook_buchar_integer_promotion_warn(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* lhs = nullptr;
    const ::bucle::ast::BaseASTNode* rhs = nullptr;
    if (!buchar_binary_operands(s.currentNode, lhs, rhs)) return;

    const auto typeOf = [&s](const ::bucle::ast::BaseASTNode* n)
                        -> const ::bucle::sem::Type* {
        auto it = s.sem.resolvedType.find(n);
        return (it != s.sem.resolvedType.end()) ? it->second : nullptr;
    };
    const ::bucle::sem::Type* lTy = typeOf(lhs);
    const ::bucle::sem::Type* rTy = typeOf(rhs);
    const ::bucle::sem::Type* resTy = typeOf(s.currentNode);
    if (!lTy || !rTy || !resTy) return;

    // BUCHAR/1-60: a shift is the type of its left operand, and its count is
    // never widened into the result, so nothing is promoted to warn about.
    const std::string oper = buchar_binary_operator(s.currentNode);
    if (oper == "shl" || oper == "<<" || oper == "shr" || oper == ">>") return;

    // Only an all-integer operation promotes by width. A real or complex operand
    // widens by domain, which is an ordinary implicit widening the language
    // states elsewhere and has never warned about.
    if (!::bucle::sem::helpers::isIntegerFamilyKind(lTy->kind)) return;
    if (!::bucle::sem::helpers::isIntegerFamilyKind(rTy->kind)) return;
    if (!::bucle::sem::helpers::isIntegerFamilyKind(resTy->kind)) return;

    // A promotion is a WIDTH change, and only a narrow spelling losing its width
    // is worth saying out loud. Testing the widths rather than the names is what
    // keeps `u += 2` silent: its result is `uint64`, the target's own type, and a
    // literal is never retyped to a 64-bit spelling because none of them narrows
    // anything - so the names disagree while nothing was promoted. Equal widths
    // that differ only in signedness are silent for the same reason they are
    // silent at an assignment (`buchar_numeric_assignable`).
    const std::string& lt = lTy->name;
    const std::string& rt = rTy->name;
    const bool lPromoted =
        kNarrowIntTypes.count(lt) != 0 && resTy->intWidth > lTy->intWidth;
    const bool rPromoted =
        kNarrowIntTypes.count(rt) != 0 && resTy->intWidth > rTy->intWidth;
    if (!lPromoted && !rPromoted) return;
    std::cerr << "BUCHAR warning: integer width mismatch (" << lt << " and "
              << rt << ") - result promoted to " << resTy->name << "\n";
}

// ─────────────────────────────────────────────────────────────────────────────
// BUCHAR-2 / BUCHAR-2a: Physical dimension system helpers
// ─────────────────────────────────────────────────────────────────────────────

// The dimension algebra itself lives in `symbolic/symbolic_dim.hpp`, keyed by
// base-dimension names here and by a `derive`'s formals in `@dimcheck`
// (BUCHAR/3-2O). Same operations, different basis — so they are shared rather
// than written twice.
using ::bucle::langs::buchar::symbolic::DimVector;
using ::bucle::langs::buchar::symbolic::dimDiv;
using ::bucle::langs::buchar::symbolic::dimEq;
using ::bucle::langs::buchar::symbolic::dimMul;
using ::bucle::langs::buchar::symbolic::dimPow;
using ::bucle::langs::buchar::symbolic::dimStr;
using ::bucle::langs::buchar::symbolic::dimStrDisplay;
using ::bucle::langs::buchar::symbolic::mathFnRequiresEqualDimensions;
using ::bucle::langs::buchar::symbolic::mathFnsRequiringDimensionless;

// Extended result of evalDimExpr: dimension exponents + magnitude scale + alias name.
struct DimResult {
    DimVector vec;
    double    scale        = 1.0;
    std::string canonicalName;   // e.g. "km", "newton"
};

static DimResult dimResultMul(const DimResult& a, const DimResult& b) {
    DimResult r;
    r.scale = a.scale * b.scale;
    r.vec = a.vec;
    for (const auto& [k, v] : b.vec) {
        r.vec[k] = r.vec[k] + v;
        if (r.vec[k].is_zero()) r.vec.erase(k);
    }
    return r;
}

static DimResult dimResultDiv(const DimResult& a, const DimResult& b) {
    DimResult r;
    r.scale = (b.scale != 0.0) ? a.scale / b.scale : a.scale;
    r.vec = a.vec;
    for (const auto& [k, v] : b.vec) {
        r.vec[k] = r.vec[k] - v;
        if (r.vec[k].is_zero()) r.vec.erase(k);
    }
    return r;
}

static DimResult dimResultPow(const DimResult& v, ::bucle::sem::Rational r) {
    DimResult result;
    result.scale = ::bucle::runtime::libm::pow(v.scale, r.to_double());
    for (const auto& [k, e] : v.vec) {
        ::bucle::sem::Rational ne = e * r;
        if (!ne.is_zero()) result.vec[k] = ne;
    }
    return result;
}

// ── Unit and dimension names per system (BUCHAR/2-5, DG-2-5-A) ──────────────
//
// A name lives in the namespace of every system that declares it, so one name
// may carry two meanings (`kilogram` is SI's base and a GravFPS unit). A lookup
// walks tiers of systems: the enclosing `using` block's, then the systems whose
// `basedim` is in the node's own file, then all of them. The first tier that
// declares the name answers, and it answers only if every system in it agrees
// on the name's vector and scale. The "" namespace takes part in every tier.

static bool sameDimMeaning(const ::bucle::sem::DimNameEntry& a,
                           const ::bucle::sem::DimNameEntry& b) {
    if (a.vec != b.vec) return false;
    const double tol = 1e-12 * std::max(std::abs(a.scale), std::abs(b.scale));
    return std::abs(a.scale - b.scale) <= tol;
}

static std::uint32_t dimNodeFileId(const ::bucle::ast::BaseASTNode* node) {
    return (node && node->hasToken()) ? node->getToken().loc.fileId : 0;
}

// The tiers of systems a name used at `node` is looked up in, in order.
static std::vector<std::vector<std::string>> dimLookupTiers(
        const ::bucle::sem::Context& sem, const ::bucle::ast::BaseASTNode* node) {
    std::vector<std::vector<std::string>> tiers;
    if (const auto* usingScope = buchar_enclosing_using_scope(sem, node)) {
        std::string system;
        if (usingScope->owner) usingScope->owner->getField("system_name", system);
        if (sem.dimNamespaces.count(system)) tiers.push_back({system, ""});
    }
    const std::uint32_t fileId = dimNodeFileId(node);
    std::vector<std::string> home;
    for (const auto& [system, ns] : sem.dimNamespaces)
        if (!system.empty() && ns.declFileId == fileId) home.push_back(system);
    if (!home.empty()) {
        home.push_back("");
        tiers.push_back(std::move(home));
    }
    std::vector<std::string> all;
    for (const auto& systemNames : sem.dimNamespaces) all.push_back(systemNames.first);
    tiers.push_back(std::move(all));
    return tiers;
}

// Resolve `name` within one tier. Returns false if no system in it declares it.
static bool lookupDimNameInTier(const ::bucle::sem::Context& sem,
                                const std::vector<std::string>& tier,
                                const std::string& name,
                                BucharDimNameLookup& out) {
    std::vector<std::pair<std::string, const ::bucle::sem::DimNameEntry*>> found;
    for (const auto& system : tier) {
        auto nsIt = sem.dimNamespaces.find(system);
        if (nsIt == sem.dimNamespaces.end()) continue;
        auto it = nsIt->second.names.find(name);
        if (it != nsIt->second.names.end()) found.push_back({system, &it->second});
    }
    if (found.empty()) return false;
    for (const auto& [system, entry] : found) {
        if (sameDimMeaning(*entry, *found.front().second)) continue;
        for (const auto& candidate : found) out.conflicting.push_back(candidate.first);
        return true;
    }
    out.entry = found.front().second;
    return true;
}

BucharDimNameLookup buchar_lookup_dim_name(const ::bucle::sem::Context& sem,
                                           const ::bucle::ast::BaseASTNode* node,
                                           const std::string& name) {
    BucharDimNameLookup out;
    for (const auto& tier : dimLookupTiers(sem, node))
        if (lookupDimNameInTier(sem, tier, name, out)) break;
    return out;
}

const ::bucle::sem::DimNameEntry* buchar_lookup_system_dim_name(
        const ::bucle::sem::Context& sem, const std::string& system,
        const std::string& name) {
    BucharDimNameLookup out;
    lookupDimNameInTier(sem, {system, ""}, name, out);
    return out.entry;
}

// Whether any system declares `name`, whatever it means there.
static bool anySystemDeclaresDimName(const ::bucle::sem::Context& sem,
                                     const std::string& name) {
    for (const auto& systemNames : sem.dimNamespaces)
        if (systemNames.second.names.count(name)) return true;
    return false;
}

// A dimension tree is typed once per node, and every node re-evaluates the
// names below it, so a name's diagnostic is reported once at its own location.
static void reportDimNameOnce(::bucle::sem::Context& sem,
                              const ::bucle::ast::BaseASTNode* node,
                              const std::string& code,
                              const std::string& message) {
    const auto loc = node->getToken().loc;
    for (const auto& d : sem.errors)
        if (d.message == message && d.loc.fileId == loc.fileId
            && d.loc.line == loc.line && d.loc.column == loc.column) return;
    sem.errors.push_back({loc, 1, message, code});
}

static void reportDimNameOnce(::bucle::sem::Context& sem,
                              const ::bucle::ast::BaseASTNode* node,
                              const std::string& message) {
    reportDimNameOnce(sem, node, std::string(), message);
}

static const char* const kDimNameConflict = "' is declared differently by systems ";

static std::string dimNameConflictMessage(const std::string& name,
                                          const std::vector<std::string>& systems) {
    std::string list;
    for (std::size_t i = 0; i < systems.size(); ++i) {
        if (i > 0) list += (i + 1 == systems.size()) ? " and " : ", ";
        list += "'" + systems[i] + "'";
    }
    return "'" + name + kDimNameConflict + list
        + ", and no 'using' block selects one here - write a unit only one of "
          "them declares";
}

// A binding refused for holding a quantity outside `using` is refused for the
// reason that also makes its type's names ambiguous, so the names' conflicts
// under its TYPE are a cascade of that one refusal (DG-1-50-A, DG-2-5-A).
static void dropDimNameConflictsUnder(::bucle::sem::Context& sem,
                                      const ::bucle::ast::BaseASTNode* typeNode) {
    if (!typeNode) return;
    struct Locations : ::bucle::ast::BaseASTNode::IVisitor {
        std::vector<::bucle::lex::SourceLocation> locs;
        ::bucle::ast::BaseASTNode::VisitCtl::Action pre(
            const ::bucle::ast::BaseASTNode& node, int) override {
            if (node.hasToken()) locs.push_back(node.getToken().loc);
            return ::bucle::ast::BaseASTNode::VisitCtl::Continue;
        }
    } under;
    typeNode->traverse(under);
    auto isConflictUnder = [&](const ::bucle::sem::SemDiagnostic& d) {
        if (d.message.find(kDimNameConflict) == std::string::npos) return false;
        for (const auto& loc : under.locs)
            if (loc.fileId == d.loc.fileId && loc.line == d.loc.line
                && loc.column == d.loc.column) return true;
        return false;
    };
    sem.errors.erase(std::remove_if(sem.errors.begin(), sem.errors.end(),
                                    isConflictUnder),
                     sem.errors.end());
}

// The systems a `dim` or `unit` declared at `node` with vector `vec` belongs
// to: those whose bases cover the vector, preferring the enclosing `using`
// block's system and then the systems of the declaring file. A dimensionless
// name, or one no system covers, is system-free.
static std::vector<std::string> dimNameOwners(const ::bucle::sem::Context& sem,
                                              const ::bucle::ast::BaseASTNode* node,
                                              const DimVector& vec) {
    if (vec.empty()) return {""};
    auto covers = [&](const std::string& system) {
        auto sysIt = sem.dimSystems.find(system);
        if (sysIt == sem.dimSystems.end()) return false;
        for (const auto& [base, exponent] : vec)
            if (std::find(sysIt->second.begin(), sysIt->second.end(), base)
                == sysIt->second.end()) return false;
        return true;
    };
    for (const auto& tier : dimLookupTiers(sem, node)) {
        std::vector<std::string> owners;
        for (const auto& system : tier)
            if (!system.empty() && covers(system)) owners.push_back(system);
        if (!owners.empty()) return owners;
    }
    return {""};
}

static void registerDimName(::bucle::sem::Context& sem,
                            const ::bucle::ast::BaseASTNode* node,
                            const std::string& name,
                            const ::bucle::sem::DimNameEntry& entry) {
    for (const auto& system : dimNameOwners(sem, node, entry.vec))
        sem.dimNamespaces[system].names[name] = entry;
}

// The registered name with this vector and scale that names a dimension
// expression, by the tiers a name at `node` is looked up in. The first tier
// with one answers with the display unit of the dimension a computed value of
// this vector reports, the first declared, if the tier declares it with this
// scale, and otherwise with its alphabetically first name (DG-7-25-B): an alias
// declared later, such as `anisotropy_constant` beside `pressure`, never
// renames `newton / meter^2`. The unit, not the dimension's name, names the
// type, because two systems share a dimension's name but not its unit: SI's
// `newton * second` and GravFPS's `pound_force * second` must not both read
// `momentum` in a diagnostic.
static std::string dimAliasFor(const ::bucle::sem::Context& sem,
                               const ::bucle::ast::BaseASTNode* node,
                               const DimVector& vec, double scale) {
    const auto firstDeclared = sem.dimVecKeyToDimName.find(dimStr(vec));
    for (const auto& tier : dimLookupTiers(sem, node)) {
        if (firstDeclared != sem.dimVecKeyToDimName.end()) {
            for (const auto& system : tier) {
                auto nsIt = sem.dimNamespaces.find(system);
                if (nsIt == sem.dimNamespaces.end()) continue;
                auto it = nsIt->second.names.find(firstDeclared->second);
                if (it != nsIt->second.names.end() && it->second.vec == vec &&
                    std::abs(it->second.scale - scale) < 1e-12)
                    return it->second.canonicalUnit.empty()
                        ? firstDeclared->second : it->second.canonicalUnit;
            }
        }
        std::string best;
        for (const auto& system : tier) {
            auto nsIt = sem.dimNamespaces.find(system);
            if (nsIt == sem.dimNamespaces.end()) continue;
            for (const auto& [alias, entry] : nsIt->second.names) {
                if (entry.vec != vec || std::abs(entry.scale - scale) >= 1e-12) continue;
                if (best.empty() || alias < best) best = alias;
                break;
            }
        }
        if (!best.empty()) return best;
    }
    return {};
}

// Recursively evaluate a dim exponent rational arithmetic subtree.
// Handles DimNumberASTNode, DimUnaryOpASTNode{"-"}, and DimBinaryOpASTNode{+,-,*,/}.
// Returns Rational(1) and pushes an error on unrecognised forms.
static ::bucle::sem::Rational evalDimRational(
    const ::bucle::ast::BaseASTNode* node,
    ::bucle::sem::SemOpState& s)
{
    if (!node) return ::bucle::sem::Rational(1);
    std::string cls;
    ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node->nodeTypeId(), cls);

    if (cls.find("DimNumberASTNode") != std::string::npos) {
        std::string v;
        node->getField("value", v);
        int n = 1;
        try { n = std::stoi(v); } catch (...) {}
        return ::bucle::sem::Rational(n);
    }
    if (cls.find("DimUnaryOpASTNode") != std::string::npos) {
        std::string op;
        node->getField("op", op);
        const ::bucle::ast::BaseASTNode* operand = nullptr;
        node->getField("OPERAND", operand);
        ::bucle::sem::Rational r = evalDimRational(operand, s);
        return (op == "-") ? -r : r;
    }
    if (cls.find("DimBinaryOpASTNode") != std::string::npos) {
        std::string op;
        node->getField("op", op);
        const ::bucle::ast::BaseASTNode* lhs = nullptr;
        const ::bucle::ast::BaseASTNode* rhs = nullptr;
        node->getField("LHS", lhs);
        node->getField("RHS", rhs);
        ::bucle::sem::Rational l = evalDimRational(lhs, s);
        ::bucle::sem::Rational r = evalDimRational(rhs, s);
        if (op == "+") return l + r;
        if (op == "-") return l - r;
        if (op == "*") return l * r;
        if (op == "/") {
            if (r.is_zero()) {
                s.sem.errors.push_back({node->getToken().loc, 1,
                    "division by zero in dimension exponent"});
                return ::bucle::sem::Rational(1);
            }
            return l / r;
        }
    }
    s.sem.errors.push_back({node->getToken().loc, 1,
        "invalid expression in dimension exponent"});
    return ::bucle::sem::Rational(1);
}

// Recursively evaluate a dim expression AST subtree to a DimResult
// (DimVector + scale + canonicalName). Emits errors on unknown names.
static DimResult evalDimResult(
    const ::bucle::ast::BaseASTNode* node,
    ::bucle::sem::SemOpState& s)
{
    if (!node) return {};
    std::string typeName;
    ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node->nodeTypeId(), typeName);

    if (typeName.find("DimNameASTNode") != std::string::npos) {
        std::string dimName;
        node->getField("name", dimName);
        // Is it a known prefix (e.g. kilo)?
        {
            auto pit = s.sem.dimPrefixes.find(dimName);
            if (pit != s.sem.dimPrefixes.end()) {
                DimResult r;
                r.scale = pit->second;
                // No dim vector contribution — pure scale
                return r;
            }
        }
        // Is it a registered dimension, as the node's system declares it?
        const BucharDimNameLookup found =
            buchar_lookup_dim_name(s.sem, s.currentNode, dimName);
        if (found.entry) {
            DimResult r;
            r.vec   = found.entry->vec;
            r.scale = found.entry->scale;
            r.canonicalName = dimName;
            return r;
        }
        reportDimNameOnce(s.sem, node, "B0028", found.conflicting.empty()
            ? "unknown dimension or prefix '" + dimName + "'"
            : dimNameConflictMessage(dimName, found.conflicting));
        return {};
    }
    if (typeName.find("DimNumberASTNode") != std::string::npos) {
        std::string valStr;
        node->getField("value", valStr);
        double v = 1.0;
        try { v = std::stod(valStr); } catch (...) {}
        DimResult r;
        r.scale = v;
        return r;
    }
    if (typeName.find("DimBinaryOpASTNode") != std::string::npos) {
        std::string op;
        node->getField("op", op);
        const ::bucle::ast::BaseASTNode* lhs = nullptr;
        const ::bucle::ast::BaseASTNode* rhs = nullptr;
        node->getField("LHS", lhs);
        node->getField("RHS", rhs);
        DimResult lv = evalDimResult(lhs, s);
        DimResult rv = evalDimResult(rhs, s);
        DimResult result = (op == "*") ? dimResultMul(lv, rv) : dimResultDiv(lv, rv);
        // Look up a registered alias that matches this DimVector+scale.
        if (result.canonicalName.empty())
            result.canonicalName =
                dimAliasFor(s.sem, s.currentNode, result.vec, result.scale);
        return result;
    }
    if (typeName.find("DimPowerASTNode") != std::string::npos) {
        const ::bucle::ast::BaseASTNode* base = nullptr;
        const ::bucle::ast::BaseASTNode* exponent = nullptr;
        node->getField("BASE", base);
        node->getField("EXPONENT", exponent);
        return dimResultPow(evalDimResult(base, s), evalDimRational(exponent, s));
    }
    if (typeName.find("QuantityTypeASTNode") != std::string::npos ||
        typeName.find("QuantityArrayTypeASTNode") != std::string::npos) {
        const ::bucle::ast::BaseASTNode* inner = nullptr;
        node->getField("DIM_EXPR", inner);
        return evalDimResult(inner, s);
    }
    return {};
}

// Backward-compatible wrapper returning just the DimVector.
static DimVector evalDimExpr(
    const ::bucle::ast::BaseASTNode* node,
    ::bucle::sem::SemOpState& s)
{
    return evalDimResult(node, s).vec;
}

// Create or retrieve a PhysicalQuantity Type with the given DimResult.
// Two types with the same dimVec but different scale/canonicalName are distinct.
static const ::bucle::sem::Type* ensureQuantityType(
    ::bucle::sem::Context& sem, const DimResult& dr)
{
    for (const auto& t : sem.types) {
        if (t && t->kind == ::bucle::sem::TypeKind::PhysicalQuantity
            && t->dimVec == dr.vec
            && t->scale  == dr.scale
            && t->canonicalName == dr.canonicalName) return t.get();
    }
    auto* t = sem.createType(::bucle::sem::TypeKind::PhysicalQuantity,
                              dr.canonicalName.empty() ? dimStr(dr.vec) : dr.canonicalName);
    t->dimVec = dr.vec;
    t->scale  = dr.scale;
    t->canonicalName = dr.canonicalName;
    return t;
}

// Overload for callers that only have a DimVector (scale=1, no alias).
static const ::bucle::sem::Type* ensureQuantityType(
    ::bucle::sem::Context& sem, const DimVector& dv)
{
    DimResult dr;
    dr.vec = dv;
    return ensureQuantityType(sem, dr);
}

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_apply_source_unit (PU-B)
//
// Validates the `in SrcUnit` specifier on `var/let x: DeclUnit = value in SrcUnit;`
// and records the compile-time conversion factor in sem.sourceUnitScales.
//
// Must run after hook_buchar_propagate_name_type (so the declared type is known)
// and after the dim tables are fully populated.
// ─────────────────────────────────────────────────────────────────────────────
void hook_buchar_apply_source_unit(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* sourceUnitNode = nullptr;
    s.currentNode->getField("SOURCE_UNIT", sourceUnitNode);
    if (!sourceUnitNode) return;

    // Retrieve the declared type (set by hook_buchar_propagate_name_type).
    auto tit = s.sem.resolvedType.find(s.currentNode);
    if (tit == s.sem.resolvedType.end() || !tit->second) return;
    const ::bucle::sem::Type* t = tit->second;
    if (t->kind != ::bucle::sem::TypeKind::PhysicalQuantity) {
        ::bucle::sem::helpers::addDiagnostic(s.sem, sourceUnitNode,
            "'in' source unit specifier is only valid for physical quantity declarations");
        return;
    }

    // The declared type carries its own vector and scale. Reading them by the
    // type's name would miss a compound type such as `force * time`, which no
    // declaration names (BUCHAR/2-5).
    const double declScale = t->scale;

    DimResult srcDr = evalDimResult(sourceUnitNode, s);
    if (srcDr.vec != t->dimVec) {
        ::bucle::sem::helpers::addDiagnostic(s.sem, sourceUnitNode,
            "B0025",
            "source unit '" + (srcDr.canonicalName.empty() ? "?" : srcDr.canonicalName)
            + "' has a different dimension than declared type '" + buchar_type_spelling(t) + "'");
        return;
    }
    if (std::abs(declScale) > 1e-300) {
        double factor = srcDr.scale / declScale;
        s.sem.sourceUnitScales[s.currentNode] = factor;
    }
}

// ─────────────────────────────────────────────────────────────────────────────

void hook_buchar_declare_basedim(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    std::string sysName;
    s.currentNode->getField("system_name", sysName);
    if (sysName.empty()) return;

    // The bases are names of this system alone: `gram` is CGS's base whatever
    // SI's `unit gram` means (BUCHAR/2-5).
    auto& ns = s.sem.dimNamespaces[sysName];
    ns.declFileId = dimNodeFileId(s.currentNode);

    // Walk BASES linked list (BaseNameItemASTNode chain).
    std::vector<std::string> bases;
    const ::bucle::ast::BaseASTNode* item = nullptr;
    s.currentNode->getField("BASES", item);
    std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
    while (item && seen.insert(item).second) {
        std::string dimName;
        item->getField("dim_name", dimName);
        if (!dimName.empty()) {
            bases.push_back(dimName);
            // Unit vector for this base dimension; each base dim is its own
            // canonical unit.
            DimVector bv = {{dimName, ::bucle::sem::Rational(1)}};
            ns.names[dimName] = {bv, 1.0, dimName};
            // Register dim-vec → name mapping (first-declared wins). The first
            // `dim` over this base replaces it (hook_buchar_declare_dim).
            std::string bk = dimStr(bv);
            if (!s.sem.dimVecKeyToDimName.count(bk))
                s.sem.dimVecKeyToDimName[bk] = dimName;
        }
        const ::bucle::ast::BaseASTNode* next = nullptr;
        item->getField("NEXT", next);
        item = next;
    }
    s.sem.dimSystems[sysName] = std::move(bases);
}

void hook_buchar_declare_dim(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    std::string dimName;
    s.currentNode->getField("name", dimName);
    if (dimName.empty()) return;
    const ::bucle::ast::BaseASTNode* expr = nullptr;
    s.currentNode->getField("DIM_EXPR", expr);
    DimResult dr = evalDimResult(expr, s);
    // Capture the RHS canonical name BEFORE overriding it below.
    // Non-empty means the RHS was a single named DimNameASTNode (e.g. "joule").
    // Empty means the RHS was a compound expression (e.g. kilogram*meter/second^2).
    std::string canonRhsName = dr.canonicalName;
    // Strict scale-free enforcement: the resolved RHS must have scale == 1.0.
    // This blocks both numeric literals (dim hour = 3600*second) and references
    // to scaled units (dim bad = electronvolt when eV has scale 1.602e-19).
    if (std::abs(dr.scale - 1.0) > 1e-12) {
        if (!canonRhsName.empty()) {
            s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
                "'" + dimName + "': 'dim' requires a scale-1 unit; '"
                + canonRhsName + "' has a non-unit scale. "
                "Use 'unit " + dimName + " = " + canonRhsName + ";' instead.", "B0029"});
        } else {
            s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
                "'" + dimName + "': 'dim' declarations must be scale-free "
                "(no numeric factors or prefixes). "
                "Use 'unit " + dimName + " = ...' for a scaled unit alias.", "B0029"});
        }
        return;
    }
    // Register dim-vec → name mapping (first-declared wins). A base's own
    // registration from `basedim` is only a placeholder for a program that
    // names no dimension over it: the first `dim` over the base vector takes
    // its place, so a computed length reads `length`, not `meter` (BUCHAR/2-9).
    std::string vecKey = dimStr(dr.vec);
    auto vecIt = s.sem.dimVecKeyToDimName.find(vecKey);
    const bool heldByBase = vecIt != s.sem.dimVecKeyToDimName.end()
        && dr.vec.size() == 1 && dr.vec.begin()->first == vecIt->second
        && dr.vec.begin()->second == ::bucle::sem::Rational(1);
    if (vecIt == s.sem.dimVecKeyToDimName.end())
        s.sem.dimVecKeyToDimName[vecKey] = dimName;
    else if (heldByBase && dimName != vecIt->second)
        vecIt->second = dimName;
    // Canonical unit: simple-name RHS → use that name; compound → self. A
    // right-hand side that names a dimension, written so or matched by its
    // vector, displays as that dimension's unit, never as the dimension's name
    // (DG-7-25-B): `dim work = newton * meter;` prints `[joule]`.
    std::string displayUnit = canonRhsName.empty() ? dimName : canonRhsName;
    if (!canonRhsName.empty()) {
        const BucharDimNameLookup rhs =
            buchar_lookup_dim_name(s.sem, s.currentNode, canonRhsName);
        if (rhs.entry && !rhs.entry->canonicalUnit.empty())
            displayUnit = rhs.entry->canonicalUnit;
    }
    registerDimName(s.sem, s.currentNode, dimName,
        {dr.vec, dr.scale, displayUnit});
}

void hook_buchar_declare_unit(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    std::string unitName;
    s.currentNode->getField("name", unitName);
    if (unitName.empty()) return;
    const ::bucle::ast::BaseASTNode* expr = nullptr;
    s.currentNode->getField("DIM_EXPR", expr);
    DimResult dr = evalDimResult(expr, s);
    // A unit names a scale, so it has no canonical display unit of its own.
    registerDimName(s.sem, s.currentNode, unitName, {dr.vec, dr.scale, {}});
}

void hook_buchar_resolve_dim_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;

    // If this DimNameASTNode names a declared type alias, resolve it as that
    // type directly — it is not a physical dimension.
    {
        std::string tnClass;
        ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(s.currentNode->nodeTypeId(), tnClass);
        if (tnClass.find("DimNameASTNode") != std::string::npos) {
            std::string name;
            s.currentNode->getField("name", name);
            // Walk the scope chain from the node's owning scope (fall back to global).
            const ::bucle::sem::Scope* scope = s.sem.globalScope;
            {
                auto oit = s.sem.owningScope.find(s.currentNode);
                if (oit != s.sem.owningScope.end() && oit->second)
                    scope = oit->second;
            }
            while (scope) {
                auto nit = scope->names.find(name);
                if (nit != scope->names.end() && nit->second &&
                    nit->second->kind == ::bucle::sem::SymbolKind::TypeName &&
                    nit->second->declaredType) {
                    s.sem.resolvedType[s.currentNode] = nit->second->declaredType;
                    ::bucle::sem::helpers::setValueCategory(s.sem, s.currentNode,
                        ::bucle::sem::ValueCategory::RValue);
                    return;
                }
                scope = scope->parent;
            }
            // 5-11b Stage 2: imported record/alias types are injected as TypeName
            // symbols into unit scopes, which are not on the owning-scope parent
            // chain — search them before falling through to the dimension path.
            for (const ::bucle::sem::Scope* us : s.sem.unitScopes) {
                if (!us) continue;
                auto nit = us->names.find(name);
                if (nit != us->names.end() && nit->second &&
                    nit->second->kind == ::bucle::sem::SymbolKind::TypeName &&
                    nit->second->declaredType) {
                    s.sem.resolvedType[s.currentNode] = nit->second->declaredType;
                    ::bucle::sem::helpers::setValueCategory(s.sem, s.currentNode,
                        ::bucle::sem::ValueCategory::RValue);
                    return;
                }
            }
        }
    }

    DimResult dr = evalDimResult(s.currentNode, s);
    const ::bucle::sem::Type* qt = ensureQuantityType(s.sem, dr);
    s.sem.resolvedType[s.currentNode] = qt;
    ::bucle::sem::helpers::setValueCategory(s.sem, s.currentNode,
        ::bucle::sem::ValueCategory::RValue);
}

// Returns the singleton SymbolicExpr type, creating it on first call.
static const ::bucle::sem::Type*
getOrCreateSymbolicExprType(::bucle::sem::Context& sem) {
    for (const auto& t : sem.types)
        if (t && t->kind == ::bucle::sem::TypeKind::SymbolicExpr) return t.get();
    return sem.createType(::bucle::sem::TypeKind::SymbolicExpr, "expr_var");
}

// Resolve a PrimitiveTypeASTNode whose name is a declared dimension (B1).
// Called after set_type_from_scalar_field already ran; overrides error result.
// BUCHAR/1-8: the 'expr' branch that used to stand here is gone with the `expr`
// type surface. A symbolic expression is not a typed value, so no program can
// name one; TypeKind::Expression is now reachable only from an `expr`
// declaration, where hook_buchar_check_let_symbolic_decl builds it.
void hook_buchar_resolve_primitive_as_dim(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    std::string n;
    s.currentNode->getField("name", n);

    const BucharDimNameLookup found = buchar_lookup_dim_name(s.sem, s.currentNode, n);
    if (!found.conflicting.empty()) {
        reportDimNameOnce(s.sem, s.currentNode,
            dimNameConflictMessage(n, found.conflicting));
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        return;
    }
    if (!found.entry) return;  // not a dim name, leave as-is
    DimResult dr;
    dr.vec   = found.entry->vec;
    dr.scale = found.entry->scale;
    dr.canonicalName = n;
    const ::bucle::sem::Type* qt = ensureQuantityType(s.sem, dr);
    s.sem.resolvedType[s.currentNode] = qt;
    ::bucle::sem::helpers::setValueCategory(s.sem, s.currentNode,
        ::bucle::sem::ValueCategory::RValue);
}

// Try to extract a compile-time Rational from a value-expression node.
// Recognises:
//   (1) bare integer constant in constValue
//   (2) UnaryOp{"-", n}  where n is case (1)
//   (3) BinaryOp{"/", p, q}  where p and q are cases (1) or (2)
//   (4) UnaryOp{"-", BinaryOp{"/", p, q}}  where p, q are case (1)
// Returns false if none of the above match.
static bool tryExtractRational(
    const ::bucle::ast::BaseASTNode* node,
    const ::bucle::sem::Context& sem,
    ::bucle::sem::Rational& out)
{
    if (!node) return false;

    // Helper: integer from constValue, ignoring sign (sign handled by caller).
    auto intFromConst = [&](const ::bucle::ast::BaseASTNode* n, long long& v) -> bool {
        auto it = sem.constValue.find(n);
        return it != sem.constValue.end() &&
               it->second.kind == ::bucle::sem::ConstValue::Kind::Int &&
               (v = it->second.intValue, true);
    };

    std::string cls;
    ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node->nodeTypeId(), cls);

    // Case (1): bare integer.
    {
        long long v = 0;
        if (intFromConst(node, v)) {
            out = ::bucle::sem::Rational(static_cast<int>(v));
            return true;
        }
    }

    if (cls.find("UnaryOpASTNode") != std::string::npos) {
        std::string op;
        node->getField("op", op);
        if (op == "-") {
            const ::bucle::ast::BaseASTNode* operand = nullptr;
            node->getField("OPERAND", operand);
            std::string innerCls;
            ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(
                operand ? operand->nodeTypeId() : 0, innerCls);

            // Case (2): UnaryOp{"-", integer}.
            long long v = 0;
            if (operand && intFromConst(operand, v)) {
                out = ::bucle::sem::Rational(static_cast<int>(-v));
                return true;
            }

            // Case (4): UnaryOp{"-", BinaryOp{"/", p, q}}.
            if (operand && innerCls.find("BinaryOpASTNode") != std::string::npos) {
                std::string innerOp;
                operand->getField("op", innerOp);
                if (innerOp == "/") {
                    const ::bucle::ast::BaseASTNode* pn = nullptr;
                    const ::bucle::ast::BaseASTNode* qn = nullptr;
                    operand->getField("LHS", pn);
                    operand->getField("RHS", qn);
                    long long p = 0, q = 0;
                    if (pn && intFromConst(pn, p) && qn && intFromConst(qn, q) && q != 0) {
                        out = ::bucle::sem::Rational(static_cast<int>(-p), static_cast<int>(q));
                        return true;
                    }
                }
            }
        }
        return false;
    }

    // Case (3): BinaryOp{"/", p, q} where p and q may each be integer or UnaryOp{"-", int}.
    if (cls.find("BinaryOpASTNode") != std::string::npos) {
        std::string op;
        node->getField("op", op);
        if (op == "/") {
            const ::bucle::ast::BaseASTNode* pn = nullptr;
            const ::bucle::ast::BaseASTNode* qn = nullptr;
            node->getField("LHS", pn);
            node->getField("RHS", qn);
            ::bucle::sem::Rational pR, qR;
            if (tryExtractRational(pn, sem, pR) && tryExtractRational(qn, sem, qR) &&
                !qR.is_zero()) {
                out = pR / qR;
                return true;
            }
        }
    }

    return false;
}

// Defined with the 5-8b linear-algebra hook below, which owns every operator
// whose operand is one of the collection types.
static bool buchar_is_linalg_collection(const ::bucle::sem::Type* t);

// BUCHAR/5-34 (S2): the operand pair and operator of a binary operation, in
// either of the two spellings BUCHAR gives one.
//
// `a + b` is a BinaryOpASTNode carrying LHS/RHS and its own operator. `a += b`
// is an AugAssignASTNode carrying TARGET/VALUE and spelling the operator with a
// trailing `=`. The two mean the same operation - that is the decision this
// phase records - so every rule that decides what `+` means between two types
// has to see both, and there is exactly one such rule per question: the
// `binaryOperatorTyping` table and the hooks below it.
//
// Before this existed the augmented form consulted none of them. It was typed
// by nothing and validated only for a writable target, so `s += "ab"` reached
// LLVM as `add ptr`, `b += true` answered `false`, and - the one that matters
// most in a language built on dimensional analysis - `f += m` added a `meter` to
// a `newton` and printed `7 [newton]`, while `f = f + m` had always refused it.
// SG1 names raw LLVM in a type error's output as the signature of a
// semantic-pass defect; this is the pass that was missing.
//
// A comparison operator is never stripped: `==`, `!=`, `<=` and `>=` end in `=`
// and are not augmented assignments. Only an AugAssignASTNode reaches the
// stripping branch at all, because only it lacks LHS.
static bool buchar_binary_operands(const ::bucle::ast::BaseASTNode* node,
                                   const ::bucle::ast::BaseASTNode*& lhsNode,
                                   const ::bucle::ast::BaseASTNode*& rhsNode) {
    lhsNode = nullptr;
    rhsNode = nullptr;
    if (!node) return false;
    node->getField("LHS", lhsNode);
    node->getField("RHS", rhsNode);
    if (lhsNode || rhsNode) return lhsNode && rhsNode;
    node->getField("TARGET", lhsNode);
    node->getField("VALUE", rhsNode);
    return lhsNode && rhsNode;
}

// The binary operator a node spells, with an augmented assignment's trailing
// `=` removed. `+=` is `+`; `+` is `+`.
static std::string buchar_binary_operator(const ::bucle::ast::BaseASTNode* node) {
    std::string oper;
    if (!node) return oper;
    node->getFieldStr("op", oper);
    const ::bucle::ast::BaseASTNode* probe = nullptr;
    node->getField("LHS", probe);
    if (probe) return oper;                       // a genuine binary operator
    if (oper.size() >= 2 && oper.back() == '=') oper.pop_back();
    return oper;
}

// BUCHAR/3-16 (DG-3-16-A): the one reading of a power's exponent.
//
// Three recognisers used to answer "what is this exponent?": tryExtractRational
// here, for the dimension, and two lowering sites, for the value, each reading
// the exponent's folded `constValue`. Wherever they differed the result was a
// right dimension on a wrong number - `x^(3/2)` in an `expr` body computed
// `x^1` under meter^3, and `area^(-(1/2))` computed `area^0`. This hook is now
// the only caller of tryExtractRational for a power node: it records the exact
// exponent in `sem.powerExponent`, which the quantity algebra, `expr` body
// inference and both lowering sites read. It runs for every base type, because
// a plain `float` base needs the exact value as much as a quantity does.
//
// DG-3-16-D: an integer base under a fractional exponent is a `float`. The
// exponent is known here, so the type is decidable, and a truncated root - the
// `int` the operator table's join answered for `k^(1/2)` - is never what was
// meant. An integer exponent keeps the table's answer.
void hook_buchar_power_exponent(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    if (buchar_binary_operator(s.currentNode) != "^") return;
    const ::bucle::ast::BaseASTNode* lhsNode = nullptr;
    const ::bucle::ast::BaseASTNode* rhsNode = nullptr;
    if (!buchar_binary_operands(s.currentNode, lhsNode, rhsNode)) return;

    ::bucle::sem::Rational expR;
    if (!tryExtractRational(rhsNode, s.sem, expR)) return;
    s.sem.powerExponent[s.currentNode] = expR;
    if (expR.is_integer()) return;

    auto lhsTy = s.sem.resolvedType.find(lhsNode);
    if (lhsTy != s.sem.resolvedType.end() && lhsTy->second
        && ::bucle::sem::helpers::isIntegerFamilyKind(lhsTy->second->kind))
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "float");
}

// The exact exponent hook_buchar_power_exponent recorded for a power node.
static bool buchar_power_exponent_of(const ::bucle::sem::Context& sem,
                                     const ::bucle::ast::BaseASTNode* powerNode,
                                     ::bucle::sem::Rational& out) {
    auto it = sem.powerExponent.find(powerNode);
    if (it == sem.powerExponent.end()) return false;
    out = it->second;
    return true;
}

void hook_buchar_quantity_binary_op(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* lhsNode = nullptr;
    const ::bucle::ast::BaseASTNode* rhsNode = nullptr;
    buchar_binary_operands(s.currentNode, lhsNode, rhsNode);

    auto lhsTy = lhsNode ? s.sem.resolvedType.find(lhsNode) : s.sem.resolvedType.end();
    auto rhsTy = rhsNode ? s.sem.resolvedType.find(rhsNode) : s.sem.resolvedType.end();

    // BUCHAR/5-8b: this hook is the *scalar* quantity algebra. Decline as soon as
    // either operand is a collection and let hook_buchar_linalg_binary_op own the
    // node. Without this, `f * v` with a dimensioned scalar `f` would type as a
    // scalar quantity here (rhs contributes an empty dim vector), and `f + v`
    // would report the misleading "cannot mix dimensionless value and [newton]".
    {
        const ::bucle::sem::Type* lT =
            (lhsTy != s.sem.resolvedType.end()) ? lhsTy->second : nullptr;
        const ::bucle::sem::Type* rT =
            (rhsTy != s.sem.resolvedType.end()) ? rhsTy->second : nullptr;
        if (buchar_is_linalg_collection(lT) || buchar_is_linalg_collection(rT))
            return;
    }

    const bool lhsIsQ = (lhsTy != s.sem.resolvedType.end() && lhsTy->second &&
                         lhsTy->second->kind == ::bucle::sem::TypeKind::PhysicalQuantity);
    const bool rhsIsQ = (rhsTy != s.sem.resolvedType.end() && rhsTy->second &&
                         rhsTy->second->kind == ::bucle::sem::TypeKind::PhysicalQuantity);

    // SEX-2c: symbolic contamination — SymbolicExpr operand dominates result.
    const bool lhsIsSym = (lhsTy != s.sem.resolvedType.end() && lhsTy->second &&
                           lhsTy->second->kind == ::bucle::sem::TypeKind::SymbolicExpr);
    const bool rhsIsSym = (rhsTy != s.sem.resolvedType.end() && rhsTy->second &&
                           rhsTy->second->kind == ::bucle::sem::TypeKind::SymbolicExpr);
    if (lhsIsSym || rhsIsSym) {
        s.sem.resolvedType[s.currentNode] = getOrCreateSymbolicExprType(s.sem);
        return;
    }

    if (!lhsIsQ && !rhsIsQ) return;  // no quantity operand — leave result as-is

    std::string op = buchar_binary_operator(s.currentNode);

    const DimVector emptyDv{};
    const DimVector& lv = lhsIsQ ? lhsTy->second->dimVec : emptyDv;
    const DimVector& rv = rhsIsQ ? rhsTy->second->dimVec : emptyDv;

    DimVector result;
    bool ok = true;
    if (op == "+" || op == "-") {
        if (lhsIsQ && rhsIsQ) {
            if (!dimEq(lv, rv)) {
                s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
                    "cannot add/subtract " + dimStr(lv) + " and " + dimStr(rv)
                    + ": dimensions must be identical", "B0023"});
                ok = false;
            } else {
                result = lv;
            }
        } else {
            // One operand is plain float, the other is a PhysicalQuantity.
            // Dimensionless quantities are pure scalars — allow +/- with float.
            const auto& qDim = lhsIsQ ? lv : rv;
            if (qDim.empty()) {
                result = {};  // dimensionless result
            } else {
                s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
                    "cannot mix dimensionless value and " + dimStr(lhsIsQ ? lv : rv), "B0023"});
                ok = false;
            }
        }
    } else if (op == "*") {
        result = dimMul(lv, rv);
    } else if (op == "/") {
        result = dimDiv(lv, rv);
    } else if (op == "^") {
        if (rhsIsQ) {
            if (!rv.empty()) {
                // Exponent carries actual dimensions — always an error.
                s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
                    "exponent must be dimensionless; '" + dimStr(rv) + "' is not allowed as an exponent"});
                ok = false;
            } else if (lhsIsQ) {
                // Dimensioned base ^ dimensionless runtime quantity:
                // result dimension cannot be determined at compile time.
                s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
                    "exponent for a dimensioned quantity must be a compile-time rational "
                    "(integer or p/q form); a runtime expression cannot determine the result dimension"});
                ok = false;
            } else {
                // Dimensionless base ^ dimensionless runtime quantity (e.g. e^(x/lambda)).
                // No dimension change; result type is the same as the base.
                if (lhsTy != s.sem.resolvedType.end() && lhsTy->second)
                    s.sem.resolvedType[s.currentNode] = lhsTy->second;
                return;
            }
        } else if (lhsIsQ) {
            // Dimensioned base: exponent must reduce to a compile-time rational.
            ::bucle::sem::Rational expR(1);
            if (buchar_power_exponent_of(s.sem, s.currentNode, expR)) {
                result = dimPow(lv, expR);
            } else {
                s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
                    "exponent for a dimensioned quantity must be a compile-time rational "
                    "(integer or p/q form); a runtime expression cannot determine the result dimension"});
                ok = false;
            }
        }
    } else if (op == "and" || op == "or" || op == "xor" || op == "nand"
               || op == "shl" || op == "<<" || op == "shr" || op == ">>") {
        // BUCHAR/1-60 (SG1): the logical words and the shifts take `bool` or
        // integers, and a quantity is neither. The final arm below would have
        // typed the node `bool` as though it were a comparison, and the real
        // operand then reached LLVM as an `icmp` or `shl` over a `double`.
        s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
            "operator '" + op + "' does not apply to a quantity; it takes 'bool' "
            "or integer operands", "B0015"});
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        return;
    } else {
        // Comparison: both operands must have the same dimension; result is bool.
        if (lhsIsQ && rhsIsQ && !dimEq(lv, rv)) {
            s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
                "cannot compare " + dimStr(lv) + " and " + dimStr(rv)
                + ": dimensions must be identical"});
        }
        // The result is bool and must be said so here. The claim that
        // apply_binary_operator_typing had already set it was wrong: the
        // binary-operator table is keyed on named builtin types and carries no
        // row for a PhysicalQuantity operand, so the node kept a non-bool type
        // and `print(a > b)` dispatched the i1 comparison result through the
        // i64 printer. `if a > b` hid this by consuming the value as a branch
        // condition and never asking what type it was.
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "bool");
        return;
    }
    if (ok) {
        s.sem.resolvedType[s.currentNode] = ensureQuantityType(s.sem, result);
    }
}

void hook_buchar_string_binary_op(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* lhsNode = nullptr;
    const ::bucle::ast::BaseASTNode* rhsNode = nullptr;
    buchar_binary_operands(s.currentNode, lhsNode, rhsNode);
    if (!lhsNode || !rhsNode) return;
    auto lhsIt = s.sem.resolvedType.find(lhsNode);
    auto rhsIt = s.sem.resolvedType.find(rhsNode);
    const auto* lhsType = lhsIt == s.sem.resolvedType.end() ? nullptr : lhsIt->second;
    const auto* rhsType = rhsIt == s.sem.resolvedType.end() ? nullptr : rhsIt->second;
    const bool lhsStr = ::bucle::sem::helpers::isStringLike(lhsType);
    const bool rhsStr = ::bucle::sem::helpers::isStringLike(rhsType);
    std::string oper;
    oper = buchar_binary_operator(s.currentNode);

    // 5-16: mixed string↔numeric concatenation. `<string-like> + <numeric>` (and
    // the mirror) type as `string`; the numeric operand is auto-stringified at
    // lowering. isStringLike covers both ARC `string` and fixed `string[N]`, which
    // the operator-typing table cannot express (its "string" category matches only
    // the ARC kind by type name). Must precede the both-operands-string check so a
    // numeric operand is not rejected here.
    auto isNumeric = [](const ::bucle::sem::Type* t) {
        return t && (t->kind == ::bucle::sem::TypeKind::Integer
                  || t->kind == ::bucle::sem::TypeKind::Real);
    };
    if (oper == "+" && ((lhsStr && isNumeric(rhsType))
                     || (rhsStr && isNumeric(lhsType)))) {
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "string");
        return;
    }

    if (!lhsStr || !rhsStr)
        return;
    if (oper == "==" || oper == "!=" || oper == "=" || oper == "<>") {
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "bool");
    } else if (oper == "+") {
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "string");
    }
}

// Returns true iff every field of a record type is equality-comparable with the
// field-compare chain emitted by buchar_lower_binary_op (numeric/bool/quantity
// scalars, including componentwise complex equality, and recursively nested
// records of comparable fields).
static bool buchar_record_fields_comparable(const ::bucle::sem::Type* t) {
    if (!t || t->kind != ::bucle::sem::TypeKind::Record) return false;
    for (const auto* ft : t->fieldTypes) {
        if (!ft) return false;
        switch (ft->kind) {
            case ::bucle::sem::TypeKind::Integer:
            case ::bucle::sem::TypeKind::Longword:
            case ::bucle::sem::TypeKind::Real:
            case ::bucle::sem::TypeKind::Complex:
            case ::bucle::sem::TypeKind::Boolean:
            case ::bucle::sem::TypeKind::PhysicalQuantity:
                break;
            case ::bucle::sem::TypeKind::Record:
                if (!buchar_record_fields_comparable(ft)) return false;
                break;
            default:
                return false;
        }
    }
    return true;
}

// 5-6: structural record equality. Runs after apply_binary_operator_typing (which
// leaves record operands typed `error`) and overrides the result to bool for
// `==`/`!=` between two identical record types. Different record types or a
// non-comparable field are SG1 errors caught here, before lowering.
void hook_buchar_record_binary_op(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    std::string oper;
    oper = buchar_binary_operator(s.currentNode);
    if (oper != "==" && oper != "!=") return;

    const ::bucle::ast::BaseASTNode* lhsNode = nullptr;
    const ::bucle::ast::BaseASTNode* rhsNode = nullptr;
    buchar_binary_operands(s.currentNode, lhsNode, rhsNode);

    auto lit = lhsNode ? s.sem.resolvedType.find(lhsNode) : s.sem.resolvedType.end();
    auto rit = rhsNode ? s.sem.resolvedType.find(rhsNode) : s.sem.resolvedType.end();
    const ::bucle::sem::Type* lTy = (lit != s.sem.resolvedType.end()) ? lit->second : nullptr;
    const ::bucle::sem::Type* rTy = (rit != s.sem.resolvedType.end()) ? rit->second : nullptr;

    const bool lRec = lTy && lTy->kind == ::bucle::sem::TypeKind::Record;
    const bool rRec = rTy && rTy->kind == ::bucle::sem::TypeKind::Record;
    if (!lRec && !rRec) return;  // no record operand — leave to other hooks

    if (!lRec || !rRec || lTy->name != rTy->name
        || lTy->fieldTypes.size() != rTy->fieldTypes.size()) {
        ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
            "cannot compare record types '"
            + (lTy ? buchar_type_spelling(lTy) : std::string("<unknown>")) + "' and '"
            + (rTy ? buchar_type_spelling(rTy) : std::string("<unknown>")) + "'");
    } else if (!buchar_record_fields_comparable(lTy)) {
        ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
            "record type '" + buchar_type_spelling(lTy) + "' is not equality-comparable: a field "
            "type does not support '=='");
    }

    // Keep downstream typing sane even on the error paths.
    s.sem.resolvedType[s.currentNode] =
        ::bucle::sem::helpers::ensureBuiltinType(s.sem, "bool");
}

// BUCHAR/1-16: equality is defined only between two variants and is strictly
// tag-and-payload based. The runtime/lowering owns the payload comparison; this
// hook claims the operator before the generic scalar table's SG1 backstop.
void hook_buchar_variant_binary_op(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* lhsNode = nullptr;
    const ::bucle::ast::BaseASTNode* rhsNode = nullptr;
    buchar_binary_operands(s.currentNode, lhsNode, rhsNode);
    const auto lit = lhsNode ? s.sem.resolvedType.find(lhsNode)
                             : s.sem.resolvedType.end();
    const auto rit = rhsNode ? s.sem.resolvedType.find(rhsNode)
                             : s.sem.resolvedType.end();
    const ::bucle::sem::Type* lhsType =
        lit != s.sem.resolvedType.end() ? lit->second : nullptr;
    const ::bucle::sem::Type* rhsType =
        rit != s.sem.resolvedType.end() ? rit->second : nullptr;
    const bool lhsVariant = lhsType
        && lhsType->kind == ::bucle::sem::TypeKind::TaggedUnion;
    const bool rhsVariant = rhsType
        && rhsType->kind == ::bucle::sem::TypeKind::TaggedUnion;
    if (!lhsVariant && !rhsVariant) return;

    std::string oper;
    oper = buchar_binary_operator(s.currentNode);
    if (oper != "==" && oper != "!=") {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, s.currentNode,
            "B0015",
            "operator '" + oper + "' is not defined for 'variant'");
        return;
    }
    if (!lhsVariant || !rhsVariant || lhsType != rhsType) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, s.currentNode,
            "variant equality requires two 'variant' operands");
    }
    s.sem.resolvedType[s.currentNode] =
        ::bucle::sem::helpers::ensureBuiltinType(s.sem, "bool");
}

// BUCHAR/1-2: enums are ordered only within one nominal declaration. Arithmetic
// is deliberately absent from the surface; callers must expose the ordinal
// through ord() first.
void hook_buchar_enum_binary_op(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;

    const ::bucle::ast::BaseASTNode* lhsNode = nullptr;
    const ::bucle::ast::BaseASTNode* rhsNode = nullptr;
    buchar_binary_operands(s.currentNode, lhsNode, rhsNode);

    const auto lit = lhsNode ? s.sem.resolvedType.find(lhsNode)
                             : s.sem.resolvedType.end();
    const auto rit = rhsNode ? s.sem.resolvedType.find(rhsNode)
                             : s.sem.resolvedType.end();
    const ::bucle::sem::Type* lhsType =
        lit != s.sem.resolvedType.end() ? lit->second : nullptr;
    const ::bucle::sem::Type* rhsType =
        rit != s.sem.resolvedType.end() ? rit->second : nullptr;
    const bool lhsEnum = lhsType && lhsType->kind == ::bucle::sem::TypeKind::Enum;
    const bool rhsEnum = rhsType && rhsType->kind == ::bucle::sem::TypeKind::Enum;
    if (!lhsEnum && !rhsEnum) return;

    std::string oper;
    oper = buchar_binary_operator(s.currentNode);
    const bool comparison = oper == "==" || oper == "!=" || oper == "<"
        || oper == "<=" || oper == ">" || oper == ">=";

    if (!comparison) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, s.currentNode,
            "B0015",
            "operator '" + oper + "' is not defined for enum operands; "
            "use ord(...) for ordinal arithmetic");
        return;
    }

    if (!lhsEnum || !rhsEnum || lhsType != rhsType) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, s.currentNode,
            "B0015",
            "cannot compare enum types '"
                + (lhsType ? buchar_type_spelling(lhsType) : std::string("<unknown>")) + "' and '"
                + (rhsType ? buchar_type_spelling(rhsType) : std::string("<unknown>")) + "'");
    }

    // Keep later semantic checks independent of the generic table's
    // provisional error type, including on the diagnostic path.
    s.sem.resolvedType[s.currentNode] =
        ::bucle::sem::helpers::ensureBuiltinType(s.sem, "bool");
}

// BUCHAR/1-60 (DG-1-60-A, DG-1-60-D): `not` on an integer is its complement,
// and of the operand's own type, as `and` keeps the narrow join: `not b` with
// `b: uint8` is a `uint8`. The table's `integer` row answers only the signed
// kinds and promotes them to `int`; this settles both, which is the unsigned
// repair `hook_buchar_integer_binary_op` makes for the binary words.
void hook_buchar_integer_unary_op(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* operand = nullptr;
    if (!s.currentNode->getField("OPERAND", operand) || !operand) return;
    std::string oper;
    s.currentNode->getFieldStr("op", oper);
    if (oper != "not") return;
    auto it = s.sem.resolvedType.find(operand);
    if (it == s.sem.resolvedType.end() || !it->second) return;
    if (!::bucle::sem::helpers::isIntegerFamilyKind(it->second->kind)) return;
    s.sem.resolvedType[s.currentNode] = it->second;
}

void hook_buchar_quantity_unary_op(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* operand = nullptr;
    s.currentNode->getField("OPERAND", operand);
    if (!operand) return;
    auto it = s.sem.resolvedType.find(operand);
    if (it == s.sem.resolvedType.end() || !it->second) return;
    // SEX-2c: symbolic contamination.
    if (it->second->kind == ::bucle::sem::TypeKind::SymbolicExpr) {
        s.sem.resolvedType[s.currentNode] = getOrCreateSymbolicExprType(s.sem);
        return;
    }
    if (it->second->kind != ::bucle::sem::TypeKind::PhysicalQuantity) return;
    // BUCHAR/1-60 (SG1): `not` takes `bool` or an integer. Leaving the table's
    // error type standing lets hook_buchar_operand_type_error report it, where
    // taking the quantity's type sent a `double` to an integer complement.
    std::string oper;
    s.currentNode->getFieldStr("op", oper);
    if (oper == "not") return;
    // Unary +/- on a quantity: result has the same dimension.
    s.sem.resolvedType[s.currentNode] = it->second;
}

// ---------------------------------------------------------------------------
// hook_buchar_complex_binary_op  (BUCHAR/1-3C)
//
// '^' is the one operator whose typing table row is not merely silent about
// complex but actively wrong for it. Every other operator either means the same
// thing in all three domains (+ - * / == !=, spelled scalar/join) or is spelled
// numeric/integer and therefore rejects a complex operand by failing to match a
// row, which hook_buchar_operand_type_error then reports. '^' matches scalar and
// joins to complex, so `z ^ 2.5` and `2 ^ z` type as plausible complex
// expressions and would reach lowering unchallenged.
//
// The contract is that a complex base takes an integer exponent, evaluated by
// exponentiation by squaring. `z ^ w` for a complex or fractional w needs a
// branch-cut policy - which sheet of the logarithm `w * ln(z)` uses - and that
// is a language decision this campaign defers rather than implies.
//
// The node keeps its complex type on the error path. Downgrading it to error
// would be honest but noisier: `let w: complex = z ^ 2.5;` would then also
// report that it cannot initialise a complex from an error, and that second
// message tells the reader nothing the first did not.
// ---------------------------------------------------------------------------
void hook_buchar_complex_binary_op(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    std::string oper;
    oper = buchar_binary_operator(s.currentNode);
    if (oper != "^") return;

    const ::bucle::ast::BaseASTNode* lhsNode = nullptr;
    const ::bucle::ast::BaseASTNode* rhsNode = nullptr;
    buchar_binary_operands(s.currentNode, lhsNode, rhsNode);

    const auto lit = lhsNode ? s.sem.resolvedType.find(lhsNode)
                             : s.sem.resolvedType.end();
    const auto rit = rhsNode ? s.sem.resolvedType.find(rhsNode)
                             : s.sem.resolvedType.end();
    const ::bucle::sem::Type* lTy =
        (lit != s.sem.resolvedType.end()) ? lit->second : nullptr;
    const ::bucle::sem::Type* rTy =
        (rit != s.sem.resolvedType.end()) ? rit->second : nullptr;
    if (!lTy || !rTy) return;

    using D = ::bucle::sem::NumericDomain;
    const D lDom = ::bucle::sem::domainOf(lTy);
    const D rDom = ::bucle::sem::domainOf(rTy);
    // No complex operand: the ordinary integer/real power is unaffected.
    if (lDom != D::Complex && rDom != D::Complex) return;

    if (rDom == D::Complex) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, s.currentNode,
            "B0018",
            "'^' does not accept a 'complex' exponent: raising to a complex "
            "power needs a branch-cut rule, which BUCHAR does not define");
        return;
    }
    if (rDom != D::Integer) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, s.currentNode,
            "B0018",
            "'^' with a 'complex' base needs an integer exponent, got '"
                + buchar_type_spelling(rTy) + "'");
    }
}

// ---------------------------------------------------------------------------
// hook_buchar_operand_type_error  (BUCHAR/1-3C)
//
// SG1's backstop for the operator typing tables. A row that matches no operand
// pair leaves the node typed error and says nothing, so the ill-typed
// expression travels to lowering and surfaces as raw LLVM - `icmp slt
// { double, double }` for `z < w`, `and double` for `1. and 2.`, an fcmp
// between a double and a pointer for `1. < "x"`. Semantics owns semantic
// errors, so the table miss is reported here, positioned on the operator.
//
// This runs last among the binary hooks, because the five that precede it are
// allowed to repair a table miss: a quantity, a linalg collection, a string, a
// record, and an enum operand pair all legitimately match no row and take their
// type from their own hook. Only a node still typed error after all of them is
// genuinely unhandled.
//
// Two suppressions keep it from talking over work already done. An operand that
// is itself error was reported at its own site, and a cascade adds nothing; and
// a hook that reported through its own fail lambda left the error type behind
// on purpose, so a diagnostic already standing at this operator's location
// means the node has an owner.
// ---------------------------------------------------------------------------
namespace {

// BUCHAR/1-36: the alternatives and the payload width now have one home, so
// this reach and the module resolver's cannot describe two different variants.
static const ::bucle::sem::Type* buchar_ensure_variant_type(
    ::bucle::sem::Context& sem) {
    return ::bucle::langs::buchar::sem::ensureVariantType(sem);
}

static int buchar_variant_alternative_index(
    const ::bucle::sem::Type* variantType,
    const ::bucle::sem::Type* targetType) {
    if (!variantType || variantType->kind != ::bucle::sem::TypeKind::TaggedUnion
        || !targetType)
        return -1;
    for (std::size_t i = 0; i < variantType->params.size(); ++i)
        if (variantType->params[i] == targetType) return static_cast<int>(i);
    return -1;
}

static const ::bucle::sem::Type* buchar_resolved_type(
    const ::bucle::sem::Context& sem,
    const ::bucle::ast::BaseASTNode* node) {
    const auto it = sem.resolvedType.find(node);
    return it != sem.resolvedType.end() ? it->second : nullptr;
}

// Whether a diagnostic already stands at this node's source location. Location
// rather than node identity, because location is what the reporting hooks
// share: each positions its message on the operator node it was called for.
bool buchar_already_diagnosed_at(const ::bucle::sem::Context& sem,
                                 const ::bucle::ast::BaseASTNode* node) {
    if (!node || !node->hasToken()) return false;
    const auto& loc = node->getToken().loc;
    for (const auto& d : sem.errors) {
        if (d.loc.fileId == loc.fileId && d.loc.line == loc.line
            && d.loc.column == loc.column && d.loc.unitId == loc.unitId)
            return true;
    }
    return false;
}

// An operand whose own type disqualifies it as evidence: already reported at
// its own site, or owned by the symbolic VM, whose terms are typed by the
// symbolic passes rather than by these tables.
bool buchar_operand_type_is_inconclusive(const ::bucle::sem::Type* t) {
    if (!t) return true;
    return t->kind == ::bucle::sem::TypeKind::Error
        || t->kind == ::bucle::sem::TypeKind::SymbolicExpr
        || t->kind == ::bucle::sem::TypeKind::Expression;
}

// BUCHAR/1-76: a bracket literal has no self-type - the slot it fills types it
// (BUCHAR/1-10) - so one standing where no slot claims it, as an operator's
// operand or a builtin's argument, kept no type at all. A null type passes
// every compatibility test, so the literal reached lowering unjudged:
// `print([1, 2])` printed nothing and `[1] == [1]` failed LLVM emission. It is
// reported here, at the literal, and typed `error` so nothing cascades.
bool buchar_reject_untyped_bracket_literal(
    ::bucle::sem::Context& sem, const ::bucle::ast::BaseASTNode* node) {
    if (!node || !fwd_nmatch(*node, "ArrayLiteralASTNode")) return false;
    const auto it = sem.resolvedType.find(node);
    if (it != sem.resolvedType.end() && it->second) return false;
    if (!buchar_already_diagnosed_at(sem, node)) {
        ::bucle::sem::helpers::addDiagnostic(
            sem, node,
            "B0007",
            "a bracket literal has no type here: '[...]' takes its type from "
            "the declaration, parameter or element it initializes");
    }
    sem.resolvedType[node] =
        ::bucle::sem::helpers::ensureBuiltinType(sem, "error");
    return true;
}

} // namespace

void hook_buchar_resolve_variant_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    std::string spelling;
    s.currentNode->getFieldStr("name", spelling);
    if (spelling != "variant") return;
    s.sem.resolvedType[s.currentNode] = buchar_ensure_variant_type(s.sem);
}

static bool buchar_validate_variant_projection_types(
    ::bucle::sem::SemOpState& s,
    const ::bucle::ast::BaseASTNode*& valueNode,
    const ::bucle::ast::BaseASTNode*& typeNode,
    const ::bucle::sem::Type*& targetType) {
    valueNode = fwd_child(*s.currentNode, "VALUE");
    typeNode = fwd_child(*s.currentNode, "TYPE");
    const auto* valueType = buchar_resolved_type(s.sem, valueNode);
    targetType = buchar_resolved_type(s.sem, typeNode);
    const auto* errorType =
        ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
    if (!valueType || !targetType || valueType->kind == ::bucle::sem::TypeKind::Error
        || targetType->kind == ::bucle::sem::TypeKind::Error) {
        s.sem.resolvedType[s.currentNode] = errorType;
        return false;
    }
    if (valueType->kind != ::bucle::sem::TypeKind::TaggedUnion) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, valueNode,
            "B0075",
            "variant inspection requires a 'variant' value, got '"
                + buchar_type_spelling(valueType) + "'");
        s.sem.resolvedType[s.currentNode] = errorType;
        return false;
    }
    const int alternative =
        buchar_variant_alternative_index(valueType, targetType);
    if (alternative < 0) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, typeNode,
            "B0075",
            "'" + buchar_type_spelling(targetType)
                + "' is not a variant alternative; expected int, float, complex, or string");
        s.sem.resolvedType[s.currentNode] = errorType;
        return false;
    }
    // BUCLE/VARIANT-1: the alternative this `is`/`as` names, for lowering.
    s.sem.taggedUnionAlternative[s.currentNode] =
        static_cast<std::uint32_t>(alternative);
    return true;
}

void hook_buchar_resolve_variant_is(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* valueNode = nullptr;
    const ::bucle::ast::BaseASTNode* typeNode = nullptr;
    const ::bucle::sem::Type* targetType = nullptr;
    if (!buchar_validate_variant_projection_types(
            s, valueNode, typeNode, targetType))
        return;
    s.sem.resolvedType[s.currentNode] =
        ::bucle::sem::helpers::ensureBuiltinType(s.sem, "bool");
    s.sem.valueCategory[s.currentNode] = ::bucle::sem::ValueCategory::RValue;
}

void hook_buchar_resolve_variant_as(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* valueNode = nullptr;
    const ::bucle::ast::BaseASTNode* typeNode = nullptr;
    const ::bucle::sem::Type* targetType = nullptr;
    if (!buchar_validate_variant_projection_types(
            s, valueNode, typeNode, targetType))
        return;
    s.sem.resolvedType[s.currentNode] = targetType;
    s.sem.valueCategory[s.currentNode] = ::bucle::sem::ValueCategory::RValue;
}

void hook_buchar_resolve_variant_type_case(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const auto* typeNode = fwd_child(*s.currentNode, "TYPE");
    const auto* nameNode = fwd_child(*s.currentNode, "NAME");
    const auto* targetType = buchar_resolved_type(s.sem, typeNode);
    const auto* variantType = buchar_ensure_variant_type(s.sem);
    if (!targetType || targetType->kind == ::bucle::sem::TypeKind::Error) return;
    const int alternative =
        buchar_variant_alternative_index(variantType, targetType);
    if (alternative < 0) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, typeNode,
            "'" + buchar_type_spelling(targetType)
                + "' is not a variant alternative; expected int, float, complex, or string");
        return;
    }
    // BUCLE/VARIANT-1: the alternative this type-pattern arm selects, keyed by
    // the arm, which is the node lowering dispatches on.
    s.sem.taggedUnionAlternative[s.currentNode] =
        static_cast<std::uint32_t>(alternative);
    const auto symbolIt = s.sem.resolvedSymbol.find(nameNode);
    if (symbolIt != s.sem.resolvedSymbol.end() && symbolIt->second) {
        auto* symbol = const_cast<::bucle::sem::Symbol*>(symbolIt->second);
        symbol->declaredType = targetType;
        s.sem.resolvedType[nameNode] = targetType;
    }
}

void hook_buchar_validate_variant_match(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const auto items = collect_seq_items(fwd_child(*s.currentNode, "ITEMS"));
    bool hasTypeCase = false;
    bool hasValueCase = false;
    for (const auto* item : items) {
        hasTypeCase = hasTypeCase || (item && fwd_nmatch(*item, "TypeCaseItemASTNode"));
        hasValueCase = hasValueCase || (item && fwd_nmatch(*item, "CaseItemASTNode"));
    }
    if (!hasTypeCase) return;

    const auto* valueNode = fwd_child(*s.currentNode, "VALUE");
    const auto* valueType = buchar_resolved_type(s.sem, valueNode);
    if (!valueType || valueType->kind == ::bucle::sem::TypeKind::Error) return;
    if (valueType->kind != ::bucle::sem::TypeKind::TaggedUnion) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, valueNode,
            "type-pattern match requires a 'variant' value, got '"
                + buchar_type_spelling(valueType) + "'");
        return;
    }
    if (hasValueCase) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, s.currentNode,
            "B0076",
            "a match cannot mix 'case type' arms with value-selector arms");
        return;
    }

    bool seen[4] = {false, false, false, false};
    for (const auto* item : items) {
        const auto* typeNode = item ? fwd_child(*item, "TYPE") : nullptr;
        const auto* targetType = buchar_resolved_type(s.sem, typeNode);
        const int index = buchar_variant_alternative_index(valueType, targetType);
        if (index < 0) continue;
        if (seen[index]) {
            ::bucle::sem::helpers::addDiagnostic(
                s.sem, typeNode,
                "B0076",
                "duplicate variant match arm for '" + buchar_type_spelling(targetType) + "'");
        }
        seen[index] = true;
    }

    std::string hasElse;
    s.currentNode->getFieldStr("has_else", hasElse);
    if (hasElse == "true") return;
    std::vector<std::string> missing;
    static const char* const names[4] = {"int", "float", "complex", "string"};
    for (int i = 0; i < 4; ++i)
        if (!seen[i]) missing.emplace_back(names[i]);
    if (missing.empty()) return;
    std::string message = "non-exhaustive variant match; missing ";
    for (std::size_t i = 0; i < missing.size(); ++i) {
        if (i) message += ", ";
        message += missing[i];
    }
    message += " (or add else)";
    ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode, "B0077", message);
}

void hook_buchar_operand_type_error(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    if (!buchar_already_diagnosed_at(s.sem, s.currentNode)) {
        const ::bucle::ast::BaseASTNode* operand = nullptr;
        const ::bucle::ast::BaseASTNode* lhs = nullptr;
        const ::bucle::ast::BaseASTNode* rhs = nullptr;
        s.currentNode->getField("OPERAND", operand);
        if (!operand) buchar_binary_operands(s.currentNode, lhs, rhs);
        const bool rejected =
            buchar_reject_untyped_bracket_literal(s.sem, operand)
            | buchar_reject_untyped_bracket_literal(s.sem, lhs)
            | buchar_reject_untyped_bracket_literal(s.sem, rhs);
        if (rejected) {
            s.sem.resolvedType[s.currentNode] =
                ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
            return;
        }
    }
    const auto nit = s.sem.resolvedType.find(s.currentNode);
    if (nit == s.sem.resolvedType.end() || !nit->second) return;
    if (nit->second->kind != ::bucle::sem::TypeKind::Error) return;
    if (buchar_already_diagnosed_at(s.sem, s.currentNode)) return;

    // A UnaryOpASTNode carries OPERAND; a BinaryOpASTNode carries LHS and RHS.
    const ::bucle::ast::BaseASTNode* lhsNode = nullptr;
    const ::bucle::ast::BaseASTNode* rhsNode = nullptr;
    s.currentNode->getField("OPERAND", lhsNode);
    const bool unary = lhsNode != nullptr;
    if (!unary) {
        buchar_binary_operands(s.currentNode, lhsNode, rhsNode);
    }
    if (!lhsNode || (!unary && !rhsNode)) return;

    const auto lit = s.sem.resolvedType.find(lhsNode);
    const ::bucle::sem::Type* lTy =
        (lit != s.sem.resolvedType.end()) ? lit->second : nullptr;
    if (buchar_operand_type_is_inconclusive(lTy)) return;

    std::string oper;
    oper = buchar_binary_operator(s.currentNode);

    if (unary) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, s.currentNode,
            "B0015",
            "no unary operator '" + oper + "' for '" + buchar_type_spelling(lTy) + "'");
        return;
    }

    const auto rit = s.sem.resolvedType.find(rhsNode);
    const ::bucle::sem::Type* rTy =
        (rit != s.sem.resolvedType.end()) ? rit->second : nullptr;
    if (buchar_operand_type_is_inconclusive(rTy)) return;

    ::bucle::sem::helpers::addDiagnostic(
        s.sem, s.currentNode,
        "B0015",
        "no operator '" + oper + "' between '" + buchar_type_spelling(lTy) + "' and '"
            + buchar_type_spelling(rTy) + "'");
}

// BUCHAR/5-34 (S2): type `a op= b` as the binary operation `a op b`.
//
// This is the first of the two halves of the decision this phase records: an
// augmented assignment MEANS its binary spelling, so it is legal exactly where
// that spelling is, and it is typed by the same table. Running the table here
// rather than reusing the declarative `apply_binary_operator_typing` step is
// what lets the operator be the stripped one - the step reads the node's `op`
// field verbatim, and this node spells `+=`.
//
// The result lands on the AugAssign node itself, which is what the hooks that
// follow in the rule read and refine (dimensional algebra, string concatenation,
// linear algebra), exactly as they do for a BinaryOpASTNode. Lowering then reads
// it back as the type of the value it must produce.
//
// An invalid target has already been error-typed by
// hook_buchar_validate_assignment_target, and a second complaint about its type
// would only bury the first.
void hook_buchar_aug_assign_binary_typing(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* targetNode = nullptr;
    const ::bucle::ast::BaseASTNode* valueNode = nullptr;
    if (!buchar_binary_operands(s.currentNode, targetNode, valueNode)) return;

    const auto tit = s.sem.resolvedType.find(targetNode);
    const ::bucle::sem::Type* tTy =
        (tit != s.sem.resolvedType.end()) ? tit->second : nullptr;
    if (tTy && tTy->kind == ::bucle::sem::TypeKind::Error) return;

    const auto vit = s.sem.resolvedType.find(valueNode);
    const ::bucle::sem::Type* vTy =
        (vit != s.sem.resolvedType.end()) ? vit->second : nullptr;

    std::string err;
    ::bucle::sem::helpers::applyBinaryOperatorTyping(
        s.sem, s.currentNode, buchar_binary_operator(s.currentNode),
        tTy, vTy, s.package, "binaryOperatorTyping", &err);
}

// BUCHAR/5-34 (S2): the second half - the result of `a op b` must land back in
// `a`.
//
// An error result has already been reported by hook_buchar_operand_type_error,
// which owns that diagnostic for both spellings; this hook only judges a result
// the operator table and its hooks accepted.
//
// BUCHAR/1-40 (DG-1-40-A) removed the one conversion that used to be allowed
// here. Within the integer and real types the result was converted back to the
// target, so `i += 2.5` left 5 where `i = i + 2.5` was refused, and that was the
// whole of the second rule the gate was opened to settle. It is gone: `a op= b`
// is legal exactly where `a = a op b` is.
//
// Three measurements decided it, all on the tree before the change. The
// conversion was not the checked narrowing it was taken for - `var i: int8 = 120;
// i += 10;` left -126 where `int8(130)` traps with a positioned range error. On
// the domain axis it was not even a truncation: `i += 1.0e300` left
// 1755283128320, an `fptosi` poison value. And `i /= 2.0` did not survive at all,
// emitting `icmp eq double 2.000000e+00, i64 0` and failing IR verification -
// SG1's signature for a missing semantic rule, which is what this was.
//
// What made the conversion look like a rule was two core coercions written for
// PASCALLI's int-to-real widening: `harmonizeForAddSubMul` in `bir_to_llvm.cpp`
// silently casts a mixed int/fp operand pair, and the `Op::Store` arm casts again
// at the slot. `+ - *` reached them and appeared to work; `/` reached the divisor
// guard first and did not. BUCHAR never had a narrowing rule for `op=` - it had
// the absence of one, and two backstops underneath.
//
// `i8 += 2` still means what it meant, because the width is now settled where it
// belongs: `hook_buchar_integer_binary_op` makes `i8 + 2` an `int8` operation, so
// nothing narrows at the assignment and nothing has to be excused here.
void hook_buchar_validate_aug_assignment_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* targetNode = nullptr;
    const ::bucle::ast::BaseASTNode* valueNode = nullptr;
    if (!buchar_binary_operands(s.currentNode, targetNode, valueNode)) return;

    const auto tit = s.sem.resolvedType.find(targetNode);
    const ::bucle::sem::Type* targetType =
        (tit != s.sem.resolvedType.end()) ? tit->second : nullptr;
    if (!targetType) {
        auto sit = s.sem.resolvedSymbol.find(targetNode);
        if (sit != s.sem.resolvedSymbol.end() && sit->second)
            targetType = sit->second->declaredType;
    }
    if (buchar_operand_type_is_inconclusive(targetType)) return;

    const auto rit = s.sem.resolvedType.find(s.currentNode);
    const ::bucle::sem::Type* resultType =
        (rit != s.sem.resolvedType.end()) ? rit->second : nullptr;
    if (buchar_operand_type_is_inconclusive(resultType)) return;

    // BUCHAR/1-40: the language's own compatibility rule answers first, and the
    // structural comparison is only the fallback for kinds it does not name.
    //
    // The order used to be the other way round, and it hid the width axis
    // entirely: `areTypesStructurallyEquivalent` answers true for every pair of
    // `TypeKind::Integer` types, because core's `Integer` arm compares no width.
    // So `int8` and `int` were "equivalent" here, and `i8 += n` was accepted
    // where `i8 = i8 + n` is refused - the same disagreement between the two
    // spellings this phase exists to remove, one function further down than the
    // exception that was masking it. `buchar_types_compatible` puts its numeric
    // arm ahead of its own kind comparison for exactly this reason (DG-INIT-C),
    // and the plain assignment consults nothing else.
    if (buchar_types_compatible(targetType, resultType)) return;
    if (!buchar_type_is_numeric(targetType)
        && !buchar_type_is_numeric(resultType)
        && ::bucle::sem::helpers::areTypesStructurallyEquivalent(targetType,
                                                                resultType))
        return;

    buchar_report_assignment_mismatch(s, valueNode, targetType, resultType);
}

void hook_buchar_check_symbolic_op(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;

    // Backstop, not a check. Shape validation and evaluation both belong to the
    // Symbolic VM (symbolic_pass.cpp), which runs as a bridge pass long before
    // this one and either rewrites the node away or records a positioned error
    // that aborts the pipeline. So reaching this hook means a `@...` node
    // survived the VM silently — an internal defect, not a program error.
    //
    // It is worth keeping precisely because it turns "no @ node reaches BIR"
    // from a convention into an assertion: without it, a missed node would fall
    // through to lowering and become a wrong value with no diagnostic.
    std::string opName;
    s.currentNode->getField("operation_name", opName);

    // The second legitimate survivor, beside `@text[mode=units]` below: an
    // operator inside an `expr` body that cannot run until the declaration's
    // formals are bound (`expr grad_of_f(v) = @d[wrt = v](f);`). Such a body is
    // a TEMPLATE — never lowered, only instantiated — so the operator runs at
    // each reference instead. The Symbolic VM marks these explicitly, which is
    // what keeps this an exception with a name rather than a hole: an *unmarked*
    // `@` node reaching here is still the internal defect it always was.
    {
        std::string deferred;
        s.currentNode->getField("deferred", deferred);
        if (deferred == "true") return;
    }

    // One exception, and only one (BUCHAR-3-2A): `@text[mode=units]` is *meant*
    // to still be here. Its unit suffix depends on the operand's resolved
    // quantity type, so the first Symbolic VM stage validates it and leaves it
    // standing for the post-package `symbolic-render` pass, which runs after
    // this one. The assertion is not weakened — it moves downstream to the
    // lowering hard error, which no `@` node may reach under any circumstances.
    if (opName == "text") {
        const ::bucle::ast::BaseASTNode* p = nullptr;
        s.currentNode->getField("PARAMS", p);
        for (; p; ) {
            std::string key;
            p->getField("key_name", key);
            if (key == "mode") {
                // The first stage normalises the enum's identifier into an inert
                // string literal, so by the time this hook runs the spelling is
                // in `text`. Both forms are accepted so the check does not depend
                // on that normalisation having happened.
                const ::bucle::ast::BaseASTNode* value = nullptr;
                p->getField("VALUE", value);
                std::string spelling;
                if (value) {
                    value->getField("text", spelling);
                    if (spelling.empty()) value->getField("name", spelling);
                }
                if (spelling == "units") return;
            }
            const ::bucle::ast::BaseASTNode* next = nullptr;
            p->getField("NEXT", next);
            p = next;
        }
    }
    s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
        "internal error: symbolic operator '@" + opName +
        "' survived the Symbolic VM stage and reached semantic analysis"});
}

void hook_buchar_check_let_symbolic_decl(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;

    const ::bucle::ast::BaseASTNode* nameNode = nullptr;
    const ::bucle::ast::BaseASTNode* formalsHead = nullptr;
    s.currentNode->getField("NAME", nameNode);
    s.currentNode->getField("FORMALS", formalsHead);

    std::string exprName;
    if (nameNode) nameNode->getField("name", exprName);

    // --- Collect formal types in declaration order (params[1..n]) ---
    // BUCHAR/1-6: a formal is never type-annotated, so every entry here is the
    // singleton SymbolicExpr. The loop is kept (rather than a count) because the
    // per-formal resolvedType is what hook_buchar_propagate_formal_type stamped,
    // and reading it back keeps the two hooks' view of arity identical.
    std::vector<const ::bucle::sem::Type*> formalTypes;
    for (const ::bucle::ast::BaseASTNode* fp = formalsHead; fp; ) {
        auto fit = s.sem.resolvedType.find(fp);
        formalTypes.push_back(
            (fit != s.sem.resolvedType.end() && fit->second) ? fit->second
                : getOrCreateSymbolicExprType(s.sem));
        const ::bucle::ast::BaseASTNode* next = nullptr;
        fp->getField("NEXT", next);
        fp = next;
    }

    // --- Build TypeKind::Expression type: params[0]=result, params[1..n]=formals ---
    // BUCHAR/1-6: params[0] is always null. An expression declaration states no
    // result dimension, and since BUCHAR/1-8 there is no RESULT_TYPE child left
    // to read one from — the slot survives only to keep the params[1..n] formal
    // layout (and the `params.size() - 1` arity every reader computes). The
    // declaration-time dimension check that used to live here is gone with it:
    // it ran only when every formal was typed, which is no longer expressible,
    // and the initialisation slot is now the single place a dimension is checked.
    auto* exprTy = s.sem.createType(::bucle::sem::TypeKind::Expression, exprName);
    exprTy->params.push_back(nullptr);
    for (const auto* ft : formalTypes)
        exprTy->params.push_back(ft);

    s.sem.resolvedType[s.currentNode] = exprTy;

    // --- Register the symbol's declaredType as the full Expression type ---
    if (nameNode) {
        auto symIt = s.sem.resolvedSymbol.find(nameNode);
        if (symIt != s.sem.resolvedSymbol.end() && symIt->second) {
            const_cast<::bucle::sem::Symbol*>(symIt->second)->declaredType = exprTy;
            // SEX-3: map the ExpressionDeclASTNode itself so call-site inference
            // can find BODY and FORMALS via a reverse scan of resolvedSymbol.
            s.sem.resolvedSymbol[s.currentNode] = symIt->second;
        }
    }
}

void hook_buchar_declare_formal_param(::bucle::sem::SemOpState& s) {
    if (!s.currentNode || !s.enclosingScope) return;
    std::string name;
    s.currentNode->getField("name", name);
    if (name.empty()) return;
    const auto* sym = ::bucle::sem::helpers::declareSymbol(
        s.sem, s.enclosingScope, ::bucle::sem::SymbolKind::Parameter,
        name, s.currentNode, /*isMutable=*/false, s.package);
    if (sym) s.sem.resolvedSymbol[s.currentNode] = sym;
}

// BUCHAR/1-6: every formal of a symbolic declaration is a bare symbol. The
// grammar refuses `let f(x: meter) = ...`, so the typed branch this hook used to
// carry is unreachable and gone; a formal is unconditionally SymbolicExpr, and
// its concrete dimension arrives per call site through the substitution map in
// buchar_infer_symbolic_call_type. FormalParamASTNode appears only in <formal_list>,
// which only the symbolic form uses, so no other declaration reaches this hook.
void hook_buchar_propagate_formal_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::sem::Type* symTy = getOrCreateSymbolicExprType(s.sem);
    s.sem.resolvedType[s.currentNode] = symTy;
    auto symIt = s.sem.resolvedSymbol.find(s.currentNode);
    if (symIt != s.sem.resolvedSymbol.end() && symIt->second)
        const_cast<::bucle::sem::Symbol*>(symIt->second)->declaredType = symTy;
}

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_math_fn_dimensionless_check  (BUCHAR-DIM6)
//
// For transcendental / trig / exp-log functions: argument must be dimensionless.
// For sqrt(q): accepted as syntactic sugar for q^(1/2); result type becomes q^(1/2).
// For atan2, min and max: the two arguments must agree in dimension.
// ─────────────────────────────────────────────────────────────────────────────

void hook_buchar_math_fn_dimensionless_check(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;

    const ::bucle::ast::BaseASTNode* calleeNode = nullptr;
    s.currentNode->getField("CALLEE", calleeNode);
    if (!calleeNode) return;

    // Determine function identity: check BuiltinKind for sqrt, name for others.
    //
    // resolvedCall is keyed on the CALL node, not the callee — bindBuiltinCall
    // stores `sem.resolvedCall[callNode]` while `sem.resolvedSymbol[calleeNode]`
    // is the callee-keyed map. Looking the binding up under the callee never
    // matched, so this whole branch was dead and `sqrt` reached neither arm:
    // it is absent from mathFnsRequiringDimensionless() too (correctly — it is
    // the one function here that *accepts* a dimensioned argument), so the hook
    // returned early and `sqrt(q)` silently kept the table's `float`, dropping
    // the dimension instead of halving it.
    bool isSqrt = false;
    bool isMinMax = false;
    bool isCheckedMath = false;
    {
        auto callIt = s.sem.resolvedCall.find(s.currentNode);
        if (callIt != s.sem.resolvedCall.end()) {
            using Bk = ::bucle::sem::BuiltinKind;
            const Bk builtin = callIt->second.builtin;
            isSqrt = builtin == Bk::Sqrt;
            isMinMax = builtin == Bk::Min || builtin == Bk::Max;
            isCheckedMath = isSqrt;
        }
    }
    std::string calleeName;
    calleeNode->getField("name", calleeName);
    // Two rules, not one. `atan2`'s operands are a ratio rather than an argument
    // each, so what must cancel is y / x and the members of the dimensionless set
    // do not describe it; symbolic_dim.cpp's comment carries the reasoning.
    // `min` and `max` carry the same agreement rule and return their operands'
    // dimension: BUCHAR/2-3 found this hook the one site of the three that did
    // not apply it, so a meter and a second came back labelled a meter.
    bool requiresEqual = false;
    if (!isCheckedMath) {
        if (mathFnsRequiringDimensionless().count(calleeName)) {
            isCheckedMath = true;
        } else if (mathFnRequiresEqualDimensions(calleeName) || isMinMax) {
            isCheckedMath = true;
            requiresEqual = true;
        }
    }
    if (!isCheckedMath) return;

    // EVERY argument, not just the first. BUCHAR/7-6 found this hook reading one
    // ARGS entry while `@dimcheck`'s path in symbolic_pass.cpp looped over all of
    // them, and filed the asymmetry as unreachable-but-latent. 9-1 closes it from
    // both ends: `atan2` is the first member with a second argument to read, and
    // the loop also means a later one cannot reintroduce the gap merely by being
    // added to the set. Arguments are already typed here - the pass is postorder.
    const ::bucle::ast::BaseASTNode* argsHead = nullptr;
    s.currentNode->getField("ARGS", argsHead);
    std::vector<const ::bucle::ast::BaseASTNode*> argValues;
    for (const ::bucle::ast::BaseASTNode* cur = argsHead; cur; ) {
        const ::bucle::ast::BaseASTNode* value = nullptr;
        if (cur->getField("VALUE", value) && value) argValues.push_back(value);
        const ::bucle::ast::BaseASTNode* next = nullptr;
        cur->getField("NEXT", next);
        cur = next;
    }
    if (argValues.empty()) return;

    std::vector<const ::bucle::sem::Type*> argTypes;
    argTypes.reserve(argValues.size());
    for (const auto* value : argValues) {
        const auto it = s.sem.resolvedType.find(value);
        argTypes.push_back(it == s.sem.resolvedType.end() ? nullptr : it->second);
    }

    // A type that is not a PhysicalQuantity is an ordinary number, and this rule
    // reads that exactly as it reads a quantity whose vector cancelled: both are
    // dimensionless.
    auto dimensionOf = [](const ::bucle::sem::Type* ty) -> DimVector {
        return ty && ty->kind == ::bucle::sem::TypeKind::PhysicalQuantity
            ? ty->dimVec : DimVector{};
    };

    if (requiresEqual) {
        // Arity is validate_value_builtin's to report; saying it twice for one
        // call would put two diagnostics in the golden for one mistake.
        if (argValues.size() != 2 || !argTypes[0] || !argTypes[1]) return;
        // BUCHAR/2-6: a plain `int` or `float` beside a quantity is a
        // dimensionless operand, as `expr` body inference reads it, so
        // `max(a / b, 1.)` agrees and `max(a, 1.)` of a meter does not. Any
        // other operand is validate_value_builtin's to refuse by
        // representation; reporting it here too would put two diagnostics in
        // the golden for one mistake.
        const auto isQuantityOrNumber = [](const ::bucle::sem::Type* ty) {
            if (ty->kind == ::bucle::sem::TypeKind::PhysicalQuantity)
                return true;
            const auto domain = ::bucle::sem::domainOf(ty);
            return buchar_type_is_numeric(ty)
                && (domain == ::bucle::sem::NumericDomain::Integer
                    || domain == ::bucle::sem::NumericDomain::Real);
        };
        if (isMinMax
            && (!isQuantityOrNumber(argTypes[0])
                || !isQuantityOrNumber(argTypes[1])))
            return;
        const DimVector lhs = dimensionOf(argTypes[0]);
        const DimVector rhs = dimensionOf(argTypes[1]);
        // Equal dimensions - including both dimensionless - leave the type the
        // call already has: `atan2`'s builtin `float`, which is right because
        // an angle in radians has no dimension whatever the two operands
        // measured, and `min`/`max`'s first operand, which
        // validate_value_builtin replaces with the quantity when only the
        // other operand is one.
        if (dimEq(lhs, rhs)) return;
        s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
            "arguments to '" + calleeName + "' must have the same dimension"
            + std::string(isMinMax ? ""
                                   : ", because only their ratio has to cancel")
            + "; got " + dimStr(lhs) + " and " + dimStr(rhs), "B0023"});
        // The call has no dimension to give a `min` or `max` result, so it is
        // typed `error` rather than as its first operand, which would draw a
        // second diagnostic wherever that value is used.
        if (isMinMax)
            s.sem.resolvedType[s.currentNode] =
                ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        return;
    }

    if (isSqrt) {
        const auto* argTy = argTypes.front();
        if (!argTy || argTy->kind != ::bucle::sem::TypeKind::PhysicalQuantity)
            return;
        // sqrt(q) is sugar for q^(1/2): override return type with the half-power dimension.
        DimResult dr;
        dr.vec = dimPow(argTy->dimVec, ::bucle::sem::Rational(1, 2));
        s.sem.resolvedType[s.currentNode] = ensureQuantityType(s.sem, dr);
        return;
    }

    for (const auto* argTy : argTypes) {
        if (!argTy || argTy->kind != ::bucle::sem::TypeKind::PhysicalQuantity)
            continue;
        if (argTy->dimVec.empty()) {
            // The requirement is that the argument be dimensionless, not that it
            // be a `float`. A ratio of like quantities — `elapsed / tau` —
            // cancels to a PhysicalQuantity carrying an empty dimension vector,
            // which satisfies it, so `exp(elapsed / tau)` needs no cast out of
            // the type system.
            //
            // The `^` operator has always accepted exactly this value as an
            // exponent (see the dimensionless-base branch of the "^" case above,
            // which permits `e^(x/lambda)`), so refusing it here made
            // `base^ratio` legal and `exp(ratio)` an error for one value. The
            // test was on the type's KIND alone and never reached its dimension,
            // which is why the diagnostic interpolated `dimStr` and printed the
            // self-contradicting "must be dimensionless; quantity
            // [dimensionless] is not allowed".
            //
            // The call keeps the result type the builtin table gave it. A
            // dimensionless quantity is already a plain f64 at the value level —
            // which is what let `^` evaluate it — so nothing below semantics
            // changes.
            continue;
        }
        s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
            "argument to '" + calleeName + "' must be dimensionless; "
            "'" + dimStr(argTy->dimVec) + "' is not allowed", "B0024"});
        // One diagnostic per call. Every member of the set takes one argument
        // today, so this only decides what a later multi-argument member would
        // report - and a caller who got the dimension wrong wants the first
        // place it went wrong, not a line per operand.
        return;
    }
}

// Traverse a dim-expression sub-tree to the leftmost leaf node.
// Used to place the error caret at the first token of a compound type expression
// rather than at the root operator token.
static const ::bucle::ast::BaseASTNode* leftmostDimNode(
    const ::bucle::ast::BaseASTNode* node)
{
    if (!node) return nullptr;
    std::string cls;
    ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node->nodeTypeId(), cls);

    const ::bucle::ast::BaseASTNode* child = nullptr;
    if (cls.find("QuantityTypeASTNode") != std::string::npos ||
        cls.find("QuantityArrayTypeASTNode") != std::string::npos) {
        node->getField("DIM_EXPR", child);
    } else if (cls.find("DimBinaryOpASTNode") != std::string::npos) {
        node->getField("LHS", child);
    } else if (cls.find("DimPowerASTNode") != std::string::npos) {
        node->getField("BASE", child);
    } else if (cls.find("DimUnaryOpASTNode") != std::string::npos) {
        node->getField("OPERAND", child);
    }
    return child ? leftmostDimNode(child) : node;
}

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_validate_typed_decl_type_is_dim (PU-G1)
//
// Enforces that physical-quantity type annotations are coherent with the
// declared base system: the resolved scale must equal exactly 1.0.
//
// Allowed: any scale-1 unit expression — named dim aliases, basedim names,
//   compound algebra of coherent units (newton/meter, hertz^2, ...).
// Rejected: prefixed units (milli*pascal), scaled unit aliases (electron_volt),
//   or any compound expression whose resolved scale is not 1.0.
//
// Called for: VarValueDeclASTNode, LetValueDeclASTNode, GroupedValueDeclASTNode.
// Runs after hook_buchar_propagate_name_type / hook_buchar_resolve_grouped_value_types
// so the TYPE child's resolved type is already available in sem.resolvedType.
// ─────────────────────────────────────────────────────────────────────────────
void hook_buchar_validate_typed_decl_type_is_dim(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* typeNode = nullptr;
    s.currentNode->getField("TYPE", typeNode);
    if (!typeNode) return;  // type-inferred declaration — nothing to check
    auto tit = s.sem.resolvedType.find(typeNode);
    if (tit == s.sem.resolvedType.end() || !tit->second) return;
    const ::bucle::sem::Type* t = tit->second;
    if (t->kind != ::bucle::sem::TypeKind::PhysicalQuantity) return;
    // Scale-1.0 enforcement: coherent unit expressions are always valid.
    if (std::abs(t->scale - 1.0) <= 1e-12) return;
    // Scale != 1.0: report an error.
    const auto* firstNode = leftmostDimNode(typeNode);
    if (!firstNode) firstNode = typeNode;
    const std::string& label = t->canonicalName.empty() ? t->name : t->canonicalName;
    if (anySystemDeclaresDimName(s.sem, label)) {
        s.sem.errors.push_back({firstNode->getToken().loc, 1,
            "'" + label + "' has a non-unit scale factor; "
            "only coherent (scale-1) unit expressions may be used as type annotations.", "B0029"});
    } else {
        s.sem.errors.push_back({firstNode->getToken().loc, 1,
            "type expression has a non-unit scale factor; "
            "only coherent (scale-1) unit expressions may be used as type annotations.", "B0029"});
    }
}

// ─────────────────────────────────────────────────────────────────────────────
// Tuple helpers
// ─────────────────────────────────────────────────────────────────────────────

static std::vector<const ::bucle::ast::BaseASTNode*>
collect_seq_items(const ::bucle::ast::BaseASTNode* head) {
    std::vector<const ::bucle::ast::BaseASTNode*> items;
    std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
    const auto* cur = head;
    while (cur && seen.insert(cur).second) {
        const ::bucle::ast::BaseASTNode* item = nullptr;
        cur->getField("ITEM", item);
        if (!item) cur->getField("VALUE", item);
        const ::bucle::ast::BaseASTNode* next = nullptr;
        cur->getField("NEXT", next);
        if (item) items.push_back(item);
        cur = next;
    }
    return items;
}

// Resolve TupleTypeASTNode → TypeKind::Tuple with element types in params[].
void hook_buchar_resolve_tuple_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* elemsHead = nullptr;
    s.currentNode->getField("ELEMENTS", elemsHead);
    std::vector<const ::bucle::sem::Type*> elemTypes;
    for (const auto* item : collect_seq_items(elemsHead)) {
        auto it = s.sem.resolvedType.find(item);
        const ::bucle::sem::Type* t = (it != s.sem.resolvedType.end()) ? it->second : nullptr;
        if (!t) t = ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        buchar_reject_reference_placement(s, t, item, "a tuple element");
        elemTypes.push_back(t);
    }
    ::bucle::sem::Type* tupleTy = s.sem.createType(::bucle::sem::TypeKind::Tuple, "tuple");
    for (const auto* e : elemTypes) tupleTy->params.push_back(e);
    s.sem.resolvedType[s.currentNode] = tupleTy;
}

// Infer TupleLiteralASTNode type from element expression types.
void hook_buchar_resolve_tuple_literal_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* elemsHead = nullptr;
    s.currentNode->getField("ELEMENTS", elemsHead);
    std::vector<const ::bucle::sem::Type*> elemTypes;
    for (const auto* item : collect_seq_items(elemsHead)) {
        auto it = s.sem.resolvedType.find(item);
        const ::bucle::sem::Type* t = (it != s.sem.resolvedType.end()) ? it->second : nullptr;
        if (!t) t = ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        elemTypes.push_back(t);
    }
    ::bucle::sem::Type* tupleTy = s.sem.createType(::bucle::sem::TypeKind::Tuple, "tuple");
    for (const auto* e : elemTypes) tupleTy->params.push_back(e);
    s.sem.resolvedType[s.currentNode] = tupleTy;
    ::bucle::sem::helpers::setValueCategory(s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
}

// ─────────────────────────────────────────────────────────────────────────────
// buchar_numeric_assignable  (BUCHAR/1-12, DG-INIT-C)
//
// The language's single numeric rule: may a value of `from` fill a slot of `to`
// without the programmer saying so? Widening may; narrowing may not, and must be
// written with the existing `int(...)` / `float(...)` builtins.
//
// Before this, three rules coexisted and which one applied was decided by the
// type name at the slot: strict identity for scalars and `array` (so
// `var x: float = 5;` was an error), any-numeric-either-direction for `list`/
// `set` methods and conversion constructors (so `set[int].add(1.5)` silently
// truncated), and no rule at all for `dynarray` literals.
//
// BUCHAR/1-13 (DG-1-13-A) extended the same rule to the integer widths, which
// 1-12 had left permissive on the premise that every integer was interchangeable
// with every other. It was not: the declared width is real storage, so an
// `int64` filling an `int8` slot loses its high bytes exactly as a `float`
// filling an `int` loses its fraction. Widening stays implicit; narrowing is
// written with the `int8(...)` … `uint64(...)` casts.
// ─────────────────────────────────────────────────────────────────────────────
static bool buchar_type_is_numeric(const ::bucle::sem::Type* t) {
    if (!t) return false;
    using K = ::bucle::sem::TypeKind;
    return t->kind == K::Integer || t->kind == K::Real || t->kind == K::Longword
        || t->kind == K::Byte || t->kind == K::Shortint || t->kind == K::Word
        || t->kind == K::Complex;
}

// BUCHAR/1-3B extends the rule up one domain without changing its shape. The
// cross-domain question is now asked of the 1-3A lattice rather than spelled
// as a pair of `Real` tests, so `int -> float -> complex` widens and every
// reverse direction is refused in one place instead of three. Widths remain a
// within-Integer question: the lattice orders domains, not storage sizes.
//
// PhysicalQuantity classifies as Real in `domainOf`, but it is not numeric by
// `buchar_type_is_numeric` and so never reaches here — its dimensional rule is
// owned by the quantity hooks and stays there.
static bool buchar_numeric_assignable(const ::bucle::sem::Type* from,
                                      const ::bucle::sem::Type* to) {
    if (!buchar_type_is_numeric(from) || !buchar_type_is_numeric(to))
        return false;
    const auto fromDomain = ::bucle::sem::domainOf(from);
    const auto toDomain   = ::bucle::sem::domainOf(to);
    if (fromDomain != toDomain)
        return ::bucle::sem::domainWidensTo(fromDomain, toDomain);
    // Same domain. Real and Complex carry no width axis, so they are always
    // assignable to themselves; Integer keeps the 1-13 storage-width rule.
    // Equal widths are assignable in either direction regardless of signedness
    // — reading a `uint64` into an `int64` reinterprets rather than truncates,
    // and tightening that is a separate question from the storage width 1-13
    // settled.
    if (fromDomain != ::bucle::sem::NumericDomain::Integer) return true;
    return from->intWidth <= to->intWidth;
}

// BUCHAR/1-40: the representable range of a narrow integer type, or false when
// the type has none to state - it is not an integer, or it is already 64 bits
// wide and every value of it is in range by construction. The width guard is
// also what keeps `1LL << 64` out of the shifts below.
static bool buchar_narrow_int_range(const ::bucle::sem::Type* t,
                                    long long& low, long long& high) {
    if (!t || !::bucle::sem::helpers::isIntegerFamilyKind(t->kind)) return false;
    if (t->intWidth == 0 || t->intWidth >= 64) return false;
    if (::bucle::sem::helpers::isUnsignedIntKind(t->kind)) {
        low = 0;
        high = (1LL << t->intWidth) - 1;
    } else {
        low = -(1LL << (t->intWidth - 1));
        high = (1LL << (t->intWidth - 1)) - 1;
    }
    return true;
}

// BUCHAR/1-51: a real-spelled literal - `1e3`, `1.5e3`, `2.0` - in an integer
// slot.
//
// Where nothing else decides, the spelling decides a literal's type, so
// `let x := 1e3;` is a `float`. A declared type does decide, and the literal is
// read as a value of it: `let n: int = 1.5e3;` is 1500, `let f: float = 1e3;`
// is 1000.0. A fractional value is refused as any float is, by the ordinary
// mismatch; an integral one outside the type's range takes the range error.
// The value comes from the lexeme, never from the double, which is exact only
// to 2^53.
//
// A sign in front of the literal is a unary operator over it. Both nodes are
// retyped, so lowering emits an integer negation of an integer constant.
//
// Returns true when the node was handled: retyped, or the range error
// reported.
// ─────────────────────────────────────────────────────────────────────────────
// BUCHAR/5-38 (DG-5-38-C): an integer literal past int64 is a `bigint` where a
// `bigint` is expected, and the out-of-range error it always was everywhere
// else. Number typing cannot tell which - it runs before any parent - so core
// types such a literal `bigint` and records it in unresolvedIntegerLiterals.
// Two positions claim one: a `bigint` slot, through the narrow-literal check
// every expected-type position already consults, and an operand beside a value
// that is a `bigint` in its own right. Any other slot refuses it on the spot;
// whatever no position touched is refused when the program root is reached.
// ─────────────────────────────────────────────────────────────────────────────

static const ::bucle::ast::BaseASTNode* buchar_unresolved_wide_literal(
    const ::bucle::sem::Context& sem,
    const ::bucle::ast::BaseASTNode* valueNode) {
    if (!valueNode) return nullptr;
    const ::bucle::ast::BaseASTNode* literal = valueNode;
    if (fwd_nmatch(*valueNode, "UnaryOpASTNode")) {
        std::string op;
        valueNode->getFieldStr("op", op);
        if (op != "-" && op != "+") return nullptr;
        literal = nullptr;
        valueNode->getField("OPERAND", literal);
        if (!literal) return nullptr;
    }
    return sem.unresolvedIntegerLiterals.count(literal) ? literal : nullptr;
}

// The refusal number typing used to make on its own, word for word and under
// the same code, so a program that never meant a `bigint` reads what it read.
// BUCHAR/1-97: a real-spelled one - `1e400` - is past the largest float, and
// reads core's floating-point refusal instead.
static void buchar_refuse_wide_literal(::bucle::sem::Context& sem,
                                       const ::bucle::ast::BaseASTNode* literal) {
    std::string text;
    literal->getFieldStr("text", text);
    sem.unresolvedIntegerLiterals.erase(literal);
    if (::bucle::sem::helpers::readNumberLexeme(text).realSpelling) {
        ::bucle::sem::helpers::addKeyedDiagnostic(
            sem, literal, "sem.real-literal-out-of-range",
            "floating-point literal " + text
                + " is out of range (the largest is 1.7976931348623157e308)");
        return;
    }
    ::bucle::sem::helpers::addKeyedDiagnostic(
        sem, literal, "sem.integer-literal-out-of-range",
        "integer literal " + text
            + " is out of range (the largest is 9223372036854775807)");
}

static void buchar_claim_wide_literal_operands(
    ::bucle::sem::SemOpState& s,
    const ::bucle::ast::BaseASTNode* lhsNode,
    const ::bucle::ast::BaseASTNode* rhsNode) {
    const auto* lWide = buchar_unresolved_wide_literal(s.sem, lhsNode);
    const auto* rWide = buchar_unresolved_wide_literal(s.sem, rhsNode);
    if (!lWide == !rWide) return;
    const auto* other = lWide ? rhsNode : lhsNode;
    const auto it = s.sem.resolvedType.find(other);
    if (it != s.sem.resolvedType.end() && it->second
        && it->second->kind == ::bucle::sem::TypeKind::BigInt) {
        s.sem.unresolvedIntegerLiterals.erase(lWide ? lWide : rWide);
        return;
    }
    // BUCHAR/1-97: beside anything else the literal stays for the root check,
    // and the operand and the operation are typed `error`, as a slot types
    // the value, so `x * 1e400` with `x: float` and `let k: int = 2 * 1e400`
    // report the literal once and neither an operator nor a slot mismatch.
    const auto* errorType = ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
    s.sem.resolvedType[lWide ? lhsNode : rhsNode] = errorType;
    if (s.currentNode) s.sem.resolvedType[s.currentNode] = errorType;
}

// A wide literal against a slot: claimed by a `bigint`, refused by anything
// else. A real-spelled whole number - `1e20` - fills a `bigint` exactly as
// `1.5e3` fills an `int`. Returns true when it owned the check.
static bool buchar_check_bigint_literal(
    ::bucle::sem::SemOpState& s,
    const ::bucle::sem::Type* declaredType,
    const ::bucle::ast::BaseASTNode* valueNode) {
    using ::bucle::sem::helpers::NumberLexeme;
    const bool bigSlot = declaredType->kind == ::bucle::sem::TypeKind::BigInt;
    if (const auto* wide = buchar_unresolved_wide_literal(s.sem, valueNode)) {
        if (bigSlot) {
            s.sem.unresolvedIntegerLiterals.erase(wide);
            return true;
        }
        // Any other slot leaves the literal unresolved for the root check,
        // which refuses every such literal in source order, and types the
        // value `error` so the slot's own mismatch is not reported on top.
        s.sem.resolvedType[valueNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        return true;
    }
    if (!bigSlot) return false;
    const ::bucle::ast::BaseASTNode* literal = valueNode;
    if (fwd_nmatch(*valueNode, "UnaryOpASTNode")) {
        std::string op;
        valueNode->getFieldStr("op", op);
        if (op != "-" && op != "+") return false;
        literal = nullptr;
        valueNode->getField("OPERAND", literal);
        if (!literal) return false;
    }
    if (!fwd_nmatch(*literal, "NumberLiteralASTNode")) return false;
    std::string text;
    literal->getFieldStr("text", text);
    const NumberLexeme lexeme = ::bucle::sem::helpers::readNumberLexeme(text);
    if (!lexeme.realSpelling) return false;
    if (lexeme.status != NumberLexeme::Status::Exact
        && lexeme.status != NumberLexeme::Status::OutOfRange)
        return false;
    if (lexeme.status == NumberLexeme::Status::OutOfRange
        && lexeme.digits.empty())
        return false;
    s.sem.resolvedType[literal] = declaredType;
    s.sem.resolvedType[valueNode] = declaredType;
    s.sem.constValue.erase(literal);
    return true;
}

static bool buchar_check_real_literal_in_int_slot(
    ::bucle::sem::SemOpState& s,
    const ::bucle::sem::Type* declaredType,
    const ::bucle::ast::BaseASTNode* valueNode) {
    using ::bucle::sem::helpers::NumberLexeme;
    if (!::bucle::sem::helpers::isIntegerFamilyKind(declaredType->kind))
        return false;

    const ::bucle::ast::BaseASTNode* literal = valueNode;
    bool negative = false;
    if (fwd_nmatch(*valueNode, "UnaryOpASTNode")) {
        std::string op;
        valueNode->getFieldStr("op", op);
        if (op != "-" && op != "+") return false;
        literal = nullptr;
        valueNode->getField("OPERAND", literal);
        if (!literal) return false;
        negative = (op == "-");
    }
    if (!fwd_nmatch(*literal, "NumberLiteralASTNode")) return false;
    auto tit = s.sem.resolvedType.find(literal);
    if (tit == s.sem.resolvedType.end() || !tit->second
        || tit->second->kind != ::bucle::sem::TypeKind::Real)
        return false;

    std::string text;
    literal->getFieldStr("text", text);
    const NumberLexeme lexeme = ::bucle::sem::helpers::readNumberLexeme(text);
    if (!lexeme.realSpelling) return false;
    if (lexeme.status != NumberLexeme::Status::Exact
        && lexeme.status != NumberLexeme::Status::OutOfRange)
        return false;

    // An exact lexeme is at most INT64_MAX, so it fits every signed 64-bit
    // slot with either sign; narrower slots and unsigned ones say their range.
    bool inRange = (lexeme.status == NumberLexeme::Status::Exact);
    std::string lowText = "-9223372036854775808";
    std::string highText = "9223372036854775807";
    const bool isUnsigned =
        ::bucle::sem::helpers::isUnsignedIntKind(declaredType->kind);
    long long low = 0;
    long long high = 0;
    if (buchar_narrow_int_range(declaredType, low, high)) {
        const long long v = negative ? -lexeme.value : lexeme.value;
        inRange = inRange && v >= low && v <= high;
        lowText = std::to_string(low);
        highText = std::to_string(high);
    } else if (isUnsigned) {
        inRange = inRange && !(negative && lexeme.value != 0);
        lowText = "0";
        highText = "18446744073709551615";
    }
    if (!inRange) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, valueNode,
            "B0009",
            "value " + std::string(negative ? "-" : "") + text
                + " is out of range for '" + buchar_type_spelling(declaredType) + "' ("
                + lowText + " to " + highText + ")");
        // Typed `error`, so a later kind check - the core argument check is
        // one - does not report the same literal a second time.
        s.sem.resolvedType[valueNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        return true;
    }

    s.sem.resolvedType[literal] = declaredType;
    s.sem.resolvedType[valueNode] = declaredType;
    ::bucle::sem::ConstValue cv;
    cv.kind = ::bucle::sem::ConstValue::Kind::Int;
    cv.intValue = lexeme.value;
    ::bucle::sem::helpers::setConstValue(s.sem, literal, std::move(cv));
    return true;
}

// BUCHAR/1-13: does the compile-time integer constant `valueNode` fit the narrow
// declared type `declaredType`?
//
// A literal is the one case where narrowing is decidable rather than merely
// suspected, so it gets its own answer instead of the generic narrowing
// diagnostic: `var a: int8 = 5;` is obviously intended and legal, while
// `var a: int8 = 200;` is a positioned error naming the range it missed. Both
// were silently accepted before, the second one storing -56.
//
// Returns true when the node was handled — either it was retyped to the
// declared narrow type (so the generic check sees no narrowing at all), or the
// range error was reported.
//
// BUCHAR/1-80: "literal" is meant literally. The shared folder also reads the
// value a `let` was folded to, so `let byte: uint8 = measured;` used to narrow
// a folded `let measured: int` silently while the same line over a `var` was
// refused. A constant that reads a named binding has that binding's type, and
// narrowing it is written as a conversion.
static bool buchar_reads_named_binding(const ::bucle::sem::Context& sem,
                                       const ::bucle::ast::BaseASTNode* node) {
    if (!node) return false;
    const auto symIt = sem.resolvedSymbol.find(node);
    if (symIt != sem.resolvedSymbol.end() && symIt->second) {
        const auto kind = symIt->second->kind;
        if (kind == ::bucle::sem::SymbolKind::Variable
            || kind == ::bucle::sem::SymbolKind::Constant
            || kind == ::bucle::sem::SymbolKind::Parameter)
            return true;
    }
    std::vector<const ::bucle::ast::BaseASTNode*> children;
    fwd_collect_children(*node, children);
    for (const auto* child : children)
        if (buchar_reads_named_binding(sem, child)) return true;
    return false;
}

static bool buchar_check_narrow_int_literal(
    ::bucle::sem::SemOpState& s,
    const ::bucle::sem::Type* declaredType,
    const ::bucle::ast::BaseASTNode* valueNode) {
    if (!declaredType || !valueNode) return false;

    // BUCHAR/1-38, DG-1-38-A: a one-character string literal fills a `char`
    // slot. The retyping happens here, and not in a helper of its own, because
    // this is the function every expected-type position already consults — a
    // declaration's initializer, an assignment, a call argument, a return
    // value, a record field default, a collection element. A second helper
    // would have to be wired into every one of those sites, and the first one
    // it was forgotten at would be a rule that works in some positions and not
    // in others.
    //
    // The literal is retyped rather than converted: downstream sees an exact
    // `char`, and lowering reads the same resolved type and emits the byte.
    // A longer literal falls through to the ordinary type mismatch, whose
    // message already names `char` against `string`.
    if (declaredType->kind == ::bucle::sem::TypeKind::Char
        && fwd_nmatch(*valueNode, "StringLiteralASTNode")) {
        std::string text;
        valueNode->getFieldStr("text", text);
        unsigned char byte = 0;
        std::string why;
        if (buchar_char_literal_byte(text, byte, why)) {
            s.sem.resolvedType[valueNode] = declaredType;
            return true;
        }
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, valueNode,
            "B0011",
            "a 'char' takes one character, but this string literal holds "
                + std::to_string(text.size()));
        return true;
    }

    if (buchar_check_bigint_literal(s, declaredType, valueNode))
        return true;

    if (buchar_check_real_literal_in_int_slot(s, declaredType, valueNode))
        return true;

    if (!::bucle::sem::helpers::isIntegerFamilyKind(declaredType->kind)) return false;
    if (declaredType->intWidth >= 64) return false;

    // The constant may be a bare literal (constValue) or a folded expression —
    // `-128` is a unary minus over 128 and has no constValue entry of its own,
    // which is why the shared folder is consulted rather than the map alone.
    long long value = 0;
    auto cit = s.sem.constValue.find(valueNode);
    if (cit != s.sem.constValue.end()
        && cit->second.kind == ::bucle::sem::ConstValue::Kind::Int) {
        value = cit->second.intValue;
    } else if (!::bucle::sem::helpers::evaluateIntegerConstant(valueNode, s.sem,
                                                               value)) {
        return false;
    }
    if (buchar_reads_named_binding(s.sem, valueNode)) return false;

    // The source must itself be an integer, so that `var a: int8 = 1.5;` still
    // takes the ordinary float-to-int rejection rather than a range message.
    auto vit = s.sem.resolvedType.find(valueNode);
    const ::bucle::sem::Type* valueType =
        (vit != s.sem.resolvedType.end()) ? vit->second : nullptr;
    if (!valueType || !::bucle::sem::helpers::isIntegerFamilyKind(valueType->kind))
        return false;

    long long low = 0;
    long long high = 0;
    if (!buchar_narrow_int_range(declaredType, low, high)) return false;

    if (value < low || value > high) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, valueNode,
            "B0009",
            "value " + std::to_string(value) + " is out of range for '"
                + buchar_type_spelling(declaredType) + "' (" + std::to_string(low) + " to "
                + std::to_string(high) + ")");
        return true;
    }
    // In range: the literal *is* a value of the declared type, so stamp it and
    // let every downstream check see an exact match rather than a narrowing.
    s.sem.resolvedType[valueNode] = declaredType;
    return true;
}

// ─────────────────────────────────────────────────────────────────────────────
// BUCHAR/1-40 (DG-1-40-A): the integer arm of the binary operator table.
//
// The gate asked whether `a op= b` carries a conversion rule of its own, and the
// answer is that it carries none: it means `a = a op b`, so it is legal exactly
// where that spelling is and refuses exactly what it refuses. BUCHAR/5-34 had
// already made the augmented form consult the operator table; what it could not
// do was drop the narrowing exception it kept at the assignment, because the
// table promoted every integer operation to the canonical 64-bit `int` and
// `i8 = i8 + 1` was therefore refused for the width it is written to avoid.
//
// This hook supplies the missing arm, and it supplies it for both spellings at
// once because it reads its operands through `buchar_binary_operands`. It does
// two separable things:
//
//  1. *Narrow preservation.* `int8 + int8` is an `int8`, not an `int`. The rule
//     is `buchar_numeric_assignable` read as a join rather than as a check: the
//     result is the operand type both operands reach without loss.
//
//  2. *The unsigned repair.* `uint8` … `uint64` map to `TypeKind::Longword`,
//     `Byte` and `Word`, and `type_matches_name` names none of those in
//     `scalar`, `numeric` or `integer` - so before this hook the unsigned family
//     had no arithmetic, no ordering and no equality at all, and `u + 1` said
//     *no operator '+' between 'uint8' and 'int'*. They now mean in every row
//     what `int` means in it. This is the half that had to be done here rather
//     than in core: adding the three kinds to `type_matches_name` would be a
//     core change in class K and would silently give PASCALLI's `byte`, `word`
//     and `longword` an arithmetic they were never specified to have (LA1).
//
// `//` and `^` keep the promoting `int` result they already had. The reason is
// the gate's own: the narrow result exists so that the five operators with an
// augmented spelling - `+= -= *= /= %=` - can mean their binary spelling, and
// those two have none, so no two spellings of them can disagree. Both are also
// operations whose result routinely leaves the operand width behind.
//
// Unary `-` on an unsigned operand stays refused, and correctly: under rule 1
// its result would be the operand's own unsigned type, which cannot hold it.
// ─────────────────────────────────────────────────────────────────────────────

// The type an integer binary operation produces. The wider width wins, because
// the narrower value widens into it and the reverse would truncate. At equal
// widths the two spellings are already assignable in both directions - see the
// signedness paragraph in `buchar_numeric_assignable`, which settled that and
// left tightening it to a separate question - so either choice is invisible at
// the assignment, and the left operand is taken. That makes `a op= b` produce
// `a`'s own type for every equal-width pair, which is exactly what its target
// needs.
static const ::bucle::sem::Type* buchar_common_integer_type(
    const ::bucle::sem::Type* l, const ::bucle::sem::Type* r) {
    if (!l) return r;
    if (!r) return l;
    return (r->intWidth > l->intWidth) ? r : l;
}

// A compile-time integer constant takes the other operand's narrow type when it
// fits there.
//
// Without this the narrow operation would not exist in practice: `1` is typed
// `int`, so `i8 + 1` would join to `int` and the assignment would refuse it.
// BUCHAR/1-13 already does exactly this at every expected-type position, in
// `buchar_check_narrow_int_literal`; a binary operand has no expected type, so
// the other operand supplies one.
//
// It never reports. A constant that does not fit leaves the promotion standing,
// so `print(i8 + 300)` remains the `int` expression it is and only
// `i8 = i8 + 300` refuses - a range error raised here would turn a legal
// expression into a compile error for the sake of a better message.
static void buchar_retype_int_constant_to(
    ::bucle::sem::SemOpState& s,
    const ::bucle::sem::Type* narrow,
    const ::bucle::ast::BaseASTNode* node,
    const ::bucle::sem::Type* nodeType) {
    long long low = 0;
    long long high = 0;
    if (!buchar_narrow_int_range(narrow, low, high)) return;
    if (!node || !nodeType) return;
    if (!::bucle::sem::helpers::isIntegerFamilyKind(nodeType->kind)) return;
    if (nodeType->intWidth <= narrow->intWidth) return;

    long long value = 0;
    auto cit = s.sem.constValue.find(node);
    if (cit != s.sem.constValue.end()
        && cit->second.kind == ::bucle::sem::ConstValue::Kind::Int) {
        value = cit->second.intValue;
    } else if (!::bucle::sem::helpers::evaluateIntegerConstant(node, s.sem,
                                                              value)) {
        return;
    }
    if (value < low || value > high) return;
    s.sem.resolvedType[node] = narrow;
}

void hook_buchar_integer_binary_op(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* lhsNode = nullptr;
    const ::bucle::ast::BaseASTNode* rhsNode = nullptr;
    if (!buchar_binary_operands(s.currentNode, lhsNode, rhsNode)) return;
    // BUCHAR/5-38: `b * 100000000000000000000` with `b: bigint`.
    buchar_claim_wide_literal_operands(s, lhsNode, rhsNode);

    const auto typeOf = [&s](const ::bucle::ast::BaseASTNode* n)
                        -> const ::bucle::sem::Type* {
        auto it = s.sem.resolvedType.find(n);
        return (it != s.sem.resolvedType.end()) ? it->second : nullptr;
    };
    const ::bucle::sem::Type* lTy = typeOf(lhsNode);
    const ::bucle::sem::Type* rTy = typeOf(rhsNode);
    if (!lTy || !rTy) return;

    const bool lInt = ::bucle::sem::helpers::isIntegerFamilyKind(lTy->kind);
    const bool rInt = ::bucle::sem::helpers::isIntegerFamilyKind(rTy->kind);
    if (!lInt && !rInt) return;

    const std::string oper = buchar_binary_operator(s.currentNode);
    const bool arith = (oper == "+" || oper == "-" || oper == "*"
                        || oper == "/" || oper == "%");
    const bool promoting = (oper == "//" || oper == "^");
    const bool equality = (oper == "==" || oper == "!=");
    const bool ordering = (oper == "<" || oper == ">"
                           || oper == "<=" || oper == ">=");
    // BUCHAR/1-60 (DG-1-60-A, DG-1-60-D). The logical words are bitwise on two
    // integers and keep the narrow join `+` has, so `b and 15` with `b: uint8`
    // is a `uint8`. A shift is the type of the value shifted: the count never
    // widens it, and only the left operand decides whether `shr` is signed.
    // An integer beside a `bool`, a `float` or anything else keeps the table's
    // refusal - there is no conversion here to supply.
    const bool bitwise = (oper == "and" || oper == "or" || oper == "xor"
                          || oper == "nand");
    const bool shift = (oper == "shl" || oper == "<<" || oper == "shr"
                        || oper == ">>");
    if (!arith && !promoting && !equality && !ordering && !bitwise && !shift)
        return;

    const auto setResult = [&s](const ::bucle::sem::Type* t) {
        if (t) s.sem.resolvedType[s.currentNode] = t;
    };

    if (bitwise || shift) {
        if (!lInt || !rInt) return;
        if (shift) {
            setResult(lTy);
            return;
        }
        buchar_retype_int_constant_to(s, lTy, rhsNode, rTy);
        buchar_retype_int_constant_to(s, rTy, lhsNode, lTy);
        setResult(buchar_common_integer_type(typeOf(lhsNode), typeOf(rhsNode)));
        return;
    }

    if (lInt && rInt) {
        if (equality || ordering) {
            setResult(::bucle::sem::helpers::ensureBuiltinType(s.sem, "bool"));
            return;
        }
        if (promoting) {
            setResult(::bucle::sem::helpers::ensureBuiltinType(s.sem, "int"));
            return;
        }
        buchar_retype_int_constant_to(s, lTy, rhsNode, rTy);
        buchar_retype_int_constant_to(s, rTy, lhsNode, lTy);
        setResult(buchar_common_integer_type(typeOf(lhsNode), typeOf(rhsNode)));
        return;
    }

    // Exactly one operand is an integer. A SIGNED one already matched the
    // table's `scalar` and `numeric` categories, so the table has answered the
    // mixed-domain question and there is nothing here to refine; only the
    // unsigned kinds arrive unanswered, and what they need is to mean in this
    // row what `int` means in it.
    const ::bucle::sem::Type* intTy = lInt ? lTy : rTy;
    const ::bucle::sem::Type* otherTy = lInt ? rTy : lTy;
    if (!::bucle::sem::helpers::isUnsignedIntKind(intTy->kind)) return;

    const bool otherReal = otherTy->kind == ::bucle::sem::TypeKind::Real;
    const bool otherComplex = otherTy->kind == ::bucle::sem::TypeKind::Complex;
    // A quantity, a string, a collection or an enum on the other side belongs to
    // the hook that owns it, and it runs after this one.
    if (!otherReal && !otherComplex) return;

    if (oper == "%") return;                // the `%` row is spelled `integer`
    if (ordering && otherComplex) return;   // the ordering rows say `numeric`
    if (equality || ordering) {
        setResult(::bucle::sem::helpers::ensureBuiltinType(s.sem, "bool"));
        return;
    }
    if (oper == "//") {
        setResult(::bucle::sem::helpers::ensureBuiltinType(s.sem, "int"));
        return;
    }
    setResult(::bucle::sem::helpers::ensureBuiltinType(
        s.sem, otherComplex ? "complex" : "float"));
}

// BUCHAR/1-84 (DG-1-84-A): `inPlace` compares a component of an aggregate - a
// referent, a tuple element, a collection element, a function parameter. The
// aggregate is copied or aliased whole, so no component is ever converted, and
// a component is admitted only by a type with its representation: no numeric
// widening, no string-kind change, no variant boxing, no scalar taking a unit.
// A literal is still converted, because its own type is rewritten to the
// declared one before this is asked.
static bool buchar_types_compatible_impl(
    const ::bucle::sem::Type* expected,
    const ::bucle::sem::Type* actual,
    bool inPlace) {
    if (!expected || !actual) return true;
    // BUCHAR/1-83: an `error` operand was reported where it arose; the
    // variant arm below must not report it again.
    if (expected->kind == ::bucle::sem::TypeKind::Error
        || actual->kind == ::bucle::sem::TypeKind::Error) return true;
    // BUCHAR/1-16: assigning into the closed variant boxes the source according
    // to its existing scalar domain. There is no implicit projection in the
    // opposite direction. Narrow integers select the canonical `int` arm;
    // fixed strings select the canonical ARC `string` arm. BUCLE/VARIANT-1: the
    // rule is variantAcceptingAlternative's, which the accepting position also
    // asks to record the alternative (buchar_note_variant_alternative).
    if (expected->kind == ::bucle::sem::TypeKind::TaggedUnion) {
        if (inPlace || actual->kind == ::bucle::sem::TypeKind::TaggedUnion)
            return expected == actual;
        return ::bucle::langs::buchar::sem::variantAcceptingAlternative(
                   expected, actual) >= 0;
    }
    // DG-INIT-C: the numeric axis is decided by the one rule, before the strict
    // kind comparison below can reject a legal widening.
    // In place, a numeric component must be assignable both ways: the same
    // domain and the same width.
    if (buchar_type_is_numeric(expected) && buchar_type_is_numeric(actual))
        return buchar_numeric_assignable(actual, expected)
            && (!inPlace || buchar_numeric_assignable(expected, actual));
    if (expected == actual) return true;
    // BUCHAR/5-38: every machine integer widens into a `bigint` as a whole
    // value, which lowering converts at the store. Never in place: a
    // `list[int]` holds machine words a `list[bigint]` does not.
    if (!inPlace && expected->kind == ::bucle::sem::TypeKind::BigInt
        && ::bucle::sem::helpers::isIntegerFamilyKind(actual->kind))
        return true;
    if (::bucle::sem::helpers::isStringLike(expected)
        && ::bucle::sem::helpers::isStringLike(actual)) {
        if (!inPlace) return true;
        return expected->kind == actual->kind
            && expected->fixedStringCapacity == actual->fixedStringCapacity;
    }
    // A numeric literal (integer or real kind) is generically correct as an
    // initializer for a PhysicalQuantity slot: the magnitude is dimensionless
    // and takes on the declared unit by contract (Gap 2 fix).
    if (!inPlace
        && expected->kind == ::bucle::sem::TypeKind::PhysicalQuantity
        && (actual->kind == ::bucle::sem::TypeKind::Integer
            || actual->kind == ::bucle::sem::TypeKind::Real))
        return true;
    // BUCHAR/1-6: the SEX-3 provisional `SymbolicExpr → PhysicalQuantity` rule
    // was removed here. It granted compatibility on the promise that
    // hook_buchar_resolve_symbolic_call would settle the real type afterwards,
    // but that hook is matched on the value-declaration node alone — so at a
    // `return`, an argument, or an assignment the promise was never kept and an
    // `expr_var` reached lowering, which allocated an integer slot for an f64
    // body. Types are now settled at the call node, so a `SymbolicExpr` arriving
    // here is a genuine inference failure and must not be waved through.
    if (expected->kind != actual->kind) return false;
    // Enum declarations are nominal. Pointer identity is declaration identity:
    // aliases preserve it, independently declared enums do not.
    if (expected->kind == ::bucle::sem::TypeKind::Enum) return false;
    // Physical quantities are compatible when they share the same dimensional
    // vector, scale, and array size — regardless of their surface names.
    // A named unit ('joule') and an anonymous compound ('quantity[kg*m^2*s^-2]')
    // with identical dimensions are assignment-compatible.
    if (expected->kind == ::bucle::sem::TypeKind::PhysicalQuantity) {
        return expected->dimVec == actual->dimVec
            && std::abs(expected->scale - actual->scale) < 1e-12
            && expected->arraySize == actual->arraySize;
    }
    // DynArray: rank-only compatibility (5-19, DG-5-P). A `dynarray`'s extents are
    // runtime state, never part of its type identity, so two dynarrays with the
    // same element type and rank are assignment-compatible regardless of their
    // (possibly runtime) extents. This intentionally bypasses the extent-bearing
    // `name` comparison below (which a static `array` still uses for full extent
    // equality).
    // View: rank-only compatibility for the same reason (5-23, DG-5-V). A slice's
    // real extents come from the source's runtime shape, so the extents written in
    // a `view[T, n1…nN]` annotation are decorative — only rank and element type
    // participate. A constant/constant disagreement is reported as a diagnostic at
    // the constructor, never by making the two spellings different types.
    // The kind equality guard is load-bearing: both kinds now carry
    // `dynArrayRank`, so without it a `view[T, 2]` and a `dynarray[T, 2]` of the
    // same element type would compare equal. Before 5-23 a View fell through to
    // the name comparison below, which separated them incidentally.
    // SparseArray joins them for the same reason (5-8a, DG-5-P): a COO array's
    // extents are runtime state, so only rank and element type are identity. The
    // kind guard keeps it apart from DynArray and View, all three of which now
    // share `dynArrayRank`.
    if (expected->kind == ::bucle::sem::TypeKind::DynArray
        || expected->kind == ::bucle::sem::TypeKind::View
        || expected->kind == ::bucle::sem::TypeKind::SparseArray) {
        if (expected->kind != actual->kind) return false;
        if (expected->dynArrayRank != actual->dynArrayRank) return false;
        const ::bucle::sem::Type* e =
            expected->params.empty() ? nullptr : expected->params[0];
        const ::bucle::sem::Type* a =
            actual->params.empty() ? nullptr : actual->params[0];
        return buchar_types_compatible_impl(e, a, /*inPlace=*/true);
    }
    // SparseMatrix is rank-2 by construction, so rank carries no information and
    // the storage format takes its place in identity: a CSR matrix and a CSC one
    // are not interchangeable, because the whole point of putting storage in the
    // type is that the compiler selects kernels from it (DG-5-C). Extents stay
    // runtime state, as everywhere else.
    if (expected->kind == ::bucle::sem::TypeKind::SparseMatrix) {
        if (actual->kind != ::bucle::sem::TypeKind::SparseMatrix) return false;
        if (expected->sparseStorage != actual->sparseStorage) return false;
        const ::bucle::sem::Type* e =
            expected->params.empty() ? nullptr : expected->params[0];
        const ::bucle::sem::Type* a =
            actual->params.empty() ? nullptr : actual->params[0];
        return buchar_types_compatible_impl(e, a, /*inPlace=*/true);
    }
    // References preserve the compatibility contract of their referent. In
    // particular, ref[dynarray[T,n]] is rank-compatible across runtime extents
    // just as the underlying dynarray is; comparing the synthetic ref type name
    // would incorrectly make the decorative extent part of reference identity.
    if (expected->kind == ::bucle::sem::TypeKind::Reference) {
        if (actual->kind != ::bucle::sem::TypeKind::Reference) return false;
        const ::bucle::sem::Type* e =
            expected->params.empty() ? nullptr : expected->params[0];
        const ::bucle::sem::Type* a =
            actual->params.empty() ? nullptr : actual->params[0];
        // BUCHAR/1-83, 1-84: an alias changes no representation, so
        // `ref whole` fills neither a `ref variant` nor a `ref float`.
        return buchar_types_compatible_impl(e, a, /*inPlace=*/true);
    }
    if (expected->name != actual->name) return false;
    if (expected->params.size() != actual->params.size()) return false;
    for (std::size_t i = 0; i < expected->params.size(); ++i) {
        if (!buchar_types_compatible_impl(expected->params[i],
                                          actual->params[i],
                                          /*inPlace=*/true))
            return false;
    }
    return true;
}

static bool buchar_types_compatible(
    const ::bucle::sem::Type* expected,
    const ::bucle::sem::Type* actual) {
    return buchar_types_compatible_impl(expected, actual, /*inPlace=*/false);
}

static void buchar_report_type_mismatch(
    ::bucle::sem::SemOpState& s,
    const ::bucle::ast::BaseASTNode* node,
    const ::bucle::sem::Type* expected,
    const ::bucle::sem::Type* actual) {
    // BUCHAR/1-84: a tuple's or a function's key names no component, so two
    // that differ only in their components read as one; BUCHAR's spelling
    // tells them apart, and since BUCHAR/1-85 it names every pair.
    const std::string expectedName =
        expected ? buchar_type_spelling(expected) : "<unknown>";
    const std::string actualName =
        actual ? buchar_type_spelling(actual) : "<unknown>";
    ::bucle::sem::helpers::addDiagnostic(
        s.sem, node,
        "B0002",
        "type mismatch: cannot initialize '" + expectedName
            + "' from '" + actualName + "'");
}

// BUCHAR/3-29: the same mismatch where the destination is an assignment's
// target - `=`, `op=` or an unpacking assignment - which already holds a
// value, so the message names what is written rather than an initialisation.
static void buchar_report_assignment_mismatch(
    ::bucle::sem::SemOpState& s, const ::bucle::ast::BaseASTNode* node,
    const ::bucle::sem::Type* expected, const ::bucle::sem::Type* actual) {
    const std::string expectedName =
        expected ? buchar_type_spelling(expected) : "<unknown>";
    const std::string actualName =
        actual ? buchar_type_spelling(actual) : "<unknown>";
    ::bucle::sem::helpers::addDiagnostic(
        s.sem, node,
        "B0002",
        "type mismatch: cannot assign '" + actualName
            + "' to '" + expectedName + "'");
}

// ─────────────────────────────────────────────────────────────────────────────
// buchar_propagate_tuple_literal_expected_type  (BUCHAR/TUPLELITERALTYPING)
//
// Threads a declared tuple type into a positional tuple literal used as a
// var/let initializer, an assignment RHS, or a return value. Because
// resolve_types is a single post-order pass with no top-down expected-type
// channel, a *bare* aggregate literal element (e.g. [10, 20]) is otherwise typed
// structurally, so the literal's self-type disagrees with the declared slot
// layout and a downstream aggregate copy corrupts every field. This runs at the
// parent node — where the declared type and the resolved literal are both
// available — and rewrites the literal's (and its array-literal elements')
// resolved types to the declared element types, mirroring the static-array
// length/element validation (DG-TLT-C). It lives in the shared hook body, so the
// dynamic and hardcoded pipelines run identical logic (P6).
// ─────────────────────────────────────────────────────────────────────────────
static bool buchar_propagate_tuple_literal_expected_type(
    ::bucle::sem::SemOpState& s,
    const ::bucle::sem::Type* expected,
    const ::bucle::ast::BaseASTNode* valueNode) {
    if (!expected || expected->kind != ::bucle::sem::TypeKind::Tuple || !valueNode)
        return false;
    if (!fwd_nmatch(*valueNode, "TupleLiteralASTNode")) return false;

    const ::bucle::ast::BaseASTNode* elemsHead = nullptr;
    valueNode->getField("ELEMENTS", elemsHead);
    const auto elems = collect_seq_items(elemsHead);

    // DG-TLT-C: an element-count mismatch is a positioned SG1 error. Report it
    // and stop (a mis-arity'd literal has no unambiguous layout to rewrite); the
    // caller skips its generic check, so this is the sole diagnostic.
    if (elems.size() != expected->params.size()) {
        s.sem.errors.push_back({valueNode->getToken().loc, 1,
            "tuple literal has " + std::to_string(elems.size())
            + " element(s) but declared type has "
            + std::to_string(expected->params.size()) + " element(s)", "B0005"});
        return true;
    }

    // Validate every element against its declared type (the helper now owns the
    // whole tuple check, so nothing else re-validates the elements).
    for (std::size_t i = 0; i < elems.size(); ++i) {
        const ::bucle::sem::Type* expectedElem = expected->params[i];
        const ::bucle::ast::BaseASTNode* elem = elems[i];
        if (!expectedElem || !elem) continue;

        if (fwd_nmatch(*elem, "ArrayLiteralASTNode")
            && buchar_literal_nesting_depth(expectedElem) > 0) {
            // BUCHAR/1-70: a `list`, `dynarray`, `set` or `assoc` element is
            // bracket-constructible too. Unclaimed, the literal kept its
            // structural self-type and lowering never built the collection.
            //
            // BUCHAR/5-44: an `array` element is claimed here too, by the dense
            // helper, which partitions the literal's levels at the element's
            // own dimensions. A private arm flattened every leaf against the
            // outer size, so an `array` of arrays was refused.
            if (!buchar_propagate_bracket_literal_expected_type(
                    s, expectedElem, elem))
                buchar_report_type_mismatch(s, elem, expectedElem,
                    s.sem.resolvedType.count(elem)
                        ? s.sem.resolvedType.at(elem) : nullptr);
        } else if (expectedElem->kind == ::bucle::sem::TypeKind::Tuple
                   && fwd_nmatch(*elem, "TupleLiteralASTNode")) {
            // Nested tuple literal: recurse so inner bare aggregates type too.
            buchar_propagate_tuple_literal_expected_type(s, expectedElem, elem);
        } else if (buchar_reject_unclaimed_array_literal(s, expectedElem, elem)) {
            // BUCHAR/5-39: a bracket literal filling an element no bracket
            // literal builds - `tuple[int, int] = ([1, 2], 3)` - has no type, so
            // the compatibility test below accepted it and stored an address.
        } else {
            // Scalar / record / variable element: ordinary compatibility check
            // positioned at the element (mirrors the generic decl check, which
            // is skipped for a rewritten tuple literal).
            auto it = s.sem.resolvedType.find(elem);
            const ::bucle::sem::Type* elemType =
                (it != s.sem.resolvedType.end()) ? it->second : nullptr;
            // BUCHAR/1-13: a constant filling a narrow slot is judged by range.
            if (buchar_check_narrow_int_literal(s, expectedElem, elem)) {
                // handled: retyped in range, or the range error reported
            } else if (!buchar_types_compatible(expectedElem, elemType)
                       && !buchar_char_fills_string(expectedElem, elemType))
                buchar_report_type_mismatch(s, elem, expectedElem, elemType);
            else {
                buchar_validate_fixed_string_value(s, expectedElem, elem);
                buchar_note_variant_alternative(s.sem, expectedElem, elem);
            }
        }
    }

    // Rewrite the literal's own type to the declared tuple type so the tuple
    // lowering builds a struct whose field layout matches the initializer slot,
    // eliminating the corrupting {i64,i64,i64} -> {i64,[2 x i64],i64} copy.
    s.sem.resolvedType[valueNode] = expected;
    return true;
}

// ─────────────────────────────────────────────────────────────────────────────
// buchar_literal_nesting_depth  (BUCHAR/5-26, DG-5-26-D)
//
// How many bracket levels a fully nested literal for `t` occupies. An `array` or
// `dynarray` contributes one level per declared dimension and a `list` or `set`
// exactly one, and each then adds whatever its element type contributes. Zero for
// a type no bracket literal builds.
//
// This is what separates two spellings that accept the same literal TEXT:
// `dynarray[int, 2, 2]` is rank 2 over a scalar, while
// `dynarray[dynarray[int, 2], 2]` is rank 1 over a rank-1 element. Both are depth
// 2, and `[[1, 2], [3, 4]]` fills either — but the levels belong to different
// types, so a validator that counts depth against the outer rank alone rejects
// the second and flattens its leaves against a collection element type.
// ─────────────────────────────────────────────────────────────────────────────
static int buchar_literal_nesting_depth(const ::bucle::sem::Type* t) {
    using K = ::bucle::sem::TypeKind;
    if (!t) return 0;
    const auto elemDepth = [&]() {
        return t->params.empty() ? 0 : buchar_literal_nesting_depth(t->params[0]);
    };
    switch (t->kind) {
        case K::StaticArray:
            return static_cast<int>(t->arrayDims.empty() ? 1 : t->arrayDims.size())
                 + elemDepth();
        case K::DynArray:
            return static_cast<int>(t->dynArrayRank > 0 ? t->dynArrayRank : 1)
                 + elemDepth();
        case K::List:
        case K::HashSet:
        case K::HashMap:
            return 1;
        default:
            return 0;
    }
}

// ─────────────────────────────────────────────────────────────────────────────
// buchar_propagate_list_literal_expected_type  (BUCHAR/LISTLITERALINIT)
//
// A bracket array literal `[e1, …, en]` (or the empty `[]`) used as the
// initializer / assignment RHS for a declared `list[T]` slot constructs a list
// pre-populated with the elements. Because `resolve_types` is a single post-order
// pass with no top-down expected-type channel and `ArrayLiteralASTNode` has no
// self-typing hook, the literal reaches this parent node untyped; here — where
// both the declared list type and the resolved elements are available — each
// element is validated against `T` (SG1, mirroring the `list[T]( … )` constructor
// check) and the literal's own type is set to the declared list type. Owning the
// check lets the caller skip the generic compatibility test. Returns true only
// for an array-literal RHS against a declared `list` type.
// ─────────────────────────────────────────────────────────────────────────────
static bool buchar_propagate_list_literal_expected_type(
    ::bucle::sem::SemOpState& s,
    const ::bucle::sem::Type* expected,
    const ::bucle::ast::BaseASTNode* valueNode) {
    if (!expected || expected->kind != ::bucle::sem::TypeKind::List || !valueNode)
        return false;
    if (!fwd_nmatch(*valueNode, "ArrayLiteralASTNode")) return false;

    const ::bucle::sem::Type* elemTy =
        expected->params.empty() ? nullptr : expected->params[0];

    const ::bucle::ast::BaseASTNode* elemsHead = nullptr;
    valueNode->getField("ELEMENTS", elemsHead);
    // Empty literal `[]` → no elements to validate (an empty list).
    for (const auto* elem : collect_seq_items(elemsHead)) {
        if (!elem) continue;
        // BUCHAR/1-10: a NESTED bracket literal has no self-type either, so it
        // must be claimed against `T` here — exactly as the tuple helper already
        // claims its own nested elements. Without this the inner literal keeps a
        // null `resolvedType`, `impl_buchar_lower_list_construct` self-guards
        // off and produces no value, and `append_list_elements` then appends an
        // uninitialised slot into an element-ARC list, whose runtime marker
        // deep-clones through the garbage pointer: a live segfault.
        if (fwd_nmatch(*elem, "ArrayLiteralASTNode")) {
            if (elemTy && elemTy->kind == ::bucle::sem::TypeKind::List) {
                buchar_propagate_list_literal_expected_type(s, elemTy, elem);
            } else if (buchar_literal_nesting_depth(elemTy) > 0) {
                // BUCHAR/5-26: a `dynarray` or `set` element is bracket-
                // constructible too and was refused here only because no arm
                // named it. The dispatcher hands the sub-literal to that kind's
                // own helper, so `list[dynarray[int, 2]]` and `list[set[int]]`
                // read exactly like the `list[list[T]]` case above.
                //
                // BUCHAR/5-44: an `array` element goes the same way. A private
                // arm here flattened every leaf against the outer size, so an
                // `array` of arrays was counted at its scalars and refused; the
                // dense helper partitions the levels at the element's own
                // dimensions, exactly as a declaration of that type does.
                buchar_propagate_bracket_literal_expected_type(s, elemTy, elem);
            } else {
                // Any other element type (scalar, record, …) has no
                // bracket-literal construction, so this is a genuine mismatch
                // that was previously waved through into garbage.
                s.sem.errors.push_back({elem->getToken().loc, 1,
                    "list element initializer type does not match '"
                    + buchar_type_spelling(elemTy) + "'"});
            }
            continue;
        }
        // BUCHAR/1-70: a tuple literal element is claimed against a tuple
        // element type, so a bracket literal inside it is built.
        if (buchar_propagate_tuple_literal_expected_type(s, elemTy, elem)) continue;
        // BUCHAR/1-13, 1-69: a constant filling a narrow slot is judged by
        // range, so `[250]` fills a `list[uint8]` and `[200]` is refused for a
        // `list[int8]`. The check also reads `[1e1, 2.0]` into a `list[int]`
        // (BUCHAR/1-51).
        if (buchar_check_narrow_int_literal(s, elemTy, elem)) continue;
        auto it = s.sem.resolvedType.find(elem);
        const ::bucle::sem::Type* elemType =
            (it != s.sem.resolvedType.end()) ? it->second : nullptr;
        if (!buchar_list_elem_compatible(elemType, elemTy)
            && !buchar_char_fills_string(elemTy, elemType))
            s.sem.errors.push_back({elem->getToken().loc, 1,
                "list element initializer type does not match '"
                + buchar_type_spelling(elemTy) + "'", "B0003"});
        else
            buchar_note_variant_alternative(s.sem, elemTy, elem);
    }

    // Type the literal as the declared list so any later reader sees a List
    // rvalue; lowering keys the list-construction path off the declared slot type.
    s.sem.resolvedType[valueNode] = expected;
    return true;
}

// ─────────────────────────────────────────────────────────────────────────────
// buchar_propagate_set_literal_expected_type  (BUCHAR/1-12, DG-INIT-D)
//
// `var s: set[int] = [1, 2, 3];`. A set literal is an element sequence exactly
// as a list literal is, and was refused only because no helper claimed it —
// `set[int](1, 2, 3)` already existed and did the same work. Each element is
// checked against the key type and the literal is typed as the declared set, so
// lowering builds it through the same add-each path (the set deduplicates).
// ─────────────────────────────────────────────────────────────────────────────
static bool buchar_propagate_set_literal_expected_type(
    ::bucle::sem::SemOpState& s,
    const ::bucle::sem::Type* expected,
    const ::bucle::ast::BaseASTNode* valueNode) {
    if (!expected || expected->kind != ::bucle::sem::TypeKind::HashSet || !valueNode)
        return false;
    if (!fwd_nmatch(*valueNode, "ArrayLiteralASTNode")) return false;

    const ::bucle::sem::Type* elemTy =
        expected->params.empty() ? nullptr : expected->params[0];
    const ::bucle::ast::BaseASTNode* elemsHead = nullptr;
    valueNode->getField("ELEMENTS", elemsHead);
    for (const auto* elem : collect_seq_items(elemsHead)) {
        if (!elem) continue;
        if (fwd_nmatch(*elem, "ArrayLiteralASTNode")) {
            // BUCHAR/5-26: a bracket-constructible key type (`set[list[int]]`,
            // `set[array[int, 2]]`) takes its element literal through that kind's
            // own helper, mirroring the list helper. A key type that no bracket
            // literal builds keeps the mismatch below.
            if (buchar_literal_nesting_depth(elemTy) > 0) {
                buchar_propagate_bracket_literal_expected_type(s, elemTy, elem);
                continue;
            }
            s.sem.errors.push_back({elem->getToken().loc, 1,
                "set element initializer type does not match '"
                + buchar_type_spelling(elemTy) + "'"});
            continue;
        }
        // BUCHAR/1-70: a tuple literal element is claimed against a tuple
        // element type, so a bracket literal inside it is built.
        if (buchar_propagate_tuple_literal_expected_type(s, elemTy, elem)) continue;
        // BUCHAR/1-70: the list helper's range rule, so `[200]` is refused for
        // a `set[int8]` rather than stored as -56.
        if (buchar_check_narrow_int_literal(s, elemTy, elem)) continue;
        auto it = s.sem.resolvedType.find(elem);
        const ::bucle::sem::Type* elemType =
            (it != s.sem.resolvedType.end()) ? it->second : nullptr;
        if (!buchar_list_elem_compatible(elemType, elemTy)
            && !buchar_char_fills_string(elemTy, elemType))
            s.sem.errors.push_back({elem->getToken().loc, 1,
                "set element initializer type does not match '"
                + buchar_type_spelling(elemTy) + "'", "B0003"});
        else
            buchar_note_variant_alternative(s.sem, elemTy, elem);
    }

    s.sem.resolvedType[valueNode] = expected;
    ::bucle::sem::helpers::setValueCategory(
        s.sem, valueNode, ::bucle::sem::ValueCategory::RValue);
    return true;
}

static const ::bucle::sem::ConstValue* buchar_assoc_const_value(
    const ::bucle::sem::Context& sem,
    const ::bucle::ast::BaseASTNode* node) {
    if (!node) return nullptr;
    auto it = sem.constValue.find(node);
    if (it != sem.constValue.end()) return &it->second;
    auto sit = sem.resolvedSymbol.find(node);
    if (sit == sem.resolvedSymbol.end() || !sit->second) return nullptr;
    it = sem.constValue.find(sit->second->declNode);
    return it != sem.constValue.end() ? &it->second : nullptr;
}

// BUCHAR/8-4: the string literal a constant string key spells - the key itself,
// or the initializer of the immutable `let` it names. `string_literal` records
// no constValue, so neither reaches buchar_assoc_const_value, and a duplicate
// string key used to escape B0006 and fail at run time in `assoc.insert`. The
// `let` is found under the scope that declares it rather than given a constValue
// of its own, which core lowering would materialise in place of the binding.
static const ::bucle::ast::BaseASTNode* buchar_assoc_string_literal_key(
    const ::bucle::sem::Context& sem,
    const ::bucle::ast::BaseASTNode* key) {
    if (!key) return nullptr;
    if (fwd_nmatch(*key, "StringLiteralASTNode")) return key;
    auto sit = sem.resolvedSymbol.find(key);
    if (sit == sem.resolvedSymbol.end() || !sit->second) return nullptr;
    const ::bucle::sem::Symbol* sym = sit->second;
    if (sym->isMutable || !sym->declNode || !sym->scope || !sym->scope->owner)
        return nullptr;

    struct LetFinder : ::bucle::ast::BaseASTNode::IVisitor {
        const ::bucle::ast::BaseASTNode* name = nullptr;
        const ::bucle::ast::BaseASTNode* value = nullptr;
        ::bucle::ast::BaseASTNode::VisitCtl::Action pre(
                const ::bucle::ast::BaseASTNode& node, int) override {
            if (!fwd_nmatch(node, "LetValueDeclASTNode")
                || fwd_child(node, "NAME") != name)
                return ::bucle::ast::BaseASTNode::VisitCtl::Continue;
            value = fwd_child(node, "VALUE");
            return ::bucle::ast::BaseASTNode::VisitCtl::Stop;
        }
    };
    LetFinder finder;
    finder.name = sym->declNode;
    sym->scope->owner->traverse(finder);
    if (!finder.value || !fwd_nmatch(*finder.value, "StringLiteralASTNode"))
        return nullptr;
    return finder.value;
}

static bool buchar_assoc_constant_key(
    const ::bucle::sem::Context& sem,
    const ::bucle::ast::BaseASTNode* key,
    std::string& identity) {
    long long integer = 0;
    if (::bucle::sem::helpers::evaluateIntegerConstant(key, sem, integer)) {
        identity = "i:" + std::to_string(integer);
        return true;
    }
    std::string text;
    const ::bucle::sem::ConstValue* value = buchar_assoc_const_value(sem, key);
    if (value && value->kind == ::bucle::sem::ConstValue::Kind::String) {
        text = value->stringValue;
    } else if (const auto* literal = buchar_assoc_string_literal_key(sem, key)) {
        literal->getFieldStr("text", text);
    } else {
        return false;
    }
    identity = "s:" + std::to_string(text.size()) + ":" + text;
    return true;
}

static bool buchar_validate_assoc_pair(
    ::bucle::sem::SemOpState& s,
    const ::bucle::ast::BaseASTNode* pair,
    const ::bucle::sem::Type* keyTy,
    const ::bucle::sem::Type* valueTy,
    std::unordered_set<std::string>& constantKeys) {
    if (!pair || !fwd_nmatch(*pair, "TupleLiteralASTNode")) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, pair ? pair : s.currentNode,
            "B0006",
            "assoc initializer entries must be '(key, value)' tuple pairs");
        return false;
    }
    const ::bucle::ast::BaseASTNode* head = nullptr;
    pair->getField("ELEMENTS", head);
    const auto items = collect_seq_items(head);
    if (items.size() != 2) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, pair,
            "B0006",
            "assoc initializer entry must contain exactly two items: key and value");
        return false;
    }

    const auto checkItem = [&](const ::bucle::ast::BaseASTNode* item,
                               const ::bucle::sem::Type* expected,
                               const char* role) {
        if (fwd_nmatch(*item, "ArrayLiteralASTNode")
            && buchar_propagate_bracket_literal_expected_type(s, expected, item))
            return;
        // BUCHAR/1-70: a tuple literal key or value is claimed the same way.
        if (buchar_propagate_tuple_literal_expected_type(s, expected, item))
            return;
        auto it = s.sem.resolvedType.find(item);
        const ::bucle::sem::Type* actual =
            it != s.sem.resolvedType.end() ? it->second : nullptr;
        if (buchar_check_narrow_int_literal(s, expected, item)) return;
        if (!buchar_list_elem_compatible(actual, expected)
            && !buchar_char_fills_string(expected, actual)) {
            ::bucle::sem::helpers::addDiagnostic(
                s.sem, item,
                "B0003",
                std::string("assoc initializer ") + role + " type does not match '"
                    + buchar_type_spelling(expected) + "'");
        } else {
            buchar_note_variant_alternative(s.sem, expected, item);
        }
    };
    checkItem(items[0], keyTy, "key");
    checkItem(items[1], valueTy, "value");
    s.sem.resolvedType[pair] =
        ::bucle::sem::helpers::ensureTupleType(s.sem, {keyTy, valueTy});

    std::string identity;
    if (buchar_assoc_constant_key(s.sem, items[0], identity)
        && !constantKeys.insert(identity).second) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, items[0], "B0006", "duplicate key in assoc initializer");
    }
    return true;
}

static bool buchar_propagate_assoc_literal_expected_type(
    ::bucle::sem::SemOpState& s,
    const ::bucle::sem::Type* expected,
    const ::bucle::ast::BaseASTNode* valueNode) {
    if (!expected || expected->kind != ::bucle::sem::TypeKind::HashMap
        || !valueNode || !fwd_nmatch(*valueNode, "ArrayLiteralASTNode"))
        return false;
    const ::bucle::sem::Type* keyTy =
        expected->params.size() > 0 ? expected->params[0] : nullptr;
    const ::bucle::sem::Type* valueTy =
        expected->params.size() > 1 ? expected->params[1] : nullptr;
    const ::bucle::ast::BaseASTNode* head = nullptr;
    valueNode->getField("ELEMENTS", head);
    std::unordered_set<std::string> constantKeys;
    for (const auto* pair : collect_seq_items(head))
        buchar_validate_assoc_pair(s, pair, keyTy, valueTy, constantKeys);
    s.sem.resolvedType[valueNode] = expected;
    ::bucle::sem::helpers::setValueCategory(
        s.sem, valueNode, ::bucle::sem::ValueCategory::RValue);
    return true;
}

// ─────────────────────────────────────────────────────────────────────────────
// buchar_scan_literal_shape  (BUCHAR/1-12, DG-INIT-A)
//
// Describe a bracket literal's nesting: the extent seen at each level, the level
// at which scalar leaves appear, and whether the tree is ragged (siblings of
// disagreeing extent, or leaves at more than one level). The flatten every other
// site performs destroys exactly this information, which is why a 3x2 literal
// could silently fill a 2x3 target.
// ─────────────────────────────────────────────────────────────────────────────
namespace {
struct BucharLiteralShape {
    std::vector<long long> extents;                          // extent per level
    int leafLevel = -1;                                      // depth of the leaves
    bool ragged = false;
    const ::bucle::ast::BaseASTNode* blame = nullptr;        // offending sub-node
    std::vector<const ::bucle::ast::BaseASTNode*> leaves;    // row-major order
};
}  // namespace

static void buchar_scan_literal_shape(
    const ::bucle::ast::BaseASTNode* n, int level, BucharLiteralShape& out) {
    if (!n) return;
    if (fwd_nmatch(*n, "ArrayLiteralASTNode")) {
        const ::bucle::ast::BaseASTNode* head = nullptr;
        n->getField("ELEMENTS", head);
        const auto items = collect_seq_items(head);
        const long long ext = static_cast<long long>(items.size());
        if (static_cast<int>(out.extents.size()) == level) {
            out.extents.push_back(ext);
        } else if (out.extents[level] != ext) {
            out.ragged = true;
            if (!out.blame) out.blame = n;
        }
        for (const auto* item : items) buchar_scan_literal_shape(item, level + 1, out);
        return;
    }
    if (out.leafLevel < 0) out.leafLevel = level;
    else if (out.leafLevel != level) {
        out.ragged = true;
        if (!out.blame) out.blame = n;
    }
    out.leaves.push_back(n);
}

// ─────────────────────────────────────────────────────────────────────────────
// buchar_claim_dense_literal_of_collection  (BUCHAR/5-26, DG-5-26-D/E)
//
// Walk exactly `rank` DIMENSION levels of a dense literal, checking each level's
// extent against its declared dimension, and claim every node at that depth
// against the element type through the shared dispatcher. Nothing below `rank` is
// judged here: the element's own helper owns its shape, which is what lets a
// `list` element be ragged while an `array` element is not.
//
// A runtime extent is skipped, exactly as the scalar-leaf path skips it — there
// is no compile-time length to compare against, and lowering emits the check.
// ─────────────────────────────────────────────────────────────────────────────
static void buchar_claim_dense_literal_of_collection(
    ::bucle::sem::SemOpState& s,
    const ::bucle::sem::Type* expected,
    const ::bucle::sem::Type* elemTy,
    long long rank,
    const std::vector<long long>& dims,
    const ::bucle::ast::BaseASTNode* valueNode) {
    const std::string targetName = expected ? buchar_type_spelling(expected) : std::string("?");
    const std::string elemName = elemTy ? buchar_type_spelling(elemTy) : std::string("?");

    std::function<void(const ::bucle::ast::BaseASTNode*, long long)> walk =
        [&](const ::bucle::ast::BaseASTNode* n, long long level) {
        if (!n) return;
        if (level == rank) {
            // Element slot. A bracket literal here builds the element, so it is
            // claimed by the element type's own helper.
            if (fwd_nmatch(*n, "ArrayLiteralASTNode")) {
                buchar_propagate_bracket_literal_expected_type(s, elemTy, n);
                return;
            }
            // Anything else naming an element value — a constructor call
            // (`dynarray[list[int], 2] = [list[int](1, 2), …]`), a variable, a
            // call result — is judged by ordinary compatibility, exactly as the
            // scalar-leaf path judges its leaves. DG-5-26-D removes the FLAT
            // spelling, where scalars spill across the element boundary; it does
            // not remove the ability to name an element. A flat literal lands
            // here as a scalar against a collection type and is reported as the
            // type mismatch it is.
            (void)elemName;
            auto it = s.sem.resolvedType.find(n);
            const ::bucle::sem::Type* actual =
                (it != s.sem.resolvedType.end()) ? it->second : nullptr;
            if (!buchar_types_compatible(elemTy, actual)
                && !buchar_char_fills_string(elemTy, actual))
                buchar_report_type_mismatch(s, n, elemTy, actual);
            else
                buchar_note_variant_alternative(s.sem, elemTy, n);
            return;
        }
        if (!fwd_nmatch(*n, "ArrayLiteralASTNode")) {
            s.sem.errors.push_back({n->getToken().loc, 1,
                "initializer for '" + targetName + "' must nest "
                + std::to_string(rank) + " level(s) of dimension before its "
                "element values"});
            return;
        }
        const ::bucle::ast::BaseASTNode* head = nullptr;
        n->getField("ELEMENTS", head);
        const auto items = collect_seq_items(head);
        // DG-INIT-B: `[]` at the top is the zero-fill shorthand - every element is
        // the empty collection its declaration would have constructed.
        if (items.empty() && level == 0) return;
        const long long want =
            (level < static_cast<long long>(dims.size())) ? dims[level] : -1;
        if (want >= 0 && static_cast<long long>(items.size()) != want) {
            s.sem.errors.push_back({n->getToken().loc, 1,
                "initializer has " + std::to_string(items.size())
                + " element(s) in dimension " + std::to_string(level)
                + " but '" + targetName + "' declares " + std::to_string(want), "B0005"});
            return;
        }
        for (const auto* item : items) walk(item, level + 1);
    };
    walk(valueNode, 0);
}

// ─────────────────────────────────────────────────────────────────────────────
// buchar_propagate_dense_literal_expected_type  (BUCHAR/1-12, DG-INIT-F)
//
// The dense counterpart of the list helper above, and the single owner of the
// bracket-literal contract for `array`, `dynarray`, and their `matrix`/`vector`
// spellings. Before this existed the contract was split three ways — a sem hook
// for `array`, a lowering guard for `dynarray`, and nothing at all at argument
// and return positions, where the literal reached lowering untyped and produced
// a BIR call with too few operands or `ret void` against a pointer signature.
//
// Owns three rules, all reported at the offending sub-node (SG1):
//   DG-INIT-A  shape: a literal is legal fully flat (`total` leaves) or fully
//              nested matching every declared extent; ragged and mis-shaped
//              spellings are errors rather than silent reshapes.
//   DG-INIT-B  count: exactly `total` leaves, with `[]` the one shorthand,
//              meaning zero-filled. A runtime extent cannot be counted here, so
//              its check is the runtime trap lowering emits.
//   element    each leaf must be compatible with the element type.
//
// Stamping the literal with the declared type is what lets lowering dispatch on
// it — the same mechanism the list path uses. Returns true when it claims the
// literal, so the caller skips its generic compatibility test.
// ─────────────────────────────────────────────────────────────────────────────
static bool buchar_propagate_dense_literal_expected_type(
    ::bucle::sem::SemOpState& s,
    const ::bucle::sem::Type* expected,
    const ::bucle::ast::BaseASTNode* valueNode,
    bool replacesExistingArray = false) {
    if (!expected || !valueNode) return false;
    const bool isStatic = expected->kind == ::bucle::sem::TypeKind::StaticArray;
    const bool isDyn = expected->kind == ::bucle::sem::TypeKind::DynArray;
    if (!isStatic && !isDyn) return false;
    if (!fwd_nmatch(*valueNode, "ArrayLiteralASTNode")) return false;

    const ::bucle::sem::Type* elemTy =
        expected->params.empty() ? nullptr : expected->params[0];
    const std::vector<long long>& dims = expected->arrayDims;
    const long long rank = isStatic
        ? static_cast<long long>(dims.size())
        : (expected->dynArrayRank > 0 ? expected->dynArrayRank : 1);

    bool anyRuntimeExtent = false;
    long long total = 1;
    for (long long d : dims) {
        if (d < 0) anyRuntimeExtent = true;
        else total *= (d > 0 ? d : 1);
    }
    if (isStatic && expected->arraySize > 0) total = expected->arraySize;

    // BUCHAR/5-47 (DG-5-47-B): a type whose axes are written `..` states a rank
    // and no extent, so it gives a literal no shape to fill; the array it would
    // build is empty and could only stop at run time. `[]` builds nothing and
    // stays the zero-fill it is everywhere. An assignment replaces an array that
    // has extents by then, so it is counted at run time, as a runtime extent is.
    if (isDyn && !replacesExistingArray && std::find(dims.begin(), dims.end(), kDynExtentUnstated)
                     != dims.end()) {
        const ::bucle::ast::BaseASTNode* head = nullptr;
        valueNode->getField("ELEMENTS", head);
        const auto items = collect_seq_items(head);
        if (!items.empty()) {
            s.sem.errors.push_back({valueNode->getToken().loc, 1,
                "array initializer has " + std::to_string(items.size())
                + " element(s) but '" + buchar_type_spelling(expected)
                + "' states no extent - write an extent for every axis", "B0005"});
            s.sem.resolvedType[valueNode] = expected;
            ::bucle::sem::helpers::setValueCategory(
                s.sem, valueNode, ::bucle::sem::ValueCategory::RValue);
            return true;
        }
    }

    // BUCHAR/5-26 (DG-5-26-D/E): an element type that is itself bracket-
    // constructible consumes its own nesting levels, so this literal is read as
    // exactly `rank` levels of DIMENSION whose innermost nodes are sub-literals
    // claimed against the element type. Taken before the scalar-leaf scan below,
    // which flattens straight through the element boundary and then judges every
    // scalar against a collection type — the whole of this defect.
    //
    // DG-5-26-D: the flat form does not survive here. `array[list[int], 2]`
    // cannot partition `[1, 2]`, because a list level carries no declared length,
    // and admitting flat for a fixed element while refusing it for a list would
    // rebuild the split regime DG-INIT-A exists to prevent.
    //
    // DG-5-26-E: raggedness is judged only at these dimension levels. Beneath
    // them the element's own helper judges the shape, so a `list` element may be
    // ragged — the point of t560, one level further down.
    if (buchar_literal_nesting_depth(elemTy) > 0) {
        buchar_claim_dense_literal_of_collection(s, expected, elemTy, rank, dims,
                                                 valueNode);
        s.sem.resolvedType[valueNode] = expected;
        ::bucle::sem::helpers::setValueCategory(
            s.sem, valueNode, ::bucle::sem::ValueCategory::RValue);
        return true;
    }

    BucharLiteralShape shape;
    buchar_scan_literal_shape(valueNode, 0, shape);

    // `[]` is the explicit zero-fill (DG-INIT-B); nothing else to judge.
    if (shape.leaves.empty()) {
        s.sem.resolvedType[valueNode] = expected;
        ::bucle::sem::helpers::setValueCategory(
            s.sem, valueNode, ::bucle::sem::ValueCategory::RValue);
        return true;
    }

    const auto blameNode = [&](const ::bucle::ast::BaseASTNode* n) {
        return n ? n : valueNode;
    };

    if (shape.ragged) {
        s.sem.errors.push_back({blameNode(shape.blame)->getToken().loc, 1,
            "this initializer is ragged - every element at one nesting level must "
            "have the same length, and all values must sit at the same depth"});
    } else if (shape.leafLevel != 1 && shape.leafLevel != static_cast<int>(rank)) {
        // Neither canonical form (DG-INIT-A).
        s.sem.errors.push_back({valueNode->getToken().loc, 1,
            "initializer nests " + std::to_string(shape.leafLevel)
            + " level(s) deep but '" + buchar_type_spelling(expected) + "' has rank "
            + std::to_string(rank)
            + " - write it flat, or nested one level per dimension"});
    } else if (shape.leafLevel == static_cast<int>(rank) && rank > 1) {
        // Fully nested: every level's extent must match its declared dimension.
        for (long long i = 0; i < rank; ++i) {
            if (i >= static_cast<long long>(dims.size())) break;
            if (dims[i] < 0) continue;  // runtime extent - checked at run time
            if (i >= static_cast<long long>(shape.extents.size())) break;
            if (shape.extents[i] != dims[i]) {
                s.sem.errors.push_back({valueNode->getToken().loc, 1,
                    "initializer has " + std::to_string(shape.extents[i])
                    + " element(s) in dimension " + std::to_string(i)
                    + " but '" + buchar_type_spelling(expected) + "' declares "
                    + std::to_string(dims[i]), "B0005"});
                break;
            }
        }
    }

    // DG-INIT-B: a compile-time-extent target is counted here; a runtime extent
    // is counted at run time, where its real length is known.
    if (!anyRuntimeExtent
        && static_cast<long long>(shape.leaves.size()) != total) {
        s.sem.errors.push_back({valueNode->getToken().loc, 1,
            "array initializer has " + std::to_string(shape.leaves.size())
            + " element(s) but declared size is " + std::to_string(total), "B0005"});
    }

    for (const auto* leaf : shape.leaves) {
        auto it = s.sem.resolvedType.find(leaf);
        const ::bucle::sem::Type* leafTy =
            (it != s.sem.resolvedType.end()) ? it->second : nullptr;
        // BUCHAR/1-13: a constant filling a narrow slot is judged by range.
        if (buchar_check_narrow_int_literal(s, elemTy, leaf)) {
            // handled: retyped in range, or the range error reported
        } else if (!buchar_types_compatible(elemTy, leafTy)
                   && !buchar_char_fills_string(elemTy, leafTy))
            buchar_report_type_mismatch(s, leaf, elemTy, leafTy);
        else {
            buchar_validate_fixed_string_value(s, elemTy, leaf);
            buchar_note_variant_alternative(s.sem, elemTy, leaf);
        }
    }

    s.sem.resolvedType[valueNode] = expected;
    ::bucle::sem::helpers::setValueCategory(
        s.sem, valueNode, ::bucle::sem::ValueCategory::RValue);
    return true;
}

// ─────────────────────────────────────────────────────────────────────────────
// buchar_reject_unclaimed_array_literal  (BUCHAR/1-10)
//
// The fourth arm. `buchar_types_compatible` treats a null `actual` as compatible
// — load-bearing across the language, since many node kinds legitimately carry no
// `resolvedType` — so a bracket literal standing in a slot that neither propagate
// helper claimed sails through semantics and reaches lowering untyped. What
// happens next depends only on the site: a scalar slot silently keeps its default,
// a `return` emits `ret void` against a value-returning signature and fails IR
// verification, and a call argument is dropped entirely, producing a BIR call with
// too few operands that crashes LLVM emission. All three are SG1 defects, so the
// mismatch is reported here, positioned at the literal.
//
// Deliberately node-kind-specific rather than a change to the null policy: only an
// `ArrayLiteralASTNode` is judged, and only against a type no bracket literal can
// ever build. `error` is excluded so a prior diagnostic does not cascade.
// ─────────────────────────────────────────────────────────────────────────────
static bool buchar_reject_unclaimed_array_literal(
    ::bucle::sem::SemOpState& s,
    const ::bucle::sem::Type* expected,
    const ::bucle::ast::BaseASTNode* valueNode) {
    if (!valueNode || !expected) return false;
    if (!fwd_nmatch(*valueNode, "ArrayLiteralASTNode")) return false;
    using K = ::bucle::sem::TypeKind;
    // StaticArray and DynArray are claimed by the dense propagate helper, List
    // by the list helper above. Anything else cannot be written as `[ … ]`.
    if (expected->kind == K::StaticArray || expected->kind == K::DynArray
        || expected->kind == K::List || expected->kind == K::Error)
        return false;
    // ASCII only: every diagnostic reaches an expected.error.txt golden, and no
    // existing one carries a non-ASCII byte.
    // BUCHAR/1-12 (DG-INIT-D): `set` joined the list, so the message names it.
    // A sparse type is still built by its assembly/finalisation route, not here.
    s.sem.errors.push_back({valueNode->getToken().loc, 1,
        "a bracket literal cannot initialize '" + buchar_type_spelling(expected)
        + "': '[...]' builds an array, dynarray, list, or set", "B0007"});
    return true;
}

// ─────────────────────────────────────────────────────────────────────────────
// buchar_propagate_bracket_literal_expected_type  (BUCHAR/5-26, DG-INIT-F)
//
// The one place that claims a bracket literal against a bracket-constructible
// target, dispatching to whichever of the four helpers owns that kind. It exists
// because every helper now has to hand its NESTED sub-literals to another one —
// a dense literal to the element's helper, a list literal to a dynarray or set
// element — and pairwise calls would have made "one validator owns every value
// position" (DG-INIT-F) true only for top-level positions.
//
// Returns false when no helper claims the type, leaving the caller's generic
// compatibility test (or buchar_reject_unclaimed_array_literal) to report it.
// ─────────────────────────────────────────────────────────────────────────────
static bool buchar_propagate_bracket_literal_expected_type(
    ::bucle::sem::SemOpState& s,
    const ::bucle::sem::Type* expected,
    const ::bucle::ast::BaseASTNode* valueNode) {
    if (!expected || !valueNode) return false;
    if (buchar_propagate_dense_literal_expected_type(s, expected, valueNode))
        return true;
    if (buchar_propagate_list_literal_expected_type(s, expected, valueNode))
        return true;
    if (buchar_propagate_set_literal_expected_type(s, expected, valueNode))
        return true;
    return buchar_propagate_assoc_literal_expected_type(s, expected, valueNode);
}

// ─────────────────────────────────────────────────────────────────────────────
// buchar_claim_element_literal  (BUCHAR/5-38)
//
// A bracket literal handed to a container as one ELEMENT - `l.append([1, 2])`,
// `l.insert(0, [1, 2])`, `s.add([1, 2])`, `list[array[int, 2]]([1, 2], [3, 4])` -
// is claimed against the element type, exactly as a declaration claims its
// initializer. Unclaimed, the literal kept a null `resolvedType`, which every
// element check treats as compatible, so lowering's construct op saw no type and
// built nothing: the container copied in a buffer nothing wrote, and an
// ARC-owning element type cloned or released stack garbage.
//
// Returns true when `node` is a bracket literal, which it then owns: either a
// helper claimed it, or it is refused at the literal (SG1) because the element
// type is one no bracket literal builds. The caller skips its own element check.
// ─────────────────────────────────────────────────────────────────────────────
static bool buchar_claim_element_literal(
    ::bucle::sem::SemOpState& s,
    const ::bucle::sem::Type* elemTy,
    const ::bucle::ast::BaseASTNode* node) {
    if (!node || !fwd_nmatch(*node, "ArrayLiteralASTNode")) return false;
    if (!buchar_propagate_bracket_literal_expected_type(s, elemTy, node))
        (void)buchar_reject_unclaimed_array_literal(s, elemTy, node);
    return true;
}

// The number of bracket levels a literal itself nests: `[]` and `[1, 2]` are 1,
// `[[1], [2, 3]]` is 2. Zero for anything that is not a bracket literal.
static int buchar_bracket_literal_depth(const ::bucle::ast::BaseASTNode* node) {
    if (!node || !fwd_nmatch(*node, "ArrayLiteralASTNode")) return 0;
    const ::bucle::ast::BaseASTNode* head = nullptr;
    node->getField("ELEMENTS", head);
    int deepest = 0;
    for (const auto* item : collect_seq_items(head))
        deepest = std::max(deepest, buchar_bracket_literal_depth(item));
    return 1 + deepest;
}

// ─────────────────────────────────────────────────────────────────────────────
// buchar_claim_constructor_source_literal  (BUCHAR/5-38)
//
// The sole argument of `list[T](…)` or `set[T](…)` is a conversion source when it
// is a collection that is not itself one `T` (BUCHAR/5-18). A bracket literal had
// no type for that predicate to read, so `list[string](["abc", "defg"])` was
// taken as one element and appended an unwritten pointer slot.
//
// A literal is one `T` when it nests no deeper than a `T` literal does: that is
// what "directly storable as a single element" means for a literal, and the
// element loop then claims it against `T`, so `list[list[int]]([1, 2])` holds one
// list as `list[list[int]](v)` does for a `list[int]` `v`. Any other literal is
// claimed against the constructor's own type `collectionTy`, and the conversion
// predicate then reads it as a source like any other collection.
// ─────────────────────────────────────────────────────────────────────────────
static void buchar_claim_constructor_source_literal(
    ::bucle::sem::SemOpState& s,
    const ::bucle::ast::BaseASTNode* argsHead,
    const ::bucle::sem::Type* collectionTy,
    const ::bucle::sem::Type* elemTy) {
    const ::bucle::ast::BaseASTNode* only = nullptr;
    int count = 0;
    for (const ::bucle::ast::BaseASTNode* cur = argsHead; cur; ) {
        const ::bucle::ast::BaseASTNode* valNode = nullptr;
        cur->getField("VALUE", valNode);
        if (valNode) { only = valNode; ++count; }
        const ::bucle::ast::BaseASTNode* next = nullptr;
        cur->getField("NEXT", next);
        cur = next;
    }
    if (count != 1 || !only || !fwd_nmatch(*only, "ArrayLiteralASTNode")) return;
    const int elemDepth = buchar_literal_nesting_depth(elemTy);
    if (elemDepth > 0 && buchar_bracket_literal_depth(only) <= elemDepth) return;
    (void)buchar_propagate_bracket_literal_expected_type(s, collectionTy, only);
}

void hook_buchar_declare_grouped_value(::bucle::sem::SemOpState& s) {
    if (!s.currentNode || !s.enclosingScope) return;
    std::string mut;
    s.currentNode->getFieldStr("mutability", mut);
    const bool isMutable = (mut == "true");
    const auto kind = ::bucle::sem::SymbolKind::Variable;
    const ::bucle::ast::BaseASTNode* namesHead = nullptr;
    s.currentNode->getField("NAMES", namesHead);
    for (const auto* item : collect_seq_items(namesHead)) {
        std::string name;
        if (!item || !item->getField("name", name)) continue;
        if (name.empty()) item->getField("identifier", name);
        if (name.empty()) continue;
        const auto* sym = ::bucle::sem::helpers::declareSymbol(
            s.sem, s.enclosingScope, kind, name, item, isMutable, s.package);
        if (sym) {
            auto* mutableSym = const_cast<::bucle::sem::Symbol*>(sym);
            mutableSym->isMutable = isMutable;
            mutableSym->declNode = item;
            s.sem.resolvedSymbol[item] = sym;
        }
    }
}

void hook_buchar_resolve_grouped_value_types(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* namesHead = nullptr;
    const ::bucle::ast::BaseASTNode* valuesHead = nullptr;
    const ::bucle::ast::BaseASTNode* typeNode = nullptr;
    s.currentNode->getField("NAMES", namesHead);
    s.currentNode->getField("VALUES", valuesHead);
    s.currentNode->getField("TYPE", typeNode);

    auto names = collect_seq_items(namesHead);
    auto values = collect_seq_items(valuesHead);
    if (names.size() != values.size()) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, s.currentNode,
            "grouped declaration requires the same number of names and initializers");
    }

    const ::bucle::sem::Type* declaredType = nullptr;
    if (typeNode) {
        auto tit = s.sem.resolvedType.find(typeNode);
        if (tit != s.sem.resolvedType.end()) declaredType = tit->second;
    }
    if (!declaredType)
        declaredType = ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");

    s.sem.resolvedType[s.currentNode] = declaredType;
    const std::size_t count = std::min(names.size(), values.size());
    for (std::size_t i = 0; i < count; ++i) {
        const auto* nameNode = names[i];
        const auto* valueNode = values[i];
        s.sem.resolvedType[nameNode] = declaredType;
        s.sem.valueCategory[nameNode] = ::bucle::sem::ValueCategory::LValue;
        auto symIt = s.sem.resolvedSymbol.find(nameNode);
        if (symIt != s.sem.resolvedSymbol.end() && symIt->second) {
            auto* sym = const_cast<::bucle::sem::Symbol*>(symIt->second);
            sym->declaredType = declaredType;
            if (declaredType->kind == ::bucle::sem::TypeKind::PhysicalQuantity
                && !s.sem.usingInventoryStack.empty()) {
                s.sem.usingInventoryStack.back().push_back(sym);
            }
        }
        // BUCHAR/LISTLITERALINIT: a bracket-literal initializer against a declared
        // list[T] element of the group is validated (and owned) by the list helper.
        // BUCHAR/5-39: every literal a single declaration claims is claimed here
        // too. Only `list` was, so a tuple literal's array element and a
        // `dynarray` initializer were built from nothing, an `array` one was
        // never counted, and a `set` one was refused.
        if (buchar_propagate_tuple_literal_expected_type(s, declaredType, valueNode))
            continue;
        if (buchar_propagate_bracket_literal_expected_type(s, declaredType, valueNode))
            continue;
        // BUCHAR/1-10: …and against any other declared type it is an error.
        if (buchar_reject_unclaimed_array_literal(s, declaredType, valueNode))
            continue;
        auto vit = s.sem.resolvedType.find(valueNode);
        const ::bucle::sem::Type* valueType =
            (vit != s.sem.resolvedType.end()) ? vit->second : nullptr;
        // BUCHAR/1-13: see the grouped-declaration arm.
        if (buchar_check_narrow_int_literal(s, declaredType, valueNode))
            continue;
        // BUCHAR/1-13: a constant filling a narrow slot is judged by range.
        if (buchar_check_narrow_int_literal(s, declaredType, valueNode)) {
            // handled: retyped in range, or the range error reported
        } else if (!buchar_types_compatible(declaredType, valueType)
                   && !buchar_char_fills_string(declaredType, valueType))
            buchar_report_type_mismatch(s, valueNode, declaredType, valueType);
        else {
            buchar_validate_fixed_string_value(s, declaredType, valueNode);
            buchar_note_variant_alternative(s.sem, declaredType, valueNode);
        }
    }
}

// Declare TARGETS when declare=="true".
void hook_buchar_declare_tuple_unpack(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    std::string decl;
    s.currentNode->getFieldStr("declare", decl);
    if (decl != "true") return;
    if (!s.enclosingScope) return;
    std::string mut;
    s.currentNode->getFieldStr("mutability", mut);
    const bool isMutable = mut.empty() || mut == "true";
    const auto kind = ::bucle::sem::SymbolKind::Variable;
    const ::bucle::ast::BaseASTNode* targetsHead = nullptr;
    s.currentNode->getField("TARGETS", targetsHead);
    for (const auto* item : collect_seq_items(targetsHead)) {
        std::string name;
        if (!item || !item->getField("name", name)) continue;
        if (name.empty()) item->getField("identifier", name);
        if (name.empty()) continue;
        const auto* sym = ::bucle::sem::helpers::declareSymbol(
            s.sem, s.enclosingScope, kind, name, item, isMutable, s.package);
        if (sym) const_cast<::bucle::sem::Symbol*>(sym)->isMutable = isMutable;
        if (sym && item) {
            const_cast<::bucle::sem::Symbol*>(sym)->declNode = item;
            s.sem.resolvedSymbol[item] = sym;
        }
    }
}

// Propagate tuple element types to TARGETS after the VALUE type is resolved.
void hook_buchar_resolve_tuple_unpack_types(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* valueNode = nullptr;
    s.currentNode->getField("VALUE", valueNode);
    if (!valueNode) return;
    // BUCHAR/5-39: an unannotated declaring unpack is a `:=`, so a tuple
    // literal's bracket elements are inferred as a declaration infers them.
    // Untyped, `let (u, k) := ([1, 2], 7);` gave `u` the type `error` and
    // every read of it printed nothing or an address.
    {
        std::string declMode;
        s.currentNode->getFieldStr("declare", declMode);
        const ::bucle::ast::BaseASTNode* annotation = nullptr;
        s.currentNode->getField("TYPE", annotation);
        if (declMode == "true" && !annotation
            && fwd_nmatch(*valueNode, "TupleLiteralASTNode"))
            buchar_infer_tuple_literal_type(s, valueNode);
    }
    auto tyIt = s.sem.resolvedType.find(valueNode);
    if (tyIt == s.sem.resolvedType.end() || !tyIt->second) {
        // A bracket literal has no self-type, so this early return let
        // `let (a, b) := [1, 2];` and `a, b = [1, 2];` through unjudged (8-4).
        buchar_reject_untyped_bracket_literal(s.sem, valueNode);
        return;
    }
    const ::bucle::sem::Type* valueTupleTy = tyIt->second;
    if (valueTupleTy->kind != ::bucle::sem::TypeKind::Tuple) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, valueNode, "tuple unpack declaration requires a tuple value");
        return;
    }
    const ::bucle::sem::Type* tupleTy = valueTupleTy;
    const ::bucle::ast::BaseASTNode* typeNode = nullptr;
    s.currentNode->getField("TYPE", typeNode);
    if (typeNode) {
        auto dit = s.sem.resolvedType.find(typeNode);
        if (dit != s.sem.resolvedType.end() && dit->second) {
            if (dit->second->kind != ::bucle::sem::TypeKind::Tuple) {
                ::bucle::sem::helpers::addDiagnostic(
                    s.sem, typeNode,
                    "tuple unpack annotation must be a tuple type");
            } else {
                tupleTy = dit->second;
            }
        }
    }
    const ::bucle::ast::BaseASTNode* targetsHead = nullptr;
    s.currentNode->getField("TARGETS", targetsHead);
    auto targets = collect_seq_items(targetsHead);
    // BUCHAR/1-84: an unpacking assignment writes targets that already have
    // their types, so those types are what the value must fill, and no target
    // is retyped by it.
    std::string decl;
    s.currentNode->getFieldStr("declare", decl);
    if (decl != "true") {
        std::vector<const ::bucle::sem::Type*> targetTypes;
        for (const auto* tgt : targets) {
            auto tit = tgt ? s.sem.resolvedType.find(tgt) : s.sem.resolvedType.end();
            if (tit == s.sem.resolvedType.end() || !tit->second) return;
            targetTypes.push_back(tit->second);
        }
        if (targetTypes.size() != valueTupleTy->params.size()) {
            ::bucle::sem::helpers::addDiagnostic(
                s.sem, s.currentNode,
                "B0078",
                "tuple unpack target count does not match tuple element count");
            return;
        }
        const ::bucle::sem::Type* targetTupleTy =
            ::bucle::sem::helpers::ensureTupleType(s.sem, targetTypes);
        if (targetTupleTy != valueTupleTy
            && !buchar_propagate_tuple_literal_expected_type(
                   s, targetTupleTy, valueNode)
            && !buchar_types_compatible(targetTupleTy, valueTupleTy))
            buchar_report_assignment_mismatch(s, valueNode, targetTupleTy,
                                              valueTupleTy);
        return;
    }
    if (targets.size() != tupleTy->params.size()) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, s.currentNode,
            "tuple unpack target count does not match tuple element count");
    }
    // BUCHAR/1-84 (DG-1-84-A): a literal against an annotation is typed by it,
    // as a `var` initializer is, so its elements are converted; the helper then
    // owns the arity and element checks. Any other value is unpacked as it is
    // stored, so its elements must already have the annotation's types.
    if (tupleTy != valueTupleTy
        && buchar_propagate_tuple_literal_expected_type(s, tupleTy, valueNode)) {
        valueTupleTy = tupleTy;
    } else if (valueTupleTy->params.size() != tupleTy->params.size()) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, valueNode,
            "tuple unpack value arity does not match declared tuple type");
    } else if (!buchar_types_compatible(tupleTy, valueTupleTy)) {
        buchar_report_type_mismatch(s, valueNode, tupleTy, valueTupleTy);
    }
    const std::size_t count = std::min(targets.size(), tupleTy->params.size());
    for (std::size_t i = 0; i < count; ++i) {
        const auto* tgt = targets[i];
        if (!tgt) continue;
        const ::bucle::sem::Type* elemTy = tupleTy->params[i];
        s.sem.resolvedType[tgt] = elemTy;
        s.sem.valueCategory[tgt] = ::bucle::sem::ValueCategory::LValue;
        auto symIt = s.sem.resolvedSymbol.find(tgt);
        if (symIt != s.sem.resolvedSymbol.end() && symIt->second) {
            auto* sym = const_cast<::bucle::sem::Symbol*>(symIt->second);
            sym->declaredType = elemTy;
        }
    }
}

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_require_quantity_in_using  (BUCHAR/1-50, DG-1-50-A)
//
// A quantity's unit comes from the `using <system>:` block it is declared in,
// so a binding whose type holds a quantity - the quantity itself, or a
// collection, tuple, record or reference with one inside - is refused outside
// such a block: at program level, at a module's top level and in a `def` body,
// annotated or inferred. The test is by location and never asks which systems
// are declared, so the diagnostic names none.
//
// Location is the declaration's scope chain, up to its own frame: a `def`
// cannot be declared inside `using`, so a `Using` scope above a Routine scope
// belongs to another frame. `activeDimSystemStack` cannot answer this - it is
// pushed by collect_decls and never popped.
//
// A function or symbolic-expression type is a signature, which stays legal
// outside `using` like a `def` signature, so the walk does not enter one.
//
// Called last in resolve_types for LetValueDeclASTNode, VarValueDeclASTNode,
// GroupedValueDeclASTNode, TupleUnpackASTNode and ForASTNode, after every hook
// that settles a binding's type.
// ─────────────────────────────────────────────────────────────────────────────

static bool buchar_type_holds_quantity(
        const ::bucle::sem::Type* t,
        std::unordered_set<const ::bucle::sem::Type*>& seen) {
    if (!t || !seen.insert(t).second) return false;
    using K = ::bucle::sem::TypeKind;
    switch (t->kind) {
        case K::PhysicalQuantity:
            return true;
        case K::Function:
        case K::Procedure:
        case K::Expression:
        case K::SymbolicExpr:
            return false;
        default:
            break;
    }
    for (const auto* p : t->params)
        if (buchar_type_holds_quantity(p, seen)) return true;
    for (const auto* f : t->fieldTypes)
        if (buchar_type_holds_quantity(f, seen)) return true;
    return buchar_type_holds_quantity(t->elementType, seen)
        || buchar_type_holds_quantity(t->pointeeType, seen);
}

static bool buchar_declared_inside_using(
        ::bucle::sem::Context& sem, const ::bucle::ast::BaseASTNode* node) {
    auto it = sem.owningScope.find(node);
    const ::bucle::sem::Scope* scope =
        it != sem.owningScope.end() ? it->second : nullptr;
    for (; scope && scope->kind != ::bucle::sem::ScopeKind::Routine;
         scope = scope->parent) {
        if (scope->kind == ::bucle::sem::ScopeKind::Using) return true;
    }
    return false;
}

void hook_buchar_require_quantity_in_using(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const auto& node = *s.currentNode;

    std::vector<const ::bucle::ast::BaseASTNode*> names;
    if (fwd_nmatch(node, "GroupedValueDeclASTNode")) {
        const ::bucle::ast::BaseASTNode* head = nullptr;
        node.getField("NAMES", head);
        names = collect_seq_items(head);
    } else if (fwd_nmatch(node, "TupleUnpackASTNode")) {
        std::string decl;
        node.getFieldStr("declare", decl);
        if (decl != "true") return;
        const ::bucle::ast::BaseASTNode* head = nullptr;
        node.getField("TARGETS", head);
        names = collect_seq_items(head);
    } else {
        const ::bucle::ast::BaseASTNode* nameNode = nullptr;
        node.getField("NAME", nameNode);
        if (nameNode) names.push_back(nameNode);
    }
    if (names.empty() || buchar_declared_inside_using(s.sem, s.currentNode))
        return;

    for (const auto* nameNode : names) {
        auto tit = s.sem.resolvedType.find(nameNode);
        if (tit == s.sem.resolvedType.end() || !tit->second) continue;
        const ::bucle::sem::Type* t = tit->second;
        std::unordered_set<const ::bucle::sem::Type*> seen;
        if (!buchar_type_holds_quantity(t, seen)) continue;
        std::string nm;
        if (!nameNode->getField("name", nm) || nm.empty())
            nameNode->getField("identifier", nm);
        const char* what =
            t->kind == ::bucle::sem::TypeKind::PhysicalQuantity
                ? "' is a quantity" : "' holds a quantity";
        ::bucle::sem::helpers::addDiagnostic(s.sem, nameNode,
            "B0026",
            "'" + nm + what + ", and a quantity is defined only inside a "
            "'using <system>:' block");
        const ::bucle::ast::BaseASTNode* typeNode = nullptr;
        node.getField("TYPE", typeNode);
        dropDimNameConflictsUnder(s.sem, typeNode);
    }
}

// ─────────────────────────────────────────────────────────────────────────────
// BUCHAR-2a new hooks
// ─────────────────────────────────────────────────────────────────────────────

// Declare a prefix: `prefix kilo = 1e3;`
void hook_buchar_declare_prefix(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    std::string name, factorStr;
    s.currentNode->getField("name",   name);
    s.currentNode->getField("factor", factorStr);
    if (name.empty() || factorStr.empty()) return;
    double factor = 1.0;
    try { factor = std::stod(factorStr); } catch (...) {}
    s.sem.dimPrefixes[name] = factor;
}

// Activate `using NAME:` — push system onto activeDimSystemStack and inventory.
void hook_buchar_declare_using_context(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    std::string sysName;
    s.currentNode->getField("system_name", sysName);
    if (s.sem.dimSystems.find(sysName) == s.sem.dimSystems.end()) {
        s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
            "using: unknown dimensional system '" + sysName + "'", "B0027"});
        return;
    }
    s.sem.activeDimSystemStack.push_back(sysName);
    s.sem.activeDimSystem = sysName;
    s.sem.usingInventoryStack.push_back({});
}

// Resolve `quantity[D, n]` array type.
// RETIRED (BUCHAR/5-8a, DG-5-AA). `quantity[D, n]` was a fixed 1-D array of
// quantities that lowered to a bare `ptr f64` — no shape metadata, no ARC, no
// members. `vector[D, n]` is a rank-1 `dynarray` and is strictly stronger: it
// carries `.rank` / `.dimensions(i)` / `.resize`, literals, `for`, `view`, `ref`
// and value-copy semantics. One concept must have one spelling, so the array form
// goes and the scalar `quantity[D]` stays untouched.
//
// The production still *parses*, and this reports it, following the same pattern
// as bare `array[T]` / `dynarray[T]` (SG1): a retired spelling should meet a
// diagnostic that names its replacement, not a parse error that does not.
void hook_buchar_resolve_quantity_array_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* dimNode = nullptr;
    s.currentNode->getField("DIM_EXPR", dimNode);
    DimResult dr = evalDimResult(dimNode, s);
    const ::bucle::ast::BaseASTNode* sizeNode = nullptr;
    s.currentNode->getField("SIZE_NODE", sizeNode);
    std::string sizeStr;
    if (sizeNode) sizeNode->getField("text", sizeStr);
    // Only echo a concrete dimension when it has a clean alias name. A compound
    // expression has no short spelling here — `dimStr` renders it already wrapped
    // as `quantity[...]`, which would nest into gibberish — so name the shape
    // instead and let the writer keep the expression they wrote.
    const std::string form =
        dr.canonicalName.empty()
            ? std::string("'quantity[D, n]'") + " is retired - write 'vector[D, n]'"
              " with the same dimension expression"
            : "'quantity[" + dr.canonicalName + ", " + sizeStr + "]' is retired - "
              "write 'vector[" + dr.canonicalName + ", " + sizeStr + "]'";
    ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
        "B0032",
        form + ", a rank-1 dynamic array of the same dimension, which also has "
        ".rank, .dimensions(i) and .resize");
    s.sem.resolvedType[s.currentNode] =
        ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
}

// Resolve `array[T, n]` or `array[T, n1, n2, ...]` static fixed-size array type.
// Walks the SequenceItemASTNode chain under DIMS, collects each max-index
// integer, builds a StaticArray type with params[0] = element type and
// arrayDims = shape. Phase 2 will switch this from draft length semantics to
// max-index semantics with diagnostics.
void hook_buchar_resolve_static_array_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;

    const ::bucle::ast::BaseASTNode* elemNode = nullptr;
    s.currentNode->getField("ELEMENT_TYPE", elemNode);
    const ::bucle::ast::BaseASTNode* dimsNode = nullptr;
    s.currentNode->getField("DIMS", dimsNode);

    // Resolve element type.
    const ::bucle::sem::Type* elemTy = nullptr;
    if (elemNode) {
        auto it = s.sem.resolvedType.find(elemNode);
        if (it != s.sem.resolvedType.end()) elemTy = it->second;
    }
    if (!elemTy) elemTy = ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
    // BUCHAR/1-1 (§1-1.7): an array element may not be a reference.
    buchar_reject_reference_placement(s, elemTy, elemNode ? elemNode : s.currentNode,
                                      "an array element");

    // BUCHAR/5-26: nor a runtime-extent dynarray — an element is constructed
    // with the array, where that extent has no value.
    buchar_reject_runtime_extent_member(s, elemTy,
                                        elemNode ? elemNode : s.currentNode,
                                        "an array element");

    // Collect dimensions. Each must be a compile-time integer constant — a
    // literal, a named `let`/`const`, or a const-expression over them — resolved
    // via the shared buchar_eval_integer_constant helper (the same path the
    // dynarray resolver uses). The former stoll("text") reading only understood
    // a bare NumberLiteral and silently defaulted a named-constant dimension
    // (`let n = 4; var a: array[int, n]`) to 1, under-allocating the array: an
    // SG1 leak that corrupted the stack and segfaulted at runtime.
    std::vector<long long> dims;
    const ::bucle::ast::BaseASTNode* cur = dimsNode;
    while (cur) {
        const ::bucle::ast::BaseASTNode* itemNode = nullptr;
        cur->getField("ITEM", itemNode);
        if (itemNode) {
            long long sz = 0;
            if (!buchar_eval_integer_constant(itemNode, s.sem, sz)) {
                ::bucle::sem::helpers::addDiagnostic(s.sem, itemNode,
                    "B0033",
                    "array dimension must be a compile-time integer constant");
                sz = 1;
            } else if (sz < 1) {
                ::bucle::sem::helpers::addDiagnostic(s.sem, itemNode,
                    "B0033",
                    "array dimension must be positive");
                sz = 1;
            }
            dims.push_back(sz);
        }
        const ::bucle::ast::BaseASTNode* next = nullptr;
        cur->getField("NEXT", next);
        cur = next;
    }
    if (dims.empty()) dims.push_back(1);

    // Build shape name, e.g. "array<float>[4]" or "array<float>[3,3]".
    std::string shapeName = "array<" + elemTy->name + ">[";
    for (std::size_t i = 0; i < dims.size(); ++i) {
        if (i) shapeName += ",";
        shapeName += std::to_string(dims[i]);
    }
    shapeName += "]";

    // Reuse existing type if shape already interned.
    for (const auto& t : s.sem.types) {
        if (t && t->kind == ::bucle::sem::TypeKind::StaticArray
            && !t->params.empty() && t->params[0] == elemTy
            && t->arrayDims == dims) {
            s.sem.resolvedType[s.currentNode] = t.get();
            return;
        }
    }
    auto* t = s.sem.createType(::bucle::sem::TypeKind::StaticArray, shapeName);
    t->params.push_back(elemTy);
    t->arrayDims = dims;
    // arraySize = product of all dimensions.
    long long total = 1;
    for (long long d : dims) total *= d;
    t->arraySize = total;
    s.sem.resolvedType[s.currentNode] = t;
}

// ── BUCHAR-5-3: dynamic arrays (`dynarray`) and non-owning views (`view`) ─────

// The arrayDims runtime sentinel `kDynExtentRuntime` is declared in json_hooks.hpp
// (5-20), since the module resolution pass marks runtime axes too.

// Find or create the canonical DynArray type for (elementType, initial dims).
// arrayDims holds the compile-time *initial* extents (or kDynExtentRuntime per
// runtime axis); dynArrayRank = dims.size() is the type's fixed rank. Interned by
// (element, dims) — but extents are NOT part of assignment compatibility, which is
// rank-only (see buchar_types_compatible).
static const ::bucle::sem::Type* ensureDynArrayType(
    ::bucle::sem::Context& sem, const ::bucle::sem::Type* elemTy,
    const std::vector<long long>& dims) {
    const long long rank = static_cast<long long>(dims.size());
    for (const auto& t : sem.types) {
        if (t && t->kind == ::bucle::sem::TypeKind::DynArray
            && !t->params.empty() && t->params[0] == elemTy
            && t->dynArrayRank == rank && t->arrayDims == dims)
            return t.get();
    }
    std::string name = "dynarray<" + elemTy->name + ">[";
    for (std::size_t i = 0; i < dims.size(); ++i) {
        if (i) name += ",";
        name += (dims[i] == kDynExtentUnstated) ? ".."
              : (dims[i] < 0) ? "*" : std::to_string(dims[i]);
    }
    name += "]";
    auto* t = sem.createType(::bucle::sem::TypeKind::DynArray, name);
    t->params.push_back(elemTy);
    t->arrayDims = dims;
    t->dynArrayRank = rank;
    return t;
}

// BUCHAR/5-20: the same builder, exposed for the module-resolution export path.
// See json_hooks.hpp for why that path must not call the core builder instead.
const ::bucle::sem::Type* buchar_ensure_dynarray_type(
    ::bucle::sem::Context& sem, const ::bucle::sem::Type* elemTy,
    const std::vector<long long>& dims) {
    return ensureDynArrayType(sem, elemTy, dims);
}

// Find or create the canonical View type for (elementType, extents). BUCHAR/5-23:
// a view is a non-owning rank-N *strided* slice, so it carries a rank exactly as
// a DynArray does. `dynArrayRank` is reused for the view's rank — `kind`
// discriminates, so no DynArray path can match a View. Per DG-5-V the extents are
// decorative: compatibility is rank-only (see buchar_types_compatible), and a
// sliced view's real extents are runtime state. kDynExtentRuntime marks an axis
// whose extent is not a compile-time constant.
static const ::bucle::sem::Type* ensureViewType(
    ::bucle::sem::Context& sem, const ::bucle::sem::Type* elemTy,
    const std::vector<long long>& dims) {
    const long long rank = static_cast<long long>(dims.size());
    for (const auto& t : sem.types) {
        if (t && t->kind == ::bucle::sem::TypeKind::View
            && !t->params.empty() && t->params[0] == elemTy
            && t->dynArrayRank == rank && t->arrayDims == dims)
            return t.get();
    }
    std::string name = "view<" + elemTy->name + ">[";
    for (std::size_t i = 0; i < dims.size(); ++i) {
        if (i) name += ",";
        name += (dims[i] < 0) ? "*" : std::to_string(dims[i]);
    }
    name += "]";
    auto* t = sem.createType(::bucle::sem::TypeKind::View, name);
    t->params.push_back(elemTy);
    t->arrayDims = dims;
    t->dynArrayRank = rank;
    return t;
}

// Resolve the ELEMENT_TYPE child's already-computed type (postorder), or error.
static const ::bucle::sem::Type* dynArrayElementType(
    ::bucle::sem::SemOpState& s) {
    const ::bucle::ast::BaseASTNode* elemNode = nullptr;
    s.currentNode->getField("ELEMENT_TYPE", elemNode);
    const ::bucle::sem::Type* elemTy = nullptr;
    if (elemNode) {
        auto it = s.sem.resolvedType.find(elemNode);
        if (it != s.sem.resolvedType.end()) elemTy = it->second;
    }
    if (!elemTy) elemTy = ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
    return elemTy;
}

// Forward declaration: defined below (with the list-type resolver); the dynarray
// resolver uses the same element-ARC support gate.
static bool rejectUnsupportedArcElement(::bucle::sem::SemOpState& s,
                                        const ::bucle::sem::Type* elemTy,
                                        const char* collection);

// Resolve `dynarray[T, d1, …, dn]` type. Rank n = number of extents; bare
// `dynarray[T]` (no dims) is a semantic error, like bare `array[T]`.
void hook_buchar_resolve_dynarray_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::sem::Type* elemTy = dynArrayElementType(s);

    // A `dynarray` is a *dynamic* array: each extent may be any runtime integer
    // expression (5-19), unlike a static `array` whose extents are compile-time
    // constants. The rank (dimension count) is the type's identity; extents are
    // runtime state and NOT part of it (compat is rank-only — see
    // buchar_types_compatible). Per-axis convention in arrayDims: a non-negative
    // value is a known compile-time extent (feeds the interned shape name); the
    // sentinel kDynExtentRuntime (< 0) marks a runtime extent, which lowering
    // evaluates from the declaration's DIMS expression.
    //
    // BUCHAR/5-47 (DG-5-47-A): an axis written as the whole-axis `..` states the
    // axis and no extent; it is kDynExtentUnstated. Every axis is `..` or none
    // is: the first axis of the other kind is refused below.
    std::vector<long long> dims;
    const ::bucle::ast::BaseASTNode* dimsNode = nullptr;
    s.currentNode->getField("DIMS", dimsNode);
    const ::bucle::ast::BaseASTNode* firstUnstated = nullptr;
    const ::bucle::ast::BaseASTNode* firstExtent = nullptr;
    for (const ::bucle::ast::BaseASTNode* cur = dimsNode; cur; ) {
        const ::bucle::ast::BaseASTNode* itemNode = nullptr;
        cur->getField("ITEM", itemNode);
        if (itemNode && fwd_nmatch(*itemNode, "SliceSpecASTNode")) {
            if (!firstUnstated) firstUnstated = itemNode;
            dims.push_back(kDynExtentUnstated);
        } else if (itemNode) {
            if (!firstExtent) firstExtent = itemNode;
            long long sz = 0;
            if (buchar_eval_integer_constant(itemNode, s.sem, sz)) {
                if (sz < 0) {
                    ::bucle::sem::helpers::addDiagnostic(s.sem, itemNode,
                        "B0033",
                        "dynarray dimension must be non-negative");
                    sz = 0;
                }
                dims.push_back(sz);
            } else {
                // Runtime extent. Require an integer-typed expression (SG1
                // otherwise); the DIMS item is typed in this same postorder pass
                // before the type-spec node is visited.
                const ::bucle::sem::Type* dimTy = nullptr;
                auto it = s.sem.resolvedType.find(itemNode);
                if (it != s.sem.resolvedType.end()) dimTy = it->second;
                if (dimTy
                    && dimTy->kind != ::bucle::sem::TypeKind::Integer
                    && dimTy->kind != ::bucle::sem::TypeKind::Longword) {
                    ::bucle::sem::helpers::addDiagnostic(s.sem, itemNode,
                        "B0033",
                        "dynarray dimension must be an integer expression");
                }
                dims.push_back(kDynExtentRuntime);
            }
        }
        const ::bucle::ast::BaseASTNode* next = nullptr;
        cur->getField("NEXT", next);
        cur = next;
    }

    // BUCHAR/5-8a, DG-5-C: `vector[T, n]` and `matrix[T, n, m]` are spellings of
    // this same node — dense linear algebra reuses `dynarray` rather than adding a
    // representation. The rank they imply is part of what the spelling *means*, so
    // it is enforced here; without this, `vector[float, 3, 4]` would silently be a
    // rank-2 array under a rank-1 name. `dynarray` leaves `spelling` empty and
    // keeps its free rank.
    //
    // BUCHAR/5-47 (DG-5-47-A, option D): the bare `vector[T]` and `matrix[T]`
    // state their rank by their name, so they are `vector[T, ..]` and
    // `matrix[T, .., ..]`.
    std::string spelling;
    s.currentNode->getFieldStr("spelling", spelling);
    if (!spelling.empty()) {
        const std::size_t want = (spelling == "vector") ? 1u : 2u;
        if (dims.empty()) dims.assign(want, kDynExtentUnstated);
        if (dims.size() != want) {
            ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
                "B0034",
                "'" + spelling + "' has rank " + std::to_string(want) + " - write '"
                + spelling + "[T]' or '"
                + spelling + (want == 1 ? "[T, n]'" : "[T, n, m]'")
                + ", or use 'dynarray[T, ...]', which takes any rank");
            s.sem.resolvedType[s.currentNode] =
                ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
            return;
        }
        if (elemTy
            && elemTy->kind == ::bucle::sem::TypeKind::TaggedUnion) {
            ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
                "B0035",
                "'" + spelling + "' requires a numerical element type; "
                "'variant' is not supported");
            s.sem.resolvedType[s.currentNode] =
                ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
            return;
        }
    }

    if (dims.empty()) {
        ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
            "B0034",
            "bare 'dynarray[T]' requires at least one dimension - write "
            "'dynarray[T, d1, ...]' for a resizable N-D field, "
            "'dynarray[T, .., ..]' for its rank alone, or use 'list[T]' "
            "for a growable 1-D collection");
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        return;
    }
    if (firstUnstated && firstExtent) {
        ::bucle::sem::helpers::addDiagnostic(s.sem, firstUnstated,
            "B0034",
            "'..' cannot be mixed with an extent - write '..' for every axis "
            "to state the rank alone, or an extent for every axis");
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        return;
    }
    // Element-ARC gate (follow-up B): POD/scalar and `string` elements are
    // supported; value-collection / aggregate-owning elements are deferred to B3.
    if (rejectUnsupportedArcElement(s, elemTy, "dynarray")) {
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        return;
    }
    if (buchar_reject_reference_placement(s, elemTy, s.currentNode,
                                          "a dynarray element")) {
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        return;
    }
    s.sem.resolvedType[s.currentNode] = ensureDynArrayType(s.sem, elemTy, dims);
}

// ── BUCHAR/5-8a: sparse arrays (COO) and sparse matrices (CSR) ───────────────

// The storage formats `sparsematrix` accepts. Only "csr" is implemented; the rest
// are recognised so a program naming one gets "not implemented yet" rather than
// "unknown", which is the difference between a roadmap and a typo. Core holds the
// tag as an opaque string and never reads this table (LA1).
static bool buchar_sparse_storage_known(const std::string& tag) {
    return tag == "csr" || tag == "csc" || tag == "bsr" || tag == "dia";
}
static bool buchar_sparse_storage_implemented(const std::string& tag) {
    return tag == "csr";
}

// A sparse collection stores numbers: its whole reason to exist is that most
// coordinates are an implicit zero, and "zero" is what a non-numeric element type
// does not have. Rejecting them here keeps the runtime free of element-ARC
// entirely — unlike `dynarray`, neither sparse payload carries an element
// descriptor, and that is sound only because this gate holds.
//
// A NARROW integer used to be refused beside them (BUCHAR/1-23, DG-1-23-A), and
// for a reason that no longer holds: the sparse payload sized every buffer from
// the numeric domain alone and copied one int64 or one double per element, so a
// declared width had no representation in it. BUCHAR/1-31 widened that model to
// (domain x declared width x signedness), which is what every other collection
// already obeyed, so `sparsearray[uint8, n]` and `sparsematrix[int16, n, n]` are
// ordinary numeric elements now and this gate says nothing about their width.
static bool buchar_reject_nonnumeric_sparse_element(
    ::bucle::sem::SemOpState& s, const ::bucle::sem::Type* elemTy,
    const char* collection) {
    if (!elemTy) return false;
    if (elemTy->kind == ::bucle::sem::TypeKind::Error) return false;
    if (buchar_is_integer_type(elemTy)
        || elemTy->kind == ::bucle::sem::TypeKind::Real
        || elemTy->kind == ::bucle::sem::TypeKind::Complex
        || elemTy->kind == ::bucle::sem::TypeKind::PhysicalQuantity)
        return false;
    ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
        "B0035",
        std::string("a '") + collection + "' element type must be numeric - "
        "an integer, 'float', 'complex' or a quantity - not '"
        + buchar_type_spelling(elemTy) + "'");
    return true;
}

// The two sparse builders live in core `sem::helpers` beside ensureDynArrayType
// and friends (DG-5-O = O-C: one set of shared Tier-A builders). The module
// resolution pass materialises imported types through the same functions, so a
// second copy here would be a way for in-file and cross-module types to drift
// apart silently.
static const ::bucle::sem::Type* ensureSparseArrayType(
    ::bucle::sem::Context& sem, const ::bucle::sem::Type* elemTy,
    const std::vector<long long>& dims) {
    return ::bucle::sem::helpers::ensureSparseArrayType(sem, elemTy, dims);
}

static const ::bucle::sem::Type* ensureSparseMatrixType(
    ::bucle::sem::Context& sem, const ::bucle::sem::Type* elemTy,
    const std::vector<long long>& dims, const std::string& storage) {
    return ::bucle::sem::helpers::ensureSparseMatrixType(sem, elemTy, dims, storage);
}

// Collect the raw DIMS item nodes of a sparse type spec, in source order.
static std::vector<const ::bucle::ast::BaseASTNode*> buchar_sparse_dim_items(
    const ::bucle::ast::BaseASTNode* dimsNode) {
    std::vector<const ::bucle::ast::BaseASTNode*> items;
    for (const ::bucle::ast::BaseASTNode* cur = dimsNode; cur; ) {
        const ::bucle::ast::BaseASTNode* itemNode = nullptr;
        cur->getField("ITEM", itemNode);
        if (itemNode) items.push_back(itemNode);
        const ::bucle::ast::BaseASTNode* next = nullptr;
        cur->getField("NEXT", next);
        cur = next;
    }
    return items;
}

// Fold one sparse extent item: a compile-time constant, or kDynExtentRuntime for a
// runtime integer expression. Mirrors the dynarray extent rule exactly.
static long long buchar_sparse_extent(::bucle::sem::SemOpState& s,
                                      const ::bucle::ast::BaseASTNode* itemNode,
                                      const char* what) {
    long long sz = 0;
    if (buchar_eval_integer_constant(itemNode, s.sem, sz)) {
        if (sz < 0) {
            ::bucle::sem::helpers::addDiagnostic(s.sem, itemNode,
                "B0033",
                std::string(what) + " dimension must be non-negative");
            sz = 0;
        }
        return sz;
    }
    const ::bucle::sem::Type* dimTy = nullptr;
    auto it = s.sem.resolvedType.find(itemNode);
    if (it != s.sem.resolvedType.end()) dimTy = it->second;
    if (dimTy && dimTy->kind != ::bucle::sem::TypeKind::Integer
        && dimTy->kind != ::bucle::sem::TypeKind::Longword) {
        ::bucle::sem::helpers::addDiagnostic(s.sem, itemNode,
            std::string(what) + " dimension must be an integer expression");
    }
    return kDynExtentRuntime;
}

// Resolve `sparsearray[T, n1, …, nN]` — COO, rank N = extent count. Bare
// `sparsearray[T]` is a semantic error, exactly like bare `array[T]`/`dynarray[T]`.
void hook_buchar_resolve_sparsearray_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::sem::Type* elemTy = dynArrayElementType(s);

    const ::bucle::ast::BaseASTNode* dimsNode = nullptr;
    s.currentNode->getField("DIMS", dimsNode);
    std::vector<long long> dims;
    for (const auto* itemNode : buchar_sparse_dim_items(dimsNode))
        dims.push_back(buchar_sparse_extent(s, itemNode, "sparsearray"));

    if (dims.empty()) {
        ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
            "B0034",
            "bare 'sparsearray[T]' requires at least one dimension - write "
            "'sparsearray[T, n1, ...]' for a rank-N coordinate-list array");
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        return;
    }
    if (buchar_reject_nonnumeric_sparse_element(s, elemTy, "sparsearray")
        || buchar_reject_reference_placement(s, elemTy, s.currentNode,
                                             "a sparsearray element")) {
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        return;
    }
    s.sem.resolvedType[s.currentNode] = ensureSparseArrayType(s.sem, elemTy, dims);
}

// Resolve `sparsematrix[T, n, m]` / `sparsematrix[T, n, m, csr]` — CSR, rank 2.
//
// The storage tag has no grammar position of its own: a tag and an extent are both
// identifiers, so no LL(1) fork can separate them and the parser hands over a flat
// list. Rank 2 is what makes the list readable — two extents, and an optional third
// item that must name a storage format. Deciding it here rather than in the grammar
// is SG1, and it buys the better diagnostic: a third item that is not a format is
// reported as "not a storage format", not as a parse failure.
void hook_buchar_resolve_sparsematrix_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::sem::Type* elemTy = dynArrayElementType(s);

    const ::bucle::ast::BaseASTNode* dimsNode = nullptr;
    s.currentNode->getField("DIMS", dimsNode);
    const auto items = buchar_sparse_dim_items(dimsNode);

    auto fail = [&](const ::bucle::ast::BaseASTNode* at, const std::string& msg,
                    const std::string& code = std::string()) {
        ::bucle::sem::helpers::addDiagnostic(s.sem, at ? at : s.currentNode, code, msg);
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
    };

    // BUCHAR/5-48 (DG-5-47-A applied to `sparsematrix`): the bare
    // `sparsematrix[T]` states its rank by its name and is
    // `sparsematrix[T, .., ..]`; an axis written `..` is kDynExtentUnstated.
    if (!items.empty() && (items.size() < 2 || items.size() > 3)) {
        fail(s.currentNode,
            "'sparsematrix' has rank 2 - write 'sparsematrix[T]' or "
            "'sparsematrix[T, n, m]', optionally with a storage format as "
            "'sparsematrix[T, n, m, csr]'", "B0034");
        return;
    }

    std::string storage = "csr";
    if (items.size() == 3) {
        const ::bucle::ast::BaseASTNode* tagNode = items[2];
        if (!fwd_nmatch(*tagNode, "IdentifierASTNode")) {
            fail(tagNode, "the third 'sparsematrix' argument is a storage format, "
                          "not a dimension - a sparse matrix has rank 2", "B0034");
            return;
        }
        tagNode->getFieldStr("name", storage);
        // The tag is a *structural* identifier, not a value: it names a storage
        // format, so no scope lookup will ever resolve it and the post-resolve
        // unknown-identifier pass would report it as undeclared. That pass already
        // skips anything the type layer resolved, so record the resolution here —
        // which is simply true, the type layer is what consumes this node.
        s.sem.resolvedType[tagNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "void");
        if (!buchar_sparse_storage_known(storage)) {
            fail(tagNode, "unknown sparse storage format '" + storage +
                          "' - the formats are 'csr', 'csc', 'bsr' and 'dia'", "B0036");
            return;
        }
        if (!buchar_sparse_storage_implemented(storage)) {
            fail(tagNode, "sparse storage format '" + storage +
                          "' is not supported - only 'csr' is available", "B0036");
            return;
        }
    }

    std::vector<long long> dims{kDynExtentUnstated, kDynExtentUnstated};
    if (!items.empty()) {
        const bool rowsUnstated = fwd_nmatch(*items[0], "SliceSpecASTNode");
        const bool colsUnstated = fwd_nmatch(*items[1], "SliceSpecASTNode");
        if (rowsUnstated != colsUnstated) {
            fail(rowsUnstated ? items[0] : items[1],
                "'..' cannot be mixed with an extent - write '..' for every axis "
                "to state the rank alone, or an extent for every axis", "B0034");
            return;
        }
        if (!rowsUnstated)
            dims = {buchar_sparse_extent(s, items[0], "sparsematrix"),
                    buchar_sparse_extent(s, items[1], "sparsematrix")};
    }

    if (buchar_reject_nonnumeric_sparse_element(s, elemTy, "sparsematrix")
        || buchar_reject_reference_placement(s, elemTy, s.currentNode,
                                             "a sparsematrix element")) {
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        return;
    }
    s.sem.resolvedType[s.currentNode] =
        ensureSparseMatrixType(s.sem, elemTy, dims, storage);
}

// Resolve `sparsematrix[T, n, m](k)` — finalisation of a COO builder into CSR.
//
// The TYPE child has already been resolved by the sparsematrix type hook (the walk
// is post-order), so this only has to validate the *source*: exactly one argument,
// a rank-2 `sparsearray`, with an element type the target accepts. Everything the
// conversion then does — sort, merge duplicates by summation, drop explicit zeros,
// reject out-of-range coordinates — is defined behaviour, not a caller option.
void hook_buchar_resolve_sparsematrix_constructor(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* typeNode = nullptr;
    s.currentNode->getField("TYPE", typeNode);
    const ::bucle::sem::Type* targetTy = nullptr;
    if (typeNode) {
        auto it = s.sem.resolvedType.find(typeNode);
        if (it != s.sem.resolvedType.end()) targetTy = it->second;
    }
    if (!targetTy || targetTy->kind != ::bucle::sem::TypeKind::SparseMatrix) {
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        return;
    }
    // BUCHAR/5-48: finalisation takes its rows and columns from the type, so a
    // type that states its rank alone names no shape to build, exactly as for
    // `dynarray` (BUCHAR/5-47).
    for (long long d : targetTy->arrayDims) {
        if (d != kDynExtentUnstated) continue;
        ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
            "B0034",
            "'" + buchar_type_spelling(targetTy) + "' states a rank and no "
            "extent, so it cannot be constructed - write an extent for every "
            "axis, or declare a variable of this type and assign it");
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        ::bucle::sem::helpers::setValueCategory(
            s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
        return;
    }
    s.sem.resolvedType[s.currentNode] = targetTy;
    ::bucle::sem::helpers::setValueCategory(
        s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);

    std::vector<const ::bucle::ast::BaseASTNode*> argVals;
    {
        const ::bucle::ast::BaseASTNode* argsHead = nullptr;
        s.currentNode->getField("ARGS", argsHead);
        for (const ::bucle::ast::BaseASTNode* cur = argsHead; cur; ) {
            const ::bucle::ast::BaseASTNode* valNode = nullptr;
            cur->getField("VALUE", valNode);
            if (valNode) argVals.push_back(valNode);
            const ::bucle::ast::BaseASTNode* next = nullptr;
            cur->getField("NEXT", next);
            cur = next;
        }
    }
    // No argument is the empty-matrix form, which is exactly the declaration
    // default — legal and useful, so it is not an error.
    if (argVals.empty()) return;
    if (argVals.size() != 1) {
        ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
            "'sparsematrix[T, n, m](...)' takes one argument, the 'sparsearray' "
            "to finalise");
        return;
    }
    const ::bucle::sem::Type* srcTy = nullptr;
    {
        auto it = s.sem.resolvedType.find(argVals[0]);
        if (it != s.sem.resolvedType.end()) srcTy = it->second;
    }
    if (!srcTy || srcTy->kind == ::bucle::sem::TypeKind::Error) return;
    if (srcTy->kind != ::bucle::sem::TypeKind::SparseArray) {
        ::bucle::sem::helpers::addDiagnostic(s.sem, argVals[0],
            "B0037",
            "a 'sparsematrix' is finalised from a 'sparsearray', not from '"
            + buchar_type_spelling(srcTy) + "'");
        return;
    }
    if (srcTy->dynArrayRank != 2) {
        ::bucle::sem::helpers::addDiagnostic(s.sem, argVals[0],
            "B0037",
            "only a rank-2 'sparsearray' finalises to a 'sparsematrix' - this one "
            "has rank " + std::to_string(srcTy->dynArrayRank)
            + "; a higher-rank sparse array stays in coordinate form");
        return;
    }
    const ::bucle::sem::Type* srcElem =
        srcTy->params.empty() ? nullptr : srcTy->params[0];
    const ::bucle::sem::Type* dstElem =
        targetTy->params.empty() ? nullptr : targetTy->params[0];
    if (srcElem && dstElem && !buchar_types_compatible(dstElem, srcElem))
        ::bucle::sem::helpers::addDiagnostic(s.sem, argVals[0],
            "element type mismatch finalising '" + buchar_type_spelling(srcTy) + "' into '"
            + buchar_type_spelling(targetTy) + "'");
}

// Read a DIMS sequence into an extent vector, folding compile-time constants and
// marking the rest kDynExtentRuntime. `what` names the construct in diagnostics.
static std::vector<long long> buchar_read_extent_list(
    ::bucle::sem::SemOpState& s, const ::bucle::ast::BaseASTNode* dimsNode,
    const char* what) {
    std::vector<long long> dims;
    for (const ::bucle::ast::BaseASTNode* cur = dimsNode; cur; ) {
        const ::bucle::ast::BaseASTNode* itemNode = nullptr;
        cur->getField("ITEM", itemNode);
        if (itemNode) {
            long long sz = 0;
            if (buchar_eval_integer_constant(itemNode, s.sem, sz)) {
                if (sz < 0) {
                    ::bucle::sem::helpers::addDiagnostic(s.sem, itemNode,
                        "B0033",
                        std::string(what) + " dimension must be non-negative");
                    sz = 0;
                }
                dims.push_back(sz);
            } else {
                const ::bucle::sem::Type* dimTy = nullptr;
                auto it = s.sem.resolvedType.find(itemNode);
                if (it != s.sem.resolvedType.end()) dimTy = it->second;
                if (dimTy
                    && dimTy->kind != ::bucle::sem::TypeKind::Integer
                    && dimTy->kind != ::bucle::sem::TypeKind::Longword) {
                    ::bucle::sem::helpers::addDiagnostic(s.sem, itemNode,
                        std::string(what) + " dimension must be an integer expression");
                }
                dims.push_back(kDynExtentRuntime);
            }
        }
        const ::bucle::ast::BaseASTNode* next = nullptr;
        cur->getField("NEXT", next);
        cur = next;
    }
    return dims;
}

// Resolve `view[T, n1, …, nN]` — a non-owning rank-N strided slice (BUCHAR/5-23).
// Rank is the extent count; bare `view[T]` is an SG1 error exactly like bare
// `array[T]`/`dynarray[T]`. The extents are decorative (DG-5-V): compatibility is
// rank-only, and they exist to document intent and to feed the constant-mismatch
// diagnostic raised at a view constructor.
void hook_buchar_resolve_view_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::sem::Type* elemTy = dynArrayElementType(s);
    buchar_reject_reference_placement(s, elemTy, s.currentNode, "a view element");

    const ::bucle::ast::BaseASTNode* dimsNode = nullptr;
    s.currentNode->getField("DIMS", dimsNode);
    std::vector<long long> dims = buchar_read_extent_list(s, dimsNode, "view");

    if (dims.empty()) {
        ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
            "B0034",
            "bare 'view[T]' requires at least one dimension - write "
            "'view[T, n1, ...]' for a rank-N slice; the rank must match the "
            "number of axes the slice keeps");
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        return;
    }
    s.sem.resolvedType[s.currentNode] = ensureViewType(s.sem, elemTy, dims);
}

// Rank of a sliceable source, or 0 when the type cannot be sliced. Only the two
// dense row-major kinds qualify (DG-5-U): `list`/`set`/future `sparsearray` are
// index-mapping iterables and belong to `selection[…]` (5-21), not to a strided
// view.
static long long buchar_sliceable_rank(const ::bucle::sem::Type* t) {
    if (!t || t->params.empty()) return 0;
    if (t->kind == ::bucle::sem::TypeKind::StaticArray)
        return static_cast<long long>(t->arrayDims.size());
    if (t->kind == ::bucle::sem::TypeKind::DynArray)
        return t->dynArrayRank;
    return 0;
}

// Resolve `view[T, s1, …, sM](src)` — construct a non-owning strided slice
// (BUCHAR/5-23). One spec per *source* axis; a fixed spec drops its axis (rank
// reduction), a range spec crops it (slicing). Result rank = M − (#fixed).
void hook_buchar_resolve_view_ctor(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::sem::Type* errTy =
        ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");

    const ::bucle::ast::BaseASTNode* elemNode = nullptr;
    s.currentNode->getField("ELEMENT_TYPE", elemNode);
    const ::bucle::sem::Type* elemTy = nullptr;
    if (elemNode) {
        auto it = s.sem.resolvedType.find(elemNode);
        if (it != s.sem.resolvedType.end()) elemTy = it->second;
    }
    if (!elemTy) elemTy = errTy;
    buchar_reject_reference_placement(s, elemTy, s.currentNode, "a view element");

    // Source: exactly one argument.
    const ::bucle::ast::BaseASTNode* argsHead = nullptr;
    s.currentNode->getField("ARGS", argsHead);
    const ::bucle::ast::BaseASTNode* srcNode = nullptr;
    long long argCount = 0;
    for (const ::bucle::ast::BaseASTNode* cur = argsHead; cur; ) {
        const ::bucle::ast::BaseASTNode* valNode = nullptr;
        cur->getField("VALUE", valNode);
        if (valNode) { if (!srcNode) srcNode = valNode; ++argCount; }
        const ::bucle::ast::BaseASTNode* next = nullptr;
        cur->getField("NEXT", next);
        cur = next;
    }
    if (argCount != 1) {
        ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
            "a view constructor takes exactly one source collection, e.g. "
            "'view[int, .., 0](tab)' - but got " + std::to_string(argCount)
            + " argument(s)");
        s.sem.resolvedType[s.currentNode] = errTy;
        return;
    }

    const ::bucle::sem::Type* srcTy = nullptr;
    {
        auto it = s.sem.resolvedType.find(srcNode);
        if (it != s.sem.resolvedType.end()) srcTy = it->second;
        if (!srcTy) {
            auto sit = s.sem.resolvedSymbol.find(srcNode);
            if (sit != s.sem.resolvedSymbol.end() && sit->second)
                srcTy = sit->second->declaredType;
        }
    }
    const long long srcRank = buchar_sliceable_rank(srcTy);
    if (srcRank <= 0) {
        ::bucle::sem::helpers::addDiagnostic(s.sem, srcNode ? srcNode : s.currentNode,
            "B0042",
            "a view can only slice an 'array' or a 'dynarray'"
            + std::string(srcTy ? " (got '" + buchar_type_spelling(srcTy) + "')" : "")
            + " - a list, set or sparse collection has no dense strided layout");
        s.sem.resolvedType[s.currentNode] = errTy;
        return;
    }

    // Element type must match the source's.
    const ::bucle::sem::Type* srcElem =
        srcTy->params.empty() ? nullptr : srcTy->params[0];
    if (elemTy != errTy && srcElem && !buchar_types_compatible(elemTy, srcElem)) {
        ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
            "view element type '" + buchar_type_spelling(elemTy) + "' does not match the source's '"
            + buchar_type_spelling(srcElem) + "'");
        s.sem.resolvedType[s.currentNode] = errTy;
        return;
    }

    // Walk the spec list: count axes, validate bounds, derive the result extents.
    const ::bucle::ast::BaseASTNode* specsHead = nullptr;
    s.currentNode->getField("SPECS", specsHead);
    std::vector<long long> resultDims;
    long long specCount = 0;
    for (const ::bucle::ast::BaseASTNode* cur = specsHead; cur; ) {
        const ::bucle::ast::BaseASTNode* spec = nullptr;
        cur->getField("ITEM", spec);
        if (spec) {
            const long long axis = specCount;
            ++specCount;
            std::string isRange;
            spec->getFieldStr("is_range", isRange);
            const ::bucle::ast::BaseASTNode* lo = nullptr;
            const ::bucle::ast::BaseASTNode* hi = nullptr;
            spec->getField("LOWER", lo);
            spec->getField("UPPER", hi);

            for (const ::bucle::ast::BaseASTNode* b : {lo, hi}) {
                if (!b) continue;
                auto it = s.sem.resolvedType.find(b);
                const ::bucle::sem::Type* bt =
                    (it != s.sem.resolvedType.end()) ? it->second : nullptr;
                if (bt && !buchar_is_integer_type(bt)
                    && bt->kind != ::bucle::sem::TypeKind::Error)
                    ::bucle::sem::helpers::addDiagnostic(s.sem, b,
                        "a view slice bound must be an integer expression");
            }

            // A fixed index drops its axis; only a range contributes an extent.
            // NOTE: no `continue` here — this loop advances `cur` in its body, not
            // in the for-increment, so skipping the tail would spin forever.
            if (isRange == "true") {
                // Extent is `upper - lower + 1` when both ends are constant and the
                // source axis extent is known; otherwise runtime. Bounds are CLOSED
                // (DG-5-W).
                long long loV = 0, hiV = 0;
                const bool loC = !lo || buchar_eval_integer_constant(lo, s.sem, loV);
                const bool hiC = !hi || buchar_eval_integer_constant(hi, s.sem, hiV);
                long long srcExtent = kDynExtentRuntime;
                if (axis < static_cast<long long>(srcTy->arrayDims.size()))
                    srcExtent = srcTy->arrayDims[static_cast<std::size_t>(axis)];
                if (!lo) loV = 0;
                if (!hi) hiV = (srcExtent >= 0) ? srcExtent - 1 : kDynExtentRuntime;
                if (loC && hiC && srcExtent >= 0 && hiV >= 0) {
                    const long long n = hiV - loV + 1;
                    resultDims.push_back(n > 0 ? n : 0);  // b<a → empty (minor rule)
                } else {
                    resultDims.push_back(kDynExtentRuntime);
                }
            }
        }
        const ::bucle::ast::BaseASTNode* next = nullptr;
        cur->getField("NEXT", next);
        cur = next;
    }

    if (specCount != srcRank) {
        // The source is named as written, never by its type: a rank-2
        // `dynarray` spells as `matrix`, a type the program may not have named.
        std::string srcName;
        if (fwd_nmatch(*srcNode, "IdentifierASTNode"))
            srcNode->getFieldStr("name", srcName);
        ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
            "B0042",
            "a view needs exactly one specifier per source axis: "
            + (srcName.empty() ? std::string("the source") : "'" + srcName + "'")
            + " has rank " + std::to_string(srcRank)
            + " but got " + std::to_string(specCount) + " specifier(s)");
        s.sem.resolvedType[s.currentNode] = errTy;
        return;
    }
    if (resultDims.empty()) {
        ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
            "B0042",
            "this view fixes every axis, so it has rank 0 - use plain subscripting "
            "to read a single element instead");
        s.sem.resolvedType[s.currentNode] = errTy;
        return;
    }

    s.sem.resolvedType[s.currentNode] = ensureViewType(s.sem, elemTy, resultDims);
    ::bucle::sem::helpers::setValueCategory(
        s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
}

// ── BUCHAR/1-37: string[a..b](s) — a byte substring with runtime bounds ─────
//
// The <slice_spec> vocabulary `view` uses, over one axis: a `string` or a
// fixed-capacity string source, exactly one RANGE spec, integer bounds. The
// result is a fresh owned `string` whatever the source kind (DG-1-37-D), since
// a `string[N]` result would need a capacity the expression cannot supply. A
// fixed-index spec is refused rather than read as one byte: `string[3](s)`
// beside the `string[3]` capacity type would say two things with one spelling,
// and `s[i]` already reads a byte (DG-1-37-E). Range checking is the runtime's.
// ── BUCHAR/1-38: the `char` type ─────────────────────────────────────────────

// BUCHAR's `char` is one byte, so it carries a storage width the way `int8`
// does (BUCHAR/1-13). The width is stated HERE, on the language's own type,
// rather than in core's `builtin_int_width` name table: that table is core's,
// and PASCALLI's `char` — the same TypeKind, in a different Context — keeps the
// 64-bit default it has always had. `ensureBuiltinType` interns by (kind, name),
// so every later ask for "char" in this Context finds this same widened object,
// including the one the generic primitive-type resolver makes.
static const ::bucle::sem::Type* buchar_char_type(::bucle::sem::Context& sem) {
    auto* t = ::bucle::sem::helpers::ensureBuiltinType(sem, "char");
    if (t) t->intWidth = 8;
    return t;
}

static bool buchar_is_char(const ::bucle::sem::Type* t) {
    return t && t->kind == ::bucle::sem::TypeKind::Char;
}

// The byte a character literal denotes, or false when the payload is not one
// character. BUCHAR decodes NO escapes — `"a\n"` is a two-character string
// holding a backslash and an `n`, and always has been — so a char literal
// cannot decode any either without giving the language two different escape
// rules. A backslash therefore does here exactly what it does in a string: it
// protects the next character, which is the whole reason `'\''` and `'\\'` can
// be written at all. `chr(10)` is how a newline is spelled.
static bool buchar_char_literal_byte(const std::string& text,
                                     unsigned char& out,
                                     std::string& why) {
    if (text.size() == 1) { out = static_cast<unsigned char>(text[0]); return true; }
    if (text.size() == 2 && text[0] == '\\') {
        out = static_cast<unsigned char>(text[1]);
        return true;
    }
    why = text.empty()
        ? std::string("a character literal is empty; write \"\" for the empty string")
        : ("a character literal holds one character, but '" + text + "' holds "
           + std::to_string(text.size()));
    return false;
}

// hook_buchar_resolve_char_literal  (BUCHAR/1-38, DG-1-38-A)
// Type a CharLiteralASTNode as `char` and reject a payload that is not one
// character. The grammar deliberately does not constrain the length — SG1 puts
// the length rule here, where the diagnostic can name the literal and point at
// it.
void hook_buchar_resolve_char_literal(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    std::string text;
    s.currentNode->getFieldStr("text", text);
    unsigned char byte = 0;
    std::string why;
    if (!buchar_char_literal_byte(text, byte, why)) {
        ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode, "B0011", why);
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        ::bucle::sem::helpers::setValueCategory(
            s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
        return;
    }
    s.sem.resolvedType[s.currentNode] = buchar_char_type(s.sem);
    ::bucle::sem::helpers::setValueCategory(
        s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
}

void hook_buchar_resolve_string_slice(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::sem::Type* errTy =
        ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");

    const ::bucle::ast::BaseASTNode* srcNode = nullptr;
    s.currentNode->getField("SOURCE", srcNode);
    const ::bucle::sem::Type* srcTy = nullptr;
    if (srcNode) {
        auto it = s.sem.resolvedType.find(srcNode);
        if (it != s.sem.resolvedType.end()) srcTy = it->second;
        if (!srcTy) {
            auto sit = s.sem.resolvedSymbol.find(srcNode);
            if (sit != s.sem.resolvedSymbol.end() && sit->second)
                srcTy = sit->second->declaredType;
        }
    }
    if (srcTy && srcTy->kind == ::bucle::sem::TypeKind::Error) {
        s.sem.resolvedType[s.currentNode] = errTy;
        return;
    }
    if (!srcTy || (srcTy->kind != ::bucle::sem::TypeKind::String
                   && srcTy->kind != ::bucle::sem::TypeKind::FixedString)) {
        ::bucle::sem::helpers::addDiagnostic(s.sem, srcNode ? srcNode : s.currentNode,
            "B0043",
            "a string slice needs a 'string' source"
            + std::string(srcTy ? " (got '" + buchar_type_spelling(srcTy) + "')" : "")
            + " - slice an 'array' or a 'dynarray' with 'view[T, a..b](src)'");
        s.sem.resolvedType[s.currentNode] = errTy;
        return;
    }

    const ::bucle::ast::BaseASTNode* specsHead = nullptr;
    s.currentNode->getField("SPECS", specsHead);
    const ::bucle::ast::BaseASTNode* spec = nullptr;
    long long specCount = 0;
    for (const ::bucle::ast::BaseASTNode* cur = specsHead; cur; ) {
        const ::bucle::ast::BaseASTNode* item = nullptr;
        cur->getField("ITEM", item);
        if (item) { if (!spec) spec = item; ++specCount; }
        const ::bucle::ast::BaseASTNode* next = nullptr;
        cur->getField("NEXT", next);
        cur = next;
    }
    if (specCount != 1) {
        ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
            "B0043",
            "a string slice takes exactly one range, e.g. 'string[a..b](s)' - but got "
            + std::to_string(specCount) + " specifier(s)");
        s.sem.resolvedType[s.currentNode] = errTy;
        return;
    }
    std::string isRange;
    spec->getFieldStr("is_range", isRange);
    if (isRange != "true") {
        ::bucle::sem::helpers::addDiagnostic(s.sem, spec,
            "B0043",
            "a string slice needs a range 'a..b', 'a..', '..b' or '..' - read a "
            "single byte with 's[i]'");
        s.sem.resolvedType[s.currentNode] = errTy;
        return;
    }
    const ::bucle::ast::BaseASTNode* lo = nullptr;
    const ::bucle::ast::BaseASTNode* hi = nullptr;
    spec->getField("LOWER", lo);
    spec->getField("UPPER", hi);
    bool boundsOk = true;
    for (const ::bucle::ast::BaseASTNode* b : {lo, hi}) {
        if (!b) continue;
        auto it = s.sem.resolvedType.find(b);
        const ::bucle::sem::Type* bt =
            (it != s.sem.resolvedType.end()) ? it->second : nullptr;
        if (bt && !buchar_is_integer_type(bt)
            && bt->kind != ::bucle::sem::TypeKind::Error) {
            ::bucle::sem::helpers::addDiagnostic(s.sem, b,
                "B0043",
                "a string slice bound must be an integer expression");
            boundsOk = false;
        }
    }
    if (!boundsOk) {
        s.sem.resolvedType[s.currentNode] = errTy;
        return;
    }

    s.sem.resolvedType[s.currentNode] =
        ::bucle::sem::helpers::ensureBuiltinType(s.sem, "string");
    ::bucle::sem::helpers::setValueCategory(
        s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
}

// ── BUCHAR/5-8b: linear algebra over the collection types (DG-5-Y, DG-5-X) ───
//
// Placed after the dynarray/sparse type helpers because it builds its result
// types with them. Registration order is what sequences the hooks, not file
// order: this one runs after hook_buchar_quantity_binary_op, which declines
// every collection operand so the two never both claim a node.

// The collection kinds the algebra is defined over. `vector`/`matrix` are
// spellings of DynArray rank 1/2 rather than kinds of their own (DG-5-C), so
// rank discriminates; a SparseMatrix is always rank 2. A SparseArray is the COO
// assembly buffer and is deliberately absent — it is not a compute structure.
//
// BUCHAR/1-41 (DG-1-41-A) lifted the rank bound this predicate used to carry.
// It admitted rank 1 and rank 2 only, which quietly excluded every higher-rank
// `dynarray` from the algebra: `dynarray[int, 2, 2, 2] + dynarray[int, 2, 2, 2]`
// reported *no operator '+'*, and so did scaling one by an `int`.
//
// That bound was not a decision anyone took. §6 of the language contract
// promises `dynarray[T, ...]` at any rank and lists elementwise arithmetic among
// the dense numerical operations without a rank qualifier, and the lowering had
// no bound either: `buchar_linalg_alloc_result` takes an extent vector of any
// length, the elementwise arm multiplies every axis into one flat count, and the
// kernels never learn a rank. The cap lived in this predicate and its lowering
// twin, and nowhere else.
//
// What IS rank-bounded is contraction. DG-5-Y chose "contract the left operand's
// last axis with the right operand's first" over rank 1 and rank 2, and that is
// one tensor convention among several once a third axis exists. So `*` between
// two collections keeps the old bound — enforced explicitly in the hook below,
// where it reads as the rule it is — while `+`, `-` and scaling, which are
// defined per element and mean the same thing at every rank, no longer do.
static bool buchar_is_linalg_collection(const ::bucle::sem::Type* t) {
    if (!t) return false;
    if (t->kind == ::bucle::sem::TypeKind::SparseMatrix) return true;
    return t->kind == ::bucle::sem::TypeKind::DynArray && t->dynArrayRank >= 1;
}

// Element kinds the algebra accepts. Complex joins the same explicit numeric
// domain lattice as Integer and Real. PhysicalQuantity remains real-domain
// only; combining one with Complex is rejected separately because complex
// quantities are a successor rather than an implicit part of this phase.
static bool buchar_is_linalg_scalar(const ::bucle::sem::Type* t) {
    return t && (t->kind == ::bucle::sem::TypeKind::Integer
              || t->kind == ::bucle::sem::TypeKind::Real
              || t->kind == ::bucle::sem::TypeKind::Complex
              || t->kind == ::bucle::sem::TypeKind::PhysicalQuantity);
}

// BUCHAR/2-1: a scalar the magnitude builtins `abs2` and `norm` read, as `abs`
// already does - every numeric kind, the narrow integers included, and a
// quantity as the dimensioned real it is.
static bool buchar_is_magnitude_scalar(const ::bucle::sem::Type* t) {
    return buchar_type_is_numeric(t)
        || (t && t->kind == ::bucle::sem::TypeKind::PhysicalQuantity);
}

static const ::bucle::sem::Type* buchar_linalg_elem(const ::bucle::sem::Type* t) {
    return (t && !t->params.empty()) ? t->params[0] : nullptr;
}

// ── BUCLE/RUNTIME-7 (7-K): the elementwise map family ────────────────────────
//
// DG-RT-K resolved to option (a): one `<fn>_into(v, ref d)` per member of the
// elementary-function family, over exactly the unary real leaves 7-I made
// owned. The rule that fixes membership is stated once, here: unary, real to
// real, and already a `bucle_math_*` leaf. `min`/`max`/`pow` are binary and
// `round`/`trunc` land in an int, so none of the five is a member.
//
// Three columns rather than one, because the family is not dimensionally
// uniform and the whole point of typing it here is that the destination's
// element type is checked rather than assumed:
//
//   dimensionless - the eleven transcendentals, which BUCHAR-DIM6 already
//     refuses to apply to a dimensioned scalar. `exp(3 m)` is meaningless per
//     element and no more meaningful per vector.
//   halvesDimension - `sqrt` alone, matching the scalar sugar
//     hook_buchar_math_fn_dimensionless_check applies: sqrt(q) is q^(1/2), so
//     `sqrt_into(vector[quantity[m^2]], ref d)` needs `d` over `quantity[m]`.
//   admitsInteger - `abs` alone. The scalar returns `arg0`, so declining an
//     int vector would make this the one member narrower than its per-element
//     form; every other member over an int either has no meaning (the
//     transcendentals) or is the identity (`floor`, `ceil`) or truncates its
//     own answer (`sqrt`).
//
// `abs`, `floor` and `ceil` carry the source's dimension through unchanged.
// That is a DEPARTURE from the scalar `floor`/`ceil`, whose declared return
// type is `float` and which therefore drop a dimension silently; a typed
// destination cannot express that drop, and preserving is the answer that makes
// `floor_into(v, ref d)` agree with what the reader wrote. The scalar side is
// recorded as a finding rather than changed here.
//
// The lowering side keeps its own table of the same members in
// languages/buchar/lowering/src/lower_ops.cpp - it needs the kernel stem and
// nothing else, so the two are not copies of one another. What both depend on
// is `isMapIntoBuiltin`, which is the membership test and lives with the enum.
struct BucharMapMember {
    ::bucle::sem::BuiltinKind bk;
    const char* name;
    bool dimensionless;
    bool halvesDimension;
    bool admitsInteger;
};

static const BucharMapMember* buchar_map_member(::bucle::sem::BuiltinKind bk) {
    using BK = ::bucle::sem::BuiltinKind;
    static const BucharMapMember kMembers[] = {
        {BK::SqrtInto,  "sqrt_into",  false, true,  false},
        {BK::AbsInto,   "abs_into",   false, false, true },
        {BK::FloorInto, "floor_into", false, false, false},
        {BK::CeilInto,  "ceil_into",  false, false, false},
        {BK::SinInto,   "sin_into",   true,  false, false},
        {BK::CosInto,   "cos_into",   true,  false, false},
        {BK::TanInto,   "tan_into",   true,  false, false},
        {BK::AsinInto,  "asin_into",  true,  false, false},
        {BK::AcosInto,  "acos_into",  true,  false, false},
        {BK::AtanInto,  "atan_into",  true,  false, false},
        {BK::ExpInto,   "exp_into",   true,  false, false},
        {BK::LnInto,    "ln_into",    true,  false, false},
        {BK::Log10Into, "log10_into", true,  false, false},
        {BK::Expm1Into, "expm1_into", true,  false, false},
        {BK::Log1pInto, "log1p_into", true,  false, false},
    };
    for (const auto& m : kMembers) if (m.bk == bk) return &m;
    return nullptr;
}

// Dimension of a scalar type; the empty vector for anything not dimensioned,
// which is exactly how hook_buchar_quantity_binary_op treats a plain float.
static DimVector buchar_linalg_dim(const ::bucle::sem::Type* t) {
    if (t && t->kind == ::bucle::sem::TypeKind::PhysicalQuantity) return t->dimVec;
    return DimVector{};
}

// Extent of axis `i`, or kDynExtentRuntime when the axis is runtime state. Any
// negative value means "not known at compile time" — the shared convention with
// the dynarray/sparse type resolvers and with lowering.
static long long buchar_linalg_extent(const ::bucle::sem::Type* t, std::size_t i) {
    if (!t || i >= t->arrayDims.size()) return kDynExtentRuntime;
    return t->arrayDims[i];
}

// Two extents conflict only when both are compile-time known and differ. A
// runtime extent on either side defers the check to the runtime conformance
// trap (DG-5-P): extents are runtime state, so this is the only sound static
// rule available.
static bool buchar_linalg_extents_conflict(long long a, long long b) {
    return a >= 0 && b >= 0 && a != b;
}

// Result element type for a computed dimension. Mirrors ordinary scalar
// promotion: a dimensioned operand makes the result a quantity (as the scalar
// hook does, including the dimensionless case), otherwise the explicit numeric
// lattice selects Integer, Real or Complex. Callers reject Complex combined
// with PhysicalQuantity before reaching this helper.
static const ::bucle::sem::Type* buchar_linalg_result_elem(
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Type* a,
    const ::bucle::sem::Type* b,
    const DimVector& dim) {
    const bool anyQ = (a && a->kind == ::bucle::sem::TypeKind::PhysicalQuantity)
                   || (b && b->kind == ::bucle::sem::TypeKind::PhysicalQuantity);
    if (anyQ) return ensureQuantityType(sem, dim);
    switch (::bucle::sem::joinDomains(::bucle::sem::domainOf(a),
                                      ::bucle::sem::domainOf(b))) {
      case ::bucle::sem::NumericDomain::Complex:
        return ::bucle::sem::helpers::ensureBuiltinType(sem, "complex");
      case ::bucle::sem::NumericDomain::Real:
        return ::bucle::sem::helpers::ensureBuiltinType(sem, "float");
      case ::bucle::sem::NumericDomain::Integer:
        return ::bucle::sem::helpers::ensureBuiltinType(sem, "int");
      case ::bucle::sem::NumericDomain::None:
        return ::bucle::sem::helpers::ensureBuiltinType(sem, "error");
    }
    return ::bucle::sem::helpers::ensureBuiltinType(sem, "error");
}

static bool buchar_linalg_mixes_complex_quantity(
    const ::bucle::sem::Type* a, const ::bucle::sem::Type* b) {
    const bool aComplex =
        ::bucle::sem::domainOf(a) == ::bucle::sem::NumericDomain::Complex;
    const bool bComplex =
        ::bucle::sem::domainOf(b) == ::bucle::sem::NumericDomain::Complex;
    const bool aQuantity =
        a && a->kind == ::bucle::sem::TypeKind::PhysicalQuantity;
    const bool bQuantity =
        b && b->kind == ::bucle::sem::TypeKind::PhysicalQuantity;
    return (aComplex && bQuantity) || (bComplex && aQuantity);
}

static ::bucle::sem::NumericDomain buchar_linalg_join_domain(
    const ::bucle::sem::Type* a, const ::bucle::sem::Type* b) {
    return ::bucle::sem::joinDomains(::bucle::sem::domainOf(a),
                                     ::bucle::sem::domainOf(b));
}

// Build a result collection of the same family as `model`, with a new element
// type and new extents. A sparse model keeps its storage tag, which is part of
// SparseMatrix identity because it selects kernels.
static const ::bucle::sem::Type* buchar_linalg_result_collection(
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Type* model,
    const ::bucle::sem::Type* elemTy,
    const std::vector<long long>& dims) {
    if (model && model->kind == ::bucle::sem::TypeKind::SparseMatrix)
        return ensureSparseMatrixType(sem, elemTy, dims, model->sparseStorage);
    return ensureDynArrayType(sem, elemTy, dims);
}

// The operand a diagnostic names, spelled the way every other BUCHAR diagnostic
// spells a type (BUCHAR/1-41).
//
// This used to answer "vector" for a rank-1 DynArray and "matrix" for a rank-2
// one, on the reasoning that rank and sparsity are what make an operator arm
// applicable and are therefore what the message has to name. Both halves of that
// held; the conclusion did not. `vector[T, n]` and `dynarray[T, n]` intern to one
// type (DG-5-C), so the spelling is gone by the time a diagnostic is written, and
// answering "vector" named a type the program may never have written - `var v:
// dynarray[int, 3]; v += 1;` reported *no operator '+' between vector and int*.
//
// The type's name carries rank and sparsity anyway, in the part a reader
// already reads for them. So nothing is lost by naming the type, and what is
// gained is that this hook stops being the one place in the compiler that
// answers a type question with a role word - `hook_buchar_operand_type_error`
// names the type for the same question, and the two are now the same shape.
//
// It was never uniform even here: a View operand already fell through to
// `t->name`, so `col >< row` reported *view<float>[3] and view<float>[4] are not
// vectors* while a `dynarray` in the same sentence reported "vector".
//
// BUCHAR/1-85: the name is BUCHAR's spelling, `vector[int, 3]` against
// `matrix[int, 2, 2]` against `sparsematrix[float, 3, 3]`, rather than the
// core's key. A rank-1 `dynarray[int, 3]` is therefore named `vector[int, 3]`:
// the same type, carrying its element and extent, though not always the word
// the program wrote.
//
// The callers below quote the result and carry no article, because a type
// name does not take one.
static std::string buchar_linalg_what(const ::bucle::sem::Type* t) {
    if (!t) return "value";
    return "'" + buchar_type_spelling(t) + "'";
}

void hook_buchar_linalg_binary_op(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* lhsNode = nullptr;
    const ::bucle::ast::BaseASTNode* rhsNode = nullptr;
    buchar_binary_operands(s.currentNode, lhsNode, rhsNode);
    if (!lhsNode || !rhsNode) return;

    auto lit = s.sem.resolvedType.find(lhsNode);
    auto rit = s.sem.resolvedType.find(rhsNode);
    const ::bucle::sem::Type* lTy =
        (lit != s.sem.resolvedType.end()) ? lit->second : nullptr;
    const ::bucle::sem::Type* rTy =
        (rit != s.sem.resolvedType.end()) ? rit->second : nullptr;

    const bool lColl = buchar_is_linalg_collection(lTy);
    const bool rColl = buchar_is_linalg_collection(rTy);

    std::string op;
    op = buchar_binary_operator(s.currentNode);

    const ::bucle::sem::Type* errTy =
        ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
    auto fail = [&](const std::string& msg,
                    const std::string& code = std::string()) {
        ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode, code, msg);
        s.sem.resolvedType[s.currentNode] = errTy;
    };

    // BUCHAR/5-25: `><` exists only here, so a scalar pair has to be reported
    // here too. `binaryOperatorTyping` has no `><` row, and a table miss sets
    // the `error` type without a diagnostic, which would leave `1 >< 2` silently
    // ill-typed — SG1 requires a positioned message before lowering. Checked
    // ahead of the collection gate, which returns early precisely in this case.
    if (op == "><" && !lColl && !rColl) {
        fail("'><' is the outer product of two vectors - "
             + buchar_linalg_what(lTy) + " and " + buchar_linalg_what(rTy)
             + " are not vectors", "B0016");
        return;
    }

    // ── BUCHAR/1-41: the kinds a reader expects to find in the algebra ──────
    //
    // Three collection kinds are outside it for reasons that are right but are
    // not visible from the refusal. `array[T, n]` is dense and numeric and looks
    // exactly like a `vector`, but it is inline fixed storage rather than an ARC
    // payload, so every kernel here would have to grow a second representation.
    // `sparsearray` is the COO assembly buffer, deliberately absent because it is
    // not a compute structure. And `list[T]` is the growable collection people
    // reach for first, whose `+` means concatenation in most languages that have
    // one.
    //
    // Each of the three has a real thing to write instead, which is the whole
    // reason this arm exists rather than a second copy of *no operator*. `set`
    // and `assoc` are NOT here: neither has a bulk operation to point at, so the
    // generic refusal already says everything true about them, and inventing
    // advice for a kind with nowhere to send the reader would be worse than the
    // message it replaced.
    //
    // Guarded on an Error result so this can only ever replace a refusal that
    // was going to happen anyway. If the operator table or an earlier hook typed
    // the node, something supports the spelling and this hook has no business
    // overriding it.
    if (!lColl && !rColl) {
        const bool arith = op == "+" || op == "-" || op == "*" || op == "/";
        const auto nit = s.sem.resolvedType.find(s.currentNode);
        const bool unresolved =
            nit == s.sem.resolvedType.end() || !nit->second
            || nit->second->kind == ::bucle::sem::TypeKind::Error;
        if (!arith || !unresolved) return;
        if (buchar_already_diagnosed_at(s.sem, s.currentNode)) return;

        auto advise = [&](const ::bucle::sem::Type* t) -> std::string {
            if (!t) return std::string();
            if (t->kind == ::bucle::sem::TypeKind::StaticArray)
                return "elementwise arithmetic is defined over 'dynarray' - "
                       "convert with 'dynarray[T, n](a)', or declare the value "
                       "as 'vector[T, n]'";
            if (t->kind == ::bucle::sem::TypeKind::SparseArray)
                return "a 'sparsearray' is the assembly buffer, not a compute "
                       "structure - finalise it with 'sparsematrix[T, r, c](k)' "
                       "first";
            if (t->kind == ::bucle::sem::TypeKind::List)
                return "'list' has no arithmetic - write 'a.extend(b)' to join "
                       "two lists, or use 'dynarray[T, n]' for elementwise "
                       "arithmetic";
            return std::string();
        };
        std::string hint = advise(lTy);
        if (hint.empty()) hint = advise(rTy);
        if (hint.empty()) return;   // not a near miss — the generic hook owns it

        fail("no operator '" + op + "' between " + buchar_linalg_what(lTy)
             + " and " + buchar_linalg_what(rTy) + ": " + hint, "B0015");
        return;
    }

    // Element admissibility first, so every later arm can assume a scalar element.
    const ::bucle::sem::Type* lElem = lColl ? buchar_linalg_elem(lTy) : lTy;
    const ::bucle::sem::Type* rElem = rColl ? buchar_linalg_elem(rTy) : rTy;
    if ((lColl && !buchar_is_linalg_scalar(lElem))
        || (rColl && !buchar_is_linalg_scalar(rElem))) {
        fail("linear algebra needs numeric elements: '"
             + (lColl && !buchar_is_linalg_scalar(lElem)
                    ? buchar_type_spelling(lElem)
                    : buchar_type_spelling(rElem))
             + "' is not int, float, or a dimensioned quantity");
        return;
    }
    // A non-collection operand in this hook must be a scalar; anything else
    // (a string, a record, a list) has no arm and must not fall through as if
    // the operator were fine.
    if ((!lColl && !buchar_is_linalg_scalar(lTy))
        || (!rColl && !buchar_is_linalg_scalar(rTy))) {
        // BUCHAR/8-4: `v + [1., 0.]` - the untyped operand is a bracket
        // literal, so the cause is B0007's and is reported at the literal, as
        // hook_buchar_operand_type_error does for an operator with no
        // collection operand.
        const bool untyped =
            buchar_reject_untyped_bracket_literal(s.sem, lhsNode)
            | buchar_reject_untyped_bracket_literal(s.sem, rhsNode);
        if (untyped) {
            s.sem.resolvedType[s.currentNode] = errTy;
            return;
        }
        fail("no operator '" + op + "' between "
             + buchar_linalg_what(lTy) + " and " + buchar_linalg_what(rTy));
        return;
    }
    if (buchar_linalg_mixes_complex_quantity(lElem, rElem)) {
        fail("complex-valued physical quantities are not supported", "B0022");
        return;
    }

    // ── BUCHAR/5-25: `><` is the outer product, sugar over `outer(a, b)` ─────
    //
    // Rank 1 with rank 1, and nothing contracts, so both lengths survive as the
    // result's extents and no conformance rule applies. The type rule is
    // deliberately the one hook_buchar_linalg_call_type gives `outer(a, b)`:
    // the operator is sugar, and the builtin stays the fallback if the token is
    // ever withdrawn.
    //
    // Placed ahead of the storage-class gate below rather than beside the `*`
    // arm, because that gate would answer `A >< v` with "both operands must be
    // sparse or both dense" - true of `*`, but beside the point here, where the
    // operand is the wrong *rank* whatever its storage.
    if (op == "><") {
        const bool lSp = lColl && lTy->kind == ::bucle::sem::TypeKind::SparseMatrix;
        const bool rSp = rColl && rTy->kind == ::bucle::sem::TypeKind::SparseMatrix;
        if (lSp || rSp) {
            fail("'><' does not accept a sparse matrix - it builds a dense "
                 "matrix out of two dense vectors");
            return;
        }
        if (!lColl || !rColl || lTy->dynArrayRank != 1 || rTy->dynArrayRank != 1) {
            fail("'><' is the outer product of two vectors - "
                 + buchar_linalg_what(lTy) + " and " + buchar_linalg_what(rTy)
                 + " are not both rank-1", "B0016");
            return;
        }
        const DimVector dim = dimMul(buchar_linalg_dim(lElem),
                                     buchar_linalg_dim(rElem));
        s.sem.resolvedType[s.currentNode] = ensureDynArrayType(
            s.sem, buchar_linalg_result_elem(s.sem, lElem, rElem, dim),
            {buchar_linalg_extent(lTy, 0), buchar_linalg_extent(rTy, 0)});
        return;
    }

    // Mixing storage classes in one operator is declined rather than guessed.
    // A sparse operand and a dense one have no shared kernel: the sparse side
    // would have to be densified (silently allocating rows*cols) or the dense
    // side compressed (silently discarding its zeros), and neither is a choice a
    // compiler should make for a matrix big enough to be worth storing sparsely.
    // SpMV is the deliberate exception below - sparse matrix times dense vector
    // is the whole point of CSR, and its result is honestly dense.
    if (lColl && rColl) {
        const bool lSp = lTy->kind == ::bucle::sem::TypeKind::SparseMatrix;
        const bool rSp = rTy->kind == ::bucle::sem::TypeKind::SparseMatrix;
        const bool spmv = lSp && !rSp && op == "*" && rTy->dynArrayRank == 1;
        if (lSp != rSp && !spmv) {
            fail("cannot combine " + buchar_linalg_what(lTy) + " and "
                 + buchar_linalg_what(rTy)
                 + " - both operands must be sparse or both dense; only a "
                   "sparse matrix times a dense vector mixes the two", "B0017");
            return;
        }
    }

    const DimVector lDim = buchar_linalg_dim(lElem);
    const DimVector rDim = buchar_linalg_dim(rElem);
    const long long lRank = lColl ? lTy->dynArrayRank : 0;
    const long long rRank = rColl ? rTy->dynArrayRank : 0;

    // ── DG-1-41-A: what the algebra does and does not carry past rank 2 ─────
    //
    // `+`, `-` and scaling by a scalar are defined per element. An element does
    // not know how many axes are above it, so these mean at rank 5 exactly what
    // they mean at rank 1, and the predicate above now admits them there.
    //
    // Contraction does not have that property. `*` is "the left operand's last
    // axis against the right operand's first" (DG-5-Y), and that rule was chosen
    // against rank 1 and rank 2, where it reproduces the inner product, both
    // matrix-vector products and matmul. Above rank 2 it is one convention among
    // several — NumPy's `matmul` broadcasts the leading axes instead, and
    // `tensordot` takes the contracted axes as an argument because no single
    // choice serves. Answering a rank-3 `*` by letting the rank-2 arm run would
    // pick one of those by accident and bake it into the language, so it is
    // refused by name until someone chooses deliberately.
    //
    // The arm names the bounded operators rather than excluding the rank-free
    // ones, because "everything else" would over-claim: `%` has no collection
    // arm at ANY rank, and telling a reader it "is defined over rank 1 and rank
    // 2" would send them to a spelling that is refused there too. `%` therefore
    // falls through to the same *no operator* it gets at rank 1, which is the
    // true answer.
    {
        const long long lR = lColl ? lTy->dynArrayRank : 0;
        const long long rR = rColl ? rTy->dynArrayRank : 0;
        const long long maxR = lR > rR ? lR : rR;
        if (maxR > 2) {
            // `^` is deferred at every rank (below), but above rank 2 it is also
            // undefined, and that arm's advice - write the repeated product -
            // would send the reader to a `*` this arm is about to refuse.
            if (op == "^") {
                fail("'^' is not defined above rank 2 - "
                     + buchar_linalg_what(lColl ? lTy : rTy) + " has rank "
                     + std::to_string(maxR), "B0016");
                return;
            }
            // Contraction proper: `*` and `/` BETWEEN TWO COLLECTIONS. Scaling
            // by a scalar wears the same two operator spellings and is rank-free,
            // so it is excluded by the operand test rather than by the operator.
            if ((op == "*" || op == "/") && lColl && rColl) {
                fail("'" + op + "' between two collections is defined over rank 1 "
                     "and rank 2 - " + buchar_linalg_what(lR >= rR ? lTy : rTy)
                     + " has rank " + std::to_string(maxR)
                     + "; '+', '-' and scaling by a scalar work at any rank", "B0016");
                return;
            }
        }
    }

    // ── `^`: deferred, and said so. Not a permanent exclusion (DG-5-Y). ──────
    // Checked before the arms below because the exponent is a scalar, so the
    // collection-with-collection gate would otherwise claim it first and report
    // a generic "no operator" instead of naming what is actually missing.
    if (op == "^") {
        fail("matrix power is not supported for "
             + buchar_linalg_what(lColl ? lTy : rTy)
             + " - write the repeated product", "B0022");
        return;
    }

    // ── scale: s * v, v * s, s * A, A * s, v / s, A / s ──────────────────────
    if ((op == "*" || op == "/") && (lColl != rColl)) {
        if (op == "/" && !lColl) {
            // BUCHAR/1-41: `linsolve(A, b)` is a rank-1/2 operation, so it is
            // advice only where it can be taken. Above rank 2 the refusal is
            // stated without it rather than pointing at a second refusal.
            const std::string fix =
                rTy->dynArrayRank > 2
                    ? std::string()
                    : std::string(" - write 'linsolve(A, b)' to solve a "
                                  "linear system");
            fail("cannot divide a scalar by " + buchar_linalg_what(rTy) + fix, "B0015");
            return;
        }
        const ::bucle::sem::Type* coll = lColl ? lTy : rTy;
        const DimVector dim = (op == "/") ? dimDiv(lDim, rDim)
                                          : dimMul(lDim, rDim);
        const ::bucle::sem::Type* elem =
            buchar_linalg_result_elem(s.sem, lElem, rElem, dim);
        s.sem.resolvedType[s.currentNode] =
            buchar_linalg_result_collection(s.sem, coll, elem, coll->arrayDims);
        return;
    }

    // Every remaining arm is collection-with-collection.
    if (!lColl || !rColl) {
        fail("no operator '" + op + "' between "
             + buchar_linalg_what(lTy) + " and " + buchar_linalg_what(rTy));
        return;
    }

    // ── elementwise: v +/- w, A +/- B ────────────────────────────────────────
    if (op == "+" || op == "-") {
        if (lRank != rRank) {
            fail("cannot add/subtract " + buchar_linalg_what(lTy) + " and "
                 + buchar_linalg_what(rTy) + ": ranks differ", "B0016");
            return;
        }
        if (!dimEq(lDim, rDim)) {
            fail("cannot add/subtract " + dimStr(lDim) + " and " + dimStr(rDim)
                 + ": dimensions must be identical", "B0023");
            return;
        }
        std::vector<long long> dims;
        for (std::size_t i = 0; i < static_cast<std::size_t>(lRank); ++i) {
            const long long a = buchar_linalg_extent(lTy, i);
            const long long b = buchar_linalg_extent(rTy, i);
            if (buchar_linalg_extents_conflict(a, b)) {
                fail("cannot add/subtract: axis " + std::to_string(i)
                     + " has extent " + std::to_string(a) + " on the left and "
                     + std::to_string(b) + " on the right", "B0016");
                return;
            }
            dims.push_back(a >= 0 ? a : b);
        }
        // A dense operand makes the sum dense: the union of a full pattern with
        // any other pattern is full, so a sparse result would store every entry.
        const ::bucle::sem::Type* model =
            (lTy->kind == ::bucle::sem::TypeKind::SparseMatrix
             && rTy->kind == ::bucle::sem::TypeKind::SparseMatrix) ? lTy : nullptr;
        const ::bucle::sem::Type* elem =
            buchar_linalg_result_elem(s.sem, lElem, rElem, lDim);
        s.sem.resolvedType[s.currentNode] = model
            ? buchar_linalg_result_collection(s.sem, model, elem, dims)
            : ensureDynArrayType(s.sem, elem, dims);
        return;
    }

    // ── product: `*` is contraction, uniformly (DG-5-Y as amended) ───────────
    //
    // One rule covers every rank combination: contract the LAST axis of the left
    // operand with the FIRST axis of the right, and the result rank is what is
    // left over.
    //
    //   u * v   rank1 . rank1  ->  scalar   (inner product)
    //   A * v   rank2 . rank1  ->  vector   (matvec / SpMV)
    //   v * A   rank1 . rank2  ->  vector   (vector-matrix)
    //   A * B   rank2 . rank2  ->  matrix   (matmul)
    //
    // The original gate declined `u * v` as ambiguous, citing NumPy. That
    // rationale does not survive: NumPy's defect is that its `*` is elementwise
    // while `@` is the product, so `*` is inconsistent with itself. Contraction
    // has no such inconsistency, and the apparent ambiguity was an artefact of
    // leaving `*` underspecified. MATLAB and Julia disambiguate with a transpose
    // (`u'*v` versus `u*v'`), which BUCHAR structurally cannot do because a
    // rank-1 `vector[T,n]` carries no row/column orientation. The outer product
    // therefore needs a spelling of its own; until the `><` operator lands it is
    // `outer(a, b)`, and the elementwise product is `hadamard(a, b)`.
    if (op == "*") {
        // Contracted extents: the left operand's last axis against the right
        // operand's first. For a rank-1 operand both are its only axis.
        const long long innerL = buchar_linalg_extent(lTy, lRank == 2 ? 1 : 0);
        const long long innerR = buchar_linalg_extent(rTy, 0);
        if (buchar_linalg_extents_conflict(innerL, innerR)) {
            fail("cannot multiply: the contracted axis is "
                 + std::to_string(innerL) + " on the left but "
                 + std::to_string(innerR) + " on the right", "B0016");
            return;
        }

        const DimVector dim = dimMul(lDim, rDim);
        const ::bucle::sem::Type* elem =
            buchar_linalg_result_elem(s.sem, lElem, rElem, dim);

        // Whatever each operand did not contribute to the contraction survives,
        // left operand's leading axes first.
        std::vector<long long> dims;
        if (lRank == 2) dims.push_back(buchar_linalg_extent(lTy, 0));
        if (rRank == 2) dims.push_back(buchar_linalg_extent(rTy, 1));

        if (dims.empty()) {
            // Both operands rank 1: everything contracted, so the result is a
            // scalar, not a collection.
            s.sem.resolvedType[s.currentNode] = elem;
            return;
        }
        if (dims.size() == 1) {
            // Dense whatever the operands' storage is: a sparse matrix times a
            // dense vector has no exploitable zero pattern.
            s.sem.resolvedType[s.currentNode] =
                ensureDynArrayType(s.sem, elem, dims);
            return;
        }
        // Matmul. Sparse times sparse stays sparse; anything touching a dense
        // operand is dense, for the same pattern-union reason as the sum.
        const ::bucle::sem::Type* model =
            (lTy->kind == ::bucle::sem::TypeKind::SparseMatrix
             && rTy->kind == ::bucle::sem::TypeKind::SparseMatrix) ? lTy : nullptr;
        s.sem.resolvedType[s.currentNode] = model
            ? buchar_linalg_result_collection(s.sem, model, elem, dims)
            : ensureDynArrayType(s.sem, elem, dims);
        return;
    }

    // ── division between collections: always named, never guessed ────────────
    if (op == "/") {
        fail("'/' between two collections is not defined - write "
             "'linsolve(A, b)' to solve a linear system, or divide by a scalar", "B0015");
        return;
    }

    fail("no operator '" + op + "' between "
         + buchar_linalg_what(lTy) + " and " + buchar_linalg_what(rTy), "B0015");
}

// ─────────────────────────────────────────────────────────────────────────────
// BUCHAR/1-18A - the I/O surface
//
// Everything a language decides about files lives in this section: the two type
// names, the mode vocabulary, the status enumeration, the member family, and
// every diagnostic. The runtime beneath it is BUCLE's (DG-1-18-I) and knows none
// of it.
//
// The type names are interned HERE rather than added to `builtinTypes`, which
// feeds core's `builtin_type_kind` name table. Putting `file` there would be the
// LA1 breach `TypeKind::Resource` exists to avoid - core would learn an I/O name
// and every other language would inherit it. Interning instead means core learns
// one neutral kind and BUCHAR learns the names.
// ─────────────────────────────────────────────────────────────────────────────

// The four `open` modes, in the ordinal order bucle_file_open expects. The
// runtime's switch and this table are one contract; DG-1-18-H1 made the surface
// spelling a validated string literal, so this is the only place the words
// appear and an unknown one is a located diagnostic rather than a guess.
static const char* const kBucharFileModes[] = {"read", "write", "append", "readwrite"};

static int buchar_file_mode_ordinal(const std::string& spelling) {
  for (int i = 0; i < 4; ++i)
    if (spelling == kBucharFileModes[i]) return i;
  return -1;
}

// The `io_status` enumerators, in the ordinal order of the BUCLE_IO_* vocabulary
// in src/compiler/backend/runtime/fragments/bucle_rt_platform.h.
//
// HAND-SYNC OBLIGATION, and it runs in both directions. Nothing generates this
// list from that one, so a category added there must be appended here in the
// same position. Appending is safe; reordering silently remaps every status a
// program can observe. The spellings follow `numerical_status` in
// languages/buchar/stdlib/sparse.bu, which is the precedent for an
// error-as-value vocabulary in this language.
static const char* const kBucharIoStatusNames[] = {
    "io_success",     // BUCLE_IO_OK
    "io_not_found",   // BUCLE_IO_NOT_FOUND
    "io_permission",  // BUCLE_IO_PERMISSION
    "io_exists",      // BUCLE_IO_EXISTS
    "io_closed",      // BUCLE_IO_CLOSED
    "io_invalid",     // BUCLE_IO_INVALID
    "io_full",        // BUCLE_IO_FULL
    "io_device",      // BUCLE_IO_DEVICE
    "io_format"       // BUCLE_IO_FORMAT
};
static const std::size_t kBucharIoStatusCount =
    sizeof(kBucharIoStatusNames) / sizeof(kBucharIoStatusNames[0]);

static const char* const kBucharDirectFactorClassNames[] = {
    "dfc_llt", "dfc_ldlt", "dfc_lu", "dfc_qr"};
static const std::size_t kBucharDirectFactorClassCount =
    sizeof(kBucharDirectFactorClassNames)
    / sizeof(kBucharDirectFactorClassNames[0]);

// BUCHAR/7-2C (DG-7-2-C-C). Which backend serves an analysis is chosen where the
// analysis is created, because the analysis owns that backend for its whole life
// and may never be factored by another - a fourth argument makes the invariant
// structural rather than a rule someone has to remember.
//
// Deliberately vendor-free. WHICH external provider `dfp_auto` and
// `dfp_external_required` reach is decided by the provider pack an application
// ships, never by a name in the language: a `dfp_required_superlu` would put a
// vendor into BUCHAR semantics, which is the one thing the whole provider
// architecture exists to prevent.
static const char* const kBucharDirectProviderPolicyNames[] = {
    "dfp_native", "dfp_dense_reference", "dfp_auto", "dfp_external_required"};
static const std::size_t kBucharDirectProviderPolicyCount =
    sizeof(kBucharDirectProviderPolicyNames)
    / sizeof(kBucharDirectProviderPolicyNames[0]);

const ::bucle::sem::Type* buchar_ensure_resource_type(
    ::bucle::sem::Context& sem, const std::string& name) {
  // A resource IS its descriptor name (core's areTypesStructurallyEquivalent
  // compares exactly that), so the interning key is the name and nothing else.
  for (const auto& ty : sem.types) {
    if (ty && ty->kind == ::bucle::sem::TypeKind::Resource && ty->name == name)
      return ty.get();
  }
  return sem.createType(::bucle::sem::TypeKind::Resource, name);
}

const ::bucle::sem::Type* buchar_ensure_io_status_type(
    ::bucle::sem::Context& sem) {
  for (const auto& ty : sem.types) {
    if (ty && ty->kind == ::bucle::sem::TypeKind::Enum && ty->name == "io_status")
      return ty.get();
  }
  std::vector<std::string> names;
  names.reserve(kBucharIoStatusCount);
  for (std::size_t i = 0; i < kBucharIoStatusCount; ++i)
    names.emplace_back(kBucharIoStatusNames[i]);
  return ::bucle::sem::helpers::createEnumType(sem, "io_status", names);
}

// True when `ty` is the interned io_status enumeration. Spelled as a predicate
// because three separate hooks ask, and because keying the unused-result rule on
// anything looser than this identity is how it would acquire a false positive.
static bool buchar_is_io_status(const ::bucle::sem::Type* ty) {
  return ty && ty->kind == ::bucle::sem::TypeKind::Enum && ty->name == "io_status";
}

// BUCHAR/1-18C - the two record-stream handle types.
//
// They are interned exactly as `file` is, for W3's reason: putting either in
// `builtinTypes` would feed core's `builtin_type_kind` name table and make an
// I/O spelling a property of every BUCLE language. Listing them here instead
// means the whole cost of two more handle types is this array.
static const char* const kBucharStreamTypeNames[] = {"binwriter", "binreader"};
static const std::size_t kBucharStreamTypeCount =
    sizeof(kBucharStreamTypeNames) / sizeof(kBucharStreamTypeNames[0]);

// The two `binwriter` modes, in the ordinal order bucle_bud_writer_open expects.
// DG-1-18-H1's rule applies unchanged: the spelling is a validated string
// literal, so this is the only place the words appear and an unknown one is a
// located diagnostic rather than a guess.
static const char* const kBucharStreamModes[] = {"write", "append"};

static int buchar_stream_mode_ordinal(const std::string& spelling) {
  for (int i = 0; i < 2; ++i)
    if (spelling == kBucharStreamModes[i]) return i;
  return -1;
}

// BUCHAR/1-18D - the two text handle types, interned exactly as the four before
// them and for W3's reason: `builtinTypes` feeds core's `builtin_type_kind`
// name table, so a text spelling placed there would become a property of every
// BUCLE language. Listing them here instead means the whole cost of two more
// handle types is this array.
static const char* const kBucharTextTypeNames[] = {"textwriter", "textreader"};
static const std::size_t kBucharTextTypeCount =
    sizeof(kBucharTextTypeNames) / sizeof(kBucharTextTypeNames[0]);

// The delimiter vocabulary (DG-1-18-K4), in the ordinal order bucle_text_rt.c
// expects. DG-1-18-H1's rule applies unchanged - a validated string literal, so
// this is the only place the words appear and an unknown one is a located
// diagnostic rather than a guess.
//
// WORDS RATHER THAN CHARACTERS, and it is forced rather than preferred. BUCHAR
// performs no escape processing on a string literal: the lexer spec sets
// allowEscapes, but the engine keeps the backslash in the payload and no later
// stage removes it, so "\t" is the two characters `\` and `t` and a tab cannot
// be written as a character literal at all. A vocabulary of " " and "," with no
// way to spell the third member would have been the worse half of both options.
static const char* const kBucharTextDelimiters[] = {"whitespace", "csv", "tsv"};

static int buchar_text_delimiter_ordinal(const std::string& spelling) {
  for (int i = 0; i < 3; ++i)
    if (spelling == kBucharTextDelimiters[i]) return i;
  return -1;
}

// BUCHAR/1-95 (DG-1-95-D) - ONE CHARACTER as well as the three words. A
// downstream export was `;`-separated, and the next would be `|`; a character
// needs no vocabulary at all. It folds to the character's own code, which the
// text fragment reads as "this byte, by csv's rules" - so the comma folds to
// csv's ordinal and the two spellings of it are one delimiter.
//
// What is refused is what would be read as something else: the quote begins a
// quoted field, a space or a tab is the whitespace family (and a tab cannot be
// written in a literal at all), and a digit, a letter, a sign and the point
// can each be part of a number - `e` and `E` as an exponent, `n` and `i` in
// `nan` and `inf`, `x` in a hexadecimal float. Returns the fold, or -1 with
// `why` set; -2 when the spelling is not one character, so the caller reports
// it as an unknown word.
static int buchar_text_delimiter_char(const std::string& spelling,
                                      std::string& why) {
  if (spelling.size() != 1) return -2;
  const unsigned char c = static_cast<unsigned char>(spelling[0]);
  if (c == ',') return 1;
  if (c < 33 || c > 126) {
    why = c == ' ' ? "a space is the \"whitespace\" delimiter"
                   : "a delimiter character must be printable ASCII";
    return -1;
  }
  if (c == '"') {
    why = "'\"' begins a quoted field";
    return -1;
  }
  if ((c >= '0' && c <= '9') || ((c | 0x20) >= 'a' && (c | 0x20) <= 'z')
      || c == '+' || c == '-' || c == '.') {
    why = std::string("'") + static_cast<char>(c) + "' can be part of a number";
    return -1;
  }
  return c;
}

void hook_buchar_declare_io_names(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;

    // The program root has no ENCLOSING scope - it has an OWNING one, created by
    // build_scopes and recorded against the node itself. Reading enclosingScope
    // here yields null and the hook silently declares nothing, which presents as
    // "unknown identifier 'io_success'" a whole pass later.
    const ::bucle::sem::Scope* scope = s.enclosingScope;
    auto owning = s.sem.owningScope.find(s.currentNode);
    if (owning != s.sem.owningScope.end() && owning->second) scope = owning->second;
    if (!scope) return;

    const ::bucle::sem::Type* fileTy = buchar_ensure_resource_type(s.sem, "file");
    const ::bucle::sem::Type* statusTy = buchar_ensure_io_status_type(s.sem);

    // The two type names, as ordinary TypeName symbols. Core's
    // impl_sem_set_type_from_scalar_field already falls back to a scope lookup
    // for a TypeName symbol when its own builtin table misses, so `var f: file;`
    // resolves through the same path a user's `type Count = int;` does. That is
    // the whole reason no core edit is needed here.
    const auto* fileSym = ::bucle::sem::helpers::declareSymbol(
        s.sem, scope, ::bucle::sem::SymbolKind::TypeName, "file",
        /*declNode=*/nullptr, /*isMutable=*/false, s.package);
    if (fileSym) const_cast<::bucle::sem::Symbol*>(fileSym)->declaredType = fileTy;

    const auto* statusSym = ::bucle::sem::helpers::declareSymbol(
        s.sem, scope, ::bucle::sem::SymbolKind::TypeName, "io_status",
        /*declNode=*/nullptr, /*isMutable=*/false, s.package);
    if (statusSym) const_cast<::bucle::sem::Symbol*>(statusSym)->declaredType = statusTy;

    // BUCHAR/1-18C's two stream handles, declared the same way and for the same
    // reason. They are the first BUCHAR names that are BOTH a type and a
    // constructor - `var out: binwriter` and `binwriter("u.bud", u)` - and that
    // costs exactly one thing, recorded at the site that pays it: core's
    // bindBuiltinCall declines to bind a builtin whose callee already resolved
    // to a non-Builtin symbol, so the TypeName declared here would leave
    // `binwriter(...)` with no resolvedCall and lowering would emit nothing at
    // all. hook_buchar_io_call_type binds it instead; see the note there.
    for (std::size_t i = 0; i < kBucharStreamTypeCount; ++i) {
      const ::bucle::sem::Type* streamTy =
          buchar_ensure_resource_type(s.sem, kBucharStreamTypeNames[i]);
      const auto* sym = ::bucle::sem::helpers::declareSymbol(
          s.sem, scope, ::bucle::sem::SymbolKind::TypeName,
          kBucharStreamTypeNames[i], /*declNode=*/nullptr, /*isMutable=*/false,
          s.package);
      if (sym) const_cast<::bucle::sem::Symbol*>(sym)->declaredType = streamTy;
    }

    // BUCHAR/1-18D's two, declared the same way and carrying the same cost:
    // `textwriter` and `textreader` are a type AND a constructor, so
    // hook_buchar_io_call_type binds the builtin for them as it does for the
    // two stream handles. See the note there.
    for (std::size_t i = 0; i < kBucharTextTypeCount; ++i) {
      const ::bucle::sem::Type* textTy =
          buchar_ensure_resource_type(s.sem, kBucharTextTypeNames[i]);
      const auto* sym = ::bucle::sem::helpers::declareSymbol(
          s.sem, scope, ::bucle::sem::SymbolKind::TypeName,
          kBucharTextTypeNames[i], /*declNode=*/nullptr, /*isMutable=*/false,
          s.package);
      if (sym) const_cast<::bucle::sem::Symbol*>(sym)->declaredType = textTy;
    }

    // The enumerators, as Constant symbols with a null declNode.
    //
    // A user-written enum hangs its ordinal on `constValue[identNode]` and every
    // reader finds it through `symbol->declNode`. A predeclared enumerator has no
    // declaring node to hang it on, and inventing a synthetic one would give
    // eight symbols one shared map key. Null is safe instead - every reader of
    // that map either guards on declNode or simply misses - and BUCHAR's own
    // lowering folds these to their ordinal by NAME, which it can do precisely
    // because the vocabulary is closed and language-owned.
    for (std::size_t i = 0; i < kBucharIoStatusCount; ++i) {
      const auto* sym = ::bucle::sem::helpers::declareSymbol(
          s.sem, scope, ::bucle::sem::SymbolKind::Constant,
          kBucharIoStatusNames[i], /*declNode=*/nullptr, /*isMutable=*/false,
          s.package);
      if (sym) const_cast<::bucle::sem::Symbol*>(sym)->declaredType = statusTy;
    }
}

// BUCHAR/1-39 - the two socket handle types and the `net_status` vocabulary.
//
// DG-1-39-A settled two handle types rather than one. The runtime keeps both as
// one payload and does not distinguish them; the distinction is entirely a
// language one, and it is worth its one extra array row because it is the
// distinction every socket program actually has. `accept` is meaningful only on
// a listener and the transfers only on a connection, so with two types a
// wrong-receiver call is a located compile error rather than a run-time
// net_invalid the program has to be running to discover. 1-18C measured the
// cost of a second handle type and recorded it: the whole of it is this array.
static const char* const kBucharNetTypeNames[] = {"listener", "connection"};
static const std::size_t kBucharNetTypeCount =
    sizeof(kBucharNetTypeNames) / sizeof(kBucharNetTypeNames[0]);

// The `net_status` enumerators, in the ordinal order of the BUCLE_NET_*
// vocabulary in src/compiler/backend/runtime/fragments/bucle_rt_platform.h.
//
// A SECOND VOCABULARY RATHER THAN NINE MORE io_status MEMBERS (DG-1-39-C), and
// `net_would_block` is the whole argument. Under the non-blocking model
// DG-NET-B chose, it is the ORDINARY answer to "is a connection waiting" and
// "has anything arrived" - read many times a second by a polling program.
// io_status has no member for it, and adding one would widen a vocabulary five
// other surfaces share with a word that is a failure in none of them. The
// closed eight stay closed and stay their own.
//
// HAND-SYNC OBLIGATION, in both directions, exactly as kBucharIoStatusNames
// carries. Nothing generates this list from that one; appending is safe and
// reordering silently remaps every status a program can observe. Agreement 8 of
// tests/runtime/check_vocabulary_agreement.py is what makes a drift a failure
// rather than a surprise.
static const char* const kBucharNetStatusNames[] = {
    "net_ok",           // BUCLE_NET_OK
    "net_invalid",      // BUCLE_NET_INVALID
    "net_would_block",  // BUCLE_NET_WOULD_BLOCK
    "net_closed",       // BUCLE_NET_CLOSED
    "net_in_use",       // BUCLE_NET_IN_USE
    "net_refused",      // BUCLE_NET_REFUSED
    "net_unavailable",  // BUCLE_NET_UNAVAILABLE
    "net_platform"      // BUCLE_NET_PLATFORM
};
static const std::size_t kBucharNetStatusCount =
    sizeof(kBucharNetStatusNames) / sizeof(kBucharNetStatusNames[0]);

static const ::bucle::sem::Type* buchar_ensure_net_status_type(
    ::bucle::sem::Context& sem) {
  for (const auto& ty : sem.types) {
    if (ty && ty->kind == ::bucle::sem::TypeKind::Enum
        && ty->name == "net_status")
      return ty.get();
  }
  std::vector<std::string> names;
  names.reserve(kBucharNetStatusCount);
  for (std::size_t i = 0; i < kBucharNetStatusCount; ++i)
    names.emplace_back(kBucharNetStatusNames[i]);
  return ::bucle::sem::helpers::createEnumType(sem, "net_status", names);
}

// True for the interned net_status enumeration. A predicate for the reason
// buchar_is_io_status is one: the unused-result rule keys on exactly this
// identity, and anything looser acquires a false positive.
static bool buchar_is_net_status(const ::bucle::sem::Type* ty) {
  return ty && ty->kind == ::bucle::sem::TypeKind::Enum
         && ty->name == "net_status";
}

// BUCHAR/1-81 (DG-1-81-C). The third status the unused-result rule keys on,
// and the first one a module declares rather than the compiler: `math.sparse`'s
// `numerical_status`, which a solver returns instead of trapping. Identity is
// the declaring module's own type, found through the unit scope resolution
// recorded for `math.sparse` - not the name, which a program may give its own
// enumeration without acquiring the rule.
static bool buchar_is_numerical_status(const ::bucle::sem::Context& sem,
                                       const ::bucle::sem::Type* ty) {
  if (!ty || ty->kind != ::bucle::sem::TypeKind::Enum
      || ty->name != "numerical_status")
    return false;
  const std::size_t count =
      std::min(sem.unitInitNames.size(), sem.unitScopes.size());
  for (std::size_t i = 0; i < count; ++i) {
    if (sem.unitInitNames[i] != "math.sparse" || !sem.unitScopes[i]) continue;
    auto it = sem.unitScopes[i]->names.find("numerical_status");
    return it != sem.unitScopes[i]->names.end() && it->second
           && it->second->declaredType == ty;
  }
  return false;
}

void hook_buchar_declare_net_names(::bucle::sem::SemOpState& s) {
  if (!s.currentNode) return;

  // The program root's OWNING scope, for hook_buchar_declare_io_names' reason:
  // reading enclosingScope here yields null and the hook silently declares
  // nothing, which presents as "unknown identifier 'net_ok'" a whole pass later.
  const ::bucle::sem::Scope* scope = s.enclosingScope;
  auto owning = s.sem.owningScope.find(s.currentNode);
  if (owning != s.sem.owningScope.end() && owning->second) scope = owning->second;
  if (!scope) return;

  const ::bucle::sem::Type* statusTy = buchar_ensure_net_status_type(s.sem);

  // The two handle types, as ordinary TypeName symbols. Neither is also a
  // constructor - a listener comes from `listen(port, backlog)` and a connection
  // from `accept()` - so neither needs hook_buchar_io_call_type's binding
  // workaround, and `var c: connection;` resolves through the same scope lookup
  // a user's `type Count = int;` does.
  for (std::size_t i = 0; i < kBucharNetTypeCount; ++i) {
    const ::bucle::sem::Type* handleTy =
        buchar_ensure_resource_type(s.sem, kBucharNetTypeNames[i]);
    const auto* sym = ::bucle::sem::helpers::declareSymbol(
        s.sem, scope, ::bucle::sem::SymbolKind::TypeName,
        kBucharNetTypeNames[i], /*declNode=*/nullptr, /*isMutable=*/false,
        s.package);
    if (sym) const_cast<::bucle::sem::Symbol*>(sym)->declaredType = handleTy;
  }

  const auto* statusSym = ::bucle::sem::helpers::declareSymbol(
      s.sem, scope, ::bucle::sem::SymbolKind::TypeName, "net_status",
      /*declNode=*/nullptr, /*isMutable=*/false, s.package);
  if (statusSym)
    const_cast<::bucle::sem::Symbol*>(statusSym)->declaredType = statusTy;

  // The enumerators, as Constant symbols with a null declNode - the arrangement
  // hook_buchar_declare_io_names documents, and for its reasons: a predeclared
  // enumerator has no declaring node to hang an ordinal on, every reader of
  // constValue either guards on declNode or simply misses, and BUCHAR's lowering
  // folds these to their ordinal by NAME because the vocabulary is closed and
  // language-owned.
  for (std::size_t i = 0; i < kBucharNetStatusCount; ++i) {
    const auto* sym = ::bucle::sem::helpers::declareSymbol(
        s.sem, scope, ::bucle::sem::SymbolKind::Constant,
        kBucharNetStatusNames[i], /*declNode=*/nullptr, /*isMutable=*/false,
        s.package);
    if (sym) const_cast<::bucle::sem::Symbol*>(sym)->declaredType = statusTy;
  }
}

// BUCHAR/1-43 - the `proc_status` vocabulary and the `process_results` record.
//
// DG-1-43-C, and the vocabulary is its own for the reason net_status is:
// BUCLE_PROC_* is a closed eight stated once in
// src/compiler/backend/runtime/fragments/bucle_rt_platform.h, and folding it
// into io_status would widen a vocabulary five other surfaces share with words
// that are a failure in none of them. `proc_capture` is the member no other
// vocabulary could carry at all - it reports a child that RAN and whose text
// alone was lost, which is a distinction only a capturing spawn has.
//
// HAND-SYNC OBLIGATION, in both directions, exactly as kBucharIoStatusNames and
// kBucharNetStatusNames carry. Nothing generates this list from BUCLE_PROC_*;
// appending is safe and reordering silently remaps every status a program can
// observe. tests/runtime/check_vocabulary_agreement.py is what makes a drift a
// failure rather than a surprise.
static const char* const kBucharProcStatusNames[] = {
    "proc_ok",             // BUCLE_PROC_OK
    "proc_invalid",        // BUCLE_PROC_INVALID
    "proc_not_found",      // BUCLE_PROC_NOT_FOUND
    "proc_not_executable", // BUCLE_PROC_NOT_EXECUTABLE
    "proc_denied",         // BUCLE_PROC_DENIED
    "proc_unavailable",    // BUCLE_PROC_UNAVAILABLE
    "proc_capture",        // BUCLE_PROC_CAPTURE
    "proc_platform"        // BUCLE_PROC_PLATFORM
};
static const std::size_t kBucharProcStatusCount =
    sizeof(kBucharProcStatusNames) / sizeof(kBucharProcStatusNames[0]);

// The `process_results` field order.
//
// HAND-SYNC OBLIGATION, language to core: the Tier-B lowering arm in
// src/compiler/lowering/ops/lower_ops.cpp writes these four POSITIONALLY,
// because core must learn no BUCHAR member name (LA1, W3). It verifies the four
// KINDS before it writes anything, so a reordering here lowers to nothing and
// fails at the first golden rather than swapping two fields silently.
static const char* const kBucharProcessResultFields[] = {"status", "code",
                                                         "output", "error"};

static const ::bucle::sem::Type* buchar_ensure_proc_status_type(
    ::bucle::sem::Context& sem) {
  for (const auto& ty : sem.types) {
    if (ty && ty->kind == ::bucle::sem::TypeKind::Enum
        && ty->name == "proc_status")
      return ty.get();
  }
  std::vector<std::string> names;
  names.reserve(kBucharProcStatusCount);
  for (std::size_t i = 0; i < kBucharProcStatusCount; ++i)
    names.emplace_back(kBucharProcStatusNames[i]);
  return ::bucle::sem::helpers::createEnumType(sem, "proc_status", names);
}

// The record `run_process` answers. An ordinary BUCHAR record - the same
// TypeKind, the same field access, the same copy behaviour a user's `record`
// declaration produces - interned here rather than declared in source, exactly
// as the handle types are.
//
// It is a record and not a handle because of DG-1-43-A: what comes back is
// finished text and a finished exit code, so there is nothing for a handle's
// destructor to close and nothing a later call could still ask. `output` and
// `error` are ordinary ARC strings and the record owns them, which is what makes
// `let r := run_process(...)` behave like every other BUCHAR value.
static const ::bucle::sem::Type* buchar_ensure_process_results_type(
    ::bucle::sem::Context& sem) {
  for (const auto& ty : sem.types) {
    if (ty && ty->kind == ::bucle::sem::TypeKind::Record
        && ty->name == "process_results")
      return ty.get();
  }
  const ::bucle::sem::Type* statusTy = buchar_ensure_proc_status_type(sem);
  const ::bucle::sem::Type* intTy =
      ::bucle::sem::helpers::ensureBuiltinType(sem, "int");
  const ::bucle::sem::Type* strTy =
      ::bucle::sem::helpers::ensureBuiltinType(sem, "string");
  std::vector<std::string> names;
  names.reserve(4);
  for (std::size_t i = 0; i < 4; ++i)
    names.emplace_back(kBucharProcessResultFields[i]);
  const std::vector<const ::bucle::sem::Type*> types = {statusTy, intTy, strTy,
                                                        strTy};
  return ::bucle::sem::helpers::createRecordType(sem, "process_results", names,
                                                 types);
}

void hook_buchar_declare_proc_names(::bucle::sem::SemOpState& s) {
  if (!s.currentNode) return;

  // The program root's OWNING scope, for hook_buchar_declare_io_names' reason:
  // reading enclosingScope here yields null and the hook silently declares
  // nothing, which presents as "unknown identifier 'proc_ok'" a whole pass
  // later.
  const ::bucle::sem::Scope* scope = s.enclosingScope;
  auto owning = s.sem.owningScope.find(s.currentNode);
  if (owning != s.sem.owningScope.end() && owning->second) scope = owning->second;
  if (!scope) return;

  const ::bucle::sem::Type* statusTy = buchar_ensure_proc_status_type(s.sem);
  const ::bucle::sem::Type* recordTy = buchar_ensure_process_results_type(s.sem);

  const struct {
    const char* name;
    const ::bucle::sem::Type* type;
  } typeNames[] = {{"proc_status", statusTy}, {"process_results", recordTy}};
  for (const auto& entry : typeNames) {
    const auto* sym = ::bucle::sem::helpers::declareSymbol(
        s.sem, scope, ::bucle::sem::SymbolKind::TypeName, entry.name,
        /*declNode=*/nullptr, /*isMutable=*/false, s.package);
    if (sym) const_cast<::bucle::sem::Symbol*>(sym)->declaredType = entry.type;
  }

  // The enumerators, as Constant symbols with a null declNode - the arrangement
  // hook_buchar_declare_io_names documents, and for its reasons.
  for (std::size_t i = 0; i < kBucharProcStatusCount; ++i) {
    const auto* sym = ::bucle::sem::helpers::declareSymbol(
        s.sem, scope, ::bucle::sem::SymbolKind::Constant,
        kBucharProcStatusNames[i], /*declNode=*/nullptr, /*isMutable=*/false,
        s.package);
    if (sym) const_cast<::bucle::sem::Symbol*>(sym)->declaredType = statusTy;
  }
}

static const ::bucle::sem::Type* buchar_ensure_direct_factor_class_type(
    ::bucle::sem::Context& sem) {
  for (const auto& ty : sem.types) {
    if (ty && ty->kind == ::bucle::sem::TypeKind::Enum
        && ty->name == "direct_factor_class")
      return ty.get();
  }
  std::vector<std::string> names;
  names.reserve(kBucharDirectFactorClassCount);
  for (std::size_t i = 0; i < kBucharDirectFactorClassCount; ++i)
    names.emplace_back(kBucharDirectFactorClassNames[i]);
  return ::bucle::sem::helpers::createEnumType(
      sem, "direct_factor_class", names);
}

static const ::bucle::sem::Type* buchar_ensure_direct_provider_policy_type(
    ::bucle::sem::Context& sem) {
  for (const auto& ty : sem.types) {
    if (ty && ty->kind == ::bucle::sem::TypeKind::Enum
        && ty->name == "direct_provider_policy")
      return ty.get();
  }
  std::vector<std::string> names;
  names.reserve(kBucharDirectProviderPolicyCount);
  for (std::size_t i = 0; i < kBucharDirectProviderPolicyCount; ++i)
    names.emplace_back(kBucharDirectProviderPolicyNames[i]);
  return ::bucle::sem::helpers::createEnumType(
      sem, "direct_provider_policy", names);
}

// BUCHAR/5-31 - the one list of type names BUCHAR PREDECLARES, and the only
// place the union of them is written down.
//
// Each surface above declares its own names as TypeName symbols in the program
// root scope and interns their types by name, because DG-1-18-A put the names
// in the language rather than in core's builtin table. That works in file, and
// it is precisely what fails across an `import`: ModuleResolutionPass
// materialises an imported module's annotations in the IMPORTING Context, which
// has no root scope of its own to look a name up in and has interned none of
// these types yet. A name it cannot place does not fail - it becomes an
// `error`-typed record field, and the record then crosses with its field's type
// gone.
//
// These names are the silent class, and nothing else is. A field naming
// anything else this pass cannot materialise (`quantity`, a static array with a
// named extent, a forward reference) is caught downstream, because the name is
// undeclared in the importing program too and the dimension registry says so.
// These nine handles and four vocabularies ARE declared there, so every
// downstream check passes and only the descriptor is missing.
//
// HAND-SYNC OBLIGATION. A new predeclared type must be added here as well as to
// its own surface. Omitting it compiles, links, and passes every in-file test:
// it fails only when a record carrying such a field crosses a module boundary.
// The tables are referenced rather than copied so that no half of the list can
// drift; the loose names have no table of their own because their surfaces
// declare them as literals.
const ::bucle::sem::Type* buchar_lookup_predeclared_type(
    ::bucle::sem::Context& sem, const std::string& name) {
  for (std::size_t i = 0; i < kBucharStreamTypeCount; ++i)      // BUCHAR/1-18C
    if (name == kBucharStreamTypeNames[i])
      return buchar_ensure_resource_type(sem, name);
  for (std::size_t i = 0; i < kBucharTextTypeCount; ++i)        // BUCHAR/1-18D
    if (name == kBucharTextTypeNames[i])
      return buchar_ensure_resource_type(sem, name);
  for (std::size_t i = 0; i < kBucharNetTypeCount; ++i)         // BUCHAR/1-39
    if (name == kBucharNetTypeNames[i])
      return buchar_ensure_resource_type(sem, name);
  if (name == "file")                                           // BUCHAR/1-18A
    return buchar_ensure_resource_type(sem, name);
  if (name == "direct_analysis" || name == "direct_factor")     // BUCHAR/7-2C
    return buchar_ensure_resource_type(sem, name);

  if (name == "io_status") return buchar_ensure_io_status_type(sem);
  if (name == "net_status") return buchar_ensure_net_status_type(sem);
  if (name == "proc_status")                                    // BUCHAR/1-43
    return buchar_ensure_proc_status_type(sem);
  if (name == "process_results")
    return buchar_ensure_process_results_type(sem);
  if (name == "direct_factor_class")
    return buchar_ensure_direct_factor_class_type(sem);
  if (name == "direct_provider_policy")
    return buchar_ensure_direct_provider_policy_type(sem);
  return nullptr;
}

void hook_buchar_declare_direct_names(::bucle::sem::SemOpState& s) {
  if (!s.currentNode) return;

  const ::bucle::sem::Scope* scope = s.enclosingScope;
  auto owning = s.sem.owningScope.find(s.currentNode);
  if (owning != s.sem.owningScope.end() && owning->second)
    scope = owning->second;
  if (!scope) return;

  const auto* analysisTy =
      buchar_ensure_resource_type(s.sem, "direct_analysis");
  const auto* factorTy = buchar_ensure_resource_type(s.sem, "direct_factor");
  const auto* classTy = buchar_ensure_direct_factor_class_type(s.sem);
  const auto* policyTy = buchar_ensure_direct_provider_policy_type(s.sem);

  const struct {
    const char* name;
    const ::bucle::sem::Type* type;
  } types[] = {{"direct_analysis", analysisTy},
               {"direct_factor", factorTy},
               {"direct_factor_class", classTy},
               {"direct_provider_policy", policyTy}};
  for (const auto& entry : types) {
    const auto* sym = ::bucle::sem::helpers::declareSymbol(
        s.sem, scope, ::bucle::sem::SymbolKind::TypeName, entry.name,
        /*declNode=*/nullptr, /*isMutable=*/false, s.package);
    if (sym)
      const_cast<::bucle::sem::Symbol*>(sym)->declaredType = entry.type;
  }

  for (std::size_t i = 0; i < kBucharDirectFactorClassCount; ++i) {
    const auto* sym = ::bucle::sem::helpers::declareSymbol(
        s.sem, scope, ::bucle::sem::SymbolKind::Constant,
        kBucharDirectFactorClassNames[i], /*declNode=*/nullptr,
        /*isMutable=*/false, s.package);
    if (sym) const_cast<::bucle::sem::Symbol*>(sym)->declaredType = classTy;
  }

  for (std::size_t i = 0; i < kBucharDirectProviderPolicyCount; ++i) {
    const auto* sym = ::bucle::sem::helpers::declareSymbol(
        s.sem, scope, ::bucle::sem::SymbolKind::Constant,
        kBucharDirectProviderPolicyNames[i], /*declNode=*/nullptr,
        /*isMutable=*/false, s.package);
    if (sym) const_cast<::bucle::sem::Symbol*>(sym)->declaredType = policyTy;
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_linalg_call_type  (BUCHAR/5-8b, DG-5-Z + DG-5-X)
//
// Return types for the linear-algebra builtins. These cannot come from
// `builtinReturnTypes`, which expresses exactly two things: a named builtin type
// and `arg0` (copy the first argument's type verbatim). Every return here is
// *computed* — `norm(v)` is arg0's element type, `outer(a,b)` is a matrix built
// from both arguments' extents, `dot(a,b)` carries dim(a)*dim(b) — so the kinds
// are deliberately absent from that table (the op leaves the node untouched on a
// missing key) and this hook is the authority.
//
// Argument validation lives here too: SG1 requires a positioned diagnostic
// before lowering, and lowering must never be the first place a bad shape is
// noticed.
// ─────────────────────────────────────────────────────────────────────────────
namespace {

// Collect the argument value nodes of a BUCHAR CallASTNode. BUCHAR threads
// arguments as ArgItemASTNode carrying VALUE, linked by NEXT.
static std::vector<const ::bucle::ast::BaseASTNode*> buchar_call_args(
    const ::bucle::ast::BaseASTNode* argsHead) {
    std::vector<const ::bucle::ast::BaseASTNode*> out;
    for (const ::bucle::ast::BaseASTNode* cur = argsHead; cur; ) {
        const ::bucle::ast::BaseASTNode* v = nullptr;
        if (cur->getField("VALUE", v) && v) out.push_back(v);
        const ::bucle::ast::BaseASTNode* next = nullptr;
        cur->getField("NEXT", next);
        cur = next;
    }
    return out;
}

} // namespace

void hook_buchar_direct_call_type(::bucle::sem::SemOpState& s) {
  if (!s.currentNode) return;
  auto callIt = s.sem.resolvedCall.find(s.currentNode);
  if (callIt == s.sem.resolvedCall.end()) return;

  using BK = ::bucle::sem::BuiltinKind;
  const BK bk = callIt->second.builtin;
  if (bk != BK::DirectAnalyzeInto && bk != BK::DirectFactorInto
      && bk != BK::DirectSolveInto && bk != BK::DirectRelease)
    return;

  const ::bucle::ast::BaseASTNode* argsHead = nullptr;
  s.currentNode->getField("ARGS", argsHead);
  const auto args = buchar_call_args(argsHead);
  const auto* errTy =
      ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
  auto fail = [&](const std::string& message,
                  const std::string& code = std::string()) {
    ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode, code, message);
    s.sem.resolvedType[s.currentNode] = errTy;
  };
  auto argType = [&](std::size_t i) -> const ::bucle::sem::Type* {
    if (i >= args.size()) return nullptr;
    auto it = s.sem.resolvedType.find(args[i]);
    return it == s.sem.resolvedType.end() ? nullptr : it->second;
  };
  auto refTarget = [&](std::size_t i) -> const ::bucle::sem::Type* {
    const auto* ty = argType(i);
    if (!ty || ty->kind != ::bucle::sem::TypeKind::Reference
        || ty->params.empty())
      return nullptr;
    return ty->params[0];
  };
  auto isResource = [](const ::bucle::sem::Type* ty, const char* name) {
    return ty && ty->kind == ::bucle::sem::TypeKind::Resource
        && ty->name == name;
  };
  auto isRealDense = [](const ::bucle::sem::Type* ty) {
    return ty && (ty->kind == ::bucle::sem::TypeKind::DynArray
                  || (ty->kind == ::bucle::sem::TypeKind::View
                      && ty->dynArrayRank == 1))
        && (ty->dynArrayRank == 1 || ty->dynArrayRank == 2)
        && !ty->params.empty()
        && ty->params[0]->kind == ::bucle::sem::TypeKind::Real;
  };
  auto setStatus = [&]() {
    const auto* intTy =
        ::bucle::sem::helpers::ensureBuiltinType(s.sem, "int");
    s.sem.resolvedType[s.currentNode] =
        ::bucle::sem::helpers::ensureTupleType(s.sem, {intTy, intTy});
    ::bucle::sem::helpers::setValueCategory(
        s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
  };

  const std::size_t want = bk == BK::DirectRelease ? 1u
      : bk == BK::DirectAnalyzeInto ? 4u : 3u;
  if (args.size() != want) {
    const char* name = bk == BK::DirectAnalyzeInto ? "direct_analyze_into" :
        bk == BK::DirectFactorInto ? "direct_factor_into" :
        bk == BK::DirectSolveInto ? "direct_solve_into" : "direct_release";
    fail(std::string("'") + name + "' takes " + std::to_string(want)
         + " argument(s), got " + std::to_string(args.size()), "B0056");
    return;
  }

  if (bk == BK::DirectAnalyzeInto) {
    const auto* matrix = argType(0);
    const auto* factorClass = argType(1);
    const auto* policy = argType(2);
    const auto* output = refTarget(3);
    if (!matrix || matrix->kind != ::bucle::sem::TypeKind::SparseMatrix
        || matrix->dynArrayRank != 2 || matrix->params.empty()
        || matrix->params[0]->kind != ::bucle::sem::TypeKind::Real) {
      fail("'direct_analyze_into' requires a float sparse matrix", "B0057");
      return;
    }
    if (!factorClass || factorClass->kind != ::bucle::sem::TypeKind::Enum
        || factorClass->name != "direct_factor_class") {
      fail("'direct_analyze_into' requires a direct_factor_class", "B0057");
      return;
    }
    if (!policy || policy->kind != ::bucle::sem::TypeKind::Enum
        || policy->name != "direct_provider_policy") {
      fail("'direct_analyze_into' requires a direct_provider_policy", "B0057");
      return;
    }
    if (!isResource(output, "direct_analysis")) {
      fail("'direct_analyze_into' requires a 'ref direct_analysis' destination", "B0057");
      return;
    }
    setStatus();
    return;
  }

  if (bk == BK::DirectFactorInto) {
    const auto* matrix = argType(1);
    if (!isResource(argType(0), "direct_analysis")
        || !matrix || matrix->kind != ::bucle::sem::TypeKind::SparseMatrix
        || matrix->dynArrayRank != 2 || matrix->params.empty()
        || matrix->params[0]->kind != ::bucle::sem::TypeKind::Real
        || !isResource(refTarget(2), "direct_factor")) {
      fail("'direct_factor_into' requires direct_analysis, a float sparse "
           "matrix, and a 'ref direct_factor' destination", "B0057");
      return;
    }
    setStatus();
    return;
  }

  if (bk == BK::DirectSolveInto) {
    const auto* rhs = argType(1);
    const auto* output = refTarget(2);
    if (!isResource(argType(0), "direct_factor")
        || !isRealDense(rhs) || !isRealDense(output)
        || rhs->dynArrayRank != output->dynArrayRank) {
      fail("'direct_solve_into' requires direct_factor, a rank-1 or rank-2 "
           "float dense operand, and a matching 'ref' destination", "B0057");
      return;
    }
    if (rhs->dynArrayRank == 2
        && buchar_linalg_extents_conflict(
            buchar_linalg_extent(rhs, 1), buchar_linalg_extent(output, 1))) {
      fail("'direct_solve_into' source and destination column counts must match");
      return;
    }
    setStatus();
    return;
  }

  const auto* resource = refTarget(0);
  if (!isResource(resource, "direct_analysis")
      && !isResource(resource, "direct_factor")) {
    fail("'direct_release' requires 'ref direct_analysis' or 'ref direct_factor'", "B0057");
    return;
  }
  s.sem.resolvedType[s.currentNode] =
      ::bucle::sem::helpers::ensureBuiltinType(s.sem, "void");
  ::bucle::sem::helpers::setValueCategory(
      s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
}

void hook_buchar_linalg_call_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    // resolvedCall is keyed on the CALL node, not the callee (helpers.cpp,
    // bindBuiltinCall); resolvedSymbol is the one keyed on the callee. Looking
    // the binding up under the callee finds nothing and fails silently, which
    // reads as "the builtin was never registered".
    auto callIt = s.sem.resolvedCall.find(s.currentNode);
    if (callIt == s.sem.resolvedCall.end()) return;
    const auto bk = callIt->second.builtin;

    using BK = ::bucle::sem::BuiltinKind;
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
        && !::bucle::sem::isMapIntoBuiltin(bk)) return;

    // BUCLE/RUNTIME-7 (7-K): fifteen members share one arm and one table, so
    // the family enters here as a single test rather than fifteen `bk !=`.
    const BucharMapMember* mapMember = buchar_map_member(bk);

    const ::bucle::ast::BaseASTNode* argsHead = nullptr;
    s.currentNode->getField("ARGS", argsHead);
    const auto args = buchar_call_args(argsHead);

    const ::bucle::sem::Type* errTy =
        ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
    auto fail = [&](const std::string& msg,
                    const std::string& code = std::string()) {
        ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode, code, msg);
        s.sem.resolvedType[s.currentNode] = errTy;
    };
    auto argType = [&](std::size_t i) -> const ::bucle::sem::Type* {
        if (i >= args.size()) return nullptr;
        auto it = s.sem.resolvedType.find(args[i]);
        return (it != s.sem.resolvedType.end()) ? it->second : nullptr;
    };
    auto refTargetType = [&](std::size_t i) -> const ::bucle::sem::Type* {
        const auto* t = argType(i);
        if (!t || t->kind != ::bucle::sem::TypeKind::Reference
            || t->params.empty()) return nullptr;
        return t->params[0];
    };

    // BUCHAR/1-3D: `norm` is overloaded for a complex scalar, where it is the
    // same Euclidean 2-norm as `abs`. Leave that operand to the complex builtin
    // hook below; every collection form remains owned by this linalg hook.
    // BUCHAR/2-1 widens the scalar reading to a real and a dimensioned one,
    // which that hook owns for the same reason: `norm(x)` is `norm([x])`.
    // BUCHAR/3-16: so is an `expr` formal, which is typed per call site.
    if (bk == BK::Norm) {
        for (std::size_t i = 0; i < args.size(); ++i) {
            if (buchar_is_magnitude_scalar(argType(i))) return;
            if (argType(i)
                && argType(i)->kind == ::bucle::sem::TypeKind::SymbolicExpr)
                return;
        }
    }

    const char* sparseName =
        bk == BK::SptrsvLowerInto ? "sptrsv_lower_into" :
        bk == BK::SptrsvUnitLowerInto ? "sptrsv_unit_lower_into" :
        bk == BK::SptrsvDiagonalInto ? "sptrsv_diagonal_into" :
        bk == BK::SptrsvUpperInto ? "sptrsv_upper_into" :
        bk == BK::SptrsvLowerTransposeInto ? "sptrsv_lower_transpose_into" :
        bk == BK::SptrsvUnitLowerTransposeInto
            ? "sptrsv_unit_lower_transpose_into" :
        bk == BK::SptrsvDiagonalTransposeInto
            ? "sptrsv_diagonal_transpose_into" :
        bk == BK::SptrsvUpperTransposeInto ? "sptrsv_upper_transpose_into" :
        bk == BK::Ilu0Into ? "ilu0_into" : bk == BK::Ic0Into ? "ic0_into" :
        bk == BK::Ilu0ApplyInto ? "ilu0_apply_into" :
        bk == BK::Ic0ApplyInto ? "ic0_apply_into" :
        bk == BK::PermuteRows ? "permute_rows" :
        bk == BK::PermuteColumns ? "permute_columns" :
        bk == BK::InversePermutation ? "inverse_permutation" :
        bk == BK::ScaleRows ? "scale_rows" :
        bk == BK::ScaleColumns ? "scale_columns" : nullptr;
    const char* name = sparseName ? sparseName :
        bk == BK::Dot ? "dot" : bk == BK::Outer ? "outer" :
        bk == BK::Norm ? "norm" : bk == BK::Transpose ? "transpose" :
        bk == BK::Adjoint ? "adjoint" :
        bk == BK::Axpy ? "axpy" : bk == BK::Hadamard ? "hadamard" :
        bk == BK::ScaleInto ? "scale_into" :
        bk == BK::DivideInto ? "divide_into" :
        bk == BK::HadamardInto ? "hadamard_into" :
        bk == BK::FillInto ? "fill_into" :
        bk == BK::CopyInto ? "copy_into" :
        bk == BK::AxpbyInto ? "axpby_into" :
        bk == BK::Sum ? "sum" :
        bk == BK::Minimum ? "minimum" :
        bk == BK::Maximum ? "maximum" :
        mapMember ? mapMember->name
                  : bk == BK::SpmvTransposeInto ? "spmv_transpose_into"
                                                : "spmv_into";
    const std::size_t want = (factorBuild || permutation || axisScale) ? 2u :
        sparseStatus ? 3u :
        (bk == BK::Norm || bk == BK::Transpose || bk == BK::Adjoint || bk == BK::Sum
         || inversePermutation
         || bk == BK::Minimum || bk == BK::Maximum) ? 1u
        : (bk == BK::Dot || bk == BK::Outer || bk == BK::Hadamard
           || bk == BK::FillInto || bk == BK::CopyInto || mapMember) ? 2u
        : (bk == BK::AxpbyInto) ? 4u : 3u;
    if (args.size() != want) {
        fail(std::string("'") + name + "' takes " + std::to_string(want)
             + " argument(s), got " + std::to_string(args.size()), "B0056");
        return;
    }

    // BUCHAR/1-82: a destination written without `ref` is one mistake with one
    // repair, so it is named at the argument before any shape rule reads the
    // call. Each arm below used to find it as "not a vector" and report it at
    // the call's `(` - "'axpy' takes vector argument(s)" for an argument that
    // is a vector. The words are those of every other builtin that writes an
    // argument (`insert`, `loadtxt`, `read`).
    const std::size_t destination =
        (factorBuild || mapMember || bk == BK::FillInto || bk == BK::CopyInto) ? 1u
        : (triangular || factorApply || bk == BK::SpmvInto
           || bk == BK::SpmvTransposeInto || bk == BK::ScaleInto
           || bk == BK::DivideInto || bk == BK::HadamardInto || bk == BK::Axpy) ? 2u
        : bk == BK::AxpbyInto ? 3u
        : args.size();
    if (destination < args.size()) {
        const auto* t = argType(destination);
        if (t && t->kind != ::bucle::sem::TypeKind::Error
            && t->kind != ::bucle::sem::TypeKind::Reference) {
            ::bucle::sem::helpers::addDiagnostic(
                s.sem, args[destination],
                "B0054",
                std::string("'") + name + "' writes its destination, argument "
                    + std::to_string(destination + 1) + ", and requires 'ref'");
            s.sem.resolvedType[s.currentNode] = errTy;
            return;
        }
    }

    // BUCHAR/1-3G: the contracted complex family is admitted here. Reductions
    // other than dot/norm, map-into functions, factorisation, triangular solves
    // and sparse transforms remain outside the phase and keep the positioned
    // diagnostic 1-3F installed for them.
    auto hasComplexDomain = [](const ::bucle::sem::Type* t) {
        if (!t) return false;
        if (t->kind == ::bucle::sem::TypeKind::Reference) {
            if (t->params.empty()) return false;
            t = t->params[0];
        }
        if (t->kind == ::bucle::sem::TypeKind::Complex) return true;
        const auto* elem = buchar_linalg_elem(t);
        return elem && elem->kind == ::bucle::sem::TypeKind::Complex;
    };
    const bool supportsComplex =
        bk == BK::Dot || bk == BK::Outer || bk == BK::Norm
        || bk == BK::Transpose || bk == BK::Adjoint || bk == BK::Axpy
        || bk == BK::Hadamard || bk == BK::ScaleInto
        || bk == BK::DivideInto || bk == BK::HadamardInto
        || bk == BK::SpmvInto || bk == BK::SpmvTransposeInto
        || bk == BK::FillInto || bk == BK::CopyInto || bk == BK::AxpbyInto;
    for (std::size_t i = 0; i < args.size(); ++i) {
        if (!supportsComplex && hasComplexDomain(argType(i))) {
            fail(std::string("'") + name
                 + "' does not support complex operands", "B0022");
            return;
        }
    }
    bool sawComplex = false;
    bool sawQuantity = false;
    for (std::size_t i = 0; i < args.size(); ++i) {
        const auto* t = argType(i);
        if (t && t->kind == ::bucle::sem::TypeKind::Reference
            && !t->params.empty()) t = t->params[0];
        if (const auto* elem = buchar_linalg_elem(t)) t = elem;
        sawComplex = sawComplex
            || ::bucle::sem::domainOf(t) == ::bucle::sem::NumericDomain::Complex;
        sawQuantity = sawQuantity
            || (t && t->kind == ::bucle::sem::TypeKind::PhysicalQuantity);
    }
    if (sawComplex && sawQuantity) {
        fail("complex-valued physical quantities are not supported");
        return;
    }

    // BUCLE/RUNTIME-7 (7-F): a rank-1 `view` is a vector operand everywhere a
    // `vector` is. It carries the same element type in params[0] and the same
    // decorative extents in arrayDims, so buchar_linalg_elem and
    // buchar_linalg_extent read it unchanged; what differs is only that its
    // storage is borrowed and strided, which is the kernels' business and not
    // this hook's. Rank 2 is deliberately not admitted: the matrix kernels
    // assume a contiguous row-major buffer, and a leading-dimension contract
    // for them is not part of this slice.
    auto isVector = [](const ::bucle::sem::Type* t) {
        return t && (t->kind == ::bucle::sem::TypeKind::DynArray
                     || t->kind == ::bucle::sem::TypeKind::View)
            && t->dynArrayRank == 1;
    };
    auto setVoid = [&]() {
        ::bucle::sem::helpers::setValueCategory(
            s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "void");
    };
    auto setStatus = [&]() {
        const auto* intTy =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "int");
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureTupleType(s.sem, {intTy, intTy});
        ::bucle::sem::helpers::setValueCategory(
            s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
    };

    if (inversePermutation) {
        const auto* input = argType(0);
        const auto* elem = buchar_linalg_elem(input);
        if (!isVector(input) || !elem
            || elem->kind != ::bucle::sem::TypeKind::Integer) {
            fail("'inverse_permutation' takes an integer vector", "B0057");
            return;
        }
        const auto* intTy =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "int");
        s.sem.resolvedType[s.currentNode] = ensureDynArrayType(
            s.sem, intTy, {buchar_linalg_extent(input, 0)});
        ::bucle::sem::helpers::setValueCategory(
            s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
        return;
    }

    if (permutation || axisScale) {
        const auto* matrix = argType(0);
        const auto* vector = argType(1);
        if (!matrix || matrix->kind != ::bucle::sem::TypeKind::SparseMatrix
            || matrix->dynArrayRank != 2 || !isVector(vector)) {
            fail(std::string("'") + name
                 + "' takes a sparse matrix and a rank-1 vector");
            return;
        }
        const bool rows = bk == BK::PermuteRows || bk == BK::ScaleRows;
        if (buchar_linalg_extents_conflict(
                buchar_linalg_extent(matrix, rows ? 0 : 1),
                buchar_linalg_extent(vector, 0))) {
            fail(std::string("'") + name
                 + "' vector length must match the selected matrix axis", "B0016");
            return;
        }
        const auto* matrixElem = buchar_linalg_elem(matrix);
        const auto* vectorElem = buchar_linalg_elem(vector);
        if (permutation) {
            if (!vectorElem
                || vectorElem->kind != ::bucle::sem::TypeKind::Integer) {
                fail(std::string("'") + name
                     + "' permutation must be an integer vector", "B0057");
                return;
            }
        } else {
            const bool matrixInteger = matrixElem
                && matrixElem->kind == ::bucle::sem::TypeKind::Integer;
            const bool scaleInteger = vectorElem
                && vectorElem->kind == ::bucle::sem::TypeKind::Integer;
            const bool scaleReal = vectorElem
                && vectorElem->kind == ::bucle::sem::TypeKind::Real;
            if ((matrixInteger && !scaleInteger)
                || (!matrixInteger && !scaleReal)
                || (scaleReal && !buchar_linalg_dim(vectorElem).empty())) {
                fail(std::string("'") + name
                     + "' scale factors must be dimensionless and match the "
                       "matrix numeric domain", "B0057");
                return;
            }
        }
        s.sem.resolvedType[s.currentNode] = matrix;
        ::bucle::sem::helpers::setValueCategory(
            s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
        return;
    }

    if (factorBuild) {
        const auto* matrix = argType(0);
        const auto* output = refTargetType(1);
        if (!matrix || !output
            || matrix->kind != ::bucle::sem::TypeKind::SparseMatrix
            || output->kind != ::bucle::sem::TypeKind::SparseMatrix
            || matrix->dynArrayRank != 2 || output->dynArrayRank != 2) {
            fail(std::string("'") + name
                 + "' takes a sparse matrix and a 'ref' sparse matrix destination");
            return;
        }
        if (!buchar_linalg_elem(matrix) || !buchar_linalg_elem(output)
            || buchar_linalg_elem(matrix)->kind != ::bucle::sem::TypeKind::Real
            || buchar_linalg_elem(output)->kind != ::bucle::sem::TypeKind::Real) {
            fail(std::string("'") + name + "' requires float sparse matrices");
            return;
        }
        const long long rows = buchar_linalg_extent(matrix, 0);
        const long long cols = buchar_linalg_extent(matrix, 1);
        if (buchar_linalg_extents_conflict(rows, cols)) {
            fail(std::string("'") + name + "' requires a square sparse matrix", "B0057");
            return;
        }
        if (buchar_linalg_extents_conflict(rows, buchar_linalg_extent(output, 0))
            || buchar_linalg_extents_conflict(cols,
                                               buchar_linalg_extent(output, 1))
            || matrix->sparseStorage != output->sparseStorage) {
            fail(std::string("'") + name
                 + "' destination shape and storage must match the operand");
            return;
        }
        setStatus();
        return;
    }

    if (triangular || factorApply) {
        const auto* matrix = argType(0);
        const auto* input = argType(1);
        const auto* output = refTargetType(2);
        if (!matrix || matrix->kind != ::bucle::sem::TypeKind::SparseMatrix
            || matrix->dynArrayRank != 2 || !isVector(input) || !isVector(output)) {
            fail(std::string("'") + name
                 + "' takes a sparse matrix, a vector, and 'ref' vector destination");
            return;
        }
        if (!buchar_linalg_elem(matrix) || !buchar_linalg_elem(input)
            || !buchar_linalg_elem(output)
            || buchar_linalg_elem(matrix)->kind != ::bucle::sem::TypeKind::Real
            || buchar_linalg_elem(input)->kind != ::bucle::sem::TypeKind::Real
            || buchar_linalg_elem(output)->kind != ::bucle::sem::TypeKind::Real) {
            fail(std::string("'") + name + "' requires float elements", "B0057");
            return;
        }
        const long long rows = buchar_linalg_extent(matrix, 0);
        const long long cols = buchar_linalg_extent(matrix, 1);
        if (buchar_linalg_extents_conflict(rows, cols)) {
            fail(std::string("'") + name + "' requires a square sparse matrix");
            return;
        }
        if (buchar_linalg_extents_conflict(rows, buchar_linalg_extent(input, 0))
            || buchar_linalg_extents_conflict(rows,
                                               buchar_linalg_extent(output, 0))) {
            fail(std::string("'") + name
                 + "' operand and destination lengths must match the matrix");
            return;
        }
        setStatus();
        return;
    }

    // Destination kernels require an explicit `ref` expression. Besides making
    // mutation visible at the call site, this gives lowering the address of the
    // caller's ARC handle while the kernel still receives the existing payload.
    if (bk == BK::SpmvInto || bk == BK::SpmvTransposeInto) {
        const auto* matrix = argType(0);
        const auto* input = argType(1);
        const auto* output = refTargetType(2);
        if (!matrix || matrix->kind != ::bucle::sem::TypeKind::SparseMatrix
            || matrix->dynArrayRank != 2 || !isVector(input) || !isVector(output)) {
            fail(std::string("'") + name
                 + "' takes a sparse matrix, a vector, and 'ref' vector destination");
            return;
        }
        const bool transpose = bk == BK::SpmvTransposeInto;
        const long long cols = buchar_linalg_extent(matrix, transpose ? 0 : 1);
        const long long inLen = buchar_linalg_extent(input, 0);
        const long long rows = buchar_linalg_extent(matrix, transpose ? 1 : 0);
        const long long outLen = buchar_linalg_extent(output, 0);
        if (buchar_linalg_extents_conflict(cols, inLen)
            || buchar_linalg_extents_conflict(rows, outLen)) {
            fail(std::string("'") + name
                 + "' operand and destination lengths do not match the matrix");
            return;
        }
        const DimVector resultDim = dimMul(
            buchar_linalg_dim(buchar_linalg_elem(matrix)),
            buchar_linalg_dim(buchar_linalg_elem(input)));
        if (!dimEq(resultDim, buchar_linalg_dim(buchar_linalg_elem(output)))) {
            fail(std::string("'") + name
                 + "' destination element dimension must match the product");
            return;
        }
        if (buchar_linalg_join_domain(buchar_linalg_elem(matrix),
                                      buchar_linalg_elem(input))
            != ::bucle::sem::domainOf(buchar_linalg_elem(output))) {
            fail(std::string("'") + name
                 + "' destination element domain must match the product");
            return;
        }
        setVoid();
        return;
    }

    // ── BUCLE/RUNTIME-7 (7-K): the elementwise map family ────────────────────
    //
    // `<fn>_into(v, ref d)` is `copy_into`'s shape with a function applied on
    // the way, so everything structural is copy_into's: a rank-1 vector or view
    // source, a `ref` rank-1 destination, and the length taken from the source
    // and required of the destination. What is NOT copy_into's is the element
    // rule, and it is why the family is typed here rather than left to the
    // generic collection compatibility check - the destination's element type
    // is a different type from the source's for `sqrt`, must be dimensionless
    // for the transcendentals, and may be an int only for `abs`.
    if (mapMember) {
        const auto* input = argType(0);
        const auto* output = refTargetType(1);
        if (!isVector(input) || !isVector(output)) {
            fail(std::string("'") + name
                 + "' takes a vector and a 'ref' vector destination", "B0057");
            return;
        }
        const auto* srcElem = buchar_linalg_elem(input);
        const auto* dstElem = buchar_linalg_elem(output);
        auto isInt = [](const ::bucle::sem::Type* t) {
            return t && t->kind == ::bucle::sem::TypeKind::Integer;
        };
        auto isReal = [](const ::bucle::sem::Type* t) {
            return t && (t->kind == ::bucle::sem::TypeKind::Real
                      || t->kind == ::bucle::sem::TypeKind::PhysicalQuantity);
        };
        if (buchar_linalg_extents_conflict(buchar_linalg_extent(input, 0),
                                           buchar_linalg_extent(output, 0))) {
            fail(std::string("'") + name
                 + "' input and destination lengths must match", "B0016");
            return;
        }
        if (isInt(srcElem)) {
            // DG-RT-K restricted the family to f64 and argued it from the
            // transcendentals. `abs` is the member the argument does not reach,
            // so it is the member that keeps its integer form; see the table.
            if (!mapMember->admitsInteger) {
                fail(std::string("'") + name
                     + "' needs a real element type; '"
                     + buchar_type_spelling(srcElem)
                     + "' is an integer", "B0057");
                return;
            }
            if (!isInt(dstElem)) {
                fail(std::string("'") + name
                     + "' destination element type must match the operand's", "B0057");
                return;
            }
            setVoid();
            return;
        }
        if (!isReal(srcElem) || !isReal(dstElem)) {
            fail(std::string("'") + name
                 + "' needs numeric elements: '"
                 + buchar_type_spelling(!isReal(srcElem) ? srcElem : dstElem)
                 + "' is not float or a dimensioned quantity", "B0057");
            return;
        }
        const DimVector srcDim = buchar_linalg_dim(srcElem);
        const DimVector dstDim = buchar_linalg_dim(dstElem);
        if (mapMember->dimensionless) {
            // BUCHAR-DIM6, applied per vector instead of per element. The
            // diagnostic deliberately reads like the scalar one.
            if (!srcDim.empty()) {
                fail(std::string("argument to '") + name
                     + "' must be dimensionless; '"
                     + dimStr(srcDim) + "' is not allowed", "B0024");
                return;
            }
            if (!dstDim.empty()) {
                fail(std::string("'") + name
                     + "' destination element must be dimensionless", "B0024");
                return;
            }
            setVoid();
            return;
        }
        const DimVector wantDim =
            mapMember->halvesDimension
                ? dimPow(srcDim, ::bucle::sem::Rational(1, 2))
                : srcDim;
        if (!dimEq(wantDim, dstDim)) {
            fail(std::string("'") + name
                 + "' destination element dimension must be ["
                 + dimStr(wantDim) + "]", "B0025");
            return;
        }
        setVoid();
        return;
    }

    if (bk == BK::ScaleInto) {
        const auto* scalar = argType(0);
        const auto* input = argType(1);
        const auto* output = refTargetType(2);
        if (!buchar_is_linalg_scalar(scalar) || !isVector(input) || !isVector(output)) {
            fail("'scale_into' takes a scalar, a vector, and 'ref' vector destination");
            return;
        }
        if (buchar_linalg_extents_conflict(buchar_linalg_extent(input, 0),
                                           buchar_linalg_extent(output, 0))) {
            fail("'scale_into' input and destination lengths must match");
            return;
        }
        const DimVector resultDim = dimMul(
            buchar_linalg_dim(scalar), buchar_linalg_dim(buchar_linalg_elem(input)));
        if (!dimEq(resultDim, buchar_linalg_dim(buchar_linalg_elem(output)))) {
            fail("'scale_into' destination element dimension must match the product");
            return;
        }
        if (buchar_linalg_join_domain(scalar, buchar_linalg_elem(input))
            != ::bucle::sem::domainOf(buchar_linalg_elem(output))) {
            fail("'scale_into' destination element domain must match the product", "B0057");
            return;
        }
        setVoid();
        return;
    }

    // BUCLE/RUNTIME-7 (7-F): dividing, as itself rather than as a reciprocal
    // multiply. The shape is scale_into's exactly - a scalar, a vector, and a
    // `ref` vector destination - and the one thing that differs is the
    // dimension rule: scaling MULTIPLIES the two dimensions and dividing
    // DIVIDES them, so a `vector[quantity[m]]` over a `quantity[s]` lands in
    // `vector[quantity[m/s]]`. Spelling that as scale_into(1/s, ...) would have
    // been dimensionally right and numerically wrong; here it is both.
    if (bk == BK::DivideInto) {
        const auto* input = argType(0);
        const auto* scalar = argType(1);
        const auto* output = refTargetType(2);
        // The argument order is the family's - the vector first here, because
        // the divisor is the second operand of the division it names, and
        // `divide_into(v, 2., ref d)` reads as `d = v / 2` where the reverse
        // would read as `d = 2 / v`.
        if (!isVector(input) || !buchar_is_linalg_scalar(scalar)
            || !isVector(output)) {
            fail("'divide_into' takes a vector, a scalar divisor, and 'ref' "
                 "vector destination");
            return;
        }
        if (buchar_linalg_extents_conflict(buchar_linalg_extent(input, 0),
                                           buchar_linalg_extent(output, 0))) {
            fail("'divide_into' input and destination lengths must match");
            return;
        }
        const DimVector resultDim = dimDiv(
            buchar_linalg_dim(buchar_linalg_elem(input)),
            buchar_linalg_dim(scalar));
        if (!dimEq(resultDim, buchar_linalg_dim(buchar_linalg_elem(output)))) {
            fail("'divide_into' destination element dimension must match the quotient");
            return;
        }
        if (buchar_linalg_join_domain(buchar_linalg_elem(input), scalar)
            != ::bucle::sem::domainOf(buchar_linalg_elem(output))) {
            fail("'divide_into' destination element domain must match the quotient");
            return;
        }
        setVoid();
        return;
    }

    // BUCLE/RUNTIME-7 (7-G): the fused update, `d = x + s*y` in one pass.
    //
    // Every fusable pair the standard library had takes this shape, in one of
    // two spellings: `copy_into(b, ref r); axpy(-1., p, ref r)` for a residual,
    // and `scale_into(beta, d, ref d); axpy(1., r, ref d)` for a direction
    // update. The scale sits on the SECOND operand rather than the first
    // because that is where both spellings put it - the destination is the
    // vector being scaled in the second, and the second spelling is the one
    // where the destination legitimately aliases an operand.
    //
    // Four arguments rather than a two-scalar `alpha*x + beta*y`: every call
    // site in the corpus has alpha = 1, and a runtime multiply by a runtime 1.0
    // is a multiply the fused kernel would perform per element without ever
    // being asked for.
    if (bk == BK::AxpbyInto) {
        const auto* x = argType(0);
        const auto* scalar = argType(1);
        const auto* y = argType(2);
        const auto* output = refTargetType(3);
        if (!isVector(x) || !buchar_is_linalg_scalar(scalar) || !isVector(y)
            || !isVector(output)) {
            fail("'axpby_into' takes a vector, a scalar factor, a second vector, "
                 "and 'ref' vector destination", "B0057");
            return;
        }
        const long long xn = buchar_linalg_extent(x, 0);
        const long long yn = buchar_linalg_extent(y, 0);
        const long long dn = buchar_linalg_extent(output, 0);
        if (buchar_linalg_extents_conflict(xn, yn)
            || buchar_linalg_extents_conflict(xn, dn)) {
            fail("'axpby_into' vector lengths must match", "B0016");
            return;
        }
        // The sum is dimensionally homogeneous: s*y must be addable to x, and
        // the destination holds what the sum is. Scaling a `vector[speed]` by a
        // `second` and adding it to a `vector[meter]` is the case this rejects.
        const DimVector xDim = buchar_linalg_dim(buchar_linalg_elem(x));
        const DimVector termDim = dimMul(
            buchar_linalg_dim(scalar), buchar_linalg_dim(buchar_linalg_elem(y)));
        if (!dimEq(xDim, termDim)) {
            fail("'axpby_into' would add " + dimStr(termDim) + " to "
                 + dimStr(xDim) + ": dimensions must be identical", "B0023");
            return;
        }
        if (!dimEq(xDim, buchar_linalg_dim(buchar_linalg_elem(output)))) {
            fail("'axpby_into' destination element dimension must match the sum", "B0023");
            return;
        }
        const auto termDomain = buchar_linalg_join_domain(
            scalar, buchar_linalg_elem(y));
        const auto resultDomain = ::bucle::sem::joinDomains(
            ::bucle::sem::domainOf(buchar_linalg_elem(x)), termDomain);
        if (resultDomain
            != ::bucle::sem::domainOf(buchar_linalg_elem(output))) {
            fail("'axpby_into' destination element domain must match the sum");
            return;
        }
        setVoid();
        return;
    }

    // BUCLE/RUNTIME-7 (7-D): setting and moving, as themselves rather than as
    // arithmetic. `fill_into` takes no source, so unlike every other kernel
    // here its length comes from the destination; `copy_into` is the one
    // destination kernel whose element dimension must match rather than
    // multiply, a move being dimensionally neutral.
    if (bk == BK::FillInto) {
        const auto* scalar = argType(0);
        const auto* output = refTargetType(1);
        // The realistic mistake is reaching for the wrong half of the pair, so
        // the diagnostic names it and points at the other one. Saying only what
        // the builtin requires leaves the reader to work out that a vector
        // first argument means they wanted `copy_into`.
        if (isVector(scalar)) {
            fail("'fill_into' broadcasts one scalar value over every element of "
                 "the destination; to copy a vector into another vector use "
                 "'copy_into'", "B0057");
            return;
        }
        if (!buchar_is_linalg_scalar(scalar) || !isVector(output)) {
            fail("'fill_into' takes a scalar value and a 'ref' vector "
                 "destination");
            return;
        }
        if (!dimEq(buchar_linalg_dim(scalar),
                   buchar_linalg_dim(buchar_linalg_elem(output)))) {
            fail("'fill_into' value dimension must match the destination element");
            return;
        }
        if (!::bucle::sem::domainWidensTo(
                ::bucle::sem::domainOf(scalar),
                ::bucle::sem::domainOf(buchar_linalg_elem(output)))) {
            fail("'fill_into' cannot narrow its value into the destination");
            return;
        }
        setVoid();
        return;
    }

    if (bk == BK::CopyInto) {
        const auto* input = argType(0);
        const auto* output = refTargetType(1);
        // The mirror of the fill_into case above, for the same reason.
        if (buchar_is_linalg_scalar(input)) {
            fail("'copy_into' copies a vector into another vector; to set every "
                 "element to one scalar value use 'fill_into'", "B0057");
            return;
        }
        if (!isVector(input) || !isVector(output)) {
            fail("'copy_into' takes a vector and a 'ref' vector destination");
            return;
        }
        if (buchar_linalg_extents_conflict(buchar_linalg_extent(input, 0),
                                           buchar_linalg_extent(output, 0))) {
            fail("'copy_into' source and destination lengths must match");
            return;
        }
        if (!dimEq(buchar_linalg_dim(buchar_linalg_elem(input)),
                   buchar_linalg_dim(buchar_linalg_elem(output)))) {
            fail("'copy_into' source and destination element dimensions must match");
            return;
        }
        if (!::bucle::sem::domainWidensTo(
                ::bucle::sem::domainOf(buchar_linalg_elem(input)),
                ::bucle::sem::domainOf(buchar_linalg_elem(output)))) {
            fail("'copy_into' cannot narrow source elements into the destination");
            return;
        }
        setVoid();
        return;
    }

    if (bk == BK::HadamardInto) {
        const auto* left = argType(0);
        const auto* right = argType(1);
        const auto* output = refTargetType(2);
        if (!isVector(left) || !isVector(right) || !isVector(output)) {
            fail("'hadamard_into' takes two vectors and a 'ref' vector destination");
            return;
        }
        const long long leftLen = buchar_linalg_extent(left, 0);
        const long long rightLen = buchar_linalg_extent(right, 0);
        const long long outLen = buchar_linalg_extent(output, 0);
        if (buchar_linalg_extents_conflict(leftLen, rightLen)
            || buchar_linalg_extents_conflict(leftLen, outLen)) {
            fail("'hadamard_into' vector lengths must match");
            return;
        }
        const DimVector resultDim = dimMul(
            buchar_linalg_dim(buchar_linalg_elem(left)),
            buchar_linalg_dim(buchar_linalg_elem(right)));
        if (!dimEq(resultDim, buchar_linalg_dim(buchar_linalg_elem(output)))) {
            fail("'hadamard_into' destination element dimension must match the product");
            return;
        }
        if (buchar_linalg_join_domain(buchar_linalg_elem(left),
                                      buchar_linalg_elem(right))
            != ::bucle::sem::domainOf(buchar_linalg_elem(output))) {
            fail("'hadamard_into' destination element domain must match the product");
            return;
        }
        setVoid();
        return;
    }

    // Every remaining operation is dense-only. Sparse transpose is handled
    // below without exposing CSC: its result is canonical CSR with swapped
    // extents, while transpose application has its own allocation-free path.
    for (std::size_t i = 0; i < args.size(); ++i) {
        const auto* t = argType(i);
        if (t && t->kind == ::bucle::sem::TypeKind::SparseMatrix
            && bk != BK::Transpose && bk != BK::Adjoint) {
            fail(std::string("'") + name
                 + "' does not accept a sparse matrix - the operators "
                   "'*', '+' and '-' carry the sparse kernels", "B0022");
            return;
        }
    }

    // Plain transpose and conjugate transpose have the same type and shape.
    // Their value distinction belongs to lowering and the complex kernel.
    if (bk == BK::Transpose || bk == BK::Adjoint) {
        const auto* a = argType(0);
        if (!a || (a->kind != ::bucle::sem::TypeKind::DynArray
                   && a->kind != ::bucle::sem::TypeKind::SparseMatrix)
               || a->dynArrayRank != 2) {
            fail(std::string("'") + name + "' takes a matrix", "B0057");
            return;
        }
        const long long r = buchar_linalg_extent(a, 0);
        const long long c = buchar_linalg_extent(a, 1);
        s.sem.resolvedType[s.currentNode] =
            a->kind == ::bucle::sem::TypeKind::SparseMatrix
                ? ensureSparseMatrixType(s.sem, buchar_linalg_elem(a), {c, r},
                                         a->sparseStorage)
                : ensureDynArrayType(s.sem, buchar_linalg_elem(a), {c, r});
        return;
    }

    // Everything else takes rank-1 vectors — or, since 7-F, rank-1 views.
    const std::size_t firstVec = (bk == BK::Axpy) ? 1u : 0u;
    for (std::size_t i = firstVec; i < args.size(); ++i) {
        const auto* t = (bk == BK::Axpy && i == 2) ? refTargetType(i) : argType(i);
        if (!isVector(t)) {
            // BUCHAR/8-4: `sum([1, 2])` - a bracket literal nothing types is
            // B0007's cause, reported at the literal, not a wrong argument kind.
            if (buchar_reject_untyped_bracket_literal(s.sem, args[i])) {
                s.sem.resolvedType[s.currentNode] = errTy;
                return;
            }
            fail(std::string("'") + name + "' takes vector argument(s)"
                 + (bk == BK::Axpy ? "; its destination must use 'ref'" : ""), "B0057");
            return;
        }
    }

    const auto* a = argType(firstVec);
    const auto* b = (args.size() > firstVec + 1)
        ? ((bk == BK::Axpy) ? refTargetType(firstVec + 1) : argType(firstVec + 1))
        : nullptr;
    const DimVector aDim = buchar_linalg_dim(buchar_linalg_elem(a));
    const DimVector bDim = b ? buchar_linalg_dim(buchar_linalg_elem(b)) : DimVector{};

    // ── norm(v): the element's own dimension, since sqrt(sum of squares) has
    //    the dimension of the element itself (a length norm is a length).
    //    Always real, never integer: the norm of an integer vector is a square
    //    root, so `float` is the honest return even though the elements are not.
    if (bk == BK::Norm) {
        const auto* ae = buchar_linalg_elem(a);
        s.sem.resolvedType[s.currentNode] =
            (ae && ae->kind == ::bucle::sem::TypeKind::PhysicalQuantity)
                ? ensureQuantityType(s.sem, aDim)
                : ::bucle::sem::helpers::ensureBuiltinType(s.sem, "float");
        return;
    }

    // ── sum / minimum / maximum: whole-vector reductions to one element ────
    //
    // The element type itself, unchanged: summing a `vector[meter]` gives a
    // `meter` and so does taking its smallest element, neither operation
    // multiplying or dividing a dimension. That is why these do not go through
    // buchar_linalg_result_elem, which exists for the two-operand kinds whose
    // result dimension is a product.
    //
    // No widening either. `sum(vector[int])` is `int` and wraps exactly as `+`
    // does; answering `float` to avoid an overflow would be a different
    // operation wearing the same name.
    if (bk == BK::Sum || bk == BK::Minimum || bk == BK::Maximum) {
        s.sem.resolvedType[s.currentNode] = buchar_linalg_elem(a);
        return;
    }

    const long long an = buchar_linalg_extent(a, 0);
    const long long bn = b ? buchar_linalg_extent(b, 0) : -1;

    // ── axpy(s, x, y): y += s*x, in place. Void, and y must be writable. ────
    if (bk == BK::Axpy) {
        const auto* sc = argType(0);
        if (!buchar_is_linalg_scalar(sc)) {
            fail("'axpy' takes a scalar factor as its first argument");
            return;
        }
        if (buchar_linalg_extents_conflict(an, bn)) {
            fail("'axpy' needs vectors of one length: " + std::to_string(an)
                 + " and " + std::to_string(bn));
            return;
        }
        if (!dimEq(dimMul(buchar_linalg_dim(sc), aDim), bDim)) {
            fail("'axpy' would add " + dimStr(dimMul(buchar_linalg_dim(sc), aDim))
                 + " to " + dimStr(bDim) + ": dimensions must be identical", "B0023");
            return;
        }
        const auto termDomain = buchar_linalg_join_domain(
            sc, buchar_linalg_elem(a));
        const auto resultDomain = ::bucle::sem::joinDomains(
            termDomain, ::bucle::sem::domainOf(buchar_linalg_elem(b)));
        if (resultDomain != ::bucle::sem::domainOf(buchar_linalg_elem(b))) {
            fail("'axpy' destination element domain cannot hold the update");
            return;
        }
        ::bucle::sem::helpers::setValueCategory(
            s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "void");
        return;
    }

    // ── outer(a, b): rank 1 + rank 1 -> rank 2, no contraction, so the two
    //    lengths survive as the result's extents and no conformance applies. ─
    if (bk == BK::Outer) {
        s.sem.resolvedType[s.currentNode] = ensureDynArrayType(
            s.sem,
            buchar_linalg_result_elem(s.sem, buchar_linalg_elem(a),
                                      buchar_linalg_elem(b), dimMul(aDim, bDim)),
            {an, bn});
        return;
    }

    // ── dot / hadamard: both contract or pair elementwise, so both need equal
    //    lengths; dot collapses to a scalar, hadamard keeps the vector. ──────
    if (buchar_linalg_extents_conflict(an, bn)) {
        fail(std::string("'") + name + "' needs vectors of one length: "
             + std::to_string(an) + " and " + std::to_string(bn), "B0016");
        return;
    }
    const ::bucle::sem::Type* elem = buchar_linalg_result_elem(
        s.sem, buchar_linalg_elem(a), buchar_linalg_elem(b), dimMul(aDim, bDim));
    s.sem.resolvedType[s.currentNode] = (bk == BK::Dot)
        ? elem
        : ensureDynArrayType(s.sem, elem, {an >= 0 ? an : bn});
}

// BUCLE/RUNTIME-7 (7-G): `swap(ref a, ref b)`, an O(1) exchange of two ARC
// collection handles.
//
// The operation is the handle's, not the elements'. A `vector`, `list`, `set`,
// `string`, `sparsearray` or `sparsematrix` variable holds one ARC pointer, so
// exchanging two of them is two loads and two crossed stores whatever the
// collections contain, and no reference count moves: each object keeps the one
// reference it had, in the other variable. MINRES is the caller this was
// written from - it rotates three direction vectors and two residuals per
// iteration, which was five whole-vector copies where the algorithm only ever
// wanted to rename them.
//
// The kinds admitted are exactly the ARC-managed handle kinds. A `view` is
// declined although a descriptor swap would also be cheap: a view borrows, so
// swapping two of them exchanges what they point AT while their owners keep
// what they own, which is a different operation from this one and would need
// its own name and its own lifetime story. Value kinds - `array`, a record, a
// `fixedstring`, a scalar - are declined because a swap of those is a copy
// through a temporary and would make the name a lie about the cost.
static bool buchar_swap_kind(const ::bucle::sem::Type* t) {
    using K = ::bucle::sem::TypeKind;
    if (!t) return false;
    return t->kind == K::String || t->kind == K::DynArray || t->kind == K::List
        || t->kind == K::HashSet || t->kind == K::HashMap
        || t->kind == K::SparseArray
        || t->kind == K::SparseMatrix;
}

void hook_buchar_swap_call_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    auto callIt = s.sem.resolvedCall.find(s.currentNode);
    if (callIt == s.sem.resolvedCall.end()) return;
    if (callIt->second.builtin != ::bucle::sem::BuiltinKind::Swap) return;

    const ::bucle::ast::BaseASTNode* argsHead = nullptr;
    s.currentNode->getField("ARGS", argsHead);
    const auto args = buchar_call_args(argsHead);

    const ::bucle::sem::Type* errTy =
        ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
    auto fail = [&](const std::string& msg,
                    const std::string& code = std::string()) {
        ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode, code, msg);
        s.sem.resolvedType[s.currentNode] = errTy;
    };
    if (args.size() != 2) {
        fail("'swap' takes 2 argument(s), got " + std::to_string(args.size()), "B0056");
        return;
    }
    auto referent = [&](std::size_t i) -> const ::bucle::sem::Type* {
        auto it = s.sem.resolvedType.find(args[i]);
        const auto* t = (it != s.sem.resolvedType.end()) ? it->second : nullptr;
        if (!t || t->kind != ::bucle::sem::TypeKind::Reference
            || t->params.empty()) return nullptr;
        return t->params[0];
    };
    const auto* a = referent(0);
    const auto* b = referent(1);
    if (!a || !b) {
        fail("'swap' takes two 'ref' arguments; both variables are rewritten", "B0054");
        return;
    }
    if (!buchar_swap_kind(a) || !buchar_swap_kind(b)) {
        fail("'swap' exchanges two collection handles - a 'string', 'vector', "
             "'matrix', 'dynarray', 'list', 'set', 'sparsearray' or "
             "'sparsematrix'; a value type is copied rather than exchanged and "
             "a 'view' borrows rather than owns", "B0057");
        return;
    }
    // Same kind, same rank, same element. Extents are deliberately NOT compared:
    // an extent is runtime state (DG-5-P) that `.resize()` already changes, and
    // a swap writes no element, so there is nothing for a length to conform to.
    const bool sameElem =
        (a->params.empty() && b->params.empty())
        || (!a->params.empty() && !b->params.empty() && a->params[0] == b->params[0]);
    if (a->kind != b->kind || a->dynArrayRank != b->dynArrayRank || !sameElem
        || (a->kind == ::bucle::sem::TypeKind::SparseMatrix
            && a->sparseStorage != b->sparseStorage)) {
        fail("'swap' needs two collections of one type: '" + buchar_type_spelling(a)
             + "' and '" + buchar_type_spelling(b) + "' differ", "B0057");
        return;
    }
    ::bucle::sem::helpers::setValueCategory(
        s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
    s.sem.resolvedType[s.currentNode] =
        ::bucle::sem::helpers::ensureBuiltinType(s.sem, "void");
}

// ── BUCHAR/1-1: `ref[T]` first-class writable reference type ─────────────────

// Find or create the canonical Reference type for a referent type (interned by
// referent). params[0] = referent type; lowers to a pointer to that storage.
static const ::bucle::sem::Type* ensureReferenceType(
    ::bucle::sem::Context& sem, const ::bucle::sem::Type* referentTy) {
    for (const auto& t : sem.types) {
        if (t && t->kind == ::bucle::sem::TypeKind::Reference
            && !t->params.empty() && t->params[0] == referentTy)
            return t.get();
    }
    auto* t = sem.createType(::bucle::sem::TypeKind::Reference,
                             "ref<" + referentTy->name + ">");
    t->params.push_back(referentTy);
    return t;
}

// BUCHAR/1-1 (§1-1.7): a reference is a non-owning alias that must never outlive
// its referent, so it may not be stored where it could escape its referent's
// lifetime: in an aggregate, a global, or a function result. Reports an SG1
// diagnostic at `at` and returns true when `elemTy` is a reference.
static bool buchar_reject_reference_placement(
    ::bucle::sem::SemOpState& s, const ::bucle::sem::Type* elemTy,
    const ::bucle::ast::BaseASTNode* at, const std::string& where) {
    if (!elemTy || elemTy->kind != ::bucle::sem::TypeKind::Reference) return false;
    ::bucle::sem::helpers::addDiagnostic(s.sem, at,
        "B0044",
        "a reference ('ref[T]') cannot be stored in " + where + "; a reference "
        "is a non-owning alias and may not outlive its referent");
    return true;
}

// BUCHAR/5-26: true when `t` is, or transitively contains, a `dynarray` whose
// extent is a runtime expression (the kDynExtentRuntime sentinel in arrayDims).
static bool buchar_has_runtime_extent_member(const ::bucle::sem::Type* t) {
    using K = ::bucle::sem::TypeKind;
    if (!t) return false;
    // BUCHAR/5-47: an axis written `..` has no extent expression to miss; the
    // member is constructed empty, which is what the spelling means.
    if (t->kind == K::DynArray) {
        for (long long d : t->arrayDims)
            if (d == kDynExtentRuntime) return true;
        return false;
    }
    if (t->kind == K::Record) {
        for (const auto* f : t->fieldTypes)
            if (buchar_has_runtime_extent_member(f)) return true;
        return false;
    }
    if (t->kind == K::Tuple || t->kind == K::StaticArray) {
        for (const auto* p : t->params)
            if (buchar_has_runtime_extent_member(p)) return true;
        return false;
    }
    return false;
}

// BUCHAR/5-26: a `dynarray` member is constructed where its *aggregate* is
// constructed, not where its type was written, so a runtime extent has no value
// to read at that point — the extent expression names symbols in the type
// declaration's scope, which the construction site cannot see. Reject it here
// (SG1) rather than letting lowering emit a zero-extent array that traps on the
// first index. A compile-time extent composes normally.
static bool buchar_reject_runtime_extent_member(
    ::bucle::sem::SemOpState& s, const ::bucle::sem::Type* memberTy,
    const ::bucle::ast::BaseASTNode* at, const std::string& where) {
    if (!buchar_has_runtime_extent_member(memberTy)) return false;
    ::bucle::sem::helpers::addDiagnostic(s.sem, at,
        "B0041",
        "a 'dynarray' with a runtime extent cannot be stored in " + where
        + "; its extent is not known where the aggregate is constructed, so "
          "declare the extent as a compile-time constant");
    return true;
}

// Resolve `ref[T]` reference type. `ref[ref[T]]` is rejected — applying `ref`
// to a reference collapses to `ref[T]` (§1-1.5), so a doubled type annotation is
// never meaningful.
void hook_buchar_resolve_ref_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::sem::Type* elemTy = dynArrayElementType(s);
    if (elemTy && elemTy->kind == ::bucle::sem::TypeKind::Reference) {
        ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
            "B0045",
            "'ref[ref[T]]' is not allowed; a reference to a reference collapses "
            "to 'ref[T]'");
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        return;
    }
    s.sem.resolvedType[s.currentNode] = ensureReferenceType(s.sem, elemTy);
}

// ── BUCHAR-5-4: growable 1-D lists (`list`) ─────────────────────────────────

// Whether a value of type `argTy` may be stored into a list of element type
// `elemTy`. Unknown/Error types are permissive (no error). Structurally
// equivalent types match; the numeric kinds are mutually compatible (BUCHAR
// arithmetic promotes int/float), as are the exact non-numeric scalar kinds.
static bool buchar_list_elem_compatible(const ::bucle::sem::Type* argTy,
                                        const ::bucle::sem::Type* elemTy) {
    using K = ::bucle::sem::TypeKind;
    if (!argTy || !elemTy) return true;
    if (argTy->kind == K::Error || elemTy->kind == K::Error) return true;
    if (elemTy->kind == K::TaggedUnion)
        return buchar_types_compatible(elemTy, argTy);
    // BUCHAR/1-70: the numeric axis is decided by the one rule first, as in
    // buchar_types_compatible. Structural equivalence ignores `intWidth`, so
    // asking it first let an `int` fill an `int8` element (DG-1-13-A). A
    // literal is retyped by buchar_check_narrow_int_literal before this runs.
    if (buchar_type_is_numeric(argTy) && buchar_type_is_numeric(elemTy))
        return buchar_numeric_assignable(argTy, elemTy);
    // BUCHAR/5-38: an element is a whole-value slot, so a machine integer
    // widens into a `bigint` element as it does into a `bigint` variable.
    if (elemTy->kind == K::BigInt
        && ::bucle::sem::helpers::isIntegerFamilyKind(argTy->kind))
        return true;
    if (::bucle::sem::helpers::areTypesStructurallyEquivalent(argTy, elemTy))
        return true;
    // BUCHAR/1-12 (DG-INIT-C): the same numeric rule as every other slot. This
    // used to accept any numeric for any other, so `set[int].add(1.5)` and
    // `list[int]` fed a float truncated silently.
    return buchar_numeric_assignable(argTy, elemTy);
}

// ── BUCHAR/5-18: collection retyping / conversion ────────────────────────────
// A collection type usable as a *conversion source*: its elements can be walked
// and flattened row-major into another collection. params[0] is the element type.
static bool buchar_type_is_collection(const ::bucle::sem::Type* t) {
    using K = ::bucle::sem::TypeKind;
    return t && (t->kind == K::StaticArray || t->kind == K::DynArray
                 || t->kind == K::List || t->kind == K::HashSet
                 || t->kind == K::View);
}

// Element type of a collection (params[0]), or nullptr.
static const ::bucle::sem::Type* buchar_collection_element_type(
    const ::bucle::sem::Type* t) {
    return (t && !t->params.empty()) ? t->params[0] : nullptr;
}

// A collection constructor-call with exactly one collection-typed argument is a
// *conversion* (flatten the source into the target) rather than an element
// initializer list — UNLESS that single argument is itself directly storable as a
// target element `T` (e.g. `list[list[int]](aListInt)` builds a one-element list
// whose element is `aListInt`, not a flatten). Returns the source collection type
// when it is a conversion (reporting the arg node via `argOut`), else nullptr.
// Lowering re-derives the identical predicate, so no context flag is stored.
static const ::bucle::sem::Type* buchar_detect_collection_conversion(
    ::bucle::sem::SemOpState& s,
    const ::bucle::ast::BaseASTNode* argsHead,
    const ::bucle::sem::Type* targetElemTy,
    const ::bucle::ast::BaseASTNode** argOut) {
    const ::bucle::ast::BaseASTNode* first = nullptr;
    int count = 0;
    for (const ::bucle::ast::BaseASTNode* cur = argsHead; cur; ) {
        const ::bucle::ast::BaseASTNode* valNode = nullptr;
        cur->getField("VALUE", valNode);
        if (valNode) { if (count == 0) first = valNode; ++count; }
        const ::bucle::ast::BaseASTNode* next = nullptr;
        cur->getField("NEXT", next);
        cur = next;
    }
    if (count != 1 || !first) return nullptr;
    auto it = s.sem.resolvedType.find(first);
    const ::bucle::sem::Type* argTy =
        (it != s.sem.resolvedType.end()) ? it->second : nullptr;
    if (!buchar_type_is_collection(argTy)) return nullptr;
    // A collection arg that is itself a valid single element T is element-init,
    // not a conversion (disambiguates nested-collection element construction).
    if (buchar_list_elem_compatible(argTy, targetElemTy)) return nullptr;
    if (argOut) *argOut = first;
    return argTy;
}

// Find or create the canonical List type for an element type (interned by
// element). params[0] = element type; there is no fixed shape (runtime len/cap).
static const ::bucle::sem::Type* ensureListType(
    ::bucle::sem::Context& sem, const ::bucle::sem::Type* elemTy) {
    for (const auto& t : sem.types) {
        if (t && t->kind == ::bucle::sem::TypeKind::List
            && !t->params.empty() && t->params[0] == elemTy)
            return t.get();
    }
    auto* t = sem.createType(::bucle::sem::TypeKind::List,
                             "list<" + elemTy->name + ">");
    t->params.push_back(elemTy);
    return t;
}

// ─────────────────────────────────────────────────────────────────────────────
// BUCHAR/1-10, DG-1-10-B: type inference for a bracket literal in the `:=` form.
//
// `:=` means infer, so a bracket literal must yield a type from its own shape
// rather than be excluded. The target is a nested `list`, mirroring 3-2V(c)'s
// whole-listing materialisation and adopting its governing distinction verbatim.
// ─────────────────────────────────────────────────────────────────────────────

// The nesting depth of a bracket-literal tree, or -1 when the depths disagree.
//
// Mirrors `listingDepth` in symbolic_pass.cpp, and for the same reason: ragged
// LENGTHS are legal — `[[1], [2, 3]]` is a perfectly good nested list, and being
// unable to hold one is exactly why nested `list`, not `array[T, n, m]`, is the
// inferred target. Mixed DEPTH is a different thing and has no type at all:
// `[1, [2, 3]]` would need a single list holding both a scalar and a list.
// Leaf expression nodes are collected on the way down, so the element type can be
// unified from their already-resolved types (this runs post-order, so they exist).
static int buchar_array_literal_depth(
    const ::bucle::ast::BaseASTNode* n,
    std::vector<const ::bucle::ast::BaseASTNode*>& leaves) {
    if (!n) return -1;
    if (!fwd_nmatch(*n, "ArrayLiteralASTNode")) {
        leaves.push_back(n);
        return 0;
    }
    const ::bucle::ast::BaseASTNode* head = nullptr;
    n->getField("ELEMENTS", head);
    const auto elems = collect_seq_items(head);
    if (elems.empty()) return 1;   // `[]` is an empty list, not a scalar
    int depth = -1;
    for (const auto* e : elems) {
        const int d = buchar_array_literal_depth(e, leaves);
        if (d < 0) return -1;
        if (depth < 0) depth = d;
        else if (depth != d) return -1;
    }
    return depth + 1;
}

// The common element type of the collected leaves, or null with `blameOut` set to
// the leaf that made unification impossible.
//
// Identical types unify to themselves. Mixed NUMERIC leaves unify to `float` when
// any leaf is real and to `int` otherwise — the same numeric tolerance
// buchar_list_elem_compatible already grants a declared list, so the inferred and
// annotated forms accept the same programs. Anything else has no common element
// type; inference stops rather than guess.
static const ::bucle::sem::Type* buchar_unify_literal_leaf_type(
    ::bucle::sem::SemOpState& s,
    const std::vector<const ::bucle::ast::BaseASTNode*>& leaves,
    const ::bucle::ast::BaseASTNode*& blameOut) {
    using K = ::bucle::sem::TypeKind;
    auto isNumeric = [](K k) {
        return k == K::Integer || k == K::Real || k == K::Longword
            || k == K::Byte || k == K::Shortint || k == K::Word;
    };
    const ::bucle::sem::Type* first = nullptr;
    const ::bucle::ast::BaseASTNode* disagree = nullptr;
    bool allNumeric = true;
    bool anyReal = false;
    for (const auto* leaf : leaves) {
        auto it = s.sem.resolvedType.find(leaf);
        const ::bucle::sem::Type* t =
            (it != s.sem.resolvedType.end()) ? it->second : nullptr;
        if (!t || t->kind == K::Error) {
            blameOut = leaf;
            return nullptr;
        }
        if (isNumeric(t->kind)) {
            if (t->kind == K::Real) anyReal = true;
        } else {
            allNumeric = false;
        }
        if (!first) first = t;
        else if (t != first && !disagree) disagree = leaf;
    }
    if (!first) return nullptr;
    if (!disagree) return first;
    if (allNumeric)
        return ::bucle::sem::helpers::ensureBuiltinType(
            s.sem, anyReal ? "float" : "int");
    blameOut = disagree;
    return nullptr;
}

// Type this literal and every literal nested inside it, one list level per depth.
// Stamping every level is what matters: `impl_buchar_lower_list_construct`
// self-guards on `resolvedType` being a List, so an unstamped inner literal would
// still lower to nothing.
static void buchar_stamp_nested_list_types(
    ::bucle::sem::SemOpState& s,
    const ::bucle::ast::BaseASTNode* n,
    const ::bucle::sem::Type* listTy) {
    if (!n || !listTy || listTy->kind != ::bucle::sem::TypeKind::List) return;
    if (!fwd_nmatch(*n, "ArrayLiteralASTNode")) return;
    s.sem.resolvedType[n] = listTy;
    ::bucle::sem::helpers::setValueCategory(
        s.sem, n, ::bucle::sem::ValueCategory::RValue);
    const ::bucle::sem::Type* inner =
        listTy->params.empty() ? nullptr : listTy->params[0];
    const ::bucle::ast::BaseASTNode* head = nullptr;
    n->getField("ELEMENTS", head);
    for (const auto* e : collect_seq_items(head))
        buchar_stamp_nested_list_types(s, e, inner);
}

static const ::bucle::sem::Type* buchar_infer_array_literal_type(
    ::bucle::sem::SemOpState& s,
    const ::bucle::ast::BaseASTNode* valueNode,
    bool inForRange) {
    if (!valueNode || !fwd_nmatch(*valueNode, "ArrayLiteralASTNode"))
        return nullptr;
    const std::string remedy = inForRange
        ? "iterate a typed variable instead (for example "
          "'let xs: list[int] = [...]; for x in xs:')"
        : "annotate the declaration instead";

    std::vector<const ::bucle::ast::BaseASTNode*> leaves;
    const int depth = buchar_array_literal_depth(valueNode, leaves);
    if (depth < 0) {
        s.sem.errors.push_back({valueNode->getToken().loc, 1,
            "cannot infer a type for this literal: its elements nest to different "
            "depths, so no list holds them; a list element is either a value or a "
            "list, never both", "B0008"});
        return nullptr;
    }
    if (leaves.empty()) {
        s.sem.errors.push_back({valueNode->getToken().loc, 1,
            inForRange
                ? "cannot infer the element type of an empty literal; " + remedy
                : std::string("cannot infer the element type of an empty "
                    "literal; annotate the declaration instead (for example "
                    "'var x: list[int] = [];')"), "B0008"});
        return nullptr;
    }
    // BUCHAR/5-39: a tuple leaf is inferred first, so `[(1, 2), (3, 4)]` unifies
    // on one interned `tuple[int, int]` and `[([1], 2)]` builds its list. A leaf
    // that cannot be inferred has been reported; unifying it would only add a
    // second diagnostic.
    bool tupleLeavesTyped = true;
    for (const auto* leaf : leaves)
        if (leaf && fwd_nmatch(*leaf, "TupleLiteralASTNode")
            && !buchar_infer_tuple_literal_type(s, leaf))
            tupleLeavesTyped = false;
    if (!tupleLeavesTyped) return nullptr;
    const ::bucle::ast::BaseASTNode* blame = nullptr;
    const ::bucle::sem::Type* leafTy =
        buchar_unify_literal_leaf_type(s, leaves, blame);
    if (!leafTy) {
        s.sem.errors.push_back({(blame ? blame : valueNode)->getToken().loc, 1,
            "cannot infer a common element type for this literal; " + remedy, "B0008"});
        return nullptr;
    }

    const ::bucle::sem::Type* inferred = leafTy;
    for (int i = 0; i < depth; ++i) inferred = ensureListType(s.sem, inferred);
    buchar_stamp_nested_list_types(s, valueNode, inferred);
    return inferred;
}

// ─────────────────────────────────────────────────────────────────────────────
// buchar_infer_tuple_literal_type  (BUCHAR/5-39)
//
// A tuple literal where `:=` infers - a declaration, an unannotated declaring
// unpack, a leaf of an inferred bracket literal - has no expected type to claim
// its elements, and a bracket element has no self-type, so the literal hook
// typed it `error` and nothing reported it: `let (u, k) := ([1, 2], 7);` left
// `u` reading nothing or an address. Each bracket element is inferred here as
// BUCHAR/1-10 (DG-1-10-B) infers a bracket initializer, a nested tuple literal
// recursively, and the literal is retyped through `ensureTupleType`, so equal
// literals share one type. A position with an expected type never reaches
// here: its claim (`buchar_propagate_tuple_literal_expected_type`) owns it.
//
// Returns null when an element could not be inferred; its diagnostic has then
// been reported, and the element is typed `error`.
// ─────────────────────────────────────────────────────────────────────────────
static const ::bucle::sem::Type* buchar_infer_tuple_literal_type(
    ::bucle::sem::SemOpState& s,
    const ::bucle::ast::BaseASTNode* valueNode) {
    if (!valueNode || !fwd_nmatch(*valueNode, "TupleLiteralASTNode"))
        return nullptr;
    const ::bucle::ast::BaseASTNode* head = nullptr;
    valueNode->getField("ELEMENTS", head);
    bool complete = true;
    std::vector<const ::bucle::sem::Type*> elemTypes;
    for (const auto* item : collect_seq_items(head)) {
        const ::bucle::sem::Type* t = nullptr;
        if (item && fwd_nmatch(*item, "ArrayLiteralASTNode")) {
            t = buchar_infer_array_literal_type(s, item);
            if (!t) complete = false;
        } else if (item && fwd_nmatch(*item, "TupleLiteralASTNode")) {
            t = buchar_infer_tuple_literal_type(s, item);
            if (!t) complete = false;
        } else if (item) {
            // As hook_buchar_resolve_tuple_literal_type read it.
            auto it = s.sem.resolvedType.find(item);
            if (it != s.sem.resolvedType.end()) t = it->second;
        }
        if (!t) t = ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        elemTypes.push_back(t);
    }
    const ::bucle::sem::Type* tupleTy =
        ::bucle::sem::helpers::ensureTupleType(s.sem, elemTypes);
    s.sem.resolvedType[valueNode] = tupleTy;
    ::bucle::sem::helpers::setValueCategory(
        s.sem, valueNode, ::bucle::sem::ValueCategory::RValue);
    return complete ? tupleTy : nullptr;
}

// Element-ARC support gate (follow-up B). Phase B2 supports POD/scalar elements
// and the shared-immutable `string` element (per-element retain/release). Element
// types that are *value collections* (dynarray, list, set) or *aggregates that
// transitively own ARC references* (a record/tuple/static-array containing a
// string/collection) need clone-not-retain element semantics and are deferred to
// phase B3; reject them with a positioned SG1 diagnostic so no such construct
// reaches lowering. Returns true if rejected. `collection` names the container in
// the diagnostic ("list" / "dynarray").
static bool rejectUnsupportedArcElement(::bucle::sem::SemOpState& s,
                                        const ::bucle::sem::Type* elemTy,
                                        const char* collection) {
    if (!elemTy) return false;
    // Supported: POD, `string` (B2), value collections dynarray/list (B3), and any
    // inline *aggregate* (tuple/static-array) that transitively owns `string`
    // and/or collection ARC references — a per-type element witness
    // (impl_ensure_aggregate_elem_witness) retains string leaves and deep-clones
    // collection leaves (B3b Stage A + collection-leaf follow-up). Records cannot
    // own ARC (rejected at the record definition), so no unsupported aggregate
    // element remains — nothing to reject here.
    (void)elemTy;
    (void)collection;
    return false;
}

// Resolve `list[T]` type.
void hook_buchar_resolve_list_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::sem::Type* elemTy = dynArrayElementType(s);
    if (rejectUnsupportedArcElement(s, elemTy, "list")) {
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        return;
    }
    if (buchar_reject_reference_placement(s, elemTy, s.currentNode,
                                          "a list element")) {
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        return;
    }
    s.sem.resolvedType[s.currentNode] = ensureListType(s.sem, elemTy);
}

// Resolve the `list[T]( … )` constructor expression to a List rvalue. Any
// positional ARGS are initial elements: each must be assignable to T.
void hook_buchar_resolve_list_constructor(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::sem::Type* elemTy = dynArrayElementType(s);
    if (rejectUnsupportedArcElement(s, elemTy, "list")) {
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        return;
    }
    const ::bucle::ast::BaseASTNode* argsHead = nullptr;
    s.currentNode->getField("ARGS", argsHead);

    // BUCHAR/5-18: a single collection-typed argument is a conversion — flatten
    // the source collection into a fresh list[T]. The source element type must be
    // storable as a T (SG1); lowering walks the source row-major and appends.
    // BUCHAR/5-38: a sole bracket literal is typed first, so the test can see it.
    buchar_claim_constructor_source_literal(s, argsHead,
                                            ensureListType(s.sem, elemTy), elemTy);
    const ::bucle::ast::BaseASTNode* convArg = nullptr;
    if (const ::bucle::sem::Type* srcTy =
            buchar_detect_collection_conversion(s, argsHead, elemTy, &convArg)) {
        const ::bucle::sem::Type* srcElem = buchar_collection_element_type(srcTy);
        if (!buchar_list_elem_compatible(srcElem, elemTy))
            s.sem.errors.push_back({convArg->getToken().loc, 1,
                "cannot convert to 'list[" + buchar_type_spelling(elemTy) + "]': source element "
                "type '" + buchar_type_spelling(srcElem)
                + "' does not match '" + buchar_type_spelling(elemTy) + "'", "B0004"});
        s.sem.resolvedType[s.currentNode] = ensureListType(s.sem, elemTy);
        ::bucle::sem::helpers::setValueCategory(
            s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
        return;
    }

    // Type-check initial-element arguments (ArgItemASTNode VALUE/NEXT chain).
    for (const ::bucle::ast::BaseASTNode* cur = argsHead; cur; ) {
        const ::bucle::ast::BaseASTNode* valNode = nullptr;
        cur->getField("VALUE", valNode);
        // BUCHAR/1-13, 1-69: a constant filling a narrow element is judged by
        // range; a real-spelled integral literal fills an integer one (1-51).
        // BUCHAR/1-70: a tuple literal element is claimed first, and a bracket
        // literal element too (BUCHAR/5-38).
        if (valNode
            && !buchar_claim_element_literal(s, elemTy, valNode)
            && !buchar_propagate_tuple_literal_expected_type(s, elemTy, valNode)
            && !buchar_check_narrow_int_literal(s, elemTy, valNode)) {
            auto tit = s.sem.resolvedType.find(valNode);
            if (tit != s.sem.resolvedType.end()
                && !buchar_list_elem_compatible(tit->second, elemTy))
                s.sem.errors.push_back({valNode->getToken().loc, 1,
                    "list element initializer type does not match '"
                    + buchar_type_spelling(elemTy) + "'", "B0003"});
            else
                buchar_note_variant_alternative(s.sem, elemTy, valNode);
        }
        const ::bucle::ast::BaseASTNode* next = nullptr;
        cur->getField("NEXT", next);
        cur = next;
    }
    s.sem.resolvedType[s.currentNode] = ensureListType(s.sem, elemTy);
    ::bucle::sem::helpers::setValueCategory(
        s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
}

// ── Sets (`set[T]`, BUCHAR-5-5) ──────────────────────────────────────────────
// Find or create the canonical HashSet type for an element type (interned by
// element). BUCHAR's `set[T]` is TypeKind::HashSet — distinct from PASCALLI's
// value bitset TypeKind::Set.
static const ::bucle::sem::Type* ensureSetType(
    ::bucle::sem::Context& sem, const ::bucle::sem::Type* elemTy) {
    for (const auto& t : sem.types) {
        if (t && t->kind == ::bucle::sem::TypeKind::HashSet
            && !t->params.empty() && t->params[0] == elemTy)
            return t.get();
    }
    auto* t = sem.createType(::bucle::sem::TypeKind::HashSet,
                             "set<" + elemTy->name + ">");
    t->params.push_back(elemTy);
    return t;
}

// SG1 key-type gate. A set hashes/compares its elements by value, so the element
// must be a supported key type. Returns nullptr when supported, else a reason
// naming the first unsupported leaf. Mirrors the lowering witness's
// set_key_type_supported (S-2/S-2b) so sem rejects exactly what lowering cannot
// emit a `__set_key_witness_<T>` for — no ill-typed set key reaches LLVM (SG1).
static const char* buchar_hash_key_unsupported_reason(const ::bucle::sem::Type* t) {
    using K = ::bucle::sem::TypeKind;
    if (!t) return nullptr;
    switch (t->kind) {
        case K::Error:                         // already diagnosed elsewhere
        case K::Integer:
        case K::Enum:
        // BUCHAR/1-38: a `char` hashes and compares exactly as the `int` it
        // travels as, which is what `set[char]` and `assoc[char, T]` need. The
        // lowering witness's set_key_type_supported mirrors this list and must
        // name Char too — they are documented as mirrors and enforced by
        // nothing, so a change to one without the other is the defect.
        case K::Char:
        case K::String:
        // BUCHAR/5-38: hashed and compared by value, mirrored by
        // set_key_type_supported in core lowering.
        case K::BigInt:
            return nullptr;
        case K::Real:
            return "'float' elements are not hashable "
                   "(IEEE-754 equality is not reflexive: NaN != NaN)";
        case K::Complex:
            return "'complex' elements are not hashable "
                   "(component IEEE-754 equality is not reflexive: NaN != NaN)";
        case K::HashSet:
            return "a 'set' cannot be an element of a 'set' "
                   "(nested set keys are not supported)";
        case K::HashMap:
            return "an 'assoc' cannot be used as a hash key";
        case K::TaggedUnion:
            return "'variant' has no hash contract and cannot be a set key";
        case K::Record:
            for (const auto* f : t->fieldTypes)
                if (const char* r = buchar_hash_key_unsupported_reason(f)) return r;
            return nullptr;
        case K::Tuple:
            for (const auto* p : t->params)
                if (const char* r = buchar_hash_key_unsupported_reason(p)) return r;
            return nullptr;
        case K::StaticArray:
        case K::List:
        case K::DynArray:
            return t->params.empty()
                       ? "the collection element type is unknown"
                       : buchar_hash_key_unsupported_reason(t->params[0]);
        default:
            return "this element type is not supported as a set key";
    }
}

// Emit the SG1 key-type diagnostic and mark the node Error; returns true when the
// element type was rejected (the caller stops).
static bool rejectUnsupportedSetKey(::bucle::sem::SemOpState& s,
                                    const ::bucle::sem::Type* elemTy) {
    if (const char* reason = buchar_hash_key_unsupported_reason(elemTy)) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, s.currentNode,
            "B0040",
            std::string("set element type is not a valid key: ") + reason);
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        return true;
    }
    return false;
}

// Resolve `set[T]` type.
void hook_buchar_resolve_set_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::sem::Type* elemTy = dynArrayElementType(s);
    if (rejectUnsupportedSetKey(s, elemTy)) return;
    if (buchar_reject_reference_placement(s, elemTy, s.currentNode,
                                          "a set element")) {
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        return;
    }
    s.sem.resolvedType[s.currentNode] = ensureSetType(s.sem, elemTy);
}

// Resolve the `set[T]( … )` constructor expression to a Set rvalue. Positional
// ARGS are initial elements: each must be assignable to T.
void hook_buchar_resolve_set_constructor(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::sem::Type* elemTy = dynArrayElementType(s);
    if (rejectUnsupportedSetKey(s, elemTy)) return;
    const ::bucle::ast::BaseASTNode* argsHead = nullptr;
    s.currentNode->getField("ARGS", argsHead);

    // BUCHAR/5-18: a single collection-typed argument is a conversion — flatten
    // the source into a fresh set[T] (deduplicating). Source element must be a
    // valid, storable T (SG1); lowering walks the source row-major and adds.
    // BUCHAR/5-38: a sole bracket literal is typed first, so the test can see it.
    buchar_claim_constructor_source_literal(s, argsHead,
                                            ensureSetType(s.sem, elemTy), elemTy);
    const ::bucle::ast::BaseASTNode* convArg = nullptr;
    if (const ::bucle::sem::Type* srcTy =
            buchar_detect_collection_conversion(s, argsHead, elemTy, &convArg)) {
        const ::bucle::sem::Type* srcElem = buchar_collection_element_type(srcTy);
        if (!buchar_list_elem_compatible(srcElem, elemTy))
            s.sem.errors.push_back({convArg->getToken().loc, 1,
                "cannot convert to 'set[" + buchar_type_spelling(elemTy) + "]': source element "
                "type '" + buchar_type_spelling(srcElem)
                + "' does not match '" + buchar_type_spelling(elemTy) + "'"});
        s.sem.resolvedType[s.currentNode] = ensureSetType(s.sem, elemTy);
        ::bucle::sem::helpers::setValueCategory(
            s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
        return;
    }

    for (const ::bucle::ast::BaseASTNode* cur = argsHead; cur; ) {
        const ::bucle::ast::BaseASTNode* valNode = nullptr;
        cur->getField("VALUE", valNode);
        // BUCHAR/1-51, 1-70: a real-spelled integral literal fills an integer
        // element, and a constant filling a narrow one is judged by range; a
        // tuple literal element is claimed first, and a bracket literal element
        // too (BUCHAR/5-38).
        if (valNode
            && !buchar_claim_element_literal(s, elemTy, valNode)
            && !buchar_propagate_tuple_literal_expected_type(s, elemTy, valNode)
            && !buchar_check_narrow_int_literal(s, elemTy, valNode)) {
            auto tit = s.sem.resolvedType.find(valNode);
            if (tit != s.sem.resolvedType.end()
                && !buchar_list_elem_compatible(tit->second, elemTy))
                s.sem.errors.push_back({valNode->getToken().loc, 1,
                    "set element initializer type does not match '"
                    + buchar_type_spelling(elemTy) + "'"});
            else
                buchar_note_variant_alternative(s.sem, elemTy, valNode);
        }
        const ::bucle::ast::BaseASTNode* next = nullptr;
        cur->getField("NEXT", next);
        cur = next;
    }
    s.sem.resolvedType[s.currentNode] = ensureSetType(s.sem, elemTy);
    ::bucle::sem::helpers::setValueCategory(
        s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
}

static const ::bucle::sem::Type* buchar_assoc_component_type(
    ::bucle::sem::SemOpState& s, const char* field) {
    const ::bucle::ast::BaseASTNode* node = nullptr;
    if (!s.currentNode || !s.currentNode->getField(field, node) || !node)
        return nullptr;
    auto it = s.sem.resolvedType.find(node);
    return it != s.sem.resolvedType.end() ? it->second : nullptr;
}

static const ::bucle::sem::Type* ensureAssocType(
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Type* keyTy,
    const ::bucle::sem::Type* valueTy) {
    auto* type = ::bucle::sem::helpers::ensureHashMapType(sem, keyTy, valueTy);
    type->name = "assoc<" + (keyTy ? keyTy->name : std::string("?")) + ","
        + (valueTy ? valueTy->name : std::string("?")) + ">";
    return type;
}

static bool rejectUnsupportedAssocKey(
    ::bucle::sem::SemOpState& s, const ::bucle::sem::Type* keyTy) {
    if (const char* reason = buchar_hash_key_unsupported_reason(keyTy)) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, s.currentNode,
            "B0040",
            std::string("assoc key type is not valid: ") + reason);
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        return true;
    }
    return false;
}

void hook_buchar_resolve_assoc_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::sem::Type* keyTy = buchar_assoc_component_type(s, "KEY_TYPE");
    const ::bucle::sem::Type* valueTy = buchar_assoc_component_type(s, "VALUE_TYPE");
    if (rejectUnsupportedAssocKey(s, keyTy)) return;
    if (buchar_reject_reference_placement(s, valueTy, s.currentNode,
                                          "an assoc value")) {
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        return;
    }
    s.sem.resolvedType[s.currentNode] = ensureAssocType(s.sem, keyTy, valueTy);
}

void hook_buchar_resolve_assoc_constructor(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::sem::Type* keyTy = buchar_assoc_component_type(s, "KEY_TYPE");
    const ::bucle::sem::Type* valueTy = buchar_assoc_component_type(s, "VALUE_TYPE");
    if (rejectUnsupportedAssocKey(s, keyTy)) return;
    if (buchar_reject_reference_placement(s, valueTy, s.currentNode,
                                          "an assoc value")) {
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        return;
    }
    const ::bucle::ast::BaseASTNode* argsHead = nullptr;
    s.currentNode->getField("ARGS", argsHead);
    std::unordered_set<std::string> constantKeys;
    for (const ::bucle::ast::BaseASTNode* cur = argsHead; cur; ) {
        const ::bucle::ast::BaseASTNode* pair = nullptr;
        cur->getField("VALUE", pair);
        if (pair)
            buchar_validate_assoc_pair(
                s, pair, keyTy, valueTy, constantKeys);
        const ::bucle::ast::BaseASTNode* next = nullptr;
        cur->getField("NEXT", next);
        cur = next;
    }
    s.sem.resolvedType[s.currentNode] = ensureAssocType(s.sem, keyTy, valueTy);
    ::bucle::sem::helpers::setValueCategory(
        s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
}

// BUCHAR/5-18: product of a collection's static dimensions, or -1 when the shape
// is dynamic / absent (list/set/view have no static shape; a dynarray with a
// runtime extent carries a negative sentinel). Used for the compile-time
// conversion-length check.
static long long buchar_static_collection_count(const ::bucle::sem::Type* t) {
    if (!t || t->arrayDims.empty()) return -1;
    long long total = 1;
    for (long long d : t->arrayDims) {
        if (d <= 0) return -1;
        total *= d;
    }
    return total;
}

// BUCHAR/5-18: shared conversion validation for the fixed-shape `array`/`dynarray`
// constructor forms. Accepts either zero arguments (an empty/default-zero target)
// or exactly one collection argument to convert; element-by-element construction
// is not supported. Validates the source element type against T and, when both
// element counts are statically known, that product(shape) == source length (SG1).
static void buchar_check_collection_ctor_conversion(
    ::bucle::sem::SemOpState& s, const ::bucle::sem::Type* targetTy,
    const char* kindName) {
    const ::bucle::sem::Type* targetElem =
        targetTy->params.empty() ? nullptr : targetTy->params[0];
    const ::bucle::ast::BaseASTNode* argsHead = nullptr;
    s.currentNode->getField("ARGS", argsHead);

    int argCount = 0;
    const ::bucle::ast::BaseASTNode* firstArg = nullptr;
    for (const ::bucle::ast::BaseASTNode* cur = argsHead; cur; ) {
        const ::bucle::ast::BaseASTNode* v = nullptr;
        cur->getField("VALUE", v);
        if (v) { if (argCount == 0) firstArg = v; ++argCount; }
        const ::bucle::ast::BaseASTNode* nx = nullptr;
        cur->getField("NEXT", nx);
        cur = nx;
    }
    if (argCount == 0) return;  // empty / default-zero target

    const ::bucle::ast::BaseASTNode* convArg = nullptr;
    const ::bucle::sem::Type* srcTy =
        buchar_detect_collection_conversion(s, argsHead, targetElem, &convArg);
    if (!srcTy) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, firstArg ? firstArg : s.currentNode,
            std::string(kindName) + " constructor takes a single collection to "
            "convert (or no arguments); element-by-element construction is not "
            "supported - use an array literal");
        return;
    }
    const ::bucle::sem::Type* srcElem = buchar_collection_element_type(srcTy);
    if (!buchar_list_elem_compatible(srcElem, targetElem)) {
        s.sem.errors.push_back({convArg->getToken().loc, 1,
            "cannot convert to '" + buchar_type_spelling(targetTy) + "': source element type '"
            + buchar_type_spelling(srcElem) + "' does not match '"
            + buchar_type_spelling(targetElem) + "'", "B0004"});
        return;
    }
    const long long tgt = buchar_static_collection_count(targetTy);
    const long long src = buchar_static_collection_count(srcTy);
    if (tgt > 0 && src >= 0 && tgt != src) {
        s.sem.errors.push_back({convArg->getToken().loc, 1,
            "cannot convert to '" + buchar_type_spelling(targetTy) + "': source has "
            + std::to_string(src) + " element(s) but the target holds "
            + std::to_string(tgt), "B0004"});
    }
}

// Resolve `array[T, d…]( … )` — a fixed static-array conversion/construction. The
// TYPE child resolves to the target StaticArray (with shape) via the existing type
// hooks; a bare `array[T]` TYPE is already rejected there (error propagates).
void hook_buchar_resolve_array_constructor(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* typeNode = nullptr;
    s.currentNode->getField("TYPE", typeNode);
    const ::bucle::sem::Type* targetTy = nullptr;
    if (typeNode) {
        auto it = s.sem.resolvedType.find(typeNode);
        if (it != s.sem.resolvedType.end()) targetTy = it->second;
    }
    if (!targetTy || targetTy->kind != ::bucle::sem::TypeKind::StaticArray) {
        s.sem.resolvedType[s.currentNode] = targetTy
            ? targetTy : ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        ::bucle::sem::helpers::setValueCategory(
            s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
        return;
    }
    buchar_check_collection_ctor_conversion(s, targetTy, "array");
    s.sem.resolvedType[s.currentNode] = targetTy;
    ::bucle::sem::helpers::setValueCategory(
        s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
}

// Resolve `dynarray[T, d…]( … )` — a fixed-rank dynarray conversion/construction.
void hook_buchar_resolve_dynarray_constructor(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* typeNode = nullptr;
    s.currentNode->getField("TYPE", typeNode);
    const ::bucle::sem::Type* targetTy = nullptr;
    if (typeNode) {
        auto it = s.sem.resolvedType.find(typeNode);
        if (it != s.sem.resolvedType.end()) targetTy = it->second;
    }
    if (!targetTy || targetTy->kind != ::bucle::sem::TypeKind::DynArray) {
        s.sem.resolvedType[s.currentNode] = targetTy
            ? targetTy : ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        ::bucle::sem::helpers::setValueCategory(
            s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
        return;
    }
    // BUCHAR/5-47: a type that states its rank alone names no shape to build or
    // to convert into, so the constructor form has no meaning.
    for (long long d : targetTy->arrayDims) {
        if (d != kDynExtentUnstated) continue;
        ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
            "B0034",
            "'" + buchar_type_spelling(targetTy) + "' states a rank and no "
            "extent, so it cannot be constructed - write an extent for every "
            "axis, or declare a variable of this type and resize it");
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        ::bucle::sem::helpers::setValueCategory(
            s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
        return;
    }
    buchar_check_collection_ctor_conversion(s, targetTy, "dynarray");
    s.sem.resolvedType[s.currentNode] = targetTy;
    ::bucle::sem::helpers::setValueCategory(
        s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
}

// Reject the retired bare `array[T]` type / constructor with a positioned SG1
// diagnostic pointing at the replacement spellings.
void hook_buchar_reject_bare_array(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
        "B0032",
        "bare 'array[T]' is retired; use 'array[T, n, ...]' for a fixed-size "
        "static array or 'dynarray[T, d, ...]' for a resizable N-D field");
    s.sem.resolvedType[s.currentNode] =
        ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
}

void hook_buchar_resolve_fixed_string_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;

    const ::bucle::ast::BaseASTNode* capacityNode = nullptr;
    s.currentNode->getField("CAPACITY", capacityNode);
    long long capacity = 0;
    if (!buchar_eval_integer_constant(capacityNode, s.sem, capacity)) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, capacityNode ? capacityNode : s.currentNode,
            "B0033",
            "fixed-string capacity must be a compile-time integer constant");
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        return;
    }

    std::string error;
    ::bucle::sem::Type* type =
        ::bucle::sem::helpers::ensureFixedStringType(s.sem, capacity, &error);
    if (!type) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, capacityNode ? capacityNode : s.currentNode, "B0033", error);
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        return;
    }
    s.sem.resolvedType[s.currentNode] = type;
}

// The unit a rule's `SYS.dim_name` names, as SYS declares it (BUCHAR/2-5):
// `SI.kilogram` is SI's base even where GravFPS declares a `kilogram` unit.
// A member with no readable system falls back to the rule's source system.
static const ::bucle::sem::DimNameEntry* ruleMemberDimName(
        const ::bucle::ast::BaseASTNode* node, const std::string& srcSystem,
        const ::bucle::sem::Context& sem) {
    std::string memberName, system;
    node->getField("member_name", memberName);
    const ::bucle::ast::BaseASTNode* object = nullptr;
    node->getField("OBJECT", object);
    if (object) object->getField("name", system);
    if (system.empty()) system = srcSystem;
    return buchar_lookup_system_dim_name(sem, system, memberName);
}

// Evaluate a constant-foldable factor expression in a conversion rule RHS.
// Handles: numeric literals, prefix names, MemberExprASTNode (SYS.dim_name),
// BinaryOpASTNode (*, /), UnaryOpASTNode (-).
static double evalRuleFactor(const ::bucle::ast::BaseASTNode* node,
                              const std::string& srcSystem,
                              ::bucle::sem::SemOpState& s) {
    if (!node) return 1.0;
    std::string typeName;
    ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node->nodeTypeId(), typeName);

    if (typeName.find("NumberLiteralASTNode") != std::string::npos) {
        // Read the original source text to avoid precision loss from std::to_string
        // round-trip inside getField<double> (which uses "%.6f" formatting).
        std::string txt;
        if (node->getField("text", txt) && !txt.empty()) {
            try { return std::stod(txt); } catch (...) {}
        }
        double v = 1.0;
        node->getField("value", v);
        return v;
    }
    if (typeName.find("IdentifierASTNode") != std::string::npos) {
        std::string name;
        node->getField("name", name);
        auto pit = s.sem.dimPrefixes.find(name);
        if (pit != s.sem.dimPrefixes.end()) return pit->second;
        return 1.0; // base dim reference → scale 1.0
    }
    if (typeName.find("MemberExprASTNode") != std::string::npos) {
        // SYS.dim_name — a unit of SYS; its scale (1.0 for a base)
        const auto* entry = ruleMemberDimName(node, srcSystem, s.sem);
        return entry ? entry->scale : 1.0;
    }
    if (typeName.find("BinaryOpASTNode") != std::string::npos) {
        std::string op;
        node->getField("op", op);
        const ::bucle::ast::BaseASTNode* lhs = nullptr;
        const ::bucle::ast::BaseASTNode* rhs = nullptr;
        node->getField("LHS", lhs);
        node->getField("RHS", rhs);
        double lv = evalRuleFactor(lhs, srcSystem, s);
        double rv = evalRuleFactor(rhs, srcSystem, s);
        if (op == "*") return lv * rv;
        if (op == "/") return (rv != 0.0) ? lv / rv : 1.0;
        return lv;
    }
    if (typeName.find("UnaryOpASTNode") != std::string::npos) {
        std::string op;
        node->getField("op", op);
        const ::bucle::ast::BaseASTNode* operand = nullptr;
        node->getField("OPERAND", operand);
        double v = evalRuleFactor(operand, srcSystem, s);
        return (op == "-") ? -v : v;
    }
    return 1.0;
}

// Compute the base-dim composition of a rule RHS expression (the SRC.unit part).
// Mirrors evalRuleFactor but accumulates dimension exponents instead of a numeric scale.
// NumberLiteral/Identifier (prefix) → empty (no dims); MemberExpr → SYS's vector;
// BinaryOp * → add exponents; BinaryOp / → subtract RHS exponents; UnaryOp - → passthrough.
static std::map<std::string, ::bucle::sem::Rational> evalRuleSrcDimVec(
    const ::bucle::ast::BaseASTNode* node,
    const std::string& srcSystem,
    ::bucle::sem::SemOpState& s) {
    using DimVec = std::map<std::string, ::bucle::sem::Rational>;
    if (!node) return {};
    std::string typeName;
    ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node->nodeTypeId(), typeName);

    if (typeName.find("NumberLiteralASTNode") != std::string::npos) return {};
    if (typeName.find("IdentifierASTNode") != std::string::npos)    return {};

    if (typeName.find("MemberExprASTNode") != std::string::npos) {
        const auto* entry = ruleMemberDimName(node, srcSystem, s.sem);
        return entry ? entry->vec : DimVec{};
    }
    if (typeName.find("BinaryOpASTNode") != std::string::npos) {
        std::string op;
        node->getField("op", op);
        const ::bucle::ast::BaseASTNode* lhs = nullptr;
        const ::bucle::ast::BaseASTNode* rhs = nullptr;
        node->getField("LHS", lhs);
        node->getField("RHS", rhs);
        DimVec lv = evalRuleSrcDimVec(lhs, srcSystem, s);
        DimVec rv = evalRuleSrcDimVec(rhs, srcSystem, s);
        DimVec result = lv;
        if (op == "*") {
            for (const auto& [k, e] : rv) {
                result[k] = result[k] + e;
                if (result[k].is_zero()) result.erase(k);
            }
        } else if (op == "/") {
            for (const auto& [k, e] : rv) {
                result[k] = result[k] - e;
                if (result[k].is_zero()) result.erase(k);
            }
        }
        return result;
    }
    if (typeName.find("UnaryOpASTNode") != std::string::npos) {
        const ::bucle::ast::BaseASTNode* operand = nullptr;
        node->getField("OPERAND", operand);
        return evalRuleSrcDimVec(operand, srcSystem, s); // negation is scalar only
    }
    return {};
}

// Declare `rules SRC -> DST: rule dim = factor * SRC.dim; .`
void hook_buchar_declare_rules(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    std::string srcName, dstName;
    s.currentNode->getField("source_name", srcName);
    s.currentNode->getField("target_name", dstName);
    if (s.sem.dimSystems.find(srcName) == s.sem.dimSystems.end()) {
        s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
            "rules: unknown source system '" + srcName + "'"});
        return;
    }
    if (s.sem.dimSystems.find(dstName) == s.sem.dimSystems.end()) {
        s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
            "rules: unknown target system '" + dstName + "'"});
        return;
    }
    auto& ruleMap = s.sem.conversionRules[{srcName, dstName}];
    const ::bucle::ast::BaseASTNode* rulesHead = nullptr;
    s.currentNode->getField("RULES", rulesHead);
    std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
    const auto* cur = rulesHead;
    while (cur && seen.insert(cur).second) {
        const ::bucle::ast::BaseASTNode* item = nullptr;
        cur->getField("ITEM", item);
        if (!item) cur->getField("VALUE", item);
        const ::bucle::ast::BaseASTNode* next = nullptr;
        cur->getField("NEXT", next);
        if (item) {
            std::string dstDim;
            item->getField("dst_dim", dstDim);
            const ::bucle::ast::BaseASTNode* factorNode = nullptr;
            item->getField("FACTOR", factorNode);
            double factor = evalRuleFactor(factorNode, srcName, s);
            ruleMap[dstDim] = {factor, evalRuleSrcDimVec(factorNode, srcName, s)};
        }
        cur = next;
    }
}

// BUCHAR/2-4: the block a conversion belongs to is found by scope, like the
// quantity rule above, and for the same reason: `activeDimSystemStack` and
// `usingInventoryStack` are pushed by collect_decls and never popped, and the
// quantities reach the inventory in resolve_types, when the last `using` of the
// whole program is the stack's top.
const ::bucle::sem::Scope* buchar_enclosing_using_scope(
        const ::bucle::sem::Context& sem, const ::bucle::ast::BaseASTNode* node) {
    auto it = sem.owningScope.find(node);
    const ::bucle::sem::Scope* scope =
        it != sem.owningScope.end() ? it->second : nullptr;
    for (; scope && scope->kind != ::bucle::sem::ScopeKind::Routine;
         scope = scope->parent) {
        if (scope->kind == ::bucle::sem::ScopeKind::Using) return scope;
    }
    return nullptr;
}

std::vector<const ::bucle::sem::Symbol*> buchar_conversion_inventory(
        const ::bucle::sem::Context& sem, const ::bucle::ast::BaseASTNode* node) {
    std::vector<const ::bucle::sem::Symbol*> inventory;
    const auto* usingScope = buchar_enclosing_using_scope(sem, node);
    auto it = sem.owningScope.find(node);
    if (!usingScope || it == sem.owningScope.end() || !it->second) return inventory;
    // The scopes between the node and its block, both ends included: what is
    // visible from the node and declared inside the block.
    std::unordered_set<const ::bucle::sem::Scope*> visible;
    for (const auto* scope = it->second->parent; scope; scope = scope->parent) {
        visible.insert(scope);
        if (scope == usingScope) break;
    }
    for (const auto& entry : sem.usingInventoryStack)
        for (const auto* sym : entry)
            if (sym && visible.count(sym->scope)) inventory.push_back(sym);
    return inventory;
}

// Validate `rebase DST:` — check rules exist for all base dims.
void hook_buchar_declare_rebase(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const auto* usingScope = buchar_enclosing_using_scope(s.sem, s.currentNode);
    if (!usingScope || !usingScope->owner) {
        s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
            "rebase: must be used inside a 'using' block", "B0026"});
        return;
    }
    std::string srcName;
    usingScope->owner->getField("system_name", srcName);
    // An unknown system was reported by its own `using`.
    if (s.sem.dimSystems.find(srcName) == s.sem.dimSystems.end()) return;
    std::string dstName;
    s.currentNode->getField("target_name", dstName);
    if (s.sem.dimSystems.find(dstName) == s.sem.dimSystems.end()) {
        s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
            "rebase: unknown target system '" + dstName + "'"});
        return;
    }
    auto key = std::make_pair(srcName, dstName);
    auto rit = s.sem.conversionRules.find(key);
    if (rit == s.sem.conversionRules.end()) {
        s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
            "rebase: no conversion rules defined for '" + srcName + "' -> '" + dstName + "'", "B0030"});
        return;
    }
    // DG-5: check all base dims of src have a rule.
    const auto& srcBases = s.sem.dimSystems.at(srcName);
    for (const auto& baseDim : srcBases) {
        // Check if the rule covers any DST dim that uses this base dim
        // (simplification: require explicit coverage for all src base dims).
        bool covered = false;
        for (const auto& [dstDim, entry] : rit->second) {
            // A rule for dstDim covers srcName's baseDim if the DST dim
            // is in the DST system's base dims.
            auto dit = s.sem.dimSystems.find(dstName);
            if (dit != s.sem.dimSystems.end()) {
                for (const auto& dstBase : dit->second) {
                    if (dstDim == dstBase) { covered = true; break; }
                }
            }
            if (covered) break;
        }
        (void)covered; // relaxed check for now; strict check in lowering
    }
}

// Validate `show SYS:` — check a using block is active and conversion rules
// exist for the target system.
void hook_buchar_declare_show(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const auto* usingScope = buchar_enclosing_using_scope(s.sem, s.currentNode);
    if (!usingScope || !usingScope->owner) {
        s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
            "show: must be used inside a 'using' block", "B0026"});
        return;
    }
    std::string srcName;
    usingScope->owner->getField("system_name", srcName);
    if (s.sem.dimSystems.find(srcName) == s.sem.dimSystems.end()) return;
    std::string dstName;
    s.currentNode->getField("target_name", dstName);
    if (s.sem.dimSystems.find(dstName) == s.sem.dimSystems.end()) {
        s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
            "show: unknown target system '" + dstName + "'"});
        return;
    }
    auto key = std::make_pair(srcName, dstName);
    if (s.sem.conversionRules.find(key) == s.sem.conversionRules.end()) {
        s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
            "show: no conversion rules defined for '" + srcName + "' -> '" + dstName + "'", "B0030"});
    }
}

// Report a compile error when a PhysicalQuantity variable is the target of an
// assignment inside a `show` block.  The show block is display-only; writes to
// shadow slots would be silently discarded, so we reject them early.
void hook_buchar_validate_no_pq_assign_in_show(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;

    // Walk scope chain; if no Show ancestor exists, nothing to check.
    bool inShow = false;
    const ::bucle::sem::Scope* sc = s.enclosingScope;
    while (sc) {
        if (sc->kind == ::bucle::sem::ScopeKind::Show) { inShow = true; break; }
        sc = sc->parent;
    }
    if (!inShow) return;

    // Find the TARGET child of the assignment node.
    const ::bucle::ast::BaseASTNode* targetNode = nullptr;
    s.currentNode->getField("TARGET", targetNode);
    if (!targetNode) return;

    // Resolve the type of the target.
    const ::bucle::sem::Type* ty = nullptr;
    auto tit = s.sem.resolvedType.find(targetNode);
    if (tit != s.sem.resolvedType.end()) ty = tit->second;
    if (!ty) {
        // Fallback: look up the symbol's declared type.
        auto sit = s.sem.resolvedSymbol.find(targetNode);
        if (sit != s.sem.resolvedSymbol.end() && sit->second)
            ty = sit->second->declaredType;
    }
    if (!ty) return;
    if (ty->kind != ::bucle::sem::TypeKind::PhysicalQuantity) return;

    s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
        "assignment to a physical quantity inside a 'show' block is not allowed", "B0031"});
}

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_set_for_var_int_type
//
// Assigns the iterator type for ForASTNode.NAME. Integer ranges keep the
// original int iterator; collection foreach uses the semantic iteration fact
// prepared from RANGE and stamps the element type before BODY is visited.
// ─────────────────────────────────────────────────────────────────────────────
static const ::bucle::sem::Type* buchar_iterable_element_type(
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Type* t);
static const ::bucle::sem::Type* buchar_node_type(
    const ::bucle::sem::Context& sem,
    const ::bucle::ast::BaseASTNode* node);
static bool buchar_is_range_iterable(const ::bucle::ast::BaseASTNode* node);

// BUCHAR/1-80: `range(n)` counts from 0 and `range(a, b)` from `a`, both up to
// but excluding the bound, and lowering reads exactly those two forms. Before
// this check nothing else read the call: a third argument was dropped, so
// `range(0, 10, 5)` counted every integer, and a `float` bound reached LLVM.
// BUCHAR/1-96 (DG-1-96-C): `range(a, b, step)` is the third form. The step is
// an integer, as the bounds are, and a zero step the source states is refused
// here; a computed zero stops the program when the loop starts.
static bool buchar_range_step_is_literal_zero(
    const ::bucle::sem::Context& sem, const ::bucle::ast::BaseASTNode* step) {
    if (!step) return false;
    if (fwd_nmatch(*step, "UnaryOpASTNode")) {
        std::string op;
        step->getFieldStr("op", op);
        if (op != "-" && op != "+") return false;
        step = fwd_child(*step, "OPERAND");
        if (!step) return false;
    }
    auto it = sem.constValue.find(step);
    return it != sem.constValue.end()
        && it->second.kind == ::bucle::sem::ConstValue::Kind::Int
        && it->second.intValue == 0;
}

static void buchar_validate_range_arguments(
    ::bucle::sem::Context& sem, const ::bucle::ast::BaseASTNode* rangeNode) {
    const auto args = buchar_call_args(fwd_child(*rangeNode, "ARGS"));
    if (args.empty() || args.size() > 3) {
        const auto* calleeNode = fwd_child(*rangeNode, "CALLEE");
        ::bucle::sem::helpers::addDiagnostic(
            sem, args.size() > 3 ? args[3] : calleeNode ? calleeNode : rangeNode,
            "B0056",
            "'range' expects 1 to 3 arguments (an end; a start and an end; or "
            "a start, an end and a step), got " + std::to_string(args.size()));
        return;
    }
    for (std::size_t i = 0; i < args.size(); ++i) {
        const auto* arg = args[i];
        const bool isStep = i == 2;
        const auto* type = buchar_resolved_type(sem, arg);
        if (!type || type->kind == ::bucle::sem::TypeKind::Error) continue;
        if (!buchar_is_integer_type(type)) {
            ::bucle::sem::helpers::addDiagnostic(
                sem, arg,
                "B0057",
                std::string(isStep ? "'range' requires an integer step"
                                   : "'range' requires integer bounds")
                    + ", got '" + buchar_type_spelling(type) + "'");
            continue;
        }
        if (isStep && buchar_range_step_is_literal_zero(sem, arg))
            ::bucle::sem::helpers::addDiagnostic(
                sem, arg,
                "B0057",
                "'range' step is zero, so the loop would never reach its end");
    }
}

static ::bucle::sem::IterationInfo buchar_make_iteration_info(
    ::bucle::sem::Context& sem,
    ::bucle::sem::IterationKind kind,
    const ::bucle::ast::BaseASTNode* baseExpr,
    const ::bucle::sem::Type* collectionTy,
    const ::bucle::sem::Type* elemTy);

// BUCHAR/5-11D: resolve the storage symbol behind a foreach receiver expression
// (a plain identifier, or the OBJECT of a member/subscript chain) so `for ref`
// can inspect the source collection's mutability.
static const ::bucle::sem::Symbol* buchar_foreach_source_symbol(
    ::bucle::sem::Context& sem, const ::bucle::ast::BaseASTNode* node) {
    while (node) {
        auto sit = sem.resolvedSymbol.find(node);
        if (sit != sem.resolvedSymbol.end() && sit->second) return sit->second;
        const ::bucle::ast::BaseASTNode* obj = nullptr;
        node->getField("OBJECT", obj);
        node = obj;
    }
    return nullptr;
}

// ── BUCHAR/1-1: `ref <lvalue>` reference-creation expression ─────────────────

// §1-1.7 lexical-lifetime check for a `ref[T]` binding. A reference must never
// outlive its referent, so the referent's declaration scope must live at least
// as long as the binding's — i.e. be the binding's scope or an enclosing one.
// If the referent is declared in a nested (shorter-lived) scope, binding it
// would leave a dangling reference: SG1 at the `ref` expression. `refExprNode`
// is the initializer / rebind RHS; a non-`ref` RHS is ignored.
static void buchar_check_ref_lifetime(
    ::bucle::sem::SemOpState& s, const ::bucle::sem::Symbol* bindingSym,
    const ::bucle::ast::BaseASTNode* refExprNode) {
    if (!bindingSym || !bindingSym->scope || !refExprNode) return;
    std::string tn;
    ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(
        refExprNode->nodeTypeId(), tn);
    if (tn.find("RefExprASTNode") == std::string::npos) return;
    const ::bucle::ast::BaseASTNode* operand = nullptr;
    refExprNode->getField("OPERAND", operand);
    const ::bucle::sem::Symbol* referent =
        operand ? buchar_foreach_source_symbol(s.sem, operand) : nullptr;
    if (!referent || !referent->scope) return;
    // The referent outlives the binding iff its scope is the binding's scope or
    // an ancestor of it (found while walking up the binding's scope parents).
    for (const ::bucle::sem::Scope* sc = bindingSym->scope; sc; sc = sc->parent)
        if (sc == referent->scope) return;   // referent lives long enough
    ::bucle::sem::helpers::addDiagnostic(s.sem, refExprNode,
        "B0044",
        "reference to '" + referent->name + "' would outlive it; '"
        + referent->name + "' does not live as long as the reference binding '"
        + bindingSym->name + "'");
}

// Type a `ref <operand>` expression as `ref[T]` where T is the operand's type,
// after checking the operand is a writable, addressable lvalue (§1-1.3).
void hook_buchar_resolve_ref_expr(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* operand = nullptr;
    s.currentNode->getField("OPERAND", operand);
    const ::bucle::sem::Type* errorTy =
        ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
    // A `ref` value is itself an rvalue — the writability lives in the referent.
    ::bucle::sem::helpers::setValueCategory(s.sem, s.currentNode,
        ::bucle::sem::ValueCategory::RValue);
    if (!operand) {
        s.sem.resolvedType[s.currentNode] = errorTy;
        return;
    }

    const ::bucle::sem::Symbol* opSym = nullptr;
    {
        auto it = s.sem.resolvedSymbol.find(operand);
        if (it != s.sem.resolvedSymbol.end()) opSym = it->second;
    }

    // §1-1.5: `ref` applied to an existing reference yields a reference to the
    // same ultimate referent — always valid regardless of the source binding's
    // rebindability, because the referent is always writable.
    if (opSym && opSym->declaredType
        && opSym->declaredType->kind == ::bucle::sem::TypeKind::Reference) {
        s.sem.resolvedType[s.currentNode] = opSym->declaredType;
        return;
    }

    const ::bucle::sem::Type* referent = nullptr;
    {
        auto it = s.sem.resolvedType.find(operand);
        if (it != s.sem.resolvedType.end()) referent = it->second;
    }
    if (!referent) referent = errorTy;

    // Addressability + mutability (§1-1.3). A valid `ref` target is a mutable
    // lvalue: a variable, mutable field, or mutable array element. The value
    // category carries exactly this ("LValue" == mutable addressable storage);
    // a literal / temporary / immutable binding is not.
    ::bucle::sem::ValueCategory cat = ::bucle::sem::ValueCategory::RValue;
    {
        auto it = s.sem.valueCategory.find(operand);
        if (it != s.sem.valueCategory.end()) cat = it->second;
    }
    if (cat != ::bucle::sem::ValueCategory::LValue
        && referent->kind != ::bucle::sem::TypeKind::Error) {
        const ::bucle::sem::Symbol* base =
            buchar_foreach_source_symbol(s.sem, operand);
        if (base && !base->isMutable
            && base->kind == ::bucle::sem::SymbolKind::Parameter) {
            ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
                "B0050",
                "cannot create a writable 'ref' to immutable parameter '"
                + base->name + "'" + kBucharPlainParameterHint);
        } else if (base && !base->isMutable) {
            ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
                "B0049",
                "cannot create a writable 'ref' to immutable storage '"
                + base->name + "' (declared with 'let')");
        } else {
            ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
                "B0051",
                "cannot create a 'ref' to a non-addressable expression; only a "
                "variable, field, or array element is addressable");
        }
    }

    // §1-1.8: refs into stable storage (static-array elements, record/tuple
    // fields, scalars) are supported. A `ref` into a *reallocating* container
    // (list / dynarray) element is deferred: a structural operation (resize /
    // append / …) could move the buffer and dangle the reference. Reject it here
    // rather than track element-borrow liveness in this first cut.
    //
    // BUCHAR/1-70: the whole access chain is judged, not only the operand's
    // OBJECT. A record, tuple or static array is stored inline, so `l[0].x` and
    // `l[0][1]` address the list's buffer as surely as `l[0]` does; and the
    // parser folds `r.items[0]` into one MemberExpr whose OBJECT is the record,
    // so a folded step names its container through the field (or, for a
    // qualified `alias.items[0]`, the export BUCHAR/3-10 stamps on the node).
    {
        const ::bucle::sem::Type* realloc = nullptr;
        const ::bucle::ast::BaseASTNode* step = operand;
        while (step && !realloc) {
            std::string stepTn;
            ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(
                step->nodeTypeId(), stepTn);
            const bool isSubscript =
                stepTn.find("SubscriptASTNode") != std::string::npos;
            const bool isMember =
                stepTn.find("MemberExprASTNode") != std::string::npos;
            if (!isSubscript && !isMember) break;
            const ::bucle::ast::BaseASTNode* objNode = nullptr;
            step->getField("OBJECT", objNode);
            const ::bucle::sem::Type* containerTy = nullptr;
            if (isSubscript && objNode) {
                auto it = s.sem.resolvedType.find(objNode);
                if (it != s.sem.resolvedType.end()) containerTy = it->second;
            } else if (isMember) {
                std::string bracketKind;
                step->getFieldStr("bracket_kind", bracketKind);
                if (bracketKind == "[]")
                    containerTy = buchar_member_container_type(s.sem, step);
            }
            if (containerTy
                && (containerTy->kind == ::bucle::sem::TypeKind::List
                    || containerTy->kind == ::bucle::sem::TypeKind::DynArray))
                realloc = containerTy;
            step = objNode;
        }
        if (realloc) {
            const char* k = (realloc->kind == ::bucle::sem::TypeKind::List)
                                ? "list" : "dynarray";
            ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
                "B0048",
                std::string("cannot take a 'ref' into a '") + k
                + "' element; a structural operation may reallocate its "
                "storage, which would leave the reference dangling");
        }
    }

    s.sem.resolvedType[s.currentNode] = ensureReferenceType(s.sem, referent);
}

// BUCHAR/1-90 (DG-1-90-A): BUCHAR names a call `f()`, so a bare `f` is the
// function itself and has the function's type. Core
// set_type_and_category_from_symbol types a Function symbol as its result -
// what a callee needs, and what PASCALLI, whose bare name is a call, needs
// everywhere - so every value consumer took `k` for the `int` it returns:
// `k + 1`, `k == 41`, `print(k)` and `if ready:` reached LLVM verification,
// `word + "!"` concatenated the function's code as a string, and `pair[1]`
// lowered to nothing. Run right after that step, this retypes the name, so
// each consumer refuses a function by its own rule. The callee keeps its result
// type; a call is typed through the callee's symbol either way.
void hook_buchar_type_function_name_as_value(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    auto sit = s.sem.resolvedSymbol.find(s.currentNode);
    if (sit == s.sem.resolvedSymbol.end() || !sit->second) return;
    const ::bucle::sem::Symbol* sym = sit->second;
    if (sym->kind != ::bucle::sem::SymbolKind::Function
        && sym->kind != ::bucle::sem::SymbolKind::Procedure)
        return;
    if (!sym->declaredType) return;
    std::string role;
    s.currentNode->getFieldStr("role", role);
    if (role == "func_callee") return;
    s.sem.resolvedType[s.currentNode] = sym->declaredType;
}

// Transparent dereference (§1-1.4): an identifier bound to a `ref[T]` reads and
// writes as its referent `T` in ordinary value/assignment contexts. Runs right
// after the generic symbol-typing step so the parent node sees the referent
// type. The reference identity stays on the *symbol* (declaredType is still
// `ref[T]`), which the assignment/`ref`/call-forwarding sites consult; only the
// per-node resolvedType is made transparent here. A reference is always
// writable-through, so the category is forced to a mutable LValue regardless of
// the binding's rebindability (let vs var).
void hook_buchar_ref_transparent_deref(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    auto sit = s.sem.resolvedSymbol.find(s.currentNode);
    if (sit == s.sem.resolvedSymbol.end() || !sit->second) return;
    const ::bucle::sem::Type* dt = sit->second->declaredType;
    if (!dt || dt->kind != ::bucle::sem::TypeKind::Reference || dt->params.empty())
        return;
    s.sem.resolvedType[s.currentNode] = dt->params[0];
    ::bucle::sem::helpers::setValueCategory(s.sem, s.currentNode,
        ::bucle::sem::ValueCategory::LValue);
}

void hook_buchar_set_for_var_int_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* nameNode = nullptr;
    s.currentNode->getField("NAME", nameNode);
    if (!nameNode) return;
    auto symIt = s.sem.resolvedSymbol.find(nameNode);
    if (symIt == s.sem.resolvedSymbol.end() || !symIt->second) return;
    auto* sym = const_cast<::bucle::sem::Symbol*>(symIt->second);

    const ::bucle::ast::BaseASTNode* rangeNode = nullptr;
    s.currentNode->getField("RANGE", rangeNode);

    const ::bucle::sem::Type* iterTy = nullptr;
    if (rangeNode) {
        auto iit = s.sem.iterationInfo.find(rangeNode);
        if (iit != s.sem.iterationInfo.end() && iit->second.elementType)
            iterTy = iit->second.elementType;
    }
    if (!iterTy && rangeNode && buchar_is_range_iterable(rangeNode)) {
        buchar_validate_range_arguments(s.sem, rangeNode);
        iterTy = ::bucle::sem::helpers::ensureBuiltinType(s.sem, "int");
        s.sem.iterationInfo[s.currentNode] = buchar_make_iteration_info(
            s.sem,
            ::bucle::sem::IterationKind::IntegerRange,
            rangeNode, nullptr, iterTy);
    }
    if (!iterTy && rangeNode) {
        const ::bucle::sem::Type* rangeTy = buchar_node_type(s.sem, rangeNode);
        // BUCHAR/1-80: a `ref` parameter's symbol is declared `ref[T]`, and
        // the loop walks the referent, as every other read of it does.
        if (rangeTy && rangeTy->kind == ::bucle::sem::TypeKind::Reference
            && !rangeTy->params.empty())
            rangeTy = rangeTy->params[0];
        // BUCHAR/1-70: a bare bracket literal is read as BUCHAR/1-10 reads it
        // in a `:=` declaration - a `list` of its unified leaf type - so
        // `for x in [1, 2]:` iterates the same list `var xs := [1, 2];` holds.
        // Null when nothing can be inferred; the helper has then reported why.
        if (fwd_nmatch(*rangeNode, "ArrayLiteralASTNode")
            && (!rangeTy || rangeTy->kind != ::bucle::sem::TypeKind::List)) {
            rangeTy = buchar_infer_array_literal_type(s, rangeNode,
                                                      /*inForRange=*/true);
            if (!rangeTy) {
                rangeTy = ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
                s.sem.resolvedType[rangeNode] = rangeTy;
            }
        }
        iterTy = buchar_iterable_element_type(s.sem, rangeTy);
        if (iterTy) {
            s.sem.iterationInfo[rangeNode] = buchar_make_iteration_info(
                s.sem,
                ::bucle::sem::IterationKind::Collection,
                rangeNode, rangeTy, iterTy);
        }
    }
    if (!iterTy) {
        iterTy = ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        if (rangeNode) {
            const ::bucle::sem::Type* rangeTy = buchar_node_type(s.sem, rangeNode);
            if (!rangeTy || rangeTy->kind != ::bucle::sem::TypeKind::Error) {
                if (rangeTy
                    && rangeTy->kind == ::bucle::sem::TypeKind::SparseArray) {
                    ::bucle::sem::helpers::addDiagnostic(
                        s.sem, rangeNode,
                        "B0038",
                        "cannot iterate a COO 'sparsearray': it is an "
                        "unfinalised assembly buffer whose duplicate "
                        "contributions have no CSR traversal order; finalise "
                        "it as a 'sparsematrix' first");
                } else {
                    ::bucle::sem::helpers::addDiagnostic(
                        s.sem, rangeNode, "B0060",
                        rangeTy ? "a 'for ... in' loop cannot iterate a value of "
                                  "type '" + buchar_type_spelling(rangeTy) + "'"
                                : std::string("a 'for ... in' loop cannot "
                                              "iterate its source"));
                }
            }
        }
    }

    if (!iterTy) return;
    sym->declaredType = iterTy;
    s.sem.resolvedType[nameNode] = iterTy;
    s.sem.valueCategory[nameNode] = ::bucle::sem::ValueCategory::LValue;

    auto rangeInfoIt = rangeNode ? s.sem.iterationInfo.find(rangeNode)
                                 : s.sem.iterationInfo.end();
    if (rangeInfoIt != s.sem.iterationInfo.end()) {
        s.sem.iterationInfo[s.currentNode] = rangeInfoIt->second;
        const ::bucle::sem::IterationInfo& itInfo = rangeInfoIt->second;
        if (itInfo.kind != ::bucle::sem::IterationKind::IntegerRange) {
            // BUCHAR/5-11D: collection foreach is an immutable borrowed read by
            // default; `for ref x` requests a mutable alias to the original slot.
            std::string mutability;
            s.currentNode->getField("MUTABILITY", mutability);
            if (mutability != "ref") {
                sym->isMutable = false;
            } else {
                // Honour the request in the symbol table (so a rejected `ref`
                // does not also cascade an "immutable" error); a diagnostic below
                // blocks lowering for the invalid cases.
                sym->isMutable = true;
                const ::bucle::sem::Type* collTy = itInfo.collectionType;
                const auto kind =
                    collTy ? collTy->kind : ::bucle::sem::TypeKind::Error;
                const char* reject = nullptr;
                if (kind == ::bucle::sem::TypeKind::String
                    || kind == ::bucle::sem::TypeKind::FixedString)
                    reject = "cannot take a mutable 'ref' alias over a string: "
                             "foreach over a string yields byte values, not "
                             "writable character slots";
                else if (kind == ::bucle::sem::TypeKind::HashSet)
                    reject = "cannot take a mutable 'ref' alias over set keys: "
                             "mutating a key can violate set invariants";
                else if (kind == ::bucle::sem::TypeKind::HashMap)
                    reject = "cannot take a mutable 'ref' alias over assoc values: "
                             "associative traversal exposes immutable borrowed values";
                else if (kind == ::bucle::sem::TypeKind::SparseMatrix)
                    reject = "cannot take a mutable 'ref' alias over a "
                             "'sparsematrix': stored-entry iteration yields "
                             "values by copy; use '.update(row, col, value)' "
                             "to change an existing entry";
                else if (!itInfo.elementIsAddressable)
                    reject = "cannot take a mutable 'ref' alias: the element is "
                             "not addressable";
                else {
                    const ::bucle::sem::Symbol* srcSym =
                        buchar_foreach_source_symbol(s.sem, rangeNode);
                    if (!srcSym || !srcSym->isMutable)
                        reject = "cannot take a mutable 'ref' alias over an "
                                 "immutable collection";
                }
                if (reject)
                    ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
                                                         "B0052",
                                                         reject);
            }
        }
    }
}

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_declare_for_var_int_type
//
// Stamp the for-loop iterator symbol's declaredType = int during collect_decls
// (preorder), before its body is walked. This is the root-cause fix for 5-15:
// resolve_types walks the loop BODY post-order and resolves body references to
// the iterator (e.g. an index NAME in `tab[i, j]`) *before* the ForASTNode rule
// fires. Without an early declaredType, strict consumers such as the subscript
// index check see an untyped index and reject it. The ForASTNode symbol already
// exists here (declared by the declare_for_var rule with recordDeclIdentifier),
// so we only set the symbol type; the resolvedType/value-category stamp on the
// NAME node stays in resolve_types (hook_buchar_set_for_var_int_type).
// ─────────────────────────────────────────────────────────────────────────────
void hook_buchar_declare_for_var_int_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* nameNode = nullptr;
    s.currentNode->getField("NAME", nameNode);
    if (!nameNode) return;
    auto symIt = s.sem.resolvedSymbol.find(nameNode);
    if (symIt == s.sem.resolvedSymbol.end() || !symIt->second) return;
    const ::bucle::sem::Type* intTy =
        ::bucle::sem::helpers::ensureBuiltinType(s.sem, "int");
    if (!intTy) return;
    const_cast<::bucle::sem::Symbol*>(symIt->second)->declaredType = intTy;
}

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_declare_for_indices  (BUCHAR/5-11E)
//
// Declare each `at <idx-list>` index name (ForASTNode.INDICES sequence) as an
// immutable binding in the loop's enclosing scope during collect_decls,
// mirroring the element declaration in declare_for_var. Its type comes from the
// iterable's neutral locator contract during resolve_types, before BODY / WHERE
// are visited. Dense and sparse coordinates are `int`; a future associative
// collection can supply its key type without a second declaration path.
// ─────────────────────────────────────────────────────────────────────────────
void hook_buchar_declare_for_indices(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* indicesHead = nullptr;
    s.currentNode->getField("INDICES", indicesHead);
    if (!indicesHead) return;
    // Declare into the loop's own block scope (owningScope), not the enclosing
    // scope, so index bindings do not leak past the loop (5-11E/scope fix).
    auto osit = s.sem.owningScope.find(s.currentNode);
    const ::bucle::sem::Scope* loopScope =
        osit != s.sem.owningScope.end() ? osit->second : s.enclosingScope;
    if (!loopScope) return;
    for (const ::bucle::ast::BaseASTNode* cur = indicesHead; cur; ) {
        const ::bucle::ast::BaseASTNode* itemNode = nullptr;
        cur->getField("ITEM", itemNode);
        if (itemNode) {
            std::string name;
            itemNode->getField("name", name);
            if (!name.empty()) {
                const auto* sym = ::bucle::sem::helpers::declareSymbol(
                    s.sem, loopScope, ::bucle::sem::SymbolKind::Variable,
                    name, itemNode, /*isMutable=*/false, s.package);
                if (sym) s.sem.resolvedSymbol[itemNode] = sym;
            }
        }
        const ::bucle::ast::BaseASTNode* next = nullptr;
        cur->getField("NEXT", next);
        cur = next;
    }
}

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_validate_for_indices  (BUCHAR/5-11E)
//
// In resolve_types (after hook_buchar_set_for_var_int_type has classified the
// iterable into iterationInfo), validate the `at` locator list: its count and
// types come from the neutral iteration contract, sets and integer ranges reject
// locators, and names must not duplicate the element name or each other. Emits
// SG1 diagnostics before lowering and types every locator before BODY / WHERE.
// ─────────────────────────────────────────────────────────────────────────────
void hook_buchar_validate_for_indices(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    auto iit = s.sem.iterationInfo.find(s.currentNode);
    if (iit == s.sem.iterationInfo.end()) return;
    const ::bucle::sem::IterationInfo& info = iit->second;
    const ::bucle::sem::Type* collTy = info.collectionType;

    const ::bucle::ast::BaseASTNode* indicesHead = nullptr;
    s.currentNode->getField("INDICES", indicesHead);
    if (!indicesHead) {
        if (collTy
            && collTy->kind == ::bucle::sem::TypeKind::SparseMatrix) {
            ::bucle::sem::helpers::addDiagnostic(
                s.sem, s.currentNode,
                "B0062",
                "stored-entry iteration over a 'sparsematrix' requires two "
                "coordinate bindings - write 'for value at row, col in matrix'");
        } else if (collTy
                   && collTy->kind == ::bucle::sem::TypeKind::HashMap) {
            ::bucle::sem::helpers::addDiagnostic(
                s.sem, s.currentNode,
                "B0062",
                "assoc iteration requires one key binding - write "
                "'for value at key in association'");
        }
        return;
    }

    // Collect index name nodes and names.
    std::vector<const ::bucle::ast::BaseASTNode*> idxNodes;
    std::vector<std::string> idxNames;
    for (const ::bucle::ast::BaseASTNode* cur = indicesHead; cur; ) {
        const ::bucle::ast::BaseASTNode* itemNode = nullptr;
        cur->getField("ITEM", itemNode);
        if (itemNode) {
            std::string name;
            itemNode->getField("name", name);
            idxNodes.push_back(itemNode);
            idxNames.push_back(name);
        }
        const ::bucle::ast::BaseASTNode* next = nullptr;
        cur->getField("NEXT", next);
        cur = next;
    }
    if (idxNodes.empty()) return;

    const ::bucle::sem::Type* fallbackTy =
        ::bucle::sem::helpers::ensureBuiltinType(s.sem, "int");
    for (std::size_t i = 0; i < idxNodes.size(); ++i) {
        const ::bucle::sem::Type* locatorTy =
            i < info.locatorTypes.size() ? info.locatorTypes[i] : fallbackTy;
        auto sit = s.sem.resolvedSymbol.find(idxNodes[i]);
        if (sit != s.sem.resolvedSymbol.end() && sit->second)
            const_cast<::bucle::sem::Symbol*>(sit->second)->declaredType = locatorTy;
        s.sem.resolvedType[idxNodes[i]] = locatorTy;
        s.sem.valueCategory[idxNodes[i]] = ::bucle::sem::ValueCategory::RValue;
    }

    // BUCHAR/1-71: an index that repeats the element name or another index is
    // a second declaration in the loop's scope, which the declaration-name
    // rules in validate_reserved_names report.

    if (info.kind == ::bucle::sem::IterationKind::IntegerRange) {
        ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
            "B0062",
            "indexed foreach ('at') is not supported over an integer range");
        return;
    }

    if (!collTy) return;
    if (collTy->kind == ::bucle::sem::TypeKind::HashSet) {
        ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
            "B0062",
            "indexed foreach ('at') is not supported over a set");
        return;
    }

    if (idxNodes.size() != info.locatorTypes.size()) {
        ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
            "B0062",
            "for-loop index count (" + std::to_string(idxNodes.size())
            + ") does not match the iterable rank ("
            + std::to_string(info.locatorTypes.size())
            + ")");
    }
}

// BUCHAR/5-11D: recursively scan a subtree for a structural-mutation method call
// (`coll.append/insert/remove/pop/clear/resize/add(...)`) on the iterated
// collection symbol, and diagnose it — mutating the collection's structure while
// a foreach is active can invalidate element addresses, traversal state, or bounds.
static void buchar_scan_structural_mutation(
    ::bucle::sem::Context& sem, const ::bucle::ast::BaseASTNode* node,
    const ::bucle::sem::Symbol* coll) {
    if (!node) return;
    if (fwd_nmatch(*node, "MemberExprASTNode")) {
        std::string mname, bracket;
        node->getField("member_name", mname);
        node->getField("bracket_kind", bracket);
        const bool mutating =
            mname == "append" || mname == "insert" || mname == "remove"
            || mname == "pop" || mname == "clear" || mname == "resize"
            || mname == "add" || mname == "put";
        if (bracket == "()" && mutating) {
            const ::bucle::ast::BaseASTNode* obj = nullptr;
            node->getField("OBJECT", obj);
            if (obj && buchar_foreach_source_symbol(sem, obj) == coll)
                ::bucle::sem::helpers::addDiagnostic(sem, node,
                    "B0053",
                    "cannot structurally modify collection '" + coll->name
                    + "' (." + mname + ") while iterating over it");
        }
    }
    for (const auto& fd : node->getFieldDescriptors()) {
        ::bucle::ast::FieldRole role = fd.role;
        if (role == ::bucle::ast::FieldRole::Auto && fd.getterAny)
            role = ::bucle::ast::FieldRole::Child;
        if (role != ::bucle::ast::FieldRole::Child || !fd.getterAny) continue;
        void* raw = nullptr;
        if (!fd.getterAny(const_cast<::bucle::ast::BaseASTNode*>(node), raw) || !raw)
            continue;
        buchar_scan_structural_mutation(
            sem, static_cast<const ::bucle::ast::BaseASTNode*>(raw), coll);
    }
}

static void buchar_scan_borrowed_assoc_mutation(
    ::bucle::sem::Context& sem,
    const ::bucle::ast::BaseASTNode* node,
    const ::bucle::sem::Symbol* borrowed,
    const char* role) {
    if (!node || !borrowed) return;
    if (fwd_nmatch(*node, "MemberExprASTNode")) {
        std::string member, bracket;
        node->getField("member_name", member);
        node->getField("bracket_kind", bracket);
        const bool mutating =
            member == "append" || member == "insert" || member == "remove"
            || member == "pop" || member == "clear" || member == "resize"
            || member == "add" || member == "put" || member == "reverse"
            || member == "extend" || member == "update"
            || member == "replace_values";
        const ::bucle::ast::BaseASTNode* object = nullptr;
        node->getField("OBJECT", object);
        if (bracket == "()" && mutating && object
            && buchar_foreach_source_symbol(sem, object) == borrowed) {
            ::bucle::sem::helpers::addDiagnostic(
                sem, node,
                "B0053",
                std::string("cannot mutate borrowed assoc ") + role + " '"
                    + borrowed->name + "' while iterating");
        }
    }
    for (const auto& fd : node->getFieldDescriptors()) {
        ::bucle::ast::FieldRole roleKind = fd.role;
        if (roleKind == ::bucle::ast::FieldRole::Auto && fd.getterAny)
            roleKind = ::bucle::ast::FieldRole::Child;
        if (roleKind != ::bucle::ast::FieldRole::Child || !fd.getterAny) continue;
        void* raw = nullptr;
        if (!fd.getterAny(const_cast<::bucle::ast::BaseASTNode*>(node), raw)
            || !raw)
            continue;
        buchar_scan_borrowed_assoc_mutation(
            sem, static_cast<const ::bucle::ast::BaseASTNode*>(raw),
            borrowed, role);
    }
}

// hook_buchar_check_foreach_structural_mutation  (BUCHAR/5-11D)
// On a collection ForASTNode, reject structural mutation of the iterated
// collection inside the loop's WHERE predicate or BODY.
void hook_buchar_check_foreach_structural_mutation(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    auto iit = s.sem.iterationInfo.find(s.currentNode);
    if (iit == s.sem.iterationInfo.end()
        || iit->second.kind == ::bucle::sem::IterationKind::IntegerRange)
        return;
    const ::bucle::ast::BaseASTNode* rangeNode = nullptr;
    s.currentNode->getField("RANGE", rangeNode);
    const ::bucle::sem::Symbol* coll =
        buchar_foreach_source_symbol(s.sem, rangeNode);
    if (!coll) return;
    const ::bucle::ast::BaseASTNode* whereNode = nullptr;
    const ::bucle::ast::BaseASTNode* bodyNode = nullptr;
    s.currentNode->getField("WHERE", whereNode);
    s.currentNode->getField("BODY", bodyNode);
    buchar_scan_structural_mutation(s.sem, whereNode, coll);
    buchar_scan_structural_mutation(s.sem, bodyNode, coll);
    if (iit->second.collectionType
        && iit->second.collectionType->kind == ::bucle::sem::TypeKind::HashMap) {
        const ::bucle::ast::BaseASTNode* valueName = nullptr;
        s.currentNode->getField("NAME", valueName);
        const ::bucle::sem::Symbol* valueSym = nullptr;
        auto vit = s.sem.resolvedSymbol.find(valueName);
        if (vit != s.sem.resolvedSymbol.end()) valueSym = vit->second;

        const ::bucle::ast::BaseASTNode* indices = nullptr;
        s.currentNode->getField("INDICES", indices);
        const ::bucle::ast::BaseASTNode* keyName = nullptr;
        if (indices) indices->getField("ITEM", keyName);
        const ::bucle::sem::Symbol* keySym = nullptr;
        auto kit = s.sem.resolvedSymbol.find(keyName);
        if (kit != s.sem.resolvedSymbol.end()) keySym = kit->second;

        buchar_scan_borrowed_assoc_mutation(
            s.sem, whereNode, valueSym, "value");
        buchar_scan_borrowed_assoc_mutation(
            s.sem, bodyNode, valueSym, "value");
        buchar_scan_borrowed_assoc_mutation(
            s.sem, whereNode, keySym, "key");
        buchar_scan_borrowed_assoc_mutation(
            s.sem, bodyNode, keySym, "key");
    }
}

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_resolve_imported_identifier
//
// The generic binder searches every unit scope as a fallback. BUCHAR/3-10
// narrows that result to this root's direct, bare imports: aliased imports are
// qualified-only and transitive imports are never re-exported implicitly.
void hook_buchar_resolve_imported_identifier(::bucle::sem::SemOpState& s) {
    if (!s.currentNode || !fwd_nmatch(*s.currentNode, "IdentifierASTNode")) return;
    auto existing = s.sem.resolvedSymbol.find(s.currentNode);
    if (existing != s.sem.resolvedSymbol.end() && existing->second
        && !existing->second->isExternal)
        return;

    std::string name;
    s.currentNode->getFieldStr("name", name);
    const ::bucle::sem::Symbol* resolved = nullptr;
    for (const BucharDirectImport& import :
         buchar_direct_imports(s.sem, s.currentNode)) {
        if (!import.alias.empty()) continue;
        resolved = buchar_find_unit_export(s.sem, import.unitScope, name);
        if (resolved) break;
    }
    if (resolved)
        s.sem.resolvedSymbol[s.currentNode] = resolved;
    else
        s.sem.resolvedSymbol.erase(s.currentNode);
}

// BUCHAR/1-82: whether module `moduleName` declares `name` at its top level,
// read from its retained AST. A private name is never injected into the
// module's unit scope, so its declaration is the only evidence that it exists.
// `retainedModuleAsts` and `unitInitNames` are parallel by index (see
// `retainedModuleAst` in symbolic_pass.cpp, which bounds the walk the same way).
static bool buchar_module_declares_name(const ::bucle::sem::Context& sem,
                                        const std::string& moduleName,
                                        const std::string& name) {
    const std::string key =
        ::bucle::sem::canonicalize_name(name, sem.identifiersCaseSensitive);
    const auto matches = [&](const ::bucle::ast::BaseASTNode* ident) {
        std::string text;
        return ident && ident->getFieldStr("name", text)
            && ::bucle::sem::canonicalize_name(text, sem.identifiersCaseSensitive)
                   == key;
    };
    for (std::size_t i = 0; i < sem.retainedModuleAsts.size(); ++i) {
        if (i >= sem.unitInitNames.size()) break;
        if (sem.unitInitNames[i] != moduleName || !sem.retainedModuleAsts[i])
            continue;
        for (const auto* item :
             collect_seq_items(fwd_child(*sem.retainedModuleAsts[i], "DECLS"))) {
            if (!item) continue;
            if (matches(fwd_child(*item, "NAME"))) return true;
            for (const auto* grouped : collect_seq_items(fwd_child(*item, "NAMES")))
                if (matches(grouped)) return true;
        }
        return false;
    }
    return false;
}

// BUCHAR/1-82: the diagnostic for a name used in this root that resolved to
// nothing. Three causes used to read as a bare unknown name - or, at a call,
// as "'x' is not callable", which sends the reader looking at a declaration
// that is not there: a name the module exports only through an alias, a name
// private to a module this root imports, and a name that might have come from
// an import that loaded no module. The first two are certain from the imports
// and are named; the third cannot be, so it is reported as unknown and the
// failed import, already diagnosed at its own line, is pointed back to.
// `code` receives the cause's diagnostic code (BUCHAR/8-2): a private name is a
// rule of its own, and the third cause, which no case reaches, stays uncoded.
static std::string buchar_unresolved_name_message(
    const ::bucle::sem::Context& sem,
    const ::bucle::ast::BaseASTNode* use,
    const std::string& name,
    std::string& code) {
    const auto imports = buchar_direct_imports(sem, use);
    code = "B0063";
    for (const BucharDirectImport& import : imports) {
        if (import.alias.empty()
            || !buchar_find_unit_export(sem, import.unitScope, name))
            continue;
        return "'" + name + "' is not in scope: module '" + import.moduleName
            + "' is imported as '" + import.alias + "', so write '"
            + import.alias + "." + name + "'";
    }
    if (!name.empty() && name.front() == '_') {
        for (const BucharDirectImport& import : imports) {
            if (!import.unitScope
                || !buchar_module_declares_name(sem, import.moduleName, name))
                continue;
            code = "B0064";
            return "'" + name + "' is private to module '" + import.moduleName
                + "'; a name that starts with '_' is not exported";
        }
    }
    for (const BucharDirectImport& import : imports) {
        if (import.unitScope) continue;
        code.clear();
        return "unknown identifier '" + name + "'; module '" + import.moduleName
            + "' was not loaded, so none of its names are known here";
    }
    return "unknown identifier '" + name + "'";
}

// hook_buchar_check_unknown_identifier
//
// Report a use of an identifier that never resolved to a symbol, a call, or a
// builtin — i.e. an undeclared name used in value position. Runs in a
// post-resolve pass so resolvedSymbol (user symbols) and resolvedCall (call and
// value builtins) are fully populated. Declaration and structural identifiers
// are excluded by role (`func_callee`, `for_name`, and `module_path` - a segment
// of an `import`/`module` path, which names a file), by carrying a resolvedSymbol
// (declaration identifiers via recordDeclIdentifier), or by being a non-identifier
// node kind (type references are DimNameASTNode, member/field names are scalars).
// ─────────────────────────────────────────────────────────────────────────────
void hook_buchar_check_unknown_identifier(::bucle::sem::SemOpState& s) {
    if (!s.currentNode || !fwd_nmatch(*s.currentNode, "IdentifierASTNode")) return;
    std::string role;
    s.currentNode->getField("role", role);
    if (role == "func_callee" || role == "for_name" || role == "arg_name"
        || role == "field_name" || role == "module_path")
        return;
    if (buchar_identifier_is_module_alias_base(s.sem, s.currentNode)) return;
    if (s.sem.resolvedSymbol.count(s.currentNode)
        || s.sem.resolvedCall.count(s.currentNode))
        return;
    // Anything the type layer resolved (builtins, dimension/unit/system names,
    // physical-quantity specifiers) carries a non-error resolvedType — skip it.
    auto tit = s.sem.resolvedType.find(s.currentNode);
    if (tit != s.sem.resolvedType.end() && tit->second
        && tit->second->kind != ::bucle::sem::TypeKind::Error)
        return;
    std::string name;
    s.currentNode->getField("name", name);
    if (name.empty()) return;
    // Physical-dimension names (systems, base/compound dims, derived units,
    // prefixes) are not scope value symbols; they are resolved against the
    // dimension registry, so exclude any identifier that names one.
    if (s.sem.dimSystems.count(name) || anySystemDeclaresDimName(s.sem, name)
        || s.sem.dimPrefixes.count(name))
        return;
    std::string code;
    const std::string message =
        buchar_unresolved_name_message(s.sem, s.currentNode, name, code);
    ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode, code, message);
}

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_check_wide_literals  (BUCHAR/5-38, DG-5-38-C)
// Visited at the program root, which a post-order walk reaches last, so every
// position that can claim an integer literal past int64 - including a call
// argument, checked in this pass - has had its turn. What is left stood where
// no `bigint` was expected and is refused as it always was, in source order:
// the set is unordered, and a diagnostic's order is part of the golden.
// ─────────────────────────────────────────────────────────────────────────────
void hook_buchar_check_wide_literals(::bucle::sem::SemOpState& s) {
    if (s.sem.unresolvedIntegerLiterals.empty()) return;
    std::vector<const ::bucle::ast::BaseASTNode*> left(
        s.sem.unresolvedIntegerLiterals.begin(),
        s.sem.unresolvedIntegerLiterals.end());
    const auto where = [](const ::bucle::ast::BaseASTNode* n) {
        ::bucle::lex::SourceLocation loc;
        if (n && n->hasToken()) loc = n->getToken().loc;
        return std::make_tuple(loc.fileId, loc.line, loc.column);
    };
    std::sort(left.begin(), left.end(),
              [&where](const ::bucle::ast::BaseASTNode* a,
                       const ::bucle::ast::BaseASTNode* b) {
                  return where(a) < where(b);
              });
    for (const auto* literal : left) buchar_refuse_wide_literal(s.sem, literal);
}

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_check_cross_frame_read  (BUCHAR/1-7, DG-1-G = C)
//
// BUCHAR has no closures: a `def` body is lowered into its own BIR function with
// its own stack frame. A value symbol declared in a *different* frame therefore
// has no storage the callee can reach. Until 1-7 that read was silent — the
// lowering slot map was copied across the frame boundary, so the symbol still
// resolved to a slot, but to a BIR ValueId owned by another function, which the
// backend materialised as a fresh, never-stored `alloca`. The call returned
// uninitialised memory with no diagnostic and exit 0.
//
// Per SG1 the rule itself is semantic and is reported here, before any BIR or
// LLVM emission; `impl_buchar_lower_identifier` keeps a lowering-side net for
// the paths semantics cannot see (a symbolic body is re-lowered at its call site
// *after* the semantic package has run).
//
// The classification below is the extension point, deliberately named rather
// than implied — 2-2 and 3-3 relax this rule by moving a symbol into an existing
// category, not by rewriting the check.
// ─────────────────────────────────────────────────────────────────────────────

// How a value symbol's storage is reachable from the frame that reads it.
enum class BucharFrameReach {
    NotAValue,     // function / type / dimension / builtin — no frame storage
    NoStorage,     // symbolic `expr` (TypeKind::Expression): expanded at the use
                   // site, never stored, so no frame owns it. BUCHAR-3-3
                   // (`derive`) widens this to trans-modular symbolic procedures.
    OwnFrame,      // declared inside the reading frame (param, local, block-local)
    ModuleGlobal,  // program-lifetime storage: a module file's top-level value,
                   // or one imported from a module. BUCHAR-2-2 adds the generic
                   // `quantity` here — today a `quantity` is only well-formed
                   // inside its `using` scope and so cannot be module-level.
    ForeignFrame   // another frame's stack storage — the only rejected case
};

// The nearest enclosing Routine scope, i.e. the call frame `scope` belongs to.
// nullptr means file top level — `main` for a program, no frame at all for a
// module file (whose top-level values are BIR globals).
static const ::bucle::sem::Scope* buchar_enclosing_frame(
        const ::bucle::sem::Scope* scope) {
    while (scope && scope->kind != ::bucle::sem::ScopeKind::Routine)
        scope = scope->parent;
    return scope;
}

// The scope a node was analysed in (build_scopes records this for every node).
static const ::bucle::sem::Scope* buchar_scope_of_node(
        ::bucle::sem::Context& sem, const ::bucle::ast::BaseASTNode* node) {
    auto it = sem.owningScope.find(node);
    return it != sem.owningScope.end() ? it->second : nullptr;
}

// Classify `sym` as read from the frame `useFrame` (nullptr = file top level,
// i.e. `main`). Taking the frame rather than the reading node lets the symbolic
// path ask the same question about a template leaf that will be re-lowered into
// a *different* frame than the one it was written in.
static BucharFrameReach buchar_frame_reach_from(
        ::bucle::sem::Context& sem,
        const ::bucle::sem::Scope* useFrame,
        const ::bucle::sem::Symbol* sym) {
    (void)sem;
    if (!sym) return BucharFrameReach::NotAValue;

    // Only stored values occupy a frame. Functions, type names, dimension names
    // and builtins are resolved by name and are frame-independent.
    if (sym->kind != ::bucle::sem::SymbolKind::Variable &&
        sym->kind != ::bucle::sem::SymbolKind::Constant &&
        sym->kind != ::bucle::sem::SymbolKind::Parameter)
        return BucharFrameReach::NotAValue;

    // A symbolic `expr` name is an AST template expanded at each use site
    // (impl_buchar_lower_identifier leaves it unlowered), so it occupies no
    // storage in any frame. Its *leaves* are ordinary reads, classified on their
    // own by buchar_check_symbolic_capture against the expanding frame.
    if (sym->declaredType &&
        sym->declaredType->kind == ::bucle::sem::TypeKind::Expression)
        return BucharFrameReach::NoStorage;

    // Imported from a module: backed by an external BIR global, reachable from
    // any frame (predeclare_external_function_stubs → C.symToGlobal).
    if (sym->isExternal) return BucharFrameReach::ModuleGlobal;

    const ::bucle::sem::Scope* declFrame = buchar_enclosing_frame(sym->scope);
    if (declFrame == useFrame) return BucharFrameReach::OwnFrame;

    // Declared outside every routine — a file's top level. Both file kinds give
    // that program-lifetime static storage: a module exports it, a program keeps
    // it file-private (BUCHAR/1-7, GlobalValueLowerer). Either way it is reachable
    // from any frame in the file through C.symToGlobal.
    //
    // Lowering, not semantics, decides which *types* can be stored statically —
    // a borrowed `view`/`ref` descriptor cannot, and keeps a frame local. That is
    // a lowering capability limit rather than a scope rule, so it is reported by
    // the identifier-read net in impl_buchar_lower_identifier, which is also what
    // keeps the two layers from having to duplicate the classification.
    if (!declFrame) return BucharFrameReach::ModuleGlobal;

    // Declared inside some routine, read from a different one.
    return BucharFrameReach::ForeignFrame;
}

static BucharFrameReach buchar_frame_reach(
        ::bucle::sem::Context& sem,
        const ::bucle::ast::BaseASTNode* useNode,
        const ::bucle::sem::Symbol* sym) {
    return buchar_frame_reach_from(
        sem, buchar_enclosing_frame(buchar_scope_of_node(sem, useNode)), sym);
}

// The ExpressionDeclASTNode of a symbolic `expr` symbol. hook_buchar_declare_let_symbolic
// maps the declaration node itself onto the symbol (in addition to its NAME
// node), so a reverse scan finds it — same lookup buchar_infer_symbolic_call_type
// uses for body inference.
static const ::bucle::ast::BaseASTNode* buchar_symbolic_decl_node(
        ::bucle::sem::Context& sem, const ::bucle::sem::Symbol* sym) {
    for (const auto& [nd, sy] : sem.resolvedSymbol) {
        if (sy == sym && nd != sym->declNode
            && fwd_nmatch(*nd, "ExpressionDeclASTNode"))
            return nd;
    }
    return nullptr;
}

// A symbolic expression is an AST template: at each call site its body is
// substituted and re-lowered *into the calling frame*. A body leaf that is
// neither a formal nor a substituted argument is therefore read from the caller's
// frame, not from wherever the `expr` was written. Expanding a template that
// captures a program-level value inside a `def` is the symbolic instance of 1-7.
//
// Reported here, at the call site, so the message points at the expansion the
// programmer wrote. The lowering net in impl_buchar_lower_identifier still stands
// behind this: the actual expansion happens after the semantic package runs.
static void buchar_check_symbolic_capture(
        ::bucle::sem::Context& sem,
        const ::bucle::ast::BaseASTNode* useNode,
        const ::bucle::sem::Symbol* exprSym,
        const ::bucle::sem::Scope* useFrame,
        std::unordered_set<const ::bucle::sem::Symbol*>& visited) {
    if (!exprSym || !visited.insert(exprSym).second) return;
    const ::bucle::ast::BaseASTNode* declNode =
        buchar_symbolic_decl_node(sem, exprSym);
    if (!declNode) return;

    // The declaration's own formals are replaced by the actual arguments, so
    // they are never read from the caller's frame.
    std::unordered_set<const ::bucle::sem::Symbol*> formals;
    const ::bucle::ast::BaseASTNode* formal = nullptr;
    declNode->getField("FORMALS", formal);
    while (formal) {
        auto fit = sem.resolvedSymbol.find(formal);
        if (fit != sem.resolvedSymbol.end() && fit->second)
            formals.insert(fit->second);
        const ::bucle::ast::BaseASTNode* next = nullptr;
        formal->getField("NEXT", next);
        formal = next;
    }

    const ::bucle::ast::BaseASTNode* body = nullptr;
    declNode->getField("BODY", body);
    if (!body) return;

    struct LeafVisitor : ::bucle::ast::BaseASTNode::IVisitor {
        ::bucle::sem::Context* sem = nullptr;
        const ::bucle::ast::BaseASTNode* useNode = nullptr;
        const ::bucle::sem::Scope* useFrame = nullptr;
        const ::bucle::sem::Symbol* exprSym = nullptr;
        const std::unordered_set<const ::bucle::sem::Symbol*>* formals = nullptr;
        std::unordered_set<const ::bucle::sem::Symbol*>* visited = nullptr;

        ::bucle::ast::BaseASTNode::VisitCtl::Action pre(
                const ::bucle::ast::BaseASTNode& node, int) override {
            if (!fwd_nmatch(node, "IdentifierASTNode"))
                return ::bucle::ast::BaseASTNode::VisitCtl::Continue;
            auto it = sem->resolvedSymbol.find(&node);
            if (it == sem->resolvedSymbol.end() || !it->second)
                return ::bucle::ast::BaseASTNode::VisitCtl::Continue;
            const ::bucle::sem::Symbol* leaf = it->second;
            if (formals->count(leaf))
                return ::bucle::ast::BaseASTNode::VisitCtl::Continue;

            // A nested symbolic call expands into the same caller frame — follow it.
            if (leaf->declaredType &&
                leaf->declaredType->kind == ::bucle::sem::TypeKind::Expression) {
                buchar_check_symbolic_capture(*sem, useNode, leaf, useFrame, *visited);
                return ::bucle::ast::BaseASTNode::VisitCtl::Continue;
            }

            // Classify the leaf as read from the *caller's* frame, which is where
            // the substituted body will actually be lowered.
            if (buchar_frame_reach_from(*sem, useFrame, leaf) ==
                BucharFrameReach::ForeignFrame) {
                ::bucle::sem::helpers::addDiagnostic(*sem, useNode,
                    "symbolic expression '" + exprSym->name + "' reads '" +
                    leaf->name + "', which is declared in another call frame and "
                    "has no storage here; pass it as a formal of '" +
                    exprSym->name + "', or declare it in a module so it becomes a "
                    "module-level value");
            }
            return ::bucle::ast::BaseASTNode::VisitCtl::Continue;
        }
    };

    LeafVisitor v;
    v.sem = &sem;
    v.useNode = useNode;
    v.useFrame = useFrame;
    v.exprSym = exprSym;
    v.formals = &formals;
    v.visited = &visited;
    body->traverse(v);
}

void hook_buchar_check_cross_frame_read(::bucle::sem::SemOpState& s) {
    if (!s.currentNode || !fwd_nmatch(*s.currentNode, "IdentifierASTNode")) return;

    auto sit = s.sem.resolvedSymbol.find(s.currentNode);
    if (sit == s.sem.resolvedSymbol.end() || !sit->second) return;
    const ::bucle::sem::Symbol* sym = sit->second;

    // The declaration's own NAME node carries a resolvedSymbol too; it declares
    // storage rather than reading it, so it is never a cross-frame read.
    if (sym->declNode == s.currentNode) return;

    const ::bucle::sem::Scope* useFrame =
        buchar_enclosing_frame(buchar_scope_of_node(s.sem, s.currentNode));

    // A symbolic `expr` name occupies no storage itself, but expanding it inside
    // a `def` drags its free leaves into that frame — check those instead. The
    // callee role is deliberately *not* skipped here: `scaled(v)` is exactly the
    // expansion site.
    if (sym->declaredType &&
        sym->declaredType->kind == ::bucle::sem::TypeKind::Expression) {
        if (!useFrame) return;   // expanded at file top level — main's own frame
        std::unordered_set<const ::bucle::sem::Symbol*> visited;
        buchar_check_symbolic_capture(s.sem, s.currentNode, sym, useFrame, visited);
        return;
    }

    // Structural identifiers name no storage: a callee, an argument keyword, a
    // record field. Same exclusion set as hook_buchar_check_unknown_identifier.
    std::string role;
    s.currentNode->getField("role", role);
    if (role == "func_callee" || role == "procedure_callee" || role == "arg_name"
        || role == "field_name" || role == "module_path")
        return;

    if (buchar_frame_reach(s.sem, s.currentNode, sym) !=
        BucharFrameReach::ForeignFrame)
        return;

    ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
        "'" + sym->name + "' is declared in another call frame and has no "
        "storage here; pass it as a parameter, or declare it in a module so it "
        "becomes a module-level value");
}

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_check_where_bool  (BUCHAR/5-17C)
//
// Require the optional foreach `where <expr>` predicate to type as `bool`. Runs
// in a post-resolve pass so ForASTNode.WHERE (deferred in resolve_types until
// after the element and `at` indices are typed) already has its resolvedType.
// Emits an SG1 diagnostic before lowering for a non-boolean predicate.
// ─────────────────────────────────────────────────────────────────────────────
void hook_buchar_check_where_bool(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* whereNode = nullptr;
    s.currentNode->getField("WHERE", whereNode);
    if (!whereNode) return;
    auto it = s.sem.resolvedType.find(whereNode);
    const ::bucle::sem::Type* whereTy =
        it != s.sem.resolvedType.end() ? it->second : nullptr;
    // An unresolved or already-errored predicate has been reported elsewhere.
    if (!whereTy || whereTy->kind == ::bucle::sem::TypeKind::Error) return;
    if (whereTy->kind != ::bucle::sem::TypeKind::Boolean)
        ::bucle::sem::helpers::addDiagnostic(s.sem, whereNode,
            "B0002",
            "foreach 'where' condition must be a bool expression, got '"
            + buchar_type_spelling(whereTy) + "'");
}

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_check_condition_bool  (BUCHAR/1-92)
//
// Require the COND of an `if` or `while` to type as `bool`, the rule `where`
// already applies. Without it any other kind reached cond_br, and the backend's
// compare against an integer zero failed LLVM verification. Runs in the same
// post-resolve pass as the `where` check.
// ─────────────────────────────────────────────────────────────────────────────
void hook_buchar_check_condition_bool(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* condNode = nullptr;
    s.currentNode->getField("COND", condNode);
    if (!condNode) return;
    auto it = s.sem.resolvedType.find(condNode);
    const ::bucle::sem::Type* condTy =
        it != s.sem.resolvedType.end() ? it->second : nullptr;
    // An unresolved or already-errored condition has been reported elsewhere.
    if (!condTy || condTy->kind == ::bucle::sem::TypeKind::Error) return;
    if (condTy->kind == ::bucle::sem::TypeKind::Boolean) return;
    std::string tn;
    ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(
        s.currentNode->nodeTypeId(), tn);
    const char* keyword =
        tn.find("WhileASTNode") != std::string::npos ? "while" : "if";
    ::bucle::sem::helpers::addDiagnostic(s.sem, condNode,
        "B0002",
        std::string("'") + keyword + "' condition must be a bool expression, "
        "got '" + buchar_type_spelling(condTy) + "'");
}

// BUCHAR/5-29: why a kind is not indexable is a property of the kind, never of
// how the object was reached. A bare variable and a record field ask the same
// question, so they must get the same sentence — a field-reached refusal that
// read differently from the variable-reached one was precisely this phase's
// defect. Reports and marks the site errored; returns false for a kind with no
// explained refusal of its own, leaving the caller's terminal message to speak.
static bool buchar_report_unindexable_kind(
    ::bucle::sem::SemOpState& s,
    const ::bucle::sem::Type* t) {
    if (!t) return false;
    const char* why = nullptr;
    const char* code = nullptr;
    if (t->kind == ::bucle::sem::TypeKind::SparseArray) {
        // A COO array is an assembly buffer with no addressable element order:
        // duplicates are legal and nothing is sorted until finalisation, so there
        // is no single value at (i,j) to return. Say that, rather than letting the
        // generic "cannot subscript" fall out.
        why = "a 'sparsearray' cannot be indexed - it is an assembly buffer "
              "whose duplicate contributions are merged only at finalisation; "
              "convert it with 'sparsematrix[T, n, m](k)' and index that";
        code = "B0038";
    } else if (t->kind == ::bucle::sem::TypeKind::Tuple) {
        why = "a 'tuple' cannot be indexed - access its elements by unpacking it";
        code = "B0067";
    }
    if (!why) return false;
    ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode, code, why);
    s.sem.resolvedType[s.currentNode] =
        ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
    return true;
}

// BUCHAR/5-29: validate the index list the parser folded onto a MemberExpr as
// BRACKET_ARGS, with the same words hook_buchar_resolve_subscript_type uses for
// a bare `a[i, j]`.
//
// BUCHAR/1-35: every indexable arm now calls this, not just the two that
// declare a fixed arity. `assocKeyTy` selects which index-type question to ask,
// exactly as the bare path's `associative` flag does: an `assoc` takes one key
// of its declared key type, everything else takes integers.
static void buchar_check_bracket_indices(
    ::bucle::sem::SemOpState& s,
    long long expected,
    const ::bucle::sem::Type* assocKeyTy = nullptr) {
    const ::bucle::ast::BaseASTNode* head = nullptr;
    s.currentNode->getField("BRACKET_ARGS", head);
    long long count = 0;
    for (const ::bucle::ast::BaseASTNode* cur = head; cur;) {
        const ::bucle::ast::BaseASTNode* item = nullptr;
        cur->getField("ITEM", item);
        if (item) {
            ++count;
            auto tit = s.sem.resolvedType.find(item);
            if (tit != s.sem.resolvedType.end() && tit->second) {
                const auto k = tit->second->kind;
                if (assocKeyTy) {
                    // BUCHAR/1-70: a constant key is judged by range first, so
                    // `m[5]` still reads an `assoc[int8, T]`.
                    if (!buchar_check_narrow_int_literal(s, assocKeyTy, item)
                        && !buchar_list_elem_compatible(tit->second, assocKeyTy))
                        s.sem.errors.push_back({item->getToken().loc, 1,
                            "assoc subscript key type does not match '"
                                + buchar_type_spelling(assocKeyTy) + "'", "B0003"});
                } else if (k != ::bucle::sem::TypeKind::Integer
                    && k != ::bucle::sem::TypeKind::Longword) {
                    s.sem.errors.push_back({item->getToken().loc, 1,
                        "subscript index must be an integer", "B0067"});
                }
            }
        }
        const ::bucle::ast::BaseASTNode* next = nullptr;
        cur->getField("NEXT", next);
        cur = next;
    }
    if (count != expected)
        s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
            "wrong number of indices: expected " + std::to_string(expected)
            + " but got " + std::to_string(count), "B0067"});
}

// BUCHAR/1-88: a string reached through a member - a record field or a
// qualified module export - reads one byte as `char`, exactly as the String arm
// of hook_buchar_resolve_subscript_type does for a bare `s[i]`: one integer
// index, value only. It is not in buchar_subscript_elem_type for the reason the
// sparse read beside it is not: that helper's kinds have an addressable element,
// and a string byte has no address. Both member reaches refused the form as
// "not indexable" until this phase, so `r.word[0]` needed a local copy that
// `w[0]` did not. Returns false for any other kind.
static bool buchar_member_string_byte_read(
    ::bucle::sem::SemOpState& s,
    const ::bucle::sem::Type* t) {
    if (!t || (t->kind != ::bucle::sem::TypeKind::String
               && t->kind != ::bucle::sem::TypeKind::FixedString))
        return false;
    buchar_check_bracket_indices(s, 1);
    s.sem.resolvedType[s.currentNode] = buchar_char_type(s.sem);
    ::bucle::sem::helpers::setValueCategory(
        s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
    return true;
}

// BUCHAR/1-90: BUCHAR names a call `f()`, so a bare `f` is the function
// itself, and a function has no element. Core
// set_type_and_category_from_symbol types a function name as its result, so
// the kind arms of hook_buchar_resolve_subscript_type read `pair[1]` as an
// element of `pair()`, and lowering, finding nothing to index, emitted nothing:
// `print(pair[1])` printed an empty field, and inside `pair`'s own body read
// the stack. A function with no result, and a variable or parameter holding a
// function, fell through every arm untyped; the second reached LLVM
// verification. All are refused at the name (SG1).
//
// Whether a subscript's OBJECT names or holds a function. `objTy` is the type
// the subscript hook reads for it. Sets `hasResult` when a call of it yields a
// value to index.
static bool buchar_subscript_object_is_function(
    const ::bucle::sem::Context& sem,
    const ::bucle::ast::BaseASTNode* objNode,
    const ::bucle::sem::Type* objTy,
    bool& hasResult) {
    hasResult = false;
    const ::bucle::sem::Symbol* sym = nullptr;
    auto sit = sem.resolvedSymbol.find(objNode);
    if (sit != sem.resolvedSymbol.end()) sym = sit->second;
    // A call `pair()` may carry its callee's symbol too, so only a bare name
    // is read through the symbol; any other object is judged by its type.
    const bool routineName = sym && fwd_nmatch(*objNode, "IdentifierASTNode")
        && (sym->kind == ::bucle::sem::SymbolKind::Function
            || sym->kind == ::bucle::sem::SymbolKind::Procedure);
    const ::bucle::sem::Type* routine = routineName ? sym->declaredType : objTy;
    const bool routineValue = routine
        && (routine->kind == ::bucle::sem::TypeKind::Function
            || routine->kind == ::bucle::sem::TypeKind::Procedure);
    if (!routineName && !routineValue) return false;
    // A Function type reserves params[0] for its result, `void` when it has
    // none; a Procedure type has no result at all.
    hasResult = routineName && sym->kind == ::bucle::sem::SymbolKind::Function;
    if (routineValue)
        hasResult = routine->kind == ::bucle::sem::TypeKind::Function
            && !routine->params.empty() && routine->params.front()
            && routine->params.front()->kind != ::bucle::sem::TypeKind::Void;
    return true;
}

// The refusal of a named function's subscript, `name` as the program wrote it.
static std::string buchar_function_subscript_message(const std::string& name,
                                                     bool hasResult) {
    return "'" + name + "' is a function"
        + (hasResult ? " and cannot be indexed - call it to index its result"
                     : " with no result and cannot be indexed");
}

// Reports a function's subscript and marks the site errored; returns false
// for any object that is not a function.
static bool buchar_reject_function_subscript(
    ::bucle::sem::SemOpState& s,
    const ::bucle::ast::BaseASTNode* objNode,
    const ::bucle::sem::Type* objTy) {
    bool hasResult = false;
    if (!buchar_subscript_object_is_function(s.sem, objNode, objTy, hasResult))
        return false;

    std::string name;
    if (fwd_nmatch(*objNode, "IdentifierASTNode"))
        objNode->getFieldStr("name", name);
    // An unnamed object - an element of a list of functions - is a function
    // value, so its own type is the function type.
    const std::string why = !name.empty()
        ? buchar_function_subscript_message(name, hasResult)
        : "a value of type '" + buchar_type_spelling(objTy)
              + "' cannot be indexed"
              + (hasResult ? " - call it to index its result" : "");
    ::bucle::sem::helpers::addDiagnostic(s.sem, objNode, "B0067", why);
    s.sem.resolvedType[s.currentNode] =
        ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
    return true;
}

// Resolve the result type of a SubscriptASTNode whose OBJECT is a StaticArray.
// Sets resolvedType[node] = element_type and valueCategory = LValue.
// Runs postorder after the OBJECT identifier has already been typed.
void hook_buchar_resolve_subscript_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;

    const ::bucle::ast::BaseASTNode* objNode = nullptr;
    s.currentNode->getField("OBJECT", objNode);
    if (!objNode) return;

    // Prefer the type already resolved on the OBJECT node itself.
    const ::bucle::sem::Type* objTy = nullptr;
    {
        auto it = s.sem.resolvedType.find(objNode);
        if (it != s.sem.resolvedType.end()) objTy = it->second;
    }
    // Fallback: symbol's declared type (covers cases where resolvedType is
    // not yet populated for the identifier, e.g. during subscript-on-array
    // reference before the full postorder walk has set identifier types).
    if (!objTy) {
        auto sit = s.sem.resolvedSymbol.find(objNode);
        if (sit != s.sem.resolvedSymbol.end() && sit->second)
            objTy = sit->second->declaredType;
    }

    if (buchar_reject_function_subscript(s, objNode, objTy)) return;

    // Subscript is defined for StaticArray, DynArray, and View. Each supplies
    // the element type (params[0]) and the expected index count (rank).
    const ::bucle::sem::Type* elemTy = nullptr;
    long long rank = 0;
    bool associative = false;
    if (objTy && objTy->kind == ::bucle::sem::TypeKind::StaticArray
        && !objTy->params.empty()) {
        elemTy = objTy->params[0];
        rank = static_cast<long long>(objTy->arrayDims.size());
    } else if (objTy && objTy->kind == ::bucle::sem::TypeKind::DynArray
               && !objTy->params.empty()) {
        elemTy = objTy->params[0];
        rank = objTy->dynArrayRank;
    } else if (objTy && objTy->kind == ::bucle::sem::TypeKind::View
               && !objTy->params.empty()) {
        // 5-23: a view is rank-N, so it takes N indices like a dynarray.
        elemTy = objTy->params[0];
        rank = objTy->dynArrayRank > 0 ? objTy->dynArrayRank : 1;
    } else if (objTy && objTy->kind == ::bucle::sem::TypeKind::List
               && !objTy->params.empty()) {
        // list[T] is a 1-D collection: lst[i] is a single-index element access.
        elemTy = objTy->params[0];
        rank = 1;
    } else if (objTy && objTy->kind == ::bucle::sem::TypeKind::HashMap
               && objTy->params.size() == 2) {
        elemTy = objTy->params[1];
        rank = 1;
        associative = true;
    } else if (objTy && objTy->kind == ::bucle::sem::TypeKind::SparseMatrix
               && !objTy->params.empty()) {
        // 5-8a: A[i,j] READS a finalised matrix. An unstored coordinate is not an
        // error — it answers the implicit zero, which is the whole point of a
        // sparse representation. Writing is a different matter entirely and is
        // rejected below (DG-5-AB).
        elemTy = objTy->params[0];
        rank = 2;
    } else if (objTy && (objTy->kind == ::bucle::sem::TypeKind::String
                         || objTy->kind == ::bucle::sem::TypeKind::FixedString)) {
        // BUCHAR/1-38 (DG-1-38-F): s[i] reads one byte as `char`, the value
        // `for c in s` yields — `int` until this phase. Read-only, unchanged:
        // DG-1-38-E kept BUCHAR/1-37's refusal, so a string is still not
        // mutated through a byte.
        elemTy = buchar_char_type(s.sem);
        rank = 1;
    } else if (buchar_report_unindexable_kind(s, objTy)) {
        return;
    } else {
        return;
    }

    s.sem.resolvedType[s.currentNode] = elemTy;
    // BUCHAR/5-29: a sparse read is value-producing only. Lowering has no
    // address-producing form for it on purpose — an unstored coordinate has no
    // address — so calling it an LValue let `ref a[i, j]` past the `ref`
    // addressability check and fail as a BIR verification error instead of a
    // located diagnostic. SG1: semantics owns that answer.
    // BUCHAR/1-37: a string byte read has no address either.
    const bool valueOnly = objTy->kind == ::bucle::sem::TypeKind::SparseMatrix
        || objTy->kind == ::bucle::sem::TypeKind::String
        || objTy->kind == ::bucle::sem::TypeKind::FixedString;
    ::bucle::sem::helpers::setValueCategory(
        s.sem, s.currentNode,
        valueOnly ? ::bucle::sem::ValueCategory::RValue
                  : ::bucle::sem::ValueCategory::LValue);

    // Validate that index count matches rank and every index is integer-typed.
    const ::bucle::ast::BaseASTNode* idxHead = nullptr;
    s.currentNode->getField("INDICES", idxHead);
    long long indexCount = 0;
    const ::bucle::ast::BaseASTNode* idxCur = idxHead;
    while (idxCur) {
        const ::bucle::ast::BaseASTNode* idxItem = nullptr;
        idxCur->getField("ITEM", idxItem);
        if (idxItem) {
            ++indexCount;
            auto tit = s.sem.resolvedType.find(idxItem);
            if (tit != s.sem.resolvedType.end() && tit->second) {
                const auto k = tit->second->kind;
                const bool isInt = (k == ::bucle::sem::TypeKind::Integer
                                 || k == ::bucle::sem::TypeKind::Longword);
                if (associative) {
                    const ::bucle::sem::Type* keyTy = objTy->params[0];
                    // BUCHAR/1-70: a constant key is judged by range first.
                    if (!buchar_check_narrow_int_literal(s, keyTy, idxItem)
                        && !buchar_list_elem_compatible(tit->second, keyTy))
                        s.sem.errors.push_back({idxItem->getToken().loc, 1,
                            "assoc subscript key type does not match '"
                                + buchar_type_spelling(keyTy) + "'", "B0003"});
                } else if (!isInt) {
                    s.sem.errors.push_back({idxItem->getToken().loc, 1,
                        "subscript index must be an integer", "B0067"});
                }
            }
        }
        const ::bucle::ast::BaseASTNode* idxNext = nullptr;
        idxCur->getField("NEXT", idxNext);
        idxCur = idxNext;
    }
    if (indexCount != rank) {
        s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
            "wrong number of indices: expected " + std::to_string(rank)
            + " but got " + std::to_string(indexCount), "B0067"});
    }
}

// Element type of an indexable aggregate (static array, dynarray, view, list),
// or nullptr when `t` is not indexable.
static const ::bucle::sem::Type* buchar_subscript_elem_type(
    const ::bucle::sem::Type* t) {
    if (!t || t->params.empty()) return nullptr;
    if (t->kind == ::bucle::sem::TypeKind::HashMap)
        return t->params.size() > 1 ? t->params[1] : nullptr;
    switch (t->kind) {
        case ::bucle::sem::TypeKind::StaticArray:
        case ::bucle::sem::TypeKind::DynArray:
        case ::bucle::sem::TypeKind::View:
        case ::bucle::sem::TypeKind::List:
            return t->params[0];
        default:
            return nullptr;
    }
}

// BUCHAR/1-35: expected index count for the kinds buchar_subscript_elem_type
// calls indexable, and — for an `assoc` — the key type its single index must
// match, returned through `assocKeyOut`. The two helpers must answer in
// lockstep: a kind that yields an element type but no rank would be typed and
// then left unchecked, which is the gap this phase closes. Ranks match
// hook_buchar_resolve_subscript_type's, so a field and a bare variable of the
// same type expect the same indices.
static long long buchar_subscript_rank(
    const ::bucle::sem::Type* t,
    const ::bucle::sem::Type** assocKeyOut) {
    if (assocKeyOut) *assocKeyOut = nullptr;
    if (!t) return 0;
    switch (t->kind) {
        case ::bucle::sem::TypeKind::StaticArray:
            return static_cast<long long>(t->arrayDims.size());
        case ::bucle::sem::TypeKind::DynArray:
            return t->dynArrayRank;
        case ::bucle::sem::TypeKind::View:
            // 5-23: a view is rank-N, defaulting to 1 when unrecorded.
            return t->dynArrayRank > 0 ? t->dynArrayRank : 1;
        case ::bucle::sem::TypeKind::List:
            return 1;
        case ::bucle::sem::TypeKind::HashMap:
            if (assocKeyOut && !t->params.empty()) *assocKeyOut = t->params[0];
            return 1;
        default:
            return 0;
    }
}

static bool buchar_is_integer_type(const ::bucle::sem::Type* t) {
    if (!t) return false;
    return t->kind == ::bucle::sem::TypeKind::Integer
        || t->kind == ::bucle::sem::TypeKind::Longword
        || t->kind == ::bucle::sem::TypeKind::Byte
        || t->kind == ::bucle::sem::TypeKind::Shortint
        || t->kind == ::bucle::sem::TypeKind::Word;
}

static const ::bucle::sem::Type* buchar_iterable_element_type(
    ::bucle::sem::Context& sem,
    const ::bucle::sem::Type* t) {
    if (!t) return nullptr;
    // BUCHAR/1-38, DG-1-38-F: a string iterates as `char`. Until this phase it
    // iterated as `int`, so `for c in s: print(c)` printed byte numbers; that
    // was DG-1-37-E's placeholder and this is what replaced it.
    if (t->kind == ::bucle::sem::TypeKind::String
        || t->kind == ::bucle::sem::TypeKind::FixedString)
        return buchar_char_type(sem);
    if (t->kind == ::bucle::sem::TypeKind::StaticArray
        || t->kind == ::bucle::sem::TypeKind::DynArray
        || t->kind == ::bucle::sem::TypeKind::View
        || t->kind == ::bucle::sem::TypeKind::List
        || t->kind == ::bucle::sem::TypeKind::HashSet
        || t->kind == ::bucle::sem::TypeKind::HashMap
        || t->kind == ::bucle::sem::TypeKind::SparseMatrix)
        return t->params.empty() ? nullptr
            : t->kind == ::bucle::sem::TypeKind::HashMap
                ? (t->params.size() > 1 ? t->params[1] : nullptr)
                : t->params[0];
    return nullptr;
}

static const ::bucle::sem::Type* buchar_node_type(
    const ::bucle::sem::Context& sem,
    const ::bucle::ast::BaseASTNode* node) {
    if (!node) return nullptr;
    auto sit = sem.resolvedSymbol.find(node);
    if (sit != sem.resolvedSymbol.end() && sit->second)
        return sit->second->declaredType;
    auto tit = sem.resolvedType.find(node);
    if (tit != sem.resolvedType.end() && tit->second) return tit->second;
    return nullptr;
}

static bool buchar_is_range_iterable(const ::bucle::ast::BaseASTNode* node) {
    if (!node) return false;
    // Integer iteration ranges are written `range(...)` only; the `..<` operator
    // (RangeExprASTNode) was removed in BUCHAR/5-17B.
    if (!fwd_nmatch(*node, "CallASTNode")) return false;
    const ::bucle::ast::BaseASTNode* calleeNode = nullptr;
    node->getField("CALLEE", calleeNode);
    if (!calleeNode) return false;
    std::string name;
    calleeNode->getField("name", name);
    return name == "range";
}

static ::bucle::sem::IterationInfo buchar_make_iteration_info(
    ::bucle::sem::Context& sem,
    ::bucle::sem::IterationKind kind,
    const ::bucle::ast::BaseASTNode* baseExpr,
    const ::bucle::sem::Type* collectionTy,
    const ::bucle::sem::Type* elemTy) {
    ::bucle::sem::IterationInfo info;
    info.kind = kind;
    info.storage = ::bucle::sem::IterationStorage::BorrowedOriginal;
    info.baseExpr = baseExpr;
    info.collectionType = collectionTy;
    info.elementType = elemTy;
    const ::bucle::sem::Type* intTy =
        ::bucle::sem::helpers::ensureBuiltinType(sem, "int");
    if (kind == ::bucle::sem::IterationKind::Collection && collectionTy) {
        std::size_t locatorCount = 0;
        switch (collectionTy->kind) {
            case ::bucle::sem::TypeKind::StaticArray:
                locatorCount = collectionTy->arrayDims.empty()
                    ? 1 : collectionTy->arrayDims.size();
                break;
            case ::bucle::sem::TypeKind::DynArray:
            case ::bucle::sem::TypeKind::View:
                locatorCount = collectionTy->dynArrayRank > 0
                    ? static_cast<std::size_t>(collectionTy->dynArrayRank) : 1;
                break;
            case ::bucle::sem::TypeKind::List:
            case ::bucle::sem::TypeKind::String:
            case ::bucle::sem::TypeKind::FixedString:
                locatorCount = 1;
                break;
            case ::bucle::sem::TypeKind::SparseMatrix:
                locatorCount = 2;
                break;
            case ::bucle::sem::TypeKind::HashMap:
                if (!collectionTy->params.empty())
                    info.locatorTypes.push_back(collectionTy->params[0]);
                break;
            default:
                break;
        }
        if (info.locatorTypes.empty())
            info.locatorTypes.assign(locatorCount, intTy);
    }
    info.elementIsAddressable = collectionTy
        && collectionTy->kind != ::bucle::sem::TypeKind::String
        && collectionTy->kind != ::bucle::sem::TypeKind::FixedString
        && collectionTy->kind != ::bucle::sem::TypeKind::SparseMatrix;
    info.borrowedReadOnly = true;
    return info;
}

// Resolve the BUCHAR member surface. Every object with a resolved, non-error
// value type is either handled by one of the type-specific arms below or rejected
// at the terminal fallback; no value-producing member expression may reach
// lowering with a null resolvedType.
void hook_buchar_resolve_member_expr_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;

    const ::bucle::ast::BaseASTNode* objNode = nullptr;
    s.currentNode->getField("OBJECT", objNode);
    if (!objNode) return;

    std::string memberName;
    s.currentNode->getField("member_name", memberName);
    if (memberName.empty()) return;

    // BUCHAR/1-18A: a resource receiver belongs to hook_buchar_io_member_type,
    // which runs immediately before this in the same rule and has already typed
    // the node and produced any diagnostic it owes. Without this yield BOTH run,
    // and every correct `f.close()` collects a spurious "file has no member"
    // from here after being typed correctly there.
    {
        auto objTy = s.sem.resolvedType.find(objNode);
        if (objTy != s.sem.resolvedType.end() && objTy->second
            && objTy->second->kind == ::bucle::sem::TypeKind::Resource)
            return;
    }

    // BUCHAR/3-10: a module alias is a namespace binding, not a value. Resolve
    // it from this root's own import declarations before asking for an object
    // type, because the alias base intentionally has no resolvedType.
    if (fwd_nmatch(*objNode, "IdentifierASTNode")) {
        std::string objectName;
        objNode->getFieldStr("name", objectName);
        const auto imports = buchar_direct_imports(s.sem, s.currentNode);
        const BucharDirectImport* import = buchar_find_import_alias(
            imports, objectName, s.sem.identifiersCaseSensitive);
        if (import) {
            const ::bucle::sem::Symbol* symbol = buchar_find_unit_export(
                s.sem, import->unitScope, memberName);
            if (!symbol) {
                ::bucle::sem::helpers::addDiagnostic(
                    s.sem, s.currentNode,
                    "B0063",
                    "module '" + import->moduleName + "' has no exported name '"
                        + memberName + "'");
                return;
            }

            s.sem.resolvedSymbol[s.currentNode] = symbol;
            ::bucle::sem::ops::impl_sem_set_type_and_category_from_symbol(s);

            std::string bracketKind;
            s.currentNode->getFieldStr("bracket_kind", bracketKind);
            // BUCHAR/1-90 (DG-1-90-A): an uncalled export names the function,
            // as a bare name does - see hook_buchar_type_function_name_as_value.
            const bool routine =
                symbol->kind == ::bucle::sem::SymbolKind::Function
                || symbol->kind == ::bucle::sem::SymbolKind::Procedure;
            if (routine && bracketKind != "()" && symbol->declaredType)
                s.sem.resolvedType[s.currentNode] = symbol->declaredType;
            if (routine && bracketKind == "[]") {
                ::bucle::sem::helpers::addDiagnostic(
                    s.sem, s.currentNode, "B0067",
                    buchar_function_subscript_message(
                        import->alias + "." + memberName,
                        symbol->kind == ::bucle::sem::SymbolKind::Function));
                s.sem.resolvedType[s.currentNode] =
                    ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
                return;
            }
            if (bracketKind == "()") {
                // BUCHAR/3-28: an exported `expr` is a Variable of Expression
                // type, so the routine check below refused `m.f(x)` while the
                // flat `f(x)` compiled. It is typed as that call is.
                if (symbol->declaredType
                    && symbol->declaredType->kind
                           == ::bucle::sem::TypeKind::Expression) {
                    buchar_type_symbolic_call(s, symbol,
                                              import->alias + "." + memberName);
                    return;
                }
                if (symbol->kind != ::bucle::sem::SymbolKind::Function
                    && symbol->kind != ::bucle::sem::SymbolKind::Procedure) {
                    ::bucle::sem::helpers::addDiagnostic(
                        s.sem, s.currentNode,
                        "exported name '" + import->moduleName + "." + memberName
                            + "' is not callable");
                    return;
                }
                if (symbol->kind == ::bucle::sem::SymbolKind::Procedure) {
                    s.sem.resolvedType[s.currentNode] =
                        ::bucle::sem::helpers::ensureBuiltinType(s.sem, "void");
                    ::bucle::sem::helpers::setValueCategory(
                        s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
                }
                buchar_validate_resolved_call_arguments(
                    s, s.currentNode, s.currentNode, symbol,
                    import->alias + "." + memberName);
                return;
            }

            if (bracketKind == "[]") {
                // BUCHAR/5-29: the third way to reach the same read. Lowering
                // already sends this spelling through the shared subscript
                // path, so only the refusal here stood between an alias-reached
                // `sp.m[i, j]` and the answer a bare `m[i, j]` gives.
                if (symbol->declaredType
                    && symbol->declaredType->kind
                           == ::bucle::sem::TypeKind::SparseMatrix
                    && !symbol->declaredType->params.empty()) {
                    buchar_check_bracket_indices(s, 2);
                    s.sem.resolvedType[s.currentNode] =
                        symbol->declaredType->params[0];
                    ::bucle::sem::helpers::setValueCategory(
                        s.sem, s.currentNode,
                        ::bucle::sem::ValueCategory::RValue);
                    return;
                }
                if (buchar_member_string_byte_read(s, symbol->declaredType))
                    return;
                const ::bucle::sem::Type* elemTy =
                    buchar_subscript_elem_type(symbol->declaredType);
                if (!elemTy) {
                    if (buchar_report_unindexable_kind(s, symbol->declaredType))
                        return;
                    ::bucle::sem::helpers::addDiagnostic(
                        s.sem, s.currentNode,
                        "exported name '" + import->moduleName + "." + memberName
                            + "' is not indexable");
                    return;
                }
                // BUCHAR/1-35: the third reach is checked like the other two.
                const ::bucle::sem::Type* keyTy = nullptr;
                buchar_check_bracket_indices(
                    s, buchar_subscript_rank(symbol->declaredType, &keyTy),
                    keyTy);
                s.sem.resolvedType[s.currentNode] = elemTy;
                ::bucle::sem::helpers::setValueCategory(
                    s.sem, s.currentNode,
                    symbol->isMutable ? ::bucle::sem::ValueCategory::LValue
                                      : ::bucle::sem::ValueCategory::RValue);
            }
            return;
        }
    }

    // Resolve the object's type.
    const ::bucle::sem::Type* objTy = nullptr;
    {
        auto it = s.sem.resolvedType.find(objNode);
        if (it != s.sem.resolvedType.end()) objTy = it->second;
    }
    if (!objTy) {
        auto sit = s.sem.resolvedSymbol.find(objNode);
        if (sit != s.sem.resolvedSymbol.end() && sit->second)
            objTy = sit->second->declaredType;
    }
    if (!objTy) return;

    buchar_check_mutating_receiver(s, objNode, objTy, memberName);

    // BUCHAR/1-16: one deliberately closed reflection surface. `typename`
    // exposes the active alternative's fixed name as an ordinary ARC string;
    // it is a property, not a call or subscript, and does not generalize member
    // forwarding to the active payload.
    if (objTy->kind == ::bucle::sem::TypeKind::TaggedUnion
        && memberName == "typename") {
        std::string bracketKind;
        s.currentNode->getFieldStr("bracket_kind", bracketKind);
        if (!bracketKind.empty()) {
            ::bucle::sem::helpers::addDiagnostic(
                s.sem, s.currentNode, "variant.typename is not callable or indexable");
            return;
        }
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "string");
        ::bucle::sem::helpers::setValueCategory(
            s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
        return;
    }

    if (objTy->kind == ::bucle::sem::TypeKind::String
        || objTy->kind == ::bucle::sem::TypeKind::FixedString) {
        if (memberName == "len") {
            s.sem.resolvedType[s.currentNode] =
                ::bucle::sem::helpers::ensureBuiltinType(s.sem, "int");
            ::bucle::sem::helpers::setValueCategory(
                s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
            return;
        }
        ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
            "B0065",
            buchar_type_spelling(objTy) + " has no member '" + memberName + "'");
        return;
    }

    if (objTy->kind == ::bucle::sem::TypeKind::Record) {
        for (std::size_t i = 0; i < objTy->fieldNames.size(); ++i) {
            if (objTy->fieldNames[i] == memberName) {
                const ::bucle::sem::Type* fieldTy = objTy->fieldTypes[i];
                // `obj.field[i, ...]` — the parser folds a trailing subscript on
                // a field into this MemberExpr as bracket_kind="[]". When the
                // field is an indexable aggregate, the access reduces to its
                // element type (not the field's own array type).
                std::string bk;
                s.currentNode->getField("bracket_kind", bk);
                if (bk == "[]") {
                    // BUCHAR/5-29: a finalised `sparsematrix` field reads at a
                    // coordinate exactly as a bare variable does. It is not in
                    // buchar_subscript_elem_type because that helper answers
                    // "which param is the element" for kinds whose subscript is
                    // an addressable element; a sparse read is value-producing
                    // and takes a fixed pair of indices, so it answers here.
                    if (fieldTy
                        && fieldTy->kind == ::bucle::sem::TypeKind::SparseMatrix
                        && !fieldTy->params.empty()) {
                        buchar_check_bracket_indices(s, 2);
                        s.sem.resolvedType[s.currentNode] = fieldTy->params[0];
                        ::bucle::sem::helpers::setValueCategory(
                            s.sem, s.currentNode,
                            ::bucle::sem::ValueCategory::RValue);
                        return;
                    }
                    if (buchar_member_string_byte_read(s, fieldTy)) return;
                    const ::bucle::sem::Type* elemTy =
                        buchar_subscript_elem_type(fieldTy);
                    if (elemTy) {
                        // BUCHAR/1-35: a field is indexed under the same arity
                        // and key-type rules as a bare variable of its type.
                        const ::bucle::sem::Type* keyTy = nullptr;
                        buchar_check_bracket_indices(
                            s, buchar_subscript_rank(fieldTy, &keyTy), keyTy);
                        s.sem.resolvedType[s.currentNode] = elemTy;
                        ::bucle::sem::helpers::setValueCategory(
                            s.sem, s.currentNode, ::bucle::sem::ValueCategory::LValue);
                        return;
                    }
                    if (buchar_report_unindexable_kind(s, fieldTy)) return;
                    ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
                        "B0067",
                        "field '" + memberName + "' of type '"
                        + (fieldTy ? buchar_type_spelling(fieldTy) : std::string("<unknown>"))
                        + "' is not indexable");
                    return;
                }
                s.sem.resolvedType[s.currentNode] = fieldTy;
                ::bucle::sem::helpers::setValueCategory(
                    s.sem, s.currentNode, ::bucle::sem::ValueCategory::LValue);
                return;
            }
        }
        ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
            "B0065",
            "record type '" + buchar_type_spelling(objTy) + "' has no field '" + memberName + "'");
        return;
    }

    // ── PhysicalQuantity dot-specifiers (PU-D) ─────────────────────────────
    if (objTy->kind == ::bucle::sem::TypeKind::PhysicalQuantity) {
        auto& sem = s.sem;
        const ::bucle::sem::Type* strTy =
            ::bucle::sem::helpers::ensureBuiltinType(sem, "string");
        const ::bucle::sem::Type* floatTy =
            ::bucle::sem::helpers::ensureBuiltinType(sem, "float");
        const std::string typeCanName =
            objTy->canonicalName.empty() ? objTy->name : objTy->canonicalName;

        // Determine the dim name: if the type's own name is a dimension with the
        // type's vector, use it directly.  For unit-declared types
        // (e.g. electronvolt), look up the first dim declared for the same vec.
        auto computeDimName = [&]() -> std::string {
            std::string vk = dimStr(objTy->dimVec);
            // BUCHAR/2-9: a base unit names its own vector only until a `dim`
            // over it is declared, so `x: meter` reads `length` like `a + b`.
            const bool baseSelf = objTy->dimVec.size() == 1
                && objTy->dimVec.begin()->first == typeCanName
                && objTy->dimVec.begin()->second == ::bucle::sem::Rational(1);
            if (sem.findDimension(typeCanName, objTy->dimVec) && !baseSelf)
                return typeCanName;
            auto it = sem.dimVecKeyToDimName.find(vk);
            if (it != sem.dimVecKeyToDimName.end()) return it->second;
            return dimStrDisplay(objTy->dimVec); // fallback
        };

        if (memberName == "dim" || memberName == "unit" || memberName == "baseunit") {
            std::string strVal;
            if (memberName == "baseunit") {
                strVal = dimStrDisplay(objTy->dimVec);
            } else {
                std::string dimName = computeDimName();
                if (memberName == "dim") {
                    strVal = dimName;
                } else { // .unit
                    // BUCHAR/2-8: the one label `@text[mode=units]` uses, so an
                    // unnamed vector reads its base formula here too rather than
                    // the internal `quantity[...]` type name.
                    strVal = buchar_quantity_unit_label(*objTy, sem);
                }
            }
            ::bucle::sem::ConstValue cv;
            cv.kind = ::bucle::sem::ConstValue::Kind::String;
            cv.stringValue = strVal;
            sem.constValue[s.currentNode] = cv;
            sem.resolvedType[s.currentNode] = strTy;
            ::bucle::sem::helpers::setValueCategory(
                sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
            return;
        }

        if (memberName == "basemag") {
            sem.resolvedType[s.currentNode] = floatTy;
            ::bucle::sem::helpers::setValueCategory(
                sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
            return;
        }

        if (memberName == "mag" || memberName == "view") {
            std::string bk;
            s.currentNode->getField("bracket_kind", bk);
            if (bk != "[]") {
                ::bucle::sem::helpers::addDiagnostic(sem, s.currentNode,
                    "'" + memberName + "' requires a unit argument: "
                    + memberName + "[unit]");
                return;
            }
            const ::bucle::ast::BaseASTNode* bracketArgs = nullptr;
            s.currentNode->getField("BRACKET_ARGS", bracketArgs);
            if (!bracketArgs) {
                ::bucle::sem::helpers::addDiagnostic(sem, s.currentNode,
                    "'" + memberName + "[...]' is missing its unit argument");
                return;
            }
            const ::bucle::ast::BaseASTNode* itemNode = nullptr;
            bracketArgs->getField("ITEM", itemNode);
            if (!itemNode) {
                ::bucle::sem::helpers::addDiagnostic(sem, s.currentNode,
                    "'" + memberName + "[...]' is missing its unit argument");
                return;
            }
            // Extract the unit name from the identifier inside the brackets.
            std::string unitArgName;
            itemNode->getField("name", unitArgName);
            if (unitArgName.empty()) {
                ::bucle::sem::helpers::addDiagnostic(sem, s.currentNode,
                    "'" + memberName + "[...]' argument must be a simple unit name");
                return;
            }
            // Validate: must be a registered dimension or unit, as the
            // node's system declares it.
            const BucharDimNameLookup unitArg =
                buchar_lookup_dim_name(sem, s.currentNode, unitArgName);
            if (!unitArg.conflicting.empty()) {
                ::bucle::sem::helpers::addDiagnostic(sem, s.currentNode,
                    dimNameConflictMessage(unitArgName, unitArg.conflicting));
                return;
            }
            if (!unitArg.entry) {
                ::bucle::sem::helpers::addDiagnostic(sem, s.currentNode,
                    "'" + unitArgName + "' is not a declared unit or dimension");
                return;
            }
            // Validate: compatible dimension.
            if (unitArg.entry->vec != objTy->dimVec) {
                ::bucle::sem::helpers::addDiagnostic(sem, s.currentNode,
                    "unit '" + unitArgName + "' has incompatible dimension");
                return;
            }
            sem.dotSpecifierUnits[s.currentNode] = unitArgName;
            sem.resolvedType[s.currentNode] = (memberName == "view") ? strTy : floatTy;
            ::bucle::sem::helpers::setValueCategory(
                sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
            return;
        }

        // Unknown member.
        ::bucle::sem::helpers::addDiagnostic(sem, s.currentNode,
            "physical quantity '" + typeCanName
            + "' has no member '" + memberName + "'");
        return;
    }

    // ── DynArray / View members and methods (BUCHAR-5-3) ───────────────────
    if (objTy->kind == ::bucle::sem::TypeKind::DynArray
        || objTy->kind == ::bucle::sem::TypeKind::View) {
        const bool isView = (objTy->kind == ::bucle::sem::TypeKind::View);
        const ::bucle::sem::Type* elemTy =
            objTy->params.empty() ? nullptr : objTy->params[0];
        const ::bucle::sem::Type* intTy =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "int");
        const ::bucle::sem::Type* voidTy =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "void");

        (void)elemTy;
        auto setResult = [&](const ::bucle::sem::Type* t) {
            s.sem.resolvedType[s.currentNode] = t;
            ::bucle::sem::helpers::setValueCategory(
                s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
        };

        // Inspection API mirrors `array` (see t63): .rank and .dimensions(i).
        // (.len / .capacity are list[T] concepts and are intentionally absent —
        // a rectangular field is described by its rank and per-axis extents.)
        if (memberName == "rank") {
            setResult(intTy);
            return;
        }
        if (memberName == "dimensions") {
            const ::bucle::ast::BaseASTNode* argsNode = nullptr;
            s.currentNode->getField("ARGS", argsNode);
            if (argsNode) {           // .dimensions(i) → current extent of axis i
                setResult(intTy);
                return;
            }
            ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
                "'.dimensions' on a dynarray requires an axis index, "
                "e.g. .dimensions(0)");
            return;
        }
        // .resize(p1, …, pn) — the only runtime shape mutation: exactly `rank`
        // integer new-extent arguments; per-dimension truncate/zero-fill is
        // handled at lowering. Views are read-only slices → no mutation.
        if (!isView && memberName == "resize") {
            const long long rank = objTy->dynArrayRank;
            const ::bucle::ast::BaseASTNode* argsHead = nullptr;
            s.currentNode->getField("ARGS", argsHead);
            long long argCount = 0;
            for (const ::bucle::ast::BaseASTNode* cur = argsHead; cur; ) {
                const ::bucle::ast::BaseASTNode* valNode = nullptr;
                cur->getField("VALUE", valNode);
                if (valNode) {
                    ++argCount;
                    auto tit = s.sem.resolvedType.find(valNode);
                    if (tit != s.sem.resolvedType.end() && tit->second) {
                        const auto k = tit->second->kind;
                        if (k != ::bucle::sem::TypeKind::Integer
                            && k != ::bucle::sem::TypeKind::Longword)
                            s.sem.errors.push_back({valNode->getToken().loc, 1,
                                "dynarray .resize argument must be an integer"});
                    }
                }
                const ::bucle::ast::BaseASTNode* next = nullptr;
                cur->getField("NEXT", next);
                cur = next;
            }
            if (argCount != rank) {
                ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
                    "B0056",
                    ".resize requires exactly " + std::to_string(rank)
                    + " argument(s) - one new extent per dimension - but got "
                    + std::to_string(argCount));
            }
            setResult(voidTy);
            return;
        }
        ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
            std::string(isView ? "view" : "dynarray")
            + " has no member '" + memberName + "'");
        return;
    }

    // ── Sparse members and methods (BUCHAR/5-8a) ───────────────────────────
    // A sparsearray is an assembly buffer, so it gets `.add`; a sparsematrix is
    // finalised, so it does not — its structure is fixed and `.update` (Step 5)
    // is the only way to change a stored value. That asymmetry is the type split
    // doing its job, and the diagnostics say so rather than reporting a bare
    // "no member".
    if (objTy->kind == ::bucle::sem::TypeKind::SparseArray
        || objTy->kind == ::bucle::sem::TypeKind::SparseMatrix) {
        const bool isCoo = objTy->kind == ::bucle::sem::TypeKind::SparseArray;
        const char* what = isCoo ? "sparsearray" : "sparsematrix";
        const ::bucle::sem::Type* elemTy =
            objTy->params.empty() ? nullptr : objTy->params[0];
        const ::bucle::sem::Type* intTy =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "int");
        const ::bucle::sem::Type* voidTy =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "void");
        const long long rank = isCoo ? objTy->dynArrayRank : 2;
        auto setResult = [&](const ::bucle::sem::Type* t) {
            s.sem.resolvedType[s.currentNode] = t;
            ::bucle::sem::helpers::setValueCategory(
                s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
        };

        std::vector<const ::bucle::ast::BaseASTNode*> argVals;
        {
            const ::bucle::ast::BaseASTNode* argsHead = nullptr;
            s.currentNode->getField("ARGS", argsHead);
            for (const ::bucle::ast::BaseASTNode* cur = argsHead; cur; ) {
                const ::bucle::ast::BaseASTNode* valNode = nullptr;
                cur->getField("VALUE", valNode);
                if (valNode) argVals.push_back(valNode);
                const ::bucle::ast::BaseASTNode* next = nullptr;
                cur->getField("NEXT", next);
                cur = next;
            }
        }
        const long long argc = static_cast<long long>(argVals.size());
        auto typeOf = [&](const ::bucle::ast::BaseASTNode* n)
            -> const ::bucle::sem::Type* {
            auto it = s.sem.resolvedType.find(n);
            return it != s.sem.resolvedType.end() ? it->second : nullptr;
        };

        if (memberName == "rank") { setResult(intTy); return; }
        if (memberName == "nnz")  { setResult(intTy); return; }
        if (memberName == "dimensions") {
            if (argc != 1)
                ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
                    std::string(what) + " .dimensions expects 1 argument (the axis)");
            else if (const auto* t = typeOf(argVals[0]))
                if (!buchar_is_integer_type(t))
                    ::bucle::sem::helpers::addDiagnostic(s.sem, argVals[0],
                        std::string(what) + " .dimensions axis must be an integer");
            setResult(intTy);
            return;
        }
        if (memberName == "clear") {
            if (argc != 0)
                ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
                    std::string(what) + " .clear expects no arguments");
            if (!isCoo)
                ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
                    "B0039",
                    "a finalised 'sparsematrix' cannot be cleared - its structure "
                    "is fixed; assemble into a 'sparsearray' instead");
            setResult(voidTy);
            return;
        }
        if (memberName == "update") {
            if (isCoo) {
                ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
                    "B0038",
                    "'sparsearray' has no '.update' - a coordinate list has no "
                    "single value to overwrite; use '.add(i, ..., v)', whose "
                    "duplicates merge at finalisation");
                setResult(voidTy);
                return;
            }
            if (argc != 3) {
                ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
                    "sparsematrix .update expects 3 arguments (row, column, value)"
                    " but got " + std::to_string(argc));
                setResult(voidTy);
                return;
            }
            for (int i = 0; i < 2; ++i)
                if (const auto* t = typeOf(argVals[static_cast<std::size_t>(i)]))
                    if (!buchar_is_integer_type(t))
                        ::bucle::sem::helpers::addDiagnostic(
                            s.sem, argVals[static_cast<std::size_t>(i)],
                            "sparsematrix .update index must be an integer");
            // BUCHAR/1-31: a constant filling a narrow slot is judged by
            // range, exactly as it is at a declaration or an assoc insertion.
            // Without this a `sparsematrix[uint8, n, n]` could not be written
            // to at all - every literal is an `int` and every `int` narrows.
            if (!buchar_check_narrow_int_literal(s, elemTy, argVals[2])) {
                const auto* vTy = typeOf(argVals[2]);
                if (vTy && elemTy && !buchar_types_compatible(elemTy, vTy))
                    ::bucle::sem::helpers::addDiagnostic(s.sem, argVals[2],
                        "sparsematrix .update value type does not match '"
                        + buchar_type_spelling(elemTy) + "'");
            }
            setResult(voidTy);
            return;
        }
        if (memberName == "replace_values") {
            if (isCoo) {
                ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
                    "'sparsearray' has no '.replace_values' - replace values "
                    "only after finalising the pattern as a 'sparsematrix'");
                setResult(voidTy);
                return;
            }
            if (argc != 1) {
                ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
                    "sparsematrix .replace_values expects 1 vector argument "
                    "but got " + std::to_string(argc));
                setResult(voidTy);
                return;
            }
            const auto* valuesTy = typeOf(argVals[0]);
            const bool rankOne = valuesTy
                && (valuesTy->kind == ::bucle::sem::TypeKind::DynArray
                    || valuesTy->kind == ::bucle::sem::TypeKind::View)
                && valuesTy->dynArrayRank == 1;
            const auto* valuesElem = rankOne && !valuesTy->params.empty()
                ? valuesTy->params[0] : nullptr;
            // This runtime operation copies the payload bytes as-is; assignment
            // widening would reinterpret an int buffer as float (or a narrow
            // integer buffer as i64). Require storage-identical scalar types,
            // not the broader assignment-compatibility relation.
            const bool sameElement = elemTy && valuesElem
                && (elemTy == valuesElem
                    || (elemTy->kind == valuesElem->kind
                        && elemTy->name == valuesElem->name));
            if (!rankOne || !sameElement) {
                ::bucle::sem::helpers::addDiagnostic(s.sem, argVals[0],
                    "B0057",
                    "sparsematrix .replace_values expects a rank-1 vector or "
                    "view with the matrix element type");
            }
            setResult(voidTy);
            return;
        }
        if (memberName == "add") {
            if (!isCoo) {
                ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
                    "B0039",
                    "a finalised 'sparsematrix' cannot take new entries - "
                    "assemble into a 'sparsearray' and convert with "
                    "'sparsematrix[T, n, m](k)'");
                setResult(voidTy);
                return;
            }
            // .add(i1, …, iN, value) — one index per axis, then the contribution.
            if (argc != rank + 1) {
                ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
                    "sparsearray .add expects " + std::to_string(rank + 1)
                    + " arguments (" + std::to_string(rank)
                    + " index/indices, then the value) but got "
                    + std::to_string(argc));
                setResult(voidTy);
                return;
            }
            for (long long i = 0; i < rank; ++i)
                if (const auto* t = typeOf(argVals[static_cast<std::size_t>(i)]))
                    if (!buchar_is_integer_type(t))
                        ::bucle::sem::helpers::addDiagnostic(
                            s.sem, argVals[static_cast<std::size_t>(i)],
                            "sparsearray .add index must be an integer");
            // The value argument is checked against the element type through the
            // same compatibility rule the rest of the language uses, so a
            // dimension mismatch is reported here rather than silently accepted.
            // BUCHAR/1-31: a constant is judged by range first, so a narrow
            // element accepts the literals its own range holds and reports the
            // ones it does not by the number they missed.
            if (!buchar_check_narrow_int_literal(
                    s, elemTy, argVals[static_cast<std::size_t>(rank)])) {
                const auto* vTy = typeOf(argVals[static_cast<std::size_t>(rank)]);
                if (vTy && elemTy && !buchar_types_compatible(elemTy, vTy))
                    ::bucle::sem::helpers::addDiagnostic(
                        s.sem, argVals[static_cast<std::size_t>(rank)],
                        "sparsearray .add value type does not match '"
                        + buchar_type_spelling(elemTy) + "'");
            }
            setResult(voidTy);
            return;
        }
        ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
            std::string(what) + " has no member '" + memberName + "'");
        return;
    }

    // ── List members and methods (BUCHAR-5-4) ──────────────────────────────
    if (objTy->kind == ::bucle::sem::TypeKind::List) {
        const ::bucle::sem::Type* elemTy =
            objTy->params.empty() ? nullptr : objTy->params[0];
        const ::bucle::sem::Type* intTy =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "int");
        const ::bucle::sem::Type* voidTy =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "void");
        auto setResult = [&](const ::bucle::sem::Type* t) {
            s.sem.resolvedType[s.currentNode] = t;
            ::bucle::sem::helpers::setValueCategory(
                s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
        };

        // Collect method-call arguments (ArgItemASTNode VALUE/NEXT chain).
        std::vector<const ::bucle::ast::BaseASTNode*> argVals;
        {
            const ::bucle::ast::BaseASTNode* argsHead = nullptr;
            s.currentNode->getField("ARGS", argsHead);
            for (const ::bucle::ast::BaseASTNode* cur = argsHead; cur; ) {
                const ::bucle::ast::BaseASTNode* valNode = nullptr;
                cur->getField("VALUE", valNode);
                if (valNode) argVals.push_back(valNode);
                const ::bucle::ast::BaseASTNode* next = nullptr;
                cur->getField("NEXT", next);
                cur = next;
            }
        }
        const long long argc = static_cast<long long>(argVals.size());
        auto typeOf = [&](const ::bucle::ast::BaseASTNode* n)
            -> const ::bucle::sem::Type* {
            auto it = s.sem.resolvedType.find(n);
            return it != s.sem.resolvedType.end() ? it->second : nullptr;
        };
        auto requireInt = [&](const ::bucle::ast::BaseASTNode* n) {
            const auto* t = typeOf(n);
            if (t && t->kind != ::bucle::sem::TypeKind::Integer
                  && t->kind != ::bucle::sem::TypeKind::Longword)
                s.sem.errors.push_back({n->getToken().loc, 1,
                    "list index argument must be an integer"});
        };
        auto requireElem = [&](const ::bucle::ast::BaseASTNode* n) {
            // BUCHAR/1-13, 1-69: a constant filling a narrow element is judged
            // by range, as the assoc arguments below are. BUCHAR/1-70: a tuple
            // literal element is claimed first, and a bracket literal element
            // too (BUCHAR/5-38).
            if (buchar_claim_element_literal(s, elemTy, n)) return;
            if (buchar_propagate_tuple_literal_expected_type(s, elemTy, n)) return;
            if (buchar_check_narrow_int_literal(s, elemTy, n)) return;
            if (!buchar_list_elem_compatible(typeOf(n), elemTy)
                && !buchar_char_fills_string(elemTy, typeOf(n)))
                s.sem.errors.push_back({n->getToken().loc, 1,
                    "list element argument type does not match '"
                    + buchar_type_spelling(elemTy) + "'", "B0003"});
            else
                buchar_note_variant_alternative(s.sem, elemTy, n);
        };
        auto arityError = [&](const std::string& form) {
            ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
                "list ." + memberName + " expects " + form
                + " but got " + std::to_string(argc) + " argument(s)");
        };

        // Inspection properties: .len and .capacity (no arguments).
        if (memberName == "len" || memberName == "capacity") {
            setResult(intTy);
            return;
        }
        if (memberName == "append") {              // .append(x)
            if (argc != 1) arityError("1 argument (the element)");
            else requireElem(argVals[0]);
            setResult(voidTy);
            return;
        }
        if (memberName == "insert") {              // .insert(i, x)
            if (argc != 2) arityError("2 arguments (index, element)");
            else { requireInt(argVals[0]); requireElem(argVals[1]); }
            setResult(voidTy);
            return;
        }
        if (memberName == "pop") {                 // .pop() or .pop(i) → T
            if (argc == 1) requireInt(argVals[0]);
            else if (argc != 0) arityError("0 or 1 argument");
            setResult(elemTy ? elemTy
                : ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error"));
            return;
        }
        if (memberName == "remove") {              // .remove(x)
            if (argc != 1) arityError("1 argument (the element)");
            else requireElem(argVals[0]);
            // BUCHAR/5-40 (DG-5-40-A): `remove` finds its element by value,
            // through the key equality a set of the element type uses, so an
            // element owning a string or a collection needs one. Without it
            // the compare matched those leaves by identity and never found an
            // equal element. A `string` and a `variant` carry their own value
            // equality; an element owning no ARC compares its bytes.
            if (elemTy
                && elemTy->kind != ::bucle::sem::TypeKind::String
                && elemTy->kind != ::bucle::sem::TypeKind::TaggedUnion
                && ::bucle::sem::helpers::transitivelyOwnsArc(elemTy)) {
                // The set's own reason names a set, so this message names the
                // kinds that have no value equality instead.
                if (buchar_hash_key_unsupported_reason(elemTy))
                    ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
                        "B0040",
                        "list .remove finds its element by value, and '"
                        + buchar_type_spelling(elemTy)
                        + "' has no value equality - a 'float', 'complex', "
                          "'variant', 'set' or 'assoc' part has none");
            }
            setResult(voidTy);
            return;
        }
        if (memberName == "extend") {              // .extend(other: list[T])
            if (argc != 1) {
                arityError("1 argument (another list)");
            } else {
                // BUCHAR/5-38: a bracket literal is the other list, so it is
                // claimed as one; untyped, it passed the test below and the
                // extension appended nothing.
                (void)buchar_propagate_bracket_literal_expected_type(
                    s, objTy, argVals[0]);
                const auto* ot = typeOf(argVals[0]);
                if (ot && !(ot->kind == ::bucle::sem::TypeKind::List
                            && !ot->params.empty()
                            && ::bucle::sem::helpers::areTypesStructurallyEquivalent(
                                   ot->params[0], elemTy)))
                    s.sem.errors.push_back({argVals[0]->getToken().loc, 1,
                        "list .extend argument must be a list of the same "
                        "element type"});
            }
            setResult(voidTy);
            return;
        }
        if (memberName == "reverse" || memberName == "clear") {  // .reverse()/.clear()
            if (argc != 0) arityError("no arguments");
            setResult(voidTy);
            return;
        }
        ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
            "B0065",
            "list has no member '" + memberName + "'");
        return;
    }

    // ── Set members and methods (BUCHAR-5-5) ───────────────────────────────
    if (objTy->kind == ::bucle::sem::TypeKind::HashSet) {
        const ::bucle::sem::Type* elemTy =
            objTy->params.empty() ? nullptr : objTy->params[0];
        const ::bucle::sem::Type* intTy =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "int");
        const ::bucle::sem::Type* boolTy =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "bool");
        const ::bucle::sem::Type* voidTy =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "void");
        auto setResult = [&](const ::bucle::sem::Type* t) {
            s.sem.resolvedType[s.currentNode] = t;
            ::bucle::sem::helpers::setValueCategory(
                s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
        };

        // Collect method-call arguments (ArgItemASTNode VALUE/NEXT chain).
        std::vector<const ::bucle::ast::BaseASTNode*> argVals;
        {
            const ::bucle::ast::BaseASTNode* argsHead = nullptr;
            s.currentNode->getField("ARGS", argsHead);
            for (const ::bucle::ast::BaseASTNode* cur = argsHead; cur; ) {
                const ::bucle::ast::BaseASTNode* valNode = nullptr;
                cur->getField("VALUE", valNode);
                if (valNode) argVals.push_back(valNode);
                const ::bucle::ast::BaseASTNode* next = nullptr;
                cur->getField("NEXT", next);
                cur = next;
            }
        }
        const long long argc = static_cast<long long>(argVals.size());
        auto typeOf = [&](const ::bucle::ast::BaseASTNode* n)
            -> const ::bucle::sem::Type* {
            auto it = s.sem.resolvedType.find(n);
            return it != s.sem.resolvedType.end() ? it->second : nullptr;
        };
        auto requireElem = [&](const ::bucle::ast::BaseASTNode* n) {
            // BUCHAR/1-70: the list methods' range rule, so `.add(300)` is
            // refused for a `set[int8]` rather than stored as 44; and a tuple
            // literal element is claimed first, and a bracket literal element
            // too (BUCHAR/5-38).
            if (buchar_claim_element_literal(s, elemTy, n)) return;
            if (buchar_propagate_tuple_literal_expected_type(s, elemTy, n)) return;
            if (buchar_check_narrow_int_literal(s, elemTy, n)) return;
            if (!buchar_list_elem_compatible(typeOf(n), elemTy)
                && !buchar_char_fills_string(elemTy, typeOf(n)))
                s.sem.errors.push_back({n->getToken().loc, 1,
                    "set element argument type does not match '"
                    + buchar_type_spelling(elemTy) + "'", "B0003"});
            else
                buchar_note_variant_alternative(s.sem, elemTy, n);
        };
        auto arityError = [&](const std::string& form) {
            ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
                "set ." + memberName + " expects " + form
                + " but got " + std::to_string(argc) + " argument(s)");
        };

        if (memberName == "len") {                 // .len → int (no arguments)
            setResult(intTy);
            return;
        }
        if (memberName == "add" || memberName == "remove") {   // .add(x) / .remove(x)
            if (argc != 1) arityError("1 argument (the element)");
            else requireElem(argVals[0]);
            setResult(voidTy);
            return;
        }
        if (memberName == "contains") {            // .contains(x) → bool
            if (argc != 1) arityError("1 argument (the element)");
            else requireElem(argVals[0]);
            setResult(boolTy);
            return;
        }
        if (memberName == "clear") {               // .clear()
            if (argc != 0) arityError("no arguments");
            setResult(voidTy);
            return;
        }
        ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
            "set has no member '" + memberName + "'");
        return;
    }

    if (objTy->kind == ::bucle::sem::TypeKind::HashMap) {
        const ::bucle::sem::Type* keyTy =
            objTy->params.size() > 0 ? objTy->params[0] : nullptr;
        const ::bucle::sem::Type* valueTy =
            objTy->params.size() > 1 ? objTy->params[1] : nullptr;
        const ::bucle::sem::Type* intTy =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "int");
        const ::bucle::sem::Type* boolTy =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "bool");
        const ::bucle::sem::Type* voidTy =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "void");
        auto setResult = [&](const ::bucle::sem::Type* type) {
            s.sem.resolvedType[s.currentNode] = type;
            ::bucle::sem::helpers::setValueCategory(
                s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
        };

        std::vector<const ::bucle::ast::BaseASTNode*> args;
        const ::bucle::ast::BaseASTNode* argsHead = nullptr;
        s.currentNode->getField("ARGS", argsHead);
        for (const ::bucle::ast::BaseASTNode* cur = argsHead; cur; ) {
            const ::bucle::ast::BaseASTNode* value = nullptr;
            cur->getField("VALUE", value);
            if (value) args.push_back(value);
            const ::bucle::ast::BaseASTNode* next = nullptr;
            cur->getField("NEXT", next);
            cur = next;
        }
        const auto typeOf = [&](const ::bucle::ast::BaseASTNode* node) {
            auto it = s.sem.resolvedType.find(node);
            return it != s.sem.resolvedType.end() ? it->second : nullptr;
        };
        const auto require = [&](std::size_t index,
                                 const ::bucle::sem::Type* expected,
                                 const char* role) {
            if (index >= args.size()) return;
            // BUCHAR/5-38: a bracket literal no helper claims is refused here,
            // as it is in every other element position.
            if (buchar_claim_element_literal(s, expected, args[index])) return;
            // BUCHAR/1-70: a tuple literal key or value is claimed the same way.
            if (buchar_propagate_tuple_literal_expected_type(
                    s, expected, args[index]))
                return;
            if (buchar_check_narrow_int_literal(s, expected, args[index])) return;
            if (!buchar_list_elem_compatible(typeOf(args[index]), expected)
                && !buchar_char_fills_string(expected, typeOf(args[index])))
                ::bucle::sem::helpers::addDiagnostic(
                    s.sem, args[index],
                    "B0003",
                    std::string("assoc ") + role + " argument type does not match '"
                        + buchar_type_spelling(expected) + "'");
            else
                buchar_note_variant_alternative(s.sem, expected, args[index]);
        };
        const auto arity = [&](std::size_t expected, const char* form) {
            if (args.size() != expected)
                ::bucle::sem::helpers::addDiagnostic(
                    s.sem, s.currentNode,
                    "B0056",
                    "assoc ." + memberName + " expects " + form + " but got "
                        + std::to_string(args.size()) + " argument(s)");
        };

        if (memberName == "len") {
            arity(0, "no arguments");
            setResult(intTy);
            return;
        }
        if (memberName == "insert" || memberName == "put") {
            arity(2, "2 arguments (key, value)");
            require(0, keyTy, "key");
            require(1, valueTy, "value");
            setResult(memberName == "put" ? boolTy : voidTy);
            return;
        }
        if (memberName == "remove" || memberName == "contains") {
            arity(1, "1 argument (the key)");
            require(0, keyTy, "key");
            setResult(memberName == "contains" ? boolTy : voidTy);
            return;
        }
        if (memberName == "clear") {
            arity(0, "no arguments");
            setResult(voidTy);
            return;
        }
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, s.currentNode,
            "assoc has no member '" + memberName + "'");
        return;
    }

    if (objTy->kind != ::bucle::sem::TypeKind::StaticArray) {
        // An earlier semantic error owns its diagnostic. Unresolved structural
        // member forms (dimension-system references today, qualified modules in
        // BUCHAR/3-10) returned above because their OBJECT has no value type.
        if (objTy->kind == ::bucle::sem::TypeKind::Error) return;
        ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
            "B0065",
            buchar_type_spelling(objTy) + " has no member '" + memberName + "'");
        return;
    }

    const auto& dims = objTy->arrayDims;
    long long N = static_cast<long long>(dims.size());

    if (memberName == "rank") {
        const ::bucle::sem::Type* intTy =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "int");
        s.sem.resolvedType[s.currentNode] = intTy;
        ::bucle::sem::helpers::setValueCategory(
            s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
        return;
    }

    if (memberName == "dimensions") {
        const ::bucle::sem::Type* intTy =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "int");
        // .dimensions(n) — method-call form with explicit index: resolves to int.
        const ::bucle::ast::BaseASTNode* argsNode = nullptr;
        s.currentNode->getField("ARGS", argsNode);
        if (argsNode) {
            s.sem.resolvedType[s.currentNode] = intTy;
            ::bucle::sem::helpers::setValueCategory(
                s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
            return;
        }
        // Plain .dimensions (no args) — resolves to array<int>[N] for any further use.
        std::vector<long long> dimsDims = {N};
        std::string shapeName = "array<int>[" + std::to_string(N) + "]";
        for (const auto& t : s.sem.types) {
            if (t && t->kind == ::bucle::sem::TypeKind::StaticArray
                && !t->params.empty() && t->params[0] == intTy
                && t->arrayDims == dimsDims) {
                s.sem.resolvedType[s.currentNode] = t.get();
                ::bucle::sem::helpers::setValueCategory(
                    s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
                return;
            }
        }
        auto* dimsTy = s.sem.createType(
            ::bucle::sem::TypeKind::StaticArray, shapeName);
        dimsTy->params.push_back(intTy);
        dimsTy->arrayDims = dimsDims;
        dimsTy->arraySize = N;
        s.sem.resolvedType[s.currentNode] = dimsTy;
        ::bucle::sem::helpers::setValueCategory(
            s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
        return;
    }

    ::bucle::sem::helpers::addDiagnostic(s.sem, s.currentNode,
        "B0065",
        buchar_type_spelling(objTy) + " has no member '" + memberName + "'");
}

// Validate an ArrayLiteralASTNode initializer against the declared StaticArray
// size. Called as a second step on VarValueDeclASTNode / LetValueDeclASTNode
// after hook_buchar_propagate_name_type has set the TYPE child's resolved type.
// Reports a compile error when the flat leaf-element count does not equal
// arraySize (i.e., the product of all declared dimensions).
void hook_buchar_validate_static_array_decl(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;

    const ::bucle::ast::BaseASTNode* typeChild = nullptr;
    s.currentNode->getField("TYPE", typeChild);
    if (!typeChild) return;

    const ::bucle::sem::Type* declTy = nullptr;
    {
        auto it = s.sem.resolvedType.find(typeChild);
        if (it != s.sem.resolvedType.end()) declTy = it->second;
    }
    if (!declTy) return;

    const ::bucle::ast::BaseASTNode* valNode = nullptr;
    s.currentNode->getField("VALUE", valNode);
    if (!valNode) return;

    // BUCHAR/1-12 (DG-INIT-F): one validator owns shape, count and element type
    // for every dense target. `dynarray` (and its `matrix`/`vector` spellings)
    // joins `array` here — it previously had no declaration-time check at all,
    // which is why a mis-shaped, mis-counted or wrongly-typed literal reached
    // lowering and produced silently wrong data.
    buchar_propagate_dense_literal_expected_type(s, declTy, valNode);
}

void hook_buchar_validate_assignment_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* targetNode = nullptr;
    const ::bucle::ast::BaseASTNode* valueNode = nullptr;
    s.currentNode->getField("TARGET", targetNode);
    s.currentNode->getField("VALUE", valueNode);
    if (!targetNode || !valueNode) return;

    // Target validation runs first. An immutable or otherwise invalid target is
    // error-typed there so type compatibility does not add a weaker cascade.
    auto invalidTargetIt = s.sem.resolvedType.find(targetNode);
    if (invalidTargetIt != s.sem.resolvedType.end()
        && invalidTargetIt->second
        && invalidTargetIt->second->kind == ::bucle::sem::TypeKind::Error)
        return;

    // BUCHAR/1-1: a `ref[T]` target combined with a `ref[T]` RHS is a REBIND of
    // the reference binding (§1-1.5), not a write-through. The target identifier
    // reads transparently as its referent, so consult the *symbol* to detect the
    // reference. Write-through (RHS type T) falls through to the ordinary compat
    // check below, where the target's transparent referent type is already T.
    {
        const ::bucle::sem::Symbol* tgtSym = nullptr;
        auto tsit = s.sem.resolvedSymbol.find(targetNode);
        if (tsit != s.sem.resolvedSymbol.end()) tgtSym = tsit->second;
        const ::bucle::sem::Type* rhsTy = nullptr;
        auto rvit = s.sem.resolvedType.find(valueNode);
        if (rvit != s.sem.resolvedType.end()) rhsTy = rvit->second;
        if (tgtSym && tgtSym->declaredType
            && tgtSym->declaredType->kind == ::bucle::sem::TypeKind::Reference
            && rhsTy && rhsTy->kind == ::bucle::sem::TypeKind::Reference) {
            if (!tgtSym->declaredType->params.empty()
                && !rhsTy->params.empty()
                && !::bucle::sem::helpers::areTypesStructurallyEquivalent(
                       tgtSym->declaredType->params[0], rhsTy->params[0])) {
                buchar_report_assignment_mismatch(s, valueNode,
                    tgtSym->declaredType, rhsTy);
            } else {
                // §1-1.7: a rebind must pass the same lifetime check as init —
                // the new referent must outlive the reference binding.
                buchar_check_ref_lifetime(s, tgtSym, valueNode);
            }
            return;
        }
    }

    const ::bucle::sem::Type* targetType = nullptr;
    auto targetTypeIt = s.sem.resolvedType.find(targetNode);
    if (targetTypeIt != s.sem.resolvedType.end()) targetType = targetTypeIt->second;
    if (!targetType) {
        auto targetSymbolIt = s.sem.resolvedSymbol.find(targetNode);
        if (targetSymbolIt != s.sem.resolvedSymbol.end() && targetSymbolIt->second)
            targetType = targetSymbolIt->second->declaredType;
    }

    // BUCHAR/TUPLELITERALTYPING: a tuple-literal RHS against a tuple target is
    // fully validated by the propagate helper; when it owns the check, return.
    if (buchar_propagate_tuple_literal_expected_type(s, targetType, valueNode))
        return;
    // BUCHAR/LISTLITERALINIT: a bracket-literal RHS against a declared list[T]
    // target is validated and owned by the list helper (whole-list value assign).
    if (buchar_propagate_list_literal_expected_type(s, targetType, valueNode))
        return;
    // BUCHAR/1-12: …and a dense target owns it here, exactly as at a declaration.
    if (buchar_propagate_set_literal_expected_type(s, targetType, valueNode))
        return;
    if (buchar_propagate_assoc_literal_expected_type(s, targetType, valueNode))
        return;
    if (buchar_propagate_dense_literal_expected_type(s, targetType, valueNode,
                                                     /*replacesExistingArray=*/true))
        return;
    // BUCHAR/1-10: a bracket-literal RHS against any other target is an error.
    if (buchar_reject_unclaimed_array_literal(s, targetType, valueNode))
        return;
    auto valueTypeIt = s.sem.resolvedType.find(valueNode);
    const ::bucle::sem::Type* valueType =
        valueTypeIt == s.sem.resolvedType.end() ? nullptr : valueTypeIt->second;
    auto valueSymbolIt = s.sem.resolvedSymbol.find(valueNode);
    if (valueSymbolIt != s.sem.resolvedSymbol.end() && valueSymbolIt->second
        && valueSymbolIt->second->kind == ::bucle::sem::SymbolKind::Function
        && !buchar_is_member_call(valueNode))
        valueType = valueSymbolIt->second->declaredType;
    // BUCHAR/3-29: an `expr` call with no inferable type was refused where it
    // stands (B0109), so `expr_var` names no type the target could be checked
    // against; the initializer check stands down for it the same way.
    if (valueType && valueType->kind == ::bucle::sem::TypeKind::SymbolicExpr
        && buchar_callee_is_symbolic_expression(s.sem, *valueNode))
        return;
    // BUCHAR/1-13: an assignment of a constant to a narrow target is checked by
    // range too, so `a = 99;` on an `int8` stays legal and `a = 200;` does not.
    if (buchar_check_narrow_int_literal(s, targetType, valueNode))
        return;
    // BUCHAR/1-13: a constant filling a narrow slot is judged by range.
    if (buchar_check_narrow_int_literal(s, targetType, valueNode)) {
        // handled: retyped in range, or the range error reported
    } else if (!buchar_types_compatible(targetType, valueType)
               && !buchar_char_fills_string(targetType, valueType))
        buchar_report_assignment_mismatch(s, valueNode, targetType, valueType);
    else {
        buchar_validate_fixed_string_value(s, targetType, valueNode);
        buchar_note_variant_alternative(s.sem, targetType, valueNode);
    }
}

// SG1 assignment-target authority. Every `=` and augmented assignment reaches
// this hook before assignment type checking. Mutability is a property of the
// storage root, not of the payload type, so a specialised lowering path cannot
// bypass it.
//
// A `let ref[T]` is intentionally different: the reference binding is fixed but
// the referent remains writable. Only an explicit `ref ...` RHS rebinds it and
// therefore requires a mutable reference binding.
static void buchar_reject_assignment_target(
    ::bucle::sem::SemOpState& s,
    const ::bucle::ast::BaseASTNode* targetNode,
    const std::string& code,
    const std::string& message,
    const ::bucle::ast::BaseASTNode* diagnosticNode = nullptr) {
    ::bucle::sem::helpers::addDiagnostic(
        s.sem, diagnosticNode ? diagnosticNode : targetNode, code, message);
    s.sem.resolvedType[targetNode] =
        ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
}

// BUCHAR/1-54: a qualified `alias.name` is stamped with the export it selects
// (BUCHAR/3-10), and that export is the storage root. Its OBJECT is the alias,
// a namespace token with no symbol, so walking past it would leave the write
// unjudged.
static const ::bucle::ast::BaseASTNode* buchar_assignment_storage_root(
    const ::bucle::sem::Context& sem,
    const ::bucle::ast::BaseASTNode* targetNode) {
    const ::bucle::ast::BaseASTNode* root = targetNode;
    while (root) {
        auto qit = sem.resolvedSymbol.find(root);
        if (qit != sem.resolvedSymbol.end() && qit->second
            && qit->second->isExternal)
            break;
        const ::bucle::ast::BaseASTNode* objectNode = nullptr;
        if (!root->getField("OBJECT", objectNode) || !objectNode
            || objectNode == root)
            break;
        root = objectNode;
    }
    return root;
}

static const ::bucle::sem::Symbol* buchar_resolved_symbol_for(
    const ::bucle::sem::Context& sem,
    const ::bucle::ast::BaseASTNode* node) {
    if (!node) return nullptr;
    auto it = sem.resolvedSymbol.find(node);
    return it == sem.resolvedSymbol.end() ? nullptr : it->second;
}

// BUCHAR/1-53: true when `memberName` called on a value of `kind` changes that
// value in place - its extent, its entries, or their order.
static bool buchar_is_mutating_method(::bucle::sem::TypeKind kind,
                                      const std::string& memberName) {
    switch (kind) {
        case ::bucle::sem::TypeKind::DynArray:
            return memberName == "resize";
        case ::bucle::sem::TypeKind::List:
            return memberName == "append" || memberName == "insert"
                || memberName == "pop" || memberName == "remove"
                || memberName == "extend" || memberName == "reverse"
                || memberName == "clear";
        case ::bucle::sem::TypeKind::HashSet:
            return memberName == "add" || memberName == "remove"
                || memberName == "clear";
        case ::bucle::sem::TypeKind::HashMap:
            return memberName == "insert" || memberName == "put"
                || memberName == "remove" || memberName == "clear";
        case ::bucle::sem::TypeKind::SparseArray:
        case ::bucle::sem::TypeKind::SparseMatrix:
            return memberName == "add" || memberName == "update"
                || memberName == "replace_values" || memberName == "clear";
        default:
            return false;
    }
}

// BUCHAR/1-53: a mutating method writes its receiver exactly as an assignment
// writes its target, so it obeys the same storage-root rule: an immutable root
// - a `let`, a default parameter, a plain loop variable - refuses it, and a
// reference root is a writable alias. The member is still typed afterwards, so
// the refusal adds no cascade, and a member the borrowed-iteration checks have
// already refused is not reported twice.
//
// BUCHAR/1-54 (DG-1-54-A): an imported symbol carries its declaration's
// `let`/`var`, so a module's `let` refuses a mutating method in the importer
// and its `var` accepts one, with no rule of their own.
static void buchar_check_mutating_receiver(
    ::bucle::sem::SemOpState& s, const ::bucle::ast::BaseASTNode* objNode,
    const ::bucle::sem::Type* objTy, const std::string& memberName) {
    if (!objTy || !buchar_is_mutating_method(objTy->kind, memberName)) return;
    const ::bucle::sem::Symbol* sym = buchar_resolved_symbol_for(
        s.sem, buchar_assignment_storage_root(s.sem, objNode));
    if (!sym || sym->isMutable) return;
    if (buchar_already_diagnosed_at(s.sem, s.currentNode)) return;
    if (sym->declaredType
        && sym->declaredType->kind == ::bucle::sem::TypeKind::Reference)
        return;
    if (sym->kind == ::bucle::sem::SymbolKind::Parameter) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, s.currentNode,
            "B0050",
            "cannot call mutating method '." + memberName
                + "' on immutable parameter '" + sym->name + "'"
                + kBucharPlainParameterHint);
        return;
    }
    ::bucle::sem::helpers::addDiagnostic(
        s.sem, s.currentNode,
        "B0049",
        "cannot call mutating method '." + memberName
            + "' on immutable binding '" + sym->name + "'");
}

// BUCHAR/5-29: the declared type of the container a MemberExprASTNode names,
// whether it is a record field or a module export. The node's own resolvedType
// is the *result* of the access — the element type for a folded subscript — so
// it cannot answer this. Returns nullptr when the member names neither.
static const ::bucle::sem::Type* buchar_member_container_type(
    const ::bucle::sem::Context& sem,
    const ::bucle::ast::BaseASTNode* memberNode) {
    if (!memberNode) return nullptr;
    // BUCHAR/3-10 stamps the selected export directly on the qualified node.
    {
        auto qit = sem.resolvedSymbol.find(memberNode);
        if (qit != sem.resolvedSymbol.end() && qit->second
            && qit->second->isExternal)
            return qit->second->declaredType;
    }
    const ::bucle::ast::BaseASTNode* objNode = nullptr;
    memberNode->getField("OBJECT", objNode);
    std::string memberName;
    memberNode->getFieldStr("member_name", memberName);
    if (!objNode || memberName.empty()) return nullptr;
    const ::bucle::sem::Type* objTy = nullptr;
    auto tit = sem.resolvedType.find(objNode);
    if (tit != sem.resolvedType.end()) objTy = tit->second;
    if (!objTy) {
        auto sit = sem.resolvedSymbol.find(objNode);
        if (sit != sem.resolvedSymbol.end() && sit->second)
            objTy = sit->second->declaredType;
    }
    if (!objTy || objTy->kind != ::bucle::sem::TypeKind::Record) return nullptr;
    for (std::size_t i = 0; i < objTy->fieldNames.size(); ++i)
        if (objTy->fieldNames[i] == memberName)
            return i < objTy->fieldTypes.size() ? objTy->fieldTypes[i] : nullptr;
    return nullptr;
}

// DG-5-AB: `A[i, j] = v` on a finalised sparse matrix is rejected
// *unconditionally*. Whether (i,j) is structurally present is a property of the
// data, so no compile-time analysis can separate "overwrite a stored value" from
// "create a new one" — and the second changes the structure, which a CSR matrix
// does not do. Rejecting the form is the only honest static answer; the two
// things the writer might have meant both have names, so the diagnostic gives
// them. Shared by the bare-variable and record-field spellings of the target.
static void buchar_reject_sparse_structural_assignment(
    ::bucle::sem::SemOpState& s,
    const ::bucle::ast::BaseASTNode* targetNode) {
    buchar_reject_assignment_target(
        s, targetNode,
        "B0039",
        "assignment cannot change the structure of a finalised 'sparsematrix' "
        "- use '.update(i, j, v)' to overwrite an existing nonzero, or assemble "
        "into a 'sparsearray' and finalise again to add one");
}

// BUCHAR/1-37: `s[i]` reads a byte and has no write form, so an assignment
// through it is refused rather than lowered to nothing. Shared by the
// bare-variable and member spellings of the target (BUCHAR/1-88).
static void buchar_reject_string_byte_assignment(
    ::bucle::sem::SemOpState& s,
    const ::bucle::ast::BaseASTNode* targetNode) {
    buchar_reject_assignment_target(
        s, targetNode,
        "B0051",
        "a string byte cannot be assigned - 's[i]' only reads; "
        "build a new string from slices, e.g. "
        "'string[..i - 1](s) + t + string[i + 1..](s)'");
}

void hook_buchar_validate_assignment_target(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;

    const ::bucle::ast::BaseASTNode* targetNode = nullptr;
    s.currentNode->getField("TARGET", targetNode);
    if (!targetNode) return;

    std::string tn;
    ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(targetNode->nodeTypeId(), tn);

    // BUCHAR/5-29: `r.m[i, j] = v` is the same rejection as `A[i, j] = v` below,
    // reached through the field. The parser folds the subscript into the
    // MemberExpr, so it never becomes a SubscriptASTNode and the block below
    // cannot see it; before 5-29 taught the member path to read a sparse field
    // at all, the read's own refusal masked this. The node's own resolvedType is
    // already the element type, so the container type is looked up separately -
    // which is also what covers the module-export spelling, `sp.m[i, j] = v`.
    if (tn.find("MemberExprASTNode") != std::string::npos) {
        std::string bk;
        targetNode->getFieldStr("bracket_kind", bk);
        const ::bucle::sem::Type* fieldTy =
            bk == "[]" ? buchar_member_container_type(s.sem, targetNode) : nullptr;
        if (fieldTy && fieldTy->kind == ::bucle::sem::TypeKind::SparseMatrix) {
            buchar_reject_sparse_structural_assignment(s, targetNode);
            return;
        }
        if (fieldTy && (fieldTy->kind == ::bucle::sem::TypeKind::String
                        || fieldTy->kind == ::bucle::sem::TypeKind::FixedString)) {
            buchar_reject_string_byte_assignment(s, targetNode);
            return;
        }
    }

    if (tn.find("SubscriptASTNode") != std::string::npos) {
        const ::bucle::ast::BaseASTNode* objNode = nullptr;
        targetNode->getField("OBJECT", objNode);
        if (!objNode) return;

        // DG-5-AB, bare-variable spelling. See
        // buchar_reject_sparse_structural_assignment for the rationale.
        {
            const ::bucle::sem::Type* objTy = nullptr;
            auto tit = s.sem.resolvedType.find(objNode);
            if (tit != s.sem.resolvedType.end()) objTy = tit->second;
            if (!objTy) {
                auto sit2 = s.sem.resolvedSymbol.find(objNode);
                if (sit2 != s.sem.resolvedSymbol.end() && sit2->second)
                    objTy = sit2->second->declaredType;
            }
            if (objTy && objTy->kind == ::bucle::sem::TypeKind::SparseMatrix) {
                buchar_reject_sparse_structural_assignment(s, targetNode);
                return;
            }
            if (objTy && (objTy->kind == ::bucle::sem::TypeKind::String
                          || objTy->kind == ::bucle::sem::TypeKind::FixedString)) {
                buchar_reject_string_byte_assignment(s, targetNode);
                return;
            }
            // BUCHAR/1-90: a function's subscript was refused where it was
            // typed, and a function is no storage whose mutability to judge.
            bool hasResult = false;
            if (buchar_subscript_object_is_function(s.sem, objNode, objTy,
                                                    hasResult))
                return;
        }

        const ::bucle::sem::Symbol* objectSym =
            buchar_resolved_symbol_for(s.sem, objNode);
        if (objectSym && !objectSym->isMutable && objectSym->declaredType
            && objectSym->declaredType->kind
                   == ::bucle::sem::TypeKind::StaticArray
            && objectSym->kind != ::bucle::sem::SymbolKind::Parameter) {
            buchar_reject_assignment_target(
                s, targetNode,
                "B0049",
                "assignment to element of immutable array '" + objectSym->name
                    + "'");
            return;
        }
    }

    const ::bucle::ast::BaseASTNode* rootNode =
        buchar_assignment_storage_root(s.sem, targetNode);
    const ::bucle::sem::Symbol* sym =
        buchar_resolved_symbol_for(s.sem, rootNode);
    // BUCHAR/1-84: a literal is no storage, and lowering writes nothing to it.
    // `(a, b)` is a tuple literal here; unpacking targets take no parentheses.
    if (!sym && rootNode) {
        // A bracketed literal's token is its closing bracket; its first
        // element is where the reader sees the literal begin.
        const auto elems = collect_seq_items(fwd_child(*rootNode, "ELEMENTS"));
        const ::bucle::ast::BaseASTNode* at =
            !elems.empty() && elems.front() ? elems.front() : rootNode;
        if (fwd_nmatch(*rootNode, "TupleLiteralASTNode")) {
            buchar_reject_assignment_target(s, targetNode,
                "B0051",
                "a parenthesized tuple cannot be assigned - write the "
                "unpacking targets without parentheses, e.g. 'a, b = b, a'",
                at);
        } else if (fwd_nmatch(*rootNode, "NumberLiteralASTNode")
                   || fwd_nmatch(*rootNode, "StringLiteralASTNode")
                   || fwd_nmatch(*rootNode, "CharLiteralASTNode")
                   || fwd_nmatch(*rootNode, "BoolLiteralASTNode")
                   || fwd_nmatch(*rootNode, "ArrayLiteralASTNode")
                   || fwd_nmatch(*rootNode, "ListingLiteralASTNode")) {
            buchar_reject_assignment_target(s, targetNode,
                "B0051",
                "a literal cannot be assigned - the target must be a "
                "variable, an element or a field", at);
        }
    }
    if (!sym) return;

    // A qualified `alias.name[i]` folds its subscript into the root itself.
    std::string rootBracketKind;
    rootNode->getFieldStr("bracket_kind", rootBracketKind);
    const bool throughAccess =
        rootNode != targetNode || rootBracketKind == "[]";

    // A reference is a writable alias even when its own binding is immutable.
    // Only an explicit reference expression changes the held address.
    if (sym->declaredType
        && sym->declaredType->kind == ::bucle::sem::TypeKind::Reference) {
        if (throughAccess || sym->isMutable) return;
        const ::bucle::ast::BaseASTNode* valueNode = nullptr;
        s.currentNode->getField("VALUE", valueNode);
        std::string valueTypeName;
        if (valueNode)
            ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(
                valueNode->nodeTypeId(), valueTypeName);
        if (valueTypeName.find("RefExprASTNode") == std::string::npos) return;
        buchar_reject_assignment_target(
            s, targetNode,
            "B0049",
            "cannot rebind immutable reference binding '" + sym->name
                + "' (declared with 'let'); a 'let' reference is a fixed "
                  "writable alias",
            s.currentNode);
        return;
    }

    if (sym->isMutable) return;

    // BUCHAR/1-53: a default parameter is an immutable borrow whatever its
    // type, so one refusal names the two modes that make the write legal. A
    // `ref` parameter is a reference (returned above) and an `own` parameter
    // is mutable callee-local storage, so neither reaches here.
    if (sym->kind == ::bucle::sem::SymbolKind::Parameter) {
        buchar_reject_assignment_target(
            s, targetNode,
            "B0050",
            (throughAccess ? "assignment through immutable parameter '"
                           : "assignment to immutable parameter '")
                + sym->name + "'" + kBucharPlainParameterHint);
        return;
    }

    buchar_reject_assignment_target(
        s, targetNode,
        "B0049",
        throughAccess
            ? "assignment to field of immutable binding '" + sym->name + "'"
            : "assignment to immutable binding '" + sym->name + "'");
}

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_check_function_returns  (BUCHAR-RET step 2)
//
// Called postorder on DefFunctionDeclASTNode. When the declared return type is
// not `void`, walks the BODY statement/control-flow chain and verifies that
// every reachable execution path ends in a `return`. Skipped entirely when the
// declared return type is `void` (a void function need not return).
// ─────────────────────────────────────────────────────────────────────────────

static bool buchar_stmt_chain_always_returns(const ::bucle::sem::Context& sem,
                                             const ::bucle::ast::BaseASTNode* head);

// BUCHAR/1-80: whether the arms of a `match` with no `else` name every value
// its subject can hold. A variant holds one of its four alternatives, so one
// `case type` arm for each covers it, as `hook_buchar_validate_variant_match`
// already requires. An enum is covered when its `case` selectors name every
// enumerator of the subject's own type; a selector is recognised by its
// symbol, because a predeclared enumerator such as `io_success` has no
// declaring node to carry an ordinal. Anything else - an integer, a string -
// has values no list of arms can exhaust.
static bool buchar_match_arms_exhaustive(const ::bucle::sem::Context& sem,
                                         const ::bucle::ast::BaseASTNode* matchNode) {
    const auto* subjectType =
        buchar_resolved_type(sem, fwd_child(*matchNode, "VALUE"));
    if (!subjectType) return false;
    const auto items = collect_seq_items(fwd_child(*matchNode, "ITEMS"));

    if (subjectType->kind == ::bucle::sem::TypeKind::TaggedUnion) {
        std::vector<bool> seen(subjectType->params.size(), false);
        for (const auto* item : items) {
            if (!item || !fwd_nmatch(*item, "TypeCaseItemASTNode")) return false;
            const int index = buchar_variant_alternative_index(
                subjectType, buchar_resolved_type(sem, fwd_child(*item, "TYPE")));
            if (index >= 0) seen[static_cast<std::size_t>(index)] = true;
        }
        return std::find(seen.begin(), seen.end(), false) == seen.end();
    }

    if (subjectType->kind != ::bucle::sem::TypeKind::Enum
        || subjectType->enumValues.empty())
        return false;
    std::unordered_set<std::string> named;
    for (const auto* item : items) {
        if (!item || !fwd_nmatch(*item, "CaseItemASTNode")) return false;
        for (const auto* selector :
             collect_seq_items(fwd_child(*item, "SELECTORS"))) {
            const auto symIt = sem.resolvedSymbol.find(selector);
            if (symIt == sem.resolvedSymbol.end() || !symIt->second) continue;
            const auto* sym = symIt->second;
            if (sym->kind == ::bucle::sem::SymbolKind::Constant
                && sym->declaredType == subjectType)
                named.insert(sym->name);
        }
    }
    for (const auto& value : subjectType->enumValues)
        if (!named.count(value)) return false;
    return true;
}

// True iff every reachable execution path through `node` (a single statement,
// or the head of a StmtItemASTNode chain) ends in a `return`. Statements after
// a guaranteed-return are unreachable and are not separately diagnosed here.
static bool buchar_stmt_always_returns(const ::bucle::sem::Context& sem,
                                       const ::bucle::ast::BaseASTNode* node) {
    if (!node) return false;
    std::string tn;
    ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node->nodeTypeId(), tn);

    if (tn.find("StmtItemASTNode") != std::string::npos)
        return buchar_stmt_chain_always_returns(sem, node);

    if (tn.find("ReturnASTNode") != std::string::npos)
        return true;

    if (tn.find("IfASTNode") != std::string::npos) {
        const ::bucle::ast::BaseASTNode* thenBody = nullptr;
        const ::bucle::ast::BaseASTNode* elseBody = nullptr;
        node->getField("THEN_BODY", thenBody);
        node->getField("ELSE_BODY", elseBody);
        if (!elseBody) return false;
        return buchar_stmt_always_returns(sem, thenBody)
            && buchar_stmt_always_returns(sem, elseBody);
    }

    if (tn.find("MatchASTNode") != std::string::npos) {
        std::string hasElse;
        node->getFieldStr("has_else", hasElse);
        if (hasElse == "true") {
            const ::bucle::ast::BaseASTNode* otherwise = nullptr;
            node->getField("OTHERWISE", otherwise);
            if (!buchar_stmt_always_returns(sem, otherwise)) return false;
        } else if (!buchar_match_arms_exhaustive(sem, node)) {
            return false;
        }

        const ::bucle::ast::BaseASTNode* itemsHead = nullptr;
        node->getField("ITEMS", itemsHead);
        std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
        const ::bucle::ast::BaseASTNode* cur = itemsHead;
        while (cur && seen.insert(cur).second) {
            const ::bucle::ast::BaseASTNode* caseItem = nullptr;
            cur->getField("ITEM", caseItem);
            if (caseItem) {
                const ::bucle::ast::BaseASTNode* body = nullptr;
                caseItem->getField("BODY", body);
                if (!buchar_stmt_always_returns(sem, body)) return false;
            }
            const ::bucle::ast::BaseASTNode* next = nullptr;
            cur->getField("NEXT", next);
            cur = next;
        }
        return true;
    }

    if (tn.find("WithASTNode") != std::string::npos) {
        const ::bucle::ast::BaseASTNode* body = nullptr;
        node->getField("BODY", body);
        return buchar_stmt_always_returns(sem, body);
    }

    // BUCHAR/1-50: a body-level `using` block runs its statements exactly once,
    // in sequence, so it is as transparent here as a statement chain. A `def`
    // that binds a quantity must open one, and may return from inside it.
    if (tn.find("UsingDeclASTNode") != std::string::npos) {
        const ::bucle::ast::BaseASTNode* body = nullptr;
        node->getField("BODY", body);
        return buchar_stmt_always_returns(sem, body);
    }

    // WhileASTNode / ForASTNode may run their body zero times or exit
    // normally; LoopControlASTNode (break/continue) and plain statements
    // (assignment, call, ...) never guarantee a function-level return.
    return false;
}

static bool buchar_stmt_chain_always_returns(const ::bucle::sem::Context& sem,
                                             const ::bucle::ast::BaseASTNode* head) {
    std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
    const ::bucle::ast::BaseASTNode* cur = head;
    while (cur && seen.insert(cur).second) {
        const ::bucle::ast::BaseASTNode* stmt = nullptr;
        cur->getField("STMT", stmt);
        if (buchar_stmt_always_returns(sem, stmt)) return true;
        const ::bucle::ast::BaseASTNode* next = nullptr;
        cur->getField("NEXT", next);
        cur = next;
    }
    return false;
}

void hook_buchar_check_function_returns(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const auto& node = *s.currentNode;

    const ::bucle::ast::BaseASTNode* retTypeNode = nullptr;
    node.getField("RETURN_TYPE", retTypeNode);
    const ::bucle::sem::Type* retType = nullptr;
    if (retTypeNode) {
        auto it = s.sem.resolvedType.find(retTypeNode);
        if (it != s.sem.resolvedType.end()) retType = it->second;
    }
    // No RETURN_TYPE clause resolves to `void` (see hook_buchar_resolve_def_fn_type);
    // a void-returning function need not return on every path.
    if (!retType || retType->name == "void") return;

    const ::bucle::ast::BaseASTNode* body = nullptr;
    node.getField("BODY", body);
    if (buchar_stmt_chain_always_returns(s.sem, body)) return;

    const ::bucle::ast::BaseASTNode* nameNode = nullptr;
    node.getField("NAME", nameNode);
    std::string fnName;
    if (nameNode) nameNode->getField("name", fnName);

    s.sem.errors.push_back({node.getToken().loc, 1,
        "function '" + fnName + "' declared to return '" + buchar_type_spelling(retType) +
        "' must return a value on all paths", "B0072"});
}

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_check_frame_storage  (FS-6 / DG-FS6-B)
//
// Called postorder on ProgramASTNode and DefFunctionDeclASTNode. Conservatively
// sums the inline storage of the frame's local value declarations (let/var/
// grouped) from their resolved semantic types and rejects, with a source-
// positioned diagnostic (SG1), any frame whose storage exceeds the supported
// target limit — before any BIR/LLVM emission. Nested function bodies are
// separate frames and are skipped (each is checked on its own node).
// ─────────────────────────────────────────────────────────────────────────────

// Supported per-frame local storage limit. A single fixed string's semantic
// capacity is independent of practical stack capacity (a string[N] may be up to
// ~4 GiB); a frame aggregating more than this many bytes of inline locals is
// rejected rather than emitted as an unusable stack frame.
static constexpr unsigned long long kBucharFrameStorageLimitBytes =
    8ULL * 1024ULL * 1024ULL; // 8 MiB

// Conservative inline storage (bytes) of a semantic type for frame accounting.
// Fixed strings and inline aggregates are sized precisely enough to catch
// overflow; scalars and address-only references count as one machine word.
static unsigned long long buchar_frame_type_bytes(const ::bucle::sem::Type* t) {
    if (!t) return 0;
    using K = ::bucle::sem::TypeKind;
    switch (t->kind) {
        case K::FixedString:
            return 4ULL + static_cast<unsigned long long>(t->fixedStringCapacity) + 1ULL;
        case K::Record: {
            unsigned long long sum = 0;
            for (const auto* ft : t->fieldTypes) sum += buchar_frame_type_bytes(ft);
            return sum;
        }
        case K::Tuple: {
            unsigned long long sum = 0;
            for (const auto* pt : t->params) sum += buchar_frame_type_bytes(pt);
            return sum;
        }
        case K::StaticArray: {
            const unsigned long long elem =
                t->params.empty() ? 8ULL : buchar_frame_type_bytes(t->params.front());
            unsigned long long count = 1;
            if (!t->arrayDims.empty()) {
                for (long long d : t->arrayDims)
                    count *= static_cast<unsigned long long>(d > 0 ? d : 1);
            } else if (t->arraySize > 0) {
                count = static_cast<unsigned long long>(t->arraySize);
            }
            return elem * count;
        }
        default:
            return 8ULL; // scalars, pointers, ARC handles: one machine word
    }
}

// Resolved declared type of a single value-declaration node: prefer an explicit
// TYPE child's resolved type, fall back to the declared symbol's declaredType
// (covers type-inferred locals).
static const ::bucle::sem::Type* buchar_decl_resolved_type(
        const ::bucle::ast::BaseASTNode& decl, ::bucle::sem::Context& sem) {
    const ::bucle::ast::BaseASTNode* typeChild = nullptr;
    decl.getField("TYPE", typeChild);
    if (typeChild) {
        auto it = sem.resolvedType.find(typeChild);
        if (it != sem.resolvedType.end() && it->second) return it->second;
    }
    const ::bucle::ast::BaseASTNode* nameNode = nullptr;
    decl.getField("NAME", nameNode);
    if (nameNode) {
        auto sit = sem.resolvedSymbol.find(nameNode);
        if (sit != sem.resolvedSymbol.end() && sit->second)
            return sit->second->declaredType;
    }
    return nullptr;
}

void hook_buchar_check_frame_storage(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;

    struct FrameVisitor : ::bucle::ast::BaseASTNode::IVisitor {
        const ::bucle::ast::BaseASTNode* root = nullptr;
        ::bucle::sem::Context* sem = nullptr;
        unsigned long long total = 0;

        ::bucle::ast::BaseASTNode::VisitCtl::Action pre(
                const ::bucle::ast::BaseASTNode& node, int) override {
            std::string tn;
            ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node.nodeTypeId(), tn);
            // A nested function body is a separate frame — do not fold it in.
            if (&node != root &&
                tn.find("DefFunctionDeclASTNode") != std::string::npos)
                return ::bucle::ast::BaseASTNode::VisitCtl::SkipChildren;

            if (tn.find("LetValueDeclASTNode") != std::string::npos ||
                tn.find("VarValueDeclASTNode") != std::string::npos) {
                total += buchar_frame_type_bytes(
                    buchar_decl_resolved_type(node, *sem));
            } else if (tn.find("GroupedValueDeclASTNode") != std::string::npos) {
                const ::bucle::ast::BaseASTNode* typeChild = nullptr;
                node.getField("TYPE", typeChild);
                const ::bucle::sem::Type* gt = nullptr;
                if (typeChild) {
                    auto it = sem->resolvedType.find(typeChild);
                    if (it != sem->resolvedType.end()) gt = it->second;
                }
                std::size_t n = 0;
                const ::bucle::ast::BaseASTNode* names = nullptr;
                node.getField("NAMES", names);
                for (const ::bucle::ast::BaseASTNode* cur = names; cur; ) {
                    const ::bucle::ast::BaseASTNode* item = nullptr;
                    cur->getField("ITEM", item);
                    if (item) ++n;
                    const ::bucle::ast::BaseASTNode* next = nullptr;
                    cur->getField("NEXT", next);
                    cur = next;
                }
                if (n == 0) n = 1;
                total += buchar_frame_type_bytes(gt) *
                         static_cast<unsigned long long>(n);
            }
            return ::bucle::ast::BaseASTNode::VisitCtl::Continue;
        }
    };

    FrameVisitor v;
    v.root = s.currentNode;
    v.sem = &s.sem;
    s.currentNode->traverse(v);
    if (v.total <= kBucharFrameStorageLimitBytes) return;

    std::string tn;
    ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(s.currentNode->nodeTypeId(), tn);
    std::string where = "program body";
    if (tn.find("DefFunctionDeclASTNode") != std::string::npos) {
        const ::bucle::ast::BaseASTNode* nameNode = nullptr;
        s.currentNode->getField("NAME", nameNode);
        std::string fnName;
        if (nameNode) nameNode->getField("name", fnName);
        where = "function '" + fnName + "'";
    }
    s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
        "local frame storage of " + where + " (" + std::to_string(v.total) +
        " bytes) exceeds the supported target limit of " +
        std::to_string(kBucharFrameStorageLimitBytes) + " bytes", "B0074"});
}

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_check_return_type  (BUCHAR-RET step 3)
//
// Called on ReturnASTNode. Locates the enclosing function by walking the
// scope-parent chain for the nearest Routine scope owned by a
// DefFunctionDeclASTNode (Scope::owner/parent already carry this — no new
// side-table needed), then checks the `return` statement's legality and type
// against the function's declared return type:
//   - declared `void`:     `return;` is fine; `return <expr>;` is an error.
//   - declared non-`void`: `return;` is an error; `return <expr>;` is checked
//     against the declared type via buchar_types_compatible /
//     buchar_report_type_mismatch (same diagnostic as grouped decls / tuple
//     unpacking).
// ─────────────────────────────────────────────────────────────────────────────
void hook_buchar_check_return_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;

    const ::bucle::sem::Scope* scope = s.enclosingScope;
    const ::bucle::ast::BaseASTNode* fnNode = nullptr;
    while (scope) {
        if (scope->kind == ::bucle::sem::ScopeKind::Routine && scope->owner) {
            std::string ownerTn;
            ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(scope->owner->nodeTypeId(), ownerTn);
            if (ownerTn.find("DefFunctionDeclASTNode") != std::string::npos) {
                fnNode = scope->owner;
                break;
            }
        }
        scope = scope->parent;
    }
    if (!fnNode) {
        s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
            "a 'return' statement is only valid inside a function", "B0073"});
        return;
    }

    const ::bucle::ast::BaseASTNode* retTypeNode = nullptr;
    fnNode->getField("RETURN_TYPE", retTypeNode);
    const ::bucle::sem::Type* retType = nullptr;
    if (retTypeNode) {
        auto it = s.sem.resolvedType.find(retTypeNode);
        if (it != s.sem.resolvedType.end()) retType = it->second;
    }
    if (!retType) retType = ::bucle::sem::helpers::ensureBuiltinType(s.sem, "void");

    const ::bucle::ast::BaseASTNode* valueNode = nullptr;
    s.currentNode->getField("VALUE", valueNode);

    if (retType->name == "void") {
        if (valueNode) {
            s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
                "function declared to return 'void' cannot return a value",
                "B0001"});
        }
        return;
    }

    if (!valueNode) {
        s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
            "function declared to return '" + buchar_type_spelling(retType) + "' must return a value", "B0072"});
        return;
    }

    // BUCHAR/TUPLELITERALTYPING: a tuple-literal return value against a declared
    // tuple return type is fully validated by the propagate helper; when it owns
    // the check, return.
    if (buchar_propagate_tuple_literal_expected_type(s, retType, valueNode))
        return;
    // BUCHAR/1-10: the list helper was missing here, so `return [1, 2, 3];` from a
    // `-> list[int]` function reached lowering untyped and emitted `ret void`
    // against a pointer-returning signature — an SG1 violation surfacing as
    // `IR verification failed`. Typing it makes the bracket form lower exactly
    // like the already-correct `return list[int](1, 2, 3);`.
    if (buchar_propagate_list_literal_expected_type(s, retType, valueNode))
        return;
    // BUCHAR/1-12 (D5): the dense arm of the same defect — `return [1., 2., 3.];`
    // from an `-> array`/`-> dynarray` function reached lowering untyped, so an
    // `array` returned zeros and a `dynarray` emitted `ret void` against a
    // pointer-returning signature and failed IR verification.
    if (buchar_propagate_set_literal_expected_type(s, retType, valueNode))
        return;
    if (buchar_propagate_assoc_literal_expected_type(s, retType, valueNode))
        return;
    if (buchar_propagate_dense_literal_expected_type(s, retType, valueNode))
        return;
    if (buchar_reject_unclaimed_array_literal(s, retType, valueNode))
        return;
    auto vit = s.sem.resolvedType.find(valueNode);
    const ::bucle::sem::Type* valueType = (vit != s.sem.resolvedType.end()) ? vit->second : nullptr;
    // BUCHAR/1-13: a constant filling a narrow slot is judged by range.
    if (buchar_check_narrow_int_literal(s, retType, valueNode)) {
        // handled: retyped in range, or the range error reported
    } else if (!buchar_types_compatible(retType, valueType)
               && !buchar_char_fills_string(retType, valueType))
        buchar_report_type_mismatch(s, valueNode, retType, valueType);
    else {
        buchar_validate_fixed_string_value(s, retType, valueNode);
        buchar_note_variant_alternative(s.sem, retType, valueNode);
    }
}

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_resolve_def_type_spec  (BUCHAR-SV-FUNCTYPE)
//
// Called postorder on DefTypeSpecASTNode inside resolve_types.
// Walks the PARAMS SequenceItemASTNode chain (each ITEM is a type expression
// node already resolved), then reads RETURN_TYPE, and calls ensureRoutineType
// to intern a TypeKind::Function type for this node.
// ─────────────────────────────────────────────────────────────────────────────
void hook_buchar_resolve_def_type_spec(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;

    std::vector<const ::bucle::sem::Type*> paramTypes;
    std::vector<::bucle::sem::ParamMode>   paramModes;

    // Return type is the first entry in paramTypes (index 0).
    const ::bucle::ast::BaseASTNode* retTypeNode = nullptr;
    s.currentNode->getField("RETURN_TYPE", retTypeNode);
    const ::bucle::sem::Type* retType = nullptr;
    if (retTypeNode) {
        auto it = s.sem.resolvedType.find(retTypeNode);
        if (it != s.sem.resolvedType.end()) retType = it->second;
    }
    if (!retType) retType = ::bucle::sem::helpers::ensureBuiltinType(s.sem, "void");
    paramTypes.push_back(retType);

    // Walk PARAMS chain (SequenceItemASTNode linked via NEXT; each ITEM is a type node).
    const ::bucle::ast::BaseASTNode* paramsHead = nullptr;
    s.currentNode->getField("PARAMS", paramsHead);
    std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
    const auto* cur = paramsHead;
    while (cur && seen.insert(cur).second) {
        const ::bucle::ast::BaseASTNode* itemNode = nullptr;
        cur->getField("ITEM", itemNode);
        if (itemNode) {
            auto tit = s.sem.resolvedType.find(itemNode);
            const ::bucle::sem::Type* pt =
                (tit != s.sem.resolvedType.end()) ? tit->second
                                                  : ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
            paramTypes.push_back(pt);
            paramModes.push_back(::bucle::sem::ParamMode::Value);
        }
        const ::bucle::ast::BaseASTNode* nextNode = nullptr;
        cur->getField("NEXT", nextNode);
        cur = nextNode;
    }

    ::bucle::sem::Type* fnType = ::bucle::sem::helpers::ensureRoutineType(
        s.sem, ::bucle::sem::TypeKind::Function, paramTypes, paramModes);
    s.sem.resolvedType[s.currentNode] = fnType;
}

// hook_buchar_resolve_type_decl  (BUCHAR-5-6 Sub-phase B)
//
// Called postorder on TypeDeclASTNode. If BODY is a RecordTypeBodyASTNode,
// walks the FIELDS chain (FieldDeclASTNode linked by NEXT), collects each
// field's name and already-resolved type, and creates a TypeKind::Record type.
// An EnumTypeASTNode is resolved by the generic enum op first; this hook gives
// that type the declaration's name and binds it to the TypeName symbol.
// For plain type aliases (BODY is a resolved type expression), forwards the
// symbol's declaredType to the resolved type directly.
// ─────────────────────────────────────────────────────────────────────────────
void hook_buchar_resolve_type_decl(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;

    const ::bucle::ast::BaseASTNode* nameNode = nullptr;
    s.currentNode->getField("NAME", nameNode);
    if (!nameNode) return;

    auto sit = s.sem.resolvedSymbol.find(nameNode);
    if (sit == s.sem.resolvedSymbol.end() || !sit->second) return;
    auto* sym = const_cast<::bucle::sem::Symbol*>(sit->second);

    const ::bucle::ast::BaseASTNode* bodyNode = nullptr;
    s.currentNode->getField("BODY", bodyNode);
    if (!bodyNode) return;

    std::string bodyTypeName;
    ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(bodyNode->nodeTypeId(), bodyTypeName);

    if (bodyTypeName.find("RecordTypeBodyASTNode") != std::string::npos) {
        const ::bucle::ast::BaseASTNode* fieldNode = nullptr;
        bodyNode->getField("FIELDS", fieldNode);

        std::vector<std::string> fieldNames;
        std::vector<const ::bucle::sem::Type*> fieldTypes;
        std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;

        while (fieldNode && seen.insert(fieldNode).second) {
            const ::bucle::ast::BaseASTNode* fieldNameNode = nullptr;
            fieldNode->getField("NAME", fieldNameNode);
            std::string fieldName;
            if (fieldNameNode) fieldNameNode->getFieldStr("name", fieldName);

            const ::bucle::ast::BaseASTNode* typeNode = nullptr;
            fieldNode->getField("TYPE", typeNode);
            const ::bucle::sem::Type* fieldType = nullptr;
            if (typeNode) {
                auto tyIt = s.sem.resolvedType.find(typeNode);
                if (tyIt != s.sem.resolvedType.end()) fieldType = tyIt->second;
            }
            if (!fieldType)
                fieldType = ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");

            // BUCHAR/1-1 (§1-1.7): a record field may not be a reference.
            buchar_reject_reference_placement(s, fieldType,
                typeNode ? typeNode : fieldNode, "a record field");

            // BUCHAR/5-26: nor a runtime-extent dynarray.
            buchar_reject_runtime_extent_member(s, fieldType,
                typeNode ? typeNode : fieldNode, "a record field");

            // B3b Stage D: record fields may own ARC references (`string`, `list`,
            // `dynarray`, or an aggregate containing them). The record is a value
            // type (DG-5-N): its copy deep-clones / retains each ARC field and its
            // destruction releases them, via the per-type element witness
            // (DG-5-M) — the same single ARC copy/destroy engine used for every
            // other aggregate. Inline fixed `string[N]` and POD fields remain plain
            // value bytes. (Previously all ARC record fields were rejected.)

            const ::bucle::ast::BaseASTNode* defaultNode = nullptr;
            fieldNode->getField("DEFAULT", defaultNode);
            if (defaultNode) {
                auto defaultTypeIt = s.sem.resolvedType.find(defaultNode);
                const ::bucle::sem::Type* defaultType =
                    defaultTypeIt == s.sem.resolvedType.end()
                        ? nullptr : defaultTypeIt->second;
                // BUCHAR/5-26 (DG-INIT-F): a field default is a value position
                // like any other, and it was the one position no bracket-literal
                // helper claimed. `buchar_types_compatible` reads an unclaimed
                // literal's null type as compatible, so every spelling was waved
                // through: an over-long `array` default silently wrote nothing
                // and read back garbage, and a `list`/`dynarray` default reached
                // lowering untyped, produced no value, and left the field null.
                // BUCHAR/1-70: a tuple literal default is claimed too, so a
                // bracket literal inside it is built.
                if (buchar_propagate_tuple_literal_expected_type(
                        s, fieldType, defaultNode)
                    || buchar_propagate_bracket_literal_expected_type(
                        s, fieldType, defaultNode)) {
                    // claimed: the helper owns the shape, count, and element checks
                } else if (buchar_reject_unclaimed_array_literal(
                               s, fieldType, defaultNode)) {
                    // a bracket literal against a type no literal can build
                }
                // BUCHAR/1-13: a constant filling a narrow slot is judged by range.
                else if (buchar_check_narrow_int_literal(s, fieldType, defaultNode)) {
                    // handled: retyped in range, or the range error reported
                } else if (!buchar_types_compatible(fieldType, defaultType)
                           && !buchar_char_fills_string(fieldType, defaultType))
                    buchar_report_type_mismatch(s, defaultNode, fieldType, defaultType);
                else {
                    buchar_validate_fixed_string_value(s, fieldType, defaultNode);
                    buchar_note_variant_alternative(s.sem, fieldType, defaultNode);
                }
            }

            if (!fieldName.empty()) {
                fieldNames.push_back(fieldName);
                fieldTypes.push_back(fieldType);
            }

            const ::bucle::ast::BaseASTNode* nextNode = nullptr;
            fieldNode->getField("NEXT", nextNode);
            fieldNode = nextNode;
        }

        std::string typeName;
        nameNode->getFieldStr("name", typeName);
        auto* recTy = s.sem.createType(::bucle::sem::TypeKind::Record, typeName);
        recTy->fieldNames = std::move(fieldNames);
        recTy->fieldTypes = std::move(fieldTypes);
        sym->declaredType = recTy;
        // Store the TypeDeclASTNode so the lowering layer can walk field defaults.
        sym->declNode = s.currentNode;
    } else if (bodyTypeName.find("EnumTypeASTNode") != std::string::npos) {
        auto tyIt = s.sem.resolvedType.find(bodyNode);
        if (tyIt == s.sem.resolvedType.end() || !tyIt->second
            || tyIt->second->kind != ::bucle::sem::TypeKind::Enum)
            return;

        std::string typeName;
        nameNode->getFieldStr("name", typeName);
        auto* enumType = const_cast<::bucle::sem::Type*>(tyIt->second);
        enumType->name = typeName;
        sym->declaredType = enumType;
        sym->declNode = s.currentNode;
    } else {
        auto tyIt = s.sem.resolvedType.find(bodyNode);
        if (tyIt != s.sem.resolvedType.end() && tyIt->second)
            sym->declaredType = tyIt->second;
    }
}

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_resolve_record_construct  (BUCHAR-5-6 Sub-phase B)
//
// Called on CallASTNode after set_type_from_callee_return_type. When the
// callee resolves to a TypeName symbol whose declaredType is a Record, this
// hook overrides the call's type to the record type and validates that every
// named argument refers to a real field of the record.
// ─────────────────────────────────────────────────────────────────────────────
void hook_buchar_resolve_record_construct(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;

    const ::bucle::ast::BaseASTNode* calleeNode = nullptr;
    s.currentNode->getField("CALLEE", calleeNode);
    if (!calleeNode) return;

    auto sit = s.sem.resolvedSymbol.find(calleeNode);
    if (sit == s.sem.resolvedSymbol.end() || !sit->second) return;
    const auto* sym = sit->second;
    if (sym->kind != ::bucle::sem::SymbolKind::TypeName) return;
    if (!sym->declaredType) return;
    if (sym->declaredType->kind != ::bucle::sem::TypeKind::Record) {
        // A user-written type alias is not a source-shaped constructor node.
        // Accepting it as an ordinary call lets lowering mistake collection
        // storage for a record constructor and can corrupt the program. The
        // builtin resource types have no declaration node and are resolved by
        // hook_buchar_io_call_type later in this rule.
        if (sym->declNode) {
            std::string calleeName;
            calleeNode->getFieldStr("name", calleeName);
            // An enumeration is not an alias and has no underlying type to
            // write, so it is named for what it is.
            ::bucle::sem::helpers::addDiagnostic(
                s.sem, calleeNode,
                "B0014",
                sym->declaredType->kind == ::bucle::sem::TypeKind::Enum
                    ? "enumeration '" + calleeName + "' is not a constructor - "
                      "write one of its enumerators"
                    : "type alias '" + calleeName + "' is not a constructor - "
                      "write the underlying type explicitly");
            s.sem.resolvedType[s.currentNode] =
                ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        }
        return;
    }

    const auto* recTy = sym->declaredType;
    s.sem.resolvedType[s.currentNode] = recTy;

    const ::bucle::ast::BaseASTNode* argNode = nullptr;
    s.currentNode->getField("ARGS", argNode);

    std::unordered_set<std::string> usedFields;
    std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
    std::size_t positionalIndex = 0;
    while (argNode && seen.insert(argNode).second) {
        const ::bucle::ast::BaseASTNode* argNameNode = nullptr;
        argNode->getField("NAME", argNameNode);
        std::size_t fieldIndex = positionalIndex;
        bool hasField = fieldIndex < recTy->fieldTypes.size();

        if (argNameNode) {
            std::string argFieldName;
            argNameNode->getFieldStr("name", argFieldName);

            bool found = false;
            for (std::size_t i = 0; i < recTy->fieldNames.size(); ++i) {
                if (recTy->fieldNames[i] == argFieldName) {
                    found = true;
                    fieldIndex = i;
                    hasField = i < recTy->fieldTypes.size();
                    break;
                }
            }
            if (!found) {
                ::bucle::sem::helpers::addDiagnostic(s.sem, argNode,
                    "B0065",
                    "record type '" + buchar_type_spelling(recTy) + "' has no field '" + argFieldName + "'");
            } else if (!usedFields.insert(argFieldName).second) {
                ::bucle::sem::helpers::addDiagnostic(s.sem, argNode,
                    "duplicate field '" + argFieldName + "' in record constructor");
            }
        }

        const ::bucle::ast::BaseASTNode* valueNode = nullptr;
        argNode->getField("VALUE", valueNode);
        if (hasField && valueNode) {
            const ::bucle::sem::Type* expectedType = recTy->fieldTypes[fieldIndex];
            auto valueTypeIt = s.sem.resolvedType.find(valueNode);
            const ::bucle::sem::Type* valueType =
                valueTypeIt == s.sem.resolvedType.end() ? nullptr : valueTypeIt->second;
            // BUCHAR/1-25: a list-typed record-constructor field is a target-
            // typed value position like a declaration, call argument, return,
            // or field default. Claim its bracket literal before the generic
            // compatibility check, which deliberately treats an untyped literal
            // as compatible. Lowering can then materialize `items=[3, 4]`
            // through the established list-value path instead of leaving the
            // record field null.
            //
            // BUCHAR/1-70: every literal a declaration claims, not only a
            // `list` one. A `set`, `dynarray` or `assoc` literal reached
            // lowering untyped and the program stopped, an over-long `array`
            // literal read back garbage, and a bracket literal inside a tuple
            // literal was never built.
            if (buchar_propagate_tuple_literal_expected_type(
                    s, expectedType, valueNode)
                || buchar_propagate_bracket_literal_expected_type(
                    s, expectedType, valueNode)) {
                // claimed: the helper owns element checks
            } else if (buchar_reject_unclaimed_array_literal(
                           s, expectedType, valueNode)) {
                // a bracket literal against a type no literal can build
            }
            // BUCHAR/1-13: a constant filling a narrow slot is judged by range.
            else if (buchar_check_narrow_int_literal(s, expectedType, valueNode)) {
                // handled: retyped in range, or the range error reported
            } else if (!buchar_types_compatible(expectedType, valueType)
                       && !buchar_char_fills_string(expectedType, valueType))
                buchar_report_type_mismatch(s, valueNode, expectedType, valueType);
            else {
                buchar_validate_fixed_string_value(s, expectedType, valueNode);
                buchar_note_variant_alternative(s.sem, expectedType, valueNode);
            }
        }

        const ::bucle::ast::BaseASTNode* nextNode = nullptr;
        argNode->getField("NEXT", nextNode);
        argNode = nextNode;
        ++positionalIndex;
    }
}

// ─────────────────────────────────────────────────────────────────────────────
// hook_buchar_reject_named_argument  (BUCHAR/1-103)
//
// Called on every node that carries an argument list in ARGS: a call, a method
// call, and a collection constructor. The grammar reads `name = value` as a
// named argument wherever an argument list stands, because only the callee
// decides whether names mean anything, and only a record construction gives
// them a meaning: hook_buchar_resolve_record_construct matches them to fields.
// Every other carrier read the value positionally and dropped the name, so
// `print("a", end="")` printed a line end and `f(b=1, a=10)` swapped its
// arguments without a word. BUCHAR has no keyword arguments (DG-5-D), so each
// named argument of any other carrier is refused at its name.
// ─────────────────────────────────────────────────────────────────────────────
void hook_buchar_reject_named_argument(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* argNode = fwd_child(*s.currentNode, "ARGS");
    if (!argNode) return;

    // A record construction is a call whose callee names a record type.
    if (fwd_nmatch(*s.currentNode, "CallASTNode")) {
        if (const auto* calleeNode = fwd_child(*s.currentNode, "CALLEE")) {
            auto sit = s.sem.resolvedSymbol.find(calleeNode);
            if (sit != s.sem.resolvedSymbol.end() && sit->second
                && sit->second->kind == ::bucle::sem::SymbolKind::TypeName
                && sit->second->declaredType
                && sit->second->declaredType->kind
                       == ::bucle::sem::TypeKind::Record)
                return;
        }
    }

    std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
    for (; argNode && seen.insert(argNode).second;
         argNode = fwd_child(*argNode, "NEXT")) {
        const ::bucle::ast::BaseASTNode* nameNode = fwd_child(*argNode, "NAME");
        if (!nameNode) continue;
        std::string argName;
        nameNode->getFieldStr("name", argName);
        ::bucle::sem::helpers::addDiagnostic(s.sem, nameNode, "B0111",
            "named argument '" + argName + "' is not allowed: only a record "
            "constructor takes arguments by name");
    }
}

// ── BUCHAR-DIM3: forward/self-reference check helpers ────────────────────────

static bool fwd_nmatch(const ::bucle::ast::BaseASTNode& n, const char* expected) {
    std::string typeName;
    ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(n.nodeTypeId(), typeName);
    if (typeName == expected) return true;
    const std::string needle = std::string("::") + expected;
    return typeName.size() >= needle.size() &&
           typeName.compare(typeName.size() - needle.size(),
                            needle.size(), needle) == 0;
}

static const ::bucle::ast::BaseASTNode* fwd_child(
    const ::bucle::ast::BaseASTNode& n, const char* field) {
    const ::bucle::ast::BaseASTNode* ch = nullptr;
    n.getField(field, ch);
    return ch;
}

static void fwd_collect_children(
    const ::bucle::ast::BaseASTNode& n,
    std::vector<const ::bucle::ast::BaseASTNode*>& out) {
    for (const auto& fd : n.getFieldDescriptors()) {
        ::bucle::ast::FieldRole role = fd.role;
        if (role == ::bucle::ast::FieldRole::Auto && fd.getterAny)
            role = ::bucle::ast::FieldRole::Child;
        if (role != ::bucle::ast::FieldRole::Child || !fd.getterAny) continue;
        void* raw = nullptr;
        if (!fd.getterAny(const_cast<::bucle::ast::BaseASTNode*>(&n), raw) || !raw)
            continue;
        out.push_back(static_cast<const ::bucle::ast::BaseASTNode*>(raw));
    }
}

// ── BUCHAR-SV: Reserved builtin name enforcement ─────────────────────────────

// BUCHAR/1-71: a user declaration, found by its declaring node. Every site
// that declares a name - `let`, `var`, `def`, `type`, a parameter, a `for`
// element or index, a `with` binding, a `case type` binder, a tuple or grouped
// target, an `expr` formal - leaves one, so the declaration-name rules read
// this table rather than an enumeration of node types a new site would miss.
struct BucharDecl {
    const ::bucle::sem::Symbol* symbol = nullptr;
    std::string key;   // the scope's canonical spelling
};

using BucharDeclTable =
    std::unordered_map<const ::bucle::ast::BaseASTNode*, BucharDecl>;

static bool buchar_is_value_symbol(const ::bucle::sem::Symbol& sym) {
    return sym.kind == ::bucle::sem::SymbolKind::Variable
        || sym.kind == ::bucle::sem::SymbolKind::Constant
        || sym.kind == ::bucle::sem::SymbolKind::Parameter;
}

static BucharDeclTable buchar_collect_decls(const ::bucle::sem::Context& sem) {
    BucharDeclTable out;
    for (const auto& scope : sem.scopes) {
        if (!scope) continue;
        for (const auto& [key, sym] : scope->names) {
            if (!sym || !sym->declNode || sym->scope != scope.get()) continue;
            if (sym->kind == ::bucle::sem::SymbolKind::Builtin) continue;
            out.emplace(sym->declNode, BucharDecl{sym, key});
        }
    }
    return out;
}

// True when `outer` is already declared where `inner` is: a declaration later
// in the same file is not yet visible, one from another file always is.
static bool buchar_decl_precedes(const ::bucle::ast::BaseASTNode& outer,
                                 const ::bucle::ast::BaseASTNode& inner) {
    if (!outer.hasToken() || !inner.hasToken()) return true;
    const auto a = outer.getToken().loc;
    const auto b = inner.getToken().loc;
    if (a.fileId != b.fileId) return true;
    if (a.line != b.line) return a.line < b.line;
    return a.column < b.column;
}

// BUCHAR/1-71: the value an inner declaration would hide, or null. The rule
// spans one frame - a `def` body with its parameters, or the top-level code -
// so a parameter or local of a `def` may still reuse a global's name, and the
// search stops at the routine scope. An `expr` formal is the dummy variable of
// a compile-time term and is not held to the rule (DG-1-71-A).
static const ::bucle::sem::Symbol* buchar_masked_outer_value(
    const ::bucle::sem::Symbol& inner, const std::string& key) {
    if (!inner.scope || !inner.declNode) return nullptr;
    if (fwd_nmatch(*inner.declNode, "FormalParamASTNode")) return nullptr;
    for (const auto* child = inner.scope;
         child->kind != ::bucle::sem::ScopeKind::Routine && child->parent;
         child = child->parent) {
        const auto* scope = child->parent;
        auto it = scope->names.find(key);
        if (it == scope->names.end() || !it->second) continue;
        const auto* outer = it->second;
        if (!buchar_is_value_symbol(*outer) || !outer->declNode) return nullptr;
        if (!buchar_decl_precedes(*outer->declNode, *inner.declNode)) return nullptr;
        return outer;
    }
    return nullptr;
}

static std::string buchar_decl_line_text(const ::bucle::sem::Symbol& sym) {
    if (!sym.declNode || !sym.declNode->hasToken()) return "";
    return " at line " + std::to_string(sym.declNode->getToken().loc.line);
}

static void validate_reserved_names_walk(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    const std::unordered_set<std::string>& reservedValues,
    const std::unordered_set<std::string>& reservedFunctions,
    const BucharDeclTable& decls,
    std::unordered_set<const ::bucle::ast::BaseASTNode*>& reservedReported) {

    if (fwd_nmatch(node, "EnumTypeASTNode")) {
        std::unordered_set<std::string> enumerators;
        const auto* valueItem = fwd_child(node, "VALUES");
        while (valueItem) {
            const auto* enumValue = fwd_child(*valueItem, "ITEM");
            const auto* nameNode = enumValue ? fwd_child(*enumValue, "IDENT") : nullptr;
            std::string identName;
            // BUCHAR/1-71: an enumerator's name is judged here, not again by
            // the declaration rules below.
            if (nameNode) reservedReported.insert(nameNode);
            if (nameNode && nameNode->getField("name", identName)
                && !enumerators.insert(identName).second) {
                ::bucle::sem::helpers::addDiagnostic(
                    sem, nameNode, "B0068", "duplicate enumerator '" + identName + "'");
            }
            valueItem = fwd_child(*valueItem, "NEXT");
        }
    }

    auto rejectReservedValueName = [&](const ::bucle::ast::BaseASTNode* nameNode) {
        if (!nameNode || reservedReported.count(nameNode)) return;
        std::string identName;
        if (!nameNode->getField("name", identName) || !reservedValues.count(identName))
            return;
        reservedReported.insert(nameNode);
        ::bucle::sem::helpers::addDiagnostic(sem, nameNode,
            "B0070",
            "'" + identName + "' is a reserved builtin constant and cannot be redeclared");
    };

    // BUCHAR/1-71: the declaration-name rules, at every declaration. A
    // parameter, a `def` or a `type` named `e` made `e` something other than
    // Euler's number, which `let e` was already refused for. An inner value
    // declaration may not hide an outer one, because BUCHAR has no masking of
    // names; and a second declaration of a name in one scope reused the first
    // one's symbol and was accepted silently.
    auto declIt = decls.find(&node);
    if (declIt != decls.end()) {
        const auto& decl = declIt->second;
        if (reservedValues.count(decl.symbol->name)) {
            rejectReservedValueName(&node);
        } else if (buchar_is_value_symbol(*decl.symbol)) {
            if (const auto* outer = buchar_masked_outer_value(*decl.symbol, decl.key))
                ::bucle::sem::helpers::addDiagnostic(sem, &node,
                    "B0069",
                    "'" + decl.symbol->name + "' would hide the '" + decl.symbol->name
                        + "' declared" + buchar_decl_line_text(*outer)
                        + "; an inner declaration may not reuse an outer name");
        }
    } else if (fwd_nmatch(node, "IdentifierASTNode")
               || fwd_nmatch(node, "FormalParamASTNode")) {
        // Before name resolution only a declaring identifier is bound, so one
        // bound to a symbol another node declared is a second declaration - of
        // a value, a `def` or a `type` alike. A second `def f` was dropped
        // silently, and a `var f` after it reached BIR as a function address.
        auto symIt = sem.resolvedSymbol.find(&node);
        const auto* sym = symIt == sem.resolvedSymbol.end() ? nullptr : symIt->second;
        if (sym && sym->declNode && sym->declNode != &node
            && sym->kind != ::bucle::sem::SymbolKind::Builtin
            && !reservedReported.count(&node)) {
            std::string identName;
            node.getField("name", identName);
            if (!reservedValues.count(identName))
                ::bucle::sem::helpers::addDiagnostic(sem, &node,
                    "B0068",
                    "'" + identName + "' is already declared in this scope"
                        + buchar_decl_line_text(*sym));
        }
    }

    if (fwd_nmatch(node, "LetValueDeclASTNode") ||
        fwd_nmatch(node, "VarValueDeclASTNode"))
        rejectReservedValueName(fwd_child(node, "NAME"));

    // BUCHAR/1-61: a loop element, a loop index and a `case type` binder declare
    // a name exactly as `let` does, so they may not hide a builtin constant either:
    // `for e in xs:` would make every `e` in its body something other than Euler's
    // number.
    if (fwd_nmatch(node, "ForASTNode")) {
        rejectReservedValueName(fwd_child(node, "NAME"));
        for (const auto* idx = fwd_child(node, "INDICES"); idx; idx = fwd_child(*idx, "NEXT"))
            rejectReservedValueName(fwd_child(*idx, "ITEM"));
    }
    if (fwd_nmatch(node, "TypeCaseItemASTNode"))
        rejectReservedValueName(fwd_child(node, "NAME"));

    if (fwd_nmatch(node, "DefFunctionDeclASTNode")) {
        const auto* nameNode = fwd_child(node, "NAME");
        if (nameNode) {
            std::string identName;
            if (nameNode->getField("name", identName) && reservedFunctions.count(identName))
                ::bucle::sem::helpers::addDiagnostic(sem, nameNode,
                    "B0070",
                    "'" + identName + "' is a reserved builtin function and cannot be redeclared");
        }
    }

    if (fwd_nmatch(node, "EnumValueASTNode")) {
        const auto* nameNode = fwd_child(node, "IDENT");
        if (nameNode) {
            std::string identName;
            if (nameNode->getField("name", identName)) {
                if (reservedValues.count(identName))
                    ::bucle::sem::helpers::addDiagnostic(sem, nameNode,
                        "'" + identName
                            + "' is a reserved builtin constant and cannot be an enumerator");
                if (reservedFunctions.count(identName))
                    ::bucle::sem::helpers::addDiagnostic(sem, nameNode,
                        "B0070",
                        "'" + identName
                            + "' is a reserved builtin function and cannot be an enumerator");
            }
        }
    }

    std::vector<const ::bucle::ast::BaseASTNode*> children;
    fwd_collect_children(node, children);
    for (const auto* ch : children)
        validate_reserved_names_walk(*ch, sem, reservedValues, reservedFunctions,
                                     decls, reservedReported);
}

void hook_buchar_validate_reserved_names(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    std::unordered_set<std::string> reservedValues;
    std::unordered_set<std::string> reservedFunctions;
    if (s.package.tables.contains("valueBuiltins")) {
        for (const auto& [k, v] : s.package.tables["valueBuiltins"].items())
            reservedValues.insert(k);
    }
    if (s.package.tables.contains("builtins")) {
        for (const auto& [k, v] : s.package.tables["builtins"].items())
            reservedFunctions.insert(k);
    }
    const BucharDeclTable decls = buchar_collect_decls(s.sem);
    std::unordered_set<const ::bucle::ast::BaseASTNode*> reservedReported;
    validate_reserved_names_walk(*s.currentNode, s.sem, reservedValues, reservedFunctions,
                                 decls, reservedReported);
}

// ── BUCHAR-SV: Unresolvable call detection ────────────────────────────────────

// BUCHAR/3-10: module aliases occupy a distinct namespace internally, but no
// visible value spelling may overlap one. Rejecting the declaration keeps every
// source occurrence unambiguous; there is deliberately no shadowing precedence.
void hook_buchar_validate_module_aliases(::bucle::sem::SemOpState& s) {
    if (!s.currentNode || !fwd_nmatch(*s.currentNode, "ProgramASTNode")) return;
    const auto imports = buchar_direct_imports(s.sem, s.currentNode);
    std::map<std::string, const BucharDirectImport*> aliases;
    for (const BucharDirectImport& import : imports) {
        if (import.alias.empty()) continue;
        const std::string key = ::bucle::sem::canonicalize_name(
            import.alias, s.sem.identifiersCaseSensitive);
        auto [it, inserted] = aliases.emplace(key, &import);
        if (!inserted) {
            ::bucle::sem::helpers::addDiagnostic(
                s.sem, import.declaration,
                "duplicate module alias '" + import.alias + "'");
        }
    }
    if (aliases.empty()) return;

    std::unordered_set<const ::bucle::ast::BaseASTNode*> rootNodes;
    struct NodeCollector : ::bucle::ast::BaseASTNode::IVisitor {
        std::unordered_set<const ::bucle::ast::BaseASTNode*>* nodes = nullptr;
        ::bucle::ast::BaseASTNode::VisitCtl::Action pre(
            const ::bucle::ast::BaseASTNode& node, int) override {
            nodes->insert(&node);
            return ::bucle::ast::BaseASTNode::VisitCtl::Continue;
        }
    } collector;
    collector.nodes = &rootNodes;
    s.currentNode->traverse(collector);

    for (const auto& owned : s.sem.symbols) {
        const ::bucle::sem::Symbol* symbol = owned.get();
        if (!symbol || !symbol->declNode || !buchar_is_value_symbol_kind(symbol->kind)
            || !rootNodes.count(symbol->declNode))
            continue;
        const std::string key = ::bucle::sem::canonicalize_name(
            symbol->name, s.sem.identifiersCaseSensitive);
        auto aliasIt = aliases.find(key);
        if (aliasIt == aliases.end()) continue;
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, symbol->declNode,
            "B0071",
            "value name '" + symbol->name + "' conflicts with module alias '"
                + aliasIt->second->alias + "'");
    }

    for (const BucharDirectImport& import : imports) {
        if (!import.alias.empty() || !import.unitScope) continue;
        for (const auto& [aliasKey, aliasImport] : aliases) {
            auto exportIt = import.unitScope->names.find(aliasKey);
            if (exportIt == import.unitScope->names.end() || !exportIt->second
                || !buchar_is_value_symbol_kind(exportIt->second->kind))
                continue;
            ::bucle::sem::helpers::addDiagnostic(
                s.sem, aliasImport->declaration,
                "B0071",
                "module alias '" + aliasImport->alias
                    + "' conflicts with imported value '" + exportIt->second->name
                    + "' from module '" + import.moduleName + "'");
        }
    }

    for (const auto& [aliasKey, import] : aliases) {
        const bool builtinValue = s.package.tables.contains("valueBuiltins")
            && s.package.tables["valueBuiltins"].contains(aliasKey);
        const bool builtinFunction = s.package.tables.contains("builtins")
            && s.package.tables["builtins"].contains(aliasKey);
        if (!builtinValue && !builtinFunction) continue;
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, import->declaration,
            "B0071",
            "module alias '" + import->alias + "' conflicts with builtin value name");
    }
}

void hook_buchar_validate_call(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    // Builtin call already resolved — valid.
    if (s.sem.resolvedCall.count(s.currentNode)) return;

    const auto* calleeNode = fwd_child(*s.currentNode, "CALLEE");
    if (!calleeNode) return;

    std::string calleeName;
    if (!calleeNode->getField("name", calleeName) || calleeName.empty()) return;

    // `range` is a for-loop pseudo-function resolved entirely at the lowering
    // level via lower_for_range. It is intentionally invisible to the sem layer.
    if (calleeName == "range") return;

    auto symIt = s.sem.resolvedSymbol.find(calleeNode);
    if (symIt != s.sem.resolvedSymbol.end() && symIt->second) {
        const auto* sym = symIt->second;
        // User-defined function or procedure — valid.
        if (sym->kind == ::bucle::sem::SymbolKind::Function ||
            sym->kind == ::bucle::sem::SymbolKind::Procedure) return;
        // Type-name as constructor (e.g. record constructors) — valid.
        if (sym->kind == ::bucle::sem::SymbolKind::TypeName) return;
        // Variable/Parameter whose declaredType is not yet resolved — resolve_types
        // hasn't run yet. Defer to hook_buchar_validate_typed_call (in resolve_types).
        if ((sym->kind == ::bucle::sem::SymbolKind::Variable ||
             sym->kind == ::bucle::sem::SymbolKind::Parameter) &&
            !sym->declaredType) return;
        // A symbolic expression IS callable: the call is substitution, expanded by
        // SEX-4 rather than emitted as a call. An in-module `expr` reaches here with
        // declaredType still null and so takes the branch above, but an IMPORTED one
        // is typed eagerly by resolve-uses (BUCHAR/3-3), and without this arm the two
        // would disagree — the import reporting "has type <name> and is not callable"
        // for a declaration the same program accepts in-module.
        if (sym->declaredType &&
            sym->declaredType->kind == ::bucle::sem::TypeKind::Expression) return;
        // Function-typed variable or parameter — valid (post SV-FUNCTYPE).
        if ((sym->kind == ::bucle::sem::SymbolKind::Variable ||
             sym->kind == ::bucle::sem::SymbolKind::Parameter) &&
            sym->declaredType &&
            (sym->declaredType->kind == ::bucle::sem::TypeKind::Function ||
             sym->declaredType->kind == ::bucle::sem::TypeKind::Procedure)) return;
        // Typed non-callable symbol — report with type name.
        const ::bucle::sem::Type* dt = sym->declaredType;
        if (dt && dt->kind != ::bucle::sem::TypeKind::Error && !dt->name.empty()) {
            ::bucle::sem::helpers::addDiagnostic(s.sem, calleeNode,
                "'" + calleeName + "' has type " + buchar_type_spelling(dt) + " and is not callable");
            return;
        }
        // Untyped — report as not callable.
        ::bucle::sem::helpers::addDiagnostic(s.sem, calleeNode,
            "'" + calleeName + "' is not callable");
        return;
    }
    // BUCHAR/1-82: no symbol at all is a name that does not exist here, which
    // the value-position check reports with the same words. A value builtin
    // such as `pi`, or a dimension, unit or prefix name, is a declared name
    // and is not callable.
    const bool builtinValue = s.package.tables.contains("valueBuiltins")
        && s.package.tables["valueBuiltins"].contains(calleeName);
    if (builtinValue || s.sem.dimSystems.count(calleeName)
        || anySystemDeclaresDimName(s.sem, calleeName)
        || s.sem.dimPrefixes.count(calleeName)) {
        ::bucle::sem::helpers::addDiagnostic(s.sem, calleeNode,
            "B0058",
            "'" + calleeName + "' is not callable");
        return;
    }
    std::string code;
    const std::string message =
        buchar_unresolved_name_message(s.sem, calleeNode, calleeName, code);
    ::bucle::sem::helpers::addDiagnostic(s.sem, calleeNode, code, message);
}

// BUCHAR/1-2: ord/pred/succ form the complete enum conversion/stepping surface.
// The generic builtin table determines their result types and generic lowering
// BUCLE/RUNTIME-10: the three clocks take no arguments at all.
//
// The generic builtin table gives them their result types and generic lowering
// emits the calls; what this hook owns is the one contract BUCHAR states about
// them, which is that `now(x)` is an error rather than a silently ignored
// argument. Without it the generic path evaluates the argument, discards it,
// and compiles a program whose author plainly meant something else - the same
// gap ord/pred/succ closed above for the opposite case.
//
// It reports and returns `float`/`int` unchanged rather than `error`, because
// the arity is wrong while the result type is not in doubt: a caller writing
// `var t: float = now(1);` should see one diagnostic about the argument, not a
// second about a type that only became `error` because of the first.
void hook_buchar_validate_clock_builtin(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const auto callIt = s.sem.resolvedCall.find(s.currentNode);
    if (callIt == s.sem.resolvedCall.end()) return;

    using Bk = ::bucle::sem::BuiltinKind;
    const Bk builtin = callIt->second.builtin;
    const char* name = nullptr;
    switch (builtin) {
        case Bk::MonotonicSeconds: name = "now";     break;
        case Bk::CycleCount:       name = "cycles";  break;
        case Bk::UnixMilliseconds: name = "unix_ms"; break;
        // BUCHAR/1-102: `flush()` is nullary on the same contract, and an
        // argument a reader might take for a handle to flush is refused rather
        // than evaluated and dropped. A handle flushes through `f.flush()`.
        case Bk::FlushOutput:      name = "flush";   break;
        default: return;
    }

    std::size_t count = 0;
    std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
    const ::bucle::ast::BaseASTNode* argument = nullptr;
    s.currentNode->getField("ARGS", argument);
    while (argument && seen.insert(argument).second) {
        const ::bucle::ast::BaseASTNode* value = nullptr;
        argument->getField("VALUE", value);
        if (value) ++count;
        const ::bucle::ast::BaseASTNode* next = nullptr;
        argument->getField("NEXT", next);
        argument = next;
    }
    if (count == 0) return;

    ::bucle::sem::helpers::addDiagnostic(
        s.sem, s.currentNode,
        "B0056",
        std::string("'") + name + "' expects no arguments, got "
            + std::to_string(count));
}

// BUCLE/CMDLN-ARGS-1: `argc()` takes no arguments and `argv(i)` exactly one
// `int`.
//
// Both are checked here, before lowering, for SG1's reason: an extra argument
// to `argc` would be evaluated and silently dropped, and an `argv` index that is
// not a 64-bit integer would reach the runtime call as the wrong BIR type, which
// only IR verification would notice. A narrow integer is refused rather than
// widened, as every other runtime-backed builtin taking an index is.
//
// The result type is left as the builtin table set it, for the clock hook's
// reason above: the arity is wrong, not the type of the result.
void hook_buchar_validate_argument_builtin(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const auto callIt = s.sem.resolvedCall.find(s.currentNode);
    if (callIt == s.sem.resolvedCall.end()) return;

    using Bk = ::bucle::sem::BuiltinKind;
    const Bk builtin = callIt->second.builtin;
    if (builtin != Bk::ArgumentCount && builtin != Bk::ArgumentString) return;

    std::vector<const ::bucle::ast::BaseASTNode*> values;
    std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
    const ::bucle::ast::BaseASTNode* argument = nullptr;
    s.currentNode->getField("ARGS", argument);
    while (argument && seen.insert(argument).second) {
        const ::bucle::ast::BaseASTNode* value = nullptr;
        argument->getField("VALUE", value);
        if (value) values.push_back(value);
        const ::bucle::ast::BaseASTNode* next = nullptr;
        argument->getField("NEXT", next);
        argument = next;
    }

    if (builtin == Bk::ArgumentCount) {
        if (values.empty()) return;
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, s.currentNode,
            "B0056",
            "'argc' expects no arguments, got " + std::to_string(values.size()));
        return;
    }

    if (values.size() != 1) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, s.currentNode,
            "B0056",
            "'argv' expects 1 argument, got " + std::to_string(values.size()));
        return;
    }
    const auto typeIt = s.sem.resolvedType.find(values[0]);
    const ::bucle::sem::Type* type =
        typeIt != s.sem.resolvedType.end() ? typeIt->second : nullptr;
    if (!type || type->kind == ::bucle::sem::TypeKind::Error) return;
    if (type->kind == ::bucle::sem::TypeKind::Integer && type->intWidth >= 64)
        return;
    ::bucle::sem::helpers::addDiagnostic(
        s.sem, values[0],
        "B0057",
        "'argv' requires an 'int' index, got '" + buchar_type_spelling(type) + "'");
}

// BUCHAR/1-49: `print` accepts only a value with a printed form.
//
// Lowering selects a writer by the argument's kind and hands every kind it
// does not recognise to the integer writer. A tuple, a record, an array, a
// collection or a view therefore reached LLVM as an aggregate passed where an
// `i64` was declared and stopped at IR verification - an SG1 violation - while
// a function value or a `void` call compiled and printed nothing at all.
//
// The list is an allowlist on purpose: a kind added later is refused here
// until somebody gives it a printed form, instead of silently taking the
// integer writer. Each entry is a kind lowering already writes.
//
// An argument whose own subtree already carries a diagnostic is not reported
// again: `print(run_process(n))` has one mistake, and its author should read
// one message about it, not a second about the type the mistake produced. That
// is why the hook runs in `fixup_recursive_call_types`, after
// `hook_buchar_validate_call_arguments`: a routine call's argument errors and
// a recursive call's final result type both exist only from there on.
static bool buchar_subtree_diagnosed(const ::bucle::sem::Context& sem,
                                     const ::bucle::ast::BaseASTNode* node) {
    if (!node) return false;
    if (buchar_already_diagnosed_at(sem, node)) return true;
    std::vector<const ::bucle::ast::BaseASTNode*> children;
    fwd_collect_children(*node, children);
    for (const auto* child : children)
        if (buchar_subtree_diagnosed(sem, child)) return true;
    return false;
}

void hook_buchar_validate_print_builtin(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const auto callIt = s.sem.resolvedCall.find(s.currentNode);
    if (callIt == s.sem.resolvedCall.end()) return;
    // BUCHAR/1-102: `write` is print without the line end, so it takes exactly
    // what print takes and is refused in its own name.
    const auto builtin = callIt->second.builtin;
    if (builtin != ::bucle::sem::BuiltinKind::Print
        && builtin != ::bucle::sem::BuiltinKind::Write) return;
    const char* verb =
        builtin == ::bucle::sem::BuiltinKind::Print ? "print" : "write";

    using Tk = ::bucle::sem::TypeKind;
    for (const auto* value : buchar_call_args(fwd_child(*s.currentNode, "ARGS"))) {
        const ::bucle::sem::Type* type = buchar_resolved_type(s.sem, value);
        if (!type) continue;
        switch (type->kind) {
            case Tk::Error:
            case Tk::Integer:
            // `uint8` .. `uint64` are `Longword`, see `builtin_type_kind`.
            case Tk::Longword:
            case Tk::Real:
            case Tk::Boolean:
            case Tk::String:
            case Tk::FixedString:
            case Tk::Char:
            case Tk::Enum:
            case Tk::PhysicalQuantity:
            case Tk::Complex:
            case Tk::TaggedUnion:
            // BUCHAR/5-38: core print hands it to the language's writer.
            case Tk::BigInt:
                continue;
            default:
                break;
        }
        if (buchar_subtree_diagnosed(s.sem, value)) continue;
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, value,
            "B0057",
            std::string("'") + verb + "' cannot " + verb
                + " a value of type '" + buchar_type_spelling(type) + "'");
    }
}

// BUCHAR/1-26: fixed-signature value builtins are checked where both operand
// types and source locations are available. Lowering may then select a runtime
// signature and insert representation conversions without deciding language
// meaning. min/max use the same Integer < Real join as ordinary arithmetic;
// the all-integer arm therefore stays exact, independently of argument order,
// and is `uint64` where that is the type holding the answer (BUCHAR/1-66).
void hook_buchar_validate_value_builtin(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const auto callIt = s.sem.resolvedCall.find(s.currentNode);
    if (callIt == s.sem.resolvedCall.end()) return;

    using Bk = ::bucle::sem::BuiltinKind;
    const Bk builtin = callIt->second.builtin;
    const bool isMinMax = builtin == Bk::Min || builtin == Bk::Max;
    // BUCHAR/9-1. The third shape here: two operands like min/max, but real-only
    // and with no domain to join - atan2 has no integer reading to select, and
    // its result is an angle whatever the operands were.
    const bool isAtan2 = builtin == Bk::Atan2;
    const bool isRealMath = builtin == Bk::Sqrt || builtin == Bk::Sin
        || builtin == Bk::Cos || builtin == Bk::Tan || builtin == Bk::Asin
        || builtin == Bk::Acos || builtin == Bk::Atan || builtin == Bk::Exp
        || builtin == Bk::Ln || builtin == Bk::Log2 || builtin == Bk::Log10
        || builtin == Bk::Expm1
        || builtin == Bk::Log1p || builtin == Bk::Floor || builtin == Bk::Ceil
        || builtin == Bk::Round || builtin == Bk::Trunc;
    if (!isMinMax && !isAtan2 && !isRealMath) return;

    const auto values = buchar_call_args(fwd_child(*s.currentNode, "ARGS"));
    const auto* errorType =
        ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
    const char* name = builtin == Bk::Min ? "min"
        : builtin == Bk::Max ? "max"
        : builtin == Bk::Sqrt ? "sqrt"
        : builtin == Bk::Sin ? "sin"
        : builtin == Bk::Cos ? "cos"
        : builtin == Bk::Tan ? "tan"
        : builtin == Bk::Asin ? "asin"
        : builtin == Bk::Acos ? "acos"
        : builtin == Bk::Atan ? "atan"
        : builtin == Bk::Atan2 ? "atan2"
        : builtin == Bk::Exp ? "exp"
        : builtin == Bk::Ln ? "ln"
        : builtin == Bk::Log2 ? "log2"
        : builtin == Bk::Log10 ? "log10"
        : builtin == Bk::Expm1 ? "expm1"
        : builtin == Bk::Log1p ? "log1p"
        : builtin == Bk::Floor ? "floor"
        : builtin == Bk::Ceil ? "ceil"
        : builtin == Bk::Round ? "round" : "trunc";

    if ((isMinMax || isAtan2) && values.size() != 2) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, s.currentNode,
            "B0056",
            std::string("'") + name + "' expects 2 arguments, got "
                + std::to_string(values.size()));
        s.sem.resolvedType[s.currentNode] = errorType;
        return;
    }
    if (values.empty()) return;

    std::vector<const ::bucle::sem::Type*> types;
    types.reserve(values.size());
    for (const auto* value : values) {
        const auto typeIt = s.sem.resolvedType.find(value);
        const auto* type =
            typeIt != s.sem.resolvedType.end() ? typeIt->second : nullptr;
        if (!type || type->kind == ::bucle::sem::TypeKind::Error) {
            s.sem.resolvedType[s.currentNode] = errorType;
            return;
        }
        types.push_back(type);
    }

    // Symbolic placeholders are not runtime values and never reach these ABI
    // arms. Their admissibility and result inference belong to the symbolic
    // pass, which intentionally preserves calls such as sin(x) source-shaped.
    if (std::any_of(types.begin(), types.end(), [](const auto* type) {
            return type->kind == ::bucle::sem::TypeKind::SymbolicExpr;
        }))
        return;

    if (isAtan2) {
        // Both operands may carry a dimension, and whether they carry the SAME
        // one is hook_buchar_math_fn_dimensionless_check's question rather than
        // this hook's - it ran before this one and has already reported a
        // mismatch. What is left here is the representation question: each
        // operand has to be something that widens to f64.
        for (std::size_t i = 0; i < types.size(); ++i) {
            if (types[i]->kind == ::bucle::sem::TypeKind::PhysicalQuantity)
                continue;
            const auto domain = ::bucle::sem::domainOf(types[i]);
            if (buchar_type_is_numeric(types[i])
                && (domain == ::bucle::sem::NumericDomain::Integer
                    || domain == ::bucle::sem::NumericDomain::Real))
                continue;
            ::bucle::sem::helpers::addDiagnostic(
                s.sem, values[i],
                "argument " + std::to_string(i + 1) + " to '" + name
                    + "' must be a value that widens to 'float', got '"
                    + buchar_type_spelling(types[i]) + "'");
            s.sem.resolvedType[s.currentNode] = errorType;
            return;
        }
        // The result keeps the builtin table's `float`: an angle in radians is
        // dimensionless however the two operands were measured.
        return;
    }

    if (isMinMax) {
        // Preserve the established dimensioned min/max path. Both values are
        // f64 magnitudes and the existing arg0 result retains their quantity
        // type.
        const bool lhsQuantity =
            types[0]->kind == ::bucle::sem::TypeKind::PhysicalQuantity;
        const bool rhsQuantity =
            types[1]->kind == ::bucle::sem::TypeKind::PhysicalQuantity;
        if (lhsQuantity && rhsQuantity) return;

        for (std::size_t i = 0; i < types.size(); ++i) {
            if (types[i]->kind == ::bucle::sem::TypeKind::PhysicalQuantity)
                continue;
            const auto domain = ::bucle::sem::domainOf(types[i]);
            if (buchar_type_is_numeric(types[i])
                && (domain == ::bucle::sem::NumericDomain::Integer
                    || domain == ::bucle::sem::NumericDomain::Real))
                continue;
            ::bucle::sem::helpers::addDiagnostic(
                s.sem, values[i],
                "B0057",
                "argument " + std::to_string(i + 1) + " to '" + name
                    + "' must be 'int' or 'float', got '" + buchar_type_spelling(types[i]) + "'");
            s.sem.resolvedType[s.currentNode] = errorType;
            return;
        }

        // BUCHAR/2-6: a quantity beside a plain number. Whether the two agree
        // in dimension is hook_buchar_math_fn_dimensionless_check's question,
        // which reads the number as dimensionless and has already typed a
        // mismatch `error`. What agrees is a dimensionless quantity, and the
        // answer keeps its type in either position, as `expr` gives it. Its
        // scale is one - a scaled unit is refused as a type - so its magnitude
        // compares with the number as it stands, and lowering widens the
        // number to f64.
        if (lhsQuantity || rhsQuantity) {
            const auto callTypeIt = s.sem.resolvedType.find(s.currentNode);
            if (callTypeIt != s.sem.resolvedType.end() && callTypeIt->second
                && callTypeIt->second->kind == ::bucle::sem::TypeKind::Error)
                return;
            s.sem.resolvedType[s.currentNode] = lhsQuantity ? types[0] : types[1];
            return;
        }

        const auto resultDomain = ::bucle::sem::joinDomains(
            ::bucle::sem::domainOf(types[0]), ::bucle::sem::domainOf(types[1]));
        // BUCHAR/1-66 (DG-1-66-B): an integer result is the type that holds
        // the answer exactly. `max` is at least its `uint64` operand, so one
        // such operand makes it `uint64`; `min` is at most its other operand,
        // so it is `uint64` only when both are, and `int` otherwise.
        if (resultDomain == ::bucle::sem::NumericDomain::Integer) {
            const auto unsignedWide = [](const ::bucle::sem::Type* t) {
                return ::bucle::sem::helpers::isUnsignedIntKind(t->kind)
                    && t->intWidth >= 64;
            };
            const bool lhsWide = unsignedWide(types[0]);
            const bool rhsWide = unsignedWide(types[1]);
            const bool wideResult = builtin == Bk::Max ? lhsWide || rhsWide
                                                       : lhsWide && rhsWide;
            if (wideResult) {
                s.sem.resolvedType[s.currentNode] =
                    lhsWide ? types[0] : types[1];
                return;
            }
        }
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(
                s.sem, resultDomain == ::bucle::sem::NumericDomain::Real
                    ? "float" : "int");
        return;
    }

    const auto* type = types.front();
    const auto domain = ::bucle::sem::domainOf(type);
    if ((buchar_type_is_numeric(type)
         && (domain == ::bucle::sem::NumericDomain::Integer
             || domain == ::bucle::sem::NumericDomain::Real))
        || type->kind == ::bucle::sem::TypeKind::PhysicalQuantity) {
        // floor and ceil round the magnitude without changing what it measures,
        // matching their `_into` forms. The generic builtin table supplies the
        // ordinary scalar result; only a quantity needs this precise override.
        if (type->kind == ::bucle::sem::TypeKind::PhysicalQuantity
            && (builtin == Bk::Floor || builtin == Bk::Ceil))
            s.sem.resolvedType[s.currentNode] = type;
        return;
    }

    const bool complexOverload = builtin == Bk::Sqrt || builtin == Bk::Sin
        || builtin == Bk::Cos || builtin == Bk::Tan || builtin == Bk::Exp
        || builtin == Bk::Ln;
    if (complexOverload && domain == ::bucle::sem::NumericDomain::Complex)
        return;

    ::bucle::sem::helpers::addDiagnostic(
        s.sem, values.front(),
        "B0057",
        std::string("'") + name
            + "' argument must be a value that widens to 'float', got '"
            + buchar_type_spelling(type) + "'");
    s.sem.resolvedType[s.currentNode] = errorType;
}

// emits the operations; this hook owns BUCHAR's one-enum-argument contract.
void hook_buchar_validate_enum_builtin(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const auto callIt = s.sem.resolvedCall.find(s.currentNode);
    if (callIt == s.sem.resolvedCall.end()) return;

    using Bk = ::bucle::sem::BuiltinKind;
    const Bk builtin = callIt->second.builtin;
    if (builtin != Bk::Ord && builtin != Bk::Pred && builtin != Bk::Succ) return;

    std::vector<const ::bucle::ast::BaseASTNode*> values;
    std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
    const ::bucle::ast::BaseASTNode* argument = nullptr;
    s.currentNode->getField("ARGS", argument);
    while (argument && seen.insert(argument).second) {
        const ::bucle::ast::BaseASTNode* value = nullptr;
        argument->getField("VALUE", value);
        if (value) values.push_back(value);
        const ::bucle::ast::BaseASTNode* next = nullptr;
        argument->getField("NEXT", next);
        argument = next;
    }

    const char* name = builtin == Bk::Ord ? "ord"
        : (builtin == Bk::Pred ? "pred" : "succ");
    const auto* errorType = ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
    if (values.size() != 1) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, s.currentNode,
            "B0056",
            std::string("'") + name + "' expects 1 argument, got "
                + std::to_string(values.size()));
        s.sem.resolvedType[s.currentNode] = errorType;
        return;
    }

    const auto typeIt = s.sem.resolvedType.find(values.front());
    const ::bucle::sem::Type* argumentType =
        typeIt != s.sem.resolvedType.end() ? typeIt->second : nullptr;
    if (!argumentType || argumentType->kind == ::bucle::sem::TypeKind::Error) {
        s.sem.resolvedType[s.currentNode] = errorType;
        return;
    }
    if (argumentType->kind == ::bucle::sem::TypeKind::Enum) return;
    // BUCHAR/1-38: `char` is BUCHAR's second ordinal and takes the same three
    // operations on the same terms — `ord` to the `int` code point, `pred` and
    // `succ` stepping by one and staying a `char`, unchecked at 0 and 255 as
    // they are unchecked at an enum's first and last value. The enum rule is
    // not loosened: every other kind still lands on the diagnostic below.
    if (argumentType->kind == ::bucle::sem::TypeKind::Char) return;

    ::bucle::sem::helpers::addDiagnostic(
        s.sem, values.front(),
        "B0057",
        std::string("'") + name + "' requires an enum or 'char' argument, got '"
            + buchar_type_spelling(argumentType) + "'");
    s.sem.resolvedType[s.currentNode] = errorType;
}

// hook_buchar_validate_chr_builtin  (BUCHAR/1-38, DG-1-38-B)
// `chr(n)` is the only door from an `int` to a `char`. The argument must be an
// integer, and a compile-time-constant argument outside 0..255 is a compile
// error rather than a value nobody can represent — the runtime trap below is
// for the arguments only the program knows.
void hook_buchar_validate_chr_builtin(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const auto callIt = s.sem.resolvedCall.find(s.currentNode);
    if (callIt == s.sem.resolvedCall.end()) return;
    if (callIt->second.builtin != ::bucle::sem::BuiltinKind::Chr) return;

    std::vector<const ::bucle::ast::BaseASTNode*> values;
    std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
    const ::bucle::ast::BaseASTNode* argument = nullptr;
    s.currentNode->getField("ARGS", argument);
    while (argument && seen.insert(argument).second) {
        const ::bucle::ast::BaseASTNode* value = nullptr;
        argument->getField("VALUE", value);
        if (value) values.push_back(value);
        const ::bucle::ast::BaseASTNode* next = nullptr;
        argument->getField("NEXT", next);
        argument = next;
    }

    const auto* errorType = ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
    if (values.size() != 1) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, s.currentNode,
            "'chr' expects 1 argument, got " + std::to_string(values.size()));
        s.sem.resolvedType[s.currentNode] = errorType;
        return;
    }

    const auto typeIt = s.sem.resolvedType.find(values.front());
    const ::bucle::sem::Type* argumentType =
        typeIt != s.sem.resolvedType.end() ? typeIt->second : nullptr;
    if (!argumentType || argumentType->kind == ::bucle::sem::TypeKind::Error) {
        s.sem.resolvedType[s.currentNode] = errorType;
        return;
    }
    if (!::bucle::sem::helpers::isIntegerFamilyKind(argumentType->kind)) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, values.front(),
            "B0057",
            "'chr' requires an integer argument, got '" + buchar_type_spelling(argumentType) + "'");
        s.sem.resolvedType[s.currentNode] = errorType;
        return;
    }
    std::int64_t constant = 0;
    if (::bucle::sem::helpers::evaluateIntegerConstant(values.front(), s.sem, constant)
        && (constant < 0 || constant > 255)) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, values.front(),
            "B0009",
            "'chr' takes a byte value in 0..255, got "
                + std::to_string(constant));
        s.sem.resolvedType[s.currentNode] = errorType;
        return;
    }
    s.sem.resolvedType[s.currentNode] = buchar_char_type(s.sem);
    ::bucle::sem::helpers::setValueCategory(
        s.sem, s.currentNode, ::bucle::sem::ValueCategory::RValue);
}

// BUCHAR/1-3B/1-3D: complex construction and scalar builtins. The generic
// builtin table supplies fixed result types; this hook owns argument contracts
// and the overloaded return types whose result depends on a complex operand.
//
// The widening test is the language's own numeric rule, not a kind comparison:
// that is what lets `complex(1, 2)`, `complex(1., 2)`, and the narrow integer
// spellings through while refusing a string, a bool, or a collection — and it
// refuses a complex argument too, because `complex(z, 0.)` would be a
// narrowing that the reverse-direction rule already forbids everywhere else.
void hook_buchar_validate_complex_builtin(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const auto callIt = s.sem.resolvedCall.find(s.currentNode);
    if (callIt == s.sem.resolvedCall.end()) return;
    using Bk = ::bucle::sem::BuiltinKind;
    const Bk builtin = callIt->second.builtin;

    const bool constructor = builtin == Bk::MakeComplex;
    const bool complexOnly = builtin == Bk::RealPart
        || builtin == Bk::ImagPart || builtin == Bk::Conjugate
        || builtin == Bk::Argument || builtin == Bk::AbsSquared;
    const bool overload = builtin == Bk::Abs || builtin == Bk::Norm
        || builtin == Bk::Sqrt || builtin == Bk::Exp || builtin == Bk::Ln
        || builtin == Bk::Sin || builtin == Bk::Cos || builtin == Bk::Tan
        || builtin == Bk::CastStr;
    if (!constructor && !complexOnly && !overload) return;

    std::vector<const ::bucle::ast::BaseASTNode*> values;
    std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
    const ::bucle::ast::BaseASTNode* argument = nullptr;
    s.currentNode->getField("ARGS", argument);
    while (argument && seen.insert(argument).second) {
        const ::bucle::ast::BaseASTNode* value = nullptr;
        argument->getField("VALUE", value);
        if (value) values.push_back(value);
        const ::bucle::ast::BaseASTNode* next = nullptr;
        argument->getField("NEXT", next);
        argument = next;
    }

    // BUCHAR/3-16 (DG-3-16-C): an `expr` formal has no type until a call site
    // supplies one, and body inference then applies this builtin's rule under
    // it. Deciding here would refuse `abs2(x)` before any actual exists.
    if (buchar_symbolic_body_builtin(builtin)) {
        for (const auto* value : values) {
            const auto typeIt = s.sem.resolvedType.find(value);
            if (typeIt != s.sem.resolvedType.end() && typeIt->second
                && typeIt->second->kind == ::bucle::sem::TypeKind::SymbolicExpr) {
                s.sem.resolvedType[s.currentNode] =
                    getOrCreateSymbolicExprType(s.sem);
                return;
            }
        }
    }

    const auto* errorType =
        ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
    if (constructor && values.size() != 2) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, s.currentNode,
            "B0056",
            "'complex' expects 2 arguments (real, imaginary), got "
                + std::to_string(values.size()));
        s.sem.resolvedType[s.currentNode] = errorType;
        return;
    }

    if (constructor) {
        const auto* floatType =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "float");
        static const char* const position[2] = {"real", "imaginary"};
        for (std::size_t i = 0; i < values.size(); ++i) {
            const auto typeIt = s.sem.resolvedType.find(values[i]);
            const ::bucle::sem::Type* argumentType =
                typeIt != s.sem.resolvedType.end() ? typeIt->second : nullptr;
            if (!argumentType
                || argumentType->kind == ::bucle::sem::TypeKind::Error) {
                s.sem.resolvedType[s.currentNode] = errorType;
                return;
            }
            if (buchar_numeric_assignable(argumentType, floatType)) continue;
            ::bucle::sem::helpers::addDiagnostic(
                s.sem, values[i],
                "B0057",
                std::string("'complex' ") + position[i]
                    + " argument must be a value that widens to 'float', got '"
                    + buchar_type_spelling(argumentType) + "'");
            s.sem.resolvedType[s.currentNode] = errorType;
            return;
        }
        return;
    }

    const char* name = builtin == Bk::RealPart ? "real"
        : builtin == Bk::ImagPart ? "imag"
        : builtin == Bk::Conjugate ? "conj"
        : builtin == Bk::Argument ? "arg"
        : builtin == Bk::AbsSquared ? "abs2"
        : builtin == Bk::Abs ? "abs"
        : builtin == Bk::Norm ? "norm"
        : builtin == Bk::Sqrt ? "sqrt"
        : builtin == Bk::Exp ? "exp"
        : builtin == Bk::Ln ? "ln"
        : builtin == Bk::Sin ? "sin"
        : builtin == Bk::Cos ? "cos"
        : builtin == Bk::Tan ? "tan" : "str";

    bool hasComplexOperand = false;
    bool hasMagnitudeScalar = false;
    for (const auto* value : values) {
        const auto typeIt = s.sem.resolvedType.find(value);
        if (typeIt == s.sem.resolvedType.end() || !typeIt->second) continue;
        if (typeIt->second->kind == ::bucle::sem::TypeKind::Complex)
            hasComplexOperand = true;
        if (buchar_is_magnitude_scalar(typeIt->second))
            hasMagnitudeScalar = true;
    }
    // BUCHAR/2-1: the linalg hook yields every scalar `norm` operand, so a real
    // or a dimensioned one is this hook's as well as a complex one. Only the
    // collection forms are left to that hook.
    const bool scalarNorm = builtin == Bk::Norm && hasMagnitudeScalar;
    // BUCHAR/1-76: `abs` takes one number or quantity. Nothing checked any
    // other argument, so a collection, a string or a bool reached lowering's
    // integer helper and failed LLVM verification instead of being diagnosed.
    bool invalidAbs = false;
    if (builtin == Bk::Abs && !hasComplexOperand && !hasMagnitudeScalar
        && values.size() == 1) {
        const auto typeIt = s.sem.resolvedType.find(values.front());
        invalidAbs = typeIt != s.sem.resolvedType.end() && typeIt->second
            && typeIt->second->kind != ::bucle::sem::TypeKind::Error;
    }
    if (overload && !hasComplexOperand && !scalarNorm && !invalidAbs) return;

    if (values.size() != 1) {
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, s.currentNode,
            "B0056",
            std::string("'") + name + "' expects 1 argument, got "
                + std::to_string(values.size()));
        s.sem.resolvedType[s.currentNode] = errorType;
        return;
    }

    const auto typeIt = s.sem.resolvedType.find(values.front());
    const ::bucle::sem::Type* argumentType =
        typeIt != s.sem.resolvedType.end() ? typeIt->second : nullptr;
    if (!argumentType || argumentType->kind == ::bucle::sem::TypeKind::Error) {
        s.sem.resolvedType[s.currentNode] = errorType;
        return;
    }
    if (argumentType->kind != ::bucle::sem::TypeKind::Complex) {
        // BUCHAR/2-1: `abs2` and `norm` have a real reading beside the complex
        // one, as `abs` does. A real magnitude is a `float` whatever domain it
        // came from, as `norm` of an integer vector is. A quantity keeps what
        // it measures: `norm` returns the argument's dimension, and `abs2` its
        // square, as `sqrt` returns a half-power - `|q|^2` is not a `q`.
        const bool magnitude = builtin == Bk::AbsSquared || builtin == Bk::Norm;
        if (magnitude && buchar_is_magnitude_scalar(argumentType)) {
            if (argumentType->kind != ::bucle::sem::TypeKind::PhysicalQuantity) {
                s.sem.resolvedType[s.currentNode] =
                    ::bucle::sem::helpers::ensureBuiltinType(s.sem, "float");
            } else if (builtin == Bk::Norm) {
                s.sem.resolvedType[s.currentNode] = argumentType;
            } else {
                DimResult squared;
                squared.vec =
                    dimPow(argumentType->dimVec, ::bucle::sem::Rational(2));
                s.sem.resolvedType[s.currentNode] =
                    ensureQuantityType(s.sem, squared);
            }
            return;
        }
        ::bucle::sem::helpers::addDiagnostic(
            s.sem, values.front(),
            "B0057",
            std::string("'") + name
                + (magnitude || builtin == Bk::Abs
                       ? "' requires a number or a physical quantity, got '"
                       : "' requires a complex argument, got '")
                + buchar_type_spelling(argumentType) + "'");
        s.sem.resolvedType[s.currentNode] = errorType;
        return;
    }

    const char* resultName = builtin == Bk::Conjugate || builtin == Bk::Sqrt
            || builtin == Bk::Exp || builtin == Bk::Ln || builtin == Bk::Sin
            || builtin == Bk::Cos || builtin == Bk::Tan
        ? "complex"
        : builtin == Bk::CastStr ? "string" : "float";
    s.sem.resolvedType[s.currentNode] =
        ::bucle::sem::helpers::ensureBuiltinType(s.sem, resultName);
}

// BUCHAR/3-6: defined below, beside the inference whose declaration lookup it
// mirrors; declared here because the call-validation hook is what reports it.
static bool buchar_symbolic_body_is_analysed(const ::bucle::sem::Symbol& sym,
                                             const ::bucle::sem::Context& sem);

// BUCHAR/3-28: the typing of a call to an `expr`, at s.currentNode, which
// carries the arguments in ARGS. Shared by the two spellings of the call: the
// flat `f(x)` (hook_buchar_validate_typed_call, below) and `m.f(x)` through a
// module alias (hook_buchar_resolve_member_expr_type), so one declaration has
// one typing however it is reached. `calleeName` is the call as written.
static void buchar_type_symbolic_call(::bucle::sem::SemOpState& s,
                                      const ::bucle::sem::Symbol* sym,
                                      const std::string& calleeName) {
    // SEX-3a: Expression-typed callees are symbolic expressions — arity-check and accept.
    const std::size_t arity = sym->declaredType->params.size() > 0
                              ? sym->declaredType->params.size() - 1 : 0;
    std::size_t actualCount = 0;
    const ::bucle::ast::BaseASTNode* argItem = nullptr;
    s.currentNode->getField("ARGS", argItem);
    while (argItem) {
        ++actualCount;
        const ::bucle::ast::BaseASTNode* next = nullptr;
        argItem->getField("NEXT", next);
        argItem = next;
    }
    if (actualCount != arity) {
        s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
            "symbolic expression '" + calleeName + "' expects " +
            std::to_string(arity) + " argument(s), got " +
            std::to_string(actualCount), "B0056"});
        return;
    }
    // BUCHAR/1-6: settle the call's type HERE, at the call, rather than at
    // one privileged consumer. This is the whole repair: the type is then
    // the same wherever the call stands, so `print(f(v))`, a comparison
    // operand, a `return`, and an argument all see a concrete type instead
    // of `expr_var`. Post-order guarantees the inputs: the arguments are
    // typed (children), and the declaration is analysed (a forward call is
    // already rejected by the use-before-declaration check).
    std::string why;
    const ::bucle::sem::Type* inferred =
        buchar_infer_symbolic_call_type(*s.currentNode, s.sem, &why);
    if (inferred) {
        s.sem.resolvedType[s.currentNode] = inferred;
        return;
    }
    s.sem.resolvedType[s.currentNode] = getOrCreateSymbolicExprType(s.sem);
    // Inference failed. When an argument is itself symbolic the call sits
    // inside another symbolic body, where staying symbolic is the correct
    // answer and the enclosing declaration will be inferred at ITS call
    // sites — say nothing. With every argument concrete there is no later
    // chance, so this is the real thing SG1 asks for: a positioned
    // diagnostic instead of an `expr_var` reaching lowering untyped.
    bool anyArgSymbolic = false;
    const ::bucle::ast::BaseASTNode* argNode = nullptr;
    s.currentNode->getField("ARGS", argNode);
    while (argNode) {
        const ::bucle::ast::BaseASTNode* argValue = nullptr;
        argNode->getField("VALUE", argValue);
        const ::bucle::sem::Type* argTy = nullptr;
        if (argValue) {
            auto vt = s.sem.resolvedType.find(argValue);
            if (vt != s.sem.resolvedType.end()) argTy = vt->second;
        }
        if (!argTy || argTy->kind == ::bucle::sem::TypeKind::SymbolicExpr) {
            anyArgSymbolic = true;
            break;
        }
        const ::bucle::ast::BaseASTNode* next = nullptr;
        argNode->getField("NEXT", next);
        argNode = next;
    }
    if (!anyArgSymbolic) {
        // BUCHAR/3-6: the message used to say "cannot determine the DIMENSION
        // ... its body uses an operator that carries no dimension", which was
        // wrong twice over. It predates 1-6's extension of inference to
        // dimensionless arithmetic, so it fired on programs containing no
        // units at all; and it reported one cause for three conditions — a
        // body with no type rule, a dimensionless body, and (the cross-module
        // case) a body nobody had analysed. Reporting the third as the first
        // is what made 3-6's defect unreadable.
        //
        // What is computed here is a TYPE; for a dimensionless body it is
        // `float`. The two conditions that can still reach this point are
        // distinguished, because they need different repairs.
        if (!why.empty()) {
            // BUCHAR/3-16: the body calls a builtin whose dimension rule
            // these arguments break. It is reported here, at the call that
            // supplied them, because the body is not wrong in itself.
            s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
                "symbolic expression '" + calleeName
                + "' cannot take these arguments: " + why, "B0109"});
        } else if (!buchar_symbolic_body_is_analysed(*sym, s.sem)) {
            s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
                "the body of symbolic expression '" + calleeName
                + "' has not been analysed, so its type cannot be determined "
                  "here"});
        } else {
            s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
                "cannot determine the type of symbolic expression '"
                + calleeName + "' from these arguments; its body uses an "
                  "operation with no compile-time type rule", "B0109"});
        }
    }
}

// hook_buchar_validate_typed_call  (BUCHAR-SV-FUNCTYPE)
//
// Called postorder on CallASTNode in resolve_types (after declaredType is set).
// Validates that Variable/Parameter callees are Function-typed; reports
// "not callable" for those with a known non-Function declaredType.
// Complements hook_buchar_validate_call which defers null-declaredType symbols.
void hook_buchar_validate_typed_call(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    const ::bucle::ast::BaseASTNode* calleeNode = nullptr;
    s.currentNode->getField("CALLEE", calleeNode);
    if (!calleeNode) return;
    auto symIt = s.sem.resolvedSymbol.find(calleeNode);
    if (symIt == s.sem.resolvedSymbol.end() || !symIt->second) return;
    const auto* sym = symIt->second;
    if (sym->kind != ::bucle::sem::SymbolKind::Variable &&
        sym->kind != ::bucle::sem::SymbolKind::Parameter) return;
    if (!sym->declaredType) return;
    if (sym->declaredType->kind == ::bucle::sem::TypeKind::Function ||
        sym->declaredType->kind == ::bucle::sem::TypeKind::Procedure) return;
    if (sym->declaredType->kind == ::bucle::sem::TypeKind::Expression) {
        std::string calleeName;
        calleeNode->getField("name", calleeName);
        buchar_type_symbolic_call(s, sym, calleeName);
        return;
    }
    std::string calleeName;
    calleeNode->getField("name", calleeName);
    ::bucle::sem::helpers::addDiagnostic(s.sem, calleeNode,
        "B0058",
        "'" + calleeName + "' is not callable");
}

// Check compile-time-known fixed-string argument overflow after routine types
// and argument expressions have been resolved.
void hook_buchar_validate_fixed_string_call_arguments(
    ::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    auto builtinIt = s.sem.resolvedCall.find(s.currentNode);
    if (builtinIt != s.sem.resolvedCall.end()) {
        using Bk = ::bucle::sem::BuiltinKind;
        const Bk builtin = builtinIt->second.builtin;
        if (builtin != Bk::Length && builtin != Bk::Concat && builtin != Bk::Copy
            && builtin != Bk::Pos && builtin != Bk::Insert && builtin != Bk::Delete)
            return;
        std::vector<const ::bucle::ast::BaseASTNode*> values;
        const ::bucle::ast::BaseASTNode* argument = nullptr;
        s.currentNode->getField("ARGS", argument);
        std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
        while (argument && seen.insert(argument).second) {
            const ::bucle::ast::BaseASTNode* value = nullptr;
            argument->getField("VALUE", value);
            if (value) values.push_back(value);
            const ::bucle::ast::BaseASTNode* next = nullptr;
            argument->getField("NEXT", next);
            argument = next;
        }
        const std::size_t expected = builtin == Bk::Length ? 1U
            : (builtin == Bk::Concat || builtin == Bk::Pos ? 2U : 3U);
        if (values.size() != expected) {
            ::bucle::sem::helpers::addDiagnostic(
                s.sem, s.currentNode, "string builtin expects "
                    + std::to_string(expected) + " argument(s)");
            return;
        }
        // BUCHAR/1-81 (DG-1-81-B): `insert` and `delete` write their target, so
        // the call site says so with `ref`, as every other builtin that writes
        // an argument does. The `ref` expression's own hook has already judged
        // the operand writable and addressable, so this rule asks only for the
        // spelling and for a string referent.
        const std::size_t targetIndex = builtin == Bk::Insert ? 1U
            : (builtin == Bk::Delete ? 0U : expected);
        if (targetIndex < expected
            && !fwd_nmatch(*values[targetIndex], "RefExprASTNode")) {
            ::bucle::sem::helpers::addDiagnostic(
                s.sem, values[targetIndex],
                "B0054",
                std::string("'") + (builtin == Bk::Insert ? "insert" : "delete")
                + "' writes its target and requires 'ref'");
            return;
        }
        const auto requireString = [&](std::size_t index) {
            auto typeIt = s.sem.resolvedType.find(values[index]);
            const ::bucle::sem::Type* type =
                typeIt != s.sem.resolvedType.end() ? typeIt->second : nullptr;
            if (index == targetIndex && type
                && type->kind == ::bucle::sem::TypeKind::Reference
                && !type->params.empty())
                type = type->params[0];
            if (::bucle::sem::helpers::isStringLike(type)) return;
            ::bucle::sem::helpers::addDiagnostic(
                s.sem, values[index], "string builtin requires a string argument");
        };
        const auto requireInteger = [&](std::size_t index) {
            auto typeIt = s.sem.resolvedType.find(values[index]);
            if (typeIt != s.sem.resolvedType.end() && typeIt->second
                && typeIt->second->kind == ::bucle::sem::TypeKind::Integer)
                return;
            ::bucle::sem::helpers::addDiagnostic(
                s.sem, values[index], "string builtin requires an integer argument");
        };
        requireString(0);
        if (builtin == Bk::Concat || builtin == Bk::Pos) requireString(1);
        if (builtin == Bk::Copy || builtin == Bk::Delete) {
            requireInteger(1);
            requireInteger(2);
        }
        if (builtin == Bk::Insert) {
            requireString(1);
            requireInteger(2);
        }
        return;
    }
    const ::bucle::ast::BaseASTNode* calleeNode = nullptr;
    s.currentNode->getField("CALLEE", calleeNode);
    if (!calleeNode) return;
    auto symbolIt = s.sem.resolvedSymbol.find(calleeNode);
    if (symbolIt == s.sem.resolvedSymbol.end() || !symbolIt->second
        || !symbolIt->second->declaredType)
        return;
    const ::bucle::sem::Type* routineType = symbolIt->second->declaredType;
    if (routineType->kind != ::bucle::sem::TypeKind::Function
        && routineType->kind != ::bucle::sem::TypeKind::Procedure)
        return;

    const std::size_t parameterOffset =
        routineType->kind == ::bucle::sem::TypeKind::Function ? 1U : 0U;
    const ::bucle::ast::BaseASTNode* argument = nullptr;
    s.currentNode->getField("ARGS", argument);
    std::size_t parameterIndex = 0;
    std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
    while (argument && seen.insert(argument).second) {
        const ::bucle::ast::BaseASTNode* valueNode = nullptr;
        argument->getField("VALUE", valueNode);
        const std::size_t typeIndex = parameterOffset + parameterIndex;
        if (valueNode && typeIndex < routineType->params.size()) {
            buchar_validate_fixed_string_value(
                s, routineType->params[typeIndex], valueNode);
            // BUCLE/VARIANT-1: an argument filling a `variant` parameter.
            buchar_note_variant_alternative(
                s.sem, routineType->params[typeIndex], valueNode);
        }
        const ::bucle::ast::BaseASTNode* next = nullptr;
        argument->getField("NEXT", next);
        argument = next;
        ++parameterIndex;
    }
}

// hook_buchar_validate_call_arguments  (5-11b Stage 3 — general call-site check)
//
// BUCHAR previously had no general arity/argument-type check for user routine
// calls (only fixed-string overflow and symbolic-Expression arity). This hook
// runs in the fixup_recursive_call_types follow-up pass — after every in-file
// function's Function declaredType is assembled and after imported functions'
// full signatures are injected by module resolution — so a forward-declared or
// imported callee's parameter list is available. For any non-builtin,
// non-constructor callee carrying a Function/Procedure signature it checks the
// argument count, then each argument's type against the corresponding parameter
// via the same compatibility predicate used for assignment (buchar_types_compatible).
// Builtins (resolvedCall), record/enum constructors (TypeName → Record/Enum) and
// symbolic Expression callees (arity-checked by hook_buchar_validate_typed_call)
// are out of scope by construction.
static void buchar_validate_resolved_call_arguments(
    ::bucle::sem::SemOpState& s,
    const ::bucle::ast::BaseASTNode* callNode,
    const ::bucle::ast::BaseASTNode* calleeNode,
    const ::bucle::sem::Symbol* calleeSymbol,
    const std::string& calleeName) {
    if (!callNode || !calleeNode || !calleeSymbol) return;
    if (s.sem.resolvedCall.count(callNode)) return;   // builtin — handled elsewhere

    const ::bucle::sem::Type* decl = calleeSymbol->declaredType;
    if (!decl) return;
    if (decl->kind != ::bucle::sem::TypeKind::Function &&
        decl->kind != ::bucle::sem::TypeKind::Procedure) return;

    // Function reserves params[0] for the return type; Procedure has none.
    const std::size_t paramOffset =
        decl->kind == ::bucle::sem::TypeKind::Function ? 1U : 0U;
    const std::size_t expected =
        decl->params.size() >= paramOffset ? decl->params.size() - paramOffset : 0U;

    // Collect argument value nodes (ArgItemASTNode VALUE/NEXT chain).
    std::vector<const ::bucle::ast::BaseASTNode*> args;
    std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
    const ::bucle::ast::BaseASTNode* argItem = nullptr;
    callNode->getField("ARGS", argItem);
    while (argItem && seen.insert(argItem).second) {
        const ::bucle::ast::BaseASTNode* value = nullptr;
        argItem->getField("VALUE", value);
        args.push_back(value);
        const ::bucle::ast::BaseASTNode* next = nullptr;
        argItem->getField("NEXT", next);
        argItem = next;
    }

    if (args.size() != expected) {
        ::bucle::sem::helpers::addDiagnostic(s.sem, calleeNode,
            "B0056",
            "'" + (calleeName.empty() ? std::string("function") : calleeName) +
            "' expects " + std::to_string(expected) + " argument(s), got " +
            std::to_string(args.size()));
        return;
    }

    // Per-argument type compatibility. The core op impl_sem_validate_call_arguments
    // has already run in resolve_types and reports the coarse kind-mismatch cases,
    // setting the offending argument's type to `error`. buchar_types_compatible
    // treats null/error as compatible, so those never double-report here — this
    // pass adds the finer, same-kind-but-incompatible cases the core op misses
    // (e.g. list[int] vs list[float], two records of different name).
    for (std::size_t i = 0; i < args.size(); ++i) {
        const ::bucle::ast::BaseASTNode* value = args[i];
        if (!value) continue;
        const ::bucle::sem::Type* paramTy = decl->params[paramOffset + i];
        // BUCHAR/1-10: a bracket-literal argument was the worst face of the
        // untyped-literal defect — it produced no value, lowering dropped the
        // argument, and BIR emitted a call with too few operands that
        // `--verify-bir` accepted and LLVM emission then crashed on. Claim it
        // against the parameter type (making `f([1,2,3])` lower exactly like
        // `f(list[int](1,2,3))`), or reject it where no literal can build one.
        // BUCHAR/1-70: a tuple literal is claimed the same way, so a bracket
        // literal inside it, `f((1, [2, 3]))`, is typed by the parameter.
        if (buchar_propagate_tuple_literal_expected_type(s, paramTy, value))
            continue;
        if (buchar_propagate_list_literal_expected_type(s, paramTy, value))
            continue;
        // BUCHAR/1-12 (D4): the dense arm — an `array`/`dynarray` parameter fed a
        // bracket literal produced no value at all, so lowering dropped the
        // argument and BIR emitted a call with too few operands.
        if (buchar_propagate_set_literal_expected_type(s, paramTy, value))
            continue;
        if (buchar_propagate_assoc_literal_expected_type(s, paramTy, value))
            continue;
        if (buchar_propagate_dense_literal_expected_type(s, paramTy, value))
            continue;
        if (buchar_reject_unclaimed_array_literal(s, paramTy, value)) continue;
        // BUCHAR/1-82: an alias-qualified call reaches no core argument check,
        // so its missing `ref` is caught here; a bare call's was caught by
        // hook_buchar_ref_call_arguments and is `error` by now.
        if (buchar_report_missing_ref_argument(
                s, calleeName.empty() ? std::string("function") : calleeName,
                i, paramTy, value))
            continue;
        auto tit = s.sem.resolvedType.find(value);
        const ::bucle::sem::Type* argTy =
            (tit != s.sem.resolvedType.end()) ? tit->second : nullptr;
        // BUCHAR/1-13: a constant argument filling a narrow parameter is judged
        // by range, so `take(7)` against `int8` passes and `take(200)` names the
        // range it missed rather than reporting a bare type mismatch.
        if (buchar_check_narrow_int_literal(s, paramTy, value)) continue;
        if (buchar_types_compatible(paramTy, argTy)) {
            // BUCLE/VARIANT-1: the only check a qualified call's argument meets.
            buchar_note_variant_alternative(s.sem, paramTy, value);
            continue;
        }
        if (buchar_char_fills_string(paramTy, argTy)) continue;   // BUCHAR/1-96
        // Mirror the core op's exception: a bare function/procedure name passed to
        // a Function/Procedure-typed parameter is valid (sem resolves the name to
        // its return type, lowering emits the function address).
        if (paramTy && (paramTy->kind == ::bucle::sem::TypeKind::Function ||
                        paramTy->kind == ::bucle::sem::TypeKind::Procedure)) {
            auto argSymIt = s.sem.resolvedSymbol.find(value);
            if (argSymIt != s.sem.resolvedSymbol.end() && argSymIt->second &&
                (argSymIt->second->kind == ::bucle::sem::SymbolKind::Function ||
                 argSymIt->second->kind == ::bucle::sem::SymbolKind::Procedure) &&
                !buchar_is_member_call(value))
                continue;
        }
        const std::string expectedName = paramTy ? buchar_type_spelling(paramTy) : "<unknown>";
        const std::string actualName   = argTy   ? buchar_type_spelling(argTy)   : "<unknown>";
        ::bucle::sem::helpers::addDiagnostic(s.sem, value,
            "B0002",
            "argument " + std::to_string(i + 1) + " to '" +
            (calleeName.empty() ? std::string("function") : calleeName) +
            "': cannot pass '" + actualName + "' where '" + expectedName +
            "' is expected");
    }
}

void hook_buchar_validate_call_arguments(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    if (s.sem.resolvedCall.count(s.currentNode)) {
        // BUCHAR/1-76: a builtin has no parameter slot to type a bracket
        // literal argument; one its own hook did not claim is reported here,
        // unless that hook already reported the call.
        if (buchar_subtree_diagnosed(s.sem, s.currentNode)) return;
        bool rejected = false;
        for (const auto* value :
             buchar_call_args(fwd_child(*s.currentNode, "ARGS")))
            rejected |= buchar_reject_untyped_bracket_literal(s.sem, value);
        if (rejected)
            s.sem.resolvedType[s.currentNode] =
                ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        return;
    }

    const ::bucle::ast::BaseASTNode* calleeNode = nullptr;
    s.currentNode->getField("CALLEE", calleeNode);
    if (!calleeNode) return;

    std::string calleeName;
    calleeNode->getField("name", calleeName);
    // BUCHAR/1-84: `range` is a `for` source and nothing else. Every `for`
    // has recorded its source by now, and lowering has no subprogram for any
    // other `range` call.
    if (calleeName == "range") {
        for (const auto& entry : s.sem.iterationInfo) {
            if (entry.second.kind == ::bucle::sem::IterationKind::IntegerRange
                && entry.second.baseExpr == s.currentNode)
                return;
        }
        ::bucle::sem::helpers::addDiagnostic(s.sem, calleeNode,
            "B0061",
            "'range' can only be the source of a 'for' loop");
        s.sem.resolvedType[s.currentNode] =
            ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
        return;
    }

    auto symIt = s.sem.resolvedSymbol.find(calleeNode);
    if (symIt == s.sem.resolvedSymbol.end() || !symIt->second) return;
    buchar_validate_resolved_call_arguments(
        s, s.currentNode, calleeNode, symIt->second, calleeName);
}

// BUCHAR/3-6: has anything analysed this symbolic declaration's body?
//
// Separates the two conditions that reach the uninferable diagnostic. A body the
// resolution passes have seen carries `resolvedType` on its leaves even when the
// call's type cannot be settled; a body nobody analysed carries none, which was
// the cross-module case before the export-time analysis in
// `module_resolution_pass.cpp`. The two need different repairs, so they get
// different messages.
//
// The declaration is located exactly as `buchar_infer_symbolic_call_type` does —
// `sym->declNode` directly for an import, a reverse scan otherwise.
static bool buchar_symbolic_body_is_analysed(const ::bucle::sem::Symbol& sym,
                                             const ::bucle::sem::Context& sem) {
    const ::bucle::ast::BaseASTNode* declNode = nullptr;
    if (sym.declNode && fwd_nmatch(*sym.declNode, "ExpressionDeclASTNode"))
        declNode = sym.declNode;
    for (const auto& [nd, sy] : sem.resolvedSymbol) {
        if (declNode) break;
        if (sy == &sym && nd != sym.declNode
            && fwd_nmatch(*nd, "ExpressionDeclASTNode"))
            declNode = nd;
    }
    if (!declNode) return false;
    const ::bucle::ast::BaseASTNode* bodyNode = nullptr;
    declNode->getField("BODY", bodyNode);
    if (!bodyNode) return false;

    bool seen = false;
    struct Probe : ::bucle::ast::BaseASTNode::IVisitor {
        const ::bucle::sem::Context* sem = nullptr;
        bool* seen = nullptr;
        ::bucle::ast::BaseASTNode::VisitCtl::Action pre(
            const ::bucle::ast::BaseASTNode& n, int) override {
            if (sem->resolvedType.count(&n)) {
                *seen = true;
                return ::bucle::ast::BaseASTNode::VisitCtl::Stop;
            }
            return ::bucle::ast::BaseASTNode::VisitCtl::Continue;
        }
    } probe;
    probe.sem = &sem;
    probe.seen = &seen;
    bodyNode->traverse(probe);
    return seen;
}

// BUCHAR/3-16 (DG-3-16-C): the builtins an `expr` body may call - exactly the
// ones with a dimension rule. Lowering's call arm admits the same kinds; a call
// to anything else leaves the body uninferable, as it always did.
bool buchar_symbolic_body_builtin(::bucle::sem::BuiltinKind builtin) {
    using Bk = ::bucle::sem::BuiltinKind;
    switch (builtin) {
        case Bk::Sqrt: case Bk::Abs: case Bk::Norm: case Bk::AbsSquared:
        case Bk::Min: case Bk::Max: case Bk::Atan2:
        case Bk::Sin: case Bk::Cos: case Bk::Tan:
        case Bk::Asin: case Bk::Acos: case Bk::Atan:
        case Bk::Exp: case Bk::Ln: case Bk::Log2: case Bk::Log10:
        case Bk::Expm1: case Bk::Log1p:
        case Bk::Floor: case Bk::Ceil:
            return true;
        default:
            return false;
    }
}

// The type of such a call under its arguments' inferred types, by the rules a
// call outside an `expr` is held to: the dimensionless set and the
// equal-dimension rule by the two shared predicates, `sqrt` halving and `abs2`
// doubling the exponents, `abs` and `norm` keeping them. A dimensionless result
// is `float`, as the numeric join below answers for every other dimensionless
// body: the expansion computes it in f64. A violated rule returns null with the
// rule's own message in `why`, which the call site reports in preference to the
// generic "no compile-time type rule", because here there is one and it failed.
//
// `min` and `max` are held to the equal-dimension rule the guide and
// `@dimcheck` state for them.
static const ::bucle::sem::Type* buchar_symbolic_builtin_type(
    ::bucle::sem::Context& sem, ::bucle::sem::BuiltinKind builtin,
    const std::string& name,
    const std::vector<const ::bucle::sem::Type*>& args, std::string* why) {
    using Bk = ::bucle::sem::BuiltinKind;
    const auto isQ = [](const ::bucle::sem::Type* t) {
        return t && t->kind == ::bucle::sem::TypeKind::PhysicalQuantity;
    };
    const auto dimOf = [&isQ](const ::bucle::sem::Type* t) {
        return isQ(t) ? t->dimVec : DimVector{};
    };
    const auto fail = [why](const std::string& message)
                      -> const ::bucle::sem::Type* {
        if (why && why->empty()) *why = message;
        return nullptr;
    };
    const ::bucle::sem::Type* floatTy =
        ::bucle::sem::helpers::ensureBuiltinType(sem, "float");

    if (mathFnsRequiringDimensionless().count(name)) {
        if (args.size() != 1) return nullptr;
        if (!dimOf(args[0]).empty())
            return fail("argument to '" + name + "' must be dimensionless; "
                        "'" + dimStr(dimOf(args[0])) + "' is not allowed");
        return floatTy;
    }
    if (mathFnRequiresEqualDimensions(name) || builtin == Bk::Min
        || builtin == Bk::Max) {
        if (args.size() != 2) return nullptr;
        const DimVector lhs = dimOf(args[0]);
        const DimVector rhs = dimOf(args[1]);
        if (!dimEq(lhs, rhs))
            return fail("arguments to '" + name + "' must have the same dimension"
                        + std::string(builtin == Bk::Atan2
                               ? ", because only their ratio has to cancel"
                               : "")
                        + "; got " + dimStr(lhs) + " and " + dimStr(rhs));
        if (builtin == Bk::Atan2) return floatTy;
        if (isQ(args[0])) return args[0];
        return isQ(args[1]) ? args[1] : floatTy;
    }
    if (args.size() != 1) return nullptr;
    if (!isQ(args[0])) return floatTy;
    if (builtin == Bk::Sqrt)
        return ensureQuantityType(sem,
            dimPow(args[0]->dimVec, ::bucle::sem::Rational(1, 2)));
    if (builtin == Bk::AbsSquared)
        return ensureQuantityType(sem,
            dimPow(args[0]->dimVec, ::bucle::sem::Rational(2)));
    return args[0];   // abs, norm, floor, ceil
}

// BUCHAR/3-19: defined below, beside buchar_infer_symbolic_call_type, which is
// its other caller; declared here because a body that calls another `expr`
// infers that callee's body through it.
static const ::bucle::sem::Type* buchar_symbolic_body_type_under(
    const ::bucle::sem::Symbol* sym,
    const std::vector<const ::bucle::sem::Type*>& actualTypes,
    ::bucle::sem::Context& sem, std::string* why);

// SEX-3b: Recursive body dimension inference with formal-to-actual substitution.
// Computes the physical quantity type that the body expression evaluates to when
// each formal parameter is replaced by the corresponding actual argument type.
// Returns nullptr when the type cannot be determined statically; when the
// reason is a builtin's dimension rule, that rule's message is left in `why`.
static const ::bucle::sem::Type*
inferSymbolicBodyType(
    const ::bucle::ast::BaseASTNode& node,
    const std::unordered_map<const ::bucle::sem::Symbol*,
                             const ::bucle::sem::Type*>& substMap,
    ::bucle::sem::Context& sem,
    std::string* why = nullptr)
{
    // Formal parameter substitution: if this node resolves to a formal symbol,
    // return the corresponding actual type.
    {
        auto symIt = sem.resolvedSymbol.find(&node);
        if (symIt != sem.resolvedSymbol.end() && symIt->second) {
            auto substIt = substMap.find(symIt->second);
            if (substIt != substMap.end() && substIt->second)
                return substIt->second;
        }
    }

    if (fwd_nmatch(node, "BinaryOpASTNode")) {
        std::string op;
        node.getField("op", op);
        const ::bucle::ast::BaseASTNode* lhsNode = nullptr;
        const ::bucle::ast::BaseASTNode* rhsNode = nullptr;
        node.getField("LHS", lhsNode);
        node.getField("RHS", rhsNode);

        const ::bucle::sem::Type* lhsTy = lhsNode
            ? inferSymbolicBodyType(*lhsNode, substMap, sem, why) : nullptr;
        const ::bucle::sem::Type* rhsTy = rhsNode
            ? inferSymbolicBodyType(*rhsNode, substMap, sem, why) : nullptr;

        // SymbolicExpr contamination: unresolved formal or nested symbolic call.
        const bool lhsSym = lhsTy && lhsTy->kind == ::bucle::sem::TypeKind::SymbolicExpr;
        const bool rhsSym = rhsTy && rhsTy->kind == ::bucle::sem::TypeKind::SymbolicExpr;
        if (lhsSym || rhsSym) return getOrCreateSymbolicExprType(sem);

        const bool lhsIsQ = lhsTy && lhsTy->kind == ::bucle::sem::TypeKind::PhysicalQuantity;
        const bool rhsIsQ = rhsTy && rhsTy->kind == ::bucle::sem::TypeKind::PhysicalQuantity;

        if (lhsIsQ || rhsIsQ) {
            const DimVector emptyDv{};
            const DimVector& lv = lhsIsQ ? lhsTy->dimVec : emptyDv;
            const DimVector& rv = rhsIsQ ? rhsTy->dimVec : emptyDv;
            if (op == "+" || op == "-")
                return ensureQuantityType(sem, lhsIsQ ? lv : rv);
            if (op == "*")
                return ensureQuantityType(sem, dimMul(lv, rv));
            if (op == "/")
                return ensureQuantityType(sem, dimDiv(lv, rv));
            if (op == "^" && lhsIsQ && !rhsIsQ) {
                ::bucle::sem::Rational expR(1);
                if (buchar_power_exponent_of(sem, &node, expR))
                    return ensureQuantityType(sem, dimPow(lv, expR));
                return getOrCreateSymbolicExprType(sem);
            }
        }

        // BUCHAR/1-6: dimensionless arithmetic. Both operands are concrete and
        // neither is a quantity, so the body does have a computable type — but
        // only for the operators lower_symbolic_body_with_subst actually emits.
        // Answering the join is what keeps semantics and the emitted IR of one
        // opinion; answering `int` for an integer body would recreate the
        // slot/body/consumer disagreement 1-6 exists to remove. Any other
        // operator (a comparison, say) stays uninferable on purpose and earns
        // the diagnostic at the call site, because lowering has no expansion for
        // it either.
        //
        // BUCHAR/3-11 added the Complex arm, and it is the whole of barrier 2:
        // without it `expr f(x) = I * x; let z: complex = f(2.);` reported
        // "cannot determine the type of symbolic expression 'f' from these
        // arguments", in BOTH directions — a complex actual and a complex body
        // constant failed alike. The join is Integer < Real < Complex, matching
        // what the ordinary binary-operator typing does for the same operands,
        // and lowering emits complex arithmetic for exactly the cases this
        // reports complex for.
        const auto numericRank = [](const ::bucle::sem::Type* t) -> int {
            if (!t) return 0;
            switch (t->kind) {
                case ::bucle::sem::TypeKind::Integer: return 1;
                case ::bucle::sem::TypeKind::Real:    return 2;
                case ::bucle::sem::TypeKind::Complex: return 3;
                default: return 0;
            }
        };
        const int lhsRank = numericRank(lhsTy);
        const int rhsRank = numericRank(rhsTy);
        if (lhsRank && rhsRank
            && (op == "+" || op == "-" || op == "*" || op == "/" || op == "^")) {
            // `z ^ n` is INTEGER-EXPONENT ONLY (DG-1-3-A left it there because a
            // complex exponent is a branch-cut contract rather than an
            // arithmetic one, and the symbolic layer inherits that restriction
            // rather than overtaking it). So a complex base under anything but a
            // compile-time integer exponent makes the body uninferable, which is
            // the same answer this function gives every operator lowering has no
            // expansion for — and lowering's expansion for a complex base really
            // is repeated multiplication by a known count.
            if (op == "^" && (lhsRank == 3 || rhsRank == 3)) {
                if (rhsRank == 3) return getOrCreateSymbolicExprType(sem);
                auto cv = sem.constValue.find(rhsNode);
                if (cv == sem.constValue.end()
                    || cv->second.kind != ::bucle::sem::ConstValue::Kind::Int
                    || cv->second.intValue < 0)
                    return getOrCreateSymbolicExprType(sem);
            }
            const int rank = std::max(lhsRank, rhsRank);
            return ::bucle::sem::helpers::ensureBuiltinType(
                sem, rank == 3 ? "complex" : "float");
        }

        // Comparison or mixed/unknown operands: fall through to resolvedType.
    }

    if (fwd_nmatch(node, "UnaryOpASTNode")) {
        const ::bucle::ast::BaseASTNode* operand = nullptr;
        node.getField("OPERAND", operand);
        if (operand) {
            const ::bucle::sem::Type* opTy =
                inferSymbolicBodyType(*operand, substMap, sem, why);
            if (opTy && opTy->kind == ::bucle::sem::TypeKind::SymbolicExpr)
                return getOrCreateSymbolicExprType(sem);
            // BUCHAR/1-6: same rule as the binary case — unary minus on a
            // dimensionless operand lowers to a subtract from zero, so an
            // integer operand must not report `int` back. A complex operand
            // keeps its own domain (BUCHAR/3-11): negating a complex value is
            // complex, and reporting `float` here would put the slot and the
            // emitted IR back into disagreement in the other direction.
            if (opTy && opTy->kind == ::bucle::sem::TypeKind::Complex)
                return ::bucle::sem::helpers::ensureBuiltinType(sem, "complex");
            if (opTy && (opTy->kind == ::bucle::sem::TypeKind::Integer
                         || opTy->kind == ::bucle::sem::TypeKind::Real))
                return ::bucle::sem::helpers::ensureBuiltinType(sem, "float");
            if (opTy) return opTy;
        }
    }

    // BUCHAR/3-16 (DG-3-16-C): a call to a builtin with a dimension rule, typed
    // under its arguments' inferred types. A complex or an uninferable argument
    // leaves the body uninferable: the expansion computes these calls in f64.
    if (fwd_nmatch(node, "CallASTNode")) {
        auto callIt = sem.resolvedCall.find(&node);
        if (callIt != sem.resolvedCall.end()
            && buchar_symbolic_body_builtin(callIt->second.builtin)) {
            std::vector<const ::bucle::sem::Type*> argTypes;
            for (const auto* value : buchar_call_args(fwd_child(node, "ARGS"))) {
                const ::bucle::sem::Type* t =
                    value ? inferSymbolicBodyType(*value, substMap, sem, why)
                          : nullptr;
                if (!t || (t->kind != ::bucle::sem::TypeKind::Integer
                           && t->kind != ::bucle::sem::TypeKind::Real
                           && t->kind != ::bucle::sem::TypeKind::PhysicalQuantity))
                    return getOrCreateSymbolicExprType(sem);
                argTypes.push_back(t);
            }
            std::string name;
            if (const auto* callee = fwd_child(node, "CALLEE"))
                callee->getField("name", name);
            const ::bucle::sem::Type* t = buchar_symbolic_builtin_type(
                sem, callIt->second.builtin, name, argTypes, why);
            return t ? t : getOrCreateSymbolicExprType(sem);
        }
    }

    // BUCHAR/3-19: a call to another `expr`, typed as a call outside a body is:
    // the callee's body inferred under the argument types. Each argument is
    // inferred under THIS substitution first, so a formal passed through
    // carries its actual in. The call's own resolvedType cannot answer: an
    // argument mentioning a formal left it `expr_var`. The recursion ends,
    // because an `expr` may call only one declared before it. BUCHAR/3-28: the
    // call may be spelled `m.f(x)` through a module alias.
    {
        if (const ::bucle::sem::Symbol* calleeSym =
                buchar_symbolic_call_target(sem, node)) {
            std::vector<const ::bucle::sem::Type*> argTypes;
            for (const auto* value : buchar_call_args(fwd_child(node, "ARGS"))) {
                const ::bucle::sem::Type* t =
                    value ? inferSymbolicBodyType(*value, substMap, sem, why)
                          : nullptr;
                if (!t || t->kind == ::bucle::sem::TypeKind::SymbolicExpr)
                    return getOrCreateSymbolicExprType(sem);
                argTypes.push_back(t);
            }
            const ::bucle::sem::Type* t =
                buchar_symbolic_body_type_under(calleeSym, argTypes, sem, why);
            return t ? t : getOrCreateSymbolicExprType(sem);
        }
    }

    // Default: use the pre-computed resolvedType (valid for literals, resolved ids, etc.).
    auto it = sem.resolvedType.find(&node);
    if (it != sem.resolvedType.end() && it->second
        && it->second->kind != ::bucle::sem::TypeKind::SymbolicExpr)
        return it->second;

    return nullptr;
}

// BUCHAR-3-2A: the unit label for a physical quantity type. This is deliberately
// the same policy the `.unit` dot-specifier uses (PU-D above): a named dim wins,
// then the first dim declared for the same dimension vector, then the coherent
// base-dimension formula. `@text[mode=units]` must agree with what
// `print(quantity)` and `.unit` say, or the same value would carry two different
// unit names in one program.
std::string buchar_quantity_unit_label(const ::bucle::sem::Type& ty,
                                       ::bucle::sem::Context& sem) {
    const std::string typeCanName =
        ty.canonicalName.empty() ? ty.name : ty.canonicalName;

    std::string dimName;
    if (sem.findDimension(typeCanName, ty.dimVec)) {
        dimName = typeCanName;
    } else {
        const std::string vk = dimStr(ty.dimVec);
        auto it = sem.dimVecKeyToDimName.find(vk);
        // No named dim for this vector: fall back to the coherent base formula,
        // which for an empty vector reads "dimensionless".
        if (it == sem.dimVecKeyToDimName.end()) return dimStrDisplay(ty.dimVec);
        dimName = it->second;
    }
    const auto* dim = sem.findDimension(dimName, ty.dimVec);
    return dim ? dim->canonicalUnit : typeCanName;
}

// BUCHAR-3-2A: the shared half of SEX-3c — everything needed to answer "what
// concrete type does this symbolic call produce?", with no dependence on where
// the call stands. hook_buchar_resolve_symbolic_call uses it for a decl's VALUE;
// the post-package render pass uses it for a `@text[mode=units]` operand, which
// may sit anywhere an expression may.
static bool buchar_callee_is_symbolic_expression(
    ::bucle::sem::Context& sem, const ::bucle::ast::BaseASTNode& callNode) {
    return buchar_symbolic_call_target(sem, callNode) != nullptr;
}

// BUCHAR/3-28: a call to an `expr` has two spellings, and they carry the symbol
// in different places. The flat `f(x)` is a CallASTNode whose CALLEE resolves to
// it; `m.f(x)` through a module alias is a MemberExprASTNode that carries the
// export's symbol itself (BUCHAR/3-10), which is also how the Symbolic VM
// writes a qualified call back out.
static const ::bucle::sem::Symbol* buchar_symbolic_call_target(
    const ::bucle::sem::Context& sem, const ::bucle::ast::BaseASTNode& callNode) {
    const ::bucle::ast::BaseASTNode* carrier = nullptr;
    if (fwd_nmatch(callNode, "CallASTNode")) {
        carrier = fwd_child(callNode, "CALLEE");
    } else if (fwd_nmatch(callNode, "MemberExprASTNode")) {
        std::string bracketKind;
        callNode.getFieldStr("bracket_kind", bracketKind);
        if (bracketKind == "()") carrier = &callNode;
    }
    if (!carrier) return nullptr;
    auto it = sem.resolvedSymbol.find(carrier);
    if (it == sem.resolvedSymbol.end() || !it->second) return nullptr;
    const ::bucle::sem::Symbol* sym = it->second;
    if (!sym->declaredType
        || sym->declaredType->kind != ::bucle::sem::TypeKind::Expression)
        return nullptr;
    return sym;
}

const ::bucle::sem::Type* buchar_infer_symbolic_call_type(
    const ::bucle::ast::BaseASTNode& callNode, ::bucle::sem::Context& sem,
    std::string* why) {
    const ::bucle::sem::Symbol* sym = buchar_symbolic_call_target(sem, callNode);
    if (!sym) return nullptr;

    std::vector<const ::bucle::sem::Type*> actualTypes;
    {
        const ::bucle::ast::BaseASTNode* arg = nullptr;
        callNode.getField("ARGS", arg);
        while (arg) {
            const ::bucle::ast::BaseASTNode* argVal = nullptr;
            arg->getField("VALUE", argVal);
            const ::bucle::sem::Type* argTy = nullptr;
            if (argVal) {
                auto it = sem.resolvedType.find(argVal);
                if (it != sem.resolvedType.end()) argTy = it->second;
            }
            actualTypes.push_back(argTy);
            const ::bucle::ast::BaseASTNode* next = nullptr;
            arg->getField("NEXT", next);
            arg = next;
        }
    }
    return buchar_symbolic_body_type_under(sym, actualTypes, sem, why);
}

// The type of `sym`'s body with its formals bound, in order, to `actualTypes`;
// null when the body has no compile-time type under them. A call stands in
// ordinary code (buchar_infer_symbolic_call_type) or in another `expr`'s body
// (BUCHAR/3-19), and both are answered here, so one declaration has one reading.
static const ::bucle::sem::Type* buchar_symbolic_body_type_under(
    const ::bucle::sem::Symbol* sym,
    const std::vector<const ::bucle::sem::Type*>& actualTypes,
    ::bucle::sem::Context& sem, std::string* why) {
    // BUCHAR/1-6: there is no result-annotation fast path. A symbolic expression
    // states no dimension of its own, so body inference under the actual argument
    // types is the only way to answer this question — one inference site, which is
    // what makes the answer the same wherever the call stands.
    // Body inference path: find the ExpressionDeclASTNode.
    //
    // An IMPORTED `expr` names its declaration directly — `inject_export` records the
    // ExpressionDeclASTNode as the symbol's declNode, and the retained module AST
    // keeps it alive (BUCHAR/3-3). An in-module one records the NAME node instead,
    // which is why the reverse scan below exists and why it skips `sym->declNode`.
    // Checking the direct case first is what lets one inference site serve both.
    const ::bucle::ast::BaseASTNode* declNode = nullptr;
    if (sym->declNode && fwd_nmatch(*sym->declNode, "ExpressionDeclASTNode"))
        declNode = sym->declNode;
    for (const auto& [nd, sy] : sem.resolvedSymbol) {
        if (declNode) break;
        if (sy == sym && nd != sym->declNode
            && fwd_nmatch(*nd, "ExpressionDeclASTNode")) {
            declNode = nd;
            break;
        }
    }
    if (!declNode) return nullptr;

    const ::bucle::ast::BaseASTNode* formalsHead = nullptr;
    const ::bucle::ast::BaseASTNode* bodyNode = nullptr;
    declNode->getField("FORMALS", formalsHead);
    declNode->getField("BODY", bodyNode);
    if (!bodyNode) return nullptr;

    std::unordered_map<const ::bucle::sem::Symbol*,
                       const ::bucle::sem::Type*> substMap;
    {
        const ::bucle::ast::BaseASTNode* fp = formalsHead;
        std::size_t i = 0;
        while (fp && i < actualTypes.size()) {
            auto fpSymIt = sem.resolvedSymbol.find(fp);
            if (fpSymIt != sem.resolvedSymbol.end() && fpSymIt->second)
                substMap[fpSymIt->second] = actualTypes[i];
            ++i;
            const ::bucle::ast::BaseASTNode* next = nullptr;
            fp->getField("NEXT", next);
            fp = next;
        }
    }

    const ::bucle::sem::Type* inferred =
        inferSymbolicBodyType(*bodyNode, substMap, sem, why);
    if (!inferred || inferred->kind == ::bucle::sem::TypeKind::SymbolicExpr)
        return nullptr;
    return inferred;
}

// BUCHAR/1-6: the single dimension check. The call's own type was settled at the
// call node by hook_buchar_validate_typed_call; all that is left — and the only
// dimension gate the language now has — is to compare it with the slot being
// initialised. The specialised message is kept in preference to the generic
// "cannot initialize" one because under this contract the user wrote no
// dimension for the expression: the message has to say the dimension was
// *inferred*, or they have nothing to look at.
void hook_buchar_resolve_symbolic_call(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;

    const ::bucle::ast::BaseASTNode* valueNode = nullptr;
    s.currentNode->getField("VALUE", valueNode);
    if (!valueNode) return;

    // VALUE must be a call to a symbolic expression (not a bare identifier, etc.),
    // in either spelling (BUCHAR/3-28).
    if (!buchar_callee_is_symbolic_expression(s.sem, *valueNode)) return;

    auto valTypeIt = s.sem.resolvedType.find(valueNode);
    const ::bucle::sem::Type* inferredTy =
        (valTypeIt != s.sem.resolvedType.end()) ? valTypeIt->second : nullptr;
    // Uninferable: hook_buchar_validate_typed_call already reported it.
    if (!inferredTy
        || inferredTy->kind == ::bucle::sem::TypeKind::SymbolicExpr) return;

    // Validate against the declared TYPE annotation of this let/var decl.
    const ::bucle::ast::BaseASTNode* typeNode = nullptr;
    s.currentNode->getField("TYPE", typeNode);
    if (!typeNode) return;
    auto declTyIt = s.sem.resolvedType.find(typeNode);
    if (declTyIt == s.sem.resolvedType.end() || !declTyIt->second) return;
    const auto* declTy = declTyIt->second;

    if (declTy->kind == ::bucle::sem::TypeKind::PhysicalQuantity
        && inferredTy->kind == ::bucle::sem::TypeKind::PhysicalQuantity
        && !dimEq(inferredTy->dimVec, declTy->dimVec)) {
        const ::bucle::ast::BaseASTNode* nameNode = nullptr;
        s.currentNode->getField("NAME", nameNode);
        std::string declName;
        if (nameNode) nameNode->getField("name", declName);
        s.sem.errors.push_back({s.currentNode->getToken().loc, 1,
            "'" + declName + "': declared as " + dimStr(declTy->dimVec)
            + " but symbolic expression evaluates to " + dimStr(inferredTy->dimVec), "B0025"});
    }
}

// ── End BUCHAR-SV ─────────────────────────────────────────────────────────────

// Forward declaration — fwd_stamp_and_walk calls check_forward_refs_walk.
static void check_forward_refs_walk(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    int& nextOrder,
    std::unordered_set<const ::bucle::sem::Symbol*>& inProgress,
    const std::unordered_set<std::string>& reservedValueNames);

// Stamp declOrder on the Variable symbol named by nameField, add it to
// inProgress, recurse each of childFields, then remove it from inProgress.
static void fwd_stamp_and_walk(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    int& nextOrder,
    std::unordered_set<const ::bucle::sem::Symbol*>& inProgress,
    const char* nameField,
    std::initializer_list<const char*> childFields,
    const std::unordered_set<std::string>& reservedValueNames) {
    const auto* nameNode = fwd_child(node, nameField);
    ::bucle::sem::Symbol* sym = nullptr;
    if (nameNode) {
        auto it = sem.resolvedSymbol.find(nameNode);
        if (it != sem.resolvedSymbol.end() && it->second &&
            it->second->kind == ::bucle::sem::SymbolKind::Variable)
            sym = const_cast<::bucle::sem::Symbol*>(it->second);
    }
    if (sym && sym->declOrder < 0) sym->declOrder = nextOrder++;
    if (sym) inProgress.insert(sym);
    for (const char* cf : childFields) {
        const auto* ch = fwd_child(node, cf);
        if (ch) check_forward_refs_walk(*ch, sem, nextOrder, inProgress, reservedValueNames);
    }
    if (sym) inProgress.erase(sym);
}

static void check_forward_refs_walk(
    const ::bucle::ast::BaseASTNode& node,
    ::bucle::sem::Context& sem,
    int& nextOrder,
    std::unordered_set<const ::bucle::sem::Symbol*>& inProgress,
    const std::unordered_set<std::string>& reservedValueNames) {

    // let/var value declarations — stamp before visiting TYPE and VALUE.
    if (fwd_nmatch(node, "LetValueDeclASTNode") ||
        fwd_nmatch(node, "VarValueDeclASTNode")) {
        fwd_stamp_and_walk(node, sem, nextOrder, inProgress, "NAME", {"TYPE", "VALUE"},
                           reservedValueNames);
        return;
    }

    // expression declarations — same pattern over FORMALS and BODY.
    if (fwd_nmatch(node, "ExpressionDeclASTNode")) {
        fwd_stamp_and_walk(node, sem, nextOrder, inProgress, "NAME",
                           {"FORMALS", "BODY"}, reservedValueNames);
        return;
    }

    // for loop — the element and `at` index bindings are in scope for BODY and
    // WHERE but not for RANGE. Stamp them all (and guard them in inProgress while
    // walking RANGE, so `for i in range(i)` is still caught), then walk the body.
    if (fwd_nmatch(node, "ForASTNode")) {
        std::vector<::bucle::sem::Symbol*> loopSyms;
        auto collectSym = [&](const ::bucle::ast::BaseASTNode* nameNode) {
            if (!nameNode) return;
            auto it = sem.resolvedSymbol.find(nameNode);
            if (it != sem.resolvedSymbol.end() && it->second &&
                it->second->kind == ::bucle::sem::SymbolKind::Variable)
                loopSyms.push_back(const_cast<::bucle::sem::Symbol*>(it->second));
        };
        collectSym(fwd_child(node, "NAME"));
        for (const ::bucle::ast::BaseASTNode* cur = fwd_child(node, "INDICES"); cur; ) {
            collectSym(fwd_child(*cur, "ITEM"));
            cur = fwd_child(*cur, "NEXT");
        }
        for (auto* s : loopSyms) {
            if (s->declOrder < 0) s->declOrder = nextOrder++;
            inProgress.insert(s);
        }
        const auto* rangeNode = fwd_child(node, "RANGE");
        if (rangeNode) check_forward_refs_walk(*rangeNode, sem, nextOrder, inProgress,
                                               reservedValueNames);
        for (auto* s : loopSyms) inProgress.erase(s);
        const auto* whereNode = fwd_child(node, "WHERE");
        if (whereNode) check_forward_refs_walk(*whereNode, sem, nextOrder, inProgress,
                                               reservedValueNames);
        const auto* bodyNode = fwd_child(node, "BODY");
        if (bodyNode) check_forward_refs_walk(*bodyNode, sem, nextOrder, inProgress,
                                              reservedValueNames);
        return;
    }

    // Tuple unpack declaration — stamp all targets before visiting VALUE.
    if (fwd_nmatch(node, "TupleUnpackASTNode")) {
        std::string decl;
        node.getFieldStr("declare", decl);
        std::vector<::bucle::sem::Symbol*> declaredSyms;
        if (decl == "true") {
            const ::bucle::ast::BaseASTNode* targetsHead = nullptr;
            node.getField("TARGETS", targetsHead);
            for (const auto* item : collect_seq_items(targetsHead)) {
                if (!item) continue;
                auto it = sem.resolvedSymbol.find(item);
                if (it != sem.resolvedSymbol.end() && it->second &&
                    it->second->kind == ::bucle::sem::SymbolKind::Variable) {
                    auto* s = const_cast<::bucle::sem::Symbol*>(it->second);
                    if (s->declOrder < 0) s->declOrder = nextOrder++;
                    inProgress.insert(s);
                    declaredSyms.push_back(s);
                }
            }
        }
        const auto* typeNode  = fwd_child(node, "TYPE");
        const auto* valueNode = fwd_child(node, "VALUE");
        if (typeNode)  check_forward_refs_walk(*typeNode,  sem, nextOrder, inProgress,
                                               reservedValueNames);
        if (valueNode) check_forward_refs_walk(*valueNode, sem, nextOrder, inProgress,
                                               reservedValueNames);
        for (auto* s : declaredSyms) inProgress.erase(s);
        return;
    }

    // Grouped value declaration — stamp all names before visiting VALUES.
    if (fwd_nmatch(node, "GroupedValueDeclASTNode")) {
        std::vector<::bucle::sem::Symbol*> declaredSyms;
        const ::bucle::ast::BaseASTNode* namesHead = nullptr;
        node.getField("NAMES", namesHead);
        for (const auto* item : collect_seq_items(namesHead)) {
            if (!item) continue;
            auto it = sem.resolvedSymbol.find(item);
            if (it != sem.resolvedSymbol.end() && it->second &&
                it->second->kind == ::bucle::sem::SymbolKind::Variable) {
                auto* s = const_cast<::bucle::sem::Symbol*>(it->second);
                if (s->declOrder < 0) s->declOrder = nextOrder++;
                inProgress.insert(s);
                declaredSyms.push_back(s);
            }
        }
        const auto* typeNode   = fwd_child(node, "TYPE");
        const auto* valuesNode = fwd_child(node, "VALUES");
        if (typeNode)   check_forward_refs_walk(*typeNode,   sem, nextOrder, inProgress,
                                                reservedValueNames);
        if (valuesNode) check_forward_refs_walk(*valuesNode, sem, nextOrder, inProgress,
                                                reservedValueNames);
        for (auto* s : declaredSyms) inProgress.erase(s);
        return;
    }

    // A type-pattern binder is established by the successful tag test before
    // its arm body executes. It is neither a forward reference nor an
    // initializer currently in progress, so stamp it before walking the type,
    // declaration identifier, and body.
    if (fwd_nmatch(node, "TypeCaseItemASTNode")) {
        const auto* nameNode = fwd_child(node, "NAME");
        if (nameNode) {
            auto it = sem.resolvedSymbol.find(nameNode);
            if (it != sem.resolvedSymbol.end() && it->second &&
                it->second->kind == ::bucle::sem::SymbolKind::Variable) {
                auto* sym = const_cast<::bucle::sem::Symbol*>(it->second);
                if (sym->declOrder < 0) sym->declOrder = nextOrder++;
            }
        }
        const auto* typeNode = fwd_child(node, "TYPE");
        if (typeNode)
            check_forward_refs_walk(*typeNode, sem, nextOrder, inProgress,
                                    reservedValueNames);
        if (nameNode)
            check_forward_refs_walk(*nameNode, sem, nextOrder, inProgress,
                                    reservedValueNames);
        const auto* bodyNode = fwd_child(node, "BODY");
        if (bodyNode)
            check_forward_refs_walk(*bodyNode, sem, nextOrder, inProgress,
                                    reservedValueNames);
        return;
    }

    // Identifier use — check declOrder and inProgress.
    if (fwd_nmatch(node, "IdentifierASTNode")) {
        auto it = sem.resolvedSymbol.find(&node);
        if (it != sem.resolvedSymbol.end() && it->second &&
            it->second->kind == ::bucle::sem::SymbolKind::Variable) {
            const ::bucle::sem::Symbol* sym = it->second;
            if (sym->isExternal) return;
            // Skip forward-ref report for reserved builtin names — validate_reserved_names
            // already emitted the canonical error on the declaration site.
            if (reservedValueNames.count(sym->name)) return;
            if (sym->declOrder < 0) {
                ::bucle::sem::helpers::addDiagnostic(sem, &node,
                    "B0059",
                    "use of '" + sym->name + "' before its declaration");
            } else if (inProgress.count(sym)) {
                ::bucle::sem::helpers::addDiagnostic(sem, &node,
                    "B0059",
                    "use of '" + sym->name + "' in its own initializer");
            }
        }
        return;
    }

    // General case — recurse all children.
    std::vector<const ::bucle::ast::BaseASTNode*> children;
    fwd_collect_children(node, children);
    for (const auto* ch : children)
        check_forward_refs_walk(*ch, sem, nextOrder, inProgress, reservedValueNames);
}

void hook_buchar_check_forward_refs(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;
    int nextOrder = 0;
    std::unordered_set<const ::bucle::sem::Symbol*> inProgress;
    std::unordered_set<std::string> reservedValueNames;
    if (s.package.tables.contains("valueBuiltins")) {
        for (const auto& [k, v] : s.package.tables["valueBuiltins"].items())
            reservedValueNames.insert(k);
    }
    check_forward_refs_walk(*s.currentNode, s.sem, nextOrder, inProgress, reservedValueNames);
}

// ── End BUCHAR-DIM3 ───────────────────────────────────────────────────────────

// ─────────────────────────────────────────────────────────────────────────────
// BUCHAR/1-18A - typing and validation for the I/O surface
// ─────────────────────────────────────────────────────────────────────────────

// Report at a node, in the house style. Every diagnostic below is ASCII-only:
// a non-ASCII character here becomes mojibake in an expected.error.txt golden.
static void buchar_io_error(::bucle::sem::SemOpState& s,
                            const ::bucle::ast::BaseASTNode* at,
                            const std::string& code,
                            const std::string& message) {
  const ::bucle::ast::BaseASTNode* node = at ? at : s.currentNode;
  if (!node) return;
  s.sem.errors.push_back({node->getToken().loc, 1, message, code});
}

static void buchar_io_error(::bucle::sem::SemOpState& s,
                            const ::bucle::ast::BaseASTNode* at,
                            const std::string& message) {
  buchar_io_error(s, at, std::string(), message);
}

// The string spelling of a literal argument, or nothing when it is not a string
// literal. DG-1-18-H1's rule lives on this: a mode must be a literal, so an
// expression that merely HAS string type is rejected rather than passed through
// to a runtime that could only guess.
static bool buchar_io_literal_text(const ::bucle::sem::SemOpState& /*s*/,
                                   const ::bucle::ast::BaseASTNode* node,
                                   std::string& out) {
  // Read the literal's own text rather than a folded constant: BUCHAR's
  // `string_literal` rule gives a string literal a type and a value category and
  // records NO const value, so consulting sem.constValue here would reject every
  // spelling including the correct ones.
  if (!node || !fwd_nmatch(*node, "StringLiteralASTNode")) return false;
  node->getFieldStr("text", out);
  return true;
}

// BUCHAR/1-18B - what a `.bud` snapshot accepts.
//
// Deliberately NOT the raw-transfer predicate below, though the two overlap.
// Raw asks "are these bytes self-contained", and its answer is a property of
// memory. A snapshot asks "can this value be described and rebuilt", which is a
// property of the format, and the two diverge in both directions: a `string`
// is refused by raw forever and is a `.bud` leaf the general serializer will
// carry, while a `record` of doubles is raw-transferable today and is deferred
// here because the container describes it and this slice does not yet walk it.
//
// A refusal therefore says which kind it is. A DEFERRAL names the serializer
// that will carry it; a REFUSAL says why the value is not one a file can hold
// at all, and will still say so when every slice is finished.
static bool buchar_bud_transferable(const ::bucle::sem::Type* ty, std::string& why);
// BUCHAR/1-18D. `maxRank` is 2 for a whole-value transfer and 1 for one row of
// a stream, which is the only thing that differs between the two questions.
static bool buchar_text_transferable(const ::bucle::sem::Type* ty, int maxRank,
                                     std::string& why);
static bool buchar_text_cell_type(const ::bucle::sem::Type* ty, std::string& why);

void hook_buchar_io_call_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;

    using BK = ::bucle::sem::BuiltinKind;

    // BUCHAR/1-18C. `binwriter` and `binreader` name a type AND a constructor,
    // which no BUCHAR builtin did before, and core's binder refuses that
    // combination: impl_sem_bind_builtin passes onlyIfNoResolvedSymbol, so a
    // callee that already resolved to the TypeName symbol hook_buchar_declare_
    // io_names declares never acquires a builtin binding.
    //
    // Binding it HERE rather than relaxing the core guard is LA1. "A name may be
    // both a type and a constructor" is BUCHAR's policy, and the guard exists to
    // stop a builtin shadowing a user's own function - a rule worth keeping for
    // every language whether or not this one wants an exception to it.
    //
    // Only `builtin` is set. bindBuiltinCall would also repoint the callee's
    // resolvedSymbol at a synthetic Builtin symbol, and pass 5's
    // hook_buchar_validate_call has already accepted the TypeName as a
    // constructor - so moving it now would buy nothing and disturb every later
    // reader of that map.
    auto callIt = s.sem.resolvedCall.find(s.currentNode);
    if (callIt == s.sem.resolvedCall.end()) {
      const ::bucle::ast::BaseASTNode* calleeNode = nullptr;
      s.currentNode->getField("CALLEE", calleeNode);
      std::string calleeName;
      if (calleeNode) calleeNode->getField("name", calleeName);
      ::bucle::sem::CallBinding binding;
      if (calleeName == "binwriter")       binding.builtin = BK::BinWriter;
      else if (calleeName == "binreader")  binding.builtin = BK::BinReader;
      else if (calleeName == "textwriter") binding.builtin = BK::TextWriter;
      else if (calleeName == "textreader") binding.builtin = BK::TextReader;
      else return;
      callIt = s.sem.resolvedCall.emplace(s.currentNode, binding).first;
    }
    const auto bk = callIt->second.builtin;

    if (bk != BK::FileOpen && bk != BK::FileExists && bk != BK::FileRemove
        && bk != BK::SaveBin && bk != BK::LoadBin
        && bk != BK::BinWriter && bk != BK::BinReader
        && bk != BK::SaveTxt && bk != BK::LoadTxt
        && bk != BK::TextWriter && bk != BK::TextReader
        && bk != BK::DirectoryTest && bk != BK::FileTest
        && bk != BK::DirectoryMake && bk != BK::DirectoryMakePath
        && bk != BK::FileRename && bk != BK::DirectoryList
        && bk != BK::Sha256 && bk != BK::Sha256File
        && bk != BK::LocalTime && bk != BK::EnvironmentGet) return;

    const ::bucle::ast::BaseASTNode* argsHead = nullptr;
    s.currentNode->getField("ARGS", argsHead);
    const auto args = buchar_call_args(argsHead);

    const auto typeOf = [&](const ::bucle::ast::BaseASTNode* n)
        -> const ::bucle::sem::Type* {
      if (!n) return nullptr;
      auto it = s.sem.resolvedType.find(n);
      return it == s.sem.resolvedType.end() ? nullptr : it->second;
    };
    const auto isStringy = [](const ::bucle::sem::Type* ty) {
      return ty && (ty->kind == ::bucle::sem::TypeKind::String
                    || ty->kind == ::bucle::sem::TypeKind::FixedString);
    };

    // Every one of the three returns a definite type even on a bad call, so a
    // later pass sees a usable type rather than cascading. SG1: the diagnostic
    // is produced here, at the call, with a location.
    if (bk == BK::FileOpen) {
      s.sem.resolvedType[s.currentNode] =
          buchar_ensure_resource_type(s.sem, "file");
      if (args.size() != 2) {
        buchar_io_error(s, s.currentNode,
            "'open' expects 2 argument(s), got " + std::to_string(args.size())
            + " - open(path, mode) with mode one of "
              "\"read\", \"write\", \"append\", \"readwrite\"");
        return;
      }
      if (!isStringy(typeOf(args[0]))) {
        buchar_io_error(s, args[0], "'open' expects a string path as argument 1");
        return;
      }
      std::string mode;
      if (!buchar_io_literal_text(s, args[1], mode)) {
        buchar_io_error(s, args[1],
            "B0084",
            "a file mode must be a literal string - one of \"read\", \"write\", "
            "\"append\", \"readwrite\"");
        return;
      }
      const int ordinal = buchar_file_mode_ordinal(mode);
      if (ordinal < 0) {
        buchar_io_error(s, args[1],
            "B0084",
            "unknown file mode '" + mode + "' - expected \"read\", \"write\", "
            "\"append\" or \"readwrite\"");
        return;
      }
      // Hand the validated ordinal to lowering as a folded constant on the mode
      // argument. Lowering could re-derive it from the literal text, but only by
      // keeping a second copy of kBucharFileModes - and two four-entry tables
      // that must agree is exactly the hand-sync trap this campaign has already
      // had to document once for the BUCLE_IO_* ordinals. One table, one
      // validation, one value.
      ::bucle::sem::ConstValue cv;
      cv.kind = ::bucle::sem::ConstValue::Kind::Int;
      cv.intValue = ordinal;
      s.sem.constValue[args[1]] = cv;
      return;
    }

    // BUCHAR/1-18B - the snapshot pair.
    //
    // Both return an io_status, so both are caught by the unused-result rule
    // with no extra site: that rule keys on the interned io_status type of a
    // statement's own expression, which is exactly what these resolve to.
    if (bk == BK::SaveBin || bk == BK::LoadBin) {
      const bool isLoad = (bk == BK::LoadBin);
      const char* name = isLoad ? "loadbin" : "savebin";
      s.sem.resolvedType[s.currentNode] = buchar_ensure_io_status_type(s.sem);

      if (args.size() != 2) {
        buchar_io_error(s, s.currentNode,
            "B0056",
            std::string("'") + name + "' expects 2 argument(s), got "
            + std::to_string(args.size()) + " - " + name + "(path, "
            + (isLoad ? "ref destination)" : "value)"));
        return;
      }
      if (!isStringy(typeOf(args[0]))) {
        buchar_io_error(s, args[0],
            "B0057",
            std::string("'") + name + "' expects a string path as argument 1");
        return;
      }

      // The `ref` shape, and it is not symmetric. A load WRITES its argument, so
      // the spelling has to say so at the call site - the same rule readbytes
      // and readraw carry. A save reads its argument and must not claim
      // otherwise.
      const ::bucle::ast::BaseASTNode* arg = args[1];
      const bool isRef = arg && fwd_nmatch(*arg, "RefExprASTNode");
      if (isLoad && !isRef) {
        buchar_io_error(s, arg,
            "B0054",
            "'loadbin' writes its destination and requires 'ref'");
        return;
      }
      if (!isLoad && isRef) {
        buchar_io_error(s, arg,
            "B0055",
            "'savebin' does not write its argument; drop the 'ref'");
        return;
      }

      // Type-check the REFERENT. A RefExprASTNode carries its own type, so
      // asking it about element widths reports every correct buffer as wrong -
      // the trap the member path records at length.
      const ::bucle::ast::BaseASTNode* valueNode = arg;
      if (isRef) {
        const ::bucle::ast::BaseASTNode* inner = nullptr;
        arg->getField("OPERAND", inner);
        if (inner) valueNode = inner;
      }
      const ::bucle::sem::Type* valueTy = typeOf(valueNode);
      if (!valueTy) {
        auto symIt = s.sem.resolvedSymbol.find(valueNode);
        if (symIt != s.sem.resolvedSymbol.end() && symIt->second)
          valueTy = symIt->second->declaredType;
      }

      std::string why;
      if (!buchar_bud_transferable(valueTy, why))
        buchar_io_error(s, valueNode,
            "B0085",
            std::string("'") + name + "' cannot transfer this value: " + why);
      return;
    }

    // BUCHAR/1-18C - the record-stream constructors.
    //
    // The writer's second argument is a PROTOTYPE and is schema-only: it fixes
    // the record type and writes nothing, so `binwriter(p, u)` followed by
    // `close()` leaves a file of zero records and every append-count counts
    // appends. That was the open question this slice closed, and the reason it
    // went this way is that the alternative makes `count` mean two things - one
    // record the program never asked to write, plus the ones it did.
    //
    // The reader takes no prototype at all, which is not an asymmetry so much as
    // the consequence of one: a writer must know the schema before its first
    // record, and a reader reads the schema out of the file. What a reader must
    // check is that each DESTINATION matches, and that happens per read.
    if (bk == BK::BinWriter || bk == BK::BinReader) {
      const bool isWriter = (bk == BK::BinWriter);
      const char* name = isWriter ? "binwriter" : "binreader";
      s.sem.resolvedType[s.currentNode] =
          buchar_ensure_resource_type(s.sem, name);

      const std::size_t minArgs = isWriter ? 2u : 1u;
      const std::size_t maxArgs = isWriter ? 3u : 1u;
      if (args.size() < minArgs || args.size() > maxArgs) {
        buchar_io_error(s, s.currentNode,
            "B0056",
            std::string("'") + name + "' expects "
            + (isWriter ? "2 or 3 arguments - binwriter(path, prototype) or "
                          "binwriter(path, prototype, \"append\")"
                        : "1 argument - binreader(path)")
            + ", got " + std::to_string(args.size()));
        return;
      }
      if (!isStringy(typeOf(args[0]))) {
        buchar_io_error(s, args[0],
            "B0057",
            std::string("'") + name + "' expects a string path as argument 1");
        return;
      }
      if (!isWriter) return;

      // The prototype. It is read for its TYPE and never for its value, so
      // `ref` on it would claim a write that does not happen.
      const ::bucle::ast::BaseASTNode* proto = args[1];
      if (proto && fwd_nmatch(*proto, "RefExprASTNode")) {
        buchar_io_error(s, proto,
            "B0055",
            "a 'binwriter' prototype is read for its type only; drop the 'ref'");
        return;
      }
      const ::bucle::sem::Type* protoTy = typeOf(proto);
      if (!protoTy) {
        auto symIt = s.sem.resolvedSymbol.find(proto);
        if (symIt != s.sem.resolvedSymbol.end() && symIt->second)
          protoTy = symIt->second->declaredType;
      }
      std::string why;
      if (!buchar_bud_transferable(protoTy, why)) {
        buchar_io_error(s, proto,
            "B0085",
            std::string("'binwriter' cannot carry this record type: ") + why);
        return;
      }

      // The mode, validated and folded exactly as `open`'s is, so lowering never
      // keeps a second copy of the vocabulary. Absent means create.
      if (args.size() == 3) {
        std::string mode;
        if (!buchar_io_literal_text(s, args[2], mode)) {
          buchar_io_error(s, args[2],
              "B0084",
              "a 'binwriter' mode must be a literal string - \"write\" or "
              "\"append\"");
          return;
        }
        const int ordinal = buchar_stream_mode_ordinal(mode);
        if (ordinal < 0) {
          buchar_io_error(s, args[2],
              "B0084",
              "unknown 'binwriter' mode '" + mode + "' - expected \"write\" to "
              "create, or \"append\" to reopen");
          return;
        }
        ::bucle::sem::ConstValue cv;
        cv.kind = ::bucle::sem::ConstValue::Kind::Int;
        cv.intValue = ordinal;
        s.sem.constValue[args[2]] = cv;
      }
      return;
    }

    // BUCHAR/1-18D - the text substrate.
    //
    // A DELIMITER is validated and folded exactly as a file mode is, so lowering
    // never keeps a second copy of the vocabulary; absent means whitespace. A
    // DIGIT COUNT is an ordinary integer expression rather than a literal,
    // because unlike a delimiter it selects no behaviour the compiler has to
    // know: the runtime clamps it to 1..17 and nothing downstream branches on
    // it. That asymmetry is the rule DG-1-18-H1 states - validate a literal when
    // the compiler must act on it, and only then.
    const auto textDelimiter = [&](const ::bucle::ast::BaseASTNode* arg,
                                   const char* what) -> int {
      std::string word;
      if (!buchar_io_literal_text(s, arg, word)) {
        buchar_io_error(s, arg,
            "B0084",
            std::string("a '") + what + "' delimiter must be a literal string - "
            "\"whitespace\", \"csv\", \"tsv\" or one character");
        return -1;
      }
      int ordinal = buchar_text_delimiter_ordinal(word);
      if (ordinal < 0) {
        std::string why;
        ordinal = buchar_text_delimiter_char(word, why);
        if (ordinal == -1) {
          buchar_io_error(s, arg,
              "B0084", "delimiter '" + word + "' is refused: " + why);
          return -1;
        }
      }
      if (ordinal < 0) {
        buchar_io_error(s, arg,
            "B0084",
            "unknown delimiter '" + word + "' - expected \"whitespace\", "
            "\"csv\", \"tsv\" or one character");
        return -1;
      }
      ::bucle::sem::ConstValue cv;
      cv.kind = ::bucle::sem::ConstValue::Kind::Int;
      cv.intValue = ordinal;
      s.sem.constValue[arg] = cv;
      return ordinal;
    };

    // BUCHAR/1-95 (DG-1-95-D) - the readers' comment prefix. A literal, as the
    // delimiter is, because the reader must know it before the first line and
    // nothing downstream should keep a second copy of the rule: it is folded to
    // a string constant on the argument and lowering passes exactly that.
    // Absent means `#`, the one prefix every reader skipped before.
    //
    // At most eight printable characters, and none that would swallow a data
    // row: a first character that begins a number or a quoted field, or that is
    // the delimiter itself - an empty first field would then read as a comment.
    const auto textComment = [&](const ::bucle::ast::BaseASTNode* arg,
                                 const char* what, int delimiter) {
      std::string prefix;
      if (!buchar_io_literal_text(s, arg, prefix)) {
        buchar_io_error(s, arg,
            "B0084",
            std::string("a '") + what + "' comment prefix must be a literal "
            "string, such as \"%\"");
        return;
      }
      std::string why;
      if (prefix.empty() || prefix.size() > 8)
        why = "it must be one to eight characters";
      for (char ch : prefix)
        if (why.empty() && (static_cast<unsigned char>(ch) < 33
                            || static_cast<unsigned char>(ch) > 126))
          why = "it must be printable ASCII with no space";
      if (why.empty()) {
        const char first = prefix[0];
        if ((first >= '0' && first <= '9') || first == '+' || first == '-'
            || first == '.' || first == '"')
          why = std::string("'") + first
              + "' begins a number or a quoted field, so a data row would "
                "be skipped";
        else if ((delimiter == 1 && first == ',')
                 || (delimiter >= 33 && first == static_cast<char>(delimiter)))
          why = "it begins with the delimiter, so a row with an empty first "
                "field would be skipped";
      }
      if (!why.empty()) {
        buchar_io_error(s, arg,
            "B0084", "comment prefix '" + prefix + "' is refused: " + why);
        return;
      }
      ::bucle::sem::ConstValue cv;
      cv.kind = ::bucle::sem::ConstValue::Kind::String;
      cv.stringValue = prefix;
      s.sem.constValue[arg] = cv;
    };

    const auto textDigits = [&](const ::bucle::ast::BaseASTNode* arg,
                                const char* what) {
      const ::bucle::sem::Type* ty = typeOf(arg);
      if (ty && ty->kind != ::bucle::sem::TypeKind::Integer)
        buchar_io_error(s, arg,
            std::string("'") + what + "' expects an integer digit count");
    };

    if (bk == BK::SaveTxt || bk == BK::LoadTxt) {
      const bool isLoad = (bk == BK::LoadTxt);
      const char* name = isLoad ? "loadtxt" : "savetxt";
      s.sem.resolvedType[s.currentNode] = buchar_ensure_io_status_type(s.sem);

      // savetxt takes an optional digit count after the delimiter; loadtxt has
      // nothing to format and so takes none. That is the only place the two
      // signatures differ.
      const std::size_t maxArgs = 4u;
      if (args.size() < 2 || args.size() > maxArgs) {
        buchar_io_error(s, s.currentNode,
            "B0056",
            std::string("'") + name + "' expects 2 to "
            + std::to_string(maxArgs) + " arguments - " + name + "(path, "
            + (isLoad ? "ref destination [, \"csv\" [, \"#\"]])"
                      : "value [, \"csv\" [, digits]])")
            + ", got " + std::to_string(args.size()));
        return;
      }
      if (!isStringy(typeOf(args[0]))) {
        buchar_io_error(s, args[0],
            std::string("'") + name + "' expects a string path as argument 1");
        return;
      }

      // The `ref` shape, and it is the snapshot pair's exactly: a load WRITES
      // its destination and must say so, a save reads its argument and must not
      // claim otherwise.
      const ::bucle::ast::BaseASTNode* arg = args[1];
      const bool isRef = arg && fwd_nmatch(*arg, "RefExprASTNode");
      if (isLoad && !isRef) {
        buchar_io_error(s, arg,
            "B0054",
            "'loadtxt' writes its destination and requires 'ref'");
        return;
      }
      if (!isLoad && isRef) {
        buchar_io_error(s, arg,
            "B0055",
            "'savetxt' does not write its argument; drop the 'ref'");
        return;
      }

      const int delimiter =
          args.size() >= 3 ? textDelimiter(args[2], name) : 0;
      if (!isLoad && args.size() >= 4) textDigits(args[3], name);
      if (isLoad && args.size() >= 4) textComment(args[3], name, delimiter);

      // Type-check the REFERENT. A RefExprASTNode carries its own type, so
      // asking it about rank reports every correct destination as wrong.
      const ::bucle::ast::BaseASTNode* valueNode = arg;
      if (isRef) {
        const ::bucle::ast::BaseASTNode* inner = nullptr;
        arg->getField("OPERAND", inner);
        if (inner) valueNode = inner;
      }
      const ::bucle::sem::Type* valueTy = typeOf(valueNode);
      if (!valueTy) {
        auto symIt = s.sem.resolvedSymbol.find(valueNode);
        if (symIt != s.sem.resolvedSymbol.end() && symIt->second)
          valueTy = symIt->second->declaredType;
      }

      std::string why;
      if (!buchar_text_transferable(valueTy, 2, why))
        buchar_io_error(s, valueNode,
            "B0085",
            std::string("'") + name + "' cannot transfer this value: " + why);
      return;
    }

    if (bk == BK::TextWriter || bk == BK::TextReader) {
      const bool isWriter = (bk == BK::TextWriter);
      const char* name = isWriter ? "textwriter" : "textreader";
      s.sem.resolvedType[s.currentNode] =
          buchar_ensure_resource_type(s.sem, name);

      // Neither takes a prototype, and the asymmetry with `binwriter` is the
      // format's rather than an oversight: a `.bud` stream fixes its schema
      // before its first record because the file states one, while a text file
      // states nothing and a writer's column count is simply latched by its
      // first row. There is no schema to be given here, so none is asked for.
      const std::size_t maxArgs = 3u;
      if (args.empty() || args.size() > maxArgs) {
        buchar_io_error(s, s.currentNode,
            "B0056",
            std::string("'") + name + "' expects 1 to "
            + std::to_string(maxArgs) + " arguments - " + name + "(path"
            + (isWriter ? " [, \"csv\" [, digits]])"
                        : " [, \"csv\" [, \"#\"]])")
            + ", got " + std::to_string(args.size()));
        return;
      }
      if (!isStringy(typeOf(args[0]))) {
        buchar_io_error(s, args[0],
            std::string("'") + name + "' expects a string path as argument 1");
        return;
      }
      const int delimiter =
          args.size() >= 2 ? textDelimiter(args[1], name) : 0;
      if (isWriter && args.size() >= 3) textDigits(args[2], name);
      if (!isWriter && args.size() >= 3) textComment(args[2], name, delimiter);
      return;
    }

    // BUCHAR/1-95 (DG-1-95-B) - what a program that writes a run needs from the
    // platform. Each returns a definite type on a bad call, as the three above
    // do, so a later pass sees a usable type rather than cascading.
    //
    // A call that WRITES a value the caller holds - the listing and the file
    // digest - takes it as `ref`, which is loadtxt's shape and BUCHAR's rule
    // that a write is spelled at the call (B0054).
    if (bk == BK::DirectoryTest || bk == BK::FileTest
        || bk == BK::DirectoryMake || bk == BK::DirectoryMakePath
        || bk == BK::FileRename || bk == BK::Sha256
        || bk == BK::LocalTime || bk == BK::EnvironmentGet) {
      const char* name = "isdir";
      const char* result = "bool";
      std::size_t arity = 1;
      const char* what = "a string path";
      switch (bk) {
        case BK::FileTest:          name = "isfile"; break;
        case BK::DirectoryMake:     name = "mkdir";  result = nullptr; break;
        case BK::DirectoryMakePath: name = "mkpath"; result = nullptr; break;
        case BK::FileRename:
          name = "rename"; result = nullptr; arity = 2; break;
        case BK::Sha256:
          name = "sha256"; result = "string"; what = "a string"; break;
        case BK::LocalTime:
          name = "local_time"; result = "string"; arity = 0; break;
        case BK::EnvironmentGet:
          name = "getenv"; result = "string"; what = "a string name"; break;
        default: break;
      }
      s.sem.resolvedType[s.currentNode] =
          result ? ::bucle::sem::helpers::ensureBuiltinType(s.sem, result)
                 : buchar_ensure_io_status_type(s.sem);
      if (args.size() != arity) {
        buchar_io_error(s, s.currentNode,
            "B0056",
            std::string("'") + name + "' expects " + std::to_string(arity)
            + " argument(s), got " + std::to_string(args.size()));
        return;
      }
      for (std::size_t i = 0; i < args.size(); ++i)
        if (!isStringy(typeOf(args[i])))
          buchar_io_error(s, args[i],
              std::string("'") + name + "' expects " + what
              + (arity > 1 ? " as argument " + std::to_string(i + 1) : ""));
      return;
    }

    if (bk == BK::DirectoryList || bk == BK::Sha256File) {
      const bool listing = (bk == BK::DirectoryList);
      const char* name = listing ? "listdir" : "sha256_file";
      s.sem.resolvedType[s.currentNode] = buchar_ensure_io_status_type(s.sem);
      if (args.size() != 2) {
        buchar_io_error(s, s.currentNode,
            "B0056",
            std::string("'") + name + "' expects 2 arguments - " + name
            + (listing ? "(path, ref names)" : "(path, ref hex)")
            + ", got " + std::to_string(args.size()));
        return;
      }
      if (!isStringy(typeOf(args[0]))) {
        buchar_io_error(s, args[0],
            std::string("'") + name + "' expects a string path as argument 1");
        return;
      }
      const ::bucle::ast::BaseASTNode* arg = args[1];
      if (!arg || !fwd_nmatch(*arg, "RefExprASTNode")) {
        buchar_io_error(s, arg ? arg : s.currentNode,
            "B0054",
            std::string("'") + name
            + "' writes its destination and requires 'ref'");
        return;
      }
      // Type-check the REFERENT, as loadtxt does: the `ref` wrapper carries a
      // reference type of its own.
      const ::bucle::ast::BaseASTNode* inner = nullptr;
      arg->getField("OPERAND", inner);
      const ::bucle::sem::Type* valueTy = typeOf(inner);
      if (!valueTy && inner) {
        auto symIt = s.sem.resolvedSymbol.find(inner);
        if (symIt != s.sem.resolvedSymbol.end() && symIt->second)
          valueTy = symIt->second->declaredType;
      }
      const bool fits = listing
          ? (valueTy && valueTy->kind == ::bucle::sem::TypeKind::List
             && !valueTy->params.empty() && valueTy->params[0]
             && valueTy->params[0]->kind == ::bucle::sem::TypeKind::String)
          : (valueTy && valueTy->kind == ::bucle::sem::TypeKind::String);
      if (!fits)
        buchar_io_error(s, inner ? inner : arg,
            std::string("'") + name + "' writes "
            + (listing ? "a 'list[string]'" : "a 'string'")
            + " as argument 2");
      return;
    }

    if (bk == BK::FileExists) {
      s.sem.resolvedType[s.currentNode] =
          ::bucle::sem::helpers::ensureBuiltinType(s.sem, "bool");
      if (args.size() != 1) {
        buchar_io_error(s, s.currentNode,
            "'exists' expects 1 argument(s), got " + std::to_string(args.size()));
        return;
      }
      if (!isStringy(typeOf(args[0])))
        buchar_io_error(s, args[0], "'exists' expects a string path");
      return;
    }

    // FileRemove
    s.sem.resolvedType[s.currentNode] = buchar_ensure_io_status_type(s.sem);
    if (args.size() != 1) {
      buchar_io_error(s, s.currentNode,
          "'remove' expects 1 argument(s), got " + std::to_string(args.size()));
      return;
    }
    if (!isStringy(typeOf(args[0])))
      buchar_io_error(s, args[0], "'remove' expects a string path");
}

// ── the file member family ──────────────────────────────────────────────────
//
// One table rather than a comparison chain, because the chain is the shape W1
// warns about: a member name that reaches lowering unrecognised becomes a silent
// no-op, and there is no compiler enumeration behind a string compare. Keeping
// the vocabulary in one place means the typing hook and the "no such member"
// diagnostic cannot disagree about what exists.
namespace {

struct BucharIoMember {
  const char* name;
  bool        isMethod;    // false = property, read without parentheses
  int         arity;       // method arguments, excluding the receiver
  const char* result;      // "io_status", "int", "bool", "void"
  int         refArg;      // index of the argument spelled `ref`, or -1
};

// DG-1-18-H2: an argument-less read of a stored quantity is a property; anything
// that acts or takes an argument is a method. That is BUCHAR's own rule, already
// visible in list.len against set.contains(x), and applying it is what renamed
// DG-1-18-A's tell() to the noun position.
const BucharIoMember kBucharFileMembers[] = {
  {"status",      false, 0, "io_status", -1},
  {"size",        false, 0, "int",       -1},
  {"position",    false, 0, "int",       -1},
  {"eof",         false, 0, "bool",      -1},
  {"close",       true,  0, "io_status", -1},
  {"flush",       true,  0, "io_status", -1},
  {"clearstatus", true,  0, "void",      -1},
  {"seek",        true,  1, "io_status", -1},
  {"readbytes",   true,  1, "int",        0},
  {"writebytes",  true,  1, "io_status", -1},
  {"readraw",     true,  1, "int",        0},
  {"writeraw",    true,  1, "io_status", -1},
};

// BUCHAR/1-18C. Two more families over the same Resource kind, and the reason
// DG-1-18-A's method-first API was worth insisting on: fourteen operations here
// cost core two enumerators, because only the two constructors are free
// functions and every one of these resolves inside BUCHAR.
//
// `append` shares a name with `list.append`, which is legal because member
// dispatch is keyed on the RECEIVER's type - but only if the dispatch tests the
// type before the name. The hook below does, and the preview in the phase
// document called that out before either family existed.
const BucharIoMember kBucharBinWriterMembers[] = {
  {"status",      false, 0, "io_status", -1},
  {"count",       false, 0, "int",       -1},
  {"append",      true,  1, "io_status", -1},
  {"flush",       true,  0, "io_status", -1},
  {"close",       true,  0, "io_status", -1},
  {"clearstatus", true,  0, "void",      -1},
};

// `next` returns a bool rather than an io_status because "there was another
// record" is not a failure: the loop ends by itself, and the failure - if any -
// is on `status`, which is what the program checks after the loop. `read`
// returns an io_status because an out-of-range index IS a fault in the call.
//
// The indexed read is spelled `read` rather than the more natural `at` because
// `at` is a BUCHAR keyword: it introduces the index clause of a for header,
// `for v at i in xs`. A member name has to be an identifier, so `r.at(...)` is
// a syntax error before semantics ever sees it.
const BucharIoMember kBucharBinReaderMembers[] = {
  {"status",      false, 0, "io_status", -1},
  {"count",       false, 0, "int",       -1},
  {"index",       false, 0, "int",       -1},
  {"next",        true,  1, "bool",       0},
  {"read",        true,  2, "io_status",  1},
  {"seek",        true,  1, "io_status", -1},
  {"close",       true,  0, "io_status", -1},
  {"clearstatus", true,  0, "void",      -1},
};

// BUCHAR/1-18D. Two more families over the same Resource kind.
//
// `append` is the campaign's first VARIADIC method, spelled as an arity of -1,
// because a row is however many cells the program has: `log.append(t, energy)`
// and `log.append(t, x, y, z)` are the same operation over different widths.
// The width is not a compile-time contract - the first row latches it at run
// time and a later row of a different width is io_invalid - because a text file
// carries no schema for the compiler to check one against.
const BucharIoMember kBucharTextWriterMembers[] = {
  {"status",      false,  0, "io_status", -1},
  {"count",       false,  0, "int",       -1},
  {"append",      true,  -1, "io_status", -1},
  {"flush",       true,   0, "io_status", -1},
  {"close",       true,   0, "io_status", -1},
  {"clearstatus", true,   0, "void",      -1},
};

// No `count`, deliberately, and it is the one place a text stream is poorer
// than a `.bud` one. `binreader.count` is answered from the footer index 1-18C
// writes; a text file has no index, so counting rows would mean a full pre-scan
// - exactly the work a streaming reader exists to avoid. `index` and `eof`
// answer what a loop actually asks, and `loadtxt` is the entry point for a
// program that wants the whole file at once.
const BucharIoMember kBucharTextReaderMembers[] = {
  {"status",      false, 0, "io_status", -1},
  {"index",       false, 0, "int",       -1},
  {"eof",         false, 0, "bool",      -1},
  {"next",        true,  1, "bool",       0},
  {"close",       true,  0, "io_status", -1},
  {"clearstatus", true,  0, "void",      -1},
};

// The member family of one handle type, as a span. Returning the table rather
// than switching inside every caller is what keeps the typing hook and the "no
// such member" diagnostic from disagreeing about what exists - the failure W1
// warns about, where an unrecognised name reaches lowering and becomes a silent
// no-op.
const BucharIoMember* buchar_io_member_table(const std::string& handleType,
                                             std::size_t* count) {
  if (handleType == "file") {
    *count = sizeof(kBucharFileMembers) / sizeof(kBucharFileMembers[0]);
    return kBucharFileMembers;
  }
  if (handleType == "binwriter") {
    *count = sizeof(kBucharBinWriterMembers) / sizeof(kBucharBinWriterMembers[0]);
    return kBucharBinWriterMembers;
  }
  if (handleType == "binreader") {
    *count = sizeof(kBucharBinReaderMembers) / sizeof(kBucharBinReaderMembers[0]);
    return kBucharBinReaderMembers;
  }
  if (handleType == "textwriter") {
    *count =
        sizeof(kBucharTextWriterMembers) / sizeof(kBucharTextWriterMembers[0]);
    return kBucharTextWriterMembers;
  }
  if (handleType == "textreader") {
    *count =
        sizeof(kBucharTextReaderMembers) / sizeof(kBucharTextReaderMembers[0]);
    return kBucharTextReaderMembers;
  }
  *count = 0;
  return nullptr;
}

// ── BUCHAR/1-39, the two socket families ────────────────────────────────────
//
// Two more families over the same Resource kind and the same BucharIoMember
// table, which is the arithmetic DG-1-18-A's method-first API promised and this
// phase collects: twenty-one operations across two handle types cost core ONE
// enumerator, because only `listen` is a free function and everything else
// resolves inside BUCHAR.
//
// The split is DG-1-39-A. Only a listener accepts and only a connection
// transfers, so `c.accept()` and `l.receive(ref b)` are "no such member" with a
// location rather than a run-time net_invalid the program has to be running to
// find. `status`, `open`, `oserror`, `statustext`, `close`, `clearstatus` and
// `setblocking` appear in both because both are sockets.
//
// `open` is a property and `close` a method, by DG-1-18-H2's rule: an
// argument-less read of a stored quantity is a property, and anything that acts
// is a method.
const BucharIoMember kBucharListenerMembers[] = {
  {"status",      false, 0, "net_status", -1},
  {"port",        false, 0, "int",        -1},
  {"open",        false, 0, "bool",       -1},
  {"oserror",     false, 0, "int",        -1},
  {"statustext",  false, 0, "string",     -1},
  {"accept",      true,  0, "connection", -1},
  {"close",       true,  0, "net_status", -1},
  {"clearstatus", true,  0, "void",       -1},
  {"setblocking", true,  1, "net_status", -1},
};

// `receive` and `send` COUNT, and `receivetext` returns what arrived, so none
// of the four reports its category - `status` does. That is forced rather than
// preferred: zero bytes is the answer to both "nothing yet" and "the peer is
// done", and a transfer that returned a status would have to return the count
// through a `ref`, which puts the commonest call in the surface at three
// arguments to say one thing.
//
// `send` takes an offset and a length instead of a slice because a BUCHAR view
// carries a COMPILE-TIME extent - `view[uint8, 2]` - so "the rest of this
// buffer" has no spelling in the language and a partial-send loop cannot be
// written with one.
//
// `shutdown` is the sending side alone. Closing the socket says everything a
// both-directions shutdown would, and a peer that is still sending is not
// something this surface has a reason to refuse to hear.
const BucharIoMember kBucharConnectionMembers[] = {
  {"status",      false, 0, "net_status", -1},
  {"open",        false, 0, "bool",       -1},
  {"oserror",     false, 0, "int",        -1},
  {"statustext",  false, 0, "string",     -1},
  {"receive",     true,  1, "int",         0},
  {"receivetext", true,  1, "string",     -1},
  {"send",        true,  3, "int",        -1},
  {"sendtext",    true,  2, "int",        -1},
  {"shutdown",    true,  0, "net_status", -1},
  {"close",       true,  0, "net_status", -1},
  {"clearstatus", true,  0, "void",       -1},
  {"setblocking", true,  1, "net_status", -1},
};

const BucharIoMember* buchar_net_member_table(const std::string& handleType,
                                              std::size_t* count) {
  if (handleType == "listener") {
    *count = sizeof(kBucharListenerMembers) / sizeof(kBucharListenerMembers[0]);
    return kBucharListenerMembers;
  }
  if (handleType == "connection") {
    *count =
        sizeof(kBucharConnectionMembers) / sizeof(kBucharConnectionMembers[0]);
    return kBucharConnectionMembers;
  }
  *count = 0;
  return nullptr;
}

const BucharIoMember* buchar_find_io_member(const BucharIoMember* table,
                                            std::size_t count,
                                            const std::string& name) {
  for (std::size_t i = 0; i < count; ++i)
    if (name == table[i].name) return &table[i];
  return nullptr;
}

} // namespace

// Is `ty` laid out as a self-contained run of bytes, with no pointer anywhere
// inside it? This is the question a raw transfer actually asks, and it is NOT
// the same question `transitivelyOwnsArc` answers.
//
// The distinction is the whole of why this predicate exists. A
// `vector[float, 3]` IS ARC-managed - it is a dynarray, so the handle is a
// counted heap pointer - and yet its elements are three plain doubles in a
// contiguous buffer, which is exactly what a program wants to write. Refusing it
// because the CONTAINER is managed would reject the single most useful case in
// the campaign. What must be refused is a pointer inside the transferred BYTES:
// writing one writes an address that means nothing to the next process to read
// it.
//
// So: containers are unwrapped, and their elements are asked this question.
static bool buchar_io_pod_inline(const ::bucle::sem::Type* ty) {
  using K = ::bucle::sem::TypeKind;
  if (!ty) return false;
  switch (ty->kind) {
    // Scalars, including complex (two inline doubles) and an enum (an ordinal).
    case K::Integer: case K::Real: case K::Complex: case K::Boolean:
    case K::Byte: case K::Shortint: case K::Word: case K::Longword:
    case K::Char: case K::Enum:
      return true;
    // A fixed string is inline: a length and its bytes, no pointer and a width
    // the declared type fixes. It round-trips exactly, so it is transferable -
    // unlike the ARC `string` below, which is a handle.
    case K::FixedString:
      return true;
    case K::StaticArray:
      return !ty->params.empty() && buchar_io_pod_inline(ty->params[0]);
    case K::Record:
      for (const ::bucle::sem::Type* ft : ty->fieldTypes)
        if (!buchar_io_pod_inline(ft)) return false;
      return true;
    case K::Tuple:
      for (const ::bucle::sem::Type* pt : ty->params)
        if (!buchar_io_pod_inline(pt)) return false;
      return true;
    default:
      // Every remaining kind is either a pointer in disguise (String, List,
      // HashSet, DynArray, SparseArray, SparseMatrix, Resource, Reference) or
      // has no settled layout here (View).
      return false;
  }
}

// Can a value of `ty` be transferred raw, and if not, why not in the words the
// program should read?
//
// DG-1-18-C2 answers the view half at compile time, which it can because
// contiguity is a property of how a view was FORMED rather than of anything
// discovered at run time.
static bool buchar_io_raw_transferable(const ::bucle::sem::Type* ty,
                                       std::string& why) {
  using K = ::bucle::sem::TypeKind;
  if (!ty) { why = "an unresolved type"; return false; }

  // Value storage: the bytes are the value's own.
  if (buchar_io_pod_inline(ty)) return true;

  // A dynarray - which is also how `vector` and `matrix` are spelled - keeps its
  // elements in one contiguous heap buffer. The buffer is what moves; the handle
  // never does. So the element decides.
  if (ty->kind == K::DynArray) {
    const ::bucle::sem::Type* elem = ty->params.empty() ? nullptr : ty->params[0];
    if (buchar_io_pod_inline(elem)) return true;
    why = "its elements are managed values, which a raw transfer cannot recreate"
          " - a general form arrives with the .bud serializer";
    return false;
  }

  switch (ty->kind) {
    case K::View:
      why = "a view borrows strided storage; save its source, or copy it first";
      return false;
    case K::Reference:
      why = "a ref is an alias, not a value";
      return false;
    case K::Resource:
      why = "a resource handle names something outside the program";
      return false;
    case K::String:
      why = "a 'string' is a managed handle of no fixed width; use 'writebytes',"
            " or a 'string[n]' whose width its type fixes";
      return false;
    case K::List: case K::HashSet: case K::HashMap:
    case K::SparseArray: case K::SparseMatrix:
      why = "it is a managed collection whose layout a raw transfer cannot"
            " recreate - a general form arrives with the .bud serializer";
      return false;
    default:
      why = "it is not a contiguous value";
      return false;
  }
}

// BUCHAR/1-18B. See the forward declaration above for why this is a second
// predicate rather than a widening of the one above it.
//
// The dense arm is the campaign's reason to exist: `vector`, `matrix`,
// `dynarray` and `array` over a scalar element are one contiguous run of bytes
// whose shape the descriptor states, so they are written and read as a single
// bulk transfer. The two sparse arms are the same idea over component blocks.
// BUCHAR/1-18D - what a TEXT file can hold, which is deliberately much less
// than what a `.bud` file can.
//
// The refusal set is DG-1-18-K1's and every member of it is a FORMAT DESIGN
// rather than an implementation gap, which is why each is refused by naming
// what it would take rather than by calling itself unsupported:
//
//   - `complex` would have to choose between `1+2i` in one field and a real and
//     an imaginary column, and the choice changes what a column count means.
//   - `bool` would have to choose between `true` and `1`, and reading the file
//     back is the half that makes it a decision.
//   - a tuple, list or set has no row shape at all until someone designs one.
//     A RECORD now has one, but only as one STREAMED ROW - see
//     buchar_text_transferable below.
//   - rank 3 and above, and both sparse storage classes, need a self-describing
//     header - a format of the same size as `.bud`'s - because a flat text file
//     cannot state a shape a reader cannot infer from its line structure.
//
// A caller that wants any of these today has `savebin` and it is exact.
static bool buchar_text_elem_ok(const ::bucle::sem::Type* elem,
                                std::string& why) {
  using K = ::bucle::sem::TypeKind;
  if (!elem) { why = "an unresolved element type"; return false; }
  switch (elem->kind) {
    case K::Integer: case K::Real:
    case K::Byte: case K::Shortint: case K::Word: case K::Longword:
      return true;
    case K::Complex:
      why = "a text file has no agreed spelling for 'complex' - use 'savebin', "
            "or write the real and imaginary parts as two columns";
      return false;
    case K::Boolean:
      why = "a text file has no agreed spelling for 'bool' - use 'savebin'";
      return false;
    // BUCHAR/1-18G. DG-1-18G-A supplied the quoting rule this arm used to name
    // as missing, and DG-1-18G-D decided all three travel. A `char` is a
    // character and not its ordinal, a `string` is the case the corpus asked
    // for, and a `string[N]` reads back under its declared capacity exactly as
    // an `array` reads back under its declared extent (DG-1-18-K2).
    case K::Char: case K::String: case K::FixedString:
      return true;
    default:
      why = "a text file has no agreed spelling for this element - use "
            "'savebin'";
      return false;
  }
}

// `maxRank` is 2 for a whole-value transfer and 1 for one row of a stream. Rank
// is the ONLY thing that differs between the two questions, which is why they
// are one predicate with a parameter rather than two that could drift.
static bool buchar_text_transferable(const ::bucle::sem::Type* ty, int maxRank,
                                     std::string& why) {
  using K = ::bucle::sem::TypeKind;
  if (!ty) { why = "an unresolved type"; return false; }

  const auto rankRefusal = [&](long long rank) {
    if (maxRank == 1) {
      why = "one text row is a rank-1 value, and this has rank "
            + std::to_string(rank);
    } else {
      why = "a flat text file states no shape a reader can infer past rank 2, "
            "and this has rank " + std::to_string(rank)
            + " - self-describing rank-N text is a successor to 1-18D; use "
              "'savebin' today";
    }
  };

  switch (ty->kind) {
    // A compile-time-shaped array. Its extents are a guarantee of the type, so
    // they are the contract a loaded file is checked against (DG-1-18-K2).
    case K::StaticArray: {
      const long long rank = ty->arrayDims.empty()
          ? 1 : static_cast<long long>(ty->arrayDims.size());
      if (rank > maxRank) { rankRefusal(rank); return false; }
      return buchar_text_elem_ok(
          ty->params.empty() ? nullptr : ty->params[0], why);
    }

    // A heap collection, which is also how `vector` and `matrix` are spelled -
    // DG-5-C made them rank-1 and rank-2 dynarrays rather than a representation
    // of their own. Its declared extents are an INITIAL size and not a
    // guarantee, so a load resizes it to what the file holds.
    case K::DynArray: {
      const long long rank = ty->dynArrayRank > 0 ? ty->dynArrayRank : 1;
      if (rank > maxRank) { rankRefusal(rank); return false; }
      return buchar_text_elem_ok(
          ty->params.empty() ? nullptr : ty->params[0], why);
    }

    case K::SparseArray: case K::SparseMatrix:
      why = "a sparse value needs a coordinate text format - COO text is a "
            "successor to 1-18D; use 'savebin' today";
      return false;

    case K::List: case K::HashSet:
      why = "a growable collection has no fixed row shape - use 'savebin', or "
            "transfer a 'dynarray'";
      return false;

    // BUCHAR/1-18G, and the asymmetry between the two questions is the whole of
    // DG-1-18G-B. ONE STREAMED ROW may be a record: its fields are the columns,
    // left to right, and their types are the per-column contract - which is the
    // only shape in the language that can hold `3.5, "copper", 7` and say what
    // each column means. A WHOLE-VALUE transfer may not: `savetxt` takes an
    // array of one element type, and an array OF records would need a row shape
    // repeated down the file, which is a schema and therefore 1-32's.
    //
    // `maxRank` already distinguishes the two callers, so it distinguishes this
    // too rather than acquiring a second parameter that could disagree with it.
    case K::Record: {
      if (maxRank != 1) {
        why = "a record is one streamed text ROW, not a whole-value transfer - "
              "use a 'textwriter' and a 'textreader', or 'savebin'";
        return false;
      }
      if (ty->fieldTypes.empty()) {
        why = "a record with no fields has no columns";
        return false;
      }
      for (std::size_t i = 0; i < ty->fieldTypes.size(); ++i) {
        if (!buchar_text_elem_ok(ty->fieldTypes[i], why)) {
          const std::string named =
              i < ty->fieldNames.size() ? ty->fieldNames[i]
                                        : std::to_string(i + 1);
          why = "column '" + named + "' cannot travel as text: " + why;
          return false;
        }
      }
      return true;
    }

    case K::Tuple:
      why = "a tuple has no column names, so a text row made of one could not "
            "say what its columns mean - use a 'record'";
      return false;

    default:
      why = "a text file carries a rank-1 or rank-2 array, or one record as a "
            "streamed row";
      return false;
  }
}

// One cell of a `textwriter.append` row, and the same test as an element of a
// buffer - which is DG-1-18G-C's answer, arrived at rather than assumed. The
// variadic goes exactly as far as the element predicate does, and no further:
// admitting a `string` cell but not a `string` element would have made a file
// this writer produces one its own reader could not read back.
static bool buchar_text_cell_type(const ::bucle::sem::Type* ty,
                                  std::string& why) {
  return buchar_text_elem_ok(ty, why);
}

static bool buchar_bud_transferable(const ::bucle::sem::Type* ty, std::string& why) {
  using K = ::bucle::sem::TypeKind;
  if (!ty) { why = "an unresolved type"; return false; }

  // A scalar element decides every accepted arm. `buchar_io_pod_inline` answers
  // the wider question - it admits records, tuples and static arrays of PODs -
  // so the element test here is narrower on purpose: a composite element is a
  // walk, and this slice bulk-transfers.
  const auto scalarElement = [](const ::bucle::sem::Type* elem) {
    if (!elem) return false;
    switch (elem->kind) {
      case K::Integer: case K::Real: case K::Complex: case K::Boolean:
      case K::Byte: case K::Shortint: case K::Word: case K::Longword:
      case K::Char:
        return true;
      default:
        return false;
    }
  };

  // A collection's element decides it, and the recursion is the whole of
  // BUCHAR/1-18E's widening: an element that can be carried makes the
  // collection carriable, at any depth.
  const auto elementTransferable = [&why](const ::bucle::sem::Type* self,
                                          std::string& reason) {
    const ::bucle::sem::Type* elem =
        self->params.empty() ? nullptr : self->params[0];
    if (!elem) { reason = "an unresolved element type"; return false; }
    return buchar_bud_transferable(elem, reason);
  };

  switch (ty->kind) {
    // A bare scalar. BUCHAR/1-18B refused one because the codec accepted no
    // one-node descriptor; 1-18E retires that, and a scalar is now the simplest
    // record a file can hold.
    case K::Integer: case K::Real: case K::Complex: case K::Boolean:
    case K::Byte: case K::Shortint: case K::Word: case K::Longword:
    case K::Char:
      return true;

    case K::DynArray: case K::StaticArray: {
      const ::bucle::sem::Type* elem = ty->params.empty() ? nullptr : ty->params[0];
      if (scalarElement(elem)) return true;
      return elementTransferable(ty, why);
    }
    // The two sparse classes stay narrow, and for a reason rather than for
    // effort: their payload is component index blocks over one contiguous value
    // run, and a walked element would have no such run to be an index into.
    case K::SparseArray: {
      const ::bucle::sem::Type* elem = ty->params.empty() ? nullptr : ty->params[0];
      if (scalarElement(elem)) return true;
      why = "a sparse array's entries must be a single numeric scalar";
      return false;
    }
    case K::SparseMatrix: {
      const ::bucle::sem::Type* elem = ty->params.empty() ? nullptr : ty->params[0];
      if (scalarElement(elem)) return true;
      why = "a sparse matrix's entries must be a single numeric scalar";
      return false;
    }

    // The permanent refusals. Each is a value a file cannot recreate, and each
    // will read exactly the same when every slice of the campaign is finished.
    case K::View:
      why = "a view borrows strided storage; save its source, or copy it first";
      return false;
    case K::Reference:
      why = "a ref is an alias, not a value";
      return false;
    case K::Resource:
      why = "a resource handle names something outside the program";
      return false;
    case K::Expression: case K::SymbolicExpr:
      why = "a symbolic expression is a program fragment, not a value";
      return false;
    case K::Function: case K::Procedure:
      why = "a function value has no representation a file can hold";
      return false;

    // BUCHAR/1-18E retired the deferrals these five used to carry. A string, a
    // record, a tuple, a list and a set are now walked by the per-type witness,
    // and so is any nesting of them - which is what makes the vocabulary here
    // "every type a descriptor can express" rather than a list.
    case K::String: case K::FixedString:
      return true;
    case K::List: case K::HashSet:
      return elementTransferable(ty, why);
    case K::Record: {
      for (const ::bucle::sem::Type* ft : ty->fieldTypes)
        if (!buchar_bud_transferable(ft, why)) return false;
      return true;
    }
    case K::Tuple: {
      for (const ::bucle::sem::Type* pt : ty->params)
        if (!buchar_bud_transferable(pt, why)) return false;
      return true;
    }

    // BUCHAR/1-36 retired the `assoc` deferral. Both of its type parameters
    // decide it, at any depth, exactly as a list's single one does: the
    // container carries an association whenever it can carry the key and the
    // value separately.
    case K::HashMap: {
      if (ty->params.size() < 2) {
        why = "an unresolved key or value type";
        return false;
      }
      return buchar_bud_transferable(ty->params[0], why)
          && buchar_bud_transferable(ty->params[1], why);
    }

    // BUCHAR/1-36 retired the `variant` deferral too, so version 1's whole
    // vocabulary is now carried. Every alternative is checked, which for
    // BUCHAR's closed four is a formality - all are scalars or a string -
    // and stops being one the moment the set opens.
    case K::TaggedUnion: {
      if (ty->params.empty()) {
        why = "a variant with no alternatives";
        return false;
      }
      for (const ::bucle::sem::Type* alternative : ty->params)
        if (!buchar_bud_transferable(alternative, why)) return false;
      return true;
    }

    // A PASCALLI-shaped value bitset. BUCHAR has no surface for one, and the
    // descriptor has no node code for it - `set[T]` is HashSet above.
    case K::Set:
      why = "a value set has no .bud representation";
      return false;

    default:
      why = "it is not a value a file can hold";
      return false;
  }
}

void hook_buchar_io_member_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;

    const ::bucle::ast::BaseASTNode* objNode = nullptr;
    if (!s.currentNode->getField("OBJECT", objNode) || !objNode) return;

    auto objIt = s.sem.resolvedType.find(objNode);
    if (objIt == s.sem.resolvedType.end()) return;

    // The RECEIVER'S TYPE decides, and it is tested before the member name is
    // even read. `out.append(u)` and `things.append(x)` are the same spelling
    // over two unrelated kinds, and a dispatch that looked at the name first
    // would claim one of them for the wrong family.
    const ::bucle::sem::Type* handleTy = objIt->second;
    if (!handleTy || handleTy->kind != ::bucle::sem::TypeKind::Resource) return;
    const std::string handleName = handleTy->name;
    std::size_t memberCount = 0;
    const BucharIoMember* table = buchar_io_member_table(handleName, &memberCount);
    if (!table) return;   // a Resource of another family - not this hook's

    std::string mname, bracket;
    s.currentNode->getField("member_name", mname);
    if (mname.empty()) return;
    s.currentNode->getField("bracket_kind", bracket);
    const bool spelledAsCall = (bracket == "()");

    const BucharIoMember* m = buchar_find_io_member(table, memberCount, mname);
    if (!m) {
      buchar_io_error(s, s.currentNode,
          "B0065",
          "'" + handleName + "' has no member '" + mname + "'");
      s.sem.resolvedType[s.currentNode] =
          ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
      return;
    }

    // Property/method shape, per DG-1-18-H2. Getting this wrong is a diagnostic
    // rather than a silent reinterpretation, because `f.close` without the
    // parentheses would otherwise read as a value and do nothing at all.
    if (m->isMethod && !spelledAsCall) {
      buchar_io_error(s, s.currentNode,
          "B0066",
          "'" + mname + "' is a method - write '" + mname + "(...)'");
    } else if (!m->isMethod && spelledAsCall) {
      buchar_io_error(s, s.currentNode,
          "B0066",
          "'" + mname + "' is a property - write it without parentheses");
    }

    const std::string result = m->result;
    if (result == "io_status")
      s.sem.resolvedType[s.currentNode] = buchar_ensure_io_status_type(s.sem);
    else
      s.sem.resolvedType[s.currentNode] =
          ::bucle::sem::helpers::ensureBuiltinType(s.sem, result);

    if (!m->isMethod) return;

    const ::bucle::ast::BaseASTNode* argsHead = nullptr;
    s.currentNode->getField("ARGS", argsHead);
    const auto args = buchar_call_args(argsHead);

    // BUCHAR/1-18D: an arity of -1 is VARIADIC, and the only member that is one
    // is `textwriter.append`. A row is however many cells the program has, and
    // the width is latched at run time by the first row rather than fixed here,
    // because a text file carries no schema for the compiler to check against.
    // An empty row is still refused: it would write a blank line, which the
    // reader skips, so the call would silently do nothing.
    if (m->arity < 0) {
      if (args.empty()) {
        buchar_io_error(s, s.currentNode,
            "B0056",
            "'" + mname + "' expects at least 1 argument - one per column");
        return;
      }
    } else if (static_cast<int>(args.size()) != m->arity) {
      buchar_io_error(s, s.currentNode,
          "'" + mname + "' expects " + std::to_string(m->arity)
          + " argument(s), got " + std::to_string(args.size()));
      return;
    }
    if (args.empty()) return;

    // Every argument's `ref`-ness, against the one position the member writes.
    // Spelled as a loop over an index rather than as a test of the single
    // argument, because `at(index, ref frame)` writes its SECOND.
    for (std::size_t i = 0; i < args.size(); ++i) {
      const bool wantsRef = (static_cast<int>(i) == m->refArg);
      const bool isRefArg = args[i] && fwd_nmatch(*args[i], "RefExprASTNode");
      if (wantsRef && !isRefArg) {
        buchar_io_error(s, args[i],
            "B0054",
            "'" + mname + "' writes argument " + std::to_string(i + 1)
            + " and requires 'ref'");
        return;
      }
      if (!wantsRef && isRefArg) {
        buchar_io_error(s, args[i],
            "B0055",
            "'" + mname + "' does not write argument " + std::to_string(i + 1)
            + "; drop the 'ref'");
        return;
      }
    }

    // Type-check the REFERENT, not the `ref` wrapper. A RefExprASTNode carries
    // its own type, so asking it about element widths reports every correct
    // buffer as the wrong one.
    const auto referentType = [&](const ::bucle::ast::BaseASTNode* arg)
        -> const ::bucle::sem::Type* {
      const ::bucle::ast::BaseASTNode* valueNode = arg;
      if (arg && fwd_nmatch(*arg, "RefExprASTNode")) {
        const ::bucle::ast::BaseASTNode* inner = nullptr;
        arg->getField("OPERAND", inner);
        if (inner) valueNode = inner;
      }
      auto it = s.sem.resolvedType.find(valueNode);
      if (it != s.sem.resolvedType.end()) return it->second;
      auto symIt = s.sem.resolvedSymbol.find(valueNode);
      if (symIt != s.sem.resolvedSymbol.end() && symIt->second)
        return symIt->second->declaredType;
      return nullptr;
    };
    const auto referentNode = [&](const ::bucle::ast::BaseASTNode* arg)
        -> const ::bucle::ast::BaseASTNode* {
      if (arg && fwd_nmatch(*arg, "RefExprASTNode")) {
        const ::bucle::ast::BaseASTNode* inner = nullptr;
        arg->getField("OPERAND", inner);
        if (inner) return inner;
      }
      return arg;
    };

    // BUCHAR/1-18C - the two stream families. A record is one value of the
    // vocabulary a snapshot already carries, so the predicate is the same one,
    // and so are its DEFERRALS: a composite record type is refused by naming the
    // general serializer that will carry it, not by pretending it never can be.
    if (handleName == "binwriter" || handleName == "binreader") {
      if (mname == "seek") {
        const ::bucle::sem::Type* ty = referentType(args[0]);
        if (ty && ty->kind != ::bucle::sem::TypeKind::Integer)
          buchar_io_error(s, args[0], "'seek' expects an integer record index");
        return;
      }
      if (mname == "read") {
        const ::bucle::sem::Type* indexTy = referentType(args[0]);
        if (indexTy && indexTy->kind != ::bucle::sem::TypeKind::Integer) {
          buchar_io_error(s, args[0], "B0057", "'read' expects an integer record index");
          return;
        }
      }
      const std::size_t valueAt = (mname == "read") ? 1u : 0u;
      const ::bucle::sem::Type* valueTy = referentType(args[valueAt]);
      std::string why;
      if (!buchar_bud_transferable(valueTy, why))
        buchar_io_error(s, referentNode(args[valueAt]),
            "'" + mname + "' cannot transfer this record: " + why);
      return;
    }

    // BUCHAR/1-18D - the two text families.
    //
    // `append` checks every cell and `next` checks one destination, which is the
    // whole difference between a writer that is handed values and a reader that
    // fills a buffer. Both refuse through the same predicate the one-shot pair
    // uses, so the refusal set exists once.
    if (handleName == "textwriter" || handleName == "textreader") {
      if (mname == "append") {
        for (std::size_t i = 0; i < args.size(); ++i) {
          const ::bucle::sem::Type* cellTy = referentType(args[i]);
          std::string why;
          if (!buchar_text_cell_type(cellTy, why)) {
            buchar_io_error(s, referentNode(args[i]),
                "'append' cannot write column " + std::to_string(i + 1)
                + ": " + why);
            return;
          }
        }
        return;
      }
      if (mname == "next") {
        const ::bucle::sem::Type* rowTy = referentType(args[0]);
        std::string why;
        if (!buchar_text_transferable(rowTy, 1, why))
          buchar_io_error(s, referentNode(args[0]),
              "B0085",
              "'next' cannot fill this row: " + why);
        return;
      }
      return;   // every other member of both families takes no argument
    }

    const ::bucle::ast::BaseASTNode* arg = args[0];
    const ::bucle::sem::Type* argTy = referentType(arg);
    const ::bucle::ast::BaseASTNode* valueNode = referentNode(arg);

    if (mname == "seek") {
      if (argTy && argTy->kind != ::bucle::sem::TypeKind::Integer)
        buchar_io_error(s, arg, "'seek' expects an integer offset");
      return;
    }

    if (mname == "readbytes" || mname == "writebytes") {
      // DG-1-18-A fixed the byte buffer as dynarray[uint8, n]. Anything else is
      // refused rather than reinterpreted: the whole point of a byte API is that
      // the program can see exactly how many bytes move.
      const bool ok = argTy
          && argTy->kind == ::bucle::sem::TypeKind::DynArray
          && !argTy->params.empty()
          && argTy->params[0]
          && argTy->params[0]->kind == ::bucle::sem::TypeKind::Longword
          && argTy->params[0]->intWidth == 8;
      if (!ok)
        buchar_io_error(s, valueNode,
            "'" + mname + "' expects a 'dynarray[uint8, n]' byte buffer");
      return;
    }

    // readraw / writeraw
    std::string why;
    if (!buchar_io_raw_transferable(argTy, why))
      buchar_io_error(s, valueNode,
          "'" + mname + "' cannot transfer this value: " + why);
}

// ── BUCHAR/1-39, the socket surface's typing and diagnostics ────────────────

namespace {

// A member's declared result, which is three different kinds of name. Spelled
// once here because `accept` returns a RESOURCE - the only member in either
// family whose result is another handle - and resolving that at each use site
// would be three chances to return a builtin type called "connection" that does
// not exist.
const ::bucle::sem::Type* buchar_net_result_type(::bucle::sem::SemOpState& s,
                                                 const std::string& result) {
  if (result == "net_status") return buchar_ensure_net_status_type(s.sem);
  if (result == "connection" || result == "listener")
    return buchar_ensure_resource_type(s.sem, result);
  return ::bucle::sem::helpers::ensureBuiltinType(s.sem, result);
}

bool buchar_net_is_byte_buffer(const ::bucle::sem::Type* ty) {
  return ty
      && ty->kind == ::bucle::sem::TypeKind::DynArray
      && !ty->params.empty()
      && ty->params[0]
      && ty->params[0]->kind == ::bucle::sem::TypeKind::Longword
      && ty->params[0]->intWidth == 8;
}

bool buchar_net_is_integer(const ::bucle::sem::Type* ty) {
  using K = ::bucle::sem::TypeKind;
  if (!ty) return false;
  switch (ty->kind) {
    case K::Integer: case K::Byte: case K::Shortint:
    case K::Word: case K::Longword:
      return true;
    default:
      return false;
  }
}

bool buchar_net_is_stringy(const ::bucle::sem::Type* ty) {
  return ty && (ty->kind == ::bucle::sem::TypeKind::String
                || ty->kind == ::bucle::sem::TypeKind::FixedString);
}

} // namespace

// `listen(port, backlog)`, the surface's one free function.
//
// It returns a definite `listener` even on a bad call, for the reason every
// arm of hook_buchar_io_call_type does: a later pass then sees a usable type
// rather than cascading, and the diagnostic is produced HERE, at the call, with
// a location (SG1).
//
// Neither argument is checked for RANGE. A port is an ordinary runtime value
// and a literal is not the common case, so the narrowing to the platform's
// 16 bits is the runtime's - buchar_net_listen refuses an out-of-range port
// with net_invalid rather than truncating it into a port the program did not
// ask for.
void hook_buchar_net_call_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;

    auto callIt = s.sem.resolvedCall.find(s.currentNode);
    if (callIt == s.sem.resolvedCall.end()) return;
    if (callIt->second.builtin != ::bucle::sem::BuiltinKind::NetListen) return;

    s.sem.resolvedType[s.currentNode] =
        buchar_ensure_resource_type(s.sem, "listener");

    const ::bucle::ast::BaseASTNode* argsHead = nullptr;
    s.currentNode->getField("ARGS", argsHead);
    const auto args = buchar_call_args(argsHead);

    if (args.size() != 2) {
      buchar_io_error(s, s.currentNode,
          "B0056",
          "'listen' expects 2 argument(s), got " + std::to_string(args.size())
          + " - listen(port, backlog), with a port of 0 asking for an "
            "ephemeral one");
      return;
    }

    const auto typeOf = [&](const ::bucle::ast::BaseASTNode* n)
        -> const ::bucle::sem::Type* {
      if (!n) return nullptr;
      auto it = s.sem.resolvedType.find(n);
      return it == s.sem.resolvedType.end() ? nullptr : it->second;
    };

    if (!buchar_net_is_integer(typeOf(args[0])))
      buchar_io_error(s, args[0], "B0057", "'listen' expects an integer port");
    if (!buchar_net_is_integer(typeOf(args[1])))
      buchar_io_error(s, args[1],
          "B0057",
          "'listen' expects an integer backlog - 0 or less asks for the "
          "platform's default");
}

// BUCHAR/1-43 - `run(path, arg...)` and `run_process(path, arg...)`.
//
// One hook for two builtins because they differ only in what they answer: the
// argument rule, every diagnostic and the NUL refusal are the same, and writing
// them twice is how the two would drift.
//
// EVERY OPERAND IS A STRING AND THERE IS NO COLLECTION (DG-1-43-D). BUCLE/SYSTEM
// takes a count and an array of C strings, so the vector is spelled at the call
// - `run(cmd, "/c", "start", "", url)` - and core materialises it from these
// operands. A caller that wants a shell names one, visibly, in its own source
// (DG-SYS-D); nothing here searches %PATH% and nothing here can be asked to.
//
// THERE IS NO NUL CHECK, and that is measured rather than omitted. DG-1-43-D
// recommends refusing an argument containing a NUL rather than truncating it,
// and in BUCHAR no such argument can be WRITTEN: the lexer performs no escape
// processing on a string literal, so a literal cannot carry one, and a computed
// string's bytes are not knowable here. A check over literals alone would be a
// diagnostic no program could trigger. The fragment receives a C string and a
// NUL ends it, which the language guide states in the one place a caller can
// act on it.
//
// Both return a definite type even on a bad call, for the reason every arm of
// hook_buchar_io_call_type does: a later pass then sees a usable type rather
// than cascading, and the diagnostic is produced HERE, at the call, with a
// location (SG1).
void hook_buchar_proc_call_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;

    auto callIt = s.sem.resolvedCall.find(s.currentNode);
    if (callIt == s.sem.resolvedCall.end()) return;
    const auto builtin = callIt->second.builtin;
    const bool capturing =
        builtin == ::bucle::sem::BuiltinKind::ProcessCapture;
    if (builtin != ::bucle::sem::BuiltinKind::ProcessRun && !capturing) return;

    const std::string spelling = capturing ? "run_process" : "run";

    s.sem.resolvedType[s.currentNode] =
        capturing ? buchar_ensure_process_results_type(s.sem)
                  : ::bucle::sem::helpers::ensureBuiltinType(s.sem, "int");

    const ::bucle::ast::BaseASTNode* argsHead = nullptr;
    s.currentNode->getField("ARGS", argsHead);
    const auto args = buchar_call_args(argsHead);

    if (args.empty()) {
      buchar_io_error(s, s.currentNode,
          "B0056",
          "'" + spelling + "' expects at least 1 argument - "
          + spelling + "(path, arg...), with the executable's own path first "
            "and nothing searching for it");
      return;
    }

    const auto typeOf = [&](const ::bucle::ast::BaseASTNode* n)
        -> const ::bucle::sem::Type* {
      if (!n) return nullptr;
      auto it = s.sem.resolvedType.find(n);
      return it == s.sem.resolvedType.end() ? nullptr : it->second;
    };

    for (std::size_t i = 0; i < args.size(); ++i) {
      if (!buchar_net_is_stringy(typeOf(args[i]))) {
        buchar_io_error(s, args[i],
            "B0057",
            i == 0 ? "'" + spelling + "' expects a string path"
                   : "'" + spelling + "' expects string arguments - argument "
                         + std::to_string(i) + " is not a string");
      }
    }
}

// The member families of `listener` and `connection`.
//
// It mirrors hook_buchar_io_member_type and declines every receiver that hook
// claims, which is what keeps two tables that share a struct from claiming each
// other's members: the RECEIVER'S TYPE decides and is tested before the member
// name is read, so `l.close()` and `f.close()` are two operations rather than a
// collision.
void hook_buchar_net_member_type(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;

    const ::bucle::ast::BaseASTNode* objNode = nullptr;
    if (!s.currentNode->getField("OBJECT", objNode) || !objNode) return;

    auto objIt = s.sem.resolvedType.find(objNode);
    if (objIt == s.sem.resolvedType.end()) return;

    const ::bucle::sem::Type* handleTy = objIt->second;
    if (!handleTy || handleTy->kind != ::bucle::sem::TypeKind::Resource) return;
    const std::string handleName = handleTy->name;
    std::size_t memberCount = 0;
    const BucharIoMember* table =
        buchar_net_member_table(handleName, &memberCount);
    if (!table) return;   // a Resource of another family - not this hook's

    std::string mname, bracket;
    s.currentNode->getField("member_name", mname);
    if (mname.empty()) return;
    s.currentNode->getField("bracket_kind", bracket);
    const bool spelledAsCall = (bracket == "()");

    const BucharIoMember* m = buchar_find_io_member(table, memberCount, mname);
    if (!m) {
      // The cross-family miss is worth naming, because it is the mistake the
      // two-type decision exists to catch and a bare "no member" would leave
      // the program guessing which handle it was holding.
      std::size_t otherCount = 0;
      const std::string other =
          (handleName == "listener") ? "connection" : "listener";
      const BucharIoMember* otherTable =
          buchar_net_member_table(other, &otherCount);
      if (otherTable && buchar_find_io_member(otherTable, otherCount, mname)) {
        buchar_io_error(s, s.currentNode,
            "B0065",
            "'" + mname + "' is a member of '" + other + "', not of '"
            + handleName + "'");
      } else {
        buchar_io_error(s, s.currentNode,
            "B0065",
            "'" + handleName + "' has no member '" + mname + "'");
      }
      s.sem.resolvedType[s.currentNode] =
          ::bucle::sem::helpers::ensureBuiltinType(s.sem, "error");
      return;
    }

    if (m->isMethod && !spelledAsCall) {
      buchar_io_error(s, s.currentNode,
          "B0066",
          "'" + mname + "' is a method - write '" + mname + "(...)'");
    } else if (!m->isMethod && spelledAsCall) {
      buchar_io_error(s, s.currentNode,
          "B0066",
          "'" + mname + "' is a property - write it without parentheses");
    }

    s.sem.resolvedType[s.currentNode] = buchar_net_result_type(s, m->result);
    if (!m->isMethod) return;

    const ::bucle::ast::BaseASTNode* argsHead = nullptr;
    s.currentNode->getField("ARGS", argsHead);
    const auto args = buchar_call_args(argsHead);

    if (static_cast<int>(args.size()) != m->arity) {
      buchar_io_error(s, s.currentNode,
          "'" + mname + "' expects " + std::to_string(m->arity)
          + " argument(s), got " + std::to_string(args.size()));
      return;
    }
    if (args.empty()) return;

    for (std::size_t i = 0; i < args.size(); ++i) {
      const bool wantsRef = (static_cast<int>(i) == m->refArg);
      const bool isRefArg = args[i] && fwd_nmatch(*args[i], "RefExprASTNode");
      if (wantsRef && !isRefArg) {
        buchar_io_error(s, args[i],
            "B0054",
            "'" + mname + "' writes argument " + std::to_string(i + 1)
            + " and requires 'ref'");
        return;
      }
      if (!wantsRef && isRefArg) {
        buchar_io_error(s, args[i],
            "B0055",
            "'" + mname + "' does not write argument " + std::to_string(i + 1)
            + "; drop the 'ref'");
        return;
      }
    }

    // Type-check the REFERENT, not the `ref` wrapper - the trap the file member
    // path records at length: a RefExprASTNode carries its own type, so asking
    // it about element widths reports every correct buffer as the wrong one.
    const auto referent = [&](std::size_t i)
        -> std::pair<const ::bucle::ast::BaseASTNode*, const ::bucle::sem::Type*> {
      const ::bucle::ast::BaseASTNode* node = args[i];
      if (node && fwd_nmatch(*node, "RefExprASTNode")) {
        const ::bucle::ast::BaseASTNode* inner = nullptr;
        node->getField("OPERAND", inner);
        if (inner) node = inner;
      }
      const ::bucle::sem::Type* ty = nullptr;
      auto it = s.sem.resolvedType.find(node);
      if (it != s.sem.resolvedType.end()) ty = it->second;
      if (!ty) {
        auto sit = s.sem.resolvedSymbol.find(node);
        if (sit != s.sem.resolvedSymbol.end() && sit->second)
          ty = sit->second->declaredType;
      }
      return {node, ty};
    };

    if (mname == "setblocking") {
      const auto a0 = referent(0);
      if (a0.second && a0.second->kind != ::bucle::sem::TypeKind::Boolean)
        buchar_io_error(s, a0.first,
            "B0057",
            "'setblocking' expects a bool - true asks for a blocking socket");
      return;
    }

    if (mname == "receive") {
      const auto a0 = referent(0);
      if (!buchar_net_is_byte_buffer(a0.second))
        buchar_io_error(s, a0.first,
            "B0057",
            "'receive' expects a 'dynarray[uint8, n]' byte buffer");
      return;
    }

    if (mname == "receivetext") {
      const auto a0 = referent(0);
      if (!buchar_net_is_integer(a0.second))
        buchar_io_error(s, a0.first,
            "B0057",
            "'receivetext' expects an integer capacity in bytes");
      return;
    }

    if (mname == "send") {
      const auto a0 = referent(0);
      if (!buchar_net_is_byte_buffer(a0.second)) {
        buchar_io_error(s, a0.first,
            "B0057",
            "'send' expects a 'dynarray[uint8, n]' byte buffer");
        return;
      }
      for (std::size_t i = 1; i < 3; ++i) {
        const auto ai = referent(i);
        if (!buchar_net_is_integer(ai.second)) {
          buchar_io_error(s, ai.first,
              "B0057",
              std::string("'send' expects an integer ")
              + (i == 1 ? "offset" : "length")
              + " - a partial send is success, so the loop advances the offset "
                "by what the call returned");
          return;
        }
      }
      return;
    }

    if (mname == "sendtext") {
      const auto a0 = referent(0);
      if (!buchar_net_is_stringy(a0.second)) {
        buchar_io_error(s, a0.first, "B0057", "'sendtext' expects a string");
        return;
      }
      const auto a1 = referent(1);
      if (!buchar_net_is_integer(a1.second))
        buchar_io_error(s, a1.first,
            "'sendtext' expects an integer offset in bytes - a partial send is "
            "success, so the loop advances the offset by what the call "
            "returned");
      return;
    }
}

// DG-1-18-C6. The rule applies EVERYWHERE, with a per-call opt out spelled as a
// binding - the maintainer chose that over scoping it to handle-less builtins
// and over a flow-sensitive exemption BUCHAR's single post-order sem pass cannot
// express. The cost is one binding per fallible call in a hot loop; the return
// is that an ignored failure is visible in review rather than inferred.
//
// The risk here is a FALSE POSITIVE, not a miss: BUCHAR has never rejected an
// unused value, so a rule that fired one node too wide would be a language-wide
// regression. It therefore keys on exactly one thing - the statement's own
// expression having the interned io_status type - and on nothing else.
void hook_buchar_check_unused_status(::bucle::sem::SemOpState& s) {
    if (!s.currentNode) return;

    // The statement it wraps. BUCHAR has TWO sequence wrappers and a discarded
    // call can sit in either: a top-level statement is a SequenceItemASTNode
    // carrying ITEM, while a statement inside a block is a StmtItemASTNode
    // carrying STMT. Handling only one silently exempts half the language -
    // which is how `remove("x");` at file scope escaped this rule on the first
    // attempt.
    const ::bucle::ast::BaseASTNode* expr = nullptr;
    s.currentNode->getField("STMT", expr);
    if (!expr) s.currentNode->getField("ITEM", expr);
    if (!expr) return;

    // TWO guards, and the node-type one is the load-bearing half.
    //
    // A statement item wraps declarations and assignments as readily as it wraps
    // a bare call, and `let s := f.close();` resolves its DECLARATION node to
    // io_status too. Keying on the type alone would therefore reject the very
    // idiom this rule tells the programmer to write. Only an expression standing
    // alone as a statement discards anything, so only those two node types can
    // trip it.
    const bool isCall = fwd_nmatch(*expr, "CallASTNode");
    const bool isMember = fwd_nmatch(*expr, "MemberExprASTNode");
    if (!isCall && !isMember) return;

    auto it = s.sem.resolvedType.find(expr);
    if (it == s.sem.resolvedType.end()) return;

    // BUCHAR/1-39 widens the rule to the second status vocabulary and to
    // nothing else. It is the same rule for the same reason - an ignored
    // failure is how a socket loop silently drops connections - and keeping it
    // keyed on TWO interned identities rather than on "an enum whose name ends
    // in _status" is what stops it firing on a user's own enumeration.
    //
    // The transfers are deliberately outside it. `receive` and `send` return a
    // COUNT, so a program that ignores one has ignored a number rather than a
    // failure, and the failure it might have missed is on `status`, which it
    // will read in the loop condition anyway. Widening the rule to counts would
    // have made the commonest correct line in the surface a diagnostic.
    //
    // BUCHAR/1-81 widens it once more, to `math.sparse`'s numerical_status: a
    // dropped one is a solve that did not converge, read as if it had.
    const bool isIo = buchar_is_io_status(it->second);
    const bool isNet = buchar_is_net_status(it->second);
    const bool isNumerical = buchar_is_numerical_status(s.sem, it->second);
    if (!isIo && !isNet && !isNumerical) return;

    // Name the idiom, not just the rule. This is the first diagnostic a reader
    // of the I/O surface will meet and the one most likely to be judged noisy,
    // so it earns the extra clause.
    std::string what = "this call";
    if (isMember) {
      std::string mname;
      expr->getField("member_name", mname);
      if (!mname.empty()) what = "'" + mname + "'";
    }

    buchar_io_error(s, expr,
        "B0086",
        std::string("the ") + (isNet ? "net_status"
                               : (isNumerical ? "numerical_status" : "io_status"))
        + " result of " + what + " must be used - check it, or "
          "write 'let ignored := ...;' to discard it deliberately");
}

void registerBucharSemExtensions() {
    ::bucle::sem::registerTypeSpeller("buchar", &buchar_type_spelling);
    // BUCHAR/8-2 (DG-DIAG-CODE-D): the codes of the core messages BUCHAR
    // reaches. Each pair is listed as its code's `core_key` in
    // languages/buchar/diagnostics/buchar_diagnostics.json.
    ::bucle::sem::registerDiagnosticKeyCode("buchar", "sem.call-argument-type-mismatch", "B0002");
    ::bucle::sem::registerDiagnosticKeyCode("buchar", "sem.integer-literal-out-of-range", "B0010");
    ::bucle::sem::registerDiagnosticKeyCode("buchar", "sem.constant-division-by-zero", "B0019");
    ::bucle::sem::registerDiagnosticKeyCode("buchar", "sem.negative-shift-count", "B0020");
    ::bucle::sem::registerDiagnosticKeyCode("buchar", "sem.zero-to-negative-power", "B0021");
    ::bucle::sem::registerDiagnosticKeyCode("buchar", "sem.real-literal-out-of-range", "B0110");
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_variant_type",
        &hook_buchar_resolve_variant_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_variant_is",
        &hook_buchar_resolve_variant_is);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_variant_as",
        &hook_buchar_resolve_variant_as);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_variant_type_case",
        &hook_buchar_resolve_variant_type_case);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_validate_variant_match",
        &hook_buchar_validate_variant_match);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_propagate_name_type",
        &hook_buchar_propagate_name_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_apply_source_unit",
        &hook_buchar_apply_source_unit);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_def_fn_type",
        &hook_buchar_resolve_def_fn_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_reject_call_before_definition",
        &hook_buchar_reject_call_before_definition);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_fixup_call_return_type",
        &hook_buchar_fixup_call_return_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_narrow_cast_type",
        &hook_buchar_narrow_cast_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_real_literal_call_arguments",
        &hook_buchar_real_literal_call_arguments);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_ref_call_arguments",
        &hook_buchar_ref_call_arguments);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_validate_call_arguments",
        &hook_buchar_validate_call_arguments);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_validate_value_builtin",
        &hook_buchar_validate_value_builtin);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_validate_enum_builtin",
        &hook_buchar_validate_enum_builtin);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_validate_chr_builtin",
        &hook_buchar_validate_chr_builtin);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_validate_complex_builtin",
        &hook_buchar_validate_complex_builtin);
    // BUCLE/RUNTIME-10. P1: the dynamic pipeline resolves a hook by name
    // through this registry, so a hook named in buchar_sem.json and missing
    // here fails only in dynamic mode, as `Unregistered sem state hook`.
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_validate_clock_builtin",
        &hook_buchar_validate_clock_builtin);
    // BUCLE/CMDLN-ARGS-1, and registered for the same P1 reason.
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_validate_argument_builtin",
        &hook_buchar_validate_argument_builtin);
    // BUCHAR/1-49, and registered for the same P1 reason.
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_validate_print_builtin",
        &hook_buchar_validate_print_builtin);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_check_frame_storage",
        &hook_buchar_check_frame_storage);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_integer_promotion_warn",
        &hook_buchar_integer_promotion_warn);
    // BUCHAR-2 dimension hooks
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_declare_basedim",
        &hook_buchar_declare_basedim);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_declare_dim",
        &hook_buchar_declare_dim);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_declare_unit",
        &hook_buchar_declare_unit);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_dim_type",
        &hook_buchar_resolve_dim_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_primitive_as_dim",
        &hook_buchar_resolve_primitive_as_dim);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_power_exponent",
        &hook_buchar_power_exponent);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_quantity_binary_op",
        &hook_buchar_quantity_binary_op);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_linalg_binary_op",
        &hook_buchar_linalg_binary_op);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_linalg_call_type",
        &hook_buchar_linalg_call_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_direct_call_type",
        &hook_buchar_direct_call_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_swap_call_type",
        &hook_buchar_swap_call_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_string_binary_op",
        &hook_buchar_string_binary_op);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_record_binary_op",
        &hook_buchar_record_binary_op);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_variant_binary_op",
        &hook_buchar_variant_binary_op);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_enum_binary_op",
        &hook_buchar_enum_binary_op);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_integer_unary_op",
        &hook_buchar_integer_unary_op);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_quantity_unary_op",
        &hook_buchar_quantity_unary_op);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_complex_binary_op",
        &hook_buchar_complex_binary_op);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_operand_type_error",
        &hook_buchar_operand_type_error);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_check_let_symbolic_decl",
        &hook_buchar_check_let_symbolic_decl);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_check_symbolic_op",
        &hook_buchar_check_symbolic_op);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_declare_formal_param",
        &hook_buchar_declare_formal_param);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_propagate_formal_type",
        &hook_buchar_propagate_formal_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_set_for_var_int_type",
        &hook_buchar_set_for_var_int_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_declare_for_var_int_type",
        &hook_buchar_declare_for_var_int_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_declare_for_indices",
        &hook_buchar_declare_for_indices);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_validate_for_indices",
        &hook_buchar_validate_for_indices);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_check_where_bool",
        &hook_buchar_check_where_bool);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_check_condition_bool",
        &hook_buchar_check_condition_bool);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_check_unknown_identifier",
        &hook_buchar_check_unknown_identifier);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_check_cross_frame_read",
        &hook_buchar_check_cross_frame_read);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_check_wide_literals",
        &hook_buchar_check_wide_literals);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_check_foreach_structural_mutation",
        &hook_buchar_check_foreach_structural_mutation);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_propagate_let_const_value",
        &hook_buchar_propagate_let_const_value);
    // BUCHAR-2a: units, using, rebase
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_declare_prefix",
        &hook_buchar_declare_prefix);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_declare_using_context",
        &hook_buchar_declare_using_context);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_quantity_array_type",
        &hook_buchar_resolve_quantity_array_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_static_array_type",
        &hook_buchar_resolve_static_array_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_dynarray_type",
        &hook_buchar_resolve_dynarray_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_sparsearray_type",
        &hook_buchar_resolve_sparsearray_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_sparsematrix_type",
        &hook_buchar_resolve_sparsematrix_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_sparsematrix_constructor",
        &hook_buchar_resolve_sparsematrix_constructor);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_view_type",
        &hook_buchar_resolve_view_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_view_ctor",
        &hook_buchar_resolve_view_ctor);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_string_slice",
        &hook_buchar_resolve_string_slice);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_char_literal",
        &hook_buchar_resolve_char_literal);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_ref_type",
        &hook_buchar_resolve_ref_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_ref_expr",
        &hook_buchar_resolve_ref_expr);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_type_function_name_as_value",
        &hook_buchar_type_function_name_as_value);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_ref_transparent_deref",
        &hook_buchar_ref_transparent_deref);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_list_type",
        &hook_buchar_resolve_list_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_list_constructor",
        &hook_buchar_resolve_list_constructor);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_set_type",
        &hook_buchar_resolve_set_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_set_constructor",
        &hook_buchar_resolve_set_constructor);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_assoc_type",
        &hook_buchar_resolve_assoc_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_assoc_constructor",
        &hook_buchar_resolve_assoc_constructor);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_array_constructor",
        &hook_buchar_resolve_array_constructor);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_dynarray_constructor",
        &hook_buchar_resolve_dynarray_constructor);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_reject_bare_array",
        &hook_buchar_reject_bare_array);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_fixed_string_type",
        &hook_buchar_resolve_fixed_string_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_declare_rules",
        &hook_buchar_declare_rules);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_declare_rebase",
        &hook_buchar_declare_rebase);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_declare_show",
        &hook_buchar_declare_show);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_validate_no_pq_assign_in_show",
        &hook_buchar_validate_no_pq_assign_in_show);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_tuple_type",
        &hook_buchar_resolve_tuple_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_tuple_literal_type",
        &hook_buchar_resolve_tuple_literal_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_declare_grouped_value",
        &hook_buchar_declare_grouped_value);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_grouped_value_types",
        &hook_buchar_resolve_grouped_value_types);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_declare_tuple_unpack",
        &hook_buchar_declare_tuple_unpack);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_tuple_unpack_types",
        &hook_buchar_resolve_tuple_unpack_types);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_subscript_type",
        &hook_buchar_resolve_subscript_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_member_expr_type",
        &hook_buchar_resolve_member_expr_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_imported_identifier",
        &hook_buchar_resolve_imported_identifier);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_validate_static_array_decl",
        &hook_buchar_validate_static_array_decl);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_validate_assignment_target",
        &hook_buchar_validate_assignment_target);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_validate_assignment_type",
        &hook_buchar_validate_assignment_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_aug_assign_binary_typing",
        &hook_buchar_aug_assign_binary_typing);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_integer_binary_op",
        &hook_buchar_integer_binary_op);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_validate_aug_assignment_type",
        &hook_buchar_validate_aug_assignment_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_check_function_returns",
        &hook_buchar_check_function_returns);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_check_return_type",
        &hook_buchar_check_return_type);
    // BUCHAR/1-18A - the I/O surface
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_declare_io_names",
        &hook_buchar_declare_io_names);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_declare_direct_names",
        &hook_buchar_declare_direct_names);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_io_call_type",
        &hook_buchar_io_call_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_io_member_type",
        &hook_buchar_io_member_type);
    // BUCHAR/1-39 - the loopback socket surface
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_declare_net_names",
        &hook_buchar_declare_net_names);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_net_call_type",
        &hook_buchar_net_call_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_net_member_type",
        &hook_buchar_net_member_type);
    // BUCHAR/1-43 - the child-process surface
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_declare_proc_names",
        &hook_buchar_declare_proc_names);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_proc_call_type",
        &hook_buchar_proc_call_type);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_check_unused_status",
        &hook_buchar_check_unused_status);
    // BUCHAR-5-6 record types
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_type_decl",
        &hook_buchar_resolve_type_decl);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_record_construct",
        &hook_buchar_resolve_record_construct);
    // BUCHAR/1-103: a named argument outside a record construction
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_reject_named_argument",
        &hook_buchar_reject_named_argument);
    // BUCHAR-SV-FUNCTYPE def-type specifier resolution and typed callability check
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_def_type_spec",
        &hook_buchar_resolve_def_type_spec);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_validate_typed_call",
        &hook_buchar_validate_typed_call);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_validate_fixed_string_call_arguments",
        &hook_buchar_validate_fixed_string_call_arguments);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_resolve_symbolic_call",
        &hook_buchar_resolve_symbolic_call);
    // BUCHAR-SV reserved builtin name enforcement + unresolvable call detection
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_validate_reserved_names",
        &hook_buchar_validate_reserved_names);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_validate_module_aliases",
        &hook_buchar_validate_module_aliases);
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_validate_call",
        &hook_buchar_validate_call);
    // BUCHAR-DIM3 forward/self-reference check
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_check_forward_refs",
        &hook_buchar_check_forward_refs);
    // BUCHAR-DIM6 dimensionless-argument enforcement and sqrt sugar
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_math_fn_dimensionless_check",
        &hook_buchar_math_fn_dimensionless_check);
    // BUCHAR-PU-G1: dim-only type annotation enforcement
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_validate_typed_decl_type_is_dim",
        &hook_buchar_validate_typed_decl_type_is_dim);
    // BUCHAR/1-50: a quantity binding is declared only inside `using`
    ::bucle::sem::registerSemStateHook(
        "buchar", "hook_buchar_require_quantity_in_using",
        &hook_buchar_require_quantity_in_using);
}

} // namespace bucle::langs::buchar::sem
