<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../starters/04_left_factoring.md","starter":"examples/bglab/04_left_factoring"} -->
# 04 Left factoring

Two grammars for one language of assignments and calls. In `conflict.bg` both
kinds of statement begin with a name, so one token cannot choose between them;
`factored.bg` reads the name once and chooses from what follows it.

## What it shows

- **An LL(1) conflict**: two alternatives whose FIRST sets overlap.
- **`predict!`**, which refuses the conflicting choice when the parser reaches
  it, instead of taking the first alternative and never reaching the second.
- **Left factoring**: the shared beginning moves out of the alternatives, and
  the choice moves to the token after it.
- **A tree that changes shape with the grammar**: in the factored grammar the
  name becomes a `Name` node first, and the statement that follows adopts it.

## The conflict

<!-- example-source {"file":"conflict.bg"} -->

<!-- example-source {"file":"input.txt"} -->

```text
bglab parse conflict.bg input.txt
```

<!-- example-console {"file":"results/conflict.parse.txt"} -->

The grammar report names the fork and the token both branches begin with:

<!-- example-console {"file":"results/conflict.sets.txt","from":"<statement> at"} -->

## The repair

<!-- example-source {"file":"factored.bg"} -->

```text
bglab parse factored.bg input.txt --flatten
```

<!-- example-console {"file":"results/factored.flat.txt"} -->

<!-- example-console {"file":"results/factored.sets.txt","from":"LL(1):"} -->

<!-- example-figure {"file":"results/factored.svg","caption":"The assignment and the call of the factored grammar"} -->

<!-- example-figure {"file":"results/factored.html","caption":"The same tree beside the program"} -->

## Things to try

- Remove `predict!` from `conflict.bg` and parse again: the grammar is
  accepted, and the call is refused at its `(`.
- Add a third statement that begins with a name, `x += 1;`, to the factored
  grammar.
