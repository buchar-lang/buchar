<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# AI-assisted development

This project was built with AI coding assistants, used as tools throughout. The
policy below is what that means in practice, and it is stated here rather than
left to be inferred from the commit history.

[`PROVENANCE.md`](PROVENANCE.md) is the companion page: it describes the record
this project keeps and what can be checked in it.

## The policy

**AI coding assistants are development tools, used openly.** Anthropic's Claude
Code and OpenAI's Codex are the two used here in volume; GitHub Copilot appears
once.

**No AI system is an author, a maintainer, or a rightsholder of this project.**
A tool produced text at the direction of a person who decided what to ask for,
judged what came back, corrected it, tested it, and is answerable for it. The
copyright in the result is held by that person, and
[`COPYRIGHT`](COPYRIGHT) names him.

**Nothing is accepted automatically.** Every AI-assisted change is read,
edited where needed, compiled, tested against the harness, and approved by the
maintainer before it reaches a branch. The review discipline was not written
for this page: it is checked into the repository root as
[`AGENTS.md`](AGENTS.md) and predates any decision to publish.

**Third-party code is not to be reproduced through a tool.** No contributor,
human or assisted, may prompt a system to reproduce proprietary or
incompatibly-licensed source for incorporation here, or knowingly include
material whose licence is incompatible with this project's. Where a routine
implements a published algorithm, the file says so and names the publication -
see the derivation records described in `PROVENANCE.md`.

**The same rules bind outside contributors.**
[`CONTRIBUTING.md`](CONTRIBUTING.md) states them as representations a
contributor makes, the central one being that a human has read the change and
can explain it.

## What the commit history shows, and how to read it

The history is public and it is explicit about tool use. Three things in it
need explaining, because each is easy to misread.

### The `Co-Authored-By` trailers

182 of the 1,013 commits carry a trailer of the form:

```text
Co-Authored-By: Claude Opus 5 <noreply@anthropic.com>
Co-Authored-By: Codex <codex@openai.com>
```

134 name Claude, 47 name Codex, and one names Copilot. A further group of
commit messages names a tool in prose without carrying a trailer; 375 messages
mention one in total.

**These trailers record which tool was used. They are not a claim of
authorship and they do not confer any right in the work.** The trailer is a Git
convention that the tool vendors' own command-line clients add automatically,
and its ordinary meaning - a second human author who shares the copyright - is
not the meaning it carries here. It is left in place rather than stripped
because removing it would make the record less accurate, not more. This
paragraph exists so that the record cannot be read as saying something the
project does not mean.

### One author, from the first commit

Every one of the 1,013 commits has a single author at one personal address, and
the history begins on 2025-08-05. There is no second contributor whose rights
would need tracing, and no period during which the project was maintained by
anyone else.

### The decision record

The architectural decisions were written down, with their options and their
reasoning, *before* they were implemented - as decision gates in the
[decision record](docs/decisions/readme.md), one home per subject and one per
language - and each completed phase left a dated log under
[`docs/references/development/logs/`](docs/references/development/logs/) saying
what was built and why. That record is contemporaneous. It was not assembled
for publication, and it is the evidence that the judgement in this project was
exercised by a person, whatever typed the characters.
[How this project is developed](docs/development_model.md) shows how the
queue, the phases, the gates and the logs fit together.

## Why this page says more than it has to

The honest reason: a reader who finds AI tooling in a compiler's history and no
statement about it will form their own conclusion, and the available
conclusions are worse than the truth. The truth is a single-author project with
an unusually complete written record of what was decided and why, that used the
tools available to it and says so.

Nothing here is a legal opinion. The law on machine-generated material is
unsettled and moving, in the European Union and elsewhere. This page states the
project's position and its practice; it does not assert what a court would find.
