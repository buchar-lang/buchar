<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-31 - a resource crosses a module boundary

**Commit:** `b058d217` (2026-09-25)

A record carrying an open handle now crosses an `import` and works. So does a
bare handle as a parameter or a return, which was refused before. The phase
landed S1 rather than stopping at S0's refusal, and S2's two cases with it.

**The specification's S0 is superseded rather than skipped.** S0 was "refuse
instead of miscompile", deliberately set as a floor worth landing even if S1
never was. S1 proved to be one arm in one function, so refusing became the
wrong answer: `BUCHAR/7-17` needs the record to cross, and a refusal it does
not need is a refusal someone has to remove later.

**What was actually missing was smaller than "materialise the descriptor"
sounds.** `Type::name` is the whole of what distinguishes `file` from
`listener` (`1-18A`, per `DG-1-18-A`), and `buchar_ensure_resource_type`
already interns one by name in any context. ModuleResolutionPass never called
it, because `materialize_type_spec` resolves a bare named type through
`lookup_named_type` - the injected TypeName symbols of the module being
extracted and of already-resolved unit scopes - and a handle type is declared
in neither. It is declared in the PROGRAM ROOT scope, by each surface's own
`hook_buchar_declare_*_names`, which this pass cannot see. So the name resolved
to nothing, the field materialised as `error`, and the record crossed with its
field's type gone.

`variant` had already met this exact wall and been given its own arm
(`BUCHAR/1-36`). The fix is that arm generalised.

**The silent class is exactly the names BUCHAR predeclares, and that is worth
stating because it is counter-intuitive.** A field this pass cannot materialise
normally does no harm: `quantity`, a static array with a named extent, a
forward reference to a later type - each was measured, and each is caught
downstream, because the name is undeclared in the IMPORTING program too and the
dimension registry says so in a located diagnostic. A predeclared name is
declared there. Every downstream check therefore passes and only the descriptor
is missing, which is why this defect reached lowering instead of a diagnostic.

**So the audit the specification asked for found four more, and they are not
handles.** `1-39`'s log said to read it first and to consider auditing the
remaining kind lists rather than only this one. Doing that turned up the same
defect, one line away in the same function, for the four closed vocabularies -
`io_status`, `net_status`, `direct_factor_class`, `direct_provider_policy`. A
record with an `io_status` field crossed an `import` and compared as `error`
against `io_status` at the importer's use site. Nine handles and four
vocabularies are one list now, `buchar_lookup_predeclared_type`, and the
maintainer approved widening the phase to cover it. Narrowing back to
`TypeKind::Resource` would have left the identical miscompile in place for the
type a file surface returns from every call.

**A bare handle in a signature now crosses too, and that is a consequence
rather than a second fix.** `materialize_function_signature` runs every
parameter and return through `materialize_type_spec`, so the arm that fixed the
field fixed the signature. `def port_of(l: listener) -> int` and
`def dial() -> listener` both work; `7-17` needs both.

**A bare handle as a module GLOBAL is still refused, and is now refused
honestly.** `is_global_storable` has no `Resource` arm, so `var shared: file;`
in a module is a located "cross-module storage is not yet supported". Before
this phase it was not refused at all - `materialize_type_spec` returned null,
`is_composite_type_spec` does not recognise a `DimNameASTNode`, and the symbol
was injected with an `error` type. The refusal is new; the storage decision
behind it is untouched.

**Two ownership questions were measured rather than assumed, because `1-39`'s
log is about a phase that assumed one.** A record-with-resource module global
initialised in place leaks; a record-with-`list` one does not. That looked like
a fifth instance of the same pattern and is not: the leaked blocks are the
initializer's string TEMPORARIES, `<module>_init` does not drain its ARC
temporary frame, and the same leak reproduces with
`var joined: string = "alpha" + "beta";` and no resource anywhere. It is
pre-existing, reproduces identically on the Stable tree, and is recorded under
*Remaining risk* rather than fixed here.

**Files changed**

* `languages/buchar/sem/src/json_hooks.cpp` - `buchar_lookup_predeclared_type`,
  the union of the nine handle names and the four vocabularies, placed after
  the last `buchar_ensure_*_type` it calls.
* `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp` - its
  declaration.
* `languages/buchar/sem/src/module_resolution_pass.cpp` - the arm in
  `materialize_type_spec`, in both the `DimNameASTNode` and the
  `PrimitiveTypeASTNode` branch.
* `tests/buchar/cases/compile/t1123_module_record_resource_field` - new; a
  `file` field and an `io_status` field, built on both sides of the boundary.
* `tests/buchar/cases/compile/t1124_module_record_socket_return` - new; a
  `listener` in a record and bare, returned across it, 20 rounds.

**Generated files regenerated**

* The three language trees were regenerated before the first Dev build, per the
  stale-tree rule. That regeneration was itself evidence for it: the Dev
  `bucle.exe` in the tree predated `BUCLE/REPRO-1`, so its first `gen` emitted a
  `tools/buchar/cli/main.cpp` with no `version` subcommand; regenerating after
  the rebuild produced the correct one.
* Nothing needed submitting. The change is entirely in handwritten language
  sources, so `idempotence --language buchar --build dev` reports the 66 indexed
  files already matching the stable tree.

**Validated**

* `cmake --build --preset build-llvm-mingw-release-dev`: clean, no warnings.
* `test.py run buchar compile --strategy parity --build dev`: **1198/1198**.
  The full suite rather than a filter, as the specification requires: the guard
  this changes is on the path of every `import`.
* `buchar frontend` 196/196; `pascalli compile` 259/259;
  `pascalli frontend` 79/79; `bubas compile` 142/142; `bubas frontend` 30/30.
* `test.py idempotence --language buchar --build dev`: idempotent, 66 indexed
  files match the stable tree.
* **Negative-tested.** `buchar_lookup_predeclared_type` was made to return
  `nullptr` unconditionally and the tree rebuilt: `t1123` fails naming
  `cannot compare enum types 'error' and 'io_status'` and `t1124` fails naming
  `'<unknown>' and 'net_status'` plus `'dial' is not callable`. Reverted,
  rebuilt, and both re-run green. The cases detect the defect returning, not
  merely its absence.
* **Verified from a shell, not only through the harness.** Both cases were
  compiled `--emit exe --heaptrc` and run directly: exit 0, `allocs=15 frees=15`
  and `allocs=43 frees=43`. The harness cannot see a teardown fault, and half of
  what was wrong here was a leak.
* Both shapes were also measured in `--mode dynamic` with identical stdout and
  identical heap census before any case existed.
* `check_buchar_socket.py --build dev`: all six properties.
* `check_runtime_fragments.py`, `check_vocabulary_agreement.py` (8/8, 516
  symbols across 31 fragments), `check_license_notices.py` (89/89),
  `validate_agent_docs.py`, `git diff --check`.

**Remaining risk**

* *A module-global initializer leaks its ARC statement temporaries, and this
  phase did not fix it.* `<module>_init` does not drain the ARC temporary frame,
  so `var joined: string = "alpha" + "beta";` at module level leaks 4 blocks.
  Measured on Stable as well as Dev, so it is pre-existing and independent of
  this phase; it is visible here only because a record-with-resource global is
  newly reachable and its initializer's path and mode strings are temporaries.
  It is not `Resource`-specific and belongs to whoever owns module-global
  lifetime. No case pins it, because pinning a leak asserts the defect.
* *`is_global_storable` admits a `Record`, so a module global whose record
  carries a handle is accepted.* An uninitialised one is clean - the global is
  zeroed, the witness walks a null and `arc_release` is null-safe. An
  initialised one hits the leak above. The storability allowlist was not widened
  by this phase and the two allowlists (`is_global_storable` and
  `storage_class`) still agree; whether a module should own a process-lifetime
  handle at all is a question this phase does not answer.
* *The predeclared-name list is a hand-sync obligation and nothing enforces it.*
  A new handle type or vocabulary added to a surface but not to
  `buchar_lookup_predeclared_type` compiles, links, and passes every in-file
  test; it fails only when a record carrying such a field crosses an `import`.
  The function's comment says so at the site that pays it. Deriving it from the
  surfaces' own tables would need those tables to be one registry, which they
  are not - the three arrays are referenced rather than copied, so only the
  three loose literals can drift.
* *A socket case still cannot have a peer.* `t1124` asserts `port > 0` and heap
  balance over 20 rounds, which is everything reachable without one, for the
  reason `1-39` recorded: the harness runs one program and `BUCLE/NETWORKING`
  offers no `connect`.
