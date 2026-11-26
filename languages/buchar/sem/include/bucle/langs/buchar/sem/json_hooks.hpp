// =============================================
// File: languages\buchar\sem\include\bucle\langs\buchar\sem\json_hooks.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SEM_JSON_HOOKS_HPP
#define LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SEM_JSON_HOOKS_HPP

#include <bucle/compiler/sem/builtin.hpp>
#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/sem/ops/sem_ops.hpp>
#include <bucle/compiler/sem/scope.hpp>
#include <bucle/compiler/sem/symbol.hpp>

#include <string>
#include <vector>

namespace bucle::langs::buchar::sem {

void registerBucharSemExtensions();

// BUCHAR/5-19: the value a dynarray's `arrayDims[i]` carries for an axis whose
// extent is not a compile-time constant. Negative-means-runtime is a convention
// shared with the BUCHAR lowering, which reads `arrayDims[i] < 0` as "lower this
// axis from the declaration's DIMS expression at run time".
//
// BUCHAR/5-20: declared here rather than in json_hooks.cpp because the module
// resolution pass now marks runtime axes too, when materialising an exported
// dynarray global's type.
constexpr long long kDynExtentRuntime = -1;

// BUCHAR/5-47: the value `arrayDims[i]` carries for an axis written as the
// whole-axis `..`, which states the axis and no extent. It is negative, so every
// site that reads `arrayDims[i] < 0` as "not known at compile time" still holds;
// it is distinct from kDynExtentRuntime because there is no DIMS expression to
// lower for it - a declaration starts such an axis at extent 0 - and because a
// diagnostic writes it back as `..`.
constexpr long long kDynExtentUnstated = -2;

// BUCHAR/5-20: BUCHAR's dynarray type builder, exposed for the module-resolution
// export path. It is exposed rather than replaced by the core
// `sem::helpers::ensureDynArrayType` because the two render a runtime axis
// differently in the type *name* — this one as `*`, the core one as `-1` — and
// both builders intern on (kind, element, rank, dims), so whichever runs first
// names the shared type. Going through one builder keeps an imported
// `dynarray[int, n]` spelled `dynarray<int>[*]` in diagnostics no matter whether
// the importer's own annotation or the export path materialised it first.
const ::bucle::sem::Type* buchar_ensure_dynarray_type(
    ::bucle::sem::Context& sem, const ::bucle::sem::Type* elemTy,
    const std::vector<long long>& dims);

// Propagate the resolved type of the TYPE child to the single NAME identifier
// and to the NAME identifier's declared symbol.
// Called for LetValueDeclASTNode, VarValueDeclASTNode, and DefParamASTNode.
void hook_buchar_propagate_name_type(::bucle::sem::SemOpState& s);

// PU-B: validate the optional `in SrcUnit` specifier and record the
// compile-time scale factor in sem.sourceUnitScales.
// Called for LetValueDeclASTNode, VarValueDeclASTNode after propagate_name_type.
void hook_buchar_apply_source_unit(::bucle::sem::SemOpState& s);

// Build a Function type for DefFunctionDeclASTNode.
// BUCHAR params are linked via NEXT directly on DefParamASTNode.
void hook_buchar_resolve_def_fn_type(::bucle::sem::SemOpState& s);

// Emit a compiler warning when integer operands of different widths are mixed.
// D4=C: result type is always "int" (i64) regardless; this hook adds the diagnostic.
void hook_buchar_integer_promotion_warn(::bucle::sem::SemOpState& s);

// ── BUCHAR-2: Physical dimension system ──────────────────────────────────────

// Register a dimensional system: reads system_name and BASES chain from
// BasedimDeclASTNode; populates sem.dimSystems and the system's sem.dimNamespaces entry.
void hook_buchar_declare_basedim(::bucle::sem::SemOpState& s);

// Register a compound dimension alias: reads name and DIM_EXPR from DimDeclASTNode;
// evaluates the dim expression to a DimVector; enforces scale-free (no prefix/numeric factors).
void hook_buchar_declare_dim(::bucle::sem::SemOpState& s);

// Register a concrete scaled unit alias: reads name and DIM_EXPR from UnitDeclASTNode;
// evaluates the unit expression (may include prefix multipliers or numeric scale factors)
// and registers its dimension vector and conversion scale in sem.dimNamespaces.
void hook_buchar_declare_unit(::bucle::sem::SemOpState& s);

// Declare a FormalParamASTNode (name scalar) as a Parameter symbol so that the
// symbolic expression body can resolve it by name during type propagation.
void hook_buchar_declare_formal_param(::bucle::sem::SemOpState& s);

// Propagate the TYPE child's resolved type to the FormalParamASTNode symbol's
// declaredType; called in resolve_types after dim type resolution runs on TYPE.
void hook_buchar_propagate_formal_type(::bucle::sem::SemOpState& s);

// Resolve a dimension node in a type position to TypeKind::PhysicalQuantity.
// Handles: DimNameASTNode, DimBinaryOpASTNode, DimPowerASTNode, QuantityTypeASTNode.
void hook_buchar_resolve_dim_type(::bucle::sem::SemOpState& s);

// Resolve a PrimitiveTypeASTNode whose name is a declared dimension (B1 desugaring).
// Overrides the result if the name is a declared unit or dimension; no-op otherwise.
void hook_buchar_resolve_primitive_as_dim(::bucle::sem::SemOpState& s);

// Record the exact exponent of a power node in sem.powerExponent (BUCHAR/3-16),
// and type an integer base under a fractional exponent as `float`.
void hook_buchar_power_exponent(::bucle::sem::SemOpState& s);

// Check dimension arithmetic for BinaryOpASTNode when operands are quantities.
// Overrides the result type set by apply_binary_operator_typing if needed.
void hook_buchar_quantity_binary_op(::bucle::sem::SemOpState& s);
void hook_buchar_string_binary_op(::bucle::sem::SemOpState& s);

// BUCHAR/5-8b (DG-5-Y, DG-5-X): the algebraic product and elementwise sum over
// the 5-8a collection types. Types `A * v`, `A * B`, `s * v`, `v +/- w` and
// `A +/- B`, propagating the element dimension through the same scalar quantity
// algebra hook_buchar_quantity_binary_op applies. Rejects the ambiguous `v * w`
// and `A / B` by naming dot/outer/linsolve. Runs after the quantity hook, which
// declines every collection operand so the two never both claim a node.
void hook_buchar_linalg_binary_op(::bucle::sem::SemOpState& s);

// BUCHAR/5-8b (DG-5-Z): return types and argument checks for the linear-algebra
// builtins (dot, outer, norm, transpose, axpy, hadamard). Their returns are
// computed rather than named, which `builtinReturnTypes` cannot express, so
// those kinds are absent from that table and this hook is the sole authority.
void hook_buchar_linalg_call_type(::bucle::sem::SemOpState& s);

// BUCLE/RUNTIME-7 (7-G): argument checks for `swap`, which exchanges two
// same-typed ARC collection handles in place. A hook of its own rather than a
// case in the linear-algebra one because it is not a kernel and not restricted
// to numeric collections: `string`, `list`, `set` and both sparse kinds are
// swappable for the same reason a `vector` is, the handle being what moves.
void hook_buchar_swap_call_type(::bucle::sem::SemOpState& s);

// Structural equality for record types. Types `record == record` / `record != record`
// as bool when both operands are the same record type and every field is
// equality-comparable. Mismatched record types or non-comparable fields are
// SG1 errors. The field-compare chain is lowered by buchar_lower_binary_op.
void hook_buchar_record_binary_op(::bucle::sem::SemOpState& s);
void hook_buchar_variant_binary_op(::bucle::sem::SemOpState& s);

// Nominal comparison and explicit-ord arithmetic policy for enum operands.
void hook_buchar_enum_binary_op(::bucle::sem::SemOpState& s);

// Enforce dimensionless arguments for math/transcendental functions.
// For sqrt(q) where q is a PhysicalQuantity, overrides the return type to q^(1/2).
// For all other math functions, emits a dimensionless error if the argument is a quantity.
void hook_buchar_math_fn_dimensionless_check(::bucle::sem::SemOpState& s);

// BUCHAR/1-60: type an integer `not` (the complement) as its operand's type.
void hook_buchar_integer_unary_op(::bucle::sem::SemOpState& s);

// Check dimension arithmetic for UnaryOpASTNode (-/+) on a quantity operand.
void hook_buchar_quantity_unary_op(::bucle::sem::SemOpState& s);

// Reject the complex spellings of '^' that the scalar/join row types as
// plausible: a complex exponent, and a non-integer exponent under a complex
// base. BUCHAR/1-3C defines 'z ^ n' for integer n only.
void hook_buchar_complex_binary_op(::bucle::sem::SemOpState& s);

// SG1 backstop for the unary and binary operator typing tables: report a table
// miss that no earlier hook claimed, positioned on the operator, instead of
// letting an error-typed node reach lowering as raw LLVM. Runs last.
void hook_buchar_operand_type_error(::bucle::sem::SemOpState& s);

// Type-check ExpressionDeclASTNode: resolve formals to quantity types and
// verify the body's inferred dimension matches the -> annotation (Decision C2).
void hook_buchar_check_let_symbolic_decl(::bucle::sem::SemOpState& s);

// Validate a SymbolicASTNode against the operator signature table
// (languages/buchar/sem/src/symbolic_ops.cpp): operator known, parameter keys
// accepted, binders and ranges correct, operand count in range. SG1 requires
// these to be source-located semantic diagnostics rather than a downstream
// lowering or LLVM-verifier failure.
//
// Until the Symbolic VM elimination stage lands (BUCHAR-3-1), a well-formed
// symbolic operator is additionally reported as not-yet-eliminated, because no
// @... node may reach BIR.
void hook_buchar_check_symbolic_op(::bucle::sem::SemOpState& s);

// Assign the built-in `int` type to the ForASTNode iterator variable.
void hook_buchar_set_for_var_int_type(::bucle::sem::SemOpState& s);

// Stamp the ForASTNode iterator symbol's declaredType = int during collect_decls
// (before its body is walked) so strict body consumers see a typed iterator (5-15).
void hook_buchar_declare_for_var_int_type(::bucle::sem::SemOpState& s);

// Declare each `at <idx-list>` index name as an immutable int binding during
// collect_decls (BUCHAR/5-11E).
void hook_buchar_declare_for_indices(::bucle::sem::SemOpState& s);

// Validate the `at` index list against the iterable rank (count/duplicates/set/
// range) in resolve_types (BUCHAR/5-11E).
void hook_buchar_validate_for_indices(::bucle::sem::SemOpState& s);

// Require the foreach `where <expr>` predicate to type as bool, in a post-resolve
// pass (BUCHAR/5-17C).
void hook_buchar_check_where_bool(::bucle::sem::SemOpState& s);

// Require the condition of an `if` or `while` to type as bool, in the same
// post-resolve pass (BUCHAR/1-92).
void hook_buchar_check_condition_bool(::bucle::sem::SemOpState& s);

// Report a use of an undeclared identifier (unresolved in value position).
void hook_buchar_check_unknown_identifier(::bucle::sem::SemOpState& s);

// Reject a read of a value symbol that lives in another call frame's storage —
// typically a `def` reading a program-level `let`/`var` (BUCHAR/1-7).
void hook_buchar_check_cross_frame_read(::bucle::sem::SemOpState& s);

// Refuse an integer literal past int64 that no `bigint` position claimed
// (BUCHAR/5-38). Runs at the program root, after every claiming position.
void hook_buchar_check_wide_literals(::bucle::sem::SemOpState& s);

// Reject structural mutation of the iterated collection inside a foreach body or
// predicate (BUCHAR/5-11D).
void hook_buchar_check_foreach_structural_mutation(::bucle::sem::SemOpState& s);

// Copy a `let` initializer's constant value onto the binding's NAME (decl) node so
// a named compile-time constant can be folded as an array/dynarray dimension.
void hook_buchar_propagate_let_const_value(::bucle::sem::SemOpState& s);

// ── BUCHAR-2a: units, using, rebase ──────────────────────────────────────────
void hook_buchar_declare_prefix(::bucle::sem::SemOpState& s);
void hook_buchar_declare_using_context(::bucle::sem::SemOpState& s);
void hook_buchar_resolve_quantity_array_type(::bucle::sem::SemOpState& s);
void hook_buchar_resolve_static_array_type(::bucle::sem::SemOpState& s);
void hook_buchar_resolve_dynarray_type(::bucle::sem::SemOpState& s);
void hook_buchar_resolve_view_type(::bucle::sem::SemOpState& s);
void hook_buchar_resolve_sparsearray_type(::bucle::sem::SemOpState& s);
void hook_buchar_resolve_sparsematrix_type(::bucle::sem::SemOpState& s);
void hook_buchar_resolve_sparsematrix_constructor(::bucle::sem::SemOpState& s);
void hook_buchar_resolve_view_ctor(::bucle::sem::SemOpState& s);
void hook_buchar_resolve_string_slice(::bucle::sem::SemOpState& s);
void hook_buchar_resolve_char_literal(::bucle::sem::SemOpState& s);
void hook_buchar_validate_chr_builtin(::bucle::sem::SemOpState& s);
void hook_buchar_resolve_ref_type(::bucle::sem::SemOpState& s);
void hook_buchar_resolve_ref_expr(::bucle::sem::SemOpState& s);
void hook_buchar_type_function_name_as_value(::bucle::sem::SemOpState& s);
void hook_buchar_ref_transparent_deref(::bucle::sem::SemOpState& s);
void hook_buchar_resolve_list_type(::bucle::sem::SemOpState& s);
void hook_buchar_resolve_list_constructor(::bucle::sem::SemOpState& s);
void hook_buchar_resolve_set_type(::bucle::sem::SemOpState& s);
void hook_buchar_resolve_set_constructor(::bucle::sem::SemOpState& s);
void hook_buchar_resolve_assoc_type(::bucle::sem::SemOpState& s);
void hook_buchar_resolve_assoc_constructor(::bucle::sem::SemOpState& s);
void hook_buchar_resolve_array_constructor(::bucle::sem::SemOpState& s);
void hook_buchar_resolve_dynarray_constructor(::bucle::sem::SemOpState& s);
void hook_buchar_reject_bare_array(::bucle::sem::SemOpState& s);
void hook_buchar_resolve_fixed_string_type(::bucle::sem::SemOpState& s);
// BUCHAR/1-16: canonical scalar variant and its exact type operations.
void hook_buchar_resolve_variant_type(::bucle::sem::SemOpState& s);
void hook_buchar_resolve_variant_is(::bucle::sem::SemOpState& s);
void hook_buchar_resolve_variant_as(::bucle::sem::SemOpState& s);
void hook_buchar_resolve_variant_type_case(::bucle::sem::SemOpState& s);
void hook_buchar_validate_variant_match(::bucle::sem::SemOpState& s);
void hook_buchar_declare_rules(::bucle::sem::SemOpState& s);
void hook_buchar_declare_rebase(::bucle::sem::SemOpState& s);
void hook_buchar_declare_show(::bucle::sem::SemOpState& s);
void hook_buchar_validate_no_pq_assign_in_show(::bucle::sem::SemOpState& s);

// Tuple support hooks.
void hook_buchar_resolve_tuple_type(::bucle::sem::SemOpState& s);
void hook_buchar_resolve_tuple_literal_type(::bucle::sem::SemOpState& s);
void hook_buchar_declare_grouped_value(::bucle::sem::SemOpState& s);
void hook_buchar_resolve_grouped_value_types(::bucle::sem::SemOpState& s);
void hook_buchar_declare_tuple_unpack(::bucle::sem::SemOpState& s);
void hook_buchar_resolve_tuple_unpack_types(::bucle::sem::SemOpState& s);
void hook_buchar_resolve_subscript_type(::bucle::sem::SemOpState& s);

// Resolve MemberExprASTNode on a StaticArray object.
// "rank" → int (RValue); "dimensions" → array<int>[N] (RValue).
void hook_buchar_resolve_member_expr_type(::bucle::sem::SemOpState& s);
void hook_buchar_resolve_imported_identifier(::bucle::sem::SemOpState& s);

// Validate the ArrayLiteralASTNode initializer for a let/var StaticArray decl.
// Counts flattened leaf elements and reports an error if count != arraySize.
// Called as a second step on LetValueDeclASTNode and VarValueDeclASTNode.
void hook_buchar_validate_static_array_decl(::bucle::sem::SemOpState& s);

// Validate the storage denoted by an assignment target. Called on
// AssignmentASTNode and AugAssignASTNode; rejects direct and aggregate writes
// rooted in immutable storage while preserving writable-through references.
void hook_buchar_validate_assignment_target(::bucle::sem::SemOpState& s);
void hook_buchar_validate_assignment_type(::bucle::sem::SemOpState& s);

// BUCHAR/5-34: `a op= b` is typed and judged as `a op b`. The first hook runs
// the binary operator table with the augmented operator's `=` stripped; the
// second checks the result lands back in the target.
void hook_buchar_aug_assign_binary_typing(::bucle::sem::SemOpState& s);
void hook_buchar_validate_aug_assignment_type(::bucle::sem::SemOpState& s);

// BUCHAR/1-40 (DG-1-40-A): the integer arm of the binary operator table, run for
// both spellings. Narrow integer arithmetic keeps its width instead of promoting
// to the canonical `int`, and the unsigned kinds gain the arithmetic, ordering
// and equality they never had. That is what lets `a op= b` refuse exactly what
// `a = a op b` refuses, with no conversion rule of its own.
void hook_buchar_integer_binary_op(::bucle::sem::SemOpState& s);
void hook_buchar_validate_fixed_string_call_arguments(::bucle::sem::SemOpState& s);
// BUCHAR/1-26: validate the fixed-signature scalar math builtins before
// lowering. min/max additionally compute their symmetric numeric-domain join.
void hook_buchar_validate_value_builtin(::bucle::sem::SemOpState& s);
void hook_buchar_validate_enum_builtin(::bucle::sem::SemOpState& s);
void hook_buchar_validate_complex_builtin(::bucle::sem::SemOpState& s);
// BUCLE/RUNTIME-10: `now()`, `cycles()` and `unix_ms()` take no arguments.
void hook_buchar_validate_clock_builtin(::bucle::sem::SemOpState& s);
// BUCLE/CMDLN-ARGS-1: `argc()` takes no arguments and `argv(i)` one `int`.
void hook_buchar_validate_argument_builtin(::bucle::sem::SemOpState& s);
// BUCHAR/1-49: every `print` argument is a kind with a printed form.
void hook_buchar_validate_print_builtin(::bucle::sem::SemOpState& s);

// BUCHAR-RET step 2: missing-`return` reachability check. Called postorder on
// DefFunctionDeclASTNode; reports an error when the declared return type is
// not `void` and some reachable execution path through BODY does not end in
// a `return`.
void hook_buchar_check_function_returns(::bucle::sem::SemOpState& s);

// BUCHAR-RET step 3: `return`-statement type checking. Called on
// ReturnASTNode; locates the enclosing function via the scope-parent chain
// and validates `return;`/`return <expr>;` legality and type against the
// function's declared return type.
void hook_buchar_check_return_type(::bucle::sem::SemOpState& s);

// FS-6 / DG-FS6-B: per-frame local storage limit. Called postorder on
// ProgramASTNode and DefFunctionDeclASTNode; conservatively sums the inline
// storage of the frame's local value declarations from their resolved semantic
// types and reports a source-positioned error (SG1) when a frame exceeds the
// supported target limit, before BIR/LLVM emission. Nested function bodies are
// separate frames and are skipped.
void hook_buchar_check_frame_storage(::bucle::sem::SemOpState& s);

// BUCHAR-5-6: record type declarations and record constructor calls.
void hook_buchar_resolve_type_decl(::bucle::sem::SemOpState& s);
void hook_buchar_resolve_record_construct(::bucle::sem::SemOpState& s);

// BUCHAR/1-103: refuse a named argument on every argument-list carrier that is
// not a record construction (a call, a method call, a collection constructor).
void hook_buchar_reject_named_argument(::bucle::sem::SemOpState& s);

// BUCHAR-SV-FUNCTYPE: resolve DefTypeSpecASTNode to a TypeKind::Function type.
// Called postorder on DefTypeSpecASTNode inside resolve_types; reads PARAMS chain
// and RETURN_TYPE child, calls ensureRoutineType, stores in resolvedType[node].
void hook_buchar_resolve_def_type_spec(::bucle::sem::SemOpState& s);

// BUCHAR-SV: Reserved builtin name enforcement.
void hook_buchar_validate_reserved_names(::bucle::sem::SemOpState& s);
void hook_buchar_validate_module_aliases(::bucle::sem::SemOpState& s);

// BUCHAR-SV: Unresolvable call detection.
// Fires in resolve_builtins on every CallASTNode after bind_builtin_call.
// Reports an error when the callee is neither a resolved builtin, a user-
// defined function, nor a function-typed variable.
// Defers Variable/Parameter symbols with null declaredType to resolve_types.
void hook_buchar_validate_call(::bucle::sem::SemOpState& s);

// BUCHAR-SV-FUNCTYPE: Post-type-resolution callability check for variables.
// Fires in resolve_types after declaredType is set on Variable/Parameter symbols.
// Reports "not callable" for variables whose declared type is not a Function type.
void hook_buchar_validate_typed_call(::bucle::sem::SemOpState& s);

// BUCHAR/1-48: Reject a call to an in-file function whose Function declaredType
// is not yet assembled when the call is typed. resolve_types walks every function
// body after its main walk, so this is a call standing in top-level code, or
// earlier in an enclosing body, ahead of the callee's definition.
void hook_buchar_reject_call_before_definition(::bucle::sem::SemOpState& s);

// FS-7/REC: Repair a call's return type that failed to resolve during
// resolve_types - since BUCHAR/1-48 only a call already rejected by
// hook_buchar_reject_call_before_definition. Run in a follow-up pass (after
// resolve_types) so every function declaredType is ready: when the call's type
// is missing/error and the callee is a Function, set the call type to the
// callee's return type. Never clobbers an already-resolved call type.
void hook_buchar_fixup_call_return_type(::bucle::sem::SemOpState& s);

// BUCHAR/1-13 (DG-1-13-B): give a narrow-integer cast its declared result type.
// `int8(x)` … `uint64(x)` all bind to BuiltinKind::CastInt, whose builtin table
// entry types every one of them `int`; eight separate BuiltinKinds would have
// bought nothing but eight copies of the same conversion. The width is language
// policy, so it is read here from the callee's spelling and stamped on the call.
// Runs immediately after set_type_from_builtin_call_table in the call_type rule,
// so every later check — initializer compatibility, argument matching — sees the
// narrow type rather than `int`.
void hook_buchar_narrow_cast_type(::bucle::sem::SemOpState& s);

// BUCHAR/1-51: a real-spelled literal argument whose value is a whole number
// takes its integer parameter's type. Runs immediately before the core
// validate_call_arguments op in the call_type rule, which would otherwise refuse
// the `float` argument by kind.
void hook_buchar_real_literal_call_arguments(::bucle::sem::SemOpState& s);

// BUCHAR/1-82: an argument for a `ref` parameter written without `ref` is
// reported at the argument, naming the missing word. Runs immediately before
// the core validate_call_arguments op, which would report it as a kind mismatch.
void hook_buchar_ref_call_arguments(::bucle::sem::SemOpState& s);

// 5-11b Stage 3: general call-site argument checker. Runs in the
// fixup_recursive_call_types follow-up pass (after all in-file and imported
// callee signatures are ready). For a non-builtin, non-constructor callee with a
// Function/Procedure signature, validates the argument count and each argument's
// type against the corresponding parameter (buchar_types_compatible). Applies
// uniformly to in-file and cross-module calls.
void hook_buchar_validate_call_arguments(::bucle::sem::SemOpState& s);

// SEX-3: Infer and validate the concrete result type for a symbolic-expression call.
// Fires in resolve_types on LetValueDeclASTNode / VarValueDeclASTNode after
// validate_typed_call has tagged the call result as SymbolicExpr.
// Walks the callee's body AST with formal→actual substitution to compute the
// inferred dimension; validates it against the declared TYPE annotation.
void hook_buchar_resolve_symbolic_call(::bucle::sem::SemOpState& s);

// BUCHAR-DIM3: forward-reference and self-reference detection for variable decls.
// Walks the AST from the ProgramASTNode, stamps declOrder on Variable symbols as
// their declaration nodes are reached (preorder), and reports an error when an
// identifier is resolved to a Variable whose declOrder has not been set yet (forward
// reference) or whose declOrder is set but the symbol is still being initialised
// (self-reference).
void hook_buchar_check_forward_refs(::bucle::sem::SemOpState& s);

// BUCHAR-PU-G1: dim-only type annotation enforcement.
// Fires on VarValueDeclASTNode, LetValueDeclASTNode, GroupedValueDeclASTNode after
// the type has been resolved. Emits an error when the declared type is a physical
// quantity whose name was NOT declared with the `dim` keyword (i.e. it is a unit
// name or a raw basedim name).
void hook_buchar_validate_typed_decl_type_is_dim(::bucle::sem::SemOpState& s);

// BUCHAR/1-50 (DG-1-50-A): a binding whose type holds a quantity is declared
// only inside a `using <system>:` block. Fires last in resolve_types on
// LetValueDeclASTNode, VarValueDeclASTNode, GroupedValueDeclASTNode,
// TupleUnpackASTNode and ForASTNode.
void hook_buchar_require_quantity_in_using(::bucle::sem::SemOpState& s);

// BUCHAR-3-2A: the result type of a call to a symbolic expression, computed by
// walking the callee's body with formal→actual substitution. This is the same
// inference hook_buchar_resolve_symbolic_call performs, exposed so the
// post-package Symbolic VM render pass can label `@text[mode=units]` without a
// declared result annotation. It is exposed rather than moved because the walk
// depends on this file's dimension-algebra helpers, and splitting those would
// scatter the dimension policy across two units.
//
// `callNode` must be a CallASTNode whose callee resolves to a symbolic
// declaration. Returns nullptr when no concrete type can be determined — an
// underdetermined operand is the caller's to diagnose, not to guess at. When the
// cause is a builtin's dimension rule in the body (BUCHAR/3-16), the rule's
// message is left in `why`, if given.
const ::bucle::sem::Type* buchar_infer_symbolic_call_type(
    const ::bucle::ast::BaseASTNode& callNode, ::bucle::sem::Context& sem,
    std::string* why = nullptr);

// The builtins an `expr` body may call (BUCHAR/3-16, DG-3-16-C): exactly those
// with a dimension rule. Semantics types them and lowering expands them.
bool buchar_symbolic_body_builtin(::bucle::sem::BuiltinKind builtin);

// BUCHAR-3-2A: the unit label for a physical quantity type, following the same
// policy as the `.unit` dot-specifier — named dim, then the first dim declared
// for the same dimension vector, then the coherent base-dimension formula
// ("dimensionless" for an empty vector). Used for the `@text[mode=units]` suffix
// so one value never carries two different unit spellings in one program.
std::string buchar_quantity_unit_label(const ::bucle::sem::Type& ty,
                                       ::bucle::sem::Context& sem);

// BUCHAR/2-4: the `using` block a `rebase` or `show` converts out of - the
// nearest Using scope on the node's own scope chain, never past its frame - or
// nullptr outside every `using`. Its owner's `system_name` is the source system.
const ::bucle::sem::Scope* buchar_enclosing_using_scope(
    const ::bucle::sem::Context& sem, const ::bucle::ast::BaseASTNode* node);

// BUCHAR/2-5 (DG-2-5-A): a unit or dimension name as `node` sees it. The
// enclosing `using` block's system answers first, then the systems declared in
// the node's own file, then every system; the first of those that declares the
// name answers, and only if all of its systems agree on what it means. When they
// do not, `entry` is null and `conflicting` names them. Both null and empty: no
// system declares the name.
struct BucharDimNameLookup {
  const ::bucle::sem::DimNameEntry* entry = nullptr;
  std::vector<std::string> conflicting;
};
BucharDimNameLookup buchar_lookup_dim_name(const ::bucle::sem::Context& sem,
                                           const ::bucle::ast::BaseASTNode* node,
                                           const std::string& name);

// BUCHAR/2-5: the name as `system` declares it - a rule's `SI.kilogram` - or as
// no system does; null if neither declares it.
const ::bucle::sem::DimNameEntry* buchar_lookup_system_dim_name(
    const ::bucle::sem::Context& sem, const std::string& system,
    const std::string& name);

// BUCHAR/2-4: the quantities that `rebase` or `show` converts - those declared
// inside its own `using` block and visible from it - in declaration order.
// Both are exposed for lowering, which performs the conversion semantics
// validated, and must take the same block as its source.
std::vector<const ::bucle::sem::Symbol*> buchar_conversion_inventory(
    const ::bucle::sem::Context& sem, const ::bucle::ast::BaseASTNode* node);

// ── BUCHAR/1-18A: the I/O surface ──────────────────────────────────────────
//
// Predeclare the campaign's two type names and the `io_status` enumerators into
// the program's global scope, so that `var f: file;` and `io_success` resolve
// with no import and without either name reaching core's `builtin_type_kind`
// table (W3, and LA1's reason for `TypeKind::Resource` existing at all).
//
// It runs on the program root during collect_decls, which is the earliest point
// at which the global scope exists and the latest at which a user declaration
// could not yet have collided with one of these names.
void hook_buchar_declare_io_names(::bucle::sem::SemOpState& s);

// BUCHAR/7-2B2: predeclare the two opaque direct-factor resource types and the
// closed LLT/LDLT/LU/QR factor-class vocabulary.
void hook_buchar_declare_direct_names(::bucle::sem::SemOpState& s);

// Type and validate the failure-atomic analyze/factor/solve/release builtins.
void hook_buchar_direct_call_type(::bucle::sem::SemOpState& s);

// The return type of `open`/`exists`/`remove`, and the validation of their
// arguments - including DG-1-18-H1's rule that a file mode is a literal string
// drawn from a closed vocabulary.
//
// These cannot use `builtinReturnTypes`: that table names a *builtin* type and
// resolves it through core's own name table, so an entry naming `file` would
// silently yield `error` rather than failing loudly. The precedent and the
// identical trap are documented on hook_buchar_linalg_call_type.
void hook_buchar_io_call_type(::bucle::sem::SemOpState& s);

// DG-1-18-C6: reject a call whose `io_status` result is discarded.
//
// BUCHAR has never rejected an unused value before, so this is new ground and
// the risk is a FALSE POSITIVE on an unrelated call rather than a miss - which
// is why it keys on the resolved result type being the interned `io_status`
// and on nothing else.
void hook_buchar_check_unused_status(::bucle::sem::SemOpState& s);

// Type and validate a member access on a resource handle: the `file` property
// and method family, and every diagnostic DG-1-18-C and DG-1-18-H require of
// them.
void hook_buchar_io_member_type(::bucle::sem::SemOpState& s);

// BUCHAR/1-39 - the loopback socket surface. Three hooks beside the I/O ones
// and for their reasons: one declares the two handle types and the `net_status`
// vocabulary at the program root, one types `listen(port, backlog)`, and one
// types every member of a `listener` or a `connection`. They are separate from
// the I/O hooks rather than folded into them because the two surfaces share a
// mechanism and nothing else - a socket has no path, no mode and no format -
// and because a reader looking for either should find one file's worth of it.
void hook_buchar_declare_net_names(::bucle::sem::SemOpState& s);
void hook_buchar_net_call_type(::bucle::sem::SemOpState& s);
void hook_buchar_net_member_type(::bucle::sem::SemOpState& s);

// BUCHAR/1-43 - the child-process surface over BUCLE/SYSTEM. Two hooks, beside
// the socket ones and for their reasons: one declares `proc_status`, its eight
// enumerators and the `process_results` record at the program root, and one
// types and validates `run(path, arg...)` and `run_process(path, arg...)`.
//
// There is no member hook, and that is DG-1-43-A's whole saving. A finished
// child is not a thing a program holds: by the time a caller can observe
// anything the process has exited, both temporary files are deleted and every
// operating-system handle is closed, so the capture never becomes a BUCHAR type
// and `run_process` answers a record of plain values instead.
void hook_buchar_declare_proc_names(::bucle::sem::SemOpState& s);
void hook_buchar_proc_call_type(::bucle::sem::SemOpState& s);

// The interned `file` and `io_status` types, created on first use in the given
// context and found by name thereafter. Exposed because both the member hook
// and the call hook need them, and because BUCHAR lowering asks for the
// `io_status` type to recognise an enumerator it must fold to an ordinal.
const ::bucle::sem::Type* buchar_ensure_resource_type(
    ::bucle::sem::Context& sem, const std::string& name);
const ::bucle::sem::Type* buchar_ensure_io_status_type(
    ::bucle::sem::Context& sem);

// BUCHAR/5-31: the interned type for `name` when `name` is one of the types
// BUCHAR predeclares - the nine resource handles and the four closed
// vocabularies - and nullptr otherwise. The nullptr answer is the point: it
// lets a caller resolving an arbitrary type annotation ask "does BUCHAR
// predeclare this?" without first knowing the thirteen names.
// ModuleResolutionPass asks, because the importing Context owns its own Type
// instances and has no scope in which any of these names is declared.
const ::bucle::sem::Type* buchar_lookup_predeclared_type(
    ::bucle::sem::Context& sem, const std::string& name);

} // namespace bucle::langs::buchar::sem

#endif // LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SEM_JSON_HOOKS_HPP
