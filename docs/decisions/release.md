<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Packaging and release decisions

Resolved decision gates whose answer lives in the install image, providers,
signing and the release record. A record is appended and never rewritten; only
its **Status** changes. How a record is routed here: [Decision Record
Contract](../references/development/decision_record_contract.md). How to read
one: [the decision record](readme.md).

## The first distribution serves the physicist who writes BUCHAR

**Governs:** `tests/packaging/install_set.py` · **Status:** in force

`BUCHAR/INSTALL-1` plans the first install suite. Its audience decides its
contents: a programmer-physicist writes, compiles, and runs BUCHAR programs,
and never generates language products, writes grammars, or selects a
compilation pipeline. Every gate below is resolved; the campaign and its
stages are in `docs/references/phases/buchar-install.md`.

### DG-INSTALL-1-A - which executables ship

**Governs:** `tests/packaging/install_set.py` · **Status:** in force

Resolved (2026-09-15): **`buchar.exe` alone.** The hardcoded cut CLI carries
everything the audience uses - `compile`, `run`, `fmt`, and the inspection
commands `lex` and `parse` - with the target sysroot and the standard library
beside it.

Rejected: **`buchar.exe` with `bucle.exe` as an optional component**, the
option first recommended. `bucle`'s own surface is `gen`, `submit`, and
`--mode dynamic`, which exist to author and verify a language, and a
programmer-physicist can make no use of any of them. An optional component
still costs a second 93 MB executable to build, sign, audit, and explain.
Rejected: **all four CLIs** (~360 MB), which ships PASCALLI and BUBAS, proving
grounds rather than shipped languages, to readers who did not ask for them.
Rejected: **every CLI over one shared LLVM DLL**, which recovers the size by
reversing T4's static self-containment and reintroducing DLL search as a
failure mode. Rejected: **one installer per language**, which answers a
multi-language audience this release does not have.

**Amended (2026-09-24), withdrawn (2026-09-25): the resolution is
`buchar.exe` alone, as first decided.** The amendment admitted `bu_help.exe`
because DG-INSTALL-1-I had chosen to render the documentation at read time,
which needed a viewer in the image. That gate is reversed below and the viewer
does not exist, so the executable it added is withdrawn with it and the
original one-executable resolution stands unqualified.

The withdrawal is recorded rather than deleted because it is evidence about
this gate, not only about the other one. The amendment argued that the viewer
did not reopen the gate's reasoning - no language surface, no LLVM, a few
megabytes - and that argument was sound as far as it went. What it did not
weigh is that a second shipped executable is a second signed artefact, a second
entry on every release checklist, and, because this one would have opened a
listening socket, a second thing to explain to a reader's IT department. Those
costs sit in `OTHER/SIGN-1` and in the viewer's own phase rather than here, so
this gate saw only the half of the price that was cheap. A future amendment
admitting a second executable should be read with that in mind.

### DG-INSTALL-1-B - installed layout

**Governs:** `tests/packaging/install_set.py` · **Status:** in force

Resolved (2026-09-24): **flat - everything in the executable's own directory.**
`buchar.exe`, `lib/targets/`, `languages/buchar/stdlib/`, `docs/`,
`examples/`, `editors/` and `licenses/` sit side by side. The list named
`bu_help.exe` until DG-INSTALL-1-I's reversal on 2026-09-25 withdrew it; the
layout itself is unaffected, since `docs/` now holds rendered HTML rather than
Markdown and resolves from the executable exactly as before.

Rejected: **the concept document's `bin/` split**, which is the conventional
shape and the one section 4.2 has described since before the toolchain moved.
It is rejected because every lookup in the compiler resolves relative to the
executable - the sysroot through `pipeline.cpp`, the standard library through
`module_search_roots`, the licence table through `licence_command.cpp`, all of
them from `GetModuleFileNameW` - so the split would require each to learn a
second place to look, "the executable's directory, then its parent". A
convention is not worth a core change that adds a fallback to three lookups and
a second answer to the question *where does this live*.

The decision was taken against a working image rather than against the code: a
prototype staged in the flat layout compiled and ran a standard-library
importer on the first attempt. That also settled a fact the specification had
inferred - installing `languages/buchar/stdlib/` beside the executable
activates the install lookup with no code change - which had never been
demonstrated, because no build tree has ever contained a `languages/`
directory.

### DG-INSTALL-1-C - install scope and upgrade model

**Governs:** `tests/packaging/install_set.py` · **Status:** in force

Resolved (2026-09-24): **per-user, no elevation**, at
`%LOCALAPPDATA%\Programs\Buchar`, upgraded in place, with optional per-user
`PATH` registration.

An institution's machine is often one its user cannot elevate on, and the
audience is in institutions. Per-user also removes the UAC dialog, which
matters more here than it usually would: a first run can show two dialogs, one
from SmartScreen and one from elevation, and this is the one entirely within
the project's control.

Rejected: **per-machine under `Program Files`**. It was rejected on the merits
rather than on an unknown, and that distinction is worth recording, because the
unknown was removed first. The option rested on the compiler never writing
beside itself, which the specification carried as an assumption; S0 measured
it, finding 47 files byte-identical after a compile and a run from the image,
so the option was real when it was declined. It serves a shared lab machine,
the first
release does not have one, and it costs elevation on every install and upgrade.
Rejected: **versioned side-by-side**, which lets a project pin the compiler
that produced its results - a genuine academic need - but buys it with upgrade
and uninstall logic that has to decide which version a user meant, for a
project that has published one version.

### DG-INSTALL-1-D - installer technology

**Governs:** `tests/packaging/install_set.py` · **Status:** in force

Resolved (2026-09-24): **CPack's Inno Setup generator.** It consumes the
install components directly, produces one executable, installs per-user
cleanly, compresses well, and signs the uninstaller it generates through its
`SignTool` directive - which matters because an unsigned uninstaller is an
unsigned executable the user runs later, on a machine where the publisher was
already trusted.

The prerequisite was verified rather than assumed, and that is what let the
gate close here: the installed CMake is 3.31.0-rc1 and lists `INNOSETUP` among
its CPack generators, and Inno Setup 6 is installed. Nothing has to be
obtained.

Rejected: **an archive plus a package-manager manifest**, the cheapest option,
which registers no `PATH` and installs no editor support. Rejected: **WiX
MSI**, whose Group Policy and Intune deployment answers an enterprise audience
this release does not have and whose per-user form is awkward. Rejected:
**NSIS**, whose usual `PATH` plugins truncate a long `PATH` - a real data-loss
risk in a user's own environment, not worth accepting for familiarity.
Rejected: **MSIX**, which mandates signing before a signing identity exists,
exposes CLI aliases only, and integrates poorly with an editor.

### DG-INSTALL-1-E - provider packs

**Governs:** `tests/packaging/install_set.py` · **Status:** in force

Resolved (2026-09-24): **not shipped.** An external direct solver is built by
the user from `docs/howto/enable_external_direct_solvers.md`, which therefore
joins the shipped documentation set: a how-to nobody can read is not a route.

Rejected: **prebuilt redistributable templates.** `OTHER/LICENCE-5` had already
delivered the licence input, and it turned out to be asymmetric.
`providers/superlu/licenses/NOTICE-buchar-superlu-pack.txt` states what a built
SuperLU pack contains and why MC64 is deliberately absent, verified against the
DLL's symbol table - so that half was closer to ready than the gate assumed.
Intel's oneMKL terms are unreviewed and nothing in this repository reviews
them. Shipping packs would put a third-party licence review on the release
path, for a convenience the audience can obtain itself from a page it already
has.

### DG-INSTALL-1-F - non-ASCII install paths

**Governs:** `tests/packaging/install_set.py` · **Status:** in force

Resolved (2026-09-24): **supported; no special handling, and a release gate
that keeps it so.** The gate's premise was false.

It asked how an installer should cope with a defect, and the defect does not
exist. `BUCLE/TOOLCHAIN` T4 made UTF-8 the process active code page through a
manifest applied to every shipped CLI, which closed the question at the process
level - the comment in `CMakeLists.txt` says exactly that, and why it is a
manifest rather than a conversion in `main()`. The only document asserting
otherwise was `tests/runtime/check_clean_machine.py`'s own prose, written
before T4 and never revisited; two phases read it and carried the claim
forward.

Measured: the checker reports both of its non-ASCII checks passing, and a
prototype image staged on a path carrying Czech diacritics compiled a
standard-library importer, emitted an executable into a non-ASCII output
directory, ran it, and printed its own path with the diacritics intact.

Rejected: **refusing a non-ASCII target path in the installer**, which was the
recommendation and would have blocked every user whose Windows account name
carries diacritics - ordinary rather than exotic in the first users'
population, and unavoidable under a per-user install, because the account name
is in `%LOCALAPPDATA%`. Rejected: **fixing the exe-path lookups**, a core
change to code that is already correct.

The lesson is the part worth keeping. A claim about a defect lived in a test
script's docstring, where nothing checks prose, and outlived the defect by two
phases and two specifications. What replaces the gate is an assertion rather
than a belief: the image audit gains a non-ASCII *install directory* case,
because the existing checks cover non-ASCII source and output paths and never
covered the directory the compiler is installed in - which is exactly why a
false claim about it could survive.

**Amended (2026-09-28): the adapters ship; the vendor runtime does not.**
The gate itself said to ask again - *"if the audience will not build one, the
capability is documented and unreachable for them, and only a prebuilt pack or
a download closes that"* - and the answer turns out not to need either.

**What ships is the adapter and nothing else.** An adapter is ours,
Apache-2.0, about 67 KB, and contains no vendor code, so shipping one needs no
third-party licence review. That review was the whole of the original
objection: oneMKL's terms are unreviewed and nothing in this repository
reviews them. They stay unreviewed, because nothing here redistributes Intel's
code.

**The vendor runtime is staged from the user's own installation.**
`BUCHAR/INSTALL-3`'s installer detects an existing oneMKL and, with the user's
consent, copies *that user's own already-licensed* DLLs next to the adapter.
Copying files a user already holds a licence for, on their own machine, is not
redistribution by this project. `providers/onemkl/stage_pack.py` already knows
which files those are and why each is mandatory, so the installer inherits a
measured list rather than inventing one.

**Why staging is necessary at all, rather than simply detecting.** This is the
part that decides the mechanism, and it is a property of code rather than of
licensing. The provider loader uses
`LOAD_LIBRARY_SEARCH_DEFAULT_DIRS | LOAD_LIBRARY_SEARCH_DLL_LOAD_DIR`, which
resolves a loaded adapter's own imports from the application directory,
System32, directories added with `AddDllDirectory`, and the adapter's own
directory - and deliberately *not* from `%PATH%` or the working directory,
because a dependent DLL taken from either is a preloading vector. Intel's
installer puts oneMKL on `%PATH%` through `setvars.bat`. So detecting an
installed oneMKL and stopping there produces an adapter that loads and then
fails to resolve `mkl_rt.3.dll`: the DLL is on the machine, and the loader is
correctly refusing to look where it is. Putting the user's copy in the
adapter's own directory is what the existing policy already permits, which is
why this needs no core change.

Rejected: **redistributing a prebuilt oneMKL pack**, the option the original
gate declined, for its unchanged reason. Rejected: **installing the adapter
into Intel's own directory** so its imports resolve in place, which works and
costs elevation under `%ProgramFiles%` - against `DG-INSTALL-1-C`'s per-user,
no-elevation resolution - and writes into a vendor's tree. Rejected:
**widening the loader to search `%PATH%`**, which would trade a security
property the runtime documents at length for an installer's convenience.

Two things the amendment does **not** settle. Shipping the adapter does not
make a provider reachable: discovery inspects `BUCHAR_DIRECT_PROVIDER` and
`<directory of the running executable>/providers/direct_v1.index`, and *"not
the compiler installation"* is one of the things it says in as many words.
Placing the pack, and writing the index, is the installer's act and is gated
in `BUCHAR/INSTALL-3`.

**SuperLU ships WHOLE, and oneMKL does not, and the asymmetry is the
resolution rather than an inconsistency.** The first draft of this amendment
shipped both as adapters alone, on the reasoning that redistributing SuperLU
was a separate decision nobody had taken. The maintainer took it, and was
right to: SuperLU has no usable Windows binary distribution - certainly none
built for the ABI this loader accepts - so an adapter with nothing to load is
a capability nobody can reach, which is the objection this very gate raised
against the how-to, one level further down. It is BSD-3, its notices are
authored and audited, and `build_superlu_provider.ps1` already produces a
complete pack with a manifest and per-file hashes. The image carries that
pack.

oneMKL cannot be treated the same way for a reason that is not caution: its
runtime is Intel's to license to the user, so the only part that is ours to
ship is the adapter. The two are asymmetric because the licences are, not
because the intent is.

**Shipping the SuperLU pack made a release binary state where it was built,
and that had to be fixed before it could ship.** SuperLU's `ABORT` macros
expand `__FILE__`, so `libsuperlu.dll` carried 27 occurrences of the
maintainer's worktree - the precise disclosure `BUCLE/REPRO-1` exists to
refuse, arriving through a vendor build rather than through ours.
`check_install_image.py` caught it the first time the DLL entered an image.
The remedy is the one `bucle_add_runtime_fragment` already applies to our own
fragments, `-ffile-prefix-map`, now passed to SuperLU's own configure; a
diagnostic still names `superlu-7.0.1\SRC\util.c`, which is a file a reader
can look up upstream. The rule this establishes is general: **a vendor binary
entering the image is subject to the same scan as ours, and vendoring one
means owning its build flags.**

**The shipped index is what makes it work with no configuration**, and it
works for `buchar run` only. Discovery reads
`<directory of the running executable>/providers/direct_v1.index`, and under
`buchar run` the running executable is `buchar.exe`, beside which the image
puts the pack. A compiled program has its own directory and finds nothing
until the pack is copied beside it or `BUCHAR_DIRECT_PROVIDER` names it. Both
halves are measured and both are in the shipped how-to, because the half that
surprises is the one where a solve that used SuperLU under `buchar run`
quietly uses the native solver once it is compiled - under `dfp_auto`, which
is defined not to treat a missing provider as an error.

### DG-INSTALL-1-G - signing and distribution channel

**Governs:** `tests/packaging/install_set.py` · **Status:** in force

Resolved (2026-09-24): **Authenticode over every shipped PE, with an RFC 3161
timestamp countersignature, a published SHA-256, and a winget manifest.**

The objective is that a physicist who downloads the installer on Windows 11 can
run it without being told the file is dangerous and its publisher unknown. That
is a statement about Microsoft Defender SmartScreen, which filters on
*reputation* rather than on the presence of a signature, and reputation
attaches to an identity. An unsigned file has none: it accrues reputation
against its own hash, so every rebuilt release starts from zero and warns every
early user. A signed file accrues reputation against the certificate, so it
carries across releases and across the installer, the compiler and the viewer
alike.

Rejected: **unsigned with a published hash**, the cheap option, which cannot
meet the objective for the reason above - a checksum proves the file was not
altered in transit and says nothing to SmartScreen. Rejected: **signing plus an
in-product update check**, which puts network behaviour inside a compiler and
an update service in the maintainer's hands, for a convenience a download page
already provides.

What this gate deliberately does not decide is the certificate class, and that
is where the cost is. Extended validation carries immediate SmartScreen
reputation and is issued to organisations; `DG-LICENCE-A` resolved the
copyright holder to Pavel Mokry, the natural person, keeping the path to a
company open rather than taking it. So the choice is between a standard
individual certificate with a reputation-building first release, and forming an
entity before the release. That is a business decision with a lead time of
weeks, it is taken at `OTHER/SIGN-1`'s DG-SIGN-1-A, and it is the item on this
campaign's critical path that no engineering can shorten.

A signature also cannot be promised to silence the warning. Microsoft publishes
no service level for SmartScreen, so the release note says what the signature
does - identifies the publisher, and lets reputation accumulate - and not what
Windows will do with it.

### DG-INSTALL-2-A - where the install image's contents are stated

**Governs:** `tests/packaging/install_set.py` · **Status:** in force

Resolved (2026-09-27): **an authored inventory is canonical input and the
`install()` rules are generated from it.** `tests/packaging/install_set.py`
states every component - its members, its destination, its reason, and who
decides its membership - and CMake reads it at configure time to emit the
rules `cmake --install` and `cpack` then use.

The gate was raised because the maintainer asked for an overview of, and
control over, what the image carries, and the survey that question forced
found something worse than an inconvenience. The image's contents were stated
in **five** places - `_MG_SYSROOT_FILES` and `_BUCLE_LICENCE_FILES` in
`CMakeLists.txt`, `shipped_docs.py`, `build_vsix.ps1`, and a CMake target -
and the standard library was stated in **none**. `DG-INSTALL-1-H` recorded 18
standard-library modules; the tree holds 22, and `io/plot/canvas.bu`,
`film.bu`, `pdf.bu` and `serve.bu` had joined in between. Under the
`install(DIRECTORY languages/buchar/stdlib)` rule the obvious implementation
would have written, all four would have reached a signed release with nobody
having decided - including one that opens a loopback listener.

So the question was not presentation. It was whether adding a file to a
release is an act somebody performs or a consequence of putting a file in a
directory.

Rejected: **seven `install()` blocks in `CMakeLists.txt`**, which is S2 as it
was written and remains the smallest change. It keeps one authority and
cannot drift, and it was declined on three counts: the overview is seven
blocks inside a 2,400-line file interleaved with toolchain logic, so it cannot
be read without also reading the build; there is nowhere to record why an
entry is in the set, which is the discipline `DG-HELP-1-J` had just
established for the documentation half; and `install(DIRECTORY)` is exactly
the silent-growth mechanism the survey had just caught.

Rejected: **a declarative CMake function accumulating a generated inventory**
- `bucle_install_component(...)`, on the model of `bucle_add_runtime_fragment`.
This was the close second. It keeps CMake as the authority, so S2's sentence
would have needed no amendment, and its overview cannot disagree with the
rules because both come from one accumulation. It was declined because that
overview exists only after a configure: the maintainer's question was what
does the release contain, and the answer should be a file, readable in a
review diff, not an artefact of running the build.

Rejected: **a Python stager outside CMake**, which would give the most direct
control and contradicts `DG-INSTALL-1-D`: CPack's Inno Setup generator
consumes CMake components, so staging elsewhere forces `BUCHAR/INSTALL-3`'s
installer onto a different mechanism for no gain.

**What the resolution does not do is move every authority into the module**,
and that restraint is the gate's second half. Membership is enumerated there
only where nothing else holds it - the standard library, and nothing else.
The sysroot and the licence set keep their literal lists in `CMakeLists.txt`,
which `check_license_notices.py` already audits; the documentation and example
sets keep `shipped_docs.py`, which is `DG-INSTALL-1-H`'s executable form. A
second copy of any of them would be the precise defect `DG-HELP-1-J` exists to
remove, one directory over. What replaces a copy is a named delegation: each
component says which authority decides it, and the audit compares the staged
image to a recorded path set, so growth in a delegated component is still a
diff somebody approves.

**The baseline records paths and never hashes**, which is what makes it worth
reading. A content manifest changes whenever a page's prose does, and a file
that changes on every documentation edit is one nobody reviews; a path set
changes when the release gains or loses a file, which is the only event this
control exists to catch. The hash manifest is written per release, beside the
image, for the download page rather than for review.

**Control sits at both times.** `-DBUCHAR_INSTALL_<C>=OFF` decides what the
image contains; a CPack component decides what the user takes. The two
compose, because the installer can only offer what the image carries.
Rejected: **install-time only**, which makes every archive the full set;
rejected: **build-time only**, which would reopen `DG-INSTALL-1-J`'s decision
that the VS Code extension is an optional component.

### DG-INSTALL-3-A - where the oneMKL runtime file list lives

**Governs:** `providers/onemkl/` · **Status:** in force

Resolved (2026-09-29): **one authority, two derived consumers.**
`providers/onemkl/runtime_files.py` states the measured Intel file set, the
directories it is searched in and where an installation is looked for.
`providers/onemkl/stage_pack.py` imports it, and the installer's Pascal form
is generated from it at configure time into the Inno Setup script.

`DG-INSTALL-1-E`'s 2026-09-28 amendment left this open in as many words: *"the
staging logic lives in a Python script the image does not carry, so S5
reimplements the file list in the installer - bounded work, but a second copy
of a measured list, and the two must be made to agree or the list must move
somewhere both can read."*

What decides it is not tidiness but the failure mode the list encodes. A pack
missing its baseline CPU kernel does not fail to load and does not diagnose -
it **segfaults on the first factorization**. A drifted second copy of this
list therefore fails on a reader's machine, in the middle of a solve, with
nothing naming the cause; and it drifts silently, because the two copies serve
different consumers and neither run exercises the other. That is the same
shape as `DG-INSTALL-2-A`'s standard library growing by four modules with
nobody deciding, one directory over, and it takes the same answer.

Rejected: **two copies plus a consistency check** under `tests/packaging/`.
Cheaper by one generator, and it was the close second. It was declined because
a check protects only what somebody runs, while a generated list cannot be
wrong in the first place - and because the check would have had to parse
Pascal to do it.

Rejected: **no list at all - copy the user's whole oneMKL `bin/`**. It cannot
drift, which is its whole appeal. It stages roughly a gigabyte into
`%LOCALAPPDATA%` and copies files that the pack's own `provider.json` and
notices do not describe, so it trades a maintenance problem for a provenance
one.

**What moved with the list, and what deliberately did not.** The search
layout moved, because `stage_pack.py` and the installer look in the same three
places for the same reason - the OpenMP runtime is in Intel's compiler package
rather than in MKL. The *version directory names* did not move, because they
cannot be stated at all: the installer enumerates what is under
`Intel\oneAPI\mkl` rather than naming versions, after `latest`. The
development host's is `2026.1`, and a list of version numbers in an installer
is a list that goes stale the next time Intel ships one.

### DG-INSTALL-3-B - what the S6 clean-machine gate is, on a host that cannot run it

**Governs:** `tests/packaging/` · **Status:** in force

Resolved (2026-09-29): **one body of assertions, two lanes** - a Windows
Sandbox lane and an opt-in host lane - with the Sandbox lane reporting a
visible skip where the feature is absent.

The gate was raised by a measurement rather than by a preference: Windows
Sandbox is **not installed on the development host**, `WindowsSandbox.exe` is
absent, `HypervisorPresent` is `False`, and querying the optional feature
needs an elevated session, which a test may not ask for. So S6 as specified
could be authored on this machine and not run on it, and the phase would have
closed with its own deliverable unexercised.

Rejected: **the Sandbox lane alone**, which is S6 as written and is the only
lane that answers the question S6 exists for. It stays, and it is still the
gate the campaign owes; it was declined *as the whole answer* because an
installer nobody has ever run is not a deliverable, and because the first run
of this one found four defects that no amount of reading would have - the
component default selection, Inno Setup 6.0's missing `StringSplit`, a code
file rejecting script-section comments, and `CPACK_PACKAGE_FILE_NAME`
desynchronising from `OutputBaseFilename`.

Rejected: **a `.wsb` and a driver with no checker**, launched by hand and read
by a human. It is the least machinery and it produces no verdict, so nothing
fails when the driver rots.

**The two lanes prove different things and the report says which ran.** The
host lane installs to a throwaway prefix under `local/tmp/`; it writes
`HKCU\Environment` and a Start-menu group and asserts that the uninstall
removes both, which is why it is opt-in rather than the default. It cannot
answer "no Visual C++ redistributable, no LLVM, no BUCHAR", because the host
has all three. When neither lane runs the checker prints a skip and not a
pass: *nothing failed* and *the product was tested* are different statements,
and a release must not be able to read the first as the second.

**Nothing in either lane runs `code --install-extension`.** On the host that
modifies the developer's own editor and in Sandbox there is no editor to
modify, so what the VSIX would contribute is read out of the package - `.bu`
resolving to the BUCHAR grammar, and the problem matcher registered. That is
the same statement S6 asked for without the side effect.

**Amended the same day: Windows Sandbox was enabled and the lane ran.** The
premise the gate was decided on - that the clean-machine lane could be
authored here and not exercised here - lasted hours rather than phases. It is
kept rather than rewritten, because the resolution it produced is the one that
survived: two lanes, and a report that says which ran.

The Sandbox lane's own first run is why. It returned `exit 0` fifteen seconds
after boot with an empty transcript, and that is not a pass observed - it is
the absence of an observation. `Start-Transcript` records what reaches its own
session's host, and the gate is a child process whose stdout never does, so
the evidence had been going to the sandbox console and nowhere else. Reading
the log once it was captured then failed a second way: `Tee-Object` on Windows
PowerShell 5.1 writes UTF-16LE and takes no `-Encoding`, and decoding that as
UTF-8 yields text with a NUL between every character - text that still
`splitlines()`, still compares unequal to everything, and so fails much later
as *the gate printed no verdict* while the log plainly shows one.

**So the checker now holds that an exit code is not a verdict.** `exit 0` is
believed only when the log it came with carries the `OK:` or `FAIL:` line the
gate prints on reaching its own report. This is the same principle as the skip
above, one level in: a silent no-op and a clean run are the same observation
unless something distinguishes them, and a release gate that cannot tell them
apart is worse than one that honestly declines to answer. With both repairs
the lane passes - fourteen checks on a Windows Sandbox 10.0.19041 with
networking disabled.

### DG-INSTALL-4-A - what S7 delivers before a trusted identity exists

**Governs:** `src/scripts/windows/packaging/` · **Status:** in force

Resolved (2026-09-30): **the publication half now, proved at development
trust.** `BUCHAR/INSTALL-4` builds the SHA-256 manifest, the winget manifest
and one release driver, `src/scripts/windows/packaging/release.py`, and proves
all three against the self-signed development identity. Swapping in a
purchased identity is `OTHER/SIGN-2`'s and changes a configured thumbprint,
not code.

The gate existed because S7's queue entry was stale in both directions.
`OTHER/SIGN-1B` had already built the signing mechanics S7 names, so what S7
had left was smaller than its entry claimed; and the one input nothing could
supply - a publicly trusted certificate - is deliberately bought only once a
beta-tested installer exists, because a certificate lives at most 460 days and
earns reputation only from downloads.

Rejected: **park S7 until the certificate exists.** Nothing is built and the
release path grows at its end, where the certificate's clock is already
running. Rejected: **the two generators without a driver.** Smaller, and it
leaves a six-step sequence with an ordering trap as a comment - which is how
the trap in DG-INSTALL-4-D shipped.

**The driver inherits DG-SIGN-1-F rather than restating it.** Publishable is
computed - signatures verified at `release`, every step passed, a clean
commit - and recorded in the release record. A winget manifest carries no
trust field, so one for an unpublishable record is written only on request and
under `winget-unpublishable/`: the directory name is the only label it can
carry.

### DG-INSTALL-4-B - how the winget manifest is made

**Governs:** `src/scripts/windows/packaging/` · **Status:** in force

Resolved (2026-09-30): **generated, never tracked**, as winget-pkgs' three-file
form under `out/package/winget/manifests/p/PavelMokry/Buchar/<version>/`, with
`PackageIdentifier` `PavelMokry.Buchar` (the maintainer's choice, matching
`CPACK_PACKAGE_VENDOR`), `InstallerType: inno`, `Scope: user`, and
`ProductCode` `<AppId>_is1` - the uninstall key Inno writes, which is how
winget recognises an installation it did not perform.

Every value is read from something that already states it. The installer's
hash comes from the release record, which hashed the file it had just built;
the AppId comes from `CPackConfig.cmake`. The one value nothing here can know
is the download URL, because no host exists yet (`DOCS/WEB-1`), so it is a
required argument and is checked to end in the file the record hashed.

Rejected: **a tracked template edited per release.** It is a copy of three
facts every release changes, and a stale hash is precisely what winget reports
to a user as a tampered download.

### DG-INSTALL-4-C - which tree a release is cut from

**Governs:** `src/scripts/windows/packaging/` · **Status:** in force

Resolved (2026-09-30): **named on the command line and recorded.**
`release.py --build stable|dev` is mandatory, like the harness's, and the
release record carries the preset, the commit, whether the worktree was
dirty, and the trust level. A Dev release is permitted and labelled.

This is the answer to the constraint `BUCHAR/INSTALL-3` left: both presets
install to one default prefix, so an image does not say which tree staged it.
Rejected: **the preset in the default prefix**,
`out/install/<preset>/<version>/`, which moves a path every checker, page and
log names to fix something a record answers. Rejected: **Stable only**, which
would decide by tooling a question - may a release come from Dev - that is the
maintainer's at release time rather than this phase's.

### DG-INSTALL-4-D - where the shipped payload is signed

**Governs:** `src/scripts/windows/packaging/` · **Status:** in force

Resolved (2026-09-30): **inside CPack, per generator.** A
`CPACK_PRE_BUILD_SCRIPTS` hook, `cpack_sign_payload.cmake`, calls
`sign_image.ps1` on each generator's staging directory after staging and
before compression, behind the same `BUCHAR_SIGN_THUMBPRINT` opt-in as Inno's
`SignTool`.

**The gate was raised by a defect, measured.** `OTHER/SIGN-1B` documented the
sequence `cmake --install → sign_image.ps1 → cpack` and proved it with a
signature check over the installed image. But CPack does not package that
image: it re-runs the install rules from the build tree into
`_CPack_Packages/<generator>/`, so what was signed never reached either
package. The directory ISCC compiled from held a **NotSigned** `buchar.exe`
and `libsuperlu.dll` - a signed installer over an unsigned payload, which is
`DG-SIGN-1-C`'s rejected option C2 arrived at exactly as `sign_image.ps1`'s own
header warned. The check passed because it was pointed at the file that was
signed rather than the file that shipped, so the driver now verifies the
extracted archive and ISCC's staging directory.

Rejected: **sign `bin/Release` in the build tree before `cpack`.** It works,
and it edits `out/build/`, which repository policy forbids, and leaves
publisher-signed binaries in a development tree. Rejected: **package the signed
image** through `CPACK_INSTALLED_DIRECTORIES`, which drops CPack's
per-component install - the mechanism the installer's optional components are
built on.

### DG-INSTALL-5-A - how a user finds the installed examples

**Governs:** `tests/packaging/install_set.py` · **Status:** in force

Resolved (2026-10-02): **say where they are, link them, and offer them** - the
getting-started page names the default install directory and the
copy-before-running step, the Start-menu group gains *BUCHAR examples* and
*BUCHAR installation folder*, and the finish page offers to open the examples
folder. A `buchar examples <dir>` command that copies them out is scheduled as
`BUCHAR/INSTALL-6`, behind its own gate.

**The gate was raised by a hand install, not by a check.** A Windows Sandbox
install worked end to end and the examples were nowhere a user would look:
`%LOCALAPPDATA%` is hidden, the Start menu reached the documentation only, and
the getting-started page said "the `examples/` folder beside the compiler"
without saying where the compiler was. The clean-machine gate passed the whole
time, because it knows the install path and asserted that the examples
*exist*, never that they can be *found* - and it counted Start-menu links
rather than naming them, so two links passed while the one a reader needed was
missing. The gate now names each entry and the folder it opens.

Rejected: **install the examples under `Documents`**, which makes them visible
and writable at once. It breaks `DG-INSTALL-1-B`'s flat layout, and with it
every relative link from a shipped page into `examples/buchar/`, which
`DG-INSTALL-1-I` forbids a packaging step to rewrite. Rejected: **the CLI
command alone**, which is the most robust answer - it finds the examples from
the executable, so it serves the zip and a custom directory too - and the
slowest, because it changes the CLI contract; it is scheduled rather than
rejected outright, and the installer-side fix does not wait for it.

### DG-INSTALL-7-A - how the icons reach Windows

**Governs:** `graphics/` · **Status:** in force

Resolved (2026-10-06, `BUCHAR/INSTALL-7`): **embed every BUCHAR icon in
`buchar.exe`, let a language state its own resources, and register the file
types for their icons only.** `buchar.exe` carries its program icon at
resource ID 1 and the `.bu`, `.buex` and `.bud` icons at 2-4; a cut CLI links
`languages/<L>/tools/<L>/<L>.rc` when its language provides one, and `bucle.exe`
takes `src/platform/windows/bucle.rc`. Setup's default-on *File types* task
writes three ProgIDs under `HKCU\Software\Classes` whose `DefaultIcon` is
`"<app>\buchar.exe",-<ID>`, with a type name and no verb.

**The gap was planned and then dropped.** `BUCLE/GRAPHICS-1` produced the icon
families and left their wiring to `BUCHAR/INSTALL-1`; no INSTALL phase picked it
up, because the installer's only icon was its own `SetupIconFile` and every
check asserted files and registry values it already wrote. `UninstallDisplayIcon`
had pointed at a `buchar.exe` with no icon in it since `BUCHAR/INSTALL-3`.

**One more resource object, not a second manifest.** The UTF-8 manifest is
shared by every CLI and the icons are not, so each program gets its own
resource object beside the shared one. That two `.rsrc` sections link into one
resource tree was measured with the presets' toolchain before anything relied
on it.

**An extension is claimed only if nobody owns it.** Inno can delete a value on
uninstall but cannot restore the one it overwrote, so the claim on `.bu`,
`.buex` or `.bud` is written only when this account has no owner for it or the
owner is already BUCHAR. The ProgIDs are BUCHAR's own and are always written.

Rejected: **install the `.ico` files** and point `DefaultIcon` at them - kept as
the fallback had the link failed, and otherwise a fourth kind of content for the
image audit to track for no gain. Rejected: **a resource-only DLL**, which is
the same as embedding with one more file to sign. Rejected: **name `buchar` in
the cut-CLI loop**, which LA1 forbids. Rejected for now: **an open verb** -
editing in VS Code depends on a `code` shim whose location varies, and running
a `.bu` on double-click executes code a user may only have meant to read.

### Signing before the identity exists - the development certificate

**Governs:** `src/scripts/windows/packaging/new_dev_certificate.ps1` · **Status:** in force

**Recorded 2026-09-29 by `OTHER/SIGN-1B` as an interim resolution of
`DG-SIGN-1-A`, without knowing that `OTHER/SIGN-1` had resolved that gate on
2026-09-25.** The resolution is under *A signature identifies the publisher*
below, and it is the only one. The two agree in effect: `SIGN-1` deferred the
purchase until an installer worth signing exists, and `SIGN-1B` used the
interval to build and prove the mechanical half against a certificate this
repository issues itself. What follows is the rationale for that interval.

G3 (the mechanical half) was the only stage ever blocked on an identity rather
than on calendar time, so it was built first, and the purchase follows it.

**Why it is worth doing in this order.** Everything G3 builds - the signing
step, Inno's `SignTool` directive, the signed uninstaller, the verification
gate and its negative controls - is identical whichever certificate it
eventually uses. Building it now means the weeks of identity validation are
spent in parallel with work rather than in front of it, and the purchased
certificate arrives into a pipeline that has already been proved. The
alternative was an unsigned release path that nobody exercises until the most
expensive part of the phase has already been paid for.

**What it explicitly does not buy, and the risk that carries.** No SmartScreen
reputation and no third-party trust: reputation attaches to a *trusted*
identity, and a self-signed one is not one. It is also not merely neutral -
**a signature whose chain does not validate can produce a stronger warning
than no signature at all**, because unsigned reads as "unknown publisher"
while a broken chain reads as a failure. So a development-signed artefact is
strictly worse to publish than an unsigned one, which is what `DG-SIGN-1-F`
below exists to make impossible rather than merely inadvisable. The
development certificate's own subject says
`not for distribution` for the same reason.

### DG-SIGN-1-F - how the check tells a development signature from a release one

**Governs:** `tests/packaging/check_signatures.py` · **Status:** in force

**Resolved (2026-09-29): two declared trust levels, `release` by default.**
`tests/packaging/check_signatures.py` takes `--trust release|development`.
Both levels require a signature over unmodified contents, an RFC 3161
countersignature, the pinned certificate thumbprint and the expected subject;
only `release` additionally requires the chain to terminate in a publicly
trusted root. The level is recorded in the manifest the check writes, so
publication can refuse a development build rather than re-derive whether it
should. The integrity and thumbprint assertions came from `OTHER/SIGN-1`'s own
checker when `DOCS/SIGN-2` merged the two into this one.

The gate exists because signing with a development identity creates a state the
original specification had no word for: correctly signed, deliberately
untrusted. `signtool verify` cannot describe it - a self-signed certificate
fails with `0x800B0109` before it reports anything else, so every other
property would be unreachable behind one failure.

Rejected: **install the development certificate in the machine's trusted root
store**, so that one check with no modes can demand a valid chain throughout.
It was declined because it makes the gate green about a property that holds on
exactly one machine: the same file fails everywhere else, and nothing in the
check can tell the two situations apart. A gate that cannot distinguish "this
is trustworthy" from "this machine was told to trust it" is the shape of
defect this campaign has now refused three times.

Rejected: **assert signature and timestamp only, and add chain trust when the
purchased certificate arrives.** Cheapest, and it leaves the tightening as a
task nobody holds - the gate would be permanently weaker and nothing would
fail if it stayed that way.

**The default is `release`, which is the half that makes it work.** A forgotten
flag fails rather than passes, so a development build cannot become a release
one by omission - only by someone writing `--trust development` and it being
recorded in the manifest.

**Reading the PE rather than asking Windows is a consequence, and it turned out
to be an improvement.** Neither `signtool verify` nor
`Get-AuthenticodeSignature` reliably distinguishes an RFC 3161 countersignature
from the legacy PKCS#9 one, and that distinction is the whole of what
`DG-INSTALL-1-G` asked for - a legacy countersignature stops validating when
the signing certificate expires. The two are different ASN.1 attributes, so
the check finds the OID in the PKCS#7 blob directly and reports which form it
found. `signtool` is used for the trusted-chain question alone, and when it is
absent that one check is a visible skip.

**A measured correction, recorded because it was nearly shipped.** The first
implementation looked for PKCS#9 `id-aa-timeStampToken`
(`1.2.840.113549.1.9.16.2.14`) and reported Inno Setup's own correctly
timestamped `ISCC.exe` as carrying no timestamp at all. Authenticode's RFC
3161 countersignature is Microsoft's `szOID_RFC3161_counterSign`,
`1.3.6.1.4.1.311.3.3.1`, and that is what `signtool /tr` writes. Both forms are
now accepted, the OIDs are derived from their dotted notation rather than
hand-encoded, and the positive control that caught it - a known-good signed
binary - is the reason the check is trusted at all.

## A signature identifies the publisher; it does not buy silence

**Governs:** `src/scripts/windows/packaging/sign_image.ps1` · **Status:** in force

`DG-INSTALL-1-G` chose an Authenticode-signed image and left the certificate
class open. `OTHER/SIGN-1` takes the remainder, and all five of its gates
resolved on 2026-09-25. Its G1 stage verified every programme term the phase
had been written against, and that verification is the reason they resolve the
way they do — three of those terms had expired, and two of the options on the
table turned out not to exist as described. The dated findings are
`docs/references/phases/other-sign-1-g1-findings.md` and the procurement paths
are `docs/references/phases/other-sign-1-g2-identity.md`; what follows is the
rationale, and those pages are the evidence.

**The order mattered.** The phase specified verification before acquisition
because the wrong certificate class is discovered late and cannot be exchanged.
It was written expecting to confirm what it believed; it instead falsified
enough of it to change two decisions. That is the argument for the stage
existing, and it is worth carrying to the next phase that must act on terms set
by somebody else.

**The one fact that reorganised this phase.** Extended validation no longer
carries immediate SmartScreen reputation. Microsoft removed that behaviour in
2024, and an EV-signed file now accrues reputation on the same terms as an
OV-signed one. Every published argument for paying EV's premium rested on it,
including this repository's own at `DG-INSTALL-1-G`. What survives is the
half that mattered more: reputation attaches to the certificate rather than to
the file hash, so a signature still carries across releases and across the
installer, the compiler and the viewer alike. Signing remains necessary. It is
the *class* of certificate that stopped buying anything, not the signature.

So the phase's deliverable is stated more narrowly than when it was written.
A signature makes the publisher identifiable and the artefact verifiable. It
does not promise a silent first run under any option, and a release note that
implies otherwise is wrong on the current facts rather than merely optimistic.

### DG-SIGN-1-A - the signing identity

**Governs:** `src/scripts/windows/packaging/sign_image.ps1` · **Status:** in force

Resolved (2026-09-25): **a standard certificate issued to Pavel Mokry as a
natural person.** The publisher Windows names is the copyright holder
`DG-LICENCE-A` already resolved to, and the project acquires no second legal
identity in order to publish a compiler.

The decision was the maintainer's to take and the phase withheld a
recommendation throughout, so what is recorded here is the option set it was
taken over and why the others were set aside - not an argument for the outcome.
G1 and G2 between them changed that set substantially: of the three options the
gate was written with, one was eliminated outright and one lost its entire
rationale, and two candidates the gate never had were added.

**What the choice costs, stated plainly.** Reputation must be built, so early
users of the first release will still see a SmartScreen warning. After G1/F1
that is true of every option, which is what made this a choice about identity
rather than about the download. The publisher shown is a personal name, which
is accurate: one natural person holds the copyright and signs the release.

What G1 settled is the option set it is taken over, which had two errors.
**A3, a managed signing service, is eliminated.** Azure Artifact Signing admits
individuals from the United States and Canada only, and admits organisations
only with three or more years of verifiable operating history. The maintainer
is a natural person in the EU with no entity, so both doors are shut, and a
company formed for this release would fail the history test by construction for
three years. The option was worth verifying precisely because its price was an
order of magnitude below a certificate; it is recorded as closed so it is not
reconsidered from the same assumption.

Rejected: **A2, forming a legal entity and then buying EV.** It lost its
engineering argument with the fact above and became a choice about what the
project is — an entity, its liabilities, its procurement standing, and the
commercial position `DG-LICENCE-B` reserved — carrying weeks of validation and
no download benefit over A1. `DG-LICENCE-A` kept the path to a company open
deliberately, and this decision does not close it: economic rights still move
in one contract, and a company formed later can buy its own certificate. What
is rejected is forming one *in order to sign*, which was the only reason this
phase had to propose it.

Rejected: **an EV certificate to a natural person under the CA/Browser Forum's
sole-proprietor procedures**, which at least one CA issues with no registered
entity. This option the gate never had, and after the reputation change it
differs from a standard individual certificate in label rather than in effect —
at roughly twice the price, weeks instead of days, and needing an attestation
from a notary, accountant, or attorney. The one thing EV still uniquely buys is
kernel-mode driver signing, and this project signs no drivers.

Rejected, and this is the one worth recording at length: **an open-source
code-signing certificate.** G2 found it, the gate never had it, and it is
issued to a natural person at roughly a fifth of a standard certificate's
price — around EUR 29 a year against EUR 100-240 — while being publicly trusted
and accruing SmartScreen reputation like any other. For a project of this shape
it is the obvious choice, and it was rejected for two conditions that are not
obvious.

It names the publisher `Open Source Developer` rather than a personal name
alone. That satisfies the objective that the publisher not be *unknown*, so it
is not disqualifying — but the publisher string is the one thing this phase
exists to establish, and it is not a neutral choice of what the publisher is
called.

The condition that decided it is that the certificate is **revoked if the
issuer determines it has signed commercially distributed software.**
`DG-LICENCE-B` set the publication scope with named components reserved for
commercial terms and `DG-LICENCE-H` chose a contribution regime that keeps a
commercial tree sublicensable. Taking this certificate would settle, for a
recurring saving of roughly EUR 100 a year, a question the project twice took
care to leave open. It is a licensing decision wearing a price tag, and that is
the wrong place to take one.

The asymmetry finished it. Revocation is not expiry: it destroys the publisher
identity and every reputation accrued against it, which is the asset
`DG-INSTALL-1-G` chose signing to build. The saving is small, recurring, and
recoverable at any time by switching; the loss is sudden, total, and triggered
by a determination the project does not make. Nothing prevents adopting this
certificate later if the commercial reservation is ever given up.

### DG-SIGN-1-B - key custody

**Governs:** `docs/references/development/release_constraints.md` · **Status:** in force

Resolved (2026-09-25): **the key lives on hardware the maintainer holds, and
signing is a manual release step on the maintainer's machine.**

The argument was that a key no automation can reach cannot be used by a
compromised automation, and that this matches a pipeline in which every
ref-writing and publishing act is already the maintainer's. G1 found the
CA/Browser Forum reached the same conclusion for the same reason and made it
mandatory: since June 2023 the private key of every publicly trusted
code-signing certificate must be generated and held on certified hardware. The
decision is therefore partly not ours to take.

Rejected: **a cloud key with a CI identity permitted to sign.** A CI that can
sign can sign anything it builds, including a change nobody reviewed, which is
a materially larger surface than this project has. G1 adds that the option is
not freely available either — it requires selecting a cloud-signing product at
purchase time, so it is a property of the identity rather than a later
deployment choice.

**Within B1, the key sits on a physical token or card the maintainer holds**
(2026-09-25), rather than in a CA-operated HSM released by a one-time code.
Both satisfy the hardware mandate and neither is reachable by a compromised
automation, so the choice was which failure to own: a physical object that can
be lost or destroyed, ending that certificate, or a dependency on a service and
an account that can be locked or unavailable at release time. The first is the
maintainer's own to prevent and fails only when the maintainer fails; the
second can fail on a release day for reasons nobody here controls. It is also
the literal reading of B1 — "hardware held by the maintainer" — and the option
that most plainly cannot sign without someone physically present.

The cost is accepted rather than mitigated: there is no backup of the key,
because a backup is a second copy of the publisher's identity, and the property
that makes the key safe is the one that makes it unrecoverable.

### DG-SIGN-1-C - what is signed

**Governs:** `src/scripts/windows/packaging/sign_image.ps1` · **Status:** in force

Resolved (2026-09-25): **every shipped PE** — `buchar.exe`, `bu_help.exe`, the
installer, and the uninstaller the installer generates.

A user who inspects any file sees one publisher, and reputation accrues across
all of them rather than against the installer alone. The cost is one signing
invocation per artefact, and `DG-INSTALL-1-D`'s Inno Setup generator signs the
uninstaller through its own `SignTool` directive, so the count is lower than
the artefact list suggests.

Rejected: **the installer only.** It leaves two executables unsigned on disk
after installation, which is where a security tool and a curious user both
look, and an unsigned uninstaller is an unsigned executable the user runs later
on a machine where the publisher was already trusted.

**Amended by measurement (2026-09-29, `OTHER/SIGN-1B`): the set is six.**
`bu_help.exe` left the image with `DG-INSTALL-1-I`'s reversal, and
`BUCHAR/INSTALL-2` added `buchar_direct_superlu_v1.dll`,
`buchar_direct_onemkl_v1.dll` and `libsuperlu.dll`. All three are this
project's build output and code a user runs, so the reasoning above covers them
unchanged: `buchar.exe`, the three libraries, the installer and its
uninstaller.

### DG-SIGN-1-D - the download path

**Governs:** `src/scripts/windows/packaging/sign_image.ps1` · **Status:** in force

Resolved (2026-09-25): **a direct download with a published SHA-256, plus a
winget manifest.**

It covers both populations — the reader who clicks a link and the one who types
an install command — and winget is the path that avoids the browser download
warning entirely, which holds whatever `DG-SIGN-1-A` resolves to. G1 established
that the two halves are one piece of work and that neither waits on the
certificate: a `winget-pkgs` installer manifest requires `InstallerSha256`, the
same hash the download page publishes, and imposes no signing requirement on an
`exe` installer. `SignatureSha256` applies to `appx` and `msix` packages, which
this project does not produce.

Rejected: **adding Scoop or Chocolatey**, which is more manifests to keep
current at every release and two more places a stale version can persist;
and **direct download only**, which leaves nothing for a user who prefers a
package manager.

### DG-SIGN-1-E - anti-malware false positives

**Governs:** `src/scripts/windows/packaging/sign_image.ps1` · **Status:** in force

Resolved (2026-09-25): **submit each release to Microsoft and to a multi-engine
scan before announcing it, and publish a route for a user who hits a
detection.**

A statically linked compiler that writes object files and links executables is
a plausible heuristic match, and a detection found after announcement is found
by a user. The cost is about an hour per release.

Rejected: **react when reported.** G1 removed what made it defensible. The
documented channel is the Microsoft Security Intelligence portal, submitting as
a software developer; there is no self-service publisher-reputation reset, and
Microsoft states it operates no known-list or false-positive-prevention
programme. So reacting late appeals through the same portal, with no published
turnaround and no faster lane. It does not shorten the wait; it moves the wait
to after users have met the detection.

### What these gates do not settle

**Governs:** `src/scripts/windows/packaging/sign_image.ps1` · **Status:** in force

Two obligations follow from them and belong to whoever owns the release
calendar rather than to any phase here.

**Renewal is now frequent enough to need tracking.** CA/Browser Forum ballot
CSC-31 cut the maximum validity of a code-signing certificate to 460 days for
certificates issued from 1 March 2026, down from 39 months. A renewal therefore
falls inside the supported life of a single release rather than once across
several, and there are credible reports of publisher reputation resetting when
a certificate is renewed. Nothing in this repository tracks that date.

**Reputation is less durable than the model assumes.** Alongside renewal
resets, publishers have seen warnings return after a CA migrated subscribers to
a new intermediate. Neither behaviour is documented and neither is one this
project can plan around, which is the concrete reason the release note states
what the signature does and stays silent about what Windows will do with it.

## bglab as a product of its own

### DG-BUCLE-LAB-2-A - how `bglab` reaches a teacher

**Governs:** `src/scripts/windows/packaging/bglab_setup.iss` · **Status:** in force

`bglab.exe` is 2.6 MB and imports only `KERNEL32` and the Universal C Runtime,
so it is a product of one file. The BUCHAR image carries LLVM, a sysroot and a
standard library; a teacher who wants to watch a grammar work has no use for
them.

Resolved (2026-10-30): **three channels from one set of components** - `bglab`
in the BUCHAR installer and portable zip, and a `bglab`-only signed zip and
Inno Setup installer of its own. The maintainer asked for the third channel
beyond the two the gate offered. `CLI/BUCLE-LAB-2` adds the components to
`tests/packaging/install_set.py`, so the BUCHAR image carries them; a new phase,
`CLI/BUCLE-LAB-5`, produces the standalone product from the same components,
because it roughly doubles the release-path work - four artefacts in
`release.py`, their signature records, a sandbox install of a second installer.

The standalone product comes from **one CPack configuration with a product
switch**: `cpack --config CPackConfig.cmake -D CPACK_BUCHAR_PRODUCT=bglab`,
with `cpack_project_config.cmake` - already CPack's per-generator hook - setting
the name, AppId, component list and installer extras for that product. The
installer compiler and the signing step stay stated once, and one run yields
both the zip and the installer.

Rejected: **the installer only**, which makes a teacher install a compiler to
get a grammar tool; **the zip only**, which leaves a BUCHAR user without the
tool the documentation they installed describes; **a second configure-time
CPack configuration**, which restates the installer compiler and signing
settings that DG-BANNER-1-B's two-copies argument says will drift; and **a
hand-written `bglab` Inno Setup script**, which contradicts DG-INSTALL-1-D's
reason for CPack - that the installer reads the components rather than a
second list of files.

Amended (2026-11-01, `CLI/BUCLE-LAB-5`): **two products, two images, no
`bglab` in the BUCHAR installer.** The maintainer withdrew the first channel:
a compiler for physicists and a grammar workbench for teachers serve different
readers, and neither installer should carry the other's tool. The BUCHAR image
loses the `bglab` and `bglab_starters` components; the `bglab` image carries
them with its own guide and notices. The rest stands - one build, one CPack
configuration switched by `CPACK_BUCHAR_PRODUCT`, the installer compiler and
signing stated once, and a zip and an Inno Setup installer per product. How the
products separate is DG-BUCLE-LAB-5-A; how the site receives the second one is
DG-BUCLE-LAB-5-B. The rejected **zip only** option's objection, a BUCHAR user
without a tool their documentation describes, no longer applies: the BUCHAR
documentation no longer describes `bglab`.

### DG-BUCLE-LAB-5-A - how the two products separate

**Governs:** `tests/packaging/install_set.py` · **Status:** in force

Resolved (2026-11-01), with the maintainer, after DG-BUCLE-LAB-2-A's amendment:

- **Each component names its product** in `tests/packaging/install_set.py`.
  The `bglab` components install `EXCLUDE_FROM_ALL`, so a plain `cmake
  --install` still stages exactly the BUCHAR image and every reader of
  `out/install/<version>/` is unchanged; the `bglab` image is staged component
  by component into `out/install/bglab-<version>/`. Amended (2026-11-03): each
  image carries its product's name, `out/install/<version>-buchar/` and
  `out/install/<version>-bglab/`, and so does each render,
  `out/docs/html-buchar/` and `out/docs/html-bglab/`.
- **The documentation moves with the tool.** `docs/cli/bglab.md` and
  `docs/howto/learn_grammars_with_bglab.md` leave the BUCHAR shipped set and
  form the `bglab` set in `tests/docs/shipped_docs.py`, rendered with its own
  index and navigation, with the canonical Markdown beside it and no agent
  bundle. A rendered page carries its product's sidebar, so a page cannot be
  copied from one set into the other.
- **The `bglab` notices sit in one `licenses/` directory.** Its image has no
  target sysroot, so the LLVM Project and mingw-w64 runtime texts, which
  NOTICE places with the sysroot, ship there as `LLVM-LICENSE.TXT` and
  `COPYING.MinGW-w64-runtime.txt`; NOTICE says so, `bglab licence` reports
  those paths, and `check_license_notices.py` checks the `bglab` image's
  `licenses/` against that list in both directions.
- **It installs to `%LOCALAPPDATA%\Programs\BUCLE\bglab`**, per user, with a
  fixed AppId of its own and one task, the PATH entry. A BUCLE folder leaves
  room for a later BUCLE tool beside it. The `.bg` extension's last search
  step becomes that directory's `bglab.exe`, replacing the BUCHAR one, since
  no BUCHAR installation carries the tool any more.

Rejected: **the documentation in both images**, which leaves BUCHAR describing
a tool it does not install; **the Markdown alone in the `bglab` image**, which
gives a teacher a weaker page than a BUCHAR reader gets; **the notices at the
sysroot path in the `bglab` image**, which keeps NOTICE's text but ships a
`lib/targets/` folder holding two text files and no sysroot; and
**`Programs\Bglab`**, the flat name, which the maintainer declined for the BUCLE
folder.

### DG-BGLAB-1-C - the VS Code extension the guide describes

**Governs:** `tests/packaging/install_set.py` · **Status:** in force

Resolved: **the `.bg` extension ships in the bglab image and as a download in
bglab's release record.** An optional `bglab_vscode` component installs
`editors/bucle-grammar-bg-<version>.vsix`, the installer offers to hand it to
VS Code when `code` is on `PATH`, as BUCHAR's does, and `release.py` lists it
in bglab's record, so the web export carries it. DG-BUCLE-LAB-5-B's "bglab has
no editor download" is amended accordingly. Rejected: **dropping the section
from the guide**, which removes the editor half of what the campaign built;
and **a later phase**, which ships a guide describing a capability nobody can
reach - the objection DG-INSTALL-1-E raised.

## The first GitHub release

`OTHER/IP-5` settled the release's shape before `OTHER/SIGN-3` cuts it, so
that the cut is a run of commands. GitHub Releases on the public repository
hosts the download, and the site links to it, as the maintainer directed on
2026-11-18. How the site composes a link is `DG-IP-5-C`, in `website.md`.

### DG-IP-5-A - one tag, `v<version>`, names the release of both products

**Governs:** `docs/references/development/release_constraints.md` · **Phase:** `OTHER/IP-5` · **Resolved:** 2026-12-12 · **Status:** in force

Resolved: **(A1) `v<version>`, one tag for both products.** Both products are
cut from one tree under one version (DG-INSTALL-9-A), so one tag describes
both. `v<version>` is the forge convention, and it makes the shortest download
URL. The tag is created on the public repository by publishing the release, on
the public commit whose `Private-Commit:` trailer names the commit the release
was cut from. The private repository carries no tag (DG-IP-F), so
`git_pipeline.md`'s model of no version tags holds for it unchanged. The tag
becomes a public address on the day the release is published, so changing its
spelling later is a new gate.

Rejected: **(A2) `buchar-v<version>`, with `bglab-v<version>` if bglab is
released apart**, because it buys flexibility nothing has asked for. Until the
products release apart, it puts two tags on one commit. A separate bglab
release would be a decision of its own, and it could choose its tag then.

Rejected: **(A3) the bare `<version>`.** It matches the folder and archive
names, but most tools that sort or match release tags expect the `v`.

### DG-IP-5-B - a release carries its files flat, and its checksums name them by base name

**Governs:** `src/scripts/windows/packaging/release.py` · **Phase:** `OTHER/IP-5` · **Resolved:** 2026-12-12 · **Status:** in force

Resolved: **(B1) `release.py` writes base names into `<name>-SHA256SUMS.txt`,
and the release carries, flat, every file both records list, both checksum
files and both records.** A cut of `0.1.203` on 2026-12-11 named the editor
downloads by folder, `editors/buchar-0.1.203-editor-emacs.zip`. A GitHub
release is flat, so `sha256sum -c` over a downloaded release reported six
failures for files that were correct. That cut also showed that no two file
names collide across the two products.

The change was smaller than the gate estimated. Nothing parsed the checksum
file's contents: `web_export.py` copies it, `check_release_current.py` never
read it, and the site's importer neither publishes `release/` nor reads the
file. `release.checksums()` now writes the text. The record keeps each editor
download's folder, because files are located beside the record by that path,
and the web export's layout is unchanged. DG-WEB-7-A's downloads are still
listed by both the record and the checksums; only the spelling of a checksum
line changed. `check_release_current.py` now fails when a checksum file is
not its record's hashes by base name, or when two files of the release would
share a name. The cut of `0.1.205` in this phase carried 15 files, and
`sha256sum -c` passed every line of both checksum files in one folder.

The records are files of the release because they are its machine-readable
provenance: the commit, the trust level, and the signature records.
`docs/cli/version.md` tells a reader how the private commit they name finds
its public one. The winget manifest is not a file of the release; it goes to
`winget-pkgs`.

Rejected: **(B2) the checksum files unchanged, with a per-file
`Get-FileHash` check documented instead.** It needed no code change, but a
reader running the standard check on a correct download would have met six
failures. A checksum file that fails on good files teaches its readers to
ignore failures.
