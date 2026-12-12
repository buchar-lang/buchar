<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/INSTALL-2B - no shipped binary states where it was built

**Commit:** `c9dd2545` (2026-09-28)

`BUCHAR/INSTALL-2` decided the image carries a complete SuperLU pack rather
than an adapter with nothing to load. Staging that pack put a vendor binary
into a BUCHAR release for the first time, and `check_install_image.py` failed
it on the run that staged it: `libsuperlu.dll` carried 27 occurrences of the
maintainer's worktree path, because SuperLU's `ABORT` and allocation-failure
macros expand `__FILE__` and its build took no prefix map.

The correction is one flag on SuperLU's own configure, and it was already in
the worktree when the specification was written. What this phase adds is the
audit that flag was never actually proved by, and the second gap that audit
found.

## What was verified, and against what

The specification's measurements were taken against an image staged from a
build tree configured at `a2d148c00a-dirty` - four merges behind this branch.
An image that old cannot answer for the release, and `buchar --version` said
so out loud, so the whole chain was rebuilt first: regenerate all three
languages, reconfigure (which re-derives the commit), rebuild, re-render the
documentation, re-stage. The rebuilt image reports `commit f29b549d9c` with no
`-dirty`.

Re-rendering was not optional. The stale `out/docs/html/` predated
`BUCHAR/1-42`, and the first audit of the rebuilt image failed on it: the
shipped `buchar_ai_guide.md` no longer equalled its canonical source. That is
`check_rendered_image.py` catching a stale packaging input, and it is the same
class of defect as the one this phase exists for - a release artefact
describing a tree that has moved on.

**The scan was then widened past what `check_reproducible_paths.py` refuses.**
That checker answers exactly the question `DG-REPRO-A` left it: did *we* put a
path in, spelled as the repository root or the build tree root. The question
asked here was the larger one - what absolute path of any shape survives in
anything the image ships - over all 312 files, both encodings, and with the
`.vsix` decompressed rather than scanned as a container, since a zip hides its
payload from a byte search.

Nineteen of the 312 files are binary containers: `buchar.exe`, three DLLs,
eleven static archives, three CRT objects and the VS Code package. The result:

| Class | Occurrences | Distinct |
| --- | --- | --- |
| the repository root | **0** | 0 |
| the maintainer's profile directory | **0** | 0 |
| `E:/Code/llvm-mingw-source/...` - the toolchain's own | 1248 | 23 |
| anything else | 35 | 21 |

The last row is not a residue to clean. Twenty of its twenty-one strings are
URL tails - `p://` and `s://` are what a drive-letter pattern makes of
`http://` and `https://` - and the twenty-first is `D:/packs/onemkl/...`, an
illustrative install path in the external-solver how-to. None is in a binary.

The toolchain row is `DG-REPRO-A`'s documented exception, and the image
restates the evidence for it: the eleven mingw-w64 archives and the three CRT
objects are copied verbatim from outside this repository and carry it too, so
it is demonstrably llvm-mingw's and not ours.

**`libsuperlu.dll` now carries 27 `superlu-7.0.1\SRC\*.c` stems** - the same 27
strings, rewritten rather than removed, which is the readable-stem choice the
specification argued for and `BUCLE/REPRO-1` made before it.

## The pack was rebuilt from the committed script

The specification's figures were measured against a library built while the fix
was being written. That is not evidence about the committed recipe, so SuperLU
was rebuilt from source by
`build_superlu_provider.ps1 -Build dev -Application buchar-release -SkipFetch`,
exactly as the *Regeneration* section specifies.

The rebuilt `libsuperlu.dll` differs from its predecessor in **4 bytes**, at
offsets `0x80`, `0x81`, `0x48e04` and `0x48e05` - the PE header's
`TimeDateStamp` and the debug directory's copy of it. Every other byte of a
373,248-byte library is identical. So the committed script is what produces the
clean library, and the library is reproducible up to a link timestamp nothing
in this repository sets.

## The gap the audit found: our own adapters had no prefix map

The phase's stated rule is that anything built from source under this
repository's control takes a prefix map at configure time. The two provider
**adapters** are exactly that - our C, not a vendor's - and neither had one.

`buchar_direct_superlu_v1.dll` and `buchar_direct_onemkl_v1.dll` are compiled
by bare `clang` invocations in `add_custom_command`, handed
`${CMAKE_SOURCE_DIR}/providers/.../*.c` as an absolute path. They do not go
through `bucle_add_runtime_fragment`, so they inherited none of
`BUCLE/REPRO-1`'s remedy. They scanned clean only because neither source
happens to use `assert` or `__FILE__`.

That distinction is the whole finding: the property was **incidental, not
structural**, and it is one `assert` away from being false. A negative control
says so rather than an argument. A two-line C file returning `__FILE__`,
compiled by the same clang with the adapters' own flags:

```text
without the map:  E:/Pavel/Sandbox/buchar-claude/local/tmp/repro_probe/probe.c
with the map:     local\tmp\repro_probe\probe.c
```

The same defect that cost 27 strings in a vendor library, in our own code, one
diagnostic away, in a DLL that ships.

Both compiles now carry `-ffile-prefix-map=${CMAKE_SOURCE_DIR}=.`. No
`WORKING_DIRECTORY` dance is needed, and the comment beside the flag says why:
clang records a `source_filename` only into bitcode, and these compile straight
to a DLL, so the map closes both of clang's records on its own. That is the one
place this differs from `bucle_add_runtime_fragment`, which emits bitcode and
therefore needs both halves.

**This widened the specification's write set**, which read "one provider
script... Nothing else", and the maintainer approved the extension before it
was made. The argument for it is the phase's own rule: the rule names anything
built from source under this repository's control, and nobody had checked that
the adapters were.

## The rule this establishes

A vendor binary entering the image is subject to every scan our own binaries
are, and vendoring one means owning its build flags. The decision to ship a
third-party library is not finished when its licence permits redistribution and
its notices are staged; it is finished when the artefact passes the release
gates.

The audit adds a second half to it. **A compile that does not go through
`bucle_add_runtime_fragment` states the flag itself**, because that function is
where `BUCLE/REPRO-1`'s remedy lives and anything outside it silently opts out.
Today that is three compiles: SuperLU's own build, and the two adapters. The
next `add_custom_command` handing clang a `${CMAKE_SOURCE_DIR}` path is the
fourth, and nothing but this rule will tell its author.

## Files changed

- `src/scripts/windows/providers/build_superlu_provider.ps1` - the
  `-ffile-prefix-map` on SuperLU's CMake configure. Already committed under
  `BUCHAR/INSTALL-2` (`a4037f9e`), where it was made; unchanged here.
- `CMakeLists.txt` - `-ffile-prefix-map` on the SuperLU adapter compile.
- `providers/onemkl/onemkl.cmake` - the same on the oneMKL adapter compile.

## Generated files regenerated

`bucle gen --language {buchar,pascalli,bubas}` before the first Dev build of
the phase, as policy requires. No canonical input changed, so nothing was
submitted and the worktree carries no generated diff.

`out/docs/html/` re-rendered (45 files), the SuperLU pack rebuilt and re-staged
under `local/providers/` and `out/package/buchar-release/providers/` with fresh
per-file hashes in `provider.json`, and `out/install/0.1.0` plus its
`0.1.0.manifest.sha256` re-staged from the rebuilt Dev tree. All untracked.
`out/docs/phase_index.md` regenerated.

## Validated

| Check | Result |
| --- | --- |
| `check_install_image.py --image out/install/0.1.0` | **OK: 15 checks**, the build-path scan among them |
| the same, before re-rendering the documentation | correctly **fails** on the stale shipped `buchar_ai_guide.md` |
| `check_reproducible_paths.py --image out/install/0.1.0` | 312 files, **0** carrying a build path |
| `check_reproducible_paths.py --build dev` | 98 files, **0** carrying a build path |
| widened scan, all 312 files, both encodings, `.vsix` decompressed | repository root **0**, profile directory **0** |
| `libsuperlu.dll` rebuilt from the committed script | 4 bytes differ from its predecessor, both PE timestamps |
| `libsuperlu.dll` rewritten `__FILE__` stems | 27, reading `superlu-7.0.1\SRC\util.c` and siblings |
| prefix-map negative control, adapter flags | absolute path without the flag, repository-relative with it |
| `check_direct_providers.py --build dev` | all provider lanes passed, before and after the adapter change |
| buchar compile / frontend, parity | 1223 passed, 0 failed / 198 passed, 0 failed |
| pascalli compile / frontend, parity | 260 passed, 0 failed / 79 passed, 0 failed |
| bubas compile / frontend, parity | 142 passed, 0 failed / 30 passed, 0 failed |
| `check_examples.py --build dev` | all 55 examples passed |
| `check_runtime_fragments.py` | mechanism holds |
| `check_runtime_abi.py` | 537 described symbols agree with the 500-symbol baseline |
| `check_runtime_ownership.py` | invariant holds |
| `check_vocabulary_agreement.py` | hand-agreed runtime facts agree |
| `validate_agent_docs.py` | OK |

The six language suites are reported because the whole Dev tree was rebuilt at
a new commit and all three languages regenerated, not because the flag could
move an instruction. `BUCLE/REPRO-1` measured that `-ffile-prefix-map` leaves
the IR identical apart from path metadata, and neither adapter is on a language
suite's path in any case.

## Remaining risk

- **The prefix map still has no check of its own.** What proves it is the image
  audit, which scans a staged artefact, so the property holds only for a
  library that actually reaches an image. A SuperLU built for the benchmark
  lanes and never staged is unscanned and would carry the paths again without
  complaint. Teaching `check_reproducible_paths.py` to scan `out/package/` was
  offered and deliberately not taken here, to keep the write set near what was
  specified.
- **Only compiles this repository drives are covered.** A future pack that
  vendors a prebuilt library nobody compiled here has no configure step to pass
  a flag to, and would need a different answer.
- **The mapped stem encodes the version.** `superlu-7.0.1` is derived from
  `$Version`, so a future version maps itself; nothing keeps the stem and the
  manifest's `backend.version` in step beyond both reading the same parameter.
- **The toolchain's own path is unremovable from here.** 1248 occurrences of
  `E:/Code/llvm-mingw-source/...` ship in every binary that links the mingw-w64
  CRT, including the fourteen archives and objects copied verbatim. Closing it
  means rebuilding llvm-mingw with its own prefix map, which is outside this
  repository.
- **`libsuperlu.dll` is reproducible only up to its link timestamp.** Two builds
  of one source agree in 373,244 of 373,248 bytes. A release that wants
  bit-identical vendor artefacts needs the timestamp pinned; nothing here does.
