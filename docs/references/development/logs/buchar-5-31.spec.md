<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-31 - a resource crosses a module boundary

Specification for one open phase. Queue entry: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: open, ungated.** The shape of the fix is a choice, and S1 states it
as one, but nothing here needs a decision gate: S0 is a correctness floor with
no alternative worth arguing for.

## What is asked

A `TypeKind::Resource` field in a record that crosses a module boundary must
either work or be refused. Today it does neither: it is accepted and then
miscompiles.

`file`, `listener`, `connection`, `binwriter`, `binreader`, `textwriter` and
`textreader` are all one kind, so this reaches any BUCHAR module that exposes a
record with an open handle in it - not only the plotting tree that found it.

## What happens now

Two shapes, two outcomes:

- A **bare** resource as a module parameter or return is **correctly refused**:
  *"has a parameter or return type that cannot yet cross a module boundary"*.
- A record **containing** one is **accepted and then miscompiles**.

Measured on the Dev tree (`BUCHAR/7-15`, 2026-09-25):

| Probe | Result |
| --- | --- |
| `h.sock.port` on an imported record | `BIR->LLVM: missing SSA value %19`, prints a garbage pointer instead of `true` |
| the same, under `--heaptrc` | `allocs=3 frees=2 live=1` - the handle leaks |
| `g.handle.status` with a `file` field | `cannot compare enum types '<unknown>' and 'io_status'` - the field's type is gone |

The same record built and used **inside one file** is clean, and so is a
same-file function returning it. Only the module boundary breaks it.

## Why

`is_composite_type_spec` in
`languages/buchar/sem/src/module_resolution_pass.cpp` inspects the **signature's
type spec**. A bare `listener` is a non-builtin `PrimitiveTypeASTNode` that
resolves to an `Error` placeholder, so it is flagged and refused. A record
passes, because records have crossed since `5-11b` - and nothing walks its
**fields**, so a `Resource` field materialises with no descriptor in the
importing context.

`Type::name` is the whole of what distinguishes `file` from `listener`
(`BUCHAR/1-18A`, per `DG-1-18-A`): core learns one kind rather than five
library types, and the language interns its own handle types by name. A context
that never interned the name therefore has nothing to resolve the field
against.

**This is the third instance of one pattern.** `BUCHAR/1-39`'s log records that
`1-18A` added `Resource` to `isArcOwning` and to the RELEASE side, and that
"every list of kinds that TAKES ownership was left as it was". That phase found
and fixed two - assignment, and declaration from a borrowed lvalue. This is a
third, in a file it never touched. Whoever takes this phase should read
`1-39`'s log first and consider auditing the remaining kind lists rather than
only this one.

## Stages

- **S0 - refuse instead of miscompile.** Walk record fields in the boundary
  guard; a `Resource` field is flagged and reported with the existing
  diagnostic. This is the floor: it needs no consumer, converts silent
  corruption into a message, and is worth landing even if S1 never is.
- **S1 - materialise the descriptor.** Intern the resource type by name in the
  importing context so the field resolves and the record genuinely crosses.
  This is what `BUCHAR/7-17` needs in order to hold a `server` record at all.
- **S2 - cases.** One per shape, because the defect was invisible to every
  existing lane.

**S0 and S1 are separable and S0 is the deliverable.** If S1 proves larger than
it looks - the importing context owning its own `Type` instances is the reason
`5-11` staged this work at all - close the phase on S0 and open a successor,
rather than carrying a half-materialised descriptor.

## Cases owed

Both are compile cases, and both fail today:

1. A module exporting a record with a `file` field, built by the importer and
   used - the shape that currently loses the field's type.
2. The same with a socket handle, returned across the boundary - the shape that
   currently emits `missing SSA value` and leaks.

Under S0 each is an expected-error case naming the diagnostic. Under S1 each
becomes a passing case that also asserts heap balance, since the leak is half
of what is wrong.

## Validation

```powershell
cmake --build --preset build-llvm-mingw-release-dev
python tests/harness/test.py run buchar compile --strategy parity --build dev
```

The full compile suite is required rather than a filter: the guard this changes
is on the path of every `import`, and `5-11`'s allowlist work is what the
existing cross-module cases cover. Run `--heaptrc` from a shell on the new
cases rather than trusting the harness, which cannot see a teardown fault.

## What this unblocks

`BUCHAR/7-17` - the served plot. A BUCHAR library module cannot hold or receive
a socket handle until S1 lands, so `io.plot.serve` cannot exist in any shape:
a bare handle as a parameter is refused, and a `server` record carrying one
miscompiles. That phase is blocked on this one and states so.
