<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/PARSER-2 - the rule graph and its two walkers keep the grammar's meaning

Specification of a closed phase. Its record: `bucle-parser-2.md` beside this
file. Authoring rules: `docs/references/development/work_tracking_contract.md`.
Resolved gates: `docs/visions.md`, DG-PARSER-2-A..E.

## What both parsers are built from

`bucle::syntax::SyntaxParser` reads a `.bg` grammar into a Wirth syntax graph:
one `TRule` per rule, whose body is a graph of `TNode`s with two edges. `next`
is taken when a node matches, `alt` when it fails without consuming input.
`CodeParser::analyzeCode` walks that graph directly (dynamic mode);
`parser_ir.cpp` interns the same graph one node per table row and
`emit_parser_rules.cpp` emits a table walker over it (hardcoded mode). The
FIRST/FOLLOW analysis in `predict_dispatch.cpp` reads the same graph for
`predict`, for SYNERR-8, and for `bglab check --sets`.

A Wirth graph is correct only where every choice hangs off a node that can
fail without consuming input, and where no node needs one `alt` in one context
and another elsewhere. The construction never checked either condition.

## Measured defects

Measured at the phase start against the Dev build of `30ad3d29` (compiler
sources identical to `21c78624`), by toy grammars through `bglab parse` and by
an independent replay of the construction that reproduced `bucle gen
--dump-only` node for node: 1,582 nodes in 290 rules of the three languages,
no discrepancy.

| ID | Defect | Example | Today |
| --- | --- | --- | --- |
| G1 | `+` over one element puts the exit on the entry | `'a' [ 'b' ]+ ';'` | accepts `a ;` |
| G2 | `+` over several elements exits after the last element | `'a' [ 'b' 'c' ]+ ';'` | means `'b' ( 'c' 'b' )*` |
| G3 | an alternative after a term that begins with a group, or with `empty`, hangs on an ε the walker never leaves | `[ 'a' ]* 'b' , 'c'` | refuses `c` |
| G4 | a group that begins with a group: the outer quantifier overwrites the inner exit edge | `[ [ 'a' ]* 'b' ]* ';'` | refuses `b ;` |
| G5 | a rule defined twice: the last definition wins silently | `<s> = 'a' . <s> = 'b' .` | accepts `b` only |
| G7 | a choice whose first element is a nonterminal that can match nothing commits to it | `[ <o> 'x' ]* 'y'`, `<o>` nullable | refuses `y` |
| W1 | a loop body that can match nothing loops forever | `[ <n> ]*`, `<n>` nullable | hangs |
| W2 | left recursion | `<e> = <e> '+' 't' , 't'` | dynamic: recursion limit; hardcoded: stack overflow |
| W3 | the dynamic walker stops at 400 nested rules, the generated one has no limit | nested parentheses | dynamic refuses at 26 (BUCHAR), 39 (BUBAS), 78 (PASCALLI); hardcoded accepts |
| W4 | the generated walker overflows the 8 MiB stack without a diagnostic | nested parentheses | exit `0xC00000FD` past 2,157 (BUCHAR), 3,243 (BUBAS), 6,693 (PASCALLI) |
| W5 | a branch `predict` committed to that fails softly reaches the rule's `recover` in dynamic mode only | `recover(...)` and `predict` in one rule | latent: no tracked rule has both |
| S1 | FIRST sets count an ε node's `alt`, which no walker follows | G3 | `bglab check --sets` calls G3 and G4 grammars LL(1) |

G1-G5, G7 and W1 occur in no tracked grammar: not in the three languages, and
not in the 84 bglab, example and starter grammars. Every choice those grammars
make hangs off a terminal, a nonterminal that cannot match nothing, or a
`predict` heading a rule's first alternative. W3 and W4 are reachable by
ordinary programs today.

## Decisions (approved)

**A2 - an explicit choice node, decided by the next token.** A new node kind,
`Fork`, holds an ordered list of branch targets and an optional default branch.
It reads no input: it takes the first branch whose FIRST set holds the next
token, else its default, else it fails without consuming input, recording
`expected one of { ... }`. It does not commit; `predict` keeps that role. The
construction emits a `Fork` only where a Wirth chain cannot express the choice,
so a grammar whose every choice hangs off a terminal or a non-nullable
nonterminal keeps the graph it has today, row for row.

**Alternatives inside brackets** come with A2: `[ a , b ]`, `[ a , b ]?`,
`[ a , b ]+`. The bracket's body is a list of alternatives like a rule body.

**B2 - one rule-depth limit, enforced by both walkers.** A shared constant,
set from the measured stack cost per rule level of the more expensive walker
with a safety margin, checked on rule entry by both. Reaching it reports one
diagnostic at the current token in both modes and ends the parse; it is never
recovered from. The current 400-level message, which prints the whole rule
stack, is replaced.

**C - the grammar loader refuses what no walker can honour.** Each refusal
names a source position, in `bucle gen`, the dynamic `parse`/`compile`, and
`bglab` alike:

- a rule defined twice, at the second definition, naming the first;
- a `[ ]*`, bare `[ ]` or `[ ]+` whose body can match nothing;
- left recursion, naming the cycle;
- `predict` or `predict!` anywhere but the first element of the first
  alternative of a rule body or a bracket body.

LL(1) conflicts stay warnings in `bglab check --sets`: the first branch in the
grammar's order wins, as the grammar reference states.

**E - W5 is resolved toward the dynamic walker.** In the generated walker, a
`predict`-committed nonterminal that fails softly becomes a hard failure that
reaches the rule's `recover` handler, as `CodeParser` already does.

**Parity proof - a fixture parser target.** A test-only build target generates
a parser from fixture grammars under `tests/` with `bucle gen`, compiles it with
a small driver, and a harness script parses one fixture corpus in both modes,
comparing verdicts, diagnostics and snippet traces. This is the only place the
generated walker executes a `Fork`, because no shipped language may gain one.

## Construction

The grammar is parsed into a tree first, then lowered to the graph, because
whether a nonterminal can match nothing is known only once every rule is read.

Nullable, in this phase, means what the walkers will do after it: a terminal
never; `empty`, `cut`, `recover`, `predict` always; a sequence when every
element is; a choice when any branch is; `[ ]*`, bare `[ ]` and `[ ]?` always;
`[ ]+` when its body is.

A **choice** is a rule body, or a bracket's body together with the bracket's
exit for `*`, bare and `?`. Its branches are lowered first, then:

- **Predict mode** - the first branch begins with `predict`. The other branches
  join `predict`'s `alt` chain, as today. A branch whose first node already
  carries an `alt`, or is a loop target, joins through a one-branch `Fork`.
- **Chain mode** - every branch that another branch or an exit follows begins
  with a terminal or a non-nullable nonterminal, whose `alt` is free and which
  is no loop target. Each first node's `alt` is the next branch's first node,
  and the last one's is the exit. This is today's graph.
- **Fork mode** - otherwise. A `Fork` lists every branch's first node, then the
  exit; the default is the exit, or the first branch that can match nothing.

Brackets, with `D` the choice over the body's branches and `out` the ε exit
that carries the bracket's `: { ... }`:

| Written | Graph |
| --- | --- |
| `[ B ]*`, `[ B ]` | `D` with exit `out`; every branch's end continues at `D` |
| `[ B ]?` | `D` with exit `out`; every branch's end continues at `out` |
| `[ B ]+` | `D` without exit; every branch's end continues at `Fork{ D ; default out }` |

A `+` never puts an exit on its first pass. A node is never given an `alt` in
one context and read with another in a second, so no edge is ever overwritten;
the construction asserts that rather than assuming it.

## Sites

`syntax_specs.hpp` (append `TK_FORK` after `TK_CHAR_PLACEHOLDER`: generated
tables store these ids as numbers), `syntax_kernel.*` (the branch list,
`isFork`, and `isTerminal` excluding it), `syntax_parser.*` (tree, analysis,
refusals, lowering, printing), `predict_dispatch.*` (reachability, FIRST,
FOLLOW, SYNERR-8 producers and the `Fork` plan), `code_parser.*` (the `Fork`
case, the depth limit, W5 stays as is), `parser_ir.*`, `parser_ir_dump.cpp`,
`emit_parser_rules.cpp` (node kind 6 over the existing dispatch columns, the
depth check, E), the parser scaffold templates, and `bglab`'s graph walks and
fork report.

## Verification contract

1. **The three languages do not move.** After regeneration, every generated
   node table (`g_nodes_*`, `g_code_*`, `g_pred_*`, `g_sync_*`, `g_site_*`) is
   byte-identical to the phase-start baseline, and the rest of each generated
   parser differs only by the depth check and E. The submitted Stable products
   are regenerated and submitted with the same diff.
2. Full parity runs of BUCHAR, PASCALLI and BUBAS, frontend and compile; the
   snippet-trace parity check; the format round trip; all bglab cases and
   starters; documentation rendering and the agent-docs validator.
3. A bglab case per defect above, for its corrected behaviour or its refusal.
4. The fixture parser target runs every shape above in both modes and
   compares verdicts, diagnostics and snippet traces.
5. The depth limit: the measurement that fixed its value, and a case at the
   limit and one past it in both modes for each language.

## Documentation

`docs/bglab/authoring/grammar_language_master.md` gains `[ a ]+` and
`[ a , b ]` and loses "a `,` cannot stand inside `[ ]`" and "write
`a [ a ]`". `when_bglab_refuses_master.md` replaces its bracket-choice refusal
with the new refusals of decision C. Each comes with a `doc_` case.
