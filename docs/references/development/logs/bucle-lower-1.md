<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/LOWER-1 - an undeclared `Op::FnAddr` is an external reference, not a `void()` stub

**Commit:** `772dc805` (2026-09-30)

`bir_to_llvm.cpp` declared a `void()` function for an `Op::FnAddr` naming a
symbol the BIR module does not carry. A definer that later filled the body read
two arguments off a function that had none, and the compiler died with SIGSEGV.
The fallback now declares the name with the signature the instruction already
carried, the BIR verifier checks that the signature is there to be read, and the
declare-first workaround every caller had to remember is gone.

| Situation | Before | After |
| --- | --- | --- |
| `FnAddr` on a name the module carries | that function's address | unchanged |
| `FnAddr` on a name it does not | `void()` declaration | declaration with the real signature |
| ... and a definer then fills the body | SIGSEGV, nothing written | body filled correctly |
| ... and nothing ever defines it | link error naming the symbol | unchanged |
| `FnAddr` whose `ty` is not ptr-to-function | reached the `void()` fallback | BIR verification refuses, naming the callee |

## The gate rested on a premise the call sites contradict

`todo.md` posed the gate as *what an undeclared `FnAddr` should mean*, and noted
that refusing it is one answer because "it cannot infer a signature". It always
could. `bir::Builder::fn_addr(name, fnPtrTy)` takes a **pointer to** the function
type - `bir_builder_api.md` documents it that way, `bir_type` returns exactly
that for a sem `Function` or `Procedure`, and all twenty-two producers in core
and in BUCHAR build it so. The type sat in `I.ty->params[0]` at every call.

The old fallback even computed it, on the line before it threw it away:

```cpp
llvm::Type* ptrTy = I.ty ? lowerType(I.ty, C) : llvm::PointerType::get(C, 0);
(void)ptrTy;
```

`Op::GlobalAddr`, eleven lines below in the same switch, already reads its
pointee from that same slot and declares an external symbol "whose definition
lives in another module - the linker resolves it". So the answer was not a new
convention to invent but the sibling op's existing behaviour, which `FnAddr` had
been missing rather than declining.

Refusing in the backend was rejected on two grounds. `bir_to_llvm.cpp` holds no
source location, so its diagnostic can name an instruction index and no program
text - and the case it would refuse is legitimate, because a runtime fragment's
symbol is *supposed* to be undeclared at that point. The genuine defect a
refusal was aimed at is already refused where a diagnostic can be positioned:
three `set_lower_error` sites (`BUCLE/CALLBIND-1`) reject taking the address of
a subprogram lowering never declared. Hardening each definer instead was
rejected as treating the symptom - it repairs one crash shape, leaves a
wrong-signature declaration miscompiling whatever *calls* it, and would be
repeated in five BUCHAR definers and every one a future language writes.

The reasoning is in `docs/visions.md` (DT4).

## The crutch's removal is the coverage

`assoc_elem_desc` in BUCHAR lowering took the address of one of the five fixed
element witnesses and had to pre-declare it first, under nine lines of comment
explaining this exact segfault (`DG-1-36-D`). That pre-declaration is deleted,
which is what gives the repaired fallback a route from ordinary source: an
`assoc` with a string element now reaches it, and `t957_assoc_contract` already
compiles one.

**Negative-tested in both directions, not argued.** With the crutch gone and the
old `void()` fallback restored, `bucle compile` on `t957`'s source exits **139,
SIGSEGV, writing no output** - the defect reproduces exactly as described. With
one producer temporarily passing a bare function type instead of a pointer to
one, the new verifier rule refuses at exit **6** with `BIR verification failed:
function 'main', block 'entry', instruction 79: fn_addr of
'buchar_elem_witness_string' must be typed as a pointer to a function type` - a
named refusal rather than a crash. Both patches were reverted.

**What it costs the emitted module: nothing in content.** Pre- and post-change
emission of `t957` were diffed directly. The BIR loses exactly the two lines the
crutch declared. The LLVM module's line multiset is *identical* - 79 lines moved,
79 arrived, and `sort`ed output compares equal - because the witness is now
created when the `FnAddr` instruction is translated rather than up-front by the
pass that declares every BIR function, so its definition sits *later* in the
module (line 1931 to line 2136 in `t957`) and is otherwise byte-for-byte what it
was, `internal` linkage included.

One deliberate asymmetry: the emitter's last-resort `void()` stays, for an `ty`
that is absent or malformed. A verifier the caller bypassed is not a reason for
the backend to dereference nothing.

## Files changed

* `src/compiler/lowering/bir_to_llvm.cpp` - the `Op::FnAddr` fallback declares
  the name with the `FunctionType` in `I.ty->params[0]`, naming the phase and
  the `GlobalAddr` parallel it now follows.
* `src/compiler/bir/verifier.cpp` - `Op::FnAddr` must carry a name and a
  ptr-to-function type; the comment says why the shape is checked rather than
  assumed at the emitter.
* `languages/buchar/lowering/src/lower_ops.cpp` - `assoc_elem_desc`'s
  pre-declaration removed; its comment rewritten from a warning into the reason
  the site no longer needs one.
* `tests/buchar/cases/compile/t957_assoc_contract/expected.bir` - the two
  crutch-declaration lines removed.
* **492 `--deep` goldens refreshed across all three languages**, at the
  maintainer's request: BUCHAR 15 `.ll` + 15 `.sem.txt`, PASCALLI 185 `.ll` +
  185 `.sem.txt` + 62 `.bir`, BUBAS 30 `.ll`. One line of that is this phase's;
  the rest is drift other landed phases left behind, classified below.
* `docs/visions.md` - the resolved gate and the rejected options (DT4).
* `docs/todo.md` - `BUCLE/LOWER-1` removed, its gate row removed, class K's
  active members reduced to `LOWER-2`, and wave 2's column B reduced from "one
  of two" to `BUCLE/PARITY-1` (DT1, DT3, DT4).

## Generated files regenerated

* All three language trees regenerated before the first Dev build, per the
  stale-tree rule. Nothing needed submitting: every source edit is handwritten
  core or handwritten language lowering, and
  `test.py idempotence --language buchar --build dev` reports the 66 indexed
  files already matching the stable tree.

## Validated

* `cmake --build --preset build-llvm-mingw-release-dev` and
  `build-llvm-mingw-release-stable`: both clean, no warnings.
* `test.py run buchar compile --strategy parity --jobs auto --build dev`:
  **1229/1229**. The full suite, not a filter: `bir_to_llvm.cpp` and the BIR
  verifier are core and every case passes through both.
* `test.py run buchar compile --strategy hardcoded --jobs auto --build stable`:
  **1229/1229** - the second configuration, compiling the same core against the
  submitted language tree.
* `buchar frontend` 201/201; `pascalli compile` 264/264 (parity);
  `pascalli frontend` 79/79; `bubas compile` 145/145 (parity);
  `bubas frontend` 30/30. The class-K obligation: the write set is core, so the
  other two languages owe regressions rather than BUCHAR alone.
* Negative tests in both directions, and the emitted-IR diff, as described
  above.
* `--strategy hardcoded --deep` after the golden refresh, on **both** trees:
  BUCHAR 1229/1229, PASCALLI 264/264, BUBAS 145/145 on Dev, and the same three
  on Stable. Dev and Stable agreeing is the property the refresh restores: a
  deep golden recorded under one preset was previously unreproducible under the
  other, which is what the `!DIFile` normalization existed for.
* `check_runtime_fragments.py`, `check_runtime_ownership.py`,
  `check_runtime_abi.py` (537 described against the 532-symbol baseline),
  `check_vocabulary_agreement.py`, `check_license_headers.py` (3803 files),
  `validate_agent_docs.py`, `test.py idempotence --language buchar --build dev`,
  `git diff --check`.

## Remaining risk

* **230 of the 256 `--deep` goldens were stale before this phase, carrying three
  other phases' landed behaviour, and the refresh records all of it at once.**
  Every changed line was classified before the refresh was accepted. The three
  categories: (1) `!DIFile` debug paths, now emitted relative rather than
  absolute under the `DG-REPRO-A` "does not name its builder" policy, so the
  harness's `<repo>` root substitution no longer had an absolute path to match -
  14 of BUCHAR's 15 `.ll` and all 30 of BUBAS's differ by nothing else; (2)
  `BUCHAR/1-42`'s source-link-name minting, which that phase refreshed in
  BUCHAR's goldens and not in PASCALLI's - all 62 PASCALLI `.bir` files are
  byte-identical once `__bucle.src.N.` is stripped, and the residue in 9 `.ll`
  files is LLVM re-padding a `; preds =` comment to the longer label; and (3)
  prelude growth, which renumbers every sem id - BUCHAR gained `char`,
  `net_status`, `listener`, `connection`, `proc_status` and `process_results`,
  PASCALLI gained `TProcStatus`, `TProcessResult` and eight `Proc*` constants.
  **With ids and link names erased, the sem diffs across all 200 files are
  purely additive: no semantic fact was removed anywhere.** That is the check
  separating a refresh from a masked regression, and it is why the refresh was
  accepted - not the failure count.
* *The refresh is wider than this phase and is recorded here only because it was
  asked for here.* Of 492 files, exactly one line is `BUCLE/LOWER-1`'s: the
  position of `@buchar_elem_witness_string` in `t957`'s `.ll`. A reader looking
  for this phase's effect on the goldens should expect that and nothing else.
* *The `!DIFile` filename now carries a mixed separator* -
  `languages/buchar/runtime\buchar_rt.c`, a forward-slashed relative path with a
  backslash before the basename - because that is what the fragment build
  embedded into the bitcode. It is deterministic and identical under both
  presets, which is why the goldens now hold across Dev and Stable, but it is an
  inconsistency frozen into 230 files rather than a chosen spelling.
* *About 1055 `tests/` files report as modified in `git status` while their
  content is byte-identical.* The update tool rewrote them unchanged, which
  invalidated Git's stat cache; `git diff` correctly reports only the 492 real
  changes. Clearing it needs a stat-cache refresh of the index, which is
  maintainer-owned - the repository hook refused it here, correctly.
* *The verifier rule checks the shape of `FnAddr`'s type, not its agreement with
  an existing declaration of the same name.* Taking the address of a function
  already declared with a different signature is still accepted. Under opaque
  pointers the address itself is well-formed and a `CallIndirect` is typed by its
  own `ty`, so the exposure is narrow - a definer reading the earlier declaration
  - but it is the residue of the same class this phase closed, one step further
  in.
* *PASCALLI and BUBAS coverage is regression-only.* Neither emits an undeclared
  `FnAddr` from any source their suites contain, so the repaired path is
  exercised from BUCHAR alone. It is core, and a future language reaching it
  first would be its first user.
* *The last-resort `void()` is now unreachable from any module the verifier
  admits*, so nothing exercises it but the temporary patch used to prove the
  verifier fires. It is kept as a guard against a bypassed verifier, and that is
  a judgement rather than a tested behaviour.
