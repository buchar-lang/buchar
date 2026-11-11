<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/BENCHMARK-10 - every reference row a record carries is drawn

**Commit:** `ea66acfe` (2026-11-11)

**Kind:** fix

`chudnovsky` runs a second reference row, the same series over BUCHAR's
builtin `bigint` (`pi_bigint.bu`), and the shared driver records it in the
record's `extra_references` since `BUCHAR/5-38`. `benchmarks/generate_content.py`
read only `reference`, so the row was measured, checked and recorded but
absent from `results.md`, `ratio.svg` and `seconds.svg`, and therefore from the
page and the web export that quote them.

The generator now draws every reference row in the record's order, the
`reference` first and then each extra one. A shared accessor yields one size's
rows and refuses a record whose size lacks a row its header names. A reference
that did not run shows its status, as a lane does.

- **`results.md`** carries one `(reference)` column per row, and the note names
  them all.
- **`ratio.svg`** draws them all below the one rule that sets references apart
  from the lanes.
- **`seconds.svg`** gives each its own series and legend entry.

References stay in the neutral grey and are never ranked. A second reference
takes the generator's existing *variant* treatment (a hollow diamond and a
translucent bar), so `STYLE` is unchanged. The ten benchmarks without an extra
row regenerate byte for byte.

The chudnovsky master's figure caption and closing sentence now name both
reference rows. The method page's table and the directory README's table give
chudnovsky's reference row as Python `int`, and BUCHAR's `bigint`.

The record was not re-made: it already held the row. `generate_content.py
--check`, `render_snippet_docs.py --check` and the preview web export's
"exported benchmark figures equal their content" check pass.
