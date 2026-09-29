<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/INSTALL-2B - the shipped SuperLU states no build path

Specification for one phase. Queue entry: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: specified, no gate open. The change is already present in the
worktree**, made while `BUCHAR/INSTALL-2` was validating, and it is what the
measurements below were taken against. What the phase still owes is its own
commit under its own identity - see *Remaining risk*.

`BUCHAR/INSTALL-2` decided that the image carries a complete SuperLU pack
rather than an adapter with nothing to load. Staging that pack put a **vendor**
binary into a BUCHAR release for the first time, and it failed
`BUCLE/REPRO-1`'s scan immediately. This phase is the correction.

It is specified separately because its subject is neither the image nor the
packaging decision: it is a property of a third party's build, and the rule it
establishes outlives the component that provoked it.

## What is asked

Make every vendored binary in the install image satisfy `BUCLE/REPRO-1` - no
shipped library states the directory it was compiled in - and establish the
rule for the next one.

## What was wrong

`libsuperlu.dll` carried **27 occurrences** of the maintainer's worktree path.
They read:

```text
E:/Pavel/Sandbox/buchar-claude/local/providers/superlu/src/superlu-7.0.1/SRC/util.c
E:/Pavel/Sandbox/buchar-claude/local/providers/superlu/src/superlu-7.0.1/SRC/memory.c
E:/Pavel/Sandbox/buchar-claude/local/providers/superlu/src/superlu-7.0.1/SRC/get_perm_c.c
```

SuperLU's `ABORT` and allocation-failure macros expand `__FILE__`, and its
CMake build was invoked with no prefix map, so every diagnostic string in the
library named the tree it was compiled from.

This is exactly the disclosure `BUCLE/REPRO-1` exists to refuse - *"a
distributed copy states the layout of the machine that built it"*, and a signed
release makes it a disclosure rather than an inconvenience. What is new is the
route: the defect arrived through a **vendor's** source rather than through
ours, in a library this repository does not compile line by line and had, until
now, never shipped.

**`tests/packaging/check_install_image.py` caught it the first time the DLL
entered an image**, on the run that staged the pack. That is the image audit
doing the job it was added for one day earlier, against a file nobody had
thought to scan - and it is the argument for running the release gates against
the image rather than against the build tree, stated as an event instead of a
principle.

## The correction

`src/scripts/windows/providers/build_superlu_provider.ps1` passes
`-ffile-prefix-map` to SuperLU's own configure, mapping the unpacked source
root to a version-stamped stem:

```powershell
$prefixMap = "-ffile-prefix-map=$($unpacked.Replace('\', '/'))=superlu-$Version"
```

This is the remedy `bucle_add_runtime_fragment` already applies to our own
fragment bitcode, applied one layer out. `-ffile-prefix-map` implies
`-fmacro-prefix-map`, which is the half that rewrites `__FILE__`; the rest
rewrites the file records clang emits even in a Release build.

**The replacement is a readable stem rather than a synthetic root**, and that
is deliberate. A SuperLU diagnostic now reads `superlu-7.0.1\SRC\util.c`, which
names a file a reader can look up in the upstream release; mapping to `.` or to
an opaque token would have removed a path *and* the ability to act on the
message. `BUCLE/REPRO-1` made the same choice for the same reason.

**The `.Replace()` rather than `-replace`** is not stylistic: PowerShell's
`-replace` takes a regular expression, and a lone backslash is not one.

## The rule this establishes

**A vendor binary entering the image is subject to every scan our own binaries
are, and vendoring one means owning its build flags.** The decision to ship a
third-party library is not finished when its licence permits redistribution and
its notices are staged; it is finished when the artefact passes the release
gates. `DG-INSTALL-1-E`'s amendment answered the licence question, and this
phase answers the one nobody had asked.

The next vendored binary inherits it. Anything built from source under this
repository's control - which is to say anything
`src/scripts/windows/providers/` builds - takes a prefix map at configure time,
and the image audit is what proves it did.

## Write set

`src/scripts/windows/providers/build_superlu_provider.ps1` alone: the
`-ffile-prefix-map` on SuperLU's CMake configure, with the reasoning above
recorded beside it.

Nothing else. The packaging decision, the `provider_superlu` component and the
image audit are `BUCHAR/INSTALL-2`'s and are logged there. The phase touches no
C++, no CMake, no language tree and no golden, so it collides with no class in
`docs/todo.md`.

## Regeneration

SuperLU is rebuilt from source and the pack re-staged:

```powershell
powershell -File src/scripts/windows/providers/build_superlu_provider.ps1 `
    -Build dev -Application buchar-release -SkipFetch
```

That rewrites `local/providers/superlu/7.0.1/x86_64-w64-mingw32/` and
`out/package/buchar-release/providers/` - the pack, with regenerated per-file
hashes in `provider.json` - and the install image and its baseline downstream
of them. All untracked.

## Validation

Every row below was run against the change as it stands in the worktree.

| Check | Result |
| --- | --- |
| repository-path scan of `libsuperlu.dll` | **27 -> 0** |
| repository-path scan of `buchar_direct_superlu_v1.dll` | 0, unchanged |
| the rewritten `__FILE__` strings | `superlu-7.0.1\SRC\util.c`, `\SRC\memory.c`, `\SRC\dutil.c` … |
| remaining absolute paths in `libsuperlu.dll` | one, `E:/Code/llvm-mingw-source/…`, the **toolchain's own**, which `check_reproducible_paths.py` documents as outside this build's control |
| `check_install_image.py --image out/install/0.1.0` | **OK: 15 checks**, the build-path scan among them |
| `check_direct_providers.py --build dev` | all provider lanes passed against the rebuilt library |
| direct-solve probe from the staged image, no configuration | `analyze status: 0`, solves |
| extracted archive, same probe | solves |

The provider lane is the one that matters beyond the scan: a prefix map is a
compiler flag applied to every translation unit in a numerical library, and the
differential lane against BUCHAR's native solver is what says the library still
computes the same answers.

## Remaining risk

- **The change sits on `claude/BUCHAR/INSTALL-2`'s branch**, because it was
  found and fixed inside that phase's validation and an agent creates no
  branches. Whether it becomes its own commit, its own branch, or travels with
  `INSTALL-2` is the maintainer's to decide; the phase is specified separately
  either way, because the identity is.
- **Only SuperLU was audited.** It is the only vendor binary in the image
  today. The oneMKL adapter is ours and clean, and Intel's runtime never enters
  a build under this repository's control - but a future pack that vendors a
  prebuilt library nobody compiled here would need a different answer, since
  there is no configure step to pass a flag to.
- **The prefix map is not verified by a check of its own.** What proves it is
  the image audit, which scans the staged artefact - so the property holds only
  for a library that actually reaches an image. A SuperLU built for the
  benchmark lanes and never staged is unscanned, and would carry the paths
  again without complaint.
- **The mapped stem encodes the version.** `superlu-7.0.1` is correct for the
  pinned release and is derived from `$Version`, so a future version maps
  itself; nothing keeps the stem and the manifest's `backend.version` in step
  beyond both reading the same parameter.
