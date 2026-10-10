<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/PROF-2 - the sampling profiler passes its own stdin to the program

**Commit:** `46dd7e78` (2026-10-10)

`sample_profile.py` started the program with `STARTF_USESTDHANDLES` and set
only `hStdOutput` and `hStdError`. `hStdInput` was therefore null, and a
program that reads stdin saw no input. `start()` now duplicates the profiler's
own stdin handle with `DuplicateHandle` as an inheritable handle, passes it as
`hStdInput`, and closes the duplicate once the process has started. The handle
is duplicated rather than marked inheritable in place, so the profiler's own
handle table is left as it was. A profiler started with no stdin (a null or
invalid handle) gives its program none, the same as before. Redirecting the
profiler's input now feeds the program:
`sample_profile.py --build dev -- knucleotide.exe 1000000 1 < input.txt`. The
script's header says so and adds that line to its usage. It also notes that
PowerShell has no `<`, so that line runs from `cmd` or bash.

A profiler started with stdin closed (`<&-` in bash) used to end in `OSError:
[WinError 6]` before sampling. Python's `subprocess` raised it while starting
`llvm-nm`, because a child with no `stdin` argument inherits the parent's
stdin, and this one was invalid. `llvm-nm` and `llvm-objdump` now get
`stdin=subprocess.DEVNULL`. Neither reads stdin. `llvm-cxxfilt` already had a
pipe, because it is called with `input=`.

## Files changed

- `src/scripts/windows/profiling/sample_profile.py` - `start()` passes an
  inheritable duplicate of the profiler's stdin; `bind_windows()` binds
  `GetStdHandle`, `GetCurrentProcess` and `DuplicateHandle`; `exe_symbols`
  and `annotate` give `llvm-nm` and `llvm-objdump` `NUL` as stdin; the header
  describes stdin and gains a usage line.
- `docs/todo.md` - `OTHER/PROF-2` removed, with the then-empty
  `### Documentation and tooling maintenance` section, the wave-1 B cell and
  the bullet that scheduled it first in B.
- `docs/references/phases/buchar-benchmark.md` - the authoring constraint no
  longer says the profiler gives its program no stdin; it keeps the
  DLL-naming caution.
- `docs/references/development/logs/other-prof-2.md` - this log.

## Generated files regenerated

`out/docs/phase_index.md` by `generate_phase_index.py`. No compiler, generator
or language input changed.

## Validated

All runs used `local/tmp/benchmarks/knucleotide/{cpp,buchar}/knucleotide.exe
1000000 1` with `input/1000000.txt`.

- **Unfixed**, the script from `HEAD` run from a copy at the same depth under
  `local/tmp/`, with `< 1000000.txt`: both lanes ended in `error: no samples -
  the program exited before the first one`. The C++ lane alone takes 0.42 s on
  that input.
- **Fixed**, same redirection, with `--json`: exit 0 and all three tables on
  both lanes. C++: 753 samples over 0.70 s, mostly the `unordered_map`
  insertion, with `std::__stdinbuf<char>::__getchar` on a caller edge. BUCHAR:
  1945 samples over 1.89 s under `__bucle.src.5.tally`.
- **Pipe**, `cat 1000000.txt |` into the BUCHAR lane: 2210 samples, exit 0.
- **`< /dev/null`**: the program gets empty input and exits before the first
  sample, as it does when run without the profiler.
- **No stdin read**: Chudnovsky `buchar/pi.exe 100000 1` gives 944 samples,
  exit 0, `schoolbook` on top as before.
- **Closed stdin, `<&-`**: before the `DEVNULL` change, both the unfixed
  script and the stdin-forwarding script raised `OSError: [WinError 6]` in
  `exe_symbols`. After it, the knucleotide C++ lane reports `no samples`,
  because the program got no input and exited, as it does unprofiled.
  Chudnovsky with `--annotate schoolbook` gives 958 samples, exit 0, and the
  annotation, so `llvm-objdump` runs too.
- The redirected-file, pipe and `--annotate` runs were repeated after the
  `DEVNULL` change, with the same results.
- `py_compile`, `validate_agent_docs.py` and `git diff --check`: clean.

## Remaining risk

- **A console stdin is passed through as well.** A profiled program that reads
  stdin with nothing redirected now waits for keyboard input, as it would
  unprofiled; before, its reads failed at once.
