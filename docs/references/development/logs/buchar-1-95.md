<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-95 - filesystem, environment and table input for programs that write runs

**Commit:** `c88d584f` (2026-11-14)

**Kind:** feature-implementation

**Features:** buchar:files-and-raw-bytes.files-without-a-handle, buchar:files-and-raw-bytes.folders-listing-and-renaming, buchar:files-and-raw-bytes.digests-local-time-and-the-environment, buchar:saving-numbers-as-text.savetxt-and-loadtxt

A downstream project wrote its runs - a folder made as `<id>.partial`, renamed
when complete, with a manifest of dates and SHA-256 digests - through
`cmd.exe`, `certutil.exe` and `powershell.exe`, and read `;`-separated COMSOL
exports with `%` headers by hand. BUCHAR now does all of it itself. Gates
DG-1-95-A..E were resolved on 2026-11-13, each to its recommended option; the
records are in `docs/decisions/runtime.md` (A, C, E) and
`docs/languages/buchar/decisions.md` (B, D). The specification is beside this
log as `buchar-1-95.spec.md`.

- **`exists` (DG-1-95-A).** One attribute query, `GetFileAttributesW`, so a
  directory answers true and a file that exists but cannot be read still
  exists. The same query answers the new `isdir` and `isfile`.
- **The surface (DG-1-95-B).** `isdir`, `isfile`, `mkdir` (one level, strict),
  `mkpath` (parents, success when present), `rename` (one volume, never
  replaces), `listdir(path, ref names)` (byte order, `.` and `..` left out,
  empty on failure), `sha256`, `sha256_file(path, ref hex)`, `local_time()`
  (ISO 8601 with milliseconds and offset) and `getenv` (`""` when unset). The
  mechanism is BUCLE's: `bucle_*` symbols in `bucle_io_rt.c`,
  `bucle_time_rt.c` and `bucle_args_rt.c` over new kernel32 doors in
  `bucle_rt_platform.h`; ten `BuiltinKind`s carry the names, and BUCHAR types
  and lowers them beside `exists`. The listing appends through
  `buchar_list_append`, passed as a callback, so BUCLE learns no list layout.
  The two calls that write a caller's value take `ref`, as `loadtxt` does.
- **SHA-256 (DG-1-95-C).** A new BUCLE fragment, `bucle_digest_rt.c`, written
  from FIPS 180-4 and pinned by its test vectors; no link library is added.
- **Tables (DG-1-95-D).** A delimiter may be one printable character beside
  the three words, folded to its byte and read by the `csv` rules; `","` is
  `csv`. A letter, a digit, a space, a quote, `+`, `-` and `.` are refused
  with B0084. `loadtxt` and `textreader` take a comment-prefix literal, one to
  eight characters, `#` when omitted, and refuse one that would hide a data
  row. The text fragment refuses a delimiter it was never folded to.
- **Paths (DG-1-95-E, opened by this phase).** `open` called the narrow
  `fopen`, so a non-ASCII path was read through the active code page: UTF-8 in
  `bucle.exe`, which carries the manifest, and the system code page in a built
  program. Measured on the Stable build before the change, `bucle run` wrote
  `výsledek.txt` and the executable wrote `vÃ½sledek.txt`. Every path door now
  converts UTF-8 to UTF-16 once and calls the wide entry point (`_wfopen`,
  `_wremove` and the new kernel32 doors), so both domains name the same file.
  The conversion is into a 1024-unit stack buffer: neither executable is
  `longPathAware`, so the platform refuses past `MAX_PATH` anyway, and a path
  that does not fit, or is not well-formed UTF-8, is `io_invalid`.

## Files changed

- Runtime: new `src/compiler/backend/runtime/fragments/bucle_digest_rt.c`;
  `bucle_rt_platform.h` (wide file doors, the directory, listing and
  environment block, the calendar door), `bucle_io_rt.c`, `bucle_text_rt.c`,
  `bucle_time_rt.c`, `bucle_args_rt.c`; `runtime_fragment.cpp` (the digest
  fragment and every new `provides` name); `bucle_abi.json` (ten functions, the
  `digest` domain, the `comment` parameter of `text_load` and
  `text_reader_open`); `CMakeLists.txt` (the fragment declaration).
- Core: `include/bucle/compiler/sem/builtin.hpp` (ten `BuiltinKind`s, appended),
  `src/compiler/sem/helpers.cpp` (their names).
- BUCHAR: `languages/buchar/sem/buchar_sem.json` (ten builtins),
  `languages/buchar/sem/src/json_hooks.cpp` (typing, the `ref` rule, the
  character delimiter and the comment prefix), `languages/buchar/sem/src/package.cpp`
  (submitted), `languages/buchar/lowering/src/lower_ops.cpp` (the lowering).
- Tests: new compile cases `t1427`-`t1433`; new guide cases `ai268`-`ai270`;
  `t980_text_surface_errors` moves its two reader arity probes one argument
  out, because the readers accept one more, and its golden carries the two
  reworded delimiter messages; `tests/runtime/check_runtime_fragments.py`
  (`_wfopen` and `_wremove` replace `fopen` and `remove`; nine kernel32 names);
  `tests/runtime/runtime_abi_baseline.json` (re-harvested; the diff is the ten
  new symbols and the two reader signatures, nothing else);
  `tests/runtime/program_instruction_baseline.json` (ten mnemonics).
- Documentation: the guide master and guide, the feature catalogue and status
  page, `reference/builtins.md`, the B0084 master and page, one sentence of
  `reference/plotting.md` that said BUCHAR had no `rename`, the two decision
  homes, and `docs/todo.md`.

## Generated files regenerated

`bucle gen` for all three languages, twice: once with the build that predated
the branch and once with the fresh Dev build, with byte-identical
`out/generated`. `bucle submit --language buchar --what all` promoted 66
indexed records, of which only `languages/buchar/sem/src/package.cpp` changed.
`render_snippet_docs.py` regenerated the guide, the status page and B0084.

## Validated

- Dev and Stable presets build with no warning. Before the change, the BUCHAR
  compile suite under `parity` was 1860 passed, 0 failed.
- All six suites under `parity` (`test.py diagnose`): PASCALLI frontend 92,
  PASCALLI compile 376, BUBAS frontend 32, BUBAS compile 150, BUCHAR frontend
  206, BUCHAR compile 1867 passed, 0 failed in each; regeneration idempotence
  and the Dev/Stable equivalence of all 193 indexed files pass.
- The new cases and t895, t980 under `parity` in the `exe` and `jit` lanes, all
  passing; t1432 is a visible SKIP under the JIT, being `exe_only` (its
  fixtures are read by a relative path). The six success cases are
  heap-balanced at `-O 2` by the harness and at `-O 0` by hand, hardcoded and
  dynamic, with output identical to their goldens.
- `sha256` agrees with the FIPS 180-4 vectors and with Python's `hashlib` on a
  200-byte message and on a file; `local_time` agrees with Python's local
  ISO time.
- A non-ASCII directory and file (`Měření/výsledek.txt`) are made, written,
  listed and read back under the same name by `bucle run` and by an
  executable.
- `check_runtime_fragments.py` (81 of 81 externals resolve under the JIT),
  `check_vocabulary_agreement.py`, `check_runtime_abi.py` (619 described
  symbols against the 615-symbol baseline), `check_runtime_ownership.py`.
- `check_program_target.py` first failed on eight mnemonics outside the pinned
  vocabulary. Each was traced: `cmovbel` to t1429's sort comparison, `rorxl`
  to t1430's SHA-256 rotations, and the six vector forms to t1431's
  `local_time` digit formatting. All are within x86-64-v3, and no EVEX
  encoding is emitted. Re-recorded with `--write-baseline`, which unions the
  default and both LTO builds; that adds ten names, and the two not in the
  first report, `vpextrw` and `vpmaxub`, were traced to t1431 under LTO. The
  audit then passes.
- `render_snippet_docs.py --check`, `validate_agent_docs.py`,
  `decision_routes.py --check`, `git diff --check`.

## Remaining risk

- Not exercised by a case: a file that exists but cannot be read (DG-1-95-A
  answers true for it), a rename across volumes (`io_invalid`), and the
  `io_full` and `io_device` arms of the new calls. The harness has no
  portable way to make a locked file or a second volume.
- DG-1-95-E changes what an existing executable's non-ASCII path names: a file
  an older build wrote under a code-page-mangled name is not found by a new
  build. `bucle run` behaviour is unchanged.
- A path longer than 1023 UTF-16 units is refused with `io_invalid`. The
  platform refuses past `MAX_PATH` without a `longPathAware` manifest, so no
  path it would accept is refused.
- Deviations from the specification: `listdir` and `sha256_file` take `ref`
  for the value they write, which is `loadtxt`'s rule; a one-character
  delimiter refuses every letter, not only `e` and `E`; DG-1-95-E was opened by
  this phase; and the phase wrote class L
  (`languages/buchar/lowering/src/lower_ops.cpp`), which its queue entry did
  not name, so it shared L with `BUCLE/VARIANT-1` and `BUCHAR/1-96`.
- `tests/runtime/program_instruction_baseline.json` gains ten mnemonics, all
  traced to this phase's cases.
