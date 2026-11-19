<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# `bucle version` — State which build is running

Print the version, the commit and the LLVM this executable was built from.
It is the answer to the first question any support or audit conversation
asks: *which compiler produced this?*

Every binary this repository builds carries the command, on the same terms as
[`licence`](./licence.md): one implementation
(`src/cli/cmd/version_command.cpp`), registered by the fused CLI and by every
cut CLI, so two binaries from one build cannot state different versions. Only
the product name differs, and it is a compile-time fact of each binary rather
than something read from the running file's name — a copy someone renamed is
still the same build and still says so.

---

## Usage

```bash
bucle --version
bucle version
buchar --version
```

`--version` and `-V` are accepted in place of the subcommand name and run the
same code, so the flag and the command cannot drift apart. The command takes
no options besides `--help`; any other argument is an error.

---

## What it prints

```text
buchar 0.1.231
    release 231
    build   2412
    commit  36370720af
    LLVM    22.1.8

Buchar - BUCHAR's Universal Computational Hammer for Analysis and Research
Created as part of the Buchar and Bucle project (c) 2025-2026 Pavel Mokry

Run `buchar licence` for what this compiler and the programs it builds
contain.
```

The first line is product and version, space separated, and is the line to
quote or to parse. The lines under it are context.

* **version** — `<major>.<minor>.<release>`. Major and minor are
  `project(... VERSION)` in `CMakeLists.txt`, hand-set because this repository
  carries no tags; the patch is the release number below, so the version rises
  on the first commit of a new day. Outside a Git worktree the patch reads `0`.
  The install image, the installer, the archives and the website export are all
  named by this string.
* **commit** — the abbreviated commit the source tree sat on **when the build
  tree was last configured**, with `-dirty` appended when tracked files had
  uncommitted changes. It reads `unknown` when the tree was not a Git
  worktree, which is what a source archive looks like.
* **build** — the number of commits reachable from that commit, so two builds
  can be ordered without reading a hash. It reads `unknown` outside a Git
  worktree.
* **release** — the number of distinct days that carry one of those commits,
  by committer date in the zone each commit recorded. It rises on the first
  commit of a new day and stays put for the rest of that day, so it names a
  day of the release line where the build number names a commit. Like the
  build number it is counted over the commit graph, so rebuilding one commit
  on another day changes neither, and it reads `unknown` outside a Git
  worktree.
* **LLVM** — the version of LLVM this compiler is linked against.

The two banner lines - the product's name and the project's copyright - are
stated here and above the usage screen a bare invocation prints, and by no
other command, so every other command's standard output is only what it was
asked for. One function, `bucle::cli::write_banner`, prints them for every CLI.

### The commit is a configure-time fact, and that matters

It is read by CMake at configure time, not stamped at build time. A build-time
stamp would relink every CLI on every build to re-read one string, and it
would still be wrong for the case that matters: a commit is normally made
*after* the build that produced it, so a binary names its parent commit either
way.

The practical rule is therefore: **re-run `cmake --preset ...` before a
release build**, and the recorded commit is the one being released. A binary
built from an already-committed tree, without an intervening configure, will
name whatever commit that tree was configured on.

`-dirty` counts tracked files only. `out/` alone is full of untracked
generated products, so counting untracked files would mark every build dirty
and the marker would stop meaning anything.

### A release names a commit of the development repository

Releases are built in the private development repository, and the commit a
release binary prints is that repository's. The public repository carries
every development commit under a different hash, each with a
`Private-Commit: <hash>` trailer naming its original, so the commit a binary
names is found with `git log --grep="Private-Commit: <commit>"`. The version,
the build number and the release number are the same on both sides.

---

## Exit codes

| Code | Meaning |
| --- | --- |
| `0` | printed |
| `2` | an argument was given |

---

## See also

* [`licence.md`](./licence.md) — what this compiler and the programs it builds
  contain
* `tests/runtime/check_reproducible_paths.py` — the other half of
  `BUCLE/REPRO-1`: it refuses a binary that states *where* it was built
