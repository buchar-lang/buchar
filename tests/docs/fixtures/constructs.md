<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../../../graphics/web/buchar_mark_on_dark_400.png">
  <img src="../../../graphics/web/buchar_mark_on_light_400.png" alt="The BUCHAR mark" width="84">
</picture>

# Every construct the shipped corpus uses

One fixture carrying each of the twenty construct kinds
`tests/docs/scan_doc_constructs.py` counts in the shipped set, so the renderer
is exercised on all of them without depending on a shipped page staying the
way it is today. The comment above is the SPDX header every page carries; the
`<picture>` block is the dark-mode mark contract.

## Headings, emphasis and inline code

Prose with **strong emphasis**, *emphasis*, `inline code`, and a
[link to the second fixture](second.md), one
[with an anchor](second.md#a-section-in-the-second-fixture), and one
[to a heading on this page](#tables).

## Fenced code

BUCHAR, which is 367 of the corpus's 404 fenced blocks:

```buchar
# A comment, then declarations of each kind.
let n: int = 10;
var total: quantity[m] = 0. m;
expr f := x^2. + 1.;

def energy(k: float, x: float) -> float:
    return 0.5 * k * x^2.
::

print(@d[x](energy(k, x)));
print(string[0..4]("hello world"));
let bits: int = (n << 2) xor (n >> 1) % 7;
let flag: bool = true;
```

PowerShell, the second most common:

```powershell
buchar compile main.bu --emit exe --out ./build
```

A block with no language, which must not be highlighted or altered:

```
  literal   text
    kept    as-is
```

Python, json, bash and text also appear in the corpus, and each must resolve
to a lexer rather than failing the render.

```python
import numpy as np
```

```bash
buchar licence
```

```json
{ "providers": ["superlu"] }
```

```text
ns_provider_unavailable
```

A bglab grammar, highlighted by the grammar language's own lexer:

```bg
#lexer identifiersCaseSensitive false
/* A sum /* nested */ of numbers. */
<sum> = # [ '+' <sum> ] : { CREATE RA Sum; SETA VALUE #; PUSH RA } , empty ;
```

## Tables

| Construct | Uses | Note |
| --- | --- | --- |
| pipe table row | 315 | the most common block after prose |
| table delimiter | 33 | one per table |
| `inline code` in a cell | - | must render as code, not as text |

## Lists

- An unordered item.
- A second, with a nested list:
  - nested one
  - nested two
- A third with `code` and **emphasis** in it.

1. An ordered item.
2. A second.
3. A third.

## An indented code block

The corpus uses these for displayed formulae - fifteen of them - and the
scanner found them only because it was written to fail on what it had not been
told about:

    dR/du_j  =  dR/du   (when j is the point itself)
             +  dR/du'  * w1_j / h
             +  dR/du'' * w2_j / h^2

Text after the block, so the block's end is exercised too.

## A block quote

> A quoted line, with `code` inside it.

---

The thematic break above separates this section from the next; the corpus uses
nine of them.

## A section whose title repeats

Content.

## A section whose title repeats

The second one must get a numbered anchor, because two headings with one title
cannot share an anchor and the closure check validates the numbering.
