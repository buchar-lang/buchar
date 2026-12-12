<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-20 - a linear-algebra operator result is a statement temporary

**Commit:** `585e2daf` (2026-08-25)

`buchar_lower_linalg_binary` allocates its result and never registered it with
`noteArcTemp`, which every collection constructor in the same file does. A bound
result balances because the binding takes the +1; an unbound one had no owner and
no statement-boundary release - as an operand in `(a + b) + b`, as a subscript
base in `print((a + b)[0,0])`, and anywhere else an unbound collection value is
consumed. Four blocks for a `sparsematrix`, three for a dense `matrix`, per
occurrence: `t817_sparse_expression_chain` held 1624 blocks of 3258 at exit.

The survey was the work, and it ran wider than the phase text named. Seventeen
sites publish a result across `buchar_lower_linalg_binary` and
`buchar_lower_linalg_call`, and the CALL form leaked too - `outer`, `transpose`
and `hadamard` allocate through the same helper, which is what
`t666_outer_precedence` was recording.

## Registered at the dispatch, not at the seventeen assignments

Both producers are claimed by one `if` in their caller, so the registration sits
there - two sites - gated on the node's resolved type being ARC-owning. The gate
is what makes it exact rather than approximate: the reduction arms (`dot`,
`norm`, `sum`, `minimum`, `maximum`, and the rank-1 x rank-1 inner product, which
reads its scalar back out of a one-element result) publish a loaded scalar, and
the `_into` family publishes no value at all.

All seventeen were checked individually and every ARC-typed one is owned -
`buchar_linalg_alloc_result`, `buchar_sparsematrix_adopt` reached through
`buchar_linalg_sparse_kernel`, or `buchar_sparsematrix_clone` for the scale and
divide arms. None returns an operand unchanged, so none is borrowed.

Registering at the dispatch rather than at each assignment is a deliberate choice
about a defect that IS a missing registration: a future arm inherits it instead
of repeating the omission. The `_into` destinations stay out for the same reason
the allocation helper is not the registration point - they allocate too, and they
are owned by their caller.

## Validated

BUCHAR compile 838/838 parity (832 pre-existing plus six new), BUCHAR frontend
2/2, PASCALLI compile 101/101, PASCALLI frontend 36/36, BUBAS compile 17/17,
BUBAS frontend 15/15, harness self-tests 20/20. Implemented and validated
together with `BUCHAR/1-21` below, on one branch, as one survey of one file.

**Files changed.** `languages/buchar/lowering/src/lower_ops.cpp`, two new cases
(`t852_linalg_unbound_result`, `t853_sparse_unbound_result`), two new
`expect_heap_balance` markers on fixed cases (`t817_sparse_expression_chain`,
`t666_outer_precedence`).

**Generated files regenerated.** None. No canonical JSON, grammar, or generator
input changed, so nothing under `out/generated/` is affected.

**Remaining risk.** The `return <expr>` temporary drain recorded in the residue
section of `BUCHAR/1-21` below, which the two phases share.
