<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Front-end decisions

Resolved decision gates whose answer lives in the lexer, the grammar loader,
both parsers and the AST engine. A record is appended and never rewritten; only
its **Status** changes. How a record is routed here: [Decision Record
Contract](../references/development/decision_record_contract.md). How to read
one: [the decision record](readme.md).

## Parsing and syntax errors

### A rule that consumed input cannot hand over - DG-SYNERR-6-A

**Governs:** `src/compiler/frontend/` · **Status:** in force

**DG-SYNERR-6-A - what a parser does when a nonterminal fails after consuming
input. Resolved (BUCLE/SYNERR-6): the enclosing rule fails, keeping the
callee's error.** Both parsers walk the grammar graph without rewinding: a
consumed token stays consumed. A nonterminal that consumed tokens and then
failed handed over to its sibling alternative at the *advanced* position, where
no alternative was written to start. At BUCHAR's top level `def show(x: int):`
failed at `show` after consuming `def`, and the next `<top_decl>` alternative
read `show` as a `show` statement, reporting `Expected <identifier>, got '('`
one token later. The same walk accepted malformed programs: a `using SI:` block
missing its `::` at the end of the file parsed, leaving a node with no body for
a semantic pass to report.

- **(a) Fail the rule, chosen.** A callee that failed after the token position
  moved does not try a sibling: under a `cut` it pins as with no alternative
  left, otherwise it fails hard, so an enclosing `recover` resynchronises from
  it. Commit-on-consume, as an LL parser does it, identical in the dynamic
  `CodeParser` and the generated parser, for every language.
- **(b) Commit at the name in BUCHAR's grammar** - `predict!` on the `let` and
  `var` tails, a `cut` before the `def` name. Fixes the shapes reported and
  leaves every other construct able to fail midway and be re-read from a
  position nobody wrote it for.
- **(c) No change.** A keyword naming a top-level declaration keeps an error
  placed after it.

No accepted program changed across the six suites: an alternative tried from
the middle of a construct never produced a parse the language means. The
expected-error goldens that moved went, almost all, from an outermost
`Expected <program_body>` or `<program>` to the construct that failed, such as
`Expected '::', got <end of file>. While matching rule: initialization_block`.
Errors no longer bubbling to the outermost rule exposed two old differences
between the parsers, aligned on the generated one: at an equal position and
depth the dynamic parser now keeps the older mismatch, and the generated parser
names the newline terminal `<newline>`, not its grammar spelling `nl`.

### Equal-position failures keep the outer rule - DG-SYNERR-7-B

**Governs:** `src/compiler/frontend/` · **Status:** in force

**DG-SYNERR-7-B - which mismatch is reported when two fail at one token.
Resolved (BUCLE/SYNERR-7): the outer rule's, unchanged.** Inside a BUCHAR block
a statement missing its `;` reads `Expected '::'`: the block's closer and the
statement separator fail at the same token, and the shallower rule wins in both
parsers. The options were to keep that or to prefer the deeper rule. The
reported case, a tuple without parentheses, no longer fails at all
(DG-SYNERR-7-A), and most goldens that name `'::'` fail at the end of the file,
where `'::'` is the right fix. Preferring the deeper rule would move
expected-error goldens in all three languages for a message that is not wrong,
only less likely.

### A word a name follows is derived from the grammar - DG-SYNERR-8-A

**Governs:** `src/compiler/frontend/` · **Status:** in force

**DG-SYNERR-8-A - how core tells a keyword a name follows from one that starts
a construct. Resolved (BUCLE/SYNERR-8): derived from the grammar, in both
parsers.** SYNERR-6 reports a keyword as a misused name only where a name was
wanted and nothing else word-like was, because a wanted keyword means a
statement, expression or type could start there. `def f(record: int)` missed
it twice. Beside the parameter name the grammar wants `ref` and `own`, which
start nothing: a name follows each. And the list may be empty, so the
parser falls back to its empty alternative, and SYNERR-6 dropped every want
there, including the name.

- **(a) Derive it, chosen.** A wanted keyword says nothing when the element
  after it in the grammar can begin only with an identifier and never be empty,
  computed by the shared syntax solver from the FIRST tables both parsers
  already build (`terminal_leads_name`). The generated parser carries it as a
  column of its node tables and per predict pair, so neither parser can
  disagree. An empty alternative keeps a name it passed over when that name
  was all it wanted, since a name could still stand there. When a value or
  construct could also have started there (PASCALLI `P( end`, an argument list
  that may be empty), the name goes with the rest, as before.
- **(b) Declare a role in the grammar** - a `.bg` declaration marking
  modifier keywords, read into the terminal catalog. Explicit, but a role is a
  property of the keyword everywhere, while `ref` also starts `ref[T]` and an
  expression; and it extends the grammar language and asks each language to
  adopt it.
- **(c) No change.** `def f(record: int)` keeps `Expected ')'`.

By the same derivation `var`, `let`, `def` and `type` are words a name
follows. That moves a message only where nothing else that starts a statement
is wanted beside them. Measured across the six suites, no existing golden
moved. The first draft kept a passed-over name unconditionally and misreported
`P( end` as a misused name, which is why the empty alternative tests what else
was wanted.

### A choice the rule graph cannot chain is decided by the token - DG-PARSER-2-A

**Governs:** `src/compiler/frontend/` · **Status:** in force

**DG-PARSER-2-A - how the rule graph expresses a choice. Resolved
(BUCLE/PARSER-2): a Fork node, decided by the next token, only where a chain
cannot express the choice.** Both parsers walk a Wirth syntax graph, in which a
choice is the `alt` chain of its branches' first nodes, taken when a node fails
without reading input. That is right only where every branch something else
follows begins with a terminal or with a nonterminal that cannot match nothing,
and where no node is given one `alt` in one context and read with another in a
second. The construction never checked either: `[ a ]+` accepted none and
`[ a b ]+` meant `a ( b a )*`, an alternative after a bracket or after `empty`
was never tried, a bracket beginning with a bracket overwrote the inner exit,
and a choice beginning with a nullable nonterminal committed to it.

- **(a) Repair the chain, refuse the rest.** `+` cloned as `x [ x ]*`, and the
  grammar refused alternatives and brackets that begin with a bracket. Walkers
  untouched, but grammars that are LL(1) and cannot be chained, such as
  `[ 'a' ]* 'b' , 'c'`, refused.
- **(b) A Fork, chosen.** An ordered list of branches and a default, entered by
  the first branch whose FIRST set holds the next token, committing nothing, so
  every LL(1) grammar reads as the grammar reference says it does. It reuses the
  predict plan and the generated table's dispatch columns, and is emitted only
  where the chain is wrong; the three languages' node tables did not move.
  Alternatives inside brackets came with it.
- **(c) Brackets as hidden rules.** Rejected: `cut`, `recover` and `predict` act
  per rule call, so a hidden rule would change their scope, and diagnostics
  would name rules nobody wrote.
- **(d) Backtracking.** Rejected: snippets run as the parser goes and a
  rewind would have to undo the tree they build.

A `predict` heading a choice keeps its own encoding, its `alt` chain being the
list of branches it dispatches over; a branch whose first node is already
chained elsewhere joins it through a one-branch Fork.

### One rule-depth limit for both parsers - DG-PARSER-2-B

**Governs:** `src/compiler/frontend/` · **Status:** in force

**DG-PARSER-2-B - how deep rules may nest. Resolved (BUCLE/PARSER-2): one
limit, tested by both parsers on rule entry.** The dynamic parser stopped at
400 nested rules and the generated one had none, so BUCHAR refused 26 nested
parentheses in dynamic mode that hardcoded mode accepted, and past about 2,150
the generated parser overflowed the stack without a word. The options were the
generated parser adopting 400, one limit set from measurement, or both parsers
walking with an explicit stack. Measured under the compiler's 8 MiB stack, the
dynamic parser overflows at about 10,300 nested rules and the generated one at
about 33,000; `bucle::syntax::kRuleDepthLimit` is 2,500, a quarter of the lower,
with one diagnostic in both modes and no recovery after it.

### What the grammar loader refuses - DG-PARSER-2-C

**Governs:** `src/compiler/frontend/` · **Status:** in force

**DG-PARSER-2-C - what a grammar may not say. Resolved (BUCLE/PARSER-2): what
no walker can honour is refused, at a position.** A rule defined twice (it kept
its last body silently); a `[ ]`, `[ ]*` or `[ ]+` whose body can match nothing
(it looped forever); left recursion, with its cycle (dynamic hit its depth
limit, generated overflowed); and `predict` anywhere but the first element of
the first alternative of a rule or a bracket, where its meaning was accidental -
in `'a' , predict 'b' , 'c'` it took over the later alternatives. Every
tracked grammar already met all four. LL(1) conflicts stay warnings: the first
branch in the grammar's order wins, as the grammar reference says.

### A predicted branch's failure reaches recover - DG-PARSER-2-D

**Governs:** `src/compiler/frontend/` · **Status:** in force

**DG-PARSER-2-D - whether a branch `predict` committed to, failing softly,
reaches its rule's `recover(...)`. Resolved (BUCLE/PARSER-2): it does, in both
parsers.** The dynamic parser already sent it there; the generated one returned
at once. No tracked rule had both, so nothing moved.

### Parity of shapes no language may use - DG-PARSER-2-E

**Governs:** `src/compiler/frontend/` · **Status:** in force

**DG-PARSER-2-E - how the generated parser is shown to run a Fork as the
dynamic one does, when no shipped language has a Fork. Resolved
(BUCLE/PARSER-2): a fixture parser.** The build generates a parser from
`tests/parser/fixture` with the `bucle` it just built, and one driver links it
with the dynamic parser and compares their verdict, diagnostics, snippet sites
and tree on every fixture source. The alternatives were comparing the emitted
tables with the dynamic plans without running them, or deferring the proof.

## The AST kernel

### DG-FMT-7-A — where a closing keyword's position lives

**Governs:** `include/bucle/compiler/frontend/` · **Status:** in force

**Resolved (BUCLE/FMT-7): on the AST kernel, beside the node's token.** The
formatter places a comment by the position of the node it precedes, and a node
knows one position: its token. A comment written before a closing keyword
(`end`, `until`, `else`, `::`) precedes no node, so it moved past the closer, in
BUCHAR `if` and `while` even above the statement, whose token follows its body.
AST dumps print every node's token kind, so any answer that changes a token or
adds a child moves goldens.

- **(a) A closing location on `BaseASTNode`, chosen.** An optional
  `SourceLocation`, set by the assembler instruction `ENDTOKEN<Reg>` from the
  current token and read by the formatter's `emit_comments_before_end`. It is
  no field, so the AST contract, AST dumps and every pass are untouched, and
  the generated parser executes the same instruction list, so the two parsers
  cannot disagree. A node whose own token trails its body places its comments
  from a child's token instead (`emit_comments_before_child`), so no token
  moved for it; only PASCALLI's unit sections and `initialization` and
  `finalization` blocks took their keyword as their token.
- **(b) A closing marker as an AST child field.** No kernel change, but a
  formatting-only child in each closing construct's `<lang>_ast.json`, a new
  line in every AST golden holding one, and a child kind every semantic and
  lowering walker meets.
- **(c) Comments anchored to the token stream.** The formatter would align
  each keyword it emits with the source tokens. No grammar or AST change, but
  the formatter inserts tokens the source lacks and drops ones it has (`()`
  after a parameterless procedure, a `;` before `end`, re-derived parentheses),
  and a misalignment misplaces a comment silently.

The rule a grammar follows is that a closer is recorded only on the node the
keyword belongs to: a PASCALLI `if` without `else` records none, because the
token after its branch closes an enclosing construct.

## Snippet sites

### DG-BUCLE-LAB-4-C - how a mismatch names the snippet that made it

**Governs:** `src/compiler/frontend/` · **Status:** in force

Resolved (2026-10-31): **the parser names each snippet as it runs it, and the
generic nodes say what it did.** A `SnippetSite` - rule, grammar file leaf,
line and column of the element the snippet follows - is announced to an
optional `SnippetObserver` before every snippet runs, and `GenericNodeSet`
takes optional `created` and `set` events. `bglab` keeps the site that was
current at each event, so every note names the one snippet that created the
node or set the field. Both hooks are opt-in, and `bucle parse` sets the
observer only for `--trace-snippets`.

Rejected: **matching by name in `bglab`**, with no core change, which finds the
`CREATE` of an unknown type exactly but can only list every snippet that sets a
field of a given name - in PASCALLI, `item` and `next` are set in many rules;
and **marker `LOG` instructions injected into each snippet and read back from
the engine's log**, which needs no core change but rewrites the grammar's
compiled snippets behind the parser's back.

### DG-BUCLE-LAB-4-D - how the snippet hook keeps parity

**Governs:** `src/compiler/frontend/` · **Status:** in force

Resolved (2026-10-31): **both parsers announce the same sites, and a lane
compares them.** The maintainer required parity for DG-BUCLE-LAB-4-C. The
dynamic `CodeParser` takes the site from the grammar it read; the generator
writes one `SnippetSite` constant per snippet into each rule's node table, and
the generated parser announces it from `runSnippet`, which now runs every
snippet. One function, `grammar_file_leaf`, names the file in both. A provider
passes an observer to its generated parser through
`Provider::parse_file_observed`. `bucle parse --trace-snippets <file>` writes
one line per announced snippet in either mode; the frontend parity harness
compares the two modes' traces on every parity run, and
`tests/harness/check_snippet_trace_parity.py` sweeps every compile and frontend
source of the three languages.

Rejected: **the hook in both parsers without a lane**, parity by design that
nothing ever checks, which P6 forbids; **the hook in the dynamic parser only**,
the cheapest, which keeps parity only in the sense that no `bucle` output
depends on it; and **no exact provenance**, back to matching by name.

## A lexer specification means one thing

**Governs:** `src/compiler/frontend/lexer/` · **Status:** in force

A manifest's `generator.lexer.spec` reaches two lexers: the one `bucle gen`
writes as C++, and the one the dynamic driver builds at run time. Each reader
once mapped the JSON itself, with its own defaults, so a key could mean one
thing to each, and parity broke at the first source line that used the
difference. `BUCLE/LEXER-1` measured three readers, four such differences and
a second copy of the builtin token names; its specification is
`docs/references/development/logs/bucle-lexer-1.spec.md`.

### DG-BUCLE-LEXER-1-A - where the specification is read

**Governs:** `src/compiler/frontend/lexer/` · **Status:** in force

Resolved (2026-11-01): **one mapping, `bucle::parser::lexer_presets_from_spec`,
for every reader.** The dynamic `parse` and `compile` and `bglab` already called
it; `lex` and `gen` now do too. `gen` turns a delimiter's token back into its
name through the same table that resolves it, so a generated `lexspec.cpp`
still reads `TK_STRING`. Rejected: **aligning the three readers' defaults by
hand**, smaller, but it leaves the next key free to diverge in the same way.

### DG-BUCLE-LEXER-1-B - what an absent key means

**Governs:** `src/compiler/frontend/lexer/` · **Status:** in force

Resolved (2026-11-01): **the engine's default** - `LexerSpec`'s, and
`DelimiterDef`'s for a delimiter: `handleDirectives` `true`, `includeDelims`
`false`. The mapping holds no table of defaults of its own to drift from.
Rejected: **directives off unless stated**, which `gen`, `bglab` and the
language how-to favour, but which gives the manifest a default the engine does
not have; and **no defaults at all**, a refusal for every omitted key, which
would have edited every shipped manifest. No shipped language relied on the
old `gen` defaults: each states `handleDirectives`, and the one generated
difference, `includeDelims` of a block comment, is never observed while
comments are skipped.

### DG-BUCLE-LEXER-1-C - a delimiter token that is not a builtin

**Governs:** `src/compiler/frontend/lexer/` · **Status:** in force

Resolved (2026-11-01): **refused in every reader**, as a `#lexer` line already
was. The dynamic readers had dropped the delimiter silently and `gen` had
written the name verbatim into C++; the first is how a language once had no
character literals in dynamic mode (`BUCHAR/1-38`). Rejected: **skipped in
both**, consistent but silent.

### DG-BUCLE-LEXER-1-D - the second case rule

**Governs:** `src/compiler/frontend/lexer/` · **Status:** in force

Resolved (2026-11-01): **the specification's `identifiersCaseSensitive` is the
authority; `gen` refuses a top-level `generator.lexer.identifiersCaseSensitive`
that differs from it.** `gen` alone had read the top-level key, as the fallback
when `spec` omitted its own. Every shipped manifest states both, equal.
Rejected: **ignoring the top-level key**, which would let a stale value sit in
a manifest unremarked, and **leaving the fallback**, which keeps the divergence.

### DG-1-94-B - a quote delimiter may be declared single-line

**Governs:** `src/compiler/frontend/lexer/lexer_engine.cpp` · **Phase:** `BUCHAR/1-94` · **Resolved:** 2026-11-14 · **Status:** in force

Resolved: **(1) a `singleLine` member of `DelimiterDef`**, carried by the
`#lexer` directive, the lexer-spec DTO and its INI round trip, the JSON
mapping, the printer and the lexspec emitter. A single-line delimiter that
meets a line end before its close is an error at its opener: "character
literal is not closed on its line", with the cure `'\'` when a backslash
escaped the closing quote of a character literal. Every quote delimiter of
BUCHAR, PASCALLI and BUBAS opts in; no tracked source holds a quote literal
that spans lines except the cases that test the refusal. An absent member is
`false`, the engine's default (DG-BUCLE-LEXER-1-B). Independently, a parser
that pins a lexer error token reports the lexer's message at the token's
position, never `got '<message>'` with the message printed as a lexeme, in
the dynamic parser and the generated one alike.

Rejected: **(2) a BUCHAR check that a `char` literal is one character**,
because it fires only when the runaway literal closes cleanly at a later
quote, and in the reported program it did not. **(3) only the error display
corrected**, because the refusal stayed lines below the mistake.

### DG-CLEANUP-1-A - the lexer specification has no INI form

**Governs:** `src/compiler/frontend/lexer/` · **Phase:** `OTHER/CLEANUP-1` · **Resolved:** 2026-11-17 · **Status:** in force

Resolved, with the maintainer: **(3) the INI form is removed** - the
`bucle::util::Ini` wrapper, the lexer-spec DTO with its INI reader and writer,
`exportLexerSpecIni`, `gen`'s `generator.lexer.out.ini` output, the libraries
`bucle_ini_wrapper` and `bucle_lexer_ini`, and the manifest key, which every
manifest in the tree left empty. A lexer specification has two forms that
something reads: the manifest's `generator.lexer.spec` with the grammar's
`#lexer` lines, and the C++ `gen` writes from them.

The INI was written by `gen` only for a manifest that asked, and none did; it
was read by one program, the example `src/examples/ini/01_lexer_specs_ini_roundtrip.cpp`,
which this phase retired. Moving that round trip into `tests/` was chosen
first, and the check found two defects at once. **The INI was not the
specification**: `exportLexerSpecIni` built it from the terminal catalog alone,
so its directive and comment flags were the catalog builder's constants and it
carried no include path and no delimiter, where the generated lexer takes all
four from the manifest - a reader of the specification outside
`lexer_presets_from_spec`, the one mapping DG-BUCLE-LEXER-1-A requires. **And
the writer did not quote a value that begins and ends with `"`**, which the
reader then strips, so a spelling `""` read back empty. A format no language
uses, wrong in what it says and lossy in how it says it, is cheaper removed
than repaired.

Rejected: **(1) repairing both defects and keeping the check**, which keeps a
second form of the specification in step with the first for no reader.
Rejected: **(2) keeping the check with its goldens pinning today's output and
recording the defects**, which pins output known to be wrong. Rejected, as the
first answer to where the check lives: **a driver, cases and a runner under
`tests/lexer/`** beside the parser fixture's, **a driver under
`tests/parser/`**, a check in **`tests/runtime/`**, **CTest** and a **suite of
`tests/harness/test.py`**; they ask where an INI check lives, and there is no
INI left to check.

A manifest that still names `generator.lexer.out.ini` is not refused; `gen`
does not read the key.
