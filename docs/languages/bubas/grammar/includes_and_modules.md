<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Includes and Modules

BUBAS has grammar includes, but it does not have Pascalli-style units or source
modules.

## Source Files

* `languages/bubas/grammar/bubas.bgsyn`
* `languages/bubas/grammar/modules/bubas_arithmetics.bgsyn`
* `languages/bubas/grammar/modules/bubas_strings.bgsyn`
* `languages/bubas/grammar/modules/bubas_statements.bgsyn`
* `languages/bubas/manifest.json`

## Grammar Includes

The root grammar includes:

```text
modules/bubas_arithmetics.bgsyn
modules/bubas_strings.bgsyn
modules/bubas_statements.bgsyn
```

The manifest include path is:

```text
languages/bubas/grammar/modules
```

## Module Responsibilities

`bubas_statements.bgsyn` owns source-file shape: a program is a sequence of
numbered lines, each line has a statement sequence, and newlines are consumed
explicitly.

`bubas_arithmetics.bgsyn` owns all expression precedence and most value forms,
including identifiers, type suffixes, numeric functions, `FN` calls, and
subscript/slice postfix dispatch.

`bubas_strings.bgsyn` owns string-returning builtins and detailed slice/subscript
postfix internals.

## Language Module Note

BUBAS does not currently implement import/include syntax in the source language.
Any future source-level include behavior should be documented here and reflected
in provider, parser, compile, and test harness behavior.
