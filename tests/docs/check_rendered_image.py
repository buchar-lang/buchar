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
it in the repository. Pointed at `out/docs/html` alone those links resolve to
nothing, correctly - there is no `examples/` beside it. `--stage` builds the
sibling layout in a temporary directory and checks there.

`--preview` builds the same layout in `out/docs/preview/`, checks it, and keeps
it, so a person can open `out/docs/preview/docs/index.html` and see the figures
the install image will show. It is a reading copy for review: rebuilt from the
render on every run, untracked, and read by nothing - the installer and the
web export never look at it.

Run:

    python tests/docs/check_rendered_image.py --stage
    python tests/docs/check_rendered_image.py --preview
    python tests/docs/check_rendered_image.py --root <installed image>/docs
"""

from pathlib import Path
import argparse
import re
import shutil
import sys
import tempfile

import shipped_docs


ROOT = shipped_docs.repo_root()
DEFAULT_RENDER = ROOT / "out" / "docs" / "html"
DEFAULT_PREVIEW = ROOT / "out" / "docs" / "preview"

REFERENCE = re.compile(r'\b(?:href|src|srcset)="([^"]+)"')
ELEMENT_ID = re.compile(r'\sid="([^"]+)"')
EXTERNAL = re.compile(r"^(?:https?:|mailto:|data:|#|//)")
PLACEHOLDER = re.compile(r"\{\{[A-Z_]+\}\}")


def anchors(path: Path) -> set[str]:
    return set(ELEMENT_ID.findall(path.read_text(encoding="utf-8")))


def check(docs_root: Path) -> list[str]:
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

    problems += check_markdown(docs_root)
    print(f"{len(pages)} pages, {references} local references checked")

    problems += check_agent_index(docs_root)
    return problems


def check_agent_index(docs_root: Path) -> list[str]:
    """Every target `for-ai/index.md` names must exist.

    The index maps the vocabulary an agent arrives with - `dictionary`,
    `lambda`, `derivative` - onto BUCHAR's spelling and the section that
    explains it. The synonyms are authored and nothing can check them; the
    targets are mechanical and everything can. A renamed heading must fail
    here rather than send an agent to an anchor that stopped existing.
    """
    problems: list[str] = []
    index = docs_root / "for-ai" / "index.md"
    if not index.is_file():
        return ["for-ai/index.md: missing"]

    text = index.read_text(encoding="utf-8")
    guide = "../markdown/languages/buchar/overview/buchar_ai_guide.md"
    targets = re.findall(r"(?:^|[\s,(])(G#[\w-]+|\.\./markdown/[\w./-]+"
                         r"(?:#[\w-]+)?)", text, flags=re.MULTILINE)
    if not targets:
        return ["for-ai/index.md: names no targets; the table is not parsing"]

    cache: dict[Path, set[str]] = {}
    for raw in targets:
        spec = guide + raw[1:] if raw.startswith("G#") else raw
        path_part, _, anchor = spec.partition("#")
        page = (index.parent / path_part).resolve()
        if not page.is_file():
            problems.append(f"for-ai/index.md: '{raw}' names no file")
            continue
        if not anchor:
            continue
        if page not in cache:
            cache[page] = _markdown_anchors(page)
        if anchor not in cache[page]:
            problems.append(
                f"for-ai/index.md: '{raw}' names an anchor "
                f"{path_part} does not produce")
    return problems


def _markdown_anchors(page: Path) -> set[str]:
    """Anchors a shipped Markdown page produces, by the renderer's own rule."""
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    from check_doc_closure import headings
    return headings(page)



def check_markdown(docs_root: Path) -> list[str]:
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

    for key in shipped_docs.rendered_page_keys():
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

    for name in ("buchar-for-ai.md", "AGENTS.md", "CLAUDE.md", "README.md"):
        if not (docs_root / "for-ai" / name).is_file():
            problems.append(f"for-ai/{name}: missing")

    agents = docs_root / "for-ai" / "AGENTS.md"
    claude = docs_root / "for-ai" / "CLAUDE.md"
    if agents.is_file() and claude.is_file():
        # The mirror carries one extra comment saying what it is; the body
        # below the title must be identical, or the two drift in the way the
        # repository's own AGENTS.md/CLAUDE.md pair exists to prevent.
        def body(path: Path) -> str:
            text = path.read_text(encoding="utf-8")
            return text[text.index("# Writing BUCHAR"):]
        if body(agents) != body(claude):
            problems.append("for-ai/CLAUDE.md is not a mirror of AGENTS.md")

    return problems


def stage(render: Path, into: Path | None = None) -> Path:
    """Build the image's sibling layout, in a temporary directory or `into`.

    Only what a rendered page can reach is staged: the documentation tree and
    the examples the reading copy carries. Anything else in the image is
    BUCHAR/INSTALL-2 S2's to place and nothing here links it.

    `into` is the preview directory. It is replaced whole, so a page or a
    figure that left the render cannot survive in the preview.
    """
    if into is None:
        area = Path(tempfile.mkdtemp(prefix="bucle-docs-", dir=ROOT / "out"))
    else:
        area = into
        if area.exists():
            shutil.rmtree(area)
        area.mkdir(parents=True)
    shutil.copytree(render, area / "docs")
    (area / "examples").mkdir()
    shutil.copytree(ROOT / shipped_docs.EXAMPLE_ROOT,
                    area / "examples" / Path(shipped_docs.EXAMPLE_ROOT).name)
    return area


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--root", type=Path,
                        help="the docs/ directory of an installed image")
    parser.add_argument("--stage", action="store_true",
                        help="stage the image layout from the render output "
                             "and check that")
    parser.add_argument("--preview", action="store_true",
                        help="stage the image layout into out/docs/preview, "
                             "check it, and keep it for reading in a browser")
    parser.add_argument("--render", type=Path, default=DEFAULT_RENDER,
                        help="render output to stage (default: out/docs/html)")
    args = parser.parse_args()

    modes = [name for name, on in (("--root", args.root is not None),
                                   ("--stage", args.stage),
                                   ("--preview", args.preview)) if on]
    if len(modes) != 1:
        parser.error("pass exactly one of --stage, --preview, or "
                     "--root <image>/docs")

    area = None
    try:
        if args.stage or args.preview:
            if not args.render.is_dir():
                print(f"ERROR: {args.render} does not exist. Run "
                      f"render_html_docs.py first.")
                return 1
            if args.preview:
                try:
                    stage(args.render, DEFAULT_PREVIEW)
                except OSError as error:
                    print(f"ERROR: could not rebuild {DEFAULT_PREVIEW} "
                          f"({error.strerror}). Close whatever holds a file "
                          f"in it and run again.")
                    return 1
                docs_root = DEFAULT_PREVIEW / "docs"
            else:
                area = stage(args.render)
                docs_root = area / "docs"
        else:
            docs_root = args.root

        problems = check(docs_root)
    finally:
        if area is not None:
            shutil.rmtree(area, ignore_errors=True)

    for problem in problems:
        print(f"  {problem}")
    if problems:
        print(f"\nFAIL: {len(problems)} defect(s) in the rendered tree")
        return 1
    print("OK: every reference and anchor in the rendered tree resolves")
    if args.preview:
        print(f"Preview: open {DEFAULT_PREVIEW / 'docs' / 'index.html'}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
