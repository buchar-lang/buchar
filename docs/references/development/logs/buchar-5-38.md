<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-38 - a builtin arbitrary-precision integer, `bigint`

**Commit:** `291b774c` (2026-11-10)

BUCHAR gains the value type `bigint`: integer literals past int64 where a
`bigint` is expected, `+ - * // % ^`, unary `-` and `+`, the six comparisons
with a `bigint` or any integer width beside it, `print`, `str`, `bigint(s)`,
implicit widening from every integer width, checked casts to each of them,
`float(x)` correctly rounded, and `bigint` as a list, dynarray, static array,
set and assoc element or key, a record field, a tuple element, a parameter of
every mode, a result and a module global. The phase was unlocked from the
deferred list on 2026-11-10 while the release waits on the `OTHER/SIGN-2`
certificate, and its five gates were resolved to their first options (A1, B1,
C1, D1, E1, recorded in `design_visions_and_plans.md`).

- **The runtime (DG-5-38-A, -B).** `buchar_bigint_rt.c` is a new BUCHAR
  fragment, this project's own code: an immutable ARC payload of a signed limb
  count and 32-bit limbs, schoolbook multiplication with Karatsuba from 40
  limbs, Knuth's algorithm D, square-and-multiply powers, quadratic decimal
  conversion in base 10^9, and a correctly rounded conversion to binary64 that
  folds every bit below the top 64 into a sticky bit. A null handle is zero.
  It was checked outside the compiler against Python's `int` on 6 400 random
  cases from 0 to 40 000 bits, with every allocation freed.
- **Core (DG-5-38-E).** `TypeKind::BigInt` is ARC-owning and retained to copy,
  with no numeric domain, so no generic arithmetic reaches it. Core holds its
  layout, its slot, unit-global teardown, its assignment arm (retain or move),
  its print row and its set-key leaf; the runtime names are BUCHAR's. Widening
  a machine integer is core's `impl_widen_to_bigint`, through entry points the
  language states as `bigIntegerRuntime` in its lowering contract, which the
  dynamic interpreter and the generated engine both copy onto the context. A
  literal typed `bigint` is built from its exact digits, which
  `readNumberLexeme` now keeps.
- **Literals (DG-5-38-C).** Number typing types a literal past int64 with the
  one `BigInt` builtin type the language's package declares, and records it as
  unresolved; a language that declares none refuses it as before. BUCHAR claims
  it in a `bigint` slot - through the narrow-literal check every expected-type
  position consults, the argument check and `bigint(...)` - or beside a
  `bigint` operand, and a check at the program root refuses the rest in source
  order with the old message and code. A real-spelled whole number fills a
  `bigint` slot as `1.5e3` fills an `int`.
- **Operators and casts.** Typing is twelve rows each way in the operator table
  over a new `biginteger` category, so `bigint + float` falls to the existing
  B0015 refusal. Lowering is Tier C: `buchar_lower_bigint_binary`, the unary
  arm, the augmented assignment's runtime-call arm, and the casts in
  `buchar_lower_bigint_builtin`. Every result is a registered +1 temporary. A
  divisor the source proves zero is refused for `bigint` as for `int`
  (DG-5-38-D's rule is the integer types' truncation).
- **Ownership.** Every list of ARC kinds that takes ownership names `BigInt`
  beside `String`, and widening runs before every copy-in so the copy-in moves
  the fresh value. A `bigint` element installs the string element witness,
  which is retain and release over any payload.

## Files changed

- Runtime: new `languages/buchar/runtime/buchar_bigint_rt.c`;
  `languages/buchar/runtime/buchar_abi.json` (the `bigint` domain, 20 functions,
  2 globals); `languages/buchar/lowering/src/buchar_runtime.cpp` (registration
  ahead of `buchar_string_rt`); `CMakeLists.txt` (the fragment and its build
  dependency).
- Core semantics: `include/bucle/compiler/sem/type.hpp` (`TypeKind::BigInt`),
  `builtin.hpp` (`CastBigInt`), `context.hpp` (`unresolvedIntegerLiterals`),
  `helpers.hpp`; `src/compiler/sem/helpers.cpp` (name table, `biginteger`
  category, ARC classifiers, equivalence, `NumberLexeme::digits`,
  `languageBigIntegerType`), `ops/sem_ops.cpp` (literal arm, argument widening,
  zero-divisor proof), `interpreter.cpp` (P2 save and restore), `printer.cpp`.
- Core lowering: `include/bucle/compiler/lowering/context.hpp` and
  `ops/lower_ops.hpp`, `include/bucle/compiler/dyn-lower/package.hpp`,
  `src/compiler/dyn-lower/package.cpp` and `interpreter.cpp` (the
  `bigIntegerRuntime` contract), `src/compiler/lowering/ops/lower_ops.cpp`
  (BIR type, slot, unit global, parameter, assignment arm,
  `impl_widen_to_bigint`, argument and literal-element widening, number
  constant, print row, set-key leaf), `src/gen/emit_lower_package.cpp`.
- BUCHAR: `languages/buchar/grammar/modules/buchar_types.bg` and
  `buchar_expressions.bg` (the keyword); `sem/buchar_sem.json` (the type, the
  builtin, 24 binary and 2 unary rows, the root rule);
  `sem/src/json_hooks.cpp` and `sem/include/.../json_hooks.hpp` (literal claims
  and the root check, compatibility, element rule, `bigint(...)`, `print`, keys,
  `own`); `sem/src/module_resolution_pass.cpp` (`is_global_storable`, class M);
  `lowering/buchar_lower.json` (the contract and the print name);
  `lowering/src/lower_ops.cpp` (operators, casts, ownership lists, widening).
- Tests: `tests/buchar/cases/compile/t1400` to `t1409` (new);
  `t1220_integer_literal_out_of_range/main.bu` (its comment, which this phase
  made untrue); 14 parse-error goldens and 31 semantic dumps moved by the
  keyword and the type (see *Validated*);
  `tests/runtime/runtime_abi_baseline.json` and
  `tests/runtime/program_instruction_baseline.json`.
- Editors and docs lexer: the keyword in the VS Code, Vim, Emacs, Notepad++ and
  KSyntaxHighlighting adapters and `tests/docs/buchar_lexer.py`.
- Benchmark: new `benchmarks/cross_language/chudnovsky/pi_bigint.bu`, the
  second reference row; `run.py` and `../driver.py` (`extra_references`);
  the README and its page master.
- Documentation: the guide master and the rendered guide (`bigint` section, the
  literal sentence, the type list); `design_visions_and_plans.md` (DG-5-38-A
  to -E); `implementation_constraints.md` (two standing rules);
  `docs/todo.md` (the entry opened and closed, `BUCHAR/5-43` recorded);
  `deferred-until-first-release.md` (the entry left);
  `docs/references/phases/buchar-5-38.md`, moved here as `buchar-5-38.spec.md`.

## Generated files regenerated

- `out/generated/` for BUCHAR, PASCALLI and BUBAS with `bucle gen`, first with
  the branch-start `bucle.exe` and then with the phase's own Dev build, whose
  generator emits the new contract; the Dev tree was rebuilt from it.
- `bucle submit --language buchar --what all`: the lexer token table and
  lexspec, five parser rule files, the semantic package and passes, and the
  lowering package and engine changed; nothing else moved. PASCALLI and BUBAS
  generate byte-identical products and were not submitted.
- The guides with `render_snippet_docs.py`; the ABI baseline with
  `harvest_runtime_abi.py --write-baseline`; `out/docs/phase_index.md`.

## Validated

- Dev and Stable release presets: configured and built warning-free.
- The fragment alone, compiled with the fragment flags into a C driver against
  stand-in ARC doors: 6 400 random cases checked against Python's `int` (add,
  sub, mul, truncating div and mod, pow, cmp, neg, hash, to/from int64 and
  uint64, decimal text, correctly rounded `float`), operands up to 40 000 bits,
  every allocation freed; each run-time error path prints the integer types'
  wording. 100 000-digit multiply, divide and print take about 1.2 s.
- Dev `parity`: BUCHAR compile 1840 passed (the one failure in that run,
  `t981_bud_shared_leaves`, was its own execution exceeding the 5 s limit while
  a benchmark ran beside it, and passes alone); PASCALLI compile 370, BUBAS
  compile 150, BUCHAR frontend 203, PASCALLI frontend 92, BUBAS frontend 32,
  all passed.
- Dev `parity --deep`: PASCALLI compile 370 passed. BUCHAR compile, in Dev and
  in Stable, failed exactly 31 cases on `expected.sem.txt` alone, and in each
  the whole difference is one inserted `t15: kind=BigInt name=bigint` line and
  every later type id shifted by one, checked by renumbering the expected dump.
  Those 31 goldens were rewritten, and afterwards every rewritten or new case -
  the 31, the 14 parse goldens, `t1220` and `t1400`-`t1409`, 56 in all - passes
  Dev `parity --deep`.
- The 14 moved parse-error goldens differ only by the keyword: `'bigint'` in an
  "expected one of" list and every later raw token id plus one, checked by
  normalising both. `t1220` kept its golden.
- The ten new cases pass `parity` with `--heaptrc` where marked; the arithmetic,
  literal, conversion, collection and module cases balance at `-O 0` and
  `-O 2`, and their values were checked against Python.
- `idempotence` OK for BUCHAR, PASCALLI and BUBAS on both trees.
- `check_runtime_fragments.py` (the fragment audited at the portable baseline,
  uncontracted), `check_runtime_ownership.py`, `check_runtime_abi.py`,
  `check_vocabulary_agreement.py`, `harvest_runtime_abi.py --check-baseline`
  after re-recording (exactly the 20 new symbols), `check_diagnostic_codes.py`,
  `check_fmt_roundtrip.py` (BUCHAR 2234, PASCALLI 484, BUBAS 146 sources),
  `check_buchar_syntax.py`, `test.py diagnose`, `validate_agent_docs.py` and
  `git diff --check`: all pass.
- `check_program_target.py`: the instruction vocabulary gained `bzhi` and eight
  AVX2 integer mnemonics, all inside x86-64-v3 (no EVEX encoding), emitted by
  the bigint limb loops; the vocabulary was re-recorded.
- The Chudnovsky benchmark runs with the fourth row and its digits agree at
  1 000, 10 000 and 100 000 digits. Smallest of 3: `bigint` 0.00015 s, 0.0080 s
  and 0.76 s beside Python's `int` at 0.00016 s, 0.0066 s and 0.29 s.

## Remaining risk

- A `dynarray` literal of static arrays owns no ARC element, `bigint`
  included; recorded as `BUCHAR/5-43`, not fixed here at the maintainer's
  choice. A `list[array[bigint, n]]` works.
- A record with a `bigint` field is not `==`-comparable, as a record with a
  `string` field is not; `abs`, `min`, `max`, bitwise words, shifts, `/`,
  `savebin`/`loadbin` and quantities take no `bigint`, as the specification
  scoped.
- A power whose base is a `bigint` binding the source fixes at zero is not
  refused in semantics, since a `bigint` binding is never folded; it stops the
  program at run time as an unfolded `int` base does.
- `pi_bigint.bu` is 2.6 times slower than Python's `int` at 100 000 digits,
  where Python's division is subquadratic and the fragment's is Knuth's.
- `is_global_storable` (`module_resolution_pass.cpp`, class M) gained `BigInt`
  although the specification listed classes G, H, L, K and B: its lowering twin
  already named the kind, and the two must agree.
- `update --deep --force` rewrites every golden of a case, so updating
  `t1327_tuple_unpack_widens_literal`'s semantic dump also rewrote its
  `expected.bir` and `expected.ll`, whose drift predates this phase. They should
  go back to their committed bytes before commit; the agent's attempt to do so
  was refused by the session's permission policy.
