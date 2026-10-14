<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR examples and benchmarks, for an AI agent

Generated for BUCHAR {{VERSION}}. Do not edit: this file is
rebuilt from the documentation at each release, and an edit here is lost.

**What this is.** The worked example programs and the benchmarks of the
BUCHAR documentation as one document. It is the companion of
`buchar-for-ai.md`, which carries the language itself: the comparison with
Python, the syntax guide, what this release does not do, the diagnostics and
the references. Read that file for how BUCHAR is written; come here for a
whole program that does something close to what you are about to write.

**What a section holds.** Each example section states what the program
demonstrates, then its complete source, then the console output it printed
when it was recorded. The example sections come first, grouped as the
installation groups them - basic programs, physics, mathematics, symbolic
computation, data, partial differential equations - and the benchmark
sections follow, each a BUCHAR program timed against the same algorithm in
other languages. The contents list below names every section in order; a
line starting with `#` inside a code block is a BUCHAR comment, not a
heading.

**How far to trust a program here.** Every example is checked to compile and
to run to completion. An example is a program rather than a test, so its
output is shown, not compared against an expectation: for what a construct is
guaranteed to do, `buchar-for-ai.md` is the authority.

**Licence.** Documentation is Apache-2.0 WITH LLVM-exception. The BUCHAR marks
are licensed separately; see `TRADEMARKS.md` in the installation.
