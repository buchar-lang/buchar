<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Implementation Constraints

Rules that closed BUCHAR phases measured and that bind whoever next changes
BUCHAR's semantics, lowering or runtime. None of them is visible from reading
the code alone: each records a trap that once built and passed, or a
convention the code does not enforce. They belong to no open phase, which is
why they are not in `docs/todo.md`.

Cross-language rules - runtime fragments, the runtime ABI, core lowering, the
harness - are in
[Standing Engineering Constraints](../../references/development/engineering_constraints.md).
Constraints on writing the BUCHAR standard library are in
[the module tree](stdlib_module_tree.md#constraints-on-extending-the-library).
Design decisions and their option analyses are in
[decisions.md](decisions.md).

## Grammar

**A terminal's id follows its first place in the grammar text, across the
modules in include order** (`5-47`). A rule that names an existing terminal
ahead of that place renumbers every terminal between the two, and moves each
error golden that prints a token id. `<dynarray_dim>` serves a rule of
`buchar_types.bg` and is defined beside `<slice_spec>` in
`buchar_expressions.bg` for that reason: defined beside its user, it moved
`'..'` ahead of every type keyword. After a grammar change that adds no
terminal, the submitted lexer products must be unchanged.

## Semantics

**An axis written `..` is `kDynExtentUnstated`, a second negative extent**
(`5-47`, DG-5-47-A). Every site that reads `arrayDims[i] < 0` as "not known
while compiling" covers it unchanged. A site that needs the extent's
*expression* tests `== kDynExtentRuntime` instead - the declaration's DIMS
lowering and the runtime-extent member refusal do - because the DIMS item of
such an axis is a `SliceSpecASTNode`, with nothing to evaluate, and the axis
starts at extent 0. A site that builds a new array from a bracket literal
refuses such a type (DG-5-47-B); the module-resolution pass reads `..` and the
bare `vector[T]` / `matrix[T]` exactly as the in-file resolver does. A
`sparsematrix` axis is the same sentinel (`5-48`): its extent lowering,
`emit_sparse_extent_value`, skips the DIMS item of a `..` axis, and the core
`ensureSparseMatrixType` keys on `arrayDims`, so a `..` type and a
runtime-extent one stay distinct objects although both are named with `*`.

**A rule that reads a typed function body belongs in
`fixup_recursive_call_types`.** `resolve_types` walks every function body after
its main walk, so every signature is typed before any body; in `resolve_types`
such a rule would run before the body is typed, while
`fixup_recursive_call_types` visits the function node after its body.

**`print` and its lowering grow together.** `print` writes only the kinds
`hook_buchar_validate_print_builtin` allows, and core `Bk::Print` lowering
hands every kind it does not recognise to the integer writer. A kind that gains
a printed form is added to both at once; one added to the allowlist alone
reaches LLVM as an aggregate and fails IR verification.

**No later pass handles a nested `def`.** The grammar parses a `def` in any
statement list only so that the block-integrity pass can refuse it. A phase
that admits nested functions starts from DG-2-2-A's list of what that takes.

**The declaration-name rules read symbols, and run before name resolution.**
`validate_reserved_names` finds every declaration through the symbol whose
`declNode` it is, so a new declaring site is covered only if it declares a
symbol with its declaring node recorded. It also takes an identifier already
bound to another node's symbol as a second declaration in one scope, which
holds only while nothing but declaring identifiers is bound - a pass that binds
uses must stay after it. A symbolic range index never becomes a symbol; its
reserved-name check lives in `validateSymbolic` (DG-1-71-A).

**A math builtin carries one of two dimension rules, chosen deliberately.**
`mathFnsRequiringDimensionless()` names exactly the callable one-argument
functions, and its name is meant literally. A phase binding a new math builtin
decides which rule it carries rather than adding it to that set by default: the
set, if its single argument must be a pure number; the `requireEqual` rule that
`atan2`, `abs`, `min` and `max` share, if what has to cancel is a ratio of its
operands. Both modes must get the same answer - the concrete hook in
`json_hooks.cpp`, `@dimcheck`'s path in `symbolic_pass.cpp` and `expr` body
inference's `buchar_symbolic_builtin_type` are three sites and one rule.

**A unit or dimension name is read through `buchar_lookup_dim_name`, never
from `dimNamespaces` directly** (DG-2-5-A). One name can mean two things in two
systems, and only the lookup knows which system a node is in. A site with a
type in hand asks `Context::findDimension` with the type's vector instead, and
a rule's `SYS.name` asks `buchar_lookup_system_dim_name`. Lowering asks with
the node semantics asked with, so both read the same entry.

**A qualified `alias.name[i]` node carries the export's symbol, not the
element's.** The parser folds the subscript into the MemberExpr, and semantics
stamps the selected export on that node, while its OBJECT is the alias - a
namespace token with no symbol and no container type. A rule that judges a
write by its storage root, or by its container's type, stops at the stamped
node rather than walking to the alias; a lowering site that reads the target's
symbol treats this node as the symbol-less element target `name[i]` is, through
`buchar_is_qualified_element_target`. Read as the symbol, an assignment,
augmented assignment or `ref` of such a node writes the element over the
collection's handle; `t1237` covers all three.

**A function's name has the function's type; only a callee has its
result's** (DG-1-90-A). Core `set_type_and_category_from_symbol` types a
Function symbol as its result, which is what PASCALLI's bare-name call needs;
`hook_buchar_type_function_name_as_value` retypes every other BUCHAR
identifier bound to a function, and the qualified export path does the same
for an uncalled `alias.f`. A new site that types a name through that core op,
or reads a function symbol's type for a value, keeps the rule, or each value
consumer again takes the function for its result and the program reaches LLVM
verification. A call is typed through its callee's symbol, never through the
callee node's type.

**A qualified call `alias.f(x)` carries the callee's symbol, not its
result's type** (`1-90`). Semantics stamps the selected export on the call's
MemberExpr as on any qualified name, so a site that types an object through
its symbol reads the function's type and matches no value arm: subscript
lowering did, and `m.f()[i]` lowered to nothing. Such a site tests
`bracket_kind == "()"` first and reads the node's resolved type, as
`buchar_is_member_call` does for the semantic sites.

**Analysing a retained module in the importer's Context needs brackets.**
`Context::createScope` claims `globalScope` for the first Global scope it ever
makes and never re-points it, and `ensureBuiltinSymbol` parks the program's
builtins there. `analyse_retained_module` runs `BucharBuildScopesAST` over each
imported module in the importer's own Context, so without a
save/clear/restore window around those passes the first imported module's
scope claims the slot and the program's builtins are recorded in a module. The
window is a convention, not a structure - core is still first-wins - so a pass
added to that fact-pass list, or a second language adopting the same
shared-Context module analysis, owes the same brackets.

**An aggregate's components are compared in place** (DG-1-84-A). The
whole-value rule of `buchar_types_compatible` converts, and nothing converts a
component of an aggregate that is copied or aliased whole, so every recursion
into a referent, an element or a parameter goes through
`buchar_types_compatible_impl` with `inPlace` set. A new aggregate arm recurses
the same way. A literal that should widen is retyped to its slots before the
check, as `buchar_propagate_tuple_literal_expected_type` retypes a tuple
literal.

**A folded value recorded on a binding must be one the program holds**
(`1-86`). `helpers::evaluateIntegerConstant` computes in 64 bits whatever the
operands' width, so `a + a` over an `int8` 100 folds to 200 where the program
holds -56. `hook_buchar_propagate_let_const_value` records a folded `let`
initializer only when the value lies in both the binding's type and the
initializer's own, and leaves the binding a run-time value otherwise. A new
site that records a fold against a declaration keeps the same check, because
every extent resolver, the divisor proof and the shift-count proof read that
`constValue` as fact.

**A diagnostic names a type through `buchar_type_spelling`, never through
`Type::name`** (`1-85`). The name is the core's key - `dynarray<int>[2,2]`,
`ref<float>` - which no program can write, and a tuple's or a function's key
names no component, so two different types read as one. A new message in
`json_hooks.cpp` that quotes a type calls the speller; `Type::name` stays the
key for lookups, comparisons and type construction. A message produced by a
core op, such as the `cannot be passed as` argument check, reaches the same
speller: `registerBucharSemExtensions` registers it with core's
`registerTypeSpeller` (`BUCLE/TYPE-SPELL-1`), so a change to the speller moves
those messages too.

**A diagnostic carries the code of the rule it reports** (`8-2`,
DG-DIAG-CODE-C). A new message for a rule already in
`languages/buchar/diagnostics/buchar_diagnostics.json` reuses that rule's code,
and only a new rule takes the next number. The code is chosen where the message
is chosen: the `fail` lambdas, `buchar_io_error`, `reportDimNameOnce`, the
symbolic `C.error` and symbolic validation's `Diagnostic` each take one beside
the message, and `buchar_unresolved_name_message` returns the code of the cause
it names. A core message is coded through its neutral key, registered in
`registerBucharSemExtensions`. A message no case reaches stays uncoded, even
where its rule has a code, so the first case to reach one codes it and moves
its golden. The page of a rule that gains a form is revised by hand: its *Why*
lists the forms the code also reports, and the renderer cannot see that a
sentence is now incomplete (`8-4`).

**A bracket literal nothing types is B0007 wherever it stands** (`8-4`,
DG-8-4-A). An arm that refuses an operand or argument checks
`buchar_reject_untyped_bracket_literal` before reporting under its own rule, so
`v + [1., 0.]` and `sum([1, 2])` are refused at the literal, as `[1] == [1]`
is, and not as B0015 or B0057.

**A container member or constructor claims a bracket-literal argument against
the slot it fills** (`5-40`). An element argument goes through
`buchar_claim_element_literal`, which builds it as the element or refuses it
as B0007; `extend` claims it as the list itself; a sole constructor argument
goes through `buchar_claim_constructor_source_literal` before the conversion
test, so it is either one element or the collection to convert. A member that
takes an element and skips the claim passes the null type every compatibility
test accepts, and lowering then copies in a buffer nothing wrote.

**A tuple literal where `:=` infers is inferred element by element, and a
grouped declaration claims what a single one claims** (`5-39`). A `:=`
declaration, an unannotated declaring unpack and a tuple leaf of an inferred
bracket literal go through `buchar_infer_tuple_literal_type`, which reads each
bracket element as DG-1-10-B reads an initializer, a nested `list`. The tuple
literal hook alone types a bracket element `error` and reports nothing. A
grouped declaration claims through the tuple claim and
`buchar_propagate_bracket_literal_expected_type`; claiming only `list`, it
built a `dynarray` or a tuple's array element from nothing.

**A diagnostic is ASCII, says what the program wrote, and describes this
compiler** (`8-3`, DG-8-3-A). An error page quotes a message verbatim, so its
words are documentation. A non-ASCII byte reaches the golden as mojibake;
`check_diagnostic_codes.py` refuses any non-ASCII string literal in the
language's sources. A message names the source as written - an identifier's
name, a type through `buchar_type_spelling` - and never a compiler-internal
name: not an AST class, not "the Symbolic VM" - an `internal error:`, which
reports a compiler defect, is the exception. A feature the compiler lacks is
"not supported", with the reason or the repair, never "not yet" or "a future
feature". A message shared between operators, as `@save` and `@load` share
the extension check, says only what is true of each one.

**An integer literal past int64 is claimed, never typed by its context**
(`5-38`, DG-5-38-C). Number typing types it `bigint` and records it in
`unresolvedIntegerLiterals`; a `bigint` slot claims it through
`buchar_check_narrow_int_literal`, an operand beside a `bigint` through the
integer binary hook, and the program-root check refuses whatever is left. A new
expected-type position that reads its value without going through the
narrow-literal check leaves the literal unclaimed, so `bigint` slots there
refuse a literal they should accept.

**A `char` fills a `string` only where a position opts in** (`1-96`,
DG-1-96-C). Each whole-value position asks `buchar_char_fills_string` beside
its compatibility test, and lowering widens there through
`impl_widen_char_to_string`. The rule is not part of `buchar_types_compatible`
or `buchar_list_elem_compatible`, which also judge in-place components and
whole-collection conversions, where nothing widens: admitting it there passes a
byte where a string pointer is read. A new position admits it only together
with its widening. A module's top-level declaration is one such position with
a store path of its own, `GlobalValueLowerer::emit_init`; it widens through
the declaration path's `buchar_value_for_typed_store` and
`buchar_widen_value_for_typed_store`, which carry the `bigint` and `complex`
widenings too, and a widening added to those reaches it (`1-100`).

**A position that accepts a value into a `variant` records which alternative
it enters** (`BUCLE/VARIANT-1`, DG-VARIANT-1-A). It calls
`buchar_note_variant_alternative` in its accept branch, beside its
fixed-string check, and an `is`, `as` or type-pattern arm records the
alternative it names. Core lowering boxes and projects from
`sem::Context::taggedUnionAlternative` alone, and the rule that chose the
alternative is `variantAcceptingAlternative`, stated once. A position that
accepts without recording builds and type-checks, then stops lowering with
`no tagged-union alternative was recorded`. A qualified call `alias.f(x)`
meets only `buchar_validate_resolved_call_arguments`, so it records there.

**A new semantic pass is registered twice.** The `passes` array of
`buchar_sem.json` drives dynamic mode; hardcoded mode runs the ordered plan
hand-maintained in `languages/buchar/interface/src/buchar_control_panel.cpp`
(`registerAstPassAlias` and `registerDefaultAstPassPlan`). A pass missing from
the plan runs in dynamic mode only.

**A new hook moves three sites together:** its definition in `json_hooks.cpp`,
its declaration in the hand-written `json_hooks.hpp` - the generated hardcoded
`passes.cpp` calls it by name - and its rule in `buchar_sem.json`.

**A bracket literal has no self-typing hook.** An `ArrayLiteralASTNode`'s
`resolvedType` stays null and `buchar_types_compatible(expected, null)` accepts
it, so its elements are checked by a helper in the parent's hook, or an
ill-typed element reaches LLVM (SG1). Lowering maps the literal to the
collection's construct op in `buchar_lower.json`, and the op returns early
unless `resolvedType` matches.

**A new identifier context needs a structural role.**
`hook_buchar_check_unknown_identifier` reports an identifier unless the rule
skips its role (`let_name`, `field_name`, `arg_name` and the rest), it resolved
to a symbol or a call, or it names a dimension-registry entry. A context no
case covers reports a false error until the grammar marks it with a role the
rule skips.

**Whether a node is a reference is read from its symbol.**
`hook_buchar_ref_transparent_deref` rewrites a reference identifier's
`resolvedType` to the referent `T`, so reads and write-through work unchanged.
A site that must know the node *is* a reference - rebind detection, `ref` of
`ref`, call forwarding - reads `resolvedSymbol[node]->declaredType`, never
`resolvedType`. A `RefExprASTNode` right-hand side is what makes an assignment
a rebind rather than a write-through.

## Symbolic VM

**A power's exponent has one reading**, `sem::Context::powerExponent`, written
by the `^` typing. A new site that asks what an exponent is reads it, and never
the exponent's folded `constValue`, which is the integer `p / q`.

**A `Num`'s `number` is exact only within 2^53.** Past it, an exact integer is
`ratio.num` with `den == 1` (DG-3-17-A), so `hasRatio` alone no longer means a
fraction. A site that asks for a fraction asks `isFraction`; a site that writes
a `Num`'s digits, into text or into a literal, asks `isWideInteger` first; and a
site that builds a term from a number literal reads its lexeme, never its
`value`.

**A symbolic formal can be passed only to another `expr` or to a math builtin
with a dimension rule** - the dimensionless set, `atan2`, `min`, `max`, `abs`,
`sqrt`, `norm`, `abs2`, `floor` and `ceil`. An `expr` callee is typed by its
body under the arguments' inferred types and expanded on their expanded
values, through the same `buchar_symbolic_body_type_under` and
`expand_symbolic_expression` a call outside a body takes, so one declaration
has one reading wherever it is called. Handing it to a user `def` is refused with
*'expr_var' cannot be passed as 'float'*, and to any other builtin (`round`,
`trunc`) with *'x' has a type that cannot be given program-lifetime storage*:
at the expansion site the formal is still a symbol, and only those calls are
typed under the actuals and expanded on them. Admitting a user `def` is
symbolic-VM work that must resolve overloads and `ref` against the actuals'
types; a further builtin must join `buchar_symbolic_body_builtin`, its
body-inference rule, the expansion's call arm and `@dimcheck`'s rule together.

## Lowering and ARC

**A global initializer withdraws what it stores.** An arm of
`GlobalValueLowerer::emit_init` must withdraw what it stores into the global,
with `consumeArcTemp` or `consumeArcAggregateTemp`: each deferred initializer
is bracketed by an ARC temporary frame, so an arm that does not reach the local
declaration path's helpers has its stored value freed under the global.

**A `return` releases every ARC temporary frame on the stack, so a function
body owns the whole stack.** A `return` nested in a compound statement leaves
that statement too, and the frame holding, say, a `for` loop's rvalue
collection is popped only after the `ret`, so the `return` arm releases every
frame without clearing any (`emit_arc_temp_frames_release_on_exit`). That is
sound only because the `def` lowering moves the caller's frames aside for the
body, as it does `heldLoopSources`. A new site that lowers a function body in
the middle of another's lowering owes the same window, or a `return` in it
releases values of the enclosing function.

**An aggregate ARC copy answers borrowed-or-owned, and a witness name states a
type's structure.** A site that bulk-copies an inline aggregate resolves its
source through `C.addr` before falling back to a struct store, and an owned
aggregate rvalue publishes that address AND registers on the statement frame -
a literal that does neither is invisible to the drain and to every copy site at
once. A destination that owns its elements takes all three steps, release,
store, copy-in; a staging buffer handed to a container runtime takes none
(DG-1-22-C). And a per-type witness suffix is built by `witness_type_key`,
never from `Type::name`: every tuple type is named "tuple", so a name-derived
suffix let one type's body walk another type's layout. A site that copies an
aggregate in also *emits* its witness rather than only looking it up: BUCHAR
through `buchar_copy_aggregate`, core from the language's Tier-B table
(`ensure_aggregate_witness_from_table`), whose names include `variant_copyin`,
`variant_retain` and `variant_destroy`. A witness exists only once some site
emits it, a `def` is lowered before the program's own declarations, and a copy
that found none copied non-string leaves as bytes (`1-79`). The witness is
emitted once by name, so every producer passes the full set of names.

**Every site that lists ARC kinds lists all of them.** Construction
(`construct_arc_value_at`), a container's element witness (the fixed markers,
else `ensure_buchar_elem_witness`), a value copy (`clone_own_collection`), a
literal's element clone (`DynArrayRuntimeFns`, in the declaration's names and in
core's read of the assignment table), an aggregate's copy-in (the clone names
`emit_aggregate_arc_walk` takes, from both producers of its witness) and the
statement frame each switch on the kind. A kind a switch omits falls to the POD
branch, or the aggregate walk's retain: null on first use, shared by two owners,
or never released. The sparse kinds were missing from every one of them (`1-77`,
`1-78`). A new ARC-owning kind is not done until each of these covers it, with a
heap-balanced case per position.

**A string payload is written in place only after a uniqueness test.** An
assignment shares the payload by retaining it. `bucle_string_arc_append` is
that test for an append, so a new site that grows or edits a string in place
calls it or states the same reference-count rule. The count proves uniqueness
only because a `for` source and a default parameter retain what they borrow
(DG-1-58-A), and a default `record`, `tuple` or `variant` parameter retains each
ARC leaf (DG-1-63-A), so a new site that borrows an ARC handle or an aggregate's
leaves across code that can write its source retains them too. `s = s + a + b`
and a `string[N]` target still concatenate (DG-6-9-B). An assignment from a
borrowed collection refills its target on the same count (DG-6-12-A), so an
unretained borrow of a collection would see the new value rather than keep the
old one.

**A `dynarray` may hold spare capacity past `product(shape)`.** Those slots own
nothing and their bytes are unspecified, so anything that walks elements counts
`product(shape)`, never `cap`, and a growth into them zeroes a slot before it
constructs one.

**No `dynarray` extent is negative, at any rank.** Creation and `resize` each
refuse a negative extent, so an extent fact of any rank is sound. `6-6`'s
`E + c` proof is held to rank 1 only by its own wording and can widen.

**The header-stability allowlist decides how far an extent fact travels.**
`6-3`'s allowlist (DG-6-3-A) and `6-6`'s extent facts (DG-6-6-A) share it:
lowering carries a creation extent or `let n = a.dimensions(k)` forward only
past statements the allowlist accepts, and may then drop a bounds check. A node
kind, builtin or method added to it must not be able to change any header, or
an access goes unchecked against a stale extent. `t1205`-`t1207` read past
their arrays if that rule breaks. Its one method beyond `.dimensions` is a
list's `append` with header-inert arguments (BUCHAR/6-13): a collection
argument would be copied in, and that copy is the step to re-check before
admitting more. The loops `pi.bu` still checks are indexed by
an offset - `r[offset + i]`, `r[i + j]` - which no extent fact proves. A check
no fact proves is left to the middle end's range check elimination (DG-6-8-A).

**A plain parameter is immutable, so a callee cannot change the header of an
array passed by plain borrow** (DG-1-53-A). A callee still reaches every module
global, so an array that is one stays exposed.

**A typed element address is a promise about every accessor** (DG-6-5-A).
`mark_typed_dynarray_element` registers a `dynarray` element of a plain
integer or real type, and every later load or store through that address at
that type is tagged with the C type's alias tag. That is sound only while
nothing reads or writes the element as another type: a C kernel reads it
through an lvalue of the same C type or as bytes, and generated code never
puns it. A new element kind whose storage is punned - as a `variant` payload
is - stays unregistered, and so does any address derived from an element
rather than the element itself. The slot `buchar_list_append_slot` returns is
registered the same way (DG-6-13-A), so a list kernel reads or writes an
element only as bytes or through an lvalue of its own C type.

**A `dynarray` a program can read is never null** (DG-6-5-C). Parameters,
source reads of a variable and the declaration's producing call state
`nonnull` and a dereferenceable header, so a null reaching any of them is
undefined behaviour rather than a crash. It holds because a read before a
declaration is refused and every runtime constructor traps instead of
returning null; a change that lets a declared `dynarray` start out null, or a
runtime door that answers null with a `dynarray`, must remove the facts first.
`kDynArrayFixedHeaderBytes` restates the header's fixed size, which
`buchar_collections_rt.c` asserts.

**A linalg kernel takes its suffix from the elements it reads.** The shared
`sfx` in the linalg builtin arm comes from the result type, which is `float`
for `norm` of an `int` vector, so an arm whose result domain differs from its
operand's chooses its own suffix from the operand (BUCHAR/1-76). An arm whose
answer depends on an element's top bit - an extremum, a conversion to
`float` - takes `_u64` for a `uint64` element through `buchar_linalg_is_u64`;
one that only wraps, as `sum` and `dot` do, keeps `_i64`.

**A module global needs its slot materialized in each function frame.** A
language arm that resolves an assignment target through `C.slots` calls
`impl_materialize_global_slot` first, as the string-append and `variant` arms
do. A global has no slot in a frame until then, and an arm that falls back to
core on a miss gets core's generic store instead of its own (BUCHAR/1-76).

**A string slot may hold a key view, which owns nothing and ends nowhere.**
A string `let` admitted by `key_view_candidate` holds a stack payload pointing
into another string's bytes: it has no heap block and no terminating NUL, and
its header's refcount is one no release reaches (DG-5-41-A). The admitted
positions in `key_view_use_admitted` may grow only by a position that reads the
key in place for the duration of the call. A position that keeps its key -
`insert`, `put`, and any new one - first copies it with
`buchar_materialize_key_view`, and a consumer that reads a string as a C string
or retains it never receives one (BUCHAR/5-41).

**A paired subscript trusts a key word, so its proof must stay lexical.**
`buchar_assoc_value_addr_paired` takes the slot the last `contains` found when
the 8-byte key word matches the one that `contains` recorded, and never compares
the key (DG-5-42-A). The match means "the same key" only while the key is one
immutable binding alive since that `contains`: a dead string's payload address
is reused, and the next string there carries a different key.
`assoc_subscript_paired_with_contains` admits only a subscript in the
then-branch of `if m.contains(k):`, with `k` an immutable `let` or by-value
parameter and every use of `m` in the branch the table of a subscript or of a
member access. A widening of those rules must keep both properties, and a
runtime change that moves a key's slot or empties it clears `memo`
(BUCHAR/5-42).

**A `bigint` is widened before it is copied in** (`5-38`). Widening an
integer into a `bigint` slot builds a fresh +1 registered as a statement
temporary; a copy-in that runs first sees a machine word, and one that runs
after it moves the fresh value. `buchar_value_for_typed_store` therefore widens
before `copyin_arc_decl_value` and calls only the complex widening after it,
because a second bigint widening would hand a handle to `from_i64`. A staging
buffer widens through `buchar_widen_value_for_typed_store`, and the container's
element witness retains what it copies. The string element witness is retain
and release and knows no payload, so it is every shared-immutable ARC leaf's
witness; a `bigint` element installs the string markers.

**A stepped `range` records no index fact** (`1-96`, DG-1-96-C).
`RangeLoopScope` records `lo >= 0` for `range(n)` and for `range(a, n)` with a
literal `a >= 0`, and index-check elision trusts it. A step can count down past
0, so the three-argument form records nothing and keeps every check. Extending
the fact to a step means proving the step positive while compiling.

**A `ref[T]` write-through is the plain assignment at the referent** (`1-99`).
`impl_buchar_lower_assign` has two arms that each lower the RHS themselves: the
reference arm, at the referent's address and type, and the plain-target path.
A step the plain path takes before its RHS is lowered is owed by the reference
arm too, and both call the same helper for it: `buchar_claim_assigned_literal`
(DG-1-14-A), without which the literal op builds a second array at the declared
extent and a runtime extent traps, and `buchar_empties_arc_static_array`
(`5-26`), without which `a = []` leaves null ARC elements. A field or element
reached through a reference names no reference symbol and takes the plain path.

**Releasing ARC locals at scope exit rests on three invariants** (`5-12B`).
BUCHAR owns its function and program lowering, so `impl_buchar_lower_def_fn`,
`impl_buchar_lower_program` and `impl_buchar_lower_return` call core
`emit_scope_releases` before each `ret`. (1) An uninitialised ARC local -
`var s: string;`, an ARC-leaf record or tuple with no initializer - is
zero-initialised at its declaration, or the release reads stack garbage. (2) A
value returned by identity is passed as `skipReturned` and moves to the caller;
a borrowed sub-object return is retained. (3) An `own` or copied ARC parameter
is released; a borrowed or `ref` parameter is not. A new ARC kind, local shape
or return shape keeps all three.

**BUCHAR's `sem_to_bir` is a second sem-to-BIR mapping** beside core
`bir_type`, and the two agree on aggregate layout: an aggregate embedded in a
record, tuple or element is laid out inline through `sem_to_bir_inline`, as
core uses `bir_type_inline`. If they disagree, `sizeof` differs and a copy
moves half the aggregate.

## Runtime

**The `dynarray` header's integers are `dynarray_header_int`, never `int64_t`**
(DG-6-5-B). It is `_BitInt(64)`, whose alias tag differs from an `int`
element's `long long`, which is what lets the optimizer keep the header in a
register across element stores. A field reached through an `int64_t*` would
put two tags on one object and let a write be reordered past a read, so the
extents are copied only as bytes. `check_runtime_fragments.py` check 11 fails
if the two tags ever coincide or the header stops being read as `_BitInt(64)`.
A `list`'s `len`, `cap` and `elemSize` take the same type since BUCHAR/6-13,
for the same reason, and check 11 does not cover them.

**No sparse extent is negative.** A declared or converted sparse value takes
its extents through `buchar_sparsearray_set_extent` or
`buchar_sparsematrix_new`, which refuse a negative one as `dynarray` creation
does, and both `.bud` reshape thunks are reached only after the container
refuses a negative shape. `buchar_sparsematrix_adopt` checks nothing, so a new
caller passes extents read from an existing value, as the kernels do, or
checks them itself.

**A resource runtime door answers a NULL handle instead of dereferencing it**,
with `io_invalid` / `net_invalid` - never opened, which is not `io_closed`. All
five fragments keep this and a new family or door must too, guarding before the
`!stream` test, which is itself a dereference. It is load-bearing:
`TypeKind::Resource` is a class-1 module global that legitimately stays null.

**Variant values are an available `assoc` payload.** `assoc` and the existing
managed values draw on the same 64-slot `bucle_arc_registry`, so registry
pressure remains a live constraint for anything that adds a managed type.

**A new solver backend is a new fragment plus one accessor symbol, never an
edit to the dispatcher.** `buchar_direct_rt.c` is split into dispatcher, shared
structural analysis, and one file per backend; a whole provider loader cost the
dispatcher one line in `buchar_direct_init`, the external arm of
`select_backend`, and a release hook.

**A direct-solver adapter includes exactly one file**,
`languages/buchar/providers/buchar_direct_provider_v1.h`, and is reached
through `BUCHAR_DIRECT_PROVIDER` or by being listed in a pack's
`providers/direct_v1.index`. A library the index does not list is not loaded.
`python tests/providers/check_direct_providers.py --build <dev|stable>`
exercises all of it against fixture libraries; run it after any change to the
registry, the loader, or a pack layout. The operational contract is
`docs/howto/enable_external_direct_solvers.md`.

**A map-family member is worth building only if its door inlines to an
instruction.** `sqrt_into` is 7.0x the language's own loop in cache and 2.2x
out of it, because the `bucle_rt_*` door is `always_inline` and the loop then
vectorizes to `llvm.sqrt.v4f64`; `exp_into` is within noise, because a
transcendental is one CRT call per element on both sides and there is no vector
math library here. A slice proposing a whole-vector form of anything should
expect the same split and measure before, not after. `floor` and `ceil` are the
two members that could vectorize and do not, because `-fno-builtin-floor` /
`-fno-builtin-ceil` keep the emitted CRT surface readable rather than hidden
behind `llvm.floor`; whoever wants `vroundpd` in those two loops owns the audit
question with it.

## Performance records

The domain's benchmarks and their measurements are in the phase logs: the pi
benchmark and its profiler in `BUCHAR/BENCHMARK-1`'s, the heat stencil and
k-nucleotide in `BUCHAR/BENCHMARK-2`'s, spectral-norm and n-body in
`BUCHAR/BENCHMARK-3`'s, and the newest figure in the latest closed phase's log.
