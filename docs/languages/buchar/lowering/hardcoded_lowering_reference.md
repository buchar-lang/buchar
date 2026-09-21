<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Hardcoded Lowering Reference

Hardcoded lowering uses the generated `GeneratedLowerer` in
`languages/buchar/lowering/src/lowering_engine.cpp`. That file is submitted from
the generated output and must not be edited as the final source of truth.

The generated engine constructs the BUCHAR lowering context type declared in
`buchar_lower.json` and dispatches node hooks directly to generic lowering ops
or BUCHAR Tier C op functions.

## Update Rule

For node mapping changes, edit `buchar_lower.json`, regenerate, submit, rebuild,
and run the parity harness. For Tier C behavior changes, edit handwritten
BUCHAR lowering ops and keep dynamic dispatch equivalent.
