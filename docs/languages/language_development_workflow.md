<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Language Development Workflow

This page gives agents a compact workflow for language-specific changes.

Start with one row in
`docs/references/development/agent_session_bootstrap_router.md`. Use the
language AI guide only when the prompt requires source syntax. Establish
current support from active harness cases and canonical source, never from an
implementation-status snapshot.

## 1. Classify the Change

Grammar or lexer/parser:

* start with `grammar/` docs and `languages/<language>/grammar/`;
* regenerate parser/lexer as needed;
* validate parse harnesses.

AST:

* start with `ast/` docs and `<language>_ast.json`;
* regenerate AST artifacts;
* update grammar-to-AST mapping if grammar actions change.

Semantics:

* start with `semantics/` docs and semantic package/pass files;
* preserve dynamic/hardcoded parity;
* validate semantic or compile parity harnesses.

Lowering:

* start with `lowering/` docs and package/op files;
* update dynamic interpreter, validator, and hardcoded emitter for new opcodes;
* validate dynamic/hardcoded compile artifacts.

Runtime:

* start with `runtime/` docs and `llvm_runtime.cpp`;
* check lowering declarations and backend materialization together;
* validate executable output.

Formatter:

* start with `docs/references/architecture/fmt_system_reference.md` and `languages/<language>/fmt/<language>_fmt.json`;
* regenerate formatter files after changes to `<language>_fmt.json` (`bucle gen --language <lang> --fmt on`);
* submit with `bucle submit --language <lang> --what fmt`;
* validate with the language fmt harness (`tests/<language>/fmt/run_fmt.py`).

Tests:

* start with `tests/` docs and harness scripts;
* update goldens only after confirming behavior is intentional.

## 2. Locate the Authority

Use the router's discovery command before editing. If the first file found is
under `out/generated`, treat it as diagnostic unless the task is explicitly
about generated output inspection.

## 3. Make the Narrow Change

Keep the change inside the language layer unless the behavior is clearly shared
BUCLE infrastructure. Promote to shared infrastructure only when the abstraction
is real and both languages benefit.

## 4. Regenerate When Required

Generated artifacts must be regenerated after changes to grammar, AST, semantic
contracts, lowering contracts, or generator code. `bucle submit --clean`
removes only obsolete files listed by the previous submitted lock. Schema-v2
PASCALLI, BUBAS, and BUCHAR support full `--what all` factory reset. Use
targeted submits for narrow changes.

## 5. Validate

Use the narrowest relevant harness first:

* Pascalli: `python tests/harness/test.py run pascalli compile --strategy parity --filter <filter> --build dev`
* BUBAS parse: `python tests/harness/test.py run bubas frontend --strategy parity --filter <filter> --build dev`
* BUBAS compile: `python tests/harness/test.py run bubas compile --strategy parity --filter <filter> --build dev`
* BUCHAR compile/diagnostics: `python tests/harness/test.py run buchar compile --strategy parity --filter <filter> --build dev`

Broaden validation if the change touches shared infrastructure or runtime.

## 6. Update References

If behavior changes, update the relevant language reference page in the same
topic area. These docs are part of the session acceleration layer for future
human and AI work.
