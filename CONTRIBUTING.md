<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Contributing

Thank you for reading this before writing code. This page says what the project
wants, what it does not want yet, and what it asks of anyone whose work it
takes in.

Two things are true at once and the rest of this page follows from them.

**Everything here is open source and stays open source.** Apache-2.0 with the
LLVM Exception, irrevocably, for every version already published. You may use
it, fork it, build a business on it, and never speak to anyone about it.
[`LICENSE`](LICENSE) and [`COPYRIGHT`](COPYRIGHT) are the whole of it.

**Code contributions need a signed agreement first.** Not because the project
distrusts anyone, and not as a step towards closing the source - the agreement
itself forbids that, in the section quoted below. The reasons are stated in
full in [Why an agreement](#why-an-agreement), because a requirement whose
reason is withheld is one people are right to be suspicious of.

## What is welcome right now, with no paperwork at all

All of this is genuinely wanted, and none of it requires you to sign anything:

- **Bug reports.** A program that fails to compile, compiles wrongly, crashes,
  leaks, or produces a number you can show is wrong. These are the most
  valuable thing an outside reader can send.
- **A program that broke something.** The smallest source file that reproduces
  it is worth more than a description of it.
- **Questions about the language**, including "why does it work this way" and
  "I expected X". Several diagnostics exist because somebody expected X.
- **Discussion of design**: dimensional analysis, the symbolic engine, the
  numerics, what a scientific language should do that this one does not.
- **Reports that the documentation is wrong**, misleading, or missing the thing
  you came for.
- **Benchmarks and real programs**, especially ones from a field the author has
  not worked in.

Open an issue. There is no template to satisfy and no agreement to sign,
because none of that is a contribution of copyrightable material to the
project - it is a report about it.

## What code contributions the project is looking for

Honestly: few, and substantial.

This is a single-maintainer compiler with a phase-gated development process,
a full parity harness, and roughly 1,180 BUCHAR test cases that all have to
keep passing. Reviewing a change to it is expensive, and the cost does not
scale down with the size of the change. So:

- **A substantial, self-contained piece of work** - a standard-library module,
  a numerical kernel, an editor integration, a platform port, a documented and
  tested language feature - is welcome, and worth discussing in an issue
  *before* you write it, so that neither of us discovers a conflict at review
  time.
- **A single-line typo fix is better sent as an issue.** Point at the line and
  say what it should read. That is faster for you than signing an agreement and
  faster for the maintainer than reviewing a pull request, and the fix lands
  either way.
- **Wide mechanical changes are not accepted**: reformatting, renaming,
  rearranging, or "modernising" code that works. The repository's own policy
  forbids them internally too.

If you are unsure whether something is wanted, ask in an issue first. An
unwanted pull request is a waste of your evening, and the maintainer would
rather spend a paragraph than let you spend a weekend.

## Why an agreement

Two reasons, and the second is the one that usually goes unsaid elsewhere.

### 1. Because of who may actually own your code

This is the reason that applies to most contributors and is almost never
noticed by them.

Under Czech law - and under comparable rules across much of Europe - the
economic rights in a work created in the performance of employment duties are
exercised by the **employer**, not by the employee who wrote it. The rule
extends expressly to computer programs. So an engineer or an academic who
writes a numerical routine on a Tuesday afternoon may sincerely believe the
code is theirs to give, and be wrong about it, through no fault of their own.

If that happens, the purported permission may be ineffective. The project may
need to obtain the rights-holder's permission, replace the code or remove it
and affected derivatives. The agreement helps establish the necessary rights;
it cannot make a missing right exist.

The maintainer settled exactly the same question about the maintainer's own
work with each employer, in writing, before publication. Asking contributors
for the same clarity is not a double standard - it is the same standard, and it
is why the corporate form of the agreement exists and matters more than the
individual one.

### 2. Because the project sells commercial licences alongside the open one

The compiler is free and will remain free. The work on it is funded, in part,
by offering the same code under separate commercial terms to organisations that
cannot or will not accept the open licence, and by professional tooling and
services built around it.

Apache-2.0 already permits commercial use, redistribution and sublicensing,
subject to its conditions. The agreement supplies an additional grant from you
so the maintainer can offer your contribution under separate terms without
relying on those permissions. It does not remove conditions on third-party
material whose rights-holder has not granted that authority.

### What the agreement promises you in return

The agreement carries a reciprocal undertaking. In the version 0.3 drafts,
clause 4 requires:

> When the maintainer releases a Project version containing your contribution
> or a derivative, the source of that version is released publicly under an
> OSI-approved licence and remains available under those terms. The maintainer
> may additionally offer commercial licences over the same material.

This is a summary; the signed agreement carries the terms. The trigger includes
paid or private customer deliveries and public hosted access to the Project.
Private development need not be published before release. The Project includes
later and renamed derivatives of its components; independently developed
products do not become part of it merely by using its interfaces. Non-software
contributions under other directory terms need a qualifying additional source
licence or a separate written arrangement; trademark permission is separate.

Read plainly, that means:

- The project **may** sell commercial licences over your code. That is the
  point of the agreement and it is said openly.
- The project **may not** release covered Project versions only under
  proprietary or non-OSI source-available terms. The open-source obligation
  follows later releases containing your contribution or its derivatives.
- It does **not** promise the licence will always be Apache-2.0 specifically. A
  future move to another OSI-approved licence is possible. Every version
  already published stays under the licence it was published with, permanently,
  because those grants are irrevocable.
- You keep your copyright. You may use your own contribution anywhere else,
  under any terms you like, forever. You are granting a licence, not giving
  anything away.
- A successor taking over the agreement must assume the maintainer's
  obligations. The agreement provides notice and a cure period for a breach
  of the source-release promise while preserving valid recipient licences.

### The two forms

- **[Individual agreement](docs/legal/cla-individual.md)** - if you are
  contributing rights you can grant on your own behalf. Being employed does
  not by itself require an employer signature.
- **[Corporate agreement](docs/legal/cla-corporate.md)** - signed by someone
  authorised to bind the organisation that holds or exercises relevant rights,
  including an employer or commissioning client. If written clearance instead
  establishes your own authority to grant the rights, the individual form may
  be used. Resolve uncertain ownership before contributing; equipment use or
  a shared field of business is a reason to check, not a complete ownership test.

Sign once. The agreement covers either everything you contribute or only the
contributions you name in its first schedule - a single feature, for
instance. Earlier submissions and future maintenance of a specified item
must be expressly included. Extend coverage by a signed supplement. Both
parties sign and date the agreement; the maintainer returns the complete copy.
The individual form requests a legal name, notice email and GitHub username;
the corporate form adds organisation identity and signing authority. The
[privacy notice](docs/legal/cla-privacy.md) explains the private signing record
and public contribution history. Send the signed form to
`contact@buchar-lang.org`. **No code is adopted without a signed agreement**,
whatever its size.

**Both documents are drafts pending review by a qualified lawyer.** They are
published in this state deliberately, so that the terms are visible and can be
argued with before anybody signs one, rather than appearing fully formed on the
day the project needs them.

## AI-assisted contributions

They are permitted, and the project would be in a poor position to say
otherwise - [`AI_USAGE.md`](AI_USAGE.md) records that its own code was written
with AI assistance throughout, and [`PROVENANCE.md`](PROVENANCE.md) explains
what that does and does not mean.

What is required is that a human takes responsibility. By submitting a
contribution you represent that:

1. you have the right to submit it, including any AI-assisted portions;
2. you have read and understood it, and can explain what it does and why;
3. it does not knowingly include third-party code under an incompatible
   licence, and you did not prompt a system to reproduce such code;
4. any third-party material that requires attribution is disclosed in the
   contribution itself.

Point 2 is not a formality. A pull request whose author cannot answer a
question about their own patch will not be merged, whatever wrote it.

## The practical part

### Building

See [the build guide](docs/howto/build_buchar.md). In short, the project
targets native Windows on x64 through the LLVM-MinGW UCRT toolchain, which is
the one supported configuration, and there are exactly two presets:

```powershell
cmake --preset llvm-mingw-release-stable
cmake --build --preset build-llvm-mingw-release-stable
```

`llvm-mingw-release-stable` builds from the submitted sources and needs nothing
generated. `llvm-mingw-release-dev` builds from regenerated sources and is what
you need if your change touches a language description. There is no debug
preset.

### Before you open a pull request

Run the narrowest thing your change can break, then broaden:

```powershell
python tests/harness/test.py run buchar compile --strategy parity --jobs auto --build dev
python tests/docs/check_license_headers.py
```

A change that touches shared infrastructure runs all six language suites -
`buchar`, `pascalli` and `bubas`, each with a `frontend` and a `compile` suite -
and the checkers under `tests/runtime/` and `tests/docs/`. Say in the pull
request which of them you ran and what they said, including anything that
failed.

Two rules the project applies to itself and will apply to your patch:

- **A new or changed case passes parity before its golden is accepted.** Both
  compilation modes must agree. Golden files are written through
  `python tests/harness/test.py update`, never by hand.
- **A failing test is never weakened to make it pass.** If a test has to change,
  the pull request says why in words.

### What a good pull request looks like

- One coherent change. Not a feature plus a cleanup plus a rename.
- Every new file carries its two SPDX tags;
  `python tests/docs/check_license_headers.py` tells you if it does not.
- Implementation, tests, and documentation move together. A language feature
  without a test case and a line in its guide is not finished.
- The commit message says what changed and why, in prose.
- Your `Signed-off-by:` line is welcome but not required; the agreement, not
  the trailer, is what carries the rights here.

### How the repository is run

Worth knowing, because it is unusual and it explains the review latency:

- Work happens in named **phases**, each on its own branch, each with a written
  specification and a dated log under
  [`docs/references/development/logs/`](docs/references/development/logs/).
- **Architectural decisions are written down before they are implemented**, as
  decision gates with the options and the reasoning, in
  the [decision record](docs/decisions/readme.md). If your change makes an architectural
  choice, expect to be asked to write one - or to be asked to wait while the
  maintainer does.
- **Every git operation that writes refs, history or remotes is the
  maintainer's.** Branches, merges, tags and pushes are not delegated, to
  humans or to tools.
- **This repository is a published copy.** Development happens in a private
  repository, and this one is derived from its `main` at each publication:
  the same commits, minus the material [`COPYRIGHT`](COPYRIGHT) describes, each
  with a `Private-Commit:` trailer naming its private counterpart. So **a pull
  request is never merged here.** An accepted contribution is applied in the
  private repository by hand, with you as its author, and reaches this one with
  the next publication. Your pull request is then closed with a link to the
  published commit.
- **Some links lead nowhere here.** The open work queue and the specifications
  of phases still in progress are not published, so a document or log that
  names one of them names a file this copy does not carry. A finished phase's
  specification is published with its log.

## Security

If you believe you have found a vulnerability, please do not open a public
issue. [`SECURITY.md`](SECURITY.md) says how to report it privately.

## Conduct

Be accurate, be direct, and assume the other person is trying to get it right.
Disagreement about a technical matter is the point of the exercise. Anything
that would make a colleague reluctant to post a question is out of place here.

## The short version

| You want to | You need |
| --- | --- |
| Report a bug, ask a question, argue about design | nothing |
| Point out a typo or a documentation error | nothing - an issue is ideal |
| Contribute code, tests, documentation or a language description | a signed agreement, and an issue first |
