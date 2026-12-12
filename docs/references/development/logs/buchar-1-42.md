<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-42 - a source name is not a link name

**Commit:** `952d19e0` (2026-09-28)

DG-1-42-A is resolved as core-for-every-language and DG-1-42-B as
minted-in-lowering. The reasoning is in `docs/visions.md` under *A name a user
wrote is not a name the linker may resolve*; this log records what the survey
measured and what was built.

## The queue entry was wrong in three places

It read: *"`var pow: int = 2 ^ 3;` segfaults the compiler with no diagnostic ...
So it is the `^` operator resolving `pow` to the local rather than to the builtin
it shadows."* Each clause is measurably false, and the corrections are what
changed the phase.

**It is not a compiler crash.** `bucle compile` exits 0, `--verify-bir` and
`--verify-llvm` both stay silent, and a valid `.exe` is written. The compiled
*program* segfaults.

**It is not builtin shadowing, and `pow` is not a builtin.** `tables/builtins`
in `buchar_sem.json` carries 123 names - `sqrt`, `exp`, `ln`, `log10`, `sin` -
and no `pow`. The operation is spelled `^` and there is no `pow` function, so
`print(pow(2.,3.))` on its own says *'pow' is not callable*. There was never
anything for `var pow` to shadow, and the proposed repair - adding
`reservedFunctions` to the `let`/`var` arm of `validate_reserved_names_walk`,
the symmetry `pi`/`e`/`I` already have - would not have touched the reported
case. Semantics resolved `2 ^ 3` correctly throughout; the emitted module
computes `pow(2.0, 3.0)` and `fptosi`s it.

**It is not BUCHAR's.** PASCALLI `var printf: integer;` segfaults identically.

## What it is

A top-level scalar `let`/`var` became an LLVM global under its source spelling
(`bir_to_llvm.cpp` step 1.5), and a `def` a function likewise. A program module
owns exactly one runtime (P5), so it also carries every symbol its fragments and
IRBuilder bodies reference, under that symbol's own name. The two namespaces were
one table:

```llvm
@pow = local_unnamed_addr global i64 0
  %0 = tail call double @pow(double 2.0, double 3.0)   ; calls its own data
```

Nothing objects to that IR. Under opaque pointers a call through a `ptr` is
well-formed, so the collision is silent at every gate the compiler has.

**There are two layers, and the second is the one no backend fix could reach.**
In LLVM, a global and a runtime declaration of one spelling become one symbol.
In BIR, *before the backend runs*, a find-or-create by name merges a user routine
with a bodiless runtime stub into a single `bir::Function`. Core emits nine
bare-named runtime helpers - `write_newline`, `write_i64`, `write_bool`,
`write_cstr`, `write_f64`, `write_char_i64`, `read_f64`, `read_i64`, `read_line` -
and a user `def` of any of those names took over the definition its own callers
reached.

## What the survey measured

Every row was measured on the Dev tree, regenerated and rebuilt first. Each
compiled with exit 0.

| program | before |
| --- | --- |
| `var pow: int = 2 ^ 3;` | segfault |
| `var printf / malloc / memcpy / exit: int = 5;` | segfault |
| `var log: int = 5; print(ln(2.0));` | segfault |
| `def printf(n: int) -> int` + `print(printf(1))` | exit 0, **no output** |
| `def write_newline() -> int: return 7;` | printed `71`, no newline |
| `def malloc(n: int) -> int` | segfault |
| `var main: int = 5;` | `ld.lld: error: undefined symbol: main.2` |
| `def main(n: int) -> int` | `BIR verification failed: ... call to 'main' passes 1 argument(s)` |
| PASCALLI `var printf: integer;` | segfault |
| PASCALLI `function Strlen` + fixed string | `runtime error 8` |
| a local inside a `def` named `pow` | correct - locals are SSA, never symbols |
| `var log: textwriter` | correct - an ARC-typed top-level decl is an alloca in `main` |

The last row is the only reason `examples/buchar/data/04_text_rows` and the guide
snippet `ai248` survived: they are `textwriter`, not scalars. `var log: int` is
not.

**The exposed set is core's own implementation detail.** The runtime fragment
headers declare 63 CRT names, among them `pow sin cos exp log round floor free
malloc remove send recv bind listen accept socket rand`, and it grows with every
fragment added. No language author can know it.

**PASCALLI's surface is wider than BUCHAR's, not narrower.** Identifiers are
case-insensitive, so every spelling folds to one canonical form, and
`character_scalar_leaves` has carried an `IsDigit` that canonicalizes onto CRT
`isdigit` since long before this phase. **BUBAS is unaffected**, by accident
rather than design: its variables are allocas and its functions already carry a
`bubas_fn_` prefix.

## The precedent that decided the shape

BUCHAR had already solved a narrower form. `module_owned_link_name` emits
`__buchar.module.<len>.<mod>.<len>.<role>.<len>.<name>` for every module export,
and BUCHAR/7-4's F2 calls the module name a link identity. The bug is that the
reasoning stopped at *export against program declaration*: the unexported branch
- every declaration in a program file, and a `_`-prefixed one in a unit - kept
its bare spelling, and the program module is the one module that also holds the
whole runtime. So this phase is not a new mechanism but the existing convention
applied where it had never been asked to reach.

## What was built

`impl_source_link_name` in core lowering maps a source identifier to
`__bucle.src.<len>.<name>`. The `.` cannot occur in a C identifier, so the result
can never be a runtime symbol; the length prefix keeps it injective, so two
distinct source names stay distinct and no user identifier reproduces one. It is
language-neutral (LA1): it encodes no naming policy, only the requirement that a
source name not be spelled as a runtime one.

Seven sites mint through it. In core, the level-`var` global, the two
imported-unit-symbol predeclaration loops, the unit's exported-function set, and
a routine's own name - the same five that PASCALLI reaches. In BUCHAR, the
unexported arm of the global and of the `def`. The export arms are untouched:
they are already link identities and must not be wrapped twice.

`bir_to_llvm.cpp` is unchanged, and so is the BIR contract. Outside lowering a
BIR entity's name is only printed and quoted in diagnostics, which is what makes
minting it in lowering the smaller change as well as the more complete one.

`languages/pascalli/lowering/src/bir_lowerer.cpp` has two matching sites and was
deliberately left alone: `BirLowererVisitor` is compiled but never instantiated,
superseded by the generated engine calling core's `impl_*`. Changing dead code
would have implied a live path that does not exist.

## Files changed

* `include/bucle/compiler/lowering/ops/lower_ops.hpp` - `impl_source_link_name`
  declared, with the two-layer contract it exists to close.
* `src/compiler/lowering/ops/lower_ops.cpp` - the helper, and the five core
  minting sites.
* `languages/buchar/lowering/src/lower_ops.cpp` - the unexported global and
  `def` arms.
* `tests/buchar/cases/compile/t1148_source_name_runtime_collision/` (new) -
  `pow`, `printf`, `malloc`, `memcpy`, `exit`, `log`, `main` and a `let`, each
  beside the operation that needs the symbol it collides with.
* `tests/buchar/cases/compile/t1149_def_name_runtime_collision/` (new) - the BIR
  layer: `def write_newline`, `def printf`, `def malloc`, `def main`, and a
  trailing `print` whose newline is the observation that used to fail.
* `tests/pascalli/cases/compile/source_name_runtime_collision/` (new) -
  `var printf`, `function Strlen` beside a fixed string, and `IsDigit`.
* Goldens moved by the rename: `expected.ll` in `t583`, `t584`, `t585`, `t746`,
  `t761`, `t764`, `t916`, `t925`, `t929`, `t931`, `t932`, `t933`, `t951`, `t956`,
  `t957`, and `expected.bir` in `t583`, `t584`, `t585`, `t925`, `t951`. Each was
  rebuilt from its committed content by applying the rename alone, so the diff is
  provably nothing else.
* `docs/visions.md` - DG-1-42-A and DG-1-42-B recorded.
* `docs/languages/buchar/design_visions_and_plans.md` - the export link-name
  paragraph's stale "dots cannot occur in BUCHAR identifiers" justification
  corrected to the length prefixes (BUCHAR/7-4 F2), and the question it did not
  ask named.
* `docs/todo.md` - phase closed; the stale paragraph that named `1-42` for
  `1-43`'s subject re-pointed; the class table corrected; the deep-golden drift
  recorded as an unowned finding; this log.

## Generated files regenerated

* `bucle gen --language {buchar,pascalli,bubas}` and
  `bucle submit --language buchar --what all` (66 records promoted,
  byte-identical - every edited file is handwritten, so no generated product
  moved).
* No `.tpl` or emitter changed, so no template was re-embedded.

## Validated

* BUCHAR compile, `--strategy parity`, Dev: **1223 passed, 0 failed**.
* BUCHAR compile, `--strategy parity`, Stable: **1223 passed, 0 failed**.
* BUCHAR frontend, `--strategy parity`, Dev and Stable: **198 passed** each.
* PASCALLI compile parity, Dev and Stable: **260 passed** each.
* BUBAS frontend parity: **30 passed**. BUBAS compile parity: **142 passed**.
  Both trees.
* `tests/examples/check_examples.py`: **55 examples passed**.
* `tests/harness/test.py idempotence` for all three languages: idempotent, and
  66/76/51 indexed files match the stable tree.
* Both release presets build clean, with no warnings.
* **The three new cases were run against the pre-change Stable binary and all
  three fail there**, which is the evidence that they cover the defect rather
  than merely passing.

**One failure is reported rather than hidden.** BUCHAR compile with `--deep`
reports 15 failed: the same 15 cases whose deep goldens this phase rewrote. Both
residual mismatches predate the phase and neither is the rename:

* `hardcoded sem differs` - a lowering change cannot move a semantic table, and
  the 15 `expected.sem.txt` files predate the `char` and networking types.
* `hardcoded ll differs` - a runtime fragment's `!DIFile` is `<repo>/...` with
  `directory: "<build>"` in the golden and a relative path with
  `directory: "."` from the compiler. **The pre-change Stable binary emits the
  same relative form**, which is the measurement that dates the drift before
  this phase.

Repairing them was not taken on; the finding is in `docs/todo.md` under
BUCHAR-9, with the two constraints that make it more than a regeneration.

## Remaining risk

* **The 15 stale deep goldens are still stale.** `--deep` therefore still
  reports 15 BUCHAR failures, and will until that finding is taken up. Every
  suite that gates a phase passes, because none of them pass `--deep`.
* **`test.py update --deep` cannot currently write an acceptable golden**: it
  writes the raw artifact where the checker compares the normalized one. That is
  why this phase's 20 goldens were derived from their committed content by
  applying the rename, rather than regenerated. Anyone regenerating a deep
  golden will hit this.
* **A synthesized name is still a bare source name.** `<unit>_init` and
  `<unit>_final` are minted from a unit's name without the helper, deliberately:
  both sides of that call would have to change together and no reported defect
  reaches them. A unit whose name makes `<name>_init` a C runtime symbol would
  still collide.
* **A user name equal to a BIR runtime stub is separated, but a runtime stub's
  own bare spelling is unchanged.** Core still emits `write_newline`, `strlen`,
  `read_line` and six others unprefixed. Nothing can collide with them from
  source any more, so this is latent rather than reachable - but two core
  subsystems choosing one bare name would still merge.
* **PASCALLI's `bir_lowerer.cpp` keeps two unconverted sites.** They are dead -
  `BirLowererVisitor` is never instantiated - so they are correct today and wrong
  the moment anyone revives that visitor.
* **IR and BIR readability dropped.** A user's `trig` reads as
  `__bucle.src.4.trig` in every dump and golden. This was accepted at DG-1-42-B.
* **The rename is a symbol-name break.** Anything outside this repository
  matching a BUCHAR or PASCALLI program's symbol by its source spelling will not
  match now.
