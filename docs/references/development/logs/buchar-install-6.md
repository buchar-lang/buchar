<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/INSTALL-6 - `buchar examples` copies the installed examples into a writable folder

**Commit:** `53226e65` (2026-12-12)

**Kind:** feature-implementation

**Features:** none

The second half of `DG-INSTALL-5-A`. The installed examples are a reference
copy, and an example writes its results beside itself, so a reader copies
them before running one. `buchar examples` now does that from wherever BUCHAR
is installed - the installer's directory, the zip archive, or any other - and
prints where the copy went. It is a tool command, which no feature catalogue
covers.

## Gates

Resolved with the maintainer at the start of the phase, and late in it:
- `DG-INSTALL-6-A` - `examples` in the cut CLIs and in `bucle --language`;
  `./<lang>-examples` by default; `--only <area>[/<example>]` and `--list`; an
  existing example is never touched. In `docs/decisions/cli.md`, the home of
  the core command that carries the answer, not the
  `docs/languages/buchar/decisions.md` the queue forecast.
- `DG-INSTALL-6-B` - the language file's budget is 525 KB, in
  `docs/decisions/documentation.md`. `DG-WEB-9-B`'s Status now says its budget
  was amended.

## What changed

- **The command**: `src/cli/cmd/examples_command.cpp` and its header.
  - It is language-neutral, like `licence` and `explain` (LA1). It copies
    `examples/<lang>/<area>/<example>/` from beside the running executable and
    knows no bundle, file or language.
  - An `--only` value is matched against the installed folders, never joined
    to a path as typed. A `--language` value is held to a key's shape.
  - Before writing anything, it refuses when an example to copy already
    exists, naming each one.
  - Copies are made writable, and a destination inside the installed examples
    is refused.
  - A full copy also brings the set's own `README.md`, unless the reader
    already has one.
- **Registration**:
  - `bucle` registers it with `--language`.
  - A cut CLI registers it when its manifest sets `tools.examples`: the
    `EXAMPLES_*` placeholders in `main.tpl`, `emit_tools.cpp`,
    `ToolsEmitOptions::enableExamples` and `gen_command.cpp`.
  - BUCHAR's manifest sets it. The submitted
    `languages/buchar/tools/buchar/cli/main.cpp` was regenerated and
    submitted. PASCALLI's and BUBAS's are unchanged.
- **The image audit**: `check_install_image.py` gains point 8,
  `check_examples_command`, run from the non-ASCII copy into a non-ASCII
  folder. It checks:
  - `--list` against the image's own tree;
  - the default copy, byte for byte, and writable where a source file was
    marked read-only;
  - a second copy, which refuses and keeps the reader's edit;
  - `--only` with one example;
  - an unknown area;
  - a destination inside the installed examples.
- **The budget**: `LANGUAGE_BUNDLE_BUDGET` in `check_rendered_image.py` is
  525,000 bytes (`DG-INSTALL-6-B`).
- **Documentation**:
  - `docs/cli/buchar.md` has the command list and a section.
  - New page `docs/cli/examples.md`, the shared command's reference, linked
    from `docs/cli/readme.md`.
  - `gen.md` and the JSON source-of-truth reference describe
    `tools.examples`.
  - The getting-started master, and the page regenerated from it, use
    `buchar examples`.
  - The by-hand Sandbox test uses `--only physics/05_orbital_period`, in the
    recipe's step 11b, `windows_sandbox_setup.md` and tooling sheet 11.
  - The tooling reference describes the new image check.
- **Queue**: the entry, its gate row and its column in package P5 are removed.

## Validated

- **Builds**: Stable, then regeneration of all three languages, then Dev, both
  presets with no warning. Rebuilt again after the last source edit.
- **Build tree**: `bucle examples --language buchar` from the build tree
  reports that none are installed and exits 1. A missing `--language` and a
  path-shaped one each exit 2.
- **Staged image**: `release.py --build stable --trust none --replace-image
  --product buchar` passed 7 checks, 0 failed. Its image audit passed 16 of 16
  checks, among them point 8: 49 examples listed and copied from the
  non-ASCII copy.
- **By hand, from the staged image**:
  - a full copy of 49 examples;
  - a second copy refused, naming all nine `physics` examples;
  - `--only` copying one;
  - a copied example running and writing its output beside itself.
- **Generation**: `python tests/harness/test.py idempotence --language
  <lang> --build dev` passed for `buchar`, `pascalli` and `bubas`, leaving
  nothing changed under `languages/`.
- **Harness**: `python tests/harness/test.py run buchar frontend --strategy
  hardcoded --jobs auto --build dev`, 210 passed and 0 failed. A shared CLI
  library gained a file, and no compile path changed.
- **Documentation**: these passed:
  - `render_snippet_docs.py --check`;
  - `check_doc_closure.py`, over 267 shipped pages;
  - `check_license_headers.py`;
  - `decision_routes.py --check`, with 348 gate codes;
  - `validate_agent_docs.py` and `git diff --check`.

## Deviations

- **No harness case.** The queue entry named one. The harness compiles
  sources, and this command needs an installation beside the executable, so
  its evidence is the image audit's point 8, run at every release cut, as
  `buchar explain`'s is.
- **`bucle examples`** was the maintainer's choice over the recommendation.
  No installation ships `bucle` beside examples, so today the command only
  reports that none are installed.

## Remaining risk

- **The language file's budget** has about 25 KB of room. The next amendment
  should come from a decision about the file, not from the next page that
  meets the limit.
- **A copy that fails midway** - a full disk, a denied folder - leaves the
  examples copied so far. Their folders then make a rerun refuse them. The
  message names the example that failed, and `--only` copies the rest.
