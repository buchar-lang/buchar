<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-7 - a program's top level is program-lifetime storage

**Commit:** `b16898b1` (2026-08-02)

A `def` that read a `let`/`var` declared at program top level returned
uninitialised memory: no diagnostic, no crash, exit 0, identical in both modes.

**Mechanism, corrected during scheduling.** The recorded diagnosis named
`lower_symbolic_body_with_subst` and capture; both were wrong. The `def` lowering
path *copied* the caller's slot map instead of clearing it, the way
`lower_section_fn` already does for module init/final. An outer symbol therefore
still resolved to a slot — but to a BIR ValueId owned by another function, which
the backend materialised as a fresh, never-stored `alloca`.

**A second instance, found while scheduling: module globals were affected too.**
`ensure_slot` caches a global's `Op::GlobalAddr` into the slot map, so a read in
`main` *before* the `def` was lowered poisoned the copied map exactly like a
local — `print(c); def g … print(g())` printed `1` instead of `99`, while the
def-first ordering worked. That is why every existing module test passed, and it
means the defect split in two: the copied map (which corrupts globals) and the
missing storage (which is the language question).

**DG-1-G — resolved: a program's top level *is* its module top level.** The gate
was first answered "diagnose, do not promote", on the grounds that promotion
needs the generic `quantity` of **2-2** and `derive` of **3-3**. Reviewing the
result showed that reasoning was misapplied and the outcome unacceptable: the
identical program was legal in a `module` file and an error in a program file.

Two findings retired the blocker.

- Those phases are about crossing a **module boundary**. A program's globals are
  file-private and are never exported, so promotion needs neither.
- The `quantity` case is **unreachable** regardless: the grammar refuses a `def`
  inside a `using` block (`Expected <stmt>, got '::'`), and a `using`-scoped
  quantity is invisible outside it (`unknown identifier`). A `def` can therefore
  never capture one, and 2-2 is not involved.

So every top-level `let`/`var` of a program now becomes a file-private BIR global.

- **Lowering, half (i).** `impl_buchar_lower_def_fn` moves the caller's slot map
  aside and clears it. `ensure_slot` re-materialises a global's address in the
  def's own frame, fixing the ordering defect outright.
- **One storage mechanism for both file kinds.** The module-global machinery was
  extracted from `lower_module_program`'s lambda cluster into
  `GlobalValueLowerer`, which both paths construct. They differ only in policy —
  linkage, init site, release site, and whether an unstorable type is a hard error
  or declines — recorded as a table on the struct.
- **Promotion changes storage, not initialization.** Rather than teach the global
  path to initialize, a promoted symbol's slot is *primed* to its global's address
  and `impl_buchar_lower_value_decl` runs unchanged, writing into it. All the
  per-type and per-initializer-form rules (ARC retain on a borrowed read,
  whole-static-array copy by value, record field defaults, dynarray construction)
  stay in one place and are shared by both storage classes. The first attempt did
  duplicate them in the global path and produced exactly the divergences that
  predicts: a missing ARC retain (t295) and a static-array init that assumed a
  literal (t277).
- **Semantics.** `hook_buchar_check_cross_frame_read` (a rule inside the existing
  `fixup_recursive_call_types` pass, so the hardcoded pass plan is unchanged)
  rejects a read or write of another *routine's* frame. A file's top level is
  reachable in both file kinds. Which **types** can be stored statically is a
  lowering decision, so the two layers share no duplicated classification.
- **Lowering, the safety net.** `impl_buchar_lower_identifier` is BUCHAR's sole
  identifier-read funnel: a value symbol with neither a slot nor a `symToGlobal`
  binding is a positioned lowering error rather than a fabricated `alloca`. With
  the top level promoted, the only value that still reaches it is a borrowed
  `view`/`ref` descriptor, which belongs to the frame it borrows into.
- **`Builder::global_addr_hoisted` (core).** A primed address is appended, but
  later hoisted allocas insert *ahead* of it, which left it defined after the
  instruction reading it ("bulk-memory destination must be a defined pointer",
  t293). The new hoisted form inserts at the entry-block hoist index, mirroring
  the existing `store_null_hoisted` and for the same documented reason.
  `Op::GlobalAddr` lowers to an LLVM constant, so its position is free.

## Scope of promotion

Promotion is declined, leaving an ordinary frame local, when:

- the declaration **states no initial value** (`var l: list[int];`). Default
  construction is per-type and lives in the local value-decl path; a global
  created null would segfault on first use. Widening this means giving
  `GlobalValueLowerer` the same default-construction vocabulary.
- the type has **no static storage**: a borrowed `view`/`ref` descriptor, or a
  Function value.

Both boundaries are stated at the declining site, not left implicit.

## Files changed

- `languages/buchar/lowering/src/lower_ops.cpp` (`GlobalValueLowerer`; program
  promotion; slot priming; `promoted_slot` reuse at the eight declaration
  allocation sites; slot-map clear on `def` entry; identifier-read safety net)
- `src/compiler/bir/builder.cpp`, `include/bucle/compiler/bir/builder.hpp`
  (`global_addr_hoisted`)
- `languages/buchar/sem/src/json_hooks.cpp` (frame classification,
  symbolic-capture walk, hook, registration)
- `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp`
- `languages/buchar/sem/buchar_sem.json` (`cross_frame_read_check` rule)
- `docs/languages/buchar/language_contract.md` (§3 "Frames and top-level
  storage"), `docs/languages/buchar/overview/language_ai_guide.md`,
  `docs/languages/buchar/semantics/semantic_hooks_reference.md`
- `docs/todo.md`, `docs/done.md`
- Tests: `t523_def_reads_toplevel_let`, `t524_def_reads_toplevel_var` (read and
  write, mutation visible to the program), `t525_symbolic_capture_cross_function`,
  `t526_module_global_read_before_def` (the ordering regression),
  `t527_def_frame_supported_reads`, `t528_def_reads_toplevel_view` (the residual
  boundary, expected-error)

## Generated files regenerated

Yes — `bucle gen --language buchar` and `bucle submit --language buchar --what
all` (59 records promoted). Only `languages/buchar/sem/src/passes.cpp` and
`package.cpp` changed, which is what a new sem rule should touch.
`check_regen_idempotence.py` OK for all three languages.

## Validated

BUCHAR 509/509 under `--strategy parity` in **both** source modes (dev via
`clang-release-dev-win`, stable via `BUCLE=…/clang-release-win/…`). Because this
touched core `Builder`: PASCALLI 91/91, BUBAS frontend 15/15 and compile 15/15.
`python tests/docs/validate_agent_docs.py` OK; `git diff --check` clean. Both
documentation examples were compiled and run, and their printed output matches
what the prose claims.

Promotion was developed against the suite rather than asserted: it went 48 → 15 →
13 → 10 → 3 → 0 failures, and each drop is a distinct defect recorded above
(uninitialised declarations, unprimed slots on the assignment path, duplicated
initialization logic, hoist ordering).

## Remaining risk

`view`/`ref` are excluded by type, not by borrow analysis. A `view` at the top
level now borrows a promoted global, so it *could* have static storage; making it
so is 5-23 work and would also have to move t522, which pins a module rejecting a
view global. Until then a captured `view` is a lowering diagnostic.

A promoted global is released at the end of `main` via `GlobalValueLowerer`,
because `emit_scope_releases` deliberately skips global-backed symbols; a program
that never reaches the end of `main` (a runtime-error exit) does not run those
releases, matching the pre-existing behaviour for imported units. The symbolic
capture walk follows nested symbolic calls with a visited set, so a mutually
recursive pair terminates, but it reports against the outermost expansion site
only.
