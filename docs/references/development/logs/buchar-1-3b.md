<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-3B - the `complex` type, its construction, and scalar storage

**Commit:** `6f51f1b0` (2026-08-18)

`complex` is now a numeric scalar parallel to `float`. It is a grammar terminal
in both the primitive-type and primary-expression positions, so `complex(re, im)`
parses as a call whose callee is an identifier; it stores as an inline
`{ f64, f64 }` pair; and `int` and `float` widen into it at a declaration, an
assignment, an argument, and a result, with the reverse direction refused by a
located diagnostic. Printing is `a+bi` / `a-bi` under `float`'s own `%g` policy,
emitted by a helper the language names (Tier B) so core carries no format.

The constructor is a builtin of arity two whose arguments each widen to `float`,
added at the seven builtin sites. Its lowering is Tier C: BIR has no
`insertvalue`, so the pair is assembled through a temporary and loaded back as
one value, and the layout is taken from `sem_to_bir` rather than restated, so the
construction site cannot drift from the storage paths. The two sem-to-BIR
mappings and the two storability allowlists each name the kind; `complex` is
storage class 0, a scalar, because its pair representation owns no ARC and is
always produced as an SSA value.

**The defect the stage found, and the reason it was invisible.** Widening a
scalar into the complex domain was not materialised anywhere. The BIR-to-LLVM
store coercion repairs scalar-to-scalar mismatches - int to real and back,
narrow-int truncation - but a real value reaching a `{ f64, f64 }` slot matches
none of its cases, so it was stored raw: eight bytes written into sixteen, the
imaginary component left as whatever the storage held. Nothing objected. It is a
valid `store` under opaque pointers, so no verifier fired, and at the program top
level - which is program-lifetime storage, zero-initialised - it read as correct.
Only in a true frame local did it surface, as `3+9.20532e-312i`. `int` sources
were worse and more honest: the integer bit pattern reinterpreted as a double,
`5` printing as `2.47033e-323`. `impl_widen_to_complex` is the single statement of
the widening, called at all four producer sites, because the backstop cannot see
this class of mismatch and a value must not depend on it.

Two rules that spelled the numeric axis a second time were re-expressed onto the
1-3A lattice rather than extended: BUCHAR's `buchar_numeric_assignable`, and the
generic parameter-passing rule in `sem_ops.cpp`, whose inline kind comparison had
rejected every complex argument. Both keep their existing kind allowlists as the
gate and ask `domainWidensTo` for the direction, so Integer and Real behaviour is
unchanged by construction.

**Two corrections to the phase specification.** It predicted twelve `id=NNNN`
error goldens would renumber; seven did. The other five - t175, t176, t177, t180,
t181 - pin `id=1`, the end-of-file token, which is below the inserted terminal
and does not move; they passed untouched, and the "stale test-tree path" the
specification attributed to them was not present. The delta in the seven is also
not the predicted pure `id=` change: each parser expected-token list now
correctly includes `'complex'`, which is the goldens documenting what the parser
accepts.

**Zero initialisation was read narrowly and deliberately.** The specification
says the zero state is `0. + 0.i`, which holds for zeroed storage. An
*uninitialised* `var z: complex;` local reads stack garbage - but so do
`var f: float;` and `var n: int;`, so zeroing only `complex` would have made it
the single scalar in the language with a default. That is a language-surface
decision, not this stage's, and it was left alone.

**Files changed** - BUCHAR grammar (both terminal positions), `buchar_sem.json`
(builtin type and both builtin tables, plus the new hook in the pass), the
BUCHAR semantic hooks and their hand-written header, `module_resolution_pass.cpp`,
BUCHAR Tier-C lowering and `buchar_lower.json`, the BUCHAR runtime print helper;
core `builtin.hpp`, `helpers.cpp`, `sem_ops.cpp`, and lowering `lower_ops.cpp`
plus its header; seven renumbered error goldens; fifteen new cases t746-t760;
the BUCHAR AI guide; `docs/todo.md`, this record, and the generated phase index.

**Generated files regenerated** - `bucle gen --language buchar` and
`bucle submit --language buchar --what all`, 66 files promoted. The new hook is
present in the generated hardcoded `passes.cpp` immediately after the enum
validator, matching the dynamic order (P1/P6). Regeneration idempotence and
Dev/Stable indexed-file equivalence passed over all 66 files.

**Validated** - BUCHAR compile parity 741/741 hardcoded and dynamic, with all
fifteen new cases passing in both modes; `t746` additionally carries deep
`expected.sem.txt`/`expected.bir`/`expected.ll` goldens, joining the three
existing BUCHAR deep cases, because the `{ f64, f64 }` layout is precisely the
contract the two sem-to-BIR mappings must not drift on - the goldens pin the
struct at offsets 0 and 8 and the two-`f64` print call; PASCALLI compile parity 99/99 with deep
sem/BIR/LLVM/stdout comparison; BUBAS frontend 15/15 and compile 15/15 parity;
Dev and Stable release builds with no warnings; regeneration idempotence and
documentation validation. A pre-existing 10-case failure found at session start
(t656-t658, t711-t713, t742-t745) was a stale Dev binary, not a code defect: a
rebuild restored 726/726 before any change was made.

Running the whole BUCHAR suite with `--deep` is **not** a passing configuration,
before or after this phase, and the phase did not make it one. 58 cases report
"hardcoded and dynamic deep artifacts differ"; every one of them imports a module
or a unit, and the difference is confined to the semantic symbol-table dump. For
a representative case (`t74_module_globals`) the emitted BIR and the emitted LLVM
are byte-identical between the two modes, and the only semantic difference is one
extra `print` builtin symbol registered in the dynamic pipeline's imported scope,
which shifts the symbol ids after it (`y9` becomes `y10`). Behaviour is therefore
identical, which is why plain parity passes 741/741. This is a P1-class
observation about builtin registration in imported scopes, unrelated to `complex`
- the new hook never runs in those cases - and it is recorded here rather than
fixed because it is outside this phase.

**Remaining risk** - `is_inline_aggregate_elem` does not name `Complex`, so a
complex record field or array element is not yet treated as an inline aggregate;
that is 1-3E's surface and no such program is accepted today. The print helper
takes two `f64` arguments rather than the pair, so no C ABI promise about the
struct is made or tested. Complex values still reach no arithmetic operator -
`isGenericArithmeticDomain` refuses them at the layer boundary and 1-3C is what
makes the guard reachable.
