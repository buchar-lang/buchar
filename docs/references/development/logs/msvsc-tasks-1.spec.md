<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# MSVSC/TASKS-1 - the editor packages become a place to work

Specification for one open phase. Queue entry: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: open, gated.** DG-TASKS-1-A through DG-TASKS-1-D are unresolved and
no stage past the diagnostic survey may start until each is decided. Resolved
gates move to `docs/visions.md` per DT4, beside `DG-EDITORS-A`, because the
decision spans five editor adapters rather than one language tree.

## What is asked

Today every editor package this repository ships colours BUCHAR source and
does nothing else. A reader who has just installed the compiler still leaves
the editor to compile, leaves it again to run, and reads the compiler's
diagnostics as terminal text rather than as marks on the line that caused them.

This phase turns the packages into a working environment: compile, run and
format from the editor, and a compiler diagnostic that lands on its own line
and column.

## What the repository already settles

Facts the gates build on, each checked against the tree on 2026-09-24.

- **The VS Code package is declarative and has no code.**
  `editors/vscode/buchar-language-bu/extension/` is eight files -
  `package.json` (`pavel-mokry.buchar-language-bu` 0.8.0, MIT, VS Code
  `^1.85.0`), a TextMate grammar for `.bu` and `.buex`,
  `language-configuration.json`, 24 snippets, an icon, a README, a
  `.vscodeignore` and an example. There is no `main`, no activation event, and
  no JavaScript anywhere in it.
- **A BUCHAR diagnostic is already in the shape a problem matcher wants.**
  Measured against the `expected.error.txt` corpus, each diagnostic is
  `<absolute path>:<line>:<column>: error: <message>`, followed by the offending
  source line and a caret line. That is the GCC shape, so a regex matcher
  captures file, line, column, severity and message with no change to the
  compiler and no code in the extension.
- **The CLI exposes six commands**, not five: `lex`, `parse`, `compile`, `fmt`,
  `run`, and `licence` - the last added by `OTHER/LICENCE-5` and shared by every
  binary. `fmt` is what gives a VS Code formatter something to call, and `run`
  is a single command from source to output.
- **Packaging a VSIX is one command.**
  `src/scripts/windows/editors/vscode/build_vsix.ps1` packages either extension
  into `out/vsix/<name>-<version>.vsix` with a pinned `@vscode/vsce` run through
  `npx`, taking the file name from the extension's own `package.json`. Node is
  needed on the packaging machine only. `install_to_vsc.ps1` installs it.
- **Five adapters share one authority and one fixture corpus.**
  `DG-EDITORS-A` resolved that each editor-native adapter is hand-authored and
  all of them are checked against one shared BUCHAR fixture corpus by
  `tests/editors/check_buchar_syntax.py`. `editors/` carries VS Code, Emacs,
  Vim, Pulsar, Notepad++ and KSyntaxHighlighting.
- **`editors/` is MIT, not the repository licence** (`DG-LICENCE-D`), and the
  two VS Code packages carry a copy of the mark under
  `LicenseRef-BUCHAR-marks`' explicit permission list (`DG-LICENCE-E`). Adding
  files to a package keeps both.
- **A fast syntax check has no defined meaning yet.**
  `BUCLE/SYNTAX-CHECK-PARITY` is deferred and its gate - what `--syntax-check`
  means for `compile` - is unresolved. Anything that wants diagnostics *while
  typing* rather than on save depends on it.
- **The extension and the compiler ship as one version**
  (`BUCHAR/INSTALL-1`): the behaviour a user sees must describe the compiler
  beside it, so the VSIX is built from the same commit as `buchar.exe`.

## Constraints on this phase

- **The editor calls the CLI; it never reimplements it.** Every behaviour here
  is a process invocation and a parse of its output. An extension that knows
  BUCHAR's rules is a second language authority, which is what `DG-EDITORS-A`
  refused for highlighting and refuses again here.
- **A problem matcher is a second statement of the diagnostic format**, and a
  second statement drifts. DG-TASKS-1-B decides what keeps the two equal; the
  repository's habit is to check rather than trust.
- **One diagnostic format serves five editors.** Vim's `errorformat` and Emacs'
  `compilation-error-regexp-alist` express the same regex in their own
  notation, so whatever the matcher captures should be captured once and
  restated deliberately, not discovered per editor.
- **Executable code in a VSIX makes `DG-INSTALL-1-J`'s J2 worse.** Copying an
  extension folder into `%USERPROFILE%\.vscode\extensions` bypasses VS Code's
  registry; doing that with a package that now *runs code* is a step further
  from a mechanism the user can inspect, update, or remove.
- **The compiler is not assumed to be on `PATH`.** `DG-INSTALL-1-C` may leave
  `PATH` registration optional, so the extension resolves `buchar.exe` from a
  setting, then `PATH`, then the default install directory, and says which one
  it used when it cannot find it.
- **Nothing here changes the compiler** unless DG-TASKS-1-B chooses the
  structured-diagnostics option, which is a core CLI change reaching all three
  languages and would be a BUCLE phase rather than this one.

## Stages

| Stage | Concept | Deliverable |
| --- | --- | --- |
| **T0 - Decisions** | Resolve DG-TASKS-1-A..D | Gates recorded in `docs/visions.md` |
| **T1 - The diagnostic contract** | Pin the diagnostic format against the golden corpus; write the matcher and the check that keeps them equal | A tested regex and its fixture |
| **T2 - Declarative tasks** | `contributes.problemMatchers`, documented `tasks.json` templates for compile, build-exe and run, and the README that explains them | Useful with zero runtime code |
| **T3 - The extension proper** | Whatever DG-TASKS-1-A admits: task provider, run command with an editor-title button and keybinding, compiler discovery and setting, output channel, `fmt` as the document formatter | `buchar-language-bu` gains a `main` |
| **T4 - The other editors** | The same one format as Vim `errorformat` and Emacs `compilation-error-regexp-alist`, plus a `:compiler buchar` and a compile command | Four editors, a few lines each |
| **T5 - Packaging and release** | A reproducible VSIX build at the shipped version, and the installer's optional component from `DG-INSTALL-1-J` | The VSIX `BUCHAR/INSTALL-1` S5 installs |

T1 is the load-bearing stage and the cheapest: everything else consumes it.

## Decision gates

### DG-TASKS-1-A - how far the VS Code package goes

| Option | Content | Trade-off |
| --- | --- | --- |
| A1 | Declarative only: problem matcher, `tasks.json` templates in the README, snippets | No JavaScript, so the VSIX stays inspectable at a glance and needs no bundler, and nothing in it can misbehave. But the user writes their own `tasks.json`, which is the step most of them will not take |
| **A2 (recommended)** | A1 plus a small extension: a task provider, a *Run BUCHAR file* command with an editor-title button and a keybinding, a `buchar.path` setting with discovery, an output channel, and `fmt` registered as the document formatter | This is the whole of what the request asks for, and every piece of it is a process invocation - a few hundred lines with no language knowledge in it. The cost is that the package contains executable code, which changes how it is reviewed, packaged and trusted |
| A3 | A2 plus a language server: diagnostics as you type, go-to-definition across modules, hover for units and builtins | The largest improvement available and the right eventual shape, but it needs `BUCLE/SYNTAX-CHECK-PARITY` decided, a long-running compiler process, and an LSP implementation. It is a later phase on top of A2, not an alternative to it |

A2 is recommended because the gap being closed is not expressiveness, it is the
absence of a button. A1 closes it only for readers who already know they could.

### DG-TASKS-1-B - what keeps the matcher and the compiler in agreement

| Option | Mechanism | Trade-off |
| --- | --- | --- |
| **B1 (recommended)** | A hand-written matcher plus a check that runs `buchar compile` on a fixture with a known defect and asserts the regex captures the file, line, column and severity the golden holds | No compiler change, and the drift is caught by a test rather than by a user seeing a diagnostic land on the wrong line. Same discipline as the shared fixture corpus that `DG-EDITORS-A` already applies to highlighting |
| B2 | A `--diagnostics=json` flag on `compile`, consumed by every editor adapter | One statement of the format instead of five, and it serves tools this repository does not own. But it is a core CLI change across all three languages, it needs a schema nobody has designed, and it is a BUCLE phase - not this one |

B2 is the better long-term answer and is named here so that whoever opens it
knows B1 was chosen for sequencing, not on the merits. B1's check is what makes
the eventual move to B2 safe.

### DG-TASKS-1-C - which editors get the task and diagnostic work

| Option | Scope | Trade-off |
| --- | --- | --- |
| **C1 (recommended)** | VS Code fully; Vim and Emacs get the error format and a compile command; Pulsar, Notepad++ and KSyntaxHighlighting keep highlighting only | The two that can express a compile-and-jump cheaply get it, in a few lines each, from the one format T1 pins. Notepad++ and KSyntaxHighlighting have no comparable facility to extend, and Pulsar's would be a second JavaScript package for a small audience |
| C2 | VS Code only | Smallest, and consistent with the suite shipping VS Code alone - but it leaves a capability unclaimed in two editors where it costs almost nothing, and both already carry an adapter this repository maintains |
| C3 | All six | Pulsar would need its own extension code, and the two highlighter-only formats would need a host application's cooperation that they do not have |

### DG-TASKS-1-D - how the extension's code is built

| Option | Build | Trade-off |
| --- | --- | --- |
| **D1 (recommended)** | One plain `extension.js` with no dependencies and no bundler | `vsce package` stays the only Node step, the shipped code is the authored code, and a reviewer reads what runs. A few hundred lines of API calls needs nothing more |
| D2 | TypeScript with esbuild | Types and a smaller published bundle, at the cost of a build step, a `node_modules` tree, a lockfile to keep current, and shipped code that is not the authored code |

D1 also keeps `build_vsix.ps1` unchanged, which is the script
`DG-INSTALL-1-J`'s release step depends on.

## Validation

- `tests/editors/check_buchar_syntax.py` still passes for every adapter.
- The matcher check from T1, run against a fixture whose golden pins a
  source-located diagnostic.
- The VSIX packages from a clean checkout at the shipped version and installs
  with `code --install-extension`.
- In a live VS Code: a `.bu` file with a dimension error produces exactly one
  Problems entry at the golden's line and column; the run command prints the
  program's output; `fmt` round-trips a formatted file to itself.
- With the compiler absent from `PATH` and no setting, the extension reports
  where it looked rather than failing silently.
- Vim and Emacs: a compile of the same fixture jumps to the same line.
- `python tests/docs/validate_agent_docs.py` and `git diff --check`.

## Remaining risk

- **A problem matcher is regex over prose.** A diagnostic message containing a
  colon and a number is a plausible way to confuse one, and the corpus has long
  messages. T1's fixture should include one.
- **The extension becomes code that ships**, so it joins the set of artefacts
  that need review, versioning and a licence position - it is MIT where the
  compiler is Apache-2.0, and it calls a binary it does not carry.
- **Live diagnostics are what users will ask for next**, and A2 does not
  provide them. The phase should say so in the extension README rather than
  leave a reader inferring that on-save is all the compiler can do.
- **VS Code is the only editor the suite ships.** T4's Vim and Emacs work is
  committed to the repository and reaches users through their own package
  managers, so it is validated here but distributed by nobody.
