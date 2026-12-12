<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/LOWER-FIX-3 - `@` of anything but a variable is refused in semantics

**Commit:** `099e2b0e` (2026-11-08)

Semantics typed `@Name` as a pointer to the symbol's declared type whatever the
symbol was, and lowering takes only a variable's address. With a function, a
procedure, a constant, an enumeration value or a type name under `@`, a
comparison or an argument failed BIR verification (`call to '...' passes 0
argument(s)`) or `BIR->LLVM: missing SSA value`, and an assignment was refused
as `cannot assign 'pointer' to 'pointer'` or `... to 'function'`. Two forms
were worse than the entry said: `p := @K` of an integer constant and
`p := @TCount` of `type TCount = integer` matched `p: ^integer`, compiled, and
crashed at `p^` (exit 139). Each such operand is now refused at its name,
saying what it is (SG1), as decided in DG-LOWER-FIX-3-A:

`cannot take the address of enumeration value 'red'; only a variable has an address`

The phase was widened to one more form of the same operand: a name bound to
nothing, `p := @nosuch`, was reported as `unknown identifier 'nosuch'` and then
again as `cannot assign 'pointer' to 'pointer'`. It is now reported once.

## How

- **`impl_sem_resolve_address_of_type`**, the shared operation that types
  `AddressOfASTNode`, admits only a `Variable` or `Parameter` symbol. Any other
  is reported and the node typed `error`, so no assignment, comparison or
  argument check reports it a second time.
- **A name bound to nothing is typed `error` as well**, and left to PASCALLI's
  unknown-identifier check, which reports every such operand: the name under
  `@` carries no role, so no exclusion skips it. Built-ins, `maxint` included,
  are not scope symbols and are reported there too. It was typed a pointer to
  `error`, which a comparison or an argument already admitted, so only the
  assignment's second diagnostic goes; nothing newly passes.
- **The diagnostic sits on the name, not the `@` node.** The
  `AddressOfASTNode` carries the position the parser reached after reducing
  it, which for `p := @Twice` at the end of a body is the following `end`.
- **`symbol_noun`**, file-local in `sem_ops.cpp`, names the symbol kind. An
  enumeration value and a constant are both `Constant` symbols; the value is
  the one whose ordinal names it in its own enumeration type, so
  `const C = green` stays a constant. The wording uses only core vocabulary
  (LA1); BUCHAR and BUBAS do not use this operation.
- A parameter is a variable: `@v` of a value parameter reaches the routine's
  copy and of a `var` parameter the caller's variable, in both modes, as it
  did before. A function's name in its own body is refused too, as the gate
  decides for every routine.

## Files changed

- `src/compiler/sem/ops/sem_ops.cpp`: the refusal and `symbol_noun`.
- Two new PASCALLI compile cases. `address_of_non_variable_error` refuses a
  function with and without parameters, a procedure, a constant, an
  enumeration value and a type name, each in an assignment, a comparison and
  an argument, then a routine variable's assignment, a constant of an
  enumeration type, a label, a function's name in its own body, an unknown
  name in all three positions and a built-in's name: 26 diagnostics, one per
  operand. `address_of_parameter`, with `--deep`
  goldens, writes through the address of a value and of a `var` parameter.
- `docs/todo.md`: the entry removed.

## Generated files regenerated

- `bucle gen` for all three languages with the rebuilt Stable compiler before
  the first Dev build. No canonical JSON changed, so nothing was submitted.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- Every form reproduced on the unchanged Stable compiler at `-O 0`, and
  `address_of_non_variable_error` fails there.
- Dev and Stable builds: passed, warning-free.
- `--strategy parity --deep` on Dev and on Stable: PASCALLI compile 347
  passed, PASCALLI frontend 87 passed.
- Dev, `--strategy parity`: BUBAS frontend 32, BUBAS compile 150, BUCHAR
  frontend 203, BUCHAR compile 1827. No failure, and no existing golden moved.
- `test.py diagnose --build dev`: all six suites and regeneration idempotence
  passed. `test.py idempotence --language pascalli --build dev`: OK.
- `check_examples.py --build dev --filter pascalli`: 5 examples compiled and
  ran.

## Remaining risk

- **An unbound operand relies on the language's unknown-identifier check.**
  The shared operation reports nothing for it. A language using this operation
  without such a check, or a future grammar role on the operand that the
  check skips, would leave `@name` typed `error` and unreported.
- **The `built-in routine` noun is unexercised.** PASCALLI's built-ins are not
  scope symbols, so `@abs` is an unknown identifier.
- **The `AddressOfASTNode` position is still the parser's end position.** Only
  this diagnostic moved to the name; any other diagnostic placed on the node
  keeps the late column.
