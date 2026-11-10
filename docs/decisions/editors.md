<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Editor decisions

Resolved decision gates whose answer lives in the editor integrations. A record
is appended and never rewritten; only its **Status** changes. How a record is
routed here: [Decision Record
Contract](../references/development/decision_record_contract.md). How to read
one: [the decision record](readme.md).

## How editor support reaches the user

### DG-INSTALL-1-J - how editor support reaches the user

**Governs:** `editors/` · **Status:** in force

Resolved (2026-09-24): **package `buchar-language-bu-<version>.vsix` at release
from the same commit as `buchar.exe`, ship it in `editors/`, and have the
installer's optional component run `code --install-extension`.**
**Amended (2026-09-27): the five native adapters ship beside it**, and the
gate's title changed with them - it was never only about VS Code, it only
looked that way.

VS Code's own registry then owns the install, so update and removal behave, and
Node is needed on the packaging machine only. The uninstaller deliberately
leaves the extension in place: it is VS Code state the user may want to keep,
and removing it is one documented command.

Rejected: **copying the extension source into
`%USERPROFILE%\.vscode\extensions`**, which bypasses the registry, collides
with a marketplace copy, and leaves a folder the uninstaller must guess about.
That was already the weaker option and `MSVSC/TASKS-1` settles it: once the
package contains executable code rather than a grammar, bypassing the registry
is a step further from a mechanism the user can inspect, update or remove.
Rejected for now: **publishing to the Marketplace and Open VSX**, which would
reach users without a compiler release but needs publisher accounts and lets
extension and compiler versions drift apart - a natural later phase on top of
this one, not an alternative to it.

This gate decides only how the package reaches a user. What it *does* once it
is there - tasks, a run command, the problem matcher that puts a compiler
diagnostic on its own line - is `MSVSC/TASKS-1`'s subject and is gated there.

**The 2026-09-27 amendment, and why it is worth recording rather than just
making.** The gate rested on a supporting fact that was false when it was
written: *"the other editor packages serve grammar authors -
`editors/vscode/bucle-grammar-bg` and `editors/notepadpp` highlight
`.bg`"*. `editors/notepadpp/` holds two files and one of them is
`buchar-notepadpp-udl.xml`. `DG-EDITORS-A` had resolved on 2026-09-17 to
hand-author a native adapter per editor, and five landed between 2026-09-21
and -24 - Vim/Neovim, Emacs, KSyntaxHighlighting for Kate, KWrite and Qt
Creator, the Notepad++ UDL, and Pulsar. This gate was written on the -24 and
refined on the -25, describing a tree that had stopped existing.

That is the third time in one campaign that a packaging decision has outlived
the set it describes - after the standard library's 18 modules becoming 22,
and the example set being taken for its `.bu` files. The three together are
the argument for `DG-INSTALL-2-A` restated as evidence: the defect is not
carelessness, it is that a set and the decision about it lived in different
files with nothing forcing a reader of one to look at the other.

**What ships and what does not.** All six BUCHAR integrations ship;
`bucle-grammar-bg` and `bg-notepadpp-udl.xml` do not, because `.bg`
is a grammar author's file and this audience never opens one. That exclusion
was the original bullet's one correct half.

**The delivery mechanism necessarily differs per editor**, and that is the
substance of the amendment rather than an implementation detail. Only the VS
Code package has a registry to install into; the other five are copied into
an editor's own configuration directory. So for them there is no
`--install-extension` equivalent and a page saying where each file goes is
not documentation *about* the feature, it is the feature's only interface.
`DG-INSTALL-1-E`'s rule - a how-to nobody can read is not a route - applies
unchanged, which is why `DG-INSTALL-1-H` gained a page in the same amendment.

Rejected: **shipping the adapters without that page**, which is the form the
omission would most naturally have taken and which puts five files in the
image that a reader has no way to use. Rejected: **shipping
`docs/editors/buchar.md` as it stands**, which is the existing page and
cannot ship - it builds each integration from source and names `src/scripts/`
or `tests/` in nine invocations, all nine caught by
`check_shipped_commands.py`. It was split by audience instead, on the
precedent set for `enable_external_direct_solvers.md` in `DG-INSTALL-1-H`:
the build instructions stay in the repository, and
`docs/editors/installed_editor_support.md` is what a reader with an
installation gets. Rejected: **leaving Pulsar out** to avoid a second release
build step. Its grammar is copied in from the VS Code package by
`build_package.ps1` so the two cannot diverge, which means the repository
tree alone highlights nothing - but the build step is one command, the same
shape as the VSIX's, and the install rule names it when its output is
missing.

## Editor tasks

### DG-TASKS-1-A through DG-TASKS-1-D - editor task scope and implementation

**Governs:** `editors/vscode/` · **Status:** in force

Resolved (2026-09-24): **a small dependency-free VS Code extension calls the
existing CLI; one tested prose-diagnostic matcher serves VS Code, Vim and
Emacs; and the other editor adapters remain highlighting-only.** Concretely,
this selects A2, B1, C1 and D1.

The VS Code package therefore provides compile, executable-build and run tasks,
a run command, compiler discovery and a document formatter. Its one authored
`extension.js` invokes `buchar.exe`; it contains no BUCHAR grammar or semantic
rule and needs neither a dependency tree nor a bundler. The executable is
resolved from `buchar.path`, then `PATH`, then the per-user installation at
`%LOCALAPPDATA%\Programs\Buchar\buchar.exe`, and a failed search reports those
locations.

The diagnostic stays in the compiler's existing GCC-shaped prose form. A
fixture with a long message containing both a colon and numbers is compiled by
the editor conformance check, which applies the matcher declared in the VS Code
manifest and verifies its file, line, column, severity and message captures.
Vim and Emacs restate that same contract in their native error formats. This is
deliberate checked duplication until a separately designed structured
diagnostic interface can replace it.

Rejected for this phase: **declarative support alone**, because it still asks a
new user to discover and author `tasks.json`; **a language server**, because
live diagnostics depend on the unresolved meaning of syntax checking;
**structured diagnostic output**, because that is a cross-language CLI schema
and belongs to a BUCLE phase; **all-editor execution support**, because Pulsar
would need a second executable extension while Notepad++ and
KSyntaxHighlighting provide no comparable native hook; and **TypeScript with a
bundler**, because this thin process adapter gains no proportionate benefit
from generated code and a dependency supply chain.

## Editor syntax adapters share tests, not another language authority

**Governs:** `editors/` · **Status:** in force


### DG-EDITORS-A - authority and drift control

**Governs:** `editors/` · **Status:** in force

Resolved (2026-09-17): **hand-author each editor-native adapter and check all
of them against one shared BUCHAR fixture corpus.** The canonical grammar stays
the authority on accepted syntax, and the existing VS Code TextMate grammar is
the reference for lexical token classes. Five native formats are a small enough
surface that direct adapters remain easier to inspect than a generator, while
shared fixtures make omissions and accidental language inventions visible.

Rejected: **an editor-neutral generated inventory.** It would create a new
canonical format, emitter ownership, and regeneration workflow before the
adapters reveal which distinctions their engines can actually share. Rejected:
**Tree-sitter first.** It would improve editors that consume Tree-sitter but
would not generate Notepad++ UDL, KSyntaxHighlighting XML, Vim syntax, or Emacs
Font Lock definitions, so most adapters and their drift problem would remain.
Generation can be reconsidered after real adapter maintenance demonstrates a
stable common subset.

## bglab in the editor

### DG-BUCLE-LAB-3-A - how the editor finds `bglab`, and which source goes with a grammar

**Governs:** `editors/vscode/` · **Status:** in force

Resolved (2026-10-31): **the `bglab.path` setting, then `PATH`, then the BUCHAR
installation; a `// bglab-sample: <file>` comment in the grammar, else a
remembered pick.** The search order is the BUCHAR extension's for
`buchar.exe`, ending at `%LOCALAPPDATA%\Programs\Buchar\bglab.exe`, where
DG-BUCLE-LAB-2-A's installer puts the tool; `CLI/BUCLE-LAB-5` adds its own
installation directory to the list. The comment is an ordinary grammar
comment, so neither the grammar language nor its parser changes, and the
pairing travels with a starter or a handout to every student who opens it. A
grammar without one asks once with a file picker, the answer is remembered for
the workspace, and *Choose Sample Source* changes it.

Rejected: **the setting and `PATH` only**, which leaves a student with a fresh
installation and no `PATH` entry to find the setting first; **the setting
only**, the same, always; **a pick only**, which keeps the grammar text
untouched but lets no pairing travel with it; **a settings map of grammar
globs to sources**, shareable through `.vscode/` but heavy for a student; and
**an `input.txt` beside the grammar as a fallback**, the starters' own
convention, which picks a source silently for a grammar whose author never
named one.

### DG-BUCLE-LAB-3-B - who draws the tree in the editor

**Governs:** `editors/vscode/` · **Status:** in force

Resolved (2026-10-31): **the webview hosts `bglab --tree html`, and the page
states each source token's position.** Every `#t<k>` span of the page's source
pane carries `data-line`, `data-col`, `data-end-line` and `data-end-col`, in
`bglab`'s own 1-based byte columns, the end one past the token's last byte. The
extension adds a content-security policy and a bridge script to the page; on a
node click the bridge reads the node's `data-first` and `data-last` tokens and
sends their positions, and the extension selects that range in the source
editor. The layout and the span rule therefore stay in one implementation, and
the reveal never counts characters through markup.

Rejected: **the page as it was, with offsets counted by the bridge** from the
text of the spans before `#t<first>`, which needs no change to `bglab` but
makes the reveal depend on the page's markup and on how a browser decodes it;
and **a webview renderer over `--tree json`**, more interactive across saves,
which writes the tidy-tree layout and the span rule a second time in
JavaScript, and still could not reveal a span, because `bglab-tree/1` records
where a node's token starts and never where any token ends.
