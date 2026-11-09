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

## What is in this repository

| Directory | Contents |
| --- | --- |
| `src/`, `include/` | BUCLE: the frontend engine, the semantic and lowering infrastructure, BIR, the LLVM backend, the code generator, and the `bucle` command-line tool |
| `languages/buchar/` | BUCHAR: grammar, canonical AST/semantic/lowering descriptions, the runtime, and the standard library |
| `languages/pascalli/`, `languages/bubas/` | the two proving-ground languages |
| `tests/` | the harness, the checkers, and every test case with its golden output |
| `examples/` | programs written to be read and run, not to assert anything |
| `docs/` | the language guides, the architecture references, and the development record |
| `editors/` | syntax support for eight editors |
| `graphics/` | the marks and every artefact derived from them |

A language is described once, in its grammar and its JSON, and its frontend,
semantic passes and lowering are generated from that description. Most of the
C++ under `languages/` is generated this way, from a few dozen page-sized
templates and the emitters that drive them, and the generated output is
submitted and built - so what is reviewed is the description, not the volume
that comes out of it.

## Building

The build targets native Windows on x64 through the LLVM-MinGW UCRT
toolchain, which is the one supported configuration. You need CMake 3.20 or
newer, Ninja, Python 3, and an LLVM-MinGW SDK whose paths match
`CMakePresets.json` - override them in a local `CMakeUserPresets.json` if they
do not.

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

- The BUCHAR syntax reference:
  [`docs/languages/buchar/overview/buchar_ai_guide.md`](docs/languages/buchar/overview/buchar_ai_guide.md).
  It is self-contained and snippet-first, and every snippet in it is a live
  test case.
- [`examples/`](examples/) holds complete programs, each stating in its header
  what it computes and closing with its expected output.
- [`docs/readme.md`](docs/readme.md) is the documentation map: the CLI pages,
  the architecture references, and the how-to guides.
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

Code contributions are accepted selectively, for substantial work, and need a
signed agreement first. [`CONTRIBUTING.md`](CONTRIBUTING.md) says what the
project is looking for, and explains in full why the agreement is asked for -
including the undertaking it carries in return, that every contribution stays
available to the public under an OSI-approved open-source licence.

## Authorship

Copyright (c) 2025-2026 Pavel Mokrý. This project was developed by its human
maintainer with assistance from AI coding tools. All accepted code is reviewed,
tested, integrated, and maintained by the maintainer.
[`AI_USAGE.md`](AI_USAGE.md) is the policy, and explains how to read the tool
attributions in the commit history.

That is a description of the record rather than a posture. The review
discipline is checked in at the repository root as
[`AGENTS.md`](AGENTS.md), each architectural decision was written down before
it was implemented, and every completed phase left a dated log under
[`docs/references/development/logs/`](docs/references/development/logs/) saying
what was built and why.
