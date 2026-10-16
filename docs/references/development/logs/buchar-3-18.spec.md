<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-18 - an `expr` listing crashes the compiler, and two folding defects

Specification for one open phase. Queue entry: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

Recorded 2026-10-16. Found by `DOCS/WEB-15` while writing the error pages of
the symbolic codes; every reproduction below was re-run against the Dev build
of that branch. No page claims any of this behaviour, and no case reaches it.

## Defects

1. **A stack overflow with no diagnostic.** The compiler exits `0xC00000FD`
   and prints nothing:

   ```buchar
   expr samples = @table[i = 0..799](i * 2.);
   let rows: int = @length(samples);
   print(rows);
   ```

   700 elements compile; 800 crash. The same `@table` written inline,
   `@length(@table[i = 0..2999](i * 2.))`, compiles at 3000, so the depth
   grows with a listing *bound to an `expr`* and then used - its expansion or
   its simplification recurses once per element. The 4096-element limit of
   B0098 is never reached, and a reader who follows the B0098 page's repair
   with about 1000 rows still crashes the compiler. This is the release-
   relevant item: a crash is the one outcome a compiler may not have.
2. **`@init` does not fold `pi`.** `@init[length = 1., g = 9.81](2.*pi*sqrt(length/g))`
   is refused with B0106, "'0.638550856814101 * pi' still requires evaluation",
   although every free symbol is bound. `pi` stays exact through the fold and
   is never evaluated, so no expression containing it can initialize a value.
3. **A wrong, uncoded message for a numeric call of an `expr`.**

   ```buchar
   expr phase(t, period) = t - period * floor(t / period);
   let value: float = phase(7.5, 2.);
   ```

   reports, without a code, "'period' has a type that cannot be given
   program-lifetime storage (a borrowed view/ref descriptor ...)". The body
   is valid: read through `@text` it renders, and nothing in it is a view or
   a reference.

## Work

- Find the recursion in item 1 and make it iterative, or bound it with a
  positioned diagnostic below the depth that overflows; the 4096 limit is the
  contract, so the first is the fix and the second only a backstop. A case
  at the limit's order of magnitude (several thousand elements bound to an
  `expr`) pins it.
- Make `@init` evaluate a constant to its value once every symbol is bound;
  `@simplify` and `@text` keep `pi` exact as they do now.
- Item 3: find why a formal reaches the program-lifetime storage check, and
  make the call compile with the value `@text` shows.
- Each item gets a compile-pass case with a run golden, under parity. Item 2
  and 3 may change what an existing golden folds; any such golden is a
  finding to report, not one to refresh silently.

## Constraints

- Symbolic operators run at `symbolic-eliminate`, before ordinary semantics;
  read the *Symbolic VM* route of the session router first.
- `BUCHAR/8-3` rewords messages in `symbolic_pass.cpp`; the two phases share
  that file, so they run in one column or in different packages.
- No class: the symbolic sources are in no exclusion class. If the fix
  reaches `json_hooks.cpp`, the phase takes class H.
