<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# CLI/BUCLE-LAB-2 - `bulab` draws trees and reaches teachers

**Commit:** `8ae64038` (2026-10-30)

The second phase of the `CLI/BUCLE-LAB` campaign. Before it, `bulab` showed a
grammar's tree as box-drawn text or JSON only, no installation carried it, and
nothing taught a reader how to write the grammar it reads. It now draws the
tree as Graphviz DOT, a Mermaid flowchart, an SVG it lays out itself and an
offline HTML viewer; five starter grammars and a teaching guide come with it;
the BUCHAR image carries all three; and `bulab licence` states what a
redistributed `bulab` contains.

## Gates

Two gates, answered by the maintainer; their record is in `docs/visions.md`,
*A grammar is enough to see its tree*.

- **DG-BUCLE-LAB-2-A - three channels from one set of components.** The
  maintainer asked for a standalone `bulab` installer beyond the gate's
  options: `bulab` in the BUCHAR installer and zip, and a `bulab`-only signed
  zip and Inno Setup installer of its own. The standalone product comes from
  one CPack configuration with a product switch (`CPACK_BUCHAR_PRODUCT`), and
  was split into a new phase, `CLI/BUCLE-LAB-5`, because it roughly doubles
  the release-path work. This phase adds the components.
- **DG-BUCLE-LAB-2-B - `examples/bulab/` and `docs/howto/`.** The starters
  take the BUCHAR examples' shape, with `results/` under CC-BY-4.0 and a
  checker that compares it with the current `bulab`.

One decision followed from -B during the phase, also the maintainer's: an SVG
or HTML file under an example's `results/` must state its own SPDX tags
(`check_license_headers.py`, DG-LICENCE-I), and `bulab` could not. `bulab
parse` gained `--copyright` and `--licence` for `svg` and `html`, empty by
default, in the form BUCHAR's plot writers use. Rejected: a script that
inserts the tags, which makes a result differ from what `bulab` prints; and no
pictures in `results/`.

## What changed

| Piece | Where |
| --- | --- |
| The picture model: one box per node (type and scalars, a scalar cut at 32 characters), one edge per child labelled with its field | `lab/tree_layout.hpp/.cpp` (`make_picture`) |
| The tidy-tree layout, Buchheim-Juenger-Leipert with each pair's separation taken from the two boxes' widths, levels as tall as their tallest box | `lab/tree_layout.cpp` (`layout_picture`) |
| `--tree dot` and `--tree mermaid` | `lab/tree_render.cpp` |
| `--tree svg` and `--tree html`, and the derived source span of each node | `lab/tree_picture.cpp` |
| The source's token extents, from lexing it again with the parser's own specification | `lab/source_text.hpp/.cpp` |
| One spelling of a scalar and of a node's token for every view | `tree_model.hpp/.cpp` (`quoted`, `token_label`) |
| The views, the one-source rule, the tags | `commands/parse_command.cpp` |
| `bulab licence`; `version`'s pointer to it | `commands/licence_command.*`, `version_command.hpp/.cpp` (`VersionScope::Tool`) |
| Five starters and their checker | `examples/bulab/`, `tests/bulab/check_starters.py` |
| The teaching guide | `docs/howto/learn_grammars_with_bulab.md` |
| `bulab` and the starters in the image; the two pages in the shipped corpus | `install_set.py`, `shipped_docs.py`, `render_html_docs.py`, `check_shipped_commands.py`, `image_baseline.txt` |
| `bulab.exe` in NOTICE; its notice list checked as a subset of the compilers' | `NOTICE`, `tests/runtime/check_license_notices.py` |

**A node's highlight is derived, and the page says so.** A node records only
the token the parser stood on when it created the node, and that token's
start. The page lexes the source again for the tokens' ends - the lexer stands
just past a token when it returns it - and spans a node by rule: a leaf covers
its own token; a node created after its children covers its first child up to
the token before its own, since everything before its token had been read; a
node created on its first token covers that token up to its last child. The
first rule tried, "first to last token of the subtree", dropped the closing
bracket of `2 * (3 + 4)`. The end-of-file token carries the start of the last
real token, so a node created on `TK_EOF` is matched to the end-of-file entry
by name rather than by position.

The picture views refuse a grammar that builds no tree, and every view but
`text` takes one source, as `json` already did; both are usage errors, exit 2,
before any source is read.

## Coverage

`tests/bulab/run_bulab.py` runs 27 cases, 13 of them new: each new view of the
calc tree; the HTML view of an `item`/`next` chain under `--flatten`; one
value holding quotes, angle brackets, an ampersand, a hash and a non-ASCII
letter, through Mermaid, DOT and SVG; the tags in an SVG; and four usage
errors - a picture of a syntax-only grammar, `dot` with two sources, the tags
with `dot`, and `licence --help`. The full `licence` output names the
executable's directory and was checked by hand.

`tests/bulab/check_starters.py` regenerates or compares the 23 result files of
the five starters.

The HTML page's script was exercised in headless Edge on a probe copy that
clicks a node and folds another: eleven source segments highlighted, the
folded node's children and edges hidden, the readout naming the selected
node. Screenshots of the SVG and the page in light and dark themes were read
by eye; no case can see a script run.

## Files changed

- `CMakeLists.txt` - the new `bulab` sources.
- `NOTICE` - what `bulab.exe` contains.
- `include/bucle/cli/cmd/version_command.hpp`, `src/cli/cmd/version_command.cpp`
  - `VersionScope::Tool` points at `licence`.
- `src/tools/bulab/cli/main.cpp`, `commands/parse_command.cpp`; new
  `commands/licence_command.hpp/.cpp`.
- `src/tools/bulab/lab/tree_model.hpp/.cpp`, `tree_render.hpp/.cpp`; new
  `source_text.hpp/.cpp`, `tree_layout.hpp/.cpp`, `tree_picture.cpp`.
- New `examples/bulab/` - `README.md` and five starters with their `results/`.
- New `tests/bulab/check_starters.py`; 13 new cases under `tests/bulab/cases/`.
- `tests/docs/shipped_docs.py`, `render_html_docs.py`,
  `check_shipped_commands.py`; `tests/packaging/install_set.py`,
  `image_baseline.txt`; `tests/runtime/check_license_notices.py`.
- New `docs/howto/learn_grammars_with_bulab.md`; `docs/cli/bulab.md`.
- `docs/references/development/python_tooling_reference.md`,
  `python_tooling_at_situations.md`.
- `docs/references/phases/buchar-install.md` - DG-INSTALL-1-H amended.
- `docs/visions.md`, `docs/todo.md`, `docs/references/phases/cli-bucle-lab.md`,
  this log.

## Generated files regenerated

`bucle gen --language buchar|pascalli|bubas` into `out/generated/` before the
first Dev build; nothing generated changed and nothing was submitted. The
shipped documentation was re-rendered into `out/docs/html` for the image. The
starters' `results/` were written by `check_starters.py --write`.

## Validated

- Dev and Stable configured and built; the Dev log carries no warning, which
  proves little under `BUCLE_SILENCE_WARNINGS=ON`.
- `tests/bulab/run_bulab.py`: 27 of 27 on Dev and on Stable.
- `tests/bulab/check_starters.py`: 5 of 5 starters current, Dev and Stable.
- The image: `cmake --install` of the Dev tree into a scratch prefix, then
  `tests/packaging/check_install_image.py`: 16 checks, the oneMKL adapter
  skipped as not built. The baseline gained exactly the 39 new paths. Its
  writer also dropped the oneMKL adapter, absent from this image only because
  no SDK was named; that line was restored by hand.
- Inside the image, `bulab licence` found all 13 notices it names.
- `tests/runtime/check_license_notices.py`: 107 checks on Dev and Stable.
- `test.py run ... --strategy parity --jobs auto --build dev`: PASCALLI
  frontend 80 and compile 272, BUBAS frontend 30 and compile 147, BUCHAR
  frontend 201 and compile 1812; no failure.
- `test.py idempotence --build dev`: BUCHAR 66, PASCALLI 76, BUBAS 51 indexed
  files equal to the Stable tree.
- `check_doc_closure.py` and `check_shipped_commands.py` over 244 shipped
  pages, `scan_doc_constructs.py`, `check_license_headers.py`,
  `validate_agent_docs.py`, `git diff --check`, and a trailing-whitespace scan
  of the new files.
- Every grammar and output the guide shows was run with `bulab` first.

## Remaining risk

- **The legal text is a draft for the maintainer's review**: `bulab licence`'s
  summary - in particular that a page `bulab` writes, with this project's
  style sheet and script in it, may be passed on without mentioning the
  project - and NOTICE's paragraph on `bulab.exe`.
- **The page's script has no automated case.** It was driven once in headless
  Edge; a change to it is checked by eye.
- **A span is only as good as the token a node was created on.** A leaf
  created after its keyword, such as `Let` on its name, highlights only the
  name; the page says so. Correcting it would mean changing the parser's
  token-seeding mode, which is core's.
- **The text width in a box is estimated** at 0.6 em per character for a
  monospace font; a viewer without one, or a wide (CJK) character, can
  overrun a box.
- **The DOT view was not drawn by Graphviz**: this machine has none. Its syntax
  was read against the language reference; the Mermaid view was not drawn by
  Mermaid either.
- **Three questions were not settled here**: the class of the starters' CC-BY
  results under `web_export.py` (the site's export copies only
  `examples/buchar`), the site's download link (LAB-5), and the defect in
  `docs/howto/write_a_language_grammar.md`, queued with its code to be
  assigned.
