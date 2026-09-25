<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR performance guide

Start with a representative input, compile with `-O 2`, and measure the whole
operation several times. Change one compiler or algorithm choice at a time.
The best optimization flag cannot rescue an avoidable allocation inside the
dominant loop.

## Optimization levels

| Level | Use |
| --- | --- |
| `-O 0` | Fast compilation and the most direct generated code while diagnosing a problem |
| `-O 1` | Light optimization with modest compile cost |
| `-O 2` | Normal numerical programs; the default balance |
| `-O 3` | Hot arithmetic kernels after measurement shows a benefit |

Optimization levels do not change runtime ownership. A program still has one
runtime module, while optimized program and unit modules receive inlinable
copies of the runtime bodies they call.

## Link-time optimization

Use `--lto` only with `--emit exe`. ThinLTO is the first experiment: it permits
cross-module inlining without the peak memory cost of full LTO. Try
`--lto=full` only after ThinLTO is measured, because a longer link does not
guarantee a faster numerical kernel.

LTO matters most when small functions cross module boundaries. It matters less
when time is dominated by a large solver kernel or file I/O.

## CPU selection

The normal executable baseline is portable across supported x86-64 machines.
A `--cpu native` option exists on the shared CLI this project is built with.
It targets instructions available on the build machine, which can be faster
there and fail to run on an older or different CPU. The `buchar` command does
not expose that switch, so its executables keep the portable baseline.

## Allocation and data layout

- Reuse vector and matrix destinations with `_into` operations.
- Assemble sparse storage once, then convert to the compute-oriented form.
- Reuse direct-solver analysis and factors across right-hand sides.
- Prefer dense contiguous collections for small regular problems and sparse
  matrices when zeros dominate.
- Keep reporting and file operations outside the measured kernel.

## Measurement loop

1. Select an input large enough to dominate startup and timer resolution.
2. Record correctness output as well as elapsed time.
3. Warm caches, then take several measurements and report the distribution.
4. Compare `-O 2`, `-O 3`, ThinLTO, and only then full LTO.
5. Recheck the answer and memory use after every change.

Use `now()` for elapsed seconds inside a program. Consume or print the result
of the measured computation so optimization cannot remove it. Use `cycles()`
only for tightly controlled comparisons; CPU frequency changes mean cycles are
not elapsed time.
