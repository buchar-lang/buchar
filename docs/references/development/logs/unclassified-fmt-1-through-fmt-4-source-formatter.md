<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# FMT-1 through FMT-4 — Source formatter

Four phases delivered the end-to-end source formatter for BUCLE. Architecture and opcode
reference: [`docs/references/architecture/fmt_system_reference.md`](references/architecture/fmt_system_reference.md).

**FMT-1 — Core infrastructure and generator:**

- `include/bucle/fmt/` + `src/fmt/`: `bucle_fmt` library — `FmtOpcode` (15 opcodes), `FmtInstruction`, `FmtOptions`, `FmtContext`, `FmtResult`, `FmtRegistry`.
- `src/gen/emit_fmt_package.cpp`: generator — reads `<lang>_fmt.json`, emits `Generated<Lang>Formatter`, `get<Lang>FmtDefaults()`, and the static init registrar.
- `src/cli/cmd/fmt_engine.cpp` + `src/tools/bucle/commands/fmt_command.cpp`: `bucle fmt` subcommand.
- `docs/cli/fmt.md`: command reference.

**FMT-2 — Pascalli formatter:**

- `languages/pascalli/fmt/pascalli_fmt.json`: 42-node hook table, operator precedence table (15 operators), compiled-in defaults (`trailingNewline: false`).
- Generated stable files + `pascalli_fmt` OBJECT library + `bucle` linkage. 3 golden test pairs.
- Infrastructure additions: `VisitChildGuarded`, `EmitTokenIfChild` opcodes; generator terminator-mode and output-path fixes.

**FMT-3 — BUBAS formatter:**

- `languages/bubas/fmt/bubas_fmt.json`: 25-node hook table, operator precedence, compiled-in defaults (`keywordCase: "upper"`).
- Generated stable files + `bubas_fmt` OBJECT library + `bucle` linkage. 4 golden test pairs.
- Infrastructure additions: `VisitInlineSequence` opcode (16th); `registerLanguageFormatterDefaults` / `getLanguageFormatterDefaults` registry; `fmt_command.cpp` starts from language defaults before CLI overrides.
- `bubas_ast.json`: `text` on `LineNumberASTNode`, `symbol` on `PrintSeparatorItemASTNode`; grammar updated.

**FMT-4 — Cut CLI integration:**

- `pascalli fmt` and `bubas fmt` commands in cut CLIs, language hardcoded, no `--language` flag.
- `CMakeLists.txt`: `target_sources(pascalli/bubas PRIVATE $<TARGET_OBJECTS:*_fmt>)`.
- `docs/cli/pascalli.md`: `fmt` section added. `docs/cli/bubas.md`: created.

**Validated:**

- `python tests/pascalli/fmt/run_fmt.py` → 3 passed.
- `python tests/bubas/fmt/run_fmt.py` → 4 passed.
- `pascalli fmt` / `bubas fmt` output identical to `bucle fmt --language pascalli/bubas`.
- `run_sem.py` → OK throughout (no regressions).

---
