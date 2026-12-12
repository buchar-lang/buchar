<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-95 - Filesystem, environment and table input for programs that write runs

Specification for one open phase. Queue entry: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Kind:** feature-implementation. Owed: the BUCHAR feature-catalogue entries for
every operation it adds and for the `exists` and text-table entries it changes.

**Origin.** A downstream project (`buchar-feedback`, reports
`2026-11-13-pump-probe-exists-directory-false`,
`-missing-filesystem-builtins`, and item 4 of `-usability-observations`)
writes its results as a run: a folder written as `<run-id>.partial/`, renamed
to `<run-id>/` when complete, with a manifest holding the date and the SHA-256
of its inputs and outputs, reading `;`-separated exports with `%` headers. Every
step below is reached today through `run_process` of `cmd.exe`, `certutil.exe`
and `powershell.exe` with absolute `C:\Windows\System32` paths, which makes the
programs Windows-only. Each reproduces at `cdbc504ff` (Stable build).

## What is missing or wrong

| # | Need | Today |
| --- | --- | --- |
| 1 | `exists(".")` is true for a directory | `false`: `bucle_file_exists` is an open-for-read probe, deliberately (comment in `bucle_io_rt.c`), which the reference does not say |
| 2 | test whether a path is a directory | none; `open(dir, "read")` answering `io_permission` is the workaround |
| 3 | create a directory, with its parents | none (`B0063 unknown identifier`) |
| 4 | rename or move a file or directory - the atomic finish of a run | none |
| 5 | list a directory's entries | none |
| 6 | a file's SHA-256, or a digest over a byte buffer | none |
| 7 | the local calendar date and time | `unix_ms()` is UTC milliseconds; no time-zone offset |
| 8 | read an environment variable | none; a program cannot read `BUCLE_MODULE_PATH` or `PATH` |
| 9 | `textreader(path, ";")` / `loadtxt` with any single-character delimiter | `B0084 unknown delimiter ';'` - the accepted set is `"whitespace"`, `"csv"`, `"tsv"` (`buchar_text_delimiter_ordinal` in `json_hooks.cpp`) |
| 10 | comment lines other than `#` skipped (`%` for COMSOL exports) | only `#` (`bucle_text_rt.c`) |

`docs/languages/buchar/user/current_limits.md` states none of these as absent;
the phase corrects that for whatever it leaves out.

## Shape of the work

- **Mechanism is BUCLE's, surface is BUCHAR's.** Items 1-8 are operating-system
  doors. Following DG-1-18-I (the file handle is a BUCLE fragment), the doors
  are `bucle_*` symbols in `bucle_io_rt.c` over new platform doors in
  `bucle_rt_platform.h` (class A), so PASCALLI and BUBAS could adopt them; only
  BUCHAR gains a surface in this phase. Each new CRT or Win32 call widens the
  fragment audit's surface (`tests/runtime/check_runtime_fragments.py`) and is
  named there.
- **Status, not abort.** Every operation that can fail answers an `io_status`
  like `remove` does, and the unused-result rule applies to it.
- **Strings cross the boundary as UTF-8**, converted to UTF-16 at the Win32
  door. `open` did not: it called narrow `fopen` (DG-1-95-E). A directory listing returns a `list[string]`
  and its ownership follows the ARC contract.
- **Items 9-10** extend the delimiter literal check in `json_hooks.cpp` (class
  H) and the text fragment's line classifier (class I). The delimiter stays a
  compile-time literal (DG-1-18-H1).
- Builtin addition sites (sem JSON, kind, validator, lowering JSON, runtime
  declaration, ABI baseline re-harvest) apply to each new name.

## Gates

Resolved on 2026-11-13, each to its recommended option. The records are in
`docs/decisions/runtime.md` (A, C, E) and `docs/languages/buchar/decisions.md`
(B, D); the surface table is DG-1-95-B's.

- **DG-1-95-A** - `exists` answers whether the path exists, of any kind.
- **DG-1-95-B** - all of items 2-8: `isdir`, `isfile`, `mkdir`, `mkpath`,
  `rename`, `listdir`, `sha256`, `sha256_file`, `local_time`, `getenv`.
- **DG-1-95-C** - SHA-256 is an in-house C fragment; class B is not entered.
- **DG-1-95-D** - any single printable ASCII delimiter character, plus a
  comment-prefix argument on the readers.
- **DG-1-95-E** - opened by this phase: every path door, the existing file
  doors included, converts UTF-8 to UTF-16 and calls the wide entry point.

## Validation owed

Cases per operation, success and each `io_status` failure, heap-balanced, at
`-O 0` and `-O 2`, under `parity`; the runtime-fragment checks and
`check_program_target.py`; the ABI baseline re-harvested; a class-A change owes
the complete suites of all three languages (its package runs them). Cases that
create files and directories write only under the harness's own output folder.

## Not in scope

A path-manipulation library (join, basename, extension) - a library phase if
wanted. Process environment *writing*. File watching.
