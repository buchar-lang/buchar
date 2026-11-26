<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Examples

Programs written to be read, run, and copied. They are not test cases: each one
computes something you can check against a reference, and none of them asserts
anything about its own output.

If you are looking for what the compiler is required to do, that lives in
`tests/<language>/cases/`, where every case carries a golden.

## The tree

```
examples/
  buchar/
    basic/        the language itself, in eight programs
    physics/      dimensions and units, in eight programs
    math/         numerical work, in five programs
    symbolic/     the compile-time symbolic VM, in eight programs
    data/         files in and out, in five programs
    pde/          finite-difference and finite-volume-element problems,
                  in thirteen programs
  pascalli/       five programs
  bubas/          five programs
```

Each example is one directory holding `main.<ext>` plus any module it needs.
Directories are named `<NN>_<snake_case>`, and the number is a reading order,
not a dependency: any example stands on its own.

Every file opens with a comment saying what it computes and what it
demonstrates, and closes with its expected output as a trailing comment - so
you can see what a program should print without running it, and nothing has to
be kept in step with a second file.

BUCHAR bundles are organised by the question a reader arrives with rather than
by which language feature they exercise. `basic` answers *how do I write BUCHAR
at all*; `physics` answers *why not write this in Python*, by putting the
dimension checker to work on calculations a reader has done before in a
language that could not check them; `math` answers *does the numerical work I
actually do fit in this language*, with root finding, quadrature, and dense,
iterative and direct linear solvers, each reporting a number checkable against
a closed form; `symbolic` answers *what can the compiler work out before the
program runs*, with differentiation, series, a replayed recurrence, equation
solving, integration and a coefficient table, none of which costs the finished
program anything - its last two programs are `math/01` and `math/02` rewritten
to derive with `@d` what those files write out by hand, and carry `_symbolic`
in their names to say so; `data` answers *how do I get values in and out of files*,
covering text tables, whole-value binary round trips, record streams and
row-at-a-time parsing, with every `io_status` checked rather than discarded;
and `pde` answers *can it do the numerical work I came here for*, by solving a
boundary-value problem with the discretisation derived while compiling - the
stencil from the Lagrange basis of its window, the Newton Jacobian from the
equation - so that neither program contains a stencil, a matrix row, or a
derivative anyone wrote.

Several `physics` examples quote, in their header comment, the diagnostic the
compiler produces when the calculation is written wrongly - a dropped square, a
mistyped exponent, a joule where a watt belongs. Each quoted message was
produced by making that exact change to that exact file. The example itself
compiles and runs: the refusal is described where it is relevant and proved in
`tests/buchar/cases/`, which is where a golden can state it.

## Running one

```powershell
$bucle = "out/build/llvm-mingw-release-dev-win/bin/Release/bucle.exe"
& $bucle run --language buchar examples/buchar/basic/01_hello/main.bu
```

Or build a native executable instead of running it in memory:

```powershell
& $bucle compile --language buchar --emit exe `
    --output-dir local/tmp/hello examples/buchar/basic/01_hello/main.bu
local/tmp/hello/main.exe
```

Run the compiler from the repository root, where the standard library is found
without options; from anywhere else, pass `-I <repo>/languages/buchar/stdlib`
(see [module search roots](../docs/cli/compile.md#module-search-roots)). An example that reads input carries a `stdin.txt` beside it
holding one set of answers, so it can also be run unattended.

## Keeping them honest

```powershell
python tests/examples/check_examples.py --build <dev|stable>
```

Every example must compile and must then run to a zero exit status. Nothing is
asserted about what it prints, so an author can improve the wording of a
message without an `update` step - but an example that stops compiling is a
failure, because a broken example teaches a reader the wrong thing about the
language and cannot be told apart, by reading it, from a language defect.

**There are no negative examples.** An example that fails on purpose reads
exactly like one that is simply broken. A diagnostic worth demonstrating is
demonstrated by a test case, where a golden says what the compiler must print.

## An example that waits for you

`examples/buchar/pde/11_fdm_evolution_served` serves a running solve to a
browser, so unlike every other example it has something to wait for. The
contract above is what shapes it rather than something it asks to be excused
from: every wait it makes is bounded, and the two long ones - pacing the run so
it can be watched, and holding the last frame once the arithmetic is done -
happen only after a first request has actually arrived. Run unattended it waits
one second for one, finds nobody, runs the solve at full speed and exits.

That second is the shortest wait a request can plausibly win, which is the
right default for the checker and too short for a person who still has to get
the URL into a browser. So the example takes `--wait`, which raises the wait to
thirty seconds, and says so on the console when it is running without it. The
flag changes only how long the program is prepared to wait: a run that is
watched behaves the same either way, because the pacing is switched on by the
arrival of a request rather than by the option that made room for it.

`--launch-browser` opens the page as well, and implies the long wait rather
than needing it beside - a browser started cold is what those thirty seconds
were chosen for. It is the corpus's one example of starting another program:
BUCHAR's `run` names a file and searches for nothing, so the example names the
command processor by its full path, probes for it, and lets `start` find the
browser. A machine that keeps Windows somewhere else is told so on the console
and runs anyway, with the URL it has already printed.

**`print` reaches a console immediately and a pipe only at exit.** The URL an
example prints therefore appears straight away in a terminal, which is where a
reader wants it, and not at all until the program finishes if its output is
redirected or piped. That costs the checker nothing, since it reads only the
exit status - but a reader who pipes this one into a file will find the URL
waiting for them after the run it was meant to open.

## Examples driven by a set of configurations

A solver is not demonstrated by one run, so an example may ship a `configs/`
directory: one settings file per thing it is meant to show, each a column of
numbers carrying its own explanation in `#` lines the reader of the file skips.
The checker runs the built executable once per config, from the example's own
directory:

```
main.exe configs/<name>.txt results/<name>.solution.txt
```

Both paths are relative, so nothing recorded names a machine. The program writes
the numeric solution; the checker writes what the program printed beside it as
`results/<name>.console.txt`, because a BUCHAR text file carries numbers only and
a program cannot put a header line in one it writes.

**`results/` is part of the example and is tracked.** A reader who wants to know
what the solver does under a stiff parameter should not have to build anything to
find out. That makes re-runnability a contract: the same build over the same
config must produce byte-identical files, or every checker run would dirty the
tree. The checker enforces the two things that would break it - the captured
console is normalised to LF, since a Windows executable prints CRLF while
`savetxt` writes LF, and each config is compared before and after its run, since
a settings file that cannot be parsed is rewritten with the program's defaults.

The no-argument run happens first and is unchanged, so the trailing `# Output:`
comment in an example is still the thing a reader can trust without running
anything. `examples/buchar/pde` is the corpus that uses this.

## Adding one

Create the directory, write the file, and run the checker - discovery is by
`main.<ext>`, so there is no list to register in, and a `configs/` directory is
picked up the same way. House style for BUCHAR source
is `docs/languages/buchar/buchar_style_contract.md`, and the syntax reference a
reader needs is `docs/languages/buchar/overview/buchar_ai_guide.md`.
