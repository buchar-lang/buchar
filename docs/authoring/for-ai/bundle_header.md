<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# The BUCHAR reference, for an AI agent

Generated for BUCHAR {{VERSION}}. Do not edit: this file is
rebuilt from the documentation at each release, and an edit here is lost.

**What this is.** The BUCHAR language documentation as one document, ordered
for a reader who already knows how to program and needs to know how *this*
language differs. Drop it into a project beside `buchar_ai_index.md`, which
names the lines of each section, and `AGENTS.md`. The pages on how the
compiler itself is built are left out: they describe the compiler, not the
language. The worked example programs, the benchmarks and the page of each
error code are in `buchar_ai_anthology.md`, a third file beside this one.

**What BUCHAR is.** A statically typed compiled language for scientific
computing. Physical dimensions are part of its type system, so adding metres
to seconds is a compile error rather than a wrong number. Symbolic work -
differentiation, series, solving - runs while the program compiles, and the
executable carries the resulting arithmetic rather than a symbolic engine.
It compiles through LLVM to a native executable that needs no runtime.

**How to read it.** The first section is the comparison with Python, MATLAB
and Fortran, because that is what carries existing knowledge across fastest.
The syntax guide follows. Then `current_limits` - what this release does not
do - which matters more than its length suggests: a language that reads like
Python invites constructs it does not have, and that section is the list.
The references follow, and the command reference closes the file. The
contents list below names every section in order, and `buchar_ai_index.md`
names the lines of each; a line starting with `#` inside a code block is a
BUCHAR comment, not a heading.

**Every snippet comes from a passing test.** The guide is generated from a
test corpus, and each snippet is taken from a case that passes, with its
expected output in a trailing comment. Most snippets are compiled and the rest
parsed; one whose trailing comment says `error:` is refused with that message.
A construct spelled as the guide spells it is a construct the compiler
accepts, though a short snippet may lean on a declaration it does not show.

**Licence.** Documentation is Apache-2.0 WITH LLVM-exception. The BUCHAR marks
are licensed separately; see `TRADEMARKS.md` in the installation. A program you
compile with BUCHAR carries no obligation from this project - the compiled
program notice beside the compiler states the position.
