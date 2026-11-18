<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Security

## Reporting a vulnerability

Please do not open a public issue. Write to **`contact@buchar-lang.org`**
with:

- what you found, and what an attacker gains by it;
- the smallest program, file or command that shows it;
- the version, from `buchar version` or `bucle version`, and how it was
  installed - the installer, the zip archive, winget, or a build from source.

You will get an acknowledgement, and then either a fix or an explanation of
why the behaviour stands. The project has a single maintainer, so please allow
reasonable time for a fix before you disclose anything, and say when you
intend to.

## What is in scope

- **The compiler and its tools**: `buchar`, `bucle`, `bglab`, and what they do
  with a source file, a manifest, a grammar or a command line.
- **The runtime every compiled program embeds.** A program you compile carries
  this project's runtime code; a defect there is a defect in every program
  built with it.
- **The release itself**: the signed installer, the zip archive, the winget
  manifest, and the integrity of what a download delivers.
- **The editor integrations** under `editors/`.

## What is not

- **A vulnerability in a program you wrote**, unless it comes from the runtime
  or from code the compiler generated wrongly.
- **Defects in LLVM, LLD, the mingw-w64 runtime or another component** listed
  in [`NOTICE`](NOTICE). Report those upstream. If the way BUCHAR uses or
  ships one makes things worse, that part is in scope.

## Supported versions

Fixes go into the next release. Releases are not maintained in parallel, so
the supported version is the latest one.
