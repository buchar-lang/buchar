<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/PARSER-2 - the rule graph and its two walkers keep the grammar's meaning

**Commit:** `5cbe6a5a` (2026-11-04)

The phase opened on one defect, `[ a ]+` accepting none, and measurement found
it was one instance of a wider one: the Wirth syntax graph both parsers walk
lost the grammar's meaning wherever a choice did not hang off a node that fails
without reading input. It now keeps it, every LL(1) grammar reads as the
grammar reference says, both parsers share one rule-depth limit, and the
grammar loader refuses what no walker can honour. The three languages' parse
tables did not move. Specification: `bucle-parser-2.spec.md`; decisions:
DG-PARSER-2-A to -E in `docs/visions.md`.

## What was measured

Read from the code alone, then checked by toy grammars through `bglab parse`
and by an independent replay of the graph construction that reproduced
`bucle gen --dump-only` node for node (1,582 nodes in 290 rules, no
discrepancy).

| Defect | Example | Before |
| --- | --- | --- |
| `+` over one element | `'a' [ 'b' ]+ ';'` | accepted `a ;` |
| `+` over several | `[ 'b' 'c' ]+` | meant `'b' ( 'c' 'b' )*` |
| alternative after a bracket or `empty` | `[ 'a' ]* 'b' , 'c'` | never tried `c` |
| bracket beginning with a bracket | `[ [ 'a' ]* 'b' ]*` | inner exit overwritten |
| choice beginning with a nullable rule | `[ <o> 'x' ]* 'y'` | refused `y` |
| rule defined twice | | last body kept silently |
| loop body that can match nothing | `[ <n> ]*` | parser hung |
| left recursion | `<e> = <e> '+' 't' , 't'` | dynamic: depth limit; generated: stack overflow |
| depth limits | nested parentheses | dynamic refused at 26 (BUCHAR), 39 (BUBAS), 78 (PASCALLI); generated accepted, then overflowed past 2,157 / 3,223 / 6,693 |
| predicted branch failing softly | `recover` + `predict` | only dynamic reached `recover` |
| FIRST sets | the alternative after a bracket | counted a branch no walker takes |

None of the shape defects occurred in any tracked grammar - the three
languages and the 84 bglab, example and starter grammars: every choice they
make hangs off a terminal, a non-nullable nonterminal, or a `predict` heading a
rule's first alternative, and so do all 18 `predict` uses.

## What changed

**Construction.** `SyntaxParser` parses a rule body into a tree first and
lowers it once every rule is read, because the wiring of a choice depends on
whether a nonterminal can match nothing. Leaf nodes are still made while
parsing, in source order, so terminal ids, origins and snippets are as they
were. A choice is chained as before where that is right, extended through
`predict`'s own chain where `predict` heads it, and otherwise becomes a
`TK_FORK` node: ordered branches and a default, entered by the first branch
whose FIRST set holds the next token, committing nothing. `[ ]+` loops through a
Fork, so its first pass has no way out. Brackets take alternatives. Every edge
is set once; an overwrite is an internal error rather than a silent loss.

**Refusals,** each at a position: a rule defined twice, a `[ ]`, `[ ]*` or
`[ ]+` whose body can match nothing, left recursion with its cycle, and
`predict` anywhere but the first element of the first alternative of a rule or
a bracket.

**Walkers.** Both run a Fork from the same plan (`analyze_fork`, beside the
predict plan in `predict_dispatch.cpp`); the generated table reuses the dispatch
columns as node kind 6. `bucle::syntax::kRuleDepthLimit` (`rule_depth.hpp`) is
tested on rule entry by both, reported with one text, and ends the parse with
no recovery. In the generated walker a predicted nonterminal that fails softly
now reaches `recover`, as in the dynamic one. FIRST, FOLLOW, reachability, the
SYNERR-8 analysis and bglab's walks and fork report follow Fork branches.

**The depth limit,** measured with no limit under the compiler's 8 MiB stack:
the dynamic parser overflowed at about 10,300 nested rules, the generated one
at about 33,000, alike in all three languages. The limit is 2,500. Both modes
now accept 165 nested parentheses in BUCHAR, 248 in BUBAS and 497 in PASCALLI,
and refuse one more with the same diagnostic. Remeasure by raising
`kRuleDepthLimit`, rebuilding, and bisecting `bucle parse` on a generated
nesting.

**Proof of parity on shapes no language may use.** The build generates a
parser from `tests/parser/fixture` with the `bucle` it just built and links it,
with `CodeParser`, into `bucle_parser_fixture`, which compares verdict,
diagnostics, snippet sites and tree for each source.
`tests/parser/run_parser_fixture.py --build <dev|stable>` runs its 44 cases.

## Verification

- **Tables unmoved.** After regeneration every generated rule file of the
  three languages equals its phase-start copy byte for byte once the five
  template edits are reversed, each found exactly once in each of the 290 rule
  functions; the IR dumps are identical. The Stable parser products were
  regenerated and submitted with the same difference.
- **Dev**, before and after: BUCHAR frontend 201 and compile 1,812, PASCALLI 80
  and 272, BUBAS 30 and 147, all parity; snippet-trace parity over 2,550
  sources; the format round trip; scoped regeneration idempotence for all three
  languages. With this phase's six depth cases the frontend suites hold 203, 82
  and 32, all passing.
- **Stable**: the six language suites in parity mode and the 44 fixture cases.
- **bglab**: 107 cases (seven new, two removed) and the ten starters; the
  documentation renders and passes `--check` and the agent-docs validator.
- 42 toy probes of corrected shapes and refusals before any case was written.

## Files changed

Core: `syntax_specs.hpp`, `syntax_kernel.{hpp,cpp}`, `syntax_parser.{hpp,cpp}`,
`predict_dispatch.{hpp,cpp}`, `rule_depth.{hpp,cpp}` (new), `code_parser.{hpp,cpp}`,
`parser_ir.{hpp,cpp}`, `parser_ir_dump.cpp`, `emit_parser_rules.cpp`,
`emit_code_parser.cpp`, `templates/parser/scaffold_{class,methods}.tpl`.
bglab: `grammar_session.cpp`, `grammar_sets.cpp`. Build: `CMakeLists.txt` (the
`syntax` library's new source; the test-only fixture target). Tests:
`tests/parser/` (fixture grammar and manifest, driver, runner, 44 cases); seven
bglab `doc_` cases added and the two bracket-choice refusals removed; depth
cases `nesting_at_depth_limit` and `nesting_past_depth_limit` in BUCHAR and
PASCALLI frontend, `t28_nesting_at_depth_limit` and
`t29_nesting_past_depth_limit` in BUBAS. Docs: three bglab masters and their
rendered pages, `docs/visions.md`, `docs/todo.md` (BUCLE/PARSER-3 recorded).

## Generated files regenerated

`out/generated/languages/{buchar,pascalli,bubas}` with `bucle gen`; the
`parser` artifact submitted to `languages/<lang>/parser` for all three (30
files).

## Remaining risk

- The fixture is the only place a generated parser runs a Fork; a language
  that adopts one later runs it through the same table columns and plan.
- The limit's margin is a factor of four on the dynamic parser's stack use per
  level; a large growth of `analyzeCode`'s frame, or a host parsing on a smaller
  stack, needs the measurement repeated.
- Deviation from the specification: besides the depth check and the predicted
  branch's recovery, each generated rule function also gained the Fork case and
  a comment in the node struct, and each scaffold the reporter for the limit.
- Found and recorded, not fixed: BUCLE/PARSER-3, a refusal at a program's
  first token names no place (`:0:0`). Pre-existing and unrelated: the renderer
  self-test's stale control (BUCLE/HARN-15), and an Inno Setup script left
  under `out/package/` that the build-tree path audit refuses.
