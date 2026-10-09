<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-50 - a quantity is declared only inside a `using` block

Specification of a closed phase. Log: `buchar-1-50.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: closed.** DG-1-50-A (in `design_visions_and_plans.md`) decided
the rule. Three phases carry it, in this order: `BUCHAR/7-21` moves the physics
examples' values into `using` blocks while that is still optional, this phase
enforces the rule, and `BUCHAR/2-2` rewords the refusals that remain. Semantics
only: nothing in lowering, BIR, or the backend changes.

## The rule

A quantity's unit comes from the `using <system>:` block it is declared in.
Outside one, a dimension name such as `length` has no system to resolve
against, so **every variable or constant whose type is a quantity, declared
outside a `using` block, is a source-located semantic error.** That holds at
program level, at a module's top level, and in a `def` body, for an annotated
declaration (`let`, `var`, a grouped declaration) and for an inferred one
(`let r := a / b;`) alike - including a quantity whose dimension cancels. The
rule is by location and type kind; it never asks which unit systems happen to be
declared.

A `def` parameter or return type is not a variable, and stays legal: a `def`
cannot be declared inside a `using` block, so a dimension-checked signature has
nowhere else to go.

The diagnostic names the binding and the remedy, and no unit system:

```text
error: 'd' is a quantity, and a quantity is defined only inside a
'using <system>:' block
```

Diagnostics stay ASCII. One error per offending binding, at its name.

## What this replaces

Today all of these compile, and the last one picks a unit silently:

```buchar
basedim SI = meter kilogram second;
dim length = meter;

let d: length = 2.5;            # program level
print(d);                       # 2.5 [meter]

def report() -> void:
    let e: length = 2.5;        # def body
    print(e);
::
```

```buchar
import physics.units.conv.cgs_si_conv;   # SI and CGS both declare `length`

var d: length = 250.;
print(d);                       # 250 [centimeter]
```

Reproductions: `local/playground/buchar/1-50/probes/` - `p1`, `p2`, `p2b`
(`-I languages/buchar/stdlib`), `p6`, `q2`.

## The return check must see into `using`

With the rule in force, a `def` that binds an intermediate quantity has to open
a `using` block in its body. The all-paths return check does not look inside
one, so this is refused today with *function 'work' declared to return ... must
return a value on all paths*:

```buchar
def work(f: quantity[kilogram*meter/second^2], s: quantity[meter])
        -> quantity[kilogram*meter^2/second^2]:
    using SI:
        let w := f * s;
        return w;
    ::
::
```

This phase makes a `using` block transparent to that check, as a statement
sequence is. Reproduction: `probes/q1`. The check runs in
`fixup_recursive_call_types` (`check_function_returns`).

## Implementation outline

1. The value-declaration typing hooks report the error when the declared or
   inferred type is a `PhysicalQuantity` and `activeDimSystemStack` is empty.
   A `def` body pushes no system, so a body binding outside a body-level `using`
   is caught by the same test.
2. `check_function_returns` treats a `UsingDeclASTNode` body as part of the
   enclosing statement sequence.
3. Both modes run these JSON hooks; a `sem::Context` field populated before
   `interpretSemanticPackage` must survive the interpreter reset (P2).

## Existing cases this phase changes

These declare an annotated quantity outside `using` (scan of 2026-10-08;
inferred bindings are not in the scan, so the phase's own full run is the
authority): `t849`, `t851`, `t1161`, `t1163`-`t1166`, `t1168`, `t1169`,
`t1173`, and the frontend cases `ai086`, `ai146`-`ai149`. Each binding moves
into a `using` block. Where a case deliberately exercises the program-level
position - the "straight-line top level" variants of `t1163`-`t1166` - that
position becomes one of this phase's compile-error cases rather than silently
disappearing. A changed golden is a contract change, recorded in the log case
by case. The language guide's masters are checked for the same pattern.

## Out of scope

- **The storability allowlists are unchanged.** `TypeKind::PhysicalQuantity`
  joins neither `storage_class` nor `is_global_storable`.
- **Inside `using`, name resolution is still last-import-wins** - the unowned
  defect *Unit and dim names are global, last import wins* in `todo.md`.
- **A `def` inside a `using` block** remains a parse error; its message is
  `BUCHAR/2-2`.
- The physics examples are `BUCHAR/7-21`, which lands first.

## Cases

From `t1191`, positive and compile-error cases separate:

- Positive: quantities declared inside `using` at program level and in a `def`
  body; a `def` with quantity parameters and return type and no binding; a
  `def` that binds a quantity in a body-level `using` and returns from inside it
  (`q1`); a dimensionless ratio taken out with `float(a / b)`.
- Compile error, one case each: a program-level `let`; a program-level `var`; a
  `def`-body binding; an inferred dimensionless binding (`q2`); a module
  top-level binding; a binding after its `using` block has closed (`p8` - still
  *unknown identifier*, pinned so it stays that way).

## Validation

Full BUCHAR compile parity and the frontend suite on Dev, generation
idempotence, the physics example checker (green, because `7-21` landed first),
and the stdlib modules under `physics/units/`.
