# buchardk CLI – Purpose & Philosophy

**Goal:** one **Swiss‑army** binary (`buchardk`), i.e. **Buchar Development Kit**  that exposes all dev/user tooling via subcommands. This avoids N small binaries, unifies UX, and lets us share plumbing (logging, colors, diagnostics, error codes).

## Design principles

* **One binary, many subcommands**: `buchardk <command> [options]`.
* **Predictable flags**: global flags are consistent; commands keep their own clean option set.
* **Zero duplication**: all core logic lives in libraries; CLI is thin adapters.
* **Determinism**: configs are versioned; generators can be run at build time or use bundled outputs.

## Commands

* **`lex`** tokenize input using syntax|generated|INI lexer specs.
* **`gen`** generate hard‑coded RD parsers/lexers from grammar.
* **`submit`** promote generated lexer/parser into `languages/<lang>`.
* **`parse`** source program code parser.

## Build & run

```bash
# build with presets
cmake --preset clang-debug-win
cmake --build --preset build-clang-debug-win -j

# help
buchardk --help
buchardk gen --help
buchardk submit --help
buchardk lex --help
buchardk parse --help
```

## Where this doc lives

This file: **`docs/cli/README.md`**.

Command‑specific docs live alongside it, e.g. **`docs/cli/lex.md`**.

## See also

* [`docs/cli/gen.md`](./gen.md) – command reference for `buchardk gen`.
* [`docs/cli/submit.md`](./submit.md) – command reference for `buchardk submit`.
* [`docs/cli/lex.md`](./lex.md) – command reference for `buchardk lex`.
* [`docs/cli/parse.md`](./parse.md) – command reference for `buchardk parse`.
* [`docs/references/ini_api.md`](../references/ini_api.md) – INI module & lexer-specs schema.
