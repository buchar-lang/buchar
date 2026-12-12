<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-94 - wrong results and a misplaced diagnostic from downstream use

**Commit:** `1f23fdd9` (2026-11-15)

**Kind:** fix

**Features:** none

Three defects a downstream project reported (`buchar-feedback`, reports
`2026-11-13-pump-probe-complex-tan-pole-nan`, `-fmt-sci-last-digits` and
`-char-backslash-diagnostic`), each reproduced at `cdbc504ff`, plus three more
the phase's audit of the complex runtime found and the maintainer asked to fix
here. Gates DG-1-94-A and DG-1-94-B were resolved on 2026-11-14, each to its
recommended option, with the tie rule of A settled as half to even; the records
are in `docs/languages/buchar/decisions.md` (A) and `docs/decisions/frontend.md`
(B). The specification is beside this log as `buchar-1-94.spec.md`.

## What changed

- **D1 - complex `tan` at a real pole.** `buchar_complex_tan` divided by
  `cos(2a) + cosh(2b)`, which cancels to exactly 0 at the double nearest an odd
  multiple of `pi/2`, so `tan(complex(pi / 2., 0.))` was `inf+nan`. It is now
  Kahan's form, `tan(z) = -i tanh(iz)`, which subtracts no two near-equal
  numbers and is exactly the real `tan(a)` at `b = 0`: `1.633123935e+16 + 0i`.
- **The audit (D1).** `sin`, `cos`, `exp`, `ln`, `sqrt`, `div` and `pow_int`
  carry no cancelling denominator. Three carried another defect: an exact-zero
  trigonometric factor times an overflowed hyperbolic or exponential one is
  `0 * inf = nan`, so `sin(complex(0., 800.))` was `nan+inf i`,
  `cos(complex(0., 800.))` `inf+nan i` and `exp(complex(800., 0.))` `inf+nan i`
  - any `exp` of a large real part. A private `zero_exact_mul` makes an exact
  zero factor the exact signed zero, as C99's `csin`, `ccos` and `cexp` give.
  `ln` (through `hypot`), `sqrt` (which picks the non-cancelling sum by sign),
  Smith's `div` and `pow_int` were found correct.
- **D2 - `fmt_sci` and `fmt_fixed` (DG-1-94-A).** Both scaled the double by a
  power of ten in floating point and rounded - two roundings - so they printed
  wrong last digits past about 15 significant digits, and, measured here, also
  at two: `fmt_fixed(2.675, 2)` was `2.68` though the double is 2.67499999....
  `io/text/format.bu` now splits the value exactly into an integer below 2^53
  times a power of two (scaling by two is exact), holds it as a `bigint`
  fraction, scales by a power of ten and rounds once, a tie to the even digit.
  No `int64` path is kept. The caps (17 and 16) and the scientific spelling of
  a fixed value past 9e18 are unchanged. `fmt_fixed(2.5, 0)` is now `2`.
- **D3 - an unterminated quote (DG-1-94-B).** `DelimiterDef` gains
  `singleLine`, carried through the `#lexer` directive check, the JSON mapping,
  the lexer-spec DTO and its INI round trip, the spec printer, `bglab check`,
  and the lexspec emitter. A single-line delimiter that meets a line end before
  its close is refused at its opener - "character literal is not closed on its
  line" - and, when an escape consumed a closing quote of a character literal,
  with the cure `'\\'`. Every quote delimiter of BUCHAR, PASCALLI and BUBAS
  opts in; a scan of every tracked `.bu`, `.pas` and `.bas` found no quote
  literal spanning lines outside the refusal cases. Independently, both the
  dynamic `CodeParser` and the generated parser template report a pinned lexer
  error token by its message at its position with a one-column caret, never as
  `got '<message>'` with a `got token: ... lexeme=` line.

## Coverage

- `t1434_complex_tan_real_poles`: `tan` at `pi/2`, `3pi/2`, `-pi/2`, beside the
  pole, at `|b| = 30` and `400`, and an ordinary point; `sin`, `cos` and `exp`
  at the overflow; values from Python's `cmath` and the C99 rules, identical at
  `-O 0` and `-O 2`.
- `t1435_fmt_exact_digits`: both functions at 14-17 digits on the four reported
  values, halfway-looking values, exact ties, powers of ten, `-0.1`, the
  smallest subnormal and the largest double; the golden equals Python's
  `%.*e`/`%.*f` line for line. An 800-line random sweep agreed as well.
- Frontend expected-error cases: BUCHAR `char_literal_not_closed` and
  `string_literal_not_closed`, PASCALLI `string_literal_not_closed`, BUBAS
  `t128_string_literal_not_closed`.

## Files changed

- **Core:** `include/bucle/compiler/frontend/lexer/lexer_config.hpp`,
  `lexer_specs_ini.hpp`; `include/bucle/gen/emit_lexer_spec.hpp`;
  `src/compiler/frontend/lexer/lexer_engine.cpp`, `lexer_specs_ini.cpp`,
  `lexer_specs_print.cpp`; `src/compiler/frontend/parser/code_parser.cpp`,
  `lexer_presets.cpp`; `src/compiler/frontend/syntax/lexer_directives.cpp`;
  `src/gen/emit_lexer_spec.cpp`; `src/gen/templates/parser/scaffold_methods.tpl`;
  `src/tools/bucle/commands/gen_command.cpp`;
  `src/tools/bglab/commands/check_command.cpp`;
  `src/examples/ini/01_lexer_specs_ini_roundtrip.cpp`.
- **Language:** `languages/buchar/runtime/buchar_complex_rt.c` and the
  `complex_tan` entry of `buchar_abi.json`;
  `languages/buchar/stdlib/io/text/format.bu`; the three `manifest.json`;
  submitted `languages/<lang>/lexer/src/<lang>_lexspec.cpp` and
  `languages/<lang>/parser/src/<lang>_parser.cpp` for all three languages.
- **Tests:** the six new cases above; moved goldens, each inspected - BUCHAR
  `t1156_text_format_numbers` (`fmt_fixed(2.5, 0)` is `2`) and
  `rbe_12_derive_recipes` (three last digits, each checked against the exact
  value of its double), BUBAS `t102_unknown_character`,
  `t103_unterminated_string` and frontend `t27_unterminated_string`, PASCALLI
  frontend `unterminated_string`, and bglab `bom_line_start_error` (the lexer's
  message at the same line and column; the `got` files of the two frontend
  cases are removed, since a lexer error has no offending lexeme).
- **Examples:** the tracked `results/` consoles of `math/01_newton_raphson`
  (two configs), `math/03_dense_solve`, `symbolic/02_taylor_series`,
  `04_solve_and_substitute` and `09_resistor_networks`, rewritten by the
  example checker: last digits at 15-17 significant digits.
- **Documentation:** `docs/languages/buchar/reference/text_formatting.md`; the
  delimiter member lists in `docs/cli/lex.md`, `docs/concepts/lexer_engine.md`,
  `docs/concepts/lexer_dto_layer_rationale.md`,
  `docs/references/frontend/lexer_engine_config.md`,
  `docs/references/development/ini_api.md` and
  `docs/bglab/authoring/bglab_master.md`; the two decision records;
  `docs/todo.md` loses this phase and its gate rows and gains `BUCHAR/1-97`.

## Generated files regenerated

Both trees predated the `integration` head, so Stable was built, `bucle gen`
ran for all three languages with it, and Dev was built. After the emitter and
template changes Dev was rebuilt, regenerated with its own `bucle`, and rebuilt
again; `bucle submit --what all` then wrote nothing new (66, 76 and 51 records
unchanged). `render_snippet_docs.py` rewrote `docs/cli/bglab.md` and the
example pages whose outputs moved: `by_example/12_symbolic_computation/03_derive_recipes.md`
and `examples/symbolic/02_taylor_series.md`, `04_solve_and_substitute.md`,
`09_resistor_networks.md`.

## Validated

- Dev and Stable builds: no warnings.
- `test.py diagnose --build dev`, every suite under `parity`: before the
  goldens moved, exactly the predicted six cases failed and nothing else; on
  the final tree, PASCALLI frontend 93 and compile 376, BUBAS frontend 33 and
  compile 150, BUCHAR frontend 208 and compile 1869 passed, and regeneration
  idempotence passed.
- All three frontend suites under `parity` on Dev and on Stable: PASCALLI 93,
  BUBAS 33, BUCHAR 208 passed. BUBAS compile on Stable: 150 passed. The new
  and moved BUCHAR compile cases on Stable: passed.
- Regeneration idempotence for all three languages, Dev/Stable equivalence.
- `run_bglab.py --build dev`: 107 passed. INI round-trip example: OK, with a
  single-line delimiter.
- `check_runtime_fragments.py`, `check_runtime_abi.py` (619 against 615),
  `check_runtime_ownership.py`, `harvest_runtime_abi.py --check-baseline`.
- `check_examples.py`: 57 passed.
- `validate_agent_docs.py`, `render_snippet_docs.py --check`,
  `decision_routes.py --check` (298 codes), `check_stdlib_provenance.py`,
  `check_license_headers.py`, `check_doc_closure.py`,
  `check_shipped_commands.py`, `git diff --check`.

## Remaining risk

- **Deviation from the specification.** The `tan` overflow guard moved from
  `|b| > 350` to Kahan's `|b| > 22`: near a pole `beta` reaches 1e32 and the
  finite form overflows to `inf/inf` long before 350. The arm gives
  `4 sin(a) cos(a) e^(-2|b|)` for the real part instead of a signed zero.
- The audit fixes widened D1 beyond the specification, at the maintainer's
  request.
- `fmt_sci` and `fmt_fixed` now do `bigint` arithmetic on numbers of up to
  about 1100 bits per call; a table of many thousands of cells is slower to
  format than before.
- A BUCHAR string literal still keeps its backslashes, so the string hint names
  the escaped quote without a cure; a string cannot end in one backslash.
- The harness turns every `\` in a diagnostic into `/`, so the char case's
  golden reads `'//'` for the printed `'\\'`.
- `BUCHAR/1-97` (new): a float literal past the normal range is refused as a
  syntax error; found while writing `t1435`.
