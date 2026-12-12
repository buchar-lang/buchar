# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Verify a rendered documentation tree as the image will carry it.

BUCLE/HELP-1 H5, and the check BUCHAR/INSTALL-2 S3 runs against the staged
image rather than writing a second one.

`check_doc_closure.py` answers the question in Markdown space: does every link
in a shipped page have a target in the shipped set. This answers it in the
image: does every `href`, `src` and `srcset` a rendered page actually emits
reach a file on disk, and does every `#anchor` reach an `id` that exists.

**The two are not the same question**, and the gap between them is where this
phase's one real divergence lived: the renderer and the closure check disagreed
about links into `examples/`, which the check accepted and the renderer could
not rewrite. A Markdown-space check cannot see that, because the defect is in
the mapping rather than in either corpus.

**It must run against the image layout, not the render output.**
DG-INSTALL-1-B puts `docs/` and `examples/` side by side at the image root, and
a shipped page links an example source with the same `../` steps that reached
it in the repository. Pointed at `out/docs/html-buchar` alone those links
resolve to nothing, correctly - there is no `examples/` beside it. `--stage`
builds the sibling layout in a temporary directory and checks there.

`--preview` builds the same layout in `out/docs/preview-<product>/`, checks it,
and keeps it, so a person can open `out/docs/preview-buchar/docs/index.html`
and see the figures the install image will show. It is a reading copy for review: rebuilt from the
render on every run, untracked, and read by nothing - the installer and the
web export never look at it.

Run:

    python tests/docs/check_rendered_image.py --stage
    python tests/docs/check_rendered_image.py --preview
    python tests/docs/check_rendered_image.py --root <installed image>/docs
    ... --product bglab   the bglab set (CLI/BUCLE-LAB-5): its render, its
                          starters beside it, and no agent bundle
"""

from pathlib import Path
import argparse
import re
import shutil
import sys
import tempfile

import check_doc_closure
import shipped_docs


ROOT = shipped_docs.repo_root()
DEFAULT_RENDER = ROOT / "out" / "docs" / "html-buchar"
DEFAULT_PREVIEW = ROOT / "out" / "docs" / "preview-buchar"
# DG-BUCLE-LAB-5-A: the bglab set renders and previews beside BUCHAR's.
PRODUCT_RENDER = {"buchar": DEFAULT_RENDER,
                  "bglab": ROOT / "out" / "docs" / "html-bglab"}
PRODUCT_PREVIEW = {"buchar": DEFAULT_PREVIEW,
                   "bglab": ROOT / "out" / "docs" / "preview-bglab"}

REFERENCE = re.compile(r'\b(?:href|src|srcset)="([^"]+)"')
ELEMENT_ID = re.compile(r'\sid="([^"]+)"')
EXTERNAL = re.compile(r"^(?:https?:|mailto:|data:|#|//)")
PLACEHOLDER = re.compile(r"\{\{[A-Z_]+\}\}")


def anchors(path: Path) -> set[str]:
    return set(ELEMENT_ID.findall(path.read_text(encoding="utf-8")))


def check(docs_root: Path, product: str = "buchar") -> list[str]:
    """Every defect in a rendered tree, as reader-facing messages."""
    problems: list[str] = []
    pages = sorted(docs_root.rglob("*.html"))
    if not pages:
        return [f"{docs_root}: no rendered pages found"]

    anchor_cache: dict[Path, set[str]] = {}
    references = 0

    for page in pages:
        text = page.read_text(encoding="utf-8")
        name = page.relative_to(docs_root).as_posix()

        for left in PLACEHOLDER.findall(text):
            problems.append(f"{name}: unfilled template placeholder {left}")

        for raw in REFERENCE.findall(text):
            if EXTERNAL.match(raw):
                continue
            references += 1
            path_part, _, anchor = raw.partition("#")
            target = (page.parent / path_part).resolve() if path_part else page
            if not target.exists():
                problems.append(f"{name}: '{raw}' reaches no file")
                continue
            if anchor and target.suffix == ".html":
                if target not in anchor_cache:
                    anchor_cache[target] = anchors(target)
                if anchor not in anchor_cache[target]:
                    problems.append(
                        f"{name}: '{raw}' reaches "
                        f"{target.relative_to(docs_root).as_posix()}, which "
                        f"has no element with that id")

        # A same-page anchor is checked against the page's own ids.
        for raw in REFERENCE.findall(text):
            if raw.startswith("#"):
                references += 1
                if page not in anchor_cache:
                    anchor_cache[page] = anchors(page)
                if raw[1:] not in anchor_cache[page]:
                    problems.append(f"{name}: '{raw}' has no such id")

    problems += check_markdown(docs_root, product)
    print(f"{len(pages)} pages, {references} local references checked")

    # The agent bundle is about writing BUCHAR; the bglab set has none.
    if product == "buchar":
        problems += check_agent_index(docs_root)
        problems += check_agent_bundle(docs_root)
    elif (docs_root / "for-ai").exists():
        problems.append("for-ai/: the bglab set carries no agent bundle")
    return problems


def check_agent_index(docs_root: Path) -> list[str]:
    """Every place `for-ai/buchar_ai_index.md` names must be where it says.

    The index maps the vocabulary an agent arrives with - `dictionary`,
    `lambda`, `derivative` - onto BUCHAR's spelling and the section that
    explains it. The synonyms are authored and nothing can check them; the
    targets are mechanical and everything can. A renamed heading must fail
    here rather than send an agent searching for text that is not there.

    DOCS/WEB-8: a target is `§ **<heading>**`, or `§ **<section> › <heading>**`
    for a heading that occurs more than once, and it resolves in the
    reference. DOCS/AIEVAL-1B: each target and each line of the listing names
    `file:first-last`, and an agent reads exactly those lines, so every range
    is recomputed here from the file the image carries and must agree, and
    the listing must name every section `INDEX_WHOLE_LINES` says it lists.
    """
    problems: list[str] = []
    folder = docs_root / "for-ai"
    index = folder / AGENT_INDEX
    missing = [name for name in (AGENT_INDEX,) + AGENT_BUNDLES
               if not (folder / name).is_file()]
    if missing:
        return [f"for-ai/{name}: missing" for name in missing]

    text = index.read_text(encoding="utf-8")
    for stale in ("G#", "../markdown/"):
        if stale in text:
            problems.append(f"for-ai/{AGENT_INDEX}: names '{stale}', a "
                            f"target outside the files a project copies")
    targets = re.findall(r"§ \*\*(.+?)\*\* `([\w.]+):(\d+)-(\d+)`", text)
    if not targets:
        return problems + [f"for-ai/{AGENT_INDEX}: names no targets; the "
                           f"table is not parsing"]

    # The first heading of a file is its title, not a section.
    sections = {name: check_doc_closure.heading_ranges(
                    (folder / name).read_text(encoding="utf-8"))[1:]
                for name in AGENT_BUNDLES}
    at = {name: {(first, last): titles
                 for _level, titles, first, last in found}
          for name, found in sections.items()}
    for raw, name, first, last in targets:
        scope, _, heading = raw.rpartition(" › ")
        titles = at.get(name, {}).get((int(first), int(last)))
        if (titles is None or titles[-1] != heading
                or (scope and titles[0] != scope)):
            problems.append(f"for-ai/{AGENT_INDEX}: '§ {raw}' names "
                            f"{name}:{first}-{last}, which is not that "
                            f"heading's section")

    listed = re.findall(r"^- ([\w.]+):(\d+)-(\d+) (.+)$", text, re.MULTILINE)
    for name, first, last, path in listed:
        titles = at.get(name, {}).get((int(first), int(last)))
        if titles is None or " › ".join(titles) != path:
            problems.append(f"for-ai/{AGENT_INDEX}: lists {name}:{first}-"
                            f"{last} as '{path}', which is not that section")
    named = {(name, int(first), int(last)) for name, first, last, _ in listed}
    for name, found in sections.items():
        absent = [first for _titles, first, last
                  in check_doc_closure.index_entries(
                      found, name == AGENT_BUNDLES[0])
                  if (name, first, last) not in named]
        if absent:
            problems.append(f"for-ai/{AGENT_INDEX}: leaves out {len(absent)} "
                            f"section(s) of {name}, the first at line "
                            f"{absent[0]}")
    return problems


# DG-WEB-9-B: the language, and the examples and benchmarks beside it, named
# by DG-AIEVAL-1B-B; the index names places in both.
AGENT_BUNDLES = ("buchar_ai_reference.md", "buchar_ai_anthology.md")
AGENT_INDEX = "buchar_ai_index.md"
# DG-AIEVAL-1B-C: the file an agent reads whole before writing. Read whole, it
# is worth having only while it is short; about 15k tokens is the limit.
AGENT_ESSENTIALS = "buchar_ai_essentials.md"
ESSENTIALS_BUDGET = 60_000
# DG-WEB-9-B as amended by DOCS/WEB-12: the language file is one an agent can
# mostly read. It was split from the examples to stay small, and BUCHAR by
# Example joined it after the guide (DG-WEB-11-C); a budget nobody checks is
# only a hope, so a file past it fails here. 500 KB until the `examples`
# command's pages met it with about 200 bytes to spare (DG-INSTALL-6-B).
LANGUAGE_BUNDLE_BUDGET = 525_000


def check_agent_bundle(docs_root: Path) -> list[str]:
    """Each bundle carries every code block exactly as a page does.

    DOCS/WEB-8. The bundle rewrites prose - headings drop a level, relative
    links become text - and that rewrite once ran inside code too, deleting
    the operands of every `@d[x](f)` on 317 lines. The shipped Markdown is
    proven byte-identical to the repository by `check_markdown`, so each
    block a bundle holds must be one of its blocks. The essentials' own page
    is not shipped, and every block it shows is a guide snippet or a book
    program, so the same rule holds for it.
    """
    tree = docs_root / "markdown"
    if not tree.is_dir():
        return []
    sources = [page.read_text(encoding="utf-8")
               for page in sorted(tree.rglob("*.md"))]
    problems: list[str] = []
    language = docs_root / "for-ai" / AGENT_BUNDLES[0]
    if language.is_file() and language.stat().st_size > LANGUAGE_BUNDLE_BUDGET:
        problems.append(
            f"for-ai/{AGENT_BUNDLES[0]}: {language.stat().st_size:,} bytes, "
            f"over the {LANGUAGE_BUNDLE_BUDGET:,} DG-WEB-9-B allows")
    essentials = docs_root / "for-ai" / AGENT_ESSENTIALS
    if essentials.is_file() and essentials.stat().st_size > ESSENTIALS_BUDGET:
        problems.append(
            f"for-ai/{AGENT_ESSENTIALS}: {essentials.stat().st_size:,} bytes, "
            f"over the {ESSENTIALS_BUDGET:,} DG-AIEVAL-1B-C allows")
    for name in AGENT_BUNDLES + (AGENT_ESSENTIALS,):
        bundle = docs_root / "for-ai" / name
        if not bundle.is_file():
            continue
        altered = check_doc_closure.altered_code(
            bundle.read_text(encoding="utf-8"), sources,
            check_doc_closure.fenced_blocks if name == AGENT_ESSENTIALS
            else check_doc_closure.code_blocks)
        if altered:
            problems.append(
                f"for-ai/{name}: {len(altered)} code block(s) differ from "
                f"every shipped page, the first:\n{altered[0][:400]}")
    return problems



def check_markdown(docs_root: Path, product: str = "buchar") -> list[str]:
    """The shipped Markdown must be the canonical text, byte for byte.

    DG-HELP-1-G3 ships the Markdown so an agent can read it and a user can copy
    it into their own project. That is only defensible while it is the
    *source* rather than a second copy of it: the moment the image carries
    Markdown that differs from the repository's, the drift DG-INSTALL-1-I
    refused is back, and the reader sees the copy. This check is what makes the
    property provable rather than asserted.
    """
    problems: list[str] = []
    tree = docs_root / "markdown"
    if not tree.is_dir():
        return [f"{docs_root}: no markdown/ tree; DG-HELP-1-G3 ships one"]

    for key in shipped_docs.rendered_page_keys(product):
        shipped = tree / key[len("docs/"):]
        if not shipped.is_file():
            problems.append(f"markdown/{key[len('docs/'):]}: not shipped, "
                            f"though the page is in the set")
            continue
        if shipped.read_bytes() != (ROOT / key).read_bytes():
            problems.append(
                f"markdown/{key[len('docs/'):]}: differs from {key}. The "
                f"shipped Markdown is the canonical text and nothing may "
                f"rewrite it at packaging.")
    if product != "buchar":
        return problems

    for name in AGENT_BUNDLES + (AGENT_INDEX, AGENT_ESSENTIALS, "AGENTS.md",
                                 "CLAUDE.md", "GEMINI.md", "README.md"):
        if not (docs_root / "for-ai" / name).is_file():
            problems.append(f"for-ai/{name}: missing")

    agents = docs_root / "for-ai" / "AGENTS.md"
    for name in ("CLAUDE.md", "GEMINI.md"):
        mirror = docs_root / "for-ai" / name
        if not (agents.is_file() and mirror.is_file()):
            continue
        # A mirror carries one extra comment saying what it is; the body
        # below the title must be identical, or the two drift in the way the
        # repository's own AGENTS.md/CLAUDE.md/GEMINI.md set exists to prevent.
        def body(path: Path) -> str:
            text = path.read_text(encoding="utf-8")
            return text[text.index("# Writing BUCHAR"):]
        if body(agents) != body(mirror):
            problems.append(f"for-ai/{name} is not a mirror of AGENTS.md")

    return problems


def stage(render: Path, into: Path | None = None,
          product: str = "buchar") -> Path:
    """Build the image's sibling layout, in a temporary directory or `into`.

    Only what a rendered page can reach is staged: the documentation tree and
    the examples the reading copy carries. Anything else in the image is
    BUCHAR/INSTALL-2 S2's to place and nothing here links it.

    `into` is the preview directory. It is replaced whole, so a page or a
    figure that left the render cannot survive in the preview.
    """
    if into is None:
        scratch = ROOT / "local" / "tmp"
        scratch.mkdir(parents=True, exist_ok=True)
        area = Path(tempfile.mkdtemp(prefix="bucle-docs-", dir=scratch))
    else:
        area = into
        if area.exists():
            shutil.rmtree(area)
        area.mkdir(parents=True)
    shutil.copytree(render, area / "docs")
    (area / "examples").mkdir()
    examples = shipped_docs.example_root(product)
    shutil.copytree(ROOT / examples,
                    area / "examples" / Path(examples).name)
    return area


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--root", type=Path,
                        help="the docs/ directory of an installed image")
    parser.add_argument("--stage", action="store_true",
                        help="stage the image layout from the render output "
                             "and check that")
    parser.add_argument("--preview", action="store_true",
                        help="stage the image layout into "
                             "out/docs/preview-<product>, check it, and keep "
                             "it for reading in a browser")
    parser.add_argument("--render", type=Path,
                        help="render output to stage, with one --product "
                             "(default: out/docs/html-<product>)")
    parser.add_argument("--product",
                        choices=tuple(shipped_docs.PRODUCTS) + ("all",),
                        default="all",
                        help="which documentation set the tree is (default "
                             "all: every product's render, with --stage or "
                             "--preview)")
    args = parser.parse_args()

    modes = [name for name, on in (("--root", args.root is not None),
                                   ("--stage", args.stage),
                                   ("--preview", args.preview)) if on]
    if len(modes) != 1:
        parser.error("pass exactly one of --stage, --preview, or "
                     "--root <image>/docs")
    if args.product != "all":
        return check_product(args.product, args.root, args.stage,
                             args.preview,
                             args.render or PRODUCT_RENDER[args.product])
    if args.root is not None or args.render is not None:
        parser.error("--root and --render name one product's tree; pass "
                     "--product buchar or --product bglab with them")
    failed = [product for product in shipped_docs.PRODUCTS
              if check_product(product, None, args.stage, args.preview,
                               PRODUCT_RENDER[product])]
    return 1 if failed else 0


def check_product(product: str, root: Path | None, stage_only: bool,
                  keep_preview: bool, render: Path) -> int:
    """Check one product's tree: an installed `root`, or its `render` staged
    in the image layout (and kept, with `keep_preview`)."""
    preview = PRODUCT_PREVIEW[product]
    print(f"== {product}")
    area = None
    try:
        if stage_only or keep_preview:
            if not render.is_dir():
                print(f"ERROR: {render} does not exist. Run "
                      f"render_html_docs.py first.")
                return 1
            if keep_preview:
                try:
                    stage(render, preview, product)
                except OSError as error:
                    print(f"ERROR: could not rebuild {preview} "
                          f"({error.strerror}). Close whatever holds a file "
                          f"in it and run again.")
                    return 1
                docs_root = preview / "docs"
            else:
                area = stage(render, product=product)
                docs_root = area / "docs"
        else:
            docs_root = root

        problems = check(docs_root, product)
    finally:
        if area is not None:
            shutil.rmtree(area, ignore_errors=True)

    for problem in problems:
        print(f"  {problem}")
    if problems:
        print(f"\nFAIL: {len(problems)} defect(s) in the rendered tree")
        return 1
    print("OK: every reference and anchor in the rendered tree resolves")
    if keep_preview:
        print(f"Preview: open {preview / 'docs' / 'index.html'}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
