<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME-7I - the elementary functions, as one shared fragment

**Commit:** `1153f5a0` (2026-08-23)

DG-RT-I, amended by the maintainer before implementation. The eighteen
elementary functions become `bucle_math_rt.c`, a fragment BUCLE owns and both
BUCHAR and BUBAS name, and the import audit learns to read the one object every
earlier check looked past. The ABI baseline moves 257 to 275; nothing was
removed, nothing changed signature, and no golden moved.

**What was actually wrong.** BUCHAR's seventeen scalar math builtins were mapped
in `buchar_lower.json` straight to bare libm names - `sin`, `exp`, `fabs`,
`fmin` - and lowering emitted those as external calls into the USER's own module.
They reached no fragment, no platform header, no ABI description and no audit.
The survey found the same defect in BUBAS, whose
`ABS ACS ASN ATN COS EXP INT LN SIN SQR TAN` do exactly the same thing from
`bubas_lower_ops.cpp`, and an eighteenth name nobody had counted: the `^`
operator's kernel, emitted as `pow` by core lowering itself. PASCALLI is clean
and was already.

**One fragment, not one per language, and that was the maintainer's call rather
than the gate's.** DG-RT-I approved a `buchar_math_rt.c` modelled on
`pascalli_math_rt.c`; a per-language fragment would have fixed one language and
left the other spelling `sin` in its user modules. Every one of the eighteen is a
leaf over binary64 with no language policy in it at all - `sin(x)` is `sin(x)` in
BASIC and in BUCHAR - which is precisely the test LA1 applies and the same test
that put the shared string algorithms in `bucle_string_rt.c`. `bucle_math_pow`
needs no `lower.json` parameter either: BUCLE owns the name as well as the logic,
which is Tier-A vocabulary in LA2's sense.

**PASCALLI keeps its own five, and that is the boundary rather than an
oversight.** `pascal_abs_f64` returns `-0.0` where `fabs` returns `0.0`,
`pascal_round` is half away from zero *into* an `int64`, `pascal_trunc` is a
conversion rather than a call. Each carries a decision, so each stays - and each
shares this fragment's implementations the other way, through the
`always_inline` `bucle_rt_*` doors, which is what `pascal_sqrt` already did.
Rewiring it to `bucle_math_sqrt` would trade an inlined `sqrtsd` for a
cross-fragment call. Sharing the door and sharing the symbol are two mechanisms,
and a language picks the one that fits what it is adding.

**Fifteen doors rather than the gate's eleven, and the four extra were measured
rather than counted.** The eleven are the transcendentals. `floor`, `ceil`,
`fmin` and `fmax` are four more bare libm names in the same tables and had to
move with the rest or the audit's whole point is defeated. `floor` and `ceil` do
not become `__builtin_floor` although that is equally exact: `llvm.floor.f64` is
`roundsd` only from SSE4.1, and the fragments compile for the generic baseline,
so the builtin becomes a libcall the bitcode no longer NAMES.

**The exclusion list grew by thirteen for the reason it exists.** Measured on the
emitted bitcode: `sin cos tan asin acos atan exp log log10 floor ceil` are each
rewritten by clang into the `llvm` intrinsic of the same name, and every one of
those lowers back to a libcall at the generic baseline - so without
`-fno-builtin-<n>` the fragment CALLS the CRT while its bitcode names only an
intrinsic, which is exactly the state `--check-runtime-fragments` cannot
enumerate. `fmin`/`fmax` are excluded for a second reason: `llvm.minnum` IS
instructions on SSE2, but clang stamps the call `nsz` and this slice moves no
arithmetic. `expm1` and `log1p` have no intrinsic and needed no flag. The first
build proved the point on itself - `asin`, `acos` and `atan` were assumed to have
none, the bitcode said `llvm.asin.f64`, and three flags were added.

**The fourth audit check, and why six slices could not see this.** Check 3 reads
`program_runtime.obj`, which is where a fragment's CRT calls land. The defect was
one object further out. Check 4 reads the program's own module and allows
exactly three things: an owner-prefixed runtime symbol, `_fltused`, and a symbol
some other object of the same compile defines - which is what a unit's functions
are. There is no CRT allowlist, because the right number of CRT names in a
program module is zero. The rule was measured before it was written, over 94
BUCHAR programs spanning units, records, collections and the kernels, and
negative-tested on both paths that feed it: pointing BUCHAR's `Tan` in
`buchar_lower.json`, and BUBAS's `SIN` in its Tier-C op, back at the libm
spelling each fails the check by name.

**A literal-argument case cannot observe this defect, which is how it survived.**
While these were spelled `sin`, LLVM recognized the name and answered `sin(0.)`
at compile time - nine of seventeen calls in a literal-argument program folded
away, so no call reached an object file and `t33` and `t119` through `t124`
passed with seventeen unowned symbols in the module. `t839` and BUBAS `t19` take
their argument from stdin for exactly that reason, and the audit reads those two
rather than the older cases. The first negative test of the new check passed
wrongly on `t17`'s `sin(0)` before this was understood.

**What the slice does NOT buy, stated because it is easy to overclaim.**
`api-ms-win-crt-math-l1-1-0.dll` is still in the import table of a program that
calls `sin`, and has to be: nothing here writes a sine. What moved is WHERE the
dependency enters - out of the user's own module, which no audit read, into
`program_runtime.obj`, which two of them do - and behind one file
`BUCLE/TOOLCHAIN` can swap. Encapsulation and auditability, not removal. The
`implementation` field in the description is the migration path the gate asked
for: `crt` today, `bucle` when a symbol is worth writing, and because every
language names the same symbol one such change reaches all of them at once.

**Cost, measured.** Six of the eighteen stop being CRT calls at all once the
program runtime module optimizes them under the host's target machine:
`bucle_math_sqrt` is `vsqrtsd; ret`, `bucle_math_floor` is `vroundsd; ret`, and
`bucle_math_fmin` is `vminsd/vcmpunordsd/vblendvpd; ret`. The eleven
transcendentals become a bare tail `jmp`; 50 million `sin` calls through one
measure 579 ms against 571 ms direct, interleaved and best of five, inside a
571-632 ms spread - so the extra branch costs nothing beside the callee. The one
real loss is the constant folding above, which no program outside a test relies
on.

**Files changed**

- `src/compiler/backend/runtime/fragments/bucle_rt_platform.h` - fifteen
  elementary-function doors and the CRT declarations they forward to, with the
  policy stated at the two that do not forward.
- `src/compiler/backend/runtime/fragments/bucle_math_rt.c` - new; the eighteen
  shared leaves.
- `src/compiler/backend/runtime/bucle_abi.json` - the `math` domain, eighteen
  entries carrying the new `implementation` field.
- `docs/references/architecture/runtime_abi.schema.json` - `implementation`.
- `CMakeLists.txt` - the fragment, and thirteen `-fno-builtin-<n>` exclusions
  with the measurement that produced each group.
- `src/compiler/backend/runtime/runtime_fragment.cpp` - registration, beside the
  string fragment, with no language in the picture.
- `languages/buchar/lowering/buchar_lower.json` - seventeen `builtinFns` values
  and the `pureFns` list.
- `src/compiler/lowering/ops/lower_ops.cpp` - the `^` operator's kernel is
  `bucle_math_pow`.
- `languages/bubas/lowering/src/bubas_lower_ops.cpp` - eleven names, and the
  boundary at `bubas_sgn` stated.
- `tests/runtime/check_runtime_fragments.py` - check 4, the fifteen names in
  `ALLOWED_CRT`, and the two runtime-argument programs.
- `tests/runtime/runtime_abi_baseline.json` - re-recorded, 257 to 275.
- `tests/buchar/cases/compile/t839_math_runtime_arguments/`,
  `tests/bubas/cases/compile/t19_math_runtime_arguments/` - new.
- `docs/todo.md`, `docs/done.md`,
  `docs/references/phases/bucle-runtime.md` - 7-I landed, DG-RT-I amended,
  `DG-RT-K` opened for the elementwise map family.

**Generated files regenerated**

`bucle gen --language buchar` and `bucle submit --language buchar --what all`
(66 files) for the lowering table. The fragment bitcode and its embedded header
are build outputs. Idempotence and Dev/Stable equivalence both hold.

**Validated**

- `clang-cl-release (buchar/dev)` and `clang-cl-release (buchar/stable)`:
  configure and build clean.
- BUCHAR compile, `--strategy parity`: **820/820**.
- PASCALLI compile, `--strategy parity --deep`: **99/99** - the harness that
  compares LLVM IR, and the language whose fragment was deliberately left alone.
- BUBAS compile **16/16** and frontend **15/15**, `--strategy parity`.
- `check_runtime_abi.py`: 277 described symbols agree with the re-recorded
  275-symbol baseline; the harvest diff is eighteen additions and nothing else.
- `check_runtime_fragments.py`: **36/36** externals resolve under the JIT (21
  before), all 13 fragments at their stated baseline, 15 CRT surfaces and 15
  program-module surfaces clean.
- `check_runtime_ownership.py`: holds.
- Negative-tested: `Tan` and `SIN` each pointed back at the libm spelling, each
  caught by name.
- JIT parity spot-checked on `t120`, `t121`, `t122`, `t119`, `t124` and `t33`
  via `bucle run`, all matching their AOT goldens.
- `python tests/harness/test.py idempotence --language buchar`: idempotent, and
  Dev/Stable equivalent.

**Remaining risk**

- **`DG-RT-K` is open and nothing implements it.** The elementwise map family
  7-G handed to this slice has its door now and still has no gate and no caller,
  so it was written up as a gate rather than invented. That is a deviation from
  the phase text, which assigned the family to 7-I.
- **BUBAS `t19` took a case number nobody reserved.** The maintainer reserved
  `t839` onward for BUCHAR; the BUBAS sequence had no reservation, and `t19` is
  simply the next free number in it. Renumber if a parallel worktree claims it.
- **The two negative tests are the only proof check 4 bites**, and both were run
  by hand. Nothing in the harness re-runs them, exactly as `7-H`'s target audit
  is one Python script rather than a suite.
- **Constant folding at a math call site is gone for good**, not only for
  literal arguments in tests. A program computing `exp(1.)` as a loop invariant
  now calls at run time. No corpus program does; the loss is real and unmeasured
  beyond that.
- **The CRT dependency is unchanged in kind.** The math DLL is still imported.
  `implementation: "crt"` records that per symbol, and only a BUCLE
  implementation would change it - which the gate declined and this slice did
  not revisit.
