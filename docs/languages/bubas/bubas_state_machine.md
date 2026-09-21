<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS State-Machine Dispatch

How the BUBAS compiler turns a line-numbered BASIC program into native machine code
via LLVM, without any bytecode interpreter.

---

## The Problem: BASIC Control Flow

ZX Spectrum BASIC programs are sequences of numbered lines:

```basic
10 let n = 1
20 print n
30 goto 20
```

`GOTO 20` does not correspond to a structured loop or a function call — it is an
unconditional jump to an arbitrary line number, determined at runtime. `GOSUB / RETURN`
also jump to arbitrary line numbers and push a return address onto a runtime stack.
This makes it impossible to compile the program as straight-line code or as a tree of
structured control-flow nodes.

---

## The Solution: State-Machine Dispatch

The BUBAS compiler implements the classic **state-machine dispatch** (also called the
*Duff's device* or *threaded interpreter* pattern at the structured level):

```c
long long pc = FIRST_LINE;  // program counter — holds the current line number

while (true) {
    if (pc == 10) goto line10;
    if (pc == 20) goto line20;
    if (pc == 30) goto line30;
    return 0;            // fell off end of program

line10:  /* LET n = 1 */   pc = 20; continue;
line20:  /* PRINT n   */   pc = 30; continue;
line30:  /* GOTO 20   */   pc = 20; continue;
}
```

Every line number becomes a labeled block. Between lines, the program counter `pc` is
updated and execution returns to the dispatch header, which routes to the next block.
LLVM's optimizer then collapses the dispatch chain into a direct `switch` instruction.

---

## BIR / LLVM Structure

For a program with lines `L0, L1, …, Ln`, the compiler generates:

```
entry:
    %pc    = alloca i64           ; program counter
    %stack = alloca [256 x i64]   ; GOSUB return-address stack
    %sp    = alloca i64           ; stack pointer
    store i64 L0, %pc
    store i64 0,  %sp
    br sm_dispatch                ; hand off to dispatch loop

sm_dispatch:
    %pcval = load i64 %pc
    %cmp0  = icmp eq i64 %pcval, L0
    br %cmp0, sm_line_L0, sm_check_L1

sm_check_L1:
    %pcval2 = load i64 %pc
    %cmp1   = icmp eq i64 %pcval2, L1
    br %cmp1, sm_line_L1, sm_check_L2

    … (one check block per line) …

sm_done:
    ret i32 0

sm_line_L0:
    … statements from line L0 …
    store i64 L1, %pc             ; fall-through to next line
    br sm_dispatch

sm_line_L1:
    … statements from line L1 …
    store i64 L2, %pc
    br sm_dispatch

    …
```

LLVM's mem2reg pass promotes `%pc` from an alloca to an SSA value, and the backend
turns the comparison chain into a native `switch` — producing O(1) dispatch on any
modern processor.

---

## Key Implementation Phases

`lower_sm_program` (the P3 parametric op that handles `ProgramBlockASTNode`) runs in
nine phases:

| Phase | What happens |
| --- | --- |
| 1 | Scan LINES sequence → collect `(line_number, AST_node)` pairs |
| 2 | Ensure `main()` exists; record `entryBB` |
| 3 | Emit `%pc`, `%stack`, `%sp` allocas + initializers in `entry` |
| 4 | Pre-create all blocks: `sm_dispatch`, `sm_check_*`, `sm_done`, `sm_line_*` |
| 5 | Set `C.allocaBlock = entryBB` (deferred — see Dominator Fix below) |
| 6 | Fill `sm_dispatch` and each `sm_check_*` block with load + icmp + cond_br |
| 7 | Fill `sm_done` with `ret i32 0` |
| 8 | Fill each `sm_line_*` block: lower statements, add fall-through or ret |
| 9 | Position back at `entryBB`; emit `br sm_dispatch`; clear `allocaBlock` |

---

## GOTO

```
sm_line_30:
    store i64 20, %pc     ← GOTO 20
    br sm_dispatch
```

`lower_sm_goto` reads the `LineNumberASTNode`'s integer value, stores it to `%pc`,
and branches to `sm_dispatch`.

---

## GOSUB / RETURN

GOSUB pushes the **next line number** (the line after the GOSUB statement) onto the
runtime stack, stores the target into `%pc`, and dispatches.

```
; GOSUB 100 on line 20 (next line = 30):
    %sp0 = load i64 %sp
    %slot = gep [256 x i64] %stack, %sp0
    store i64 30, %slot       ← push return address
    store i64 1, %sp0-1+1
    store i64 100, %pc        ← jump to subroutine
    br sm_dispatch
```

RETURN pops the top of the stack into `%pc` and dispatches:

```
    %sp0  = load i64 %sp
    %sp1  = sub i64 %sp0, 1
    store i64 %sp1, %sp
    %slot = gep [256 x i64] %stack, %sp1
    %ret  = load i64 %slot
    store i64 %ret, %pc
    br sm_dispatch
```

The return address (`C.smNextLine`) is set by `lower_sm_program` before lowering each
line's statements, so both the hardcoded and dynamic paths see the correct value.

---

## The Dominator Fix

LLVM's SSA requires that every `alloca` dominates all of its uses. An alloca in
`sm_line_10` does **not** dominate `sm_line_20` because neither block is on every
path to the other (they are siblings in the CFG).

BUBAS variables are allocated lazily on first use (`ensureVarSlot` / `impl_load_f64_var`).
In the state-machine model the first use could be in any line block, which caused:

```
Instruction does not dominate all uses!
  %n = alloca double        ← emitted in sm_line_10
  %val = load double, ptr %n  ← used in sm_line_20  ← not dominated!
```

**Fix:** `C.allocaBlock` is a pointer to `entryBB` set at the start of phase 8.
Both `ensureVarSlot` (hardcoded path) and `impl_load_f64_var` (dynamic path) check
this pointer: if non-null they temporarily reposition the BIR builder to `entryBB`,
emit the alloca, and then restore the original position. Because all line blocks are
reachable only through `entry`, the alloca in `entry` dominates every use in every
line block.

The `br entry → sm_dispatch` is **deferred to phase 9** (after all line blocks have
been filled) so the entry block remains open for alloca insertion throughout phase 8.

---

## Dynamic vs Hardcoded Parity

Both pipelines go through identical paths:

| Artifact | Hardcoded | Dynamic |
| --- | --- | --- |
| `lower_sm_program` | `GeneratedLowerer::exec_ProgramBlockASTNode` → `impl_lower_sm_program` | `impl_lower_sm_program` op |
| `lower_sm_goto` | `GeneratedLowerer::exec_GotoStatementASTNode` → `impl_lower_sm_goto` | `impl_lower_sm_goto` op |
| `lower_sm_gosub` | `GeneratedLowerer::exec_GosubStatementASTNode` → `impl_lower_sm_gosub` | `impl_lower_sm_gosub` op |
| `lower_sm_return` | `GeneratedLowerer::exec_ReturnStatementASTNode` → `impl_lower_sm_return` | `impl_lower_sm_return` op |

Both read from and write to the same `bubas::lowering::Context` fields (`pcSlot`, `gosubStk`,
`gosubSp`, `smDispatch`, `smNextLine`, `allocaBlock`), so the generated BIR —
and therefore the LLVM IR, object code, and executable — is identical.

---

## What the Optimizer Does

The raw BIR comparison chain is O(N) per dispatch. After mem2reg + CFG simplification:

- `%pc` is converted from an alloca to SSA values threaded through PHI nodes at `sm_dispatch`.
- The chain of `icmp eq` + `cond_br` becomes a `switch` instruction.
- The resulting native code uses a jump table — O(1) dispatch, same as a C `switch`.

For programs with no GOTO (BIR-1/BIR-2 range), LLVM's dead-code elimination removes
the dispatch loop entirely and produces straight-line code.
