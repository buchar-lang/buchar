<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0006.md"} -->
# B0006: an assoc initializer entry is not a unique key-value pair

Each entry of an `assoc` literal is a `(key, value)` pair of exactly two
items, and no two entries may have the same key.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0006_bad/main.bu","outcome":"compile-error","code":"B0006"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0006_bad/main.bu"} -->

## Why

An `assoc` holds one value for each key, and the literal gives the key
`404` twice, once with `"Not Found"` and once with `"Gone"`. One of the two
values would be lost, so the literal is refused rather than keeping either
silently. A string key is compared the same way, so `("http", 80)` and
`("http", 8080)` are refused together, and so is a `let` constant that names
an integer or string literal already used as a key. A repeated key the
compiler cannot evaluate while compiling, such as a `var`, stops the program
when the literal is built instead. The same code reports an entry that is
not a two-item `(key, value)` pair.

## The repair

Give each entry its own key; `"Gone"` is status `410`:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0006_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
