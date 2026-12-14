<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="graphics/web/buchar_mark_on_dark_400.png">
  <img src="graphics/web/buchar_mark_on_light_400.png" alt="The BUCHAR mark: a bold B with a claw hammer inlaid" width="92">
</picture>
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="graphics/web/bucle_mark_on_dark_400.png">
  <img src="graphics/web/bucle_mark_on_light_400.png" alt="The BUCLE mark: the same B with a mallet" width="92">
</picture>
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="graphics/web/bglab_mark_on_dark_400.png">
  <img src="graphics/web/bglab_mark_on_light_400.png" alt="The bglab mark: the same B with a test tube" width="92">
</picture>

# BUCHAR and BUCLE

[![Licence: Apache-2.0 WITH LLVM-exception](https://img.shields.io/badge/licence-Apache--2.0%20WITH%20LLVM--exception-blue)](LICENSE)

A compiler chassis, and the languages built on it. Each name is a recursive
acronym, and each says what the thing is for.

## BUCLE — *BUCLE's Unified Chassis for Language Engineering*

**What it is.** Shared compiler infrastructure: a grammar-driven frontend, an
AST engine, a semantic-pass engine, one intermediate representation (BIR), and
an LLVM backend.

**What it is for.** Building a real compiled language without writing a
compiler from scratch.

**Why it helps.** A language is *described* - a grammar and a few JSON files -
and its frontend, semantic passes and lowering are generated from that
description, so the cost of a new language is proportional to what is new about
it rather than to the full cost of a compiler. Every stage between the machines
hands you an artefact you can read and diff: an AST dump, BIR text, LLVM IR. And
each language is compiled twice, once by interpreting its description and once
from generated C++, with the two checked against each other case by case - a
feature is accepted only when both agree.

## BUCHAR — *BUCHAR's Universal Computational Hammer for Analysis and Research*

**What it is.** A statically typed, compiled language that produces native
executables through LLVM.

**What it is for.** Scientific and engineering computation: modelling,
simulation, numerical work, and mathematics you would otherwise do by hand
before you started typing.

**Why it helps.** Two things it does that a general-purpose language does not.
Physical dimensions are part of the type system, so mixing a joule with a watt
is a compile error with a source location instead of a plausible wrong number
six months later - and the dimension of an expression is *inferred*, not
declared, so you write the formula once and it is correct for every unit it is
handed. And a symbolic engine runs while the compiler runs: it differentiates,
simplifies, expands, substitutes, solves and integrates, then folds the answer
into the binary as an ordinary value. There is no expression tree at run time,
no interpreter, and no call to a symbolic library - the derivative costs the
finished program exactly what the number costs it, which is nothing. Dense and
sparse linear algebra, iterative and direct solvers, and reference-counted
collections come with the language.

## PASCALLI — *PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation*

**What it is.** A Pascal-shaped language that compiles and runs.

**What it is for.** Learning how a language is built on BUCLE, and proving the
chassis generalises beyond the language it was written for.

**Why it helps.** It is the worked reference: small enough to read end to end,
and complete enough to exercise the whole pipeline - grammar, AST, semantic
passes, lowering, BIR, LLVM, runtime and parity validation. If you are adding a
language, this is the one to read first.

## BUBAS — *BUBAS's Ultrasimple BUCLE Applied Syntax*

**What it is.** A ZX-Spectrum-flavoured Tiny BASIC.

**What it is for.** Keeping the chassis honest.

**Why it helps.** Line numbers and `GOTO` do not fit structured, Pascal-like
control flow, so BUBAS is dispatched by a state machine rather than by nested
blocks. A second language that agrees with the first proves nothing;
infrastructure that serves one shape of language is not infrastructure.

## bglab — the BUCLE grammar lab

**What it is.** The interpreting parser of the BUCLE compilers on its own: give
it a `.bg` grammar and a source file, and it says whether the source is well
formed, draws the syntax tree the grammar builds, and reports where the grammar
is not LL(1).

**What it is for.** Writing a grammar and watching it work, in a course on
compilers or formal languages, or before a grammar becomes a compiler's front
end. It has no semantics, no code generation and no LLVM, so it is one small
executable with an installer of its own. Start at
[`docs/bglab/user/getting_started.md`](docs/bglab/user/getting_started.md); the
starter grammars are in [`examples/bglab/`](examples/bglab/).

## BUCHAR in twenty lines

```buchar
import physics.units.si_units;

# Force times velocity is a power. Nothing here says so; the compiler works it
# out, and rejects the program if the annotation disagrees.
using SI:
    let thrust: force = 2.4 in kilonewton;
    let speed: length / time = 6.0 in meter / second;

    expr mechanical(f, v) = f * v;
    let output: power = mechanical(thrust, speed);

    print("output:", output.mag[kilowatt], "kW");
::

# The derivative is taken while compiling. The executable carries the result,
# not an expression tree.
expr f(x) = x^2. * sin(x);
expr df(x) = @d[x](f);

print("f'(x) =", @text(@simplify(df(x))));
print("f'(0.5) =", @init[x = 0.5](df));
```

```text
output: 14.4 kW
f'(x) = (cos(x) * x + 2 * sin(x)) * x
f'(0.5) = 0.698821
```

`bucle run` executes that in memory; `bucle compile --emit exe` writes a native
executable. Neither carries a dimension or a derivative into the binary: the
first is a compile-time check over ordinary floating-point arithmetic, and the
second is already a number by the time code generation begins.

## How it works

Every language goes through the same machines. Each hands the next an artefact
you can print and diff, which is what makes "which machine is responsible?" a
question with a short answer.

```text
 .bg grammar ─► lexer and parser ─► syntax tree
                                       │
          BUCHAR only: Symbolic VM ◄───┤  evaluates @d, @simplify, @integrate …
          rewrites the tree            │  while compiling
                                       ▼
 semantic JSON ─► semantic passes ─► checked context  (names, types, units)
                                       │
 lowering JSON ─► lowering ──────────► BIR  (BUCLE's Internal Representation)
                                       │
                  LLVM back end ─────► .ll / .obj / .exe, or JIT in memory
```

* **A language is a description.** Its grammar and its AST, semantic, lowering
  and formatter JSON under `languages/<lang>/` are the only authored source of
  the language. `bucle gen` generates the frontend, the passes and the lowering
  as C++ from them, and `bucle submit` copies the reviewed result into the
  tree. The generated C++ is never edited by hand.
* **Two modes that must agree.** The same description runs interpreted
  (*dynamic* mode, for development: change the JSON, rerun, no rebuild) and as
  the generated, compiled-in C++ (*hardcoded* mode, what ships). The test
  harness compiles every case both ways and refuses a result on which they
  differ.
* **Language policy stays out of the core.** Shared machinery lives under
  `src/compiler/`; anything only one language needs lives in that language's
  tree, and so does its runtime, written in C and linked into the program as
  LLVM bitcode.

Each machine is described for a reader outside the repository in four short
pages: [the front end](docs/technology/front_end.md),
[the semantic layer and BIR](docs/technology/semantics_and_bir.md),
[the LLVM back end](docs/technology/llvm_back_end.md), and
[the JIT](docs/technology/jit.md). The principles behind the design are in
[`docs/design_principles.md`](docs/design_principles.md), and every decision
taken along the way, with the options it rejected, is in the
[decision record](docs/decisions/readme.md).

## What is in this repository

| Directory | Contents |
| --- | --- |
| `src/`, `include/` | BUCLE: the frontend engine (`compiler/frontend/`), the semantic and lowering infrastructure (`compiler/sem/`, `compiler/dyn-lower/`, `compiler/lowering/`), BIR (`compiler/bir/`), the LLVM backend and core runtime (`compiler/backend/`), the code generator (`gen/`), the formatter (`fmt/`), and the `bucle` and `bglab` tools (`tools/`, `cli/`) |
| `languages/buchar/` | BUCHAR: grammar, canonical AST/semantic/lowering descriptions, the runtime, and the standard library |
| `languages/pascalli/`, `languages/bubas/` | the two proving-ground languages |
| `tests/` | the harness, the checkers, and every test case with its golden output |
| `examples/` | programs written to be read and run, not to assert anything |
| `benchmarks/` | BUCHAR benchmarks, and cross-language comparisons against C++ and Python |
| `providers/` | optional native direct-solver providers (SuperLU, oneMKL PARDISO) |
| `third_party/` | vendored code, each with its licence: LLVM libc's elementary functions |
| `docs/` | the language guides, the architecture references, and the development record |
| `editors/` | syntax support for eight editors |
| `graphics/` | the marks and every artefact derived from them |

A language is described once, in its grammar and its JSON, and its frontend,
semantic passes and lowering are generated from that description. Most of the
C++ under `languages/` is generated this way, from a few dozen page-sized
templates and the emitters that drive them, and the generated output is
submitted and built - so what is reviewed is the description, not the volume
that comes out of it.

## Install

BUCHAR is released for Windows on x64. Download it from the
[latest release](https://github.com/buchar-lang/buchar/releases/latest), or
from the [download page](https://buchar-lang.org/download.html) of
buchar-lang.org.

- **The installer**, `buchar-<version>-win-x64-setup.exe`, installs the
  compiler with its standard library, documentation, examples and editor
  support. It installs for the current user and needs no administrator rights.
- **The zip**, `buchar-<version>-win-x64.zip`, is the same as a portable
  archive, to extract wherever you like.

To check a download, save the release's
`buchar-<version>-win-x64-SHA256SUMS.txt` in the same folder and run

```sh
sha256sum -c --ignore-missing buchar-<version>-win-x64-SHA256SUMS.txt
```

Every file you downloaded must read `OK`. `sha256sum` comes with Git Bash and
WSL; the release note gives the same check in PowerShell. The installer and
every executable it installs are signed by Pavel Mokry, and the
[release note](https://github.com/buchar-lang/buchar/releases/latest) says what
that signature promises, what it does not, and what to do when Windows warns
about a new download.

Then continue with [Getting started](docs/languages/buchar/user/getting_started.md).
bglab, the grammar workbench, is in the same release with an installer of its
own. To build from source instead, read on.

## Building

The build targets native Windows on x64 through the LLVM-MinGW UCRT
toolchain, which is the one supported configuration; there is no Linux or
macOS build. You need CMake 3.20 or newer, Ninja, Python 3, and a
**self-built LLVM-MinGW SDK** that carries the LLVM and LLD libraries the
compiler links. Building that SDK is a one-time job per machine, described step
by step in
[`docs/howto/build_the_llvm_mingw_sdk.md`](docs/howto/build_the_llvm_mingw_sdk.md).
The presets in `CMakePresets.json` find it, and the MSYS2 that supplies Ninja
and Python, through two environment variables you set once per machine:
`BUCLE_LLVM_MINGW_ROOT` and `BUCLE_MSYS2_ROOT`.

```powershell
setx BUCLE_LLVM_MINGW_ROOT C:/path/to/llvm-mingw-built-full
setx BUCLE_MSYS2_ROOT C:/path/to/msys64
```

```powershell
cmake --preset llvm-mingw-release-stable
cmake --build --preset build-llvm-mingw-release-stable
```

That builds from the submitted sources and needs nothing generated. The full
instructions, including the development preset that builds from regenerated
sources, are in [`docs/howto/build_buchar.md`](docs/howto/build_buchar.md).

Then run something:

```powershell
$bucle = "out/build/llvm-mingw-release-stable-win/bin/Release/bucle.exe"
& $bucle run --language buchar examples/buchar/basic/01_hello/main.bu
& $bucle compile --language buchar --emit exe `
    --output-dir local/tmp/hello examples/buchar/basic/01_hello/main.bu
```

and check that the build is sound:

```powershell
python tests/harness/test.py run buchar compile --strategy parity --build stable
```

## Where to start reading

To **write BUCHAR**:

- [Getting started](docs/languages/buchar/user/getting_started.md), then
  [BUCHAR by Example](docs/languages/buchar/by_example/01_hello_world/01_hello_world.md), one concept
  per page, each a program that compiles and runs.
- [Coming from Python, MATLAB or Fortran](docs/languages/buchar/user/coming_from_python_matlab_fortran.md).
- [`examples/`](examples/) holds complete programs, each stating in its header
  what it computes and closing with its expected output.
- The exhaustive syntax reference is
  [`docs/languages/buchar/overview/buchar_ai_guide.md`](docs/languages/buchar/overview/buchar_ai_guide.md):
  self-contained and snippet-first, written so that an AI agent can also work
  from it, and every snippet in it is a live test case. What works today,
  feature by feature with the cases that prove it, is the generated
  [status page](docs/languages/buchar/overview/implementation_status.md).

To **understand or extend the compiler**:

- [How it works](#how-it-works) above, then the four
  [technology pages](docs/technology/front_end.md) and the
  [glossary](docs/glossary.md) of the words the rest of the documentation uses.
- [How this project is developed](docs/development_model.md): phases, decision
  gates, logs, and the AI agents that work under the maintainer's review.
- [Adding a language](docs/howto/add_a_new_language.md), with PASCALLI as the
  worked reference.
- [`docs/readme.md`](docs/readme.md) is the whole documentation map.
- [`ROADMAP.md`](ROADMAP.md) says where the project is and what milestone it
  is working towards.

## Editor support

[`editors/`](editors/) carries syntax support for VS Code and VSCodium, Pulsar,
Notepad++, Kate and Qt Creator through KSyntaxHighlighting, Vim and Neovim, and
GNU Emacs. Every one recognises `.bu` and `.buex`, and each installs locally
without going through a registry. See
[`docs/editors/buchar.md`](docs/editors/buchar.md).

## Licence

Apache-2.0 with the LLVM Exception, over the code and the documentation. The
editor integrations are MIT. The marks in `graphics/` are reserved.

**A program you compile with BUCHAR carries no obligation from this project.**
The LLVM Exception waives Apache-2.0's attribution conditions for the runtime
the compiler embeds in your program, and waives the sections that conflict
with the GPLv2, so you may licence your program as you please. The one thing
your program does contain that asks for anything is the mingw-w64 C runtime,
and one file that mingw-w64 wrote for the purpose discharges it.

Redistributing the compiler itself is the other case: `bucle.exe` is
statically linked and contains LLVM, LLD, libc++, libunwind, the compiler-rt
builtins, the mingw-w64 runtime, nlohmann/json and cxxopts. Linking is not
compiling, so the exception does not reach that case and Apache-2.0 section 4
applies in full.

- [`LICENSE`](LICENSE) - the grant and the exception.
- [`COPYRIGHT`](COPYRIGHT) - which licence governs which directory, and why.
- [`NOTICE`](NOTICE) - what a redistributed compiler binary contains.
- [`NOTICE-COMPILED-PROGRAM.txt`](NOTICE-COMPILED-PROGRAM.txt) - what a
  compiled program contains.
- [`TRADEMARKS.md`](TRADEMARKS.md) - what may be done with the names and marks.
- [`docs/legal/compiler-output.md`](docs/legal/compiler-output.md) - the output
  policy, at length.
- [`PROVENANCE.md`](PROVENANCE.md) - where this code came from, and what can be
  checked rather than taken on trust.

Any built compiler will also tell you, without a network or a lawyer:

```powershell
bucle licence
```

## Contributing

Bug reports, questions and design discussion are welcome from anyone, with no
paperwork of any kind - an issue is the right place for all three, and a
program that broke something is the most useful thing you can send.

Code contributions are not open yet. When they open, they will be accepted
selectively, for substantial work, and will need a signed agreement first; the
agreements are drafts awaiting legal review, and until they are final a pull
request cannot be accepted. [`CONTRIBUTING.md`](CONTRIBUTING.md) says what the
project is looking for, and explains in full why the agreement is asked for -
including the undertaking it carries in return, that every contribution stays
available to the public under an OSI-approved open-source licence.

Security problems go to the address in [`SECURITY.md`](SECURITY.md), not to
an issue.

## Sponsoring

BUCHAR is one person's voluntary work, and sponsorship is welcome, from people
and from companies alike. The project accepts it through one channel:
[GitHub Sponsors](https://github.com/sponsors/pavelm75), on its maintainer's
GitHub account. GitHub takes the payment, under its own terms, and gives the
sponsor the receipt. The [sponsors page](https://buchar-lang.org/sponsors.html)
of buchar-lang.org describes the same channel.

No other channel is the project's. The project never asks for a bank transfer,
gives out no account number, and asks for no payment in a message. A request
for money in its name, or in its maintainer's, made any other way is not from
the project; please report it to
[contact@buchar-lang.org](mailto:contact@buchar-lang.org).

A sponsorship is thanks, and it carries no reward. It buys no licence and no
commercial terms - the source is already yours under its open licence - and no
exemption from the contributor agreement [`CONTRIBUTING.md`](CONTRIBUTING.md)
describes. It grants no use of the BUCHAR or BUCLE names or marks beyond what
[`TRADEMARKS.md`](TRADEMARKS.md) allows everyone, and no support or priority
for an issue. You choose on GitHub whether others can see your sponsorship, and
the project keeps no list of sponsors.

## How this repository is published

This is a published copy of the repository the project is developed in. It
carries the full history, commit by commit, with the dates as they were made;
each commit names its development counterpart in a `Private-Commit:` trailer,
which is how a hash cited in a phase log finds its commit here. What it does
not carry is the open work queue, the specifications of phases still in
progress, a few development records and the sources of some optional
components - so a document that links to one of those links to a file this
copy does not have. [`COPYRIGHT`](COPYRIGHT) says the same, and none of it
changes the licence of anything published.

## Authorship

Copyright (c) 2025-2026 Pavel Mokrý. This project was developed by its human
maintainer with assistance from AI coding tools. All accepted code is reviewed,
tested, integrated, and maintained by the maintainer.
[`AI_USAGE.md`](AI_USAGE.md) is the policy, and explains how to read the tool
attributions in the commit history.

That is a description of the record rather than a posture. The review
discipline is checked in at the repository root as
[`AGENTS.md`](AGENTS.md), each architectural decision was written down before
it was implemented, in the [decision record](docs/decisions/readme.md), and
every completed phase left a dated log saying what was built and why.
[How this project is developed](docs/development_model.md) explains how the
three fit together.
