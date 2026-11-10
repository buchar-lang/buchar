<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# bglab decisions

Resolved decision gates whose answer lives in the grammar workbench and its
documentation. A record is appended and never rewritten; only its **Status**
changes. How a record is routed here: [Decision Record
Contract](../references/development/decision_record_contract.md). How to read
one: [the decision record](readme.md).

## A grammar is enough to see its tree

**Governs:** `src/tools/bglab/` · **Status:** in force

A teacher who writes a `.bg` grammar for a classroom language has no
language provider, so `bucle parse` can syntax-check that language's programs
but never build a tree: the AST factory knows only node types a provider
registered as compiled C++ classes. The `CLI/BUCLE-LAB` campaign builds a small
tool that closes this gap, for the *For teachers* section of `buchar-lang.org`.
It was scheduled on 2026-10-30, and its phases and their open gates are in
`docs/references/phases/cli-bucle-lab.md`.

### DG-BUCLE-LAB-A - the tool's name

**Governs:** `src/tools/bglab/` · **Status:** in force

Resolved: **`bulab`**, the BUCLE grammar lab. The name says that the tool is for
experimenting, which leaves room for what the campaign adds after parsing: views
of the tree, a schema check, and the grammar's FIRST sets.

Amended (2026-11-03, `CLI/BUCLE-LAB-6`, at the maintainer's request): **the tool
is `bglab`, the BUCLE Grammar Lab.** The rename followed `BUCLE/GRAMMAR-EXT-1`,
which made `.bg` the grammar file extension, so the tool's name now begins with
the extension of the files it reads. It is just as short, and it keeps *lab*.
The tree JSON format became `bglab-tree/1`. The installer AppId stayed the same,
so an installed `bulab` upgrades in place. Closed phase logs keep `bulab` as
history.

Rejected: **`bup`**, the shortest, because it is the name of an established
backup tool built on Git's packfile format, packaged by Debian and openSUSE;
**`buparse`**, which says exactly what the first phase does and nothing about
the rest; **`bugram`**, which puts the grammar first but reads as a word of its
own; and **`buclemini`** and **`buparser`**, which name the tool's relation to
`bucle` rather than its use.

### DG-BUCLE-LAB-B - how a grammar without a provider builds a tree

**Governs:** `src/tools/bglab/` · **Status:** in force

Resolved: **schema-free generic nodes now, an optional schema later.** The
grammar is the only input: the tool collects every node type and field name the
grammar's assembler snippets use and registers each type as a generic node, so
`CREATE RA LetStatementASTNode` works with no file beside the grammar. A later
phase adds an optional schema that checks node types, fields and the
scalar-or-child role of each. The generic node is language-independent, so it
may live in core under LA1; its registration is the tool's opt-in, and `bucle
parse` keeps refusing an unregistered type.

Rejected: **a schema required from the start**, which catches a misspelt field
but makes a student write a second file before seeing any tree; **schema-free
only**, which never teaches that an AST has a contract; and **the three built-in
languages only**, which links their AST nodes without LLVM but gives a
teacher's own grammar no tree, the one thing the tool is for.

### DG-BUCLE-LAB-C - what the tree looks like, and how the work is cut

**Governs:** `src/tools/bglab/` · **Status:** in force

Resolved: **all four views, in four phases, each a step up in what a teacher can
do.** A box-drawn text tree and a versioned JSON form come first, because every
later view is a rendering of the same model and the JSON is what tests and the
editor read. Graphviz DOT, Mermaid and a self-contained HTML/SVG viewer with a
built-in tidy-tree layout follow, together with distribution and the teaching
material, because a picture is what the site shows. A live tree beside the
grammar in VS Code is third. The schema check and a FIRST-set report close the
campaign. The maintainer asked for few phases with a real step each, rather than
one phase per view.

Rejected: **one phase per view**, which multiplies branches and logs for steps
that share one model and one test runner; and **one phase in stages**, which
leaves the tool unreleasable to teachers until the last stage closes.

### DG-BUCLE-LAB-1-A - where a grammar's lexer settings come from

**Governs:** `src/tools/bglab/` · **Status:** in force

Without a manifest the interpreting lexer had no string and no comment
delimiters at all, so a teacher's grammar using `@` could never match.

Resolved (2026-10-30): **`#lexer` directive lines in the grammar, handled by the
lexer, overriding the manifest everywhere.** The maintainer proposed the
directive form so that the grammar parser, which "works and is precious", is not
touched. Each line is `#lexer <key> <JSON value>` in the vocabulary of a
manifest's `generator.lexer.spec`, plus `delimiter`, which adds one element of
`delimiters`. The lexer captures a directive its owner registered - its whole
line, raw - instead of tokenising it, as it already swallows `#include`; the
grammar parser registers `lexer`, so its rules never see the lines, and a
program-source lexer, which registers nothing, behaves as before. One function,
`apply_lexer_directives`, merges the lines over the manifest's specification in
every reader - `bucle gen` and the dynamic `lex`, `parse` and `compile` - and in
`bglab` over its C-like defaults, so the generated and the interpreting lexers
see one specification. A key the lines state wins; delimiter lines replace the
delimiter list as a whole; an unknown key, a wrong type or a key stated twice is
refused at its line.

Rejected: **a clause-list header** (`lexer ignore case, string '"' to '"' ...;`),
which reads well but changes the grammar language and its parser; **built-in
defaults or flags only**, which leave a Pascal- or BASIC-like toy language
without its own comments or case rule, or state in a second spelling what the
manifests already say; **a lexer INI**, whose numbered sections and numeric
token ids are heavy for a student; and **the header only where no manifest
exists**, which keeps one authority per run but was not the maintainer's choice:
an override that every reader applies identically keeps parity as well, and is
the step towards a grammar that states its own lexer.

### DG-BUCLE-LAB-1-B - where `bglab` sits in the policy

**Governs:** `src/tools/bglab/` · **Status:** in force

Resolved (2026-10-30): **a *Tool kinds* subsection in `AGENTS.md` and its two
mirrors**, naming the fused CLI, the language cut CLIs and the grammar workbench
with what each may link and expose. `bglab` compiles nothing, so P1-P6 do not
reach it; giving it a provider, a semantic pass or LLVM is a gate.

Rejected: **one sentence beside the cut-CLI rule**, shorter but easy to read past;
and **no policy change**, which leaves "`bucle` alone exposes both modes"
literally true while inviting a future agent to read `bglab` as a breach of it.

### DG-BUCLE-LAB-1-C - the command surface and the JSON contract

**Governs:** `src/tools/bglab/` · **Status:** in force

Resolved (2026-10-30): **subcommands and one view flag.** `bglab check
<grammar>`, `bglab parse <grammar> <source>... [--tree text|json] [--flatten]
[-o <file>]`, `bglab version`, with `bucle parse`'s exit codes (2 usage, 3
grammar, 4 source). It is `bucle`'s own shape and tree-sitter's (`generate`,
`parse`); a view is a value of `--tree`, so `CLI/BUCLE-LAB-2` adds `dot`,
`mermaid`, `svg` and `html` without new flags. The JSON document is
`{"format": "bglab-tree/1", "source", "root"}`; a node is `type`, `fields` in set
order, and `token`, `line`, `column` when it was created on a token, with
`lexeme` only when it carries the token's text.

Rejected: **flags only**, as `antlr4-parse G.g4 rule -tree input` does, which
leaves no room for `check`; and **one flag per format**, as `tree-sitter parse`
spends `--xml`, `--cst` and `--dot`, which makes formats mutually exclusive
flags and adds one with every view.

### DG-BUCLE-LAB-1-D - what `bglab` says about itself

**Governs:** `src/tools/bglab/` · **Status:** in force

The shared `version` and `licence` commands were compiled into the LLVM-linked
engines library, and their text is a compiler's: `version` states an LLVM
version and points at `licence`, which says the executable contains LLVM and
LLD.

Resolved (2026-10-30): **the shared `version` now, `licence` with
`CLI/BUCLE-LAB-2`.** `version` and the build facts moved into `bucle_cli_version`,
an LLVM-free library the engines link publicly, and `make_version_command` took a
`VersionScope`: `Compiler`, the default and byte-identical to before, or `Tool`,
which states no LLVM line and no `licence` pointer. `licence` waits because its
text is a legal statement about a redistributed binary, which depends on how
`bglab` is distributed and is the maintainer's to review.

Rejected: **both now**, which writes legal text before distribution is decided;
and **a `bglab`-local version block**, the two-copies arrangement
`DG-BANNER-1-B` rejected because it drifted.

### DG-BUCLE-LAB-2-B - where the teaching material lives

**Governs:** `docs/bglab/` · **Status:** in force

Resolved (2026-10-30): **the starter grammars in `examples/bglab/`, the guide
in `docs/howto/`.** Each starter is a directory holding a grammar, a source and
a `results/` folder with what `bglab` drew from them, exactly the shape of a
BUCHAR example. Its results are CC-BY-4.0 under DG-LICENCE-I's reasoning: a
tree picture is copied into a slide or a handout away from its directory. A
checker compares `results/` with what the current `bglab` draws, so a figure
never shows a tree the tool no longer builds. The guide is a page of the
shipped corpus and the starters a component of the image, because DG-BUCLE-LAB-2-A
puts `bglab` in the BUCHAR installer, and a tool shipped without its guide is
the capability nobody can reach that DG-INSTALL-1-E refused.

Rejected: **one teaching folder under `docs/`**, which gives a tree picture a
second licence rule beside the examples' own; and **the harness cases as the
starters**, which costs nothing new but makes the site cite test fixtures and
lets a test change move teaching material.

Amended (2026-11-03, `DOCS/BGLAB-1`): the guide is one page of a set rendered
from masters, every starter has a page of its own, and the pages' fragments
come from `doc_` cases written to be shown (DG-BGLAB-1-A, -B). The starters
stay the teaching material; a `doc_` case is a fragment's proof, not a
starter.

### DG-BUCLE-LAB-4-A - the schema `--ast` reads

**Governs:** `src/tools/bglab/` · **Status:** in force

Resolved (2026-10-31): **a language's AST JSON, read through a documented
subset.** `bglab` reads `batches[].nodes[].name` and each node's
`fields[].name` and `.kind` (`scalar` or `child`), and ignores every other key,
so a shipped `languages/<lang>/ast/<lang>_ast.json` is a schema unchanged and
the smallest schema a student writes is `{"batches":[{"nodes":[...]}]}`. A
field's `type` is not checked, because a generic node holds text, and a
declared field a tree never sets is no mismatch, because the format cannot say
a field is required.

Rejected: **the AST JSON with every key required**, which makes a student
write the C++ namespace, visitor and registration names the generator needs;
and **a `bglab`-native schema format**, the shortest to write, which still
needs the AST JSON reader for its acceptance case and so states one contract
in two formats that can drift.

### DG-BUCLE-LAB-4-B - the reach of the grammar report

**Governs:** `src/tools/bglab/` · **Status:** in force

Resolved (2026-10-31): **FIRST and FOLLOW at every fork.** A fork is every node
of the grammar graph with an alternative - a choice between a rule's
alternatives, and the way into, around or out of a bracket. A branch that can
be empty begins with FOLLOW of its rule, which is the full LL(1) condition and
shows the dangling `else` that FIRST sets alone call LL(1). FOLLOW is computed
in core, beside the FIRST solver both parsers share
(`compute_follow_sets` in `predict_dispatch`), and only `bglab check --sets`
calls it: neither parser reads it and the `predict` check is unchanged, so
`bucle` behaves as before and the generator has nothing to emit. The maintainer
made that the condition: a report that changed what `bucle.exe` does would
have had to reach both parsers through the generator.

Rejected: **FIRST at `predict` forks only**, exactly what the parser enforces,
which reports nothing for the shipped grammars and four of the five starters,
since none of them has a `predict` fork; **FIRST at every fork**, which reuses
the solver unchanged but calls a fork with an empty branch LL(1) when a token
after the rule also begins another branch; and **no report**.

## bglab's documentation is generated like BUCHAR's

**Governs:** `docs/bglab/` · **Status:** in force

`DOCS/BGLAB-1` gave the bglab set the method BUCHAR's corpus already used: a
page with code is rendered from a master, and its program text and output come
from something the tool is run against, so a page cannot show an output the
tool no longer prints. Before it, both bglab pages were written by hand. The
gates were resolved with the maintainer on 2026-11-03.

### DG-BGLAB-1-A - where bglab's masters live

**Governs:** `docs/bglab/` · **Status:** in force

Resolved: **`docs/bglab/authoring/`, a product folder beside
`docs/languages/<lang>/authoring/`.** Masters for the two existing pages render
to their old paths, `docs/howto/learn_grammars_with_bglab.md` and
`docs/cli/bglab.md`, which the site links; new pages render under
`docs/bglab/` (`user/`, `reference/`, `starters/`, `technology/`). A bglab
master may render only a page of the bglab set, so a page cannot be generated
and then not shipped. Rejected: **`docs/languages/bglab/`**, which would make
the renderer and LA7 treat a tool as a language; and **masters beside each
page**, which scatters them over `docs/howto/` and `docs/cli/` and gives the
renderer a search pattern per folder.

### DG-BGLAB-1-B - what a bglab snippet may cite

**Governs:** `docs/bglab/` · **Status:** in force

Resolved: **a `doc_` case of `tests/bglab/cases/`, or the starter the master's
header names.** `bglab-file` shows a file of a case and `bglab-run` the
command its `case.json` runs with the output its goldens hold, and the
directive states the outcome - `pass`, `usage-error`, `grammar-error` or
`source-error` - which must agree with the case's exit code. A starter page
uses the `example-*` directives on its own starter. The `doc_` prefix is the
book's `rbe_` rule again (DG-WEB-11-B): a page draws only on a case written to
be shown, so a test changed for another reason cannot move teaching material,
which was DG-BUCLE-LAB-2-B's objection to citing cases. A case's arguments
name only files inside it, so the command a page shows runs on the files the
page shows. Rejected: **starters only**, which needs a starter for every
fragment a reference shows; and **hand-written blocks with a checker that runs
every `$ bglab` line**, cheaper but a second contract beside the snippet one.

A case shown on a page carries no licence header, because the output beside it
counts lines and columns from the file's first byte; `check_license_headers.py`
classifies `tests/bglab/cases/doc_*/` as such a fixture.

### DG-BGLAB-1-D - which starters join

**Governs:** `docs/bglab/` · **Status:** in force

Resolved: **five**, chosen as a course after the existing five:
`06_dangling_else` (the conflict FOLLOW sets find and FIRST sets miss),
`07_own_lexer` (a Pascal-like language's lexer stated in `#lexer` lines),
`08_tree_contract` (a schema the tree meets, and one it breaks),
`09_identifier_or_call` (left factoring where a real language needs it) and
`10_tiny_imperative` (a small whole language). Every starter now keeps the
`--sets` report of each grammar, and a starter holding a schema keeps the
`--ast` run against it. Rejected: **three now, two later**, which would leave
the course without its capstone.
