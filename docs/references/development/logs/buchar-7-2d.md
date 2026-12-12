<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-2D - external provider ABI, loader, and fixtures

**Commit:** `30fee47c` (2026-09-03)

Everything a direct solver written outside this repository needs in order to
satisfy BUCHAR's factorization lifecycle, validated end to end with
repository-owned fixture libraries and no vendor SDK anywhere. That independence
was the phase's main design property and its main completion criterion: 7-2E and
7-2F now meet an ABI already known to work.

Nothing in the language moved. No builtin, no type, no constant, no golden. A
BUCHAR program still says `dfp_auto` or `dfp_external_required` and still cannot
name a provider - which is what keeps `dfp_native` deterministic on a machine
that has one installed and on a machine that does not.

**The seam paid.** 7-2C claimed that a backend behind its vtable would be C
rather than a compiler change, a regeneration and a parity run. Adding a whole
provider loader - discovery, negotiation, capability matching, module lifetime -
changed three things in `buchar_direct_rt.c`: one line in `buchar_direct_init`,
the external arm of `select_backend`, and the release hook the two destructors
now call. Everything else was a new fragment behind the table.

## The three decisions the scope left open

**Where a configured path comes from: an environment variable, not the
language.** `BUCHAR_DIRECT_PROVIDER` holds an absolute path to one library. The
compiler was explicitly available for this - a fifth argument to
`direct_analyze_into` and a `direct_provider_use(path)` builtin were both weighed
with their real costs - and the argument against them is not cost. A provider
path is *deployment configuration*: it says where a pack was installed, which is
a property of the machine, not of what the program computes. Written into BUCHAR
source it would mean recompiling to move a pack, and the setter form is the
ambient, order-dependent shape DG-7-2-C-C already rejected for the policy
argument. The variable is read per call rather than cached, so no process-wide
state is created (DG-1-18-D).

`check_runtime_fragments.py` gained `getenv` with the reasoning attached, because
it is a genuine widening: what makes it different from the `%PATH%` read the
policy refuses by name is that `%PATH%` can load a *different library* silently,
while this names one absolute file and searches nothing.

**How the executable-relative pack is read: an index file, not a directory
scan.** `providers/direct_v1.index` lists candidate libraries by pack-relative
path, one per line, in the packager's order. A scan is the refused policy in
miniature - it loads what is there - while an index makes loading a decision
somebody wrote down. It also costs no operating-system surface: the file doors
already existed, where enumeration needs three more platform entry points and a
hand-declared `WIN32_FIND_DATAW`. And load order stops being filesystem order,
which is not a contract anywhere.

**Where the verification lives: a standalone checker.** Every property 7-2D has
to prove is a property of the environment a program runs in - the working
directory, `%PATH%`, where the pack sits relative to the executable - and the
compile harness controls none of those per case. `t983_direct_provider_policy`
keeps the corpus's own lane, a machine with nothing installed.

## D1 - the frozen ABI

`languages/buchar/providers/buchar_direct_provider_v1.h` is the only file a
third-party adapter includes from this repository. One exported symbol,
`buchar_direct_provider_v1_query`; version, structure size, target architecture
and identity; twelve capability bits; analyze, factor, solve and the two
releases as plain C function pointers; a neutral status and position pair; and
an explicit `thread_count`. Self-contained over `<stdint.h>` and `<stddef.h>`,
declaring no symbol at all, so an adapter builds against it with no BUCHAR
checkout.

**Designed against two vendor interfaces on paper, as the scope required.**
PARDISO's phase model is the three separate calls with their own handles; its
`mtype` classes are the factor-class ordinals; Bunch-Kaufman LDLT is a factor
class rather than an algorithm, so a provider that pivots symmetrically and one
that does not both advertise `CAP_LDLT`; its threading control is
`thread_count`, an input rather than an ambient variable. SuperLU's
column-oriented input needs no mention because CSR of `A` is CSC of `A^T` and
which orientation a backend wants is not observable; its `SamePattern` is the
analysis handle itself, and the value-dependent `SamePattern_SameRowPerm` has no
bit and must never be reported as `CAP_PATTERN_REUSE`. Neither has sparse QR, so
`CAP_QR` exists and both will report it false.

`thread_count` is sent as 1 rather than left at a provider's default. BUCHAR has
no spelling for a thread count, and a reproducible single-threaded result is
what a language that cannot ask for anything else should give; raising it is
7-2F's decision and changes one line in the registry.

## LA4 grew a second audited category

The registry has to read the layout of the table an adapter fills in, and LA4's
include allowlist admitted the private `<lang>_rt_shared.h` and not a public
one. The alternative was a host-side copy of a layout on the far side of a
distribution boundary - nothing keeps the two equal, nobody rebuilds both, and a
divergence miscomputes rather than failing to link, which is exactly what
DG-LA4-A's third limit exists to prevent one level further out.

So the allowlist grew by one more audited category on the same terms:
`languages/<lang>/providers/*.h`, reached through a new `PROVIDER_HEADERS`
argument to `bucle_add_runtime_fragment`, named per fragment so "never included
across languages" stays a build fact. `check_runtime_fragments.py` check 7
enforces four limits - freestanding C headers only, no symbol declared, no type
a BUCLE header owns, never included by another language's fragment.
`docs/visions.md` records it as the second application of a general form it
predicted would recur.

## D3 - the registry, and how a module's lifetime is owned

`buchar_direct_provider_rt.c`, a fragment behind the C0 vtable, exporting its
vtable accessor plus `acquire` and `record_bytes`. Acquisition sits outside the
vtable because it runs *before* a backend is chosen: `dfp_auto` has to know
whether a provider exists in order to decide.

**One provider record per resource, each holding its own module reference.** An
analysis takes one at acquisition; a factor takes a second through
`bucle_dynlib_retain` rather than borrowing the analysis's. The phase's
ownership rule - a module stays mapped while any resource derived from it is
alive, with no global count a caller could get wrong - is therefore a data
structure rather than a rule about call order, and the case that proves it
(release the analysis, then solve through the factor) is a probe rather than an
argument. Nothing is cached: a second acquisition re-opens the library, which is
a reference-count increment on an already mapped image.

**Two blocks, not one, and the reason is `dfp_auto`.** Selection writes the
record into workspace *scratch*, because at that moment nobody yet knows whether
this resource will adopt it - `auto` may acquire and then settle for a native
backend. A `keep` block the resource does not adopt is one `bucle_rt_ws_commit`
hands to nobody, which is a leak rather than an error. The record is copied into
a result only once an external backend has actually been chosen.

**One cleanup path for a destructor and a failed create.** The vtable gained
`release_analysis` and `release_factor`, null for the three built-in backends
whose whole state is plain blocks the dispatcher already frees. The external
backend's hook gives the provider its handle back and *then* drops the module
reference - in that order, because the code that frees the handle lives in the
module. The dispatcher calls the same hook from the ARC destructor and from
every failure path, on the staged copy, so failure atomicity is one mechanism
rather than a second implementation nobody exercises.

## D4 and D5 - the fixtures, and what they made executable

Eight libraries from one source, `-DFIXTURE_KIND` selecting the defect, built by
both release presets into `out/build/<preset>/providers/fixtures/` and never
beside `bucle.exe`. A ninth case, a file that is not a library at all, the
checker writes itself.

Each fixture appends to a trace log named by `BUCHAR_DIRECT_FIXTURE_LOG`,
including `attach` and `detach` from its own `DllMain`. That log is what makes
module lifetime observable at all: `--heaptrc` sees the program's runtime
allocations and can say nothing about a separate module's heap or about when it
was unmapped. `detach` falling after `release_factor` is the evidence the factor's
own reference kept its code mapped.

The leaking fixture is the one whose value is a negative. It is asked to release
and does not; what is proven is that the host still releases its own resource,
still drops its module reference, and still exits clean. A provider's leak stays
the provider's.

## Files changed

* `languages/buchar/providers/buchar_direct_provider_v1.h` - new, the frozen
  ABI.
* `languages/buchar/lowering/runtime/buchar_direct_provider_rt.c` - new, the
  registry behind the C0 vtable.
* `languages/buchar/lowering/runtime/buchar_direct_rt.c` - the external arm of
  `select_backend`, the release hooks in both destructors, the scratch/result
  split for the provider record, and the fifth backend in `buchar_direct_init`.
* `languages/buchar/lowering/runtime/buchar_direct_{dense,lu,chol}_rt.c` - two
  null release slots each.
* `languages/buchar/runtime/buchar_rt_shared.h` - `BUCHAR_BACKEND_EXTERNAL`, the
  provider and handle fields on both payloads, and the two vtable release slots.
* `languages/buchar/runtime/buchar_abi.json` - three internal descriptions.
* `languages/buchar/lowering/src/buchar_runtime.cpp` - the fragment and its
  three provided symbols.
* `src/compiler/backend/runtime/fragments/bucle_rt_platform.h` - the
  `process environment` door, and `WideCharToMultiByte` and
  `GetModuleFileNameW` in the dynamic-libraries block with their two doors.
* `CMakeLists.txt` - `PROVIDER_HEADERS`, header rebuild dependencies for both
  extra include roots, the registry fragment, and the eight fixture targets.
* `AGENTS.md`, `CLAUDE.md` - LA4's second audited category.
* `docs/visions.md` - the second application of DG-LA4-A's general form.
* `tests/runtime/check_runtime_fragments.py` - check 7, `getenv` in
  `ALLOWED_CRT`, and the two names in `ALLOWED_PLATFORM`.
* `tests/runtime/runtime_abi_baseline.json` - eight symbols, through
  `harvest_runtime_abi.py --write-baseline`.
* `tests/providers/buchar_direct_fixture.c`,
  `tests/providers/check_direct_providers.py`,
  `tests/providers/probes/{policy,phases,lifetime}/main.bu` - new.
* `docs/references/phases/buchar-7-2.md`, `docs/todo.md`, `docs/done.md`,
  `docs/references/development/phase_index.md`.

**Generated files regenerated.** `bucle gen --language {buchar,pascalli,bubas}`
before the first Dev build; `buchar_rt_abi.h` and the fragment bitcode are build
products CMake regenerates. `bucle submit` was not needed - a runtime fragment is
wired directly in `CMakeLists.txt` and is not a `generated_files.json` record.

## Validated

* `cmake --build --preset build-llvm-mingw-release-dev` and
  `build-llvm-mingw-release-stable` - both clean, no warnings.
* `python tests/providers/check_direct_providers.py --build dev` and
  `--build stable` - 45 lanes, all passing, on both trees.
* `python tests/harness/test.py run buchar compile --strategy parity` -
  978 passed, 0 failed.
* `buchar frontend` 2/2, `pascalli compile` 101/101, `bubas compile` 17/17,
  `bubas frontend` 15/15, all `--strategy parity`.
* `tests/runtime/check_runtime_fragments.py` - the mechanism holds, including
  the new check 7.
* `tests/runtime/check_runtime_abi.py` - 486 described symbols agree with the
  484-symbol baseline.
* `tests/runtime/check_runtime_ownership.py`,
  `tests/runtime/check_dynamic_loader.py` - both hold.
* `python tests/docs/validate_agent_docs.py`, `git diff --check` - clean.

## Remaining risk

**Discovery anchors on the running executable, so a JIT run anchors on the
compiler.** `GetModuleFileNameW(NULL)` is the anchor, which for a generated
program is the program - the compiler installation is unreachable, which is what
the phase required and what the checker proves. Under `bucle run` the running
executable is `bucle.exe`, so a pack installed into the compiler's own directory
*would* be reached by a JIT run. None is installed there, no build or test puts
one there, and the supported channel for a JIT run is the configured path; the
property is stated at the door and in the phase document rather than left for a
reader to find. Closing it would need the runtime to know it is being JIT-ed,
which is a compiler-emitted fact and a change worth its own phase if a JIT pack
ever becomes a real deployment.

**`bucle.exe` is not staged with a pack beside it in the checker.** The phase's
"only beside `bucle.exe`" lane is covered in the form a generated program can
actually be exposed to - a full valid pack beside a *different* executable, with
the same pack proven good by the executable it does belong to - because writing
a test fixture into a build tree is forbidden.

**The complex128 and 32-bit-index halves of the ABI are frozen but unexercised.**
`CAP_COMPLEX128` and `CAP_INDEX32` are in the header because PARDISO and SuperLU
both need them named before an adapter is written; the registry requests `real64`
and 64-bit indices and refuses a provider offering neither, so no code path
reads a complex value or a narrow index yet. The first adapter that needs one is
where the shape is tested.

**The fixture solves densely.** That is deliberate - a fixture sharing an
algorithm with the native solver could agree with it for the wrong reason - but
it means no lane in this phase exercises a provider at a size where a real
backend behaves differently. 7-2E's differential lane is where that arrives.
