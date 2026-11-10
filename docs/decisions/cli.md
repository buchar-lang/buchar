<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Command-line decisions

Resolved decision gates whose answer lives in the `bucle` driver and the shared
CLI. A record is appended and never rewritten; only its **Status** changes. How
a record is routed here: [Decision Record
Contract](../references/development/decision_record_contract.md). How to read
one: [the decision record](readme.md).

## A compiler's standard output belongs to what the user asked for

**Governs:** `src/tools/bucle/` · **Status:** in force

Every BUCLE CLI printed a two-line banner - the product line and the copyright
line - to standard output before dispatching any command. `buchar run` wrapped
the program's own output in it, `buchar fmt main.bu > tidy.bu` wrote a file
that did not parse, `--version` could not keep its promise that the first line
is the one to parse, and the harness, the `fmt` tests and 763 goldens carried
the banner, including its copyright year. `CLI/BANNER-1` resolved where it
goes, who prints it, and how it is spelt.

### DG-BANNER-1-A - when the banner prints

**Governs:** `src/tools/bucle/` · **Status:** in force

Resolved: **only by `version`/`--version`, and above the usage screen a bare
invocation prints.** Every other command writes nothing of its own to standard
output but what was asked for. `version` keeps its first line - product and
version - and states the banner below the version block, beside the licence
pointer. A bare invocation prints the banner above the usage text, on the
stream the usage text already used.

This is the convention of gcc, clang, rustc and go, and it is the GNU Coding
Standards' rule: `--version` states the name, the version, the origin and the
legal status - the copyright line included - on standard output, and a normal
run states none of it. Python moved `--version` to standard output in 3.4, and
javac followed for `--version`, for the reason this gate does: a script reads
it. The tools that print a logo on every run - MSVC `cl`, `csc`, `dcc32`, Free
Pascal - each carry a switch to suppress it, and every build system passes it.

Rejected: **standard error on every command**, the option the phase was filed
recommending. It cleans the pipe but keeps the copyright year in every error
golden, so the corpus moves every January, and it gives a successful compile a
stderr line that Windows PowerShell 5.1 turns into a terminating
`NativeCommandError` under `$ErrorActionPreference = 'Stop'` with `2>&1` -
which is how `buchar_sandbox_gate.ps1` calls the compiler. FFmpeg's MSVC detection
shows the other cost: `cl` writes its version to stderr and its usage to
stdout, and the two interleave. Rejected: **standard output except for `run`
and `fmt`**, which mends the two reported symptoms and leaves the commands
disagreeing with one another. Rejected: **standard error with a `--nologo`
switch**, the MSVC model, which keeps a banner nobody's automation reads at the
price of a flag every caller must remember.

### DG-BANNER-1-B - who prints it

**Governs:** `src/tools/bucle/` · **Status:** in force

Resolved: **one core function beside `version`, which every CLI calls with its
own product line.** `bucle::cli::write_banner` in
`include/bucle/cli/cmd/version_command.hpp` writes the two lines;
`make_version_command` takes the product line with the product name. The
fused CLI passes its own; `src/gen/templates/tools/main.tpl` passes
`<Language> - <manifest acronym>` into each cut CLI, so core names no language
(LA1). It follows `licence` (`OTHER/LICENCE-5`) and `version`
(`BUCLE/REPRO-1`): a statement every binary makes is written once, so two
binaries from one build cannot state it differently - the drift
`OTHER/LICENCE-4` found between the handwritten main and the template.
Rejected: **two hand-synchronised copies**, which is the arrangement that
drifted.

### DG-BANNER-1-C - the tagline is ASCII

**Governs:** `src/tools/bucle/` · **Status:** in force

Resolved: **every product tagline spells its apostrophe as ASCII `'`.** The
BUBAS and PASCALLI `acronym` in `manifest.json` used U+2019, which a Windows
console in its OEM code page prints as `BUBASâ€™s`, and which the file banners
generated from it, and the handwritten banners copied from those, carried
into 180 files. BUCHAR and BUCLE already used ASCII. The manifests are the
canonical input, so they changed and their products were regenerated; the
handwritten banners changed with them, so the tree spells each tagline once.
Typographic apostrophes in ordinary comments are prose and are not a tagline.
