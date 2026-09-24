<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: MIT -->

# BUCHAR runtime package for Vim and Neovim

This runtime package detects `.bu` and `.buex`, highlights BUCHAR's lexical
families, configures comments, indents `:` / `::` blocks, and supplies the
`:compiler buchar` diagnostic format. `:BucharCompile` saves and compiles the
current file, putting LLVM IR under `out/buchar` and filling the quickfix list;
use `:cnext` and `:cprevious` to move between diagnostics. It contains only
Vimscript understood by both editors; no plugin manager or network access is
required. `buchar` must be on `PATH` for the compiler command.

Validated baselines are Vim 9.2 and Neovim 0.11. Copy or link this directory as
a native `start` package, for example `pack/buchar/start/buchar`, then restart
the editor. Remove that directory to uninstall. See `docs/editors/buchar.md`
for platform-specific paths, clean-profile validation, and limitations.
