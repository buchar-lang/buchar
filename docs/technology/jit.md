<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Just-in-time compilation

`buchar run` compiles a program and runs it in memory, without writing an
executable. It is the same compiler as `buchar compile`, up to the point where
an executable would be written: the program goes through the same front end,
semantic analysis, BIR and LLVM optimisation. Then, instead of being written to
disk, the code goes to LLVM's ORC JIT.

```text
buchar run simulation.bu
buchar run -O 3 simulation.bu -- input.csv 100
```

## What happens in memory

The compiler starts one JIT session and adds every part of the program to
it:

- the program itself;
- each imported module, compiled separately as it is for an executable;
- the program's runtime module, which holds the only definition of every
  runtime function and of all runtime state.

That is the same set of modules an executable is linked from, so the JIT links
them in memory rather than on disk. The program's initialisation runs first,
then the program, and its exit status becomes the exit status of
`buchar run`.

With `--lto`, the modules are first merged into one, which is then optimised
as a whole, so the run sees the same whole program an `--lto` executable does.
In memory, `thin` and `full` behave the same.

No file is written along the way: nothing is cached on disk. A program can of
course still write files of its own.

## The same answers as an executable

A program run in memory should print what its executable prints. Four things
keep it that way:

- **The same optimiser.** The JIT uses the same LLVM optimisation pipeline as
  ahead-of-time compilation, at the same `-O` level, tuned for the same
  portable `x86-64-v3` baseline.
- **The same runtime.** The runtime is the one an executable links, and above
  `-O 0` each module carries inlinable copies of the runtime functions it
  calls, as it does on disk.
- **The same C library.** The program uses the Universal C Runtime, the C
  library built into Windows, exactly as an executable does, and its output
  goes to the same standard output as the compiler's own.
- **The same command line.** The arguments after `--` reach the program as its
  command line, with the source file's path in place of the executable's name.
  Standard input is the compiler's own.

One difference is deliberate. Final code generation targets the machine the
JIT runs on, because the program never leaves it. An executable is generated
for the portable baseline unless asked otherwise.

The compiler's test suite can run every compile test through the JIT instead
of through an executable, and holds it to the same expected output and exit
status. A few tests that depend on an executable on disk run only as
executables.

## Errors and crashes

A runtime error - a string index out of range, say - prints a
`runtime error:` message and ends the process with status 1, exactly as the
executable does. Because the program runs inside the compiler's process, that
also ends `buchar run`. A crash ends `buchar run` with the status the
executable would have given. A failure to set up the JIT itself is reported as
`JIT execution failed:` with the reason.

## Every BUCLE language runs this way

The JIT belongs to BUCLE, the compiler chassis BUCHAR is built on, not to
BUCHAR. PASCALLI and BUBAS, the two other languages on the chassis, run
programs in memory through the same code, and their `run` commands differ from
BUCHAR's only in the language they name.

## What is not claimed

No start-up time is quoted here, because none has been measured. The time
`buchar run` takes is the time to compile the whole program plus the time to
run it, and it grows with the program and the optimisation level.
