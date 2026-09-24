<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: MIT -->

# BUCHAR mode for GNU Emacs

`buchar-mode.el` provides `.bu` / `.buex` detection, Font Lock highlighting,
nested block and line comments, indentation for `:` / `::` blocks, and BUCHAR
compiler diagnostics in Compilation mode. `M-x buchar-compile` saves and
compiles the current file into `out/buchar`; `M-g n` and `M-g p` visit the next
and previous diagnostic. Customize `buchar-compiler` when the executable is not
on `PATH`. The mode is a single source package with no dependencies beyond GNU
Emacs 27.1 or newer.

For a source installation, copy the file into a directory on `load-path` and
add `(require 'buchar-mode)` to the Emacs initialization file. Byte compilation
is optional; the repository script writes the compiled file under `out/`:

```powershell
powershell -ExecutionPolicy Bypass -File src/scripts/windows/editors/emacs/build_package.ps1
```

Delete the copied source/byte-code and remove the `require` line to uninstall.
See `docs/editors/buchar.md` for clean-profile validation and customization.
