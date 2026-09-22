<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Bubas

## Bubas — BUBAS’s Ultrasimple BUCLE Applied Syntax

> A TinyBASIC-inspired learning demo with nostalgic ZX Spectrum flavour that teaches language implementation on BUCLE.

Bubas is an **instructional reference implementation**: minimal yet real,
showing how to go from grammar files through AST assembly to generated,
hard-coded parsers on the BUCLE chassis. Its line numbers and `GOTO` are
dispatched by a state machine, which is how it keeps the chassis general.

This directory is the implementation. The reader's documentation is
[`docs/languages/bubas/readme.md`](../../docs/languages/bubas/readme.md).
