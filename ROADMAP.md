<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Roadmap

Where the project is and what it is working towards. No dates: this is one
maintainer's project, and a date would be a guess presented as a commitment.

This page changes when the project reaches a milestone, not when a feature
lands. Development moves faster than a hand-kept feature list can follow, so
the lists of what works are kept where the tests keep them - see
[Where the current state is](#where-the-current-state-is).

## Where the project is

**Pre-release.** Nothing here has been released as a binary yet. The first
milestone is a BUCHAR compiler release: a `buchar.exe` with its runtime,
standard library and documentation, installable on a Windows machine that has
no development toolchain on it. Work that does not serve that milestone is
deliberately not being scheduled; what is recorded for after it waits until a
release exists.

Two consequences are worth stating plainly. Until there is a release, the way
to use BUCHAR is to build it from this repository - see
[`README.md`](README.md). And until there is a release, nothing here is
promised to be stable: the language surface, the diagnostics and the file
formats can still change, and a change that improves the language will be
preferred to one that preserves an unreleased spelling.

## Where the current state is

- **What the language accepts.**
  [`docs/languages/buchar/overview/buchar_ai_guide.md`](docs/languages/buchar/overview/buchar_ai_guide.md)
  is the syntax reference. It is generated from the test corpus, and every
  snippet in it is a case with recorded expected output, so it cannot describe
  a feature that does not compile.
- **What the language is for.** Every program in [`examples/`](examples/) is
  required to compile and run by a checker of its own, and states in its header
  what it computes.
- **What changed, and why.** Every change leaves a dated log under
  [`docs/references/development/logs/`](docs/references/development/logs/)
  saying what it built and what it validated.
- **What is missing.** If something you need is absent or wrong, an issue is
  the way to say so.

## The other two languages

PASCALLI is a Pascal-shaped language and BUBAS a ZX-Spectrum-flavoured Tiny
BASIC. Both compile and run, and both exist to keep the shared infrastructure
general - a facility that only ever served BUCHAR would not be infrastructure.
Neither is a shipping product, and completing either as a language is not on
the release path.

## How the work is run

Every change lands on its own branch, against a written specification, and
leaves a dated log saying what it built and what it validated. Architectural
decisions are written down - the options, the trade-offs, the choice and the
reasons - before they are implemented, and the rejected options are kept. If
you want to know why something is the way it is, that record is the answer:
the [decision record](docs/decisions/readme.md) keeps the reasoning, and
[How this project is developed](docs/development_model.md) explains the rest.

Contribution is not open yet: the contribution terms are still being settled.
Until they are, an issue describing a defect or a question is welcome and a
pull request cannot be accepted.
