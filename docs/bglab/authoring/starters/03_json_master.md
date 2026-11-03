<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../starters/03_json.md","starter":"examples/bglab/03_json"} -->
# 03 JSON

A subset of JSON: objects, arrays, strings, numbers without a sign, `true`,
`false` and `null`. Objects and arrays nest, so the grammar is recursive, and
both may be empty.

## What it shows

- **Recursion**: a `<value>` may be an `<object>` or an `<array>`, which hold
  `<value>`s.
- **Two kinds of list**, members and elements, each a chain of `Item` cells.
- **An empty list**: `[ ... ]?` takes the chain once or not at all, so `{}`
  and `[]` are values too.
- **Keywords as values**: `true`, `false` and `null` build a `Literal` node.

## The grammar

<!-- example-source {"file":"json.bg"} -->

## The program

<!-- example-source {"file":"input.txt"} -->

## The tree

```text
bglab parse json.bg input.txt --flatten
```

<!-- example-console {"file":"results/json.flat.txt"} -->

<!-- example-figure {"file":"results/json.svg","caption":"The JSON object as a tree of members and values"} -->

<!-- example-figure {"file":"results/json.html","caption":"The same tree beside the JSON text"} -->

## The grammar report

<!-- example-console {"file":"results/json.sets.txt","from":"LL(1):"} -->

## Things to try

- Allow a minus before a number, as JSON does.
- Write a program with a trailing comma, `[1, 2,]`, and read where `bglab`
  refuses it and what it expected there.
