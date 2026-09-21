<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: MIT -->

# BUCHAR runtime package for Vim and Neovim

This runtime package detects `.bu` and `.buex`, highlights BUCHAR's lexical
families, configures comments, and indents `:` / `::` blocks. It contains only
Vimscript understood by both editors; no plugin manager or network access is
required.

Validated baselines are Vim 9.2 and Neovim 0.11. Copy or link this directory as
a native `start` package, for example `pack/buchar/start/buchar`, then restart
the editor. Remove that directory to uninstall. See `docs/editors/buchar.md`
for platform-specific paths, clean-profile validation, and limitations.
