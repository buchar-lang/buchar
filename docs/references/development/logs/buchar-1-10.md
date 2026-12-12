<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-10 - the aggregate-literal helpers do not recurse

**Commit:** `ba51472b` (2026-08-04)

A user-reachable segfault split out of 3-2V(c), which sidestepped it by
materialising through `ListConstructorASTNode`. The entry recorded two faces.
Probing the built compiler before writing any code found **five**, and the two
that were not recorded were the severe ones.

| Probe | Before |
| --- | --- |
| `var o: list[list[int]] = [[1,2],[3,4,5]];` | compiles clean → SEGFAULT |
| `o = [[1,2],[3,4]];` (assignment) | compiles clean → SEGFAULT |
| `var p,q: list[list[int]] = [[1,2]],[[3,4]];` (grouped) | compiles clean → SEGFAULT |
| `let bad: float = [1., 2.];` | compiles clean → prints `0` |
| `def f() -> list[int]: return [1,2,3];` | `IR verification failed` (SG1) |
| `def f() -> int: return [1,2,3];` | `IR verification failed` (SG1) |
| `take([1,2,3])` (call argument) | **the compiler itself segfaulted** |

`hook_buchar_check_return_type` wired only the *tuple* helper, never the list
one, so a bracket literal at a `return` reached lowering untyped and emitted
`ret void` against a value-returning signature. The call-argument site was worse
than a miscompile: the untyped literal produced no value, lowering dropped the
argument entirely, BIR emitted `call i64 @take()` against a one-parameter
callee, `--verify-bir` **accepted it**, and LLVM emission crashed.

**One cause, and the fix is sem-only because of a self-guard.**
`ArrayLiteralASTNode` has no sem self-typing rule (zero occurrences in
`buchar_sem.json`), so its `resolvedType` is null and `buchar_types_compatible`
waves it through — a null `actual` is load-bearing across the language and must
not be touched. Lowering maps the node *unconditionally* to
`buchar_lower_list_construct`, and that op self-guards on `resolvedType` being
`List`. **Typing the literal is therefore the entire switch**: no lowering,
JSON, generator, or regeneration change was needed for Slices A and B. Both
edited files are `ownership.handwritten` in `manifest.json` and absent from
`generated_files.lock.json`, and `buchar_init.cmake` wires them into
`_BUCHAR_HW_SRCS` with no Dev/Stable root — so Dev and Stable compile the same
translation units.

**Slice A — recurse and reject.**
`buchar_propagate_list_literal_expected_type` now claims nested elements the way
the tuple helper always claimed its own. A new
`buchar_reject_unclaimed_array_literal` — deliberately a *separate* helper, so
the null policy stays intact — reports a bracket literal against a type no
literal can build. Both are wired at **five** sites, not the four the entry
named: single decl, grouped decl, assignment, return, and
`hook_buchar_validate_call_arguments`.

**Slice B — DG-1-10-B, resolved as inference rather than rejection.** The
roadmap recommended rejecting the `:=` form; the maintainer chose to infer,
consistently with 3-2V(c)'s treatment of `{…}`. `:=` means infer, so a bracket
literal now yields `list[list[…[T]]]`, one list level per nesting depth. The
governing distinction is taken verbatim from 3-2V(c)'s `listingDepth`: **ragged
LENGTHS are legal and are exactly why the target is a nested `list` and never an
`array[T, n, m]`; mixed DEPTH has no type at all** and is a positioned
diagnostic. Leaf types unify identically-or-numerically (`float` if any leaf is
real, else `int`) — the same tolerance `buchar_list_elem_compatible` already
granted a declared list, so the inferred and annotated forms accept the same
programs. Verified equal: `var d: list[float] = [1, 2.5, 3]` and
`let i := [1, 2.5, 3]` produce identical output and identical BIR.

**Slice C — the zero-argument `array[T, n]()`.** Independent of the sem defect
and confirmed as its own site. Semantics always intended the no-argument form as
a default-zero target (`buchar_check_collection_ctor_conversion` returns early on
`argCount == 0`), but `impl_buchar_lower_array_construct` zero-initialised only
when the element type transitively owned ARC, so a POD buffer was raw stack
memory. Reproduced exactly: after a dirty stack `array[int,3]()` printed
`8258 49 38`; the entry's recorded `31` was the same effect. `dynarray` was
never affected — `construct_dynarray_value` is default-zero.

**Blast radius was measured, not feared, and turned out to be zero.** The entry
warned that the change would break previously-accepted programs across the whole
suite. Surveying all 109 bracket literals first showed every declared
initializer already targeted `array`/`dynarray`/`list`, with no bracket literal
in return or assignment position; the full suite then passed **540/540 unchanged
before any golden was written**. No existing golden was pinning a wrong answer,
so the 3-2T/t534 precedent was never needed.

`t434_if_branch_list_arc` is fixed as a side effect and needed no edit. It
declared `let a := [x, x+1]` to exercise 5-22's ARC slot handling but never read
`a`, and the `:=` form built nothing — so it passed **vacuously**. Its BIR now
contains 2 `buchar_list_new` and 3 `buchar_list_append` where it previously had
none, so it finally tests what its comment claims.

**Files changed** — `languages/buchar/sem/src/json_hooks.cpp`,
`languages/buchar/lowering/src/lower_ops.cpp`, `docs/todo.md`, `docs/done.md`,
and seven new cases `t560`-`t566` under `tests/buchar/cases/compile/`.

**Generated files regenerated** — none required (both sources are handwritten).
`bucle gen` was run for all three languages only to populate the empty
`out/generated/` tree so the dev preset could be configured; nothing was
submitted.

**Validated** — clean builds of `clang-cl-release (buchar/stable)` and
`clang-cl-release (buchar/dev)`, no warnings. BUCHAR compile parity **547/547**
on both the stable and the dev binary (the harness prefers dev, which did not
exist during the first runs, so it was re-run). PASCALLI compile 91/91, BUBAS
compile 15/15, BUBAS frontend 15/15, BUCHAR frontend 2/2 — all `--strategy
parity`. Documentation validated with
`python tests/docs/validate_agent_docs.py`. All nine original probes re-run and
confirmed fixed. No failures at any point.

**Remaining risk** — two pre-existing ARC-ownership defects are deliberately
untouched and are recorded as a new `docs/todo.md` phase (1-11). Slice A makes
the bracket form *identical* to the already-correct constructor form, so it
inherits that form's leak behaviour exactly — no worse, but not better either:
`list[list[int]](list[int](1,2), …)` reports 8 leaked blocks under `--heaptrc`,
and a `list[T]` function-local reports 2, while a top-level list local is clean.
The inferred and annotated forms leak identically, so Slice B introduced no
divergence. Separately, `--verify-bir` accepted a zero-argument call against a
one-parameter callee, which is what let the argument-site crash reach LLVM; a
BIR arity check would have caught it earlier.
