<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# `bucle licence` — State what is inside the compiler and its output

Print the licensing summary for the running compiler: what this executable
contains, what a program it builds contains, which of those carries an
obligation, and whether the notice files that discharge it are actually
present beside the executable.

Every binary this repository builds carries the command, with identical text.
`bucle licence`, `buchar licence`, `pascalli licence` and `bubas licence` are
one implementation (`src/cli/cmd/licence_command.cpp`), registered by the
fused CLI and by every generated cut CLI, so the statement cannot come to
differ between the binaries that make it.

---

## Usage

```bash
bucle licence
buchar licence
```

The command takes no options besides `--help`. Any other argument is an
error, because a licensing statement with a silently ignored argument is
worse than none.

---

## What it prints

Three statements and a presence table.

1. **This compiler** — `Apache-2.0 WITH LLVM-exception`, the holder, and
   where the editor-integration and mark licences differ.
2. **A program you compile with it** — that it carries no obligation from
   this project, why (the LLVM Exception waives Apache-2.0 sections 4(a),
   4(b) and 4(d) for code embedded by compiling, and waives the sections that
   conflict with the GPLv2), and the single mingw-w64 obligation that does
   apply, with the one file that discharges it.
3. **This executable, if you redistribute it** — that linking a library is
   not compiling, so the exception does not reach the compiler binary and
   Apache-2.0 section 4 applies to it in full.
4. **A presence table** over the thirteen files a distribution should carry,
   each marked `[ ok ]` or `[ -- ]`, resolved relative to the running
   executable rather than through an environment variable.

The table is the reason the command exists rather than a `README` section. A
summary that named files without saying whether they are there would be the
same silent no-op that `DG-LICENCE-G` removed from the build.

---

## Exit codes

| Code | Meaning |
| --- | --- |
| `0` | printed |
| `2` | an argument was given |

A missing notice file is reported in the table and does not change the exit
code: the command states what is there, and
`tests/runtime/check_license_notices.py` is what fails a build over it.

---

## See also

* [`../legal/compiler-output.md`](../legal/compiler-output.md) — the
  compiler-output policy and how its component list was established
* `NOTICE` — what a redistributed compiler binary contains
* `NOTICE-COMPILED-PROGRAM.txt` — the file a user copies into their own package
* `COPYRIGHT` — who holds what, and which licence governs which directory
