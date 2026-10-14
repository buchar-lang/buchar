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

Copy the file into a directory on `load-path` and add `(require 'buchar-mode)`
to the Emacs initialization file. The mode loads from source; byte compilation
is optional, with `M-x byte-compile-file`.

Delete the copied file, and its `.elc` if you compiled one, and remove the
`require` line to uninstall. A BUCHAR installation's documentation gives the
full steps under *Editor support in your BUCHAR installation*, section
*GNU Emacs*.
