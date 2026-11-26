# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Render the shipped documentation set to HTML (BUCLE/HELP-1 H2-H5).

DG-INSTALL-1-I resolved that the image ships HTML rendered once per release
rather than Markdown rendered on the reader's machine. This is that render. Its
output goes to `out/docs/html-buchar/`, which BUCHAR/INSTALL-2 S2's `docs` component
installs and DOCS/WEB-1 publishes - the same bytes to both, because *one
generator, two destinations* is what keeps the two from drifting.

**The output is derived and is never edited.** A defect in a page is fixed in
the Markdown under `docs/` and re-rendered. Nothing here is committed: `out/`
is untracked, and a committed HTML tree would restore exactly the second
authored copy DG-INSTALL-1-I refused.

What the resolved gates fixed:

* **-A1** markdown-it-py, pinned, on the packaging machine only.
* **-D1** one `all.html` carrying every page, so the browser's own find
  searches the corpus with no index and no script.
* **-F1** a reference that does not resolve fails the render.
* **-G1** the image carries HTML only.
* **-I1** BUCHAR fences are highlighted by a lexer derived from the compiler's
  own keyword table. `bg` fences, bglab's grammars, are highlighted the same
  way by `bg_lexer.py` (DOCS/BGLAB-2).
* **-K1** complete standalone documents, with `bucle:shell-*` injection points
  DOCS/WEB-1 wraps them in at publish rather than at render.

Anchors come from `check_doc_closure.heading_slug`, the same function the
closure check validates `#anchor` links against. Two definitions of one slug
would be a link that passes the check and dangles in the image.

Run:

    out\\venv-docs\\Scripts\\python.exe tests/docs/render_html_docs.py
                       every set, each to out/docs/html-<product>/
    ... --check        render to memory, write nothing, fail on any problem
    ... --product bglab   one set only, to out/docs/html-bglab/
    ... --product buchar --out <dir>   one set, somewhere else

**Two products, two sets (CLI/BUCLE-LAB-5, DG-BUCLE-LAB-5-A).** BUCHAR's set
is the default. `--product bglab` renders the grammar lab's own pages with
their own index, sidebar, mark and heading, and the canonical Markdown beside
them; it has no agent bundle, which is about writing BUCHAR. A page belongs to
one set, because a rendered page carries its set's sidebar.
"""

from pathlib import Path
import argparse
import html
import re
import shutil
import sys

from markdown_it import MarkdownIt
from pygments import highlight
from pygments.formatters import HtmlFormatter
from pygments.lexers import get_lexer_by_name
from pygments.token import Name
from pygments.util import ClassNotFound

import shipped_docs
import check_doc_closure
from check_doc_closure import heading_slug
from buchar_lexer import BucharLexer
from bg_lexer import BucleGrammarLexer


ROOT = shipped_docs.repo_root()
# The authored sources of the shipped documentation product: the page
# template, the stylesheet, and the agent drop-ins. They live under `docs/`
# rather than beside this script because they are hand-written material that
# ships, not test material - `docs/languages/buchar/authoring/` holds the
# guide masters on exactly the same principle.
ASSETS = ROOT / "docs" / "authoring"
DEFAULT_OUT = ROOT / "out" / "docs" / "html-buchar"

# Assets copied beside the pages, under `assets/` at the output root. The mark
# variants are the dark-mode contract graphics/logos/buchar/readme.md states:
# a mark's variant must match its ground, and the stylesheet keeps the grounds
# these two were drawn for.
STATIC_ASSETS = {
    "assets/docs.css": ASSETS / "docs.css",
    "assets/favicon.ico": ROOT / "graphics" / "web" / "favicon.ico",
    "assets/mark_on_light.png":
        ROOT / "graphics" / "web" / "buchar_mark_on_light_400.png",
    "assets/mark_on_dark.png":
        ROOT / "graphics" / "web" / "buchar_mark_on_dark_400.png",
}

# The bglab set's groups (DG-BUCLE-LAB-5-A), under the same rules. Its ids are
# export contract too: the site's bucle/bglab section links them
# (DG-BUCLE-LAB-5-B).
BGLAB_NAV_GROUPS = (
    ("Get started", "get-started", ("getting_started",)),
    ("Learn", "learn", ("learn_grammars_with_bglab", "grammar_patterns")),
    # DG-BGLAB-1-B: one page per starter, in course order; a flat group,
    # because ten pages need no index of their own.
    ("Starters", "starters", shipped_docs.BGLAB_STARTERS),
    ("Use", "use", ("grammar_language", "tree_instructions",
                    "when_bglab_refuses", "bglab")),
    ("Go deeper", "go-deeper", ("from_grammar_to_compiler",)),
)

# What differs between the two products' renders. `select_product` makes one
# of them current before anything is built; BUCHAR's is current by default.
PRODUCTS = {
    "buchar": {
        "brand": "BUCHAR",
        "nav": None,  # NAV_GROUPS, below
        "mark": "buchar",
        "favicon": "favicon.ico",
        "out": DEFAULT_OUT,
        "index_title": "BUCHAR documentation",
        "index_lead": "Everything in this release, rendered from the same "
                      "pages the repository authors.",
        "index_description": "Documentation for the BUCHAR scientific "
                             "computing language.",
        "agent_bundle": True,
    },
    "bglab": {
        "brand": "bglab",
        "nav": None,  # BGLAB_NAV_GROUPS, above
        # bglab has a mark of its own (BUCLE/GRAPHICS-3), so its pages carry
        # it, and its favicon, rather than BUCLE's or BUCHAR's.
        "mark": "bglab",
        "favicon": "favicon_bglab.ico",
        "out": ROOT / "out" / "docs" / "html-bglab",
        "index_title": "bglab documentation",
        "index_lead": "bglab, the BUCLE grammar lab: write an LL(1) grammar, "
                      "give it a source, and watch the syntax tree it builds. "
                      "Rendered from the same pages the repository authors.",
        "index_description": "Documentation for bglab, the BUCLE grammar lab.",
        "agent_bundle": False,
    },
}
PRODUCT = "buchar"

# How the sidebar and the index group the set (DG-WEB-10-A, A1): the shape of
# rust-lang.org/learn, plus BUCHAR's own For AI. Each group is (label, id,
# page stems). The id is the index heading's anchor, which the site's Learn
# hub links to, so it is part of the export contract: rename a label freely,
# never an id. Every shipped page that is not an example or a benchmark page
# is named by exactly one group, and every name is a shipped page -
# `nav_problems` refuses a render otherwise, so there is no "More" group for a
# forgotten page to fall into.
NAV_GROUPS = (
    ("Get started", "get-started",
     ("getting_started", "coming_from_python_matlab_fortran",
      "current_limits", "installed_editor_support")),
    ("Learn", "learn", ("buchar_ai_guide", "symbolic_workflows")),
    ("Use", "use",
     ("units_and_dimensions", "builtins", "linear_algebra",
      "finite_differences", "finite_volume_elements",
      "diagnostics_and_pitfalls",
      "buchar_style_contract", "performance", "buchar", "licence")),
    ("Go deeper", "go-deeper",
     ("front_end", "semantics_and_bir", "llvm_back_end", "jit",
      "enable_external_direct_solvers", "compiler-output")),
    ("For AI", "for-ai", ("using_an_ai_agent",)),
)
PRODUCTS["buchar"]["nav"] = NAV_GROUPS
PRODUCTS["bglab"]["nav"] = BGLAB_NAV_GROUPS
BUCHAR_NAV_GROUPS = NAV_GROUPS


def select_product(name: str) -> None:
    """Make one product's set current: its groups, its mark, its texts."""
    global PRODUCT, NAV_GROUPS, _EXAMPLE_KEYS
    profile = PRODUCTS[name]
    PRODUCT = name
    NAV_GROUPS = profile["nav"]
    _EXAMPLE_KEYS = None  # the next lookup reads this product's examples
    STATIC_ASSETS["assets/favicon.ico"] = (
        ROOT / "graphics" / "web" / profile["favicon"])
    mark = profile["mark"]
    STATIC_ASSETS["assets/mark_on_light.png"] = (
        ROOT / "graphics" / "web" / f"{mark}_mark_on_light_400.png")
    STATIC_ASSETS["assets/mark_on_dark.png"] = (
        ROOT / "graphics" / "web" / f"{mark}_mark_on_dark_400.png")


# The generated book, example and benchmark entries join these groups, after
# the pages the group names.
BOOK_GROUP = "learn"
EXAMPLES_GROUP = "learn"
BENCHMARKS_GROUP = "go-deeper"

# BUCHAR by Example (DOCS/WEB-11). A chapter is a folder `<nn>_<name>` and its
# number is its place, so the book needs no order file; the titles are
# DG-WEB-11-D's chapter list. A chapter folder this table does not name is
# refused rather than shown under a made-up title.
BOOK_PREFIX = "docs/languages/buchar/by_example/"
BOOK_INDEX = "languages/buchar/by_example/index.html"
BOOK_TITLE = "BUCHAR by Example"
BOOK_CHAPTER_TITLES = {
    "01_hello_world": "Hello world and formatted output",
    "02_primitives": "Primitives",
    "03_bindings": "Bindings",
    "04_custom_types": "Custom types",
    "05_conversions": "Conversions",
    "06_flow_of_control": "Flow of control",
    "07_functions": "Functions",
    "08_strings": "Strings",
    "09_collections": "Collections",
    "10_vectors_and_matrices": "Vectors and matrices",
    "11_units_and_dimensions": "Units and dimensions",
    "12_symbolic_computation": "Symbolic computation at compile time",
    "13_linear_systems": "Linear systems and sparse matrices",
    "14_finite_differences": "Finite differences",
    "15_modules": "Modules and the standard library",
    "16_status_values": "Status values instead of exceptions",
    "17_files_and_data": "Files and data",
    "18_plotting": "Plotting",
    "19_outside_world": "The command line and the outside world",
    "20_the_buchar_tool": "Using the buchar tool",
}

# The example pages are not named in NAV_GROUPS. A flat group served the six
# DG-WEB-1-N proved the format with and does not serve one page per published
# example, so the sidebar lists the bundles and the pages are reached through
# a generated examples index - built from the set it lists, as the
# documentation index is, so it cannot dangle or miss a page.
EXAMPLES_PREFIX = "docs/languages/buchar/examples/"
EXAMPLES_INDEX = "languages/buchar/examples/index.html"

# Bundle titles and one-line summaries, in shipped_docs.EXAMPLE_BUNDLES order.
EXAMPLE_BUNDLE_TITLES = {
    "basic": ("Basic programs",
              "The language itself: input, loops, records, collections, "
              "matching, functions and modules."),
    "physics": ("Physics",
                "Quantities whose dimensions the compiler checks, from a car "
                "trip to a bending beam."),
    "math": ("Mathematics",
             "Accuracy and its rate: root finding, quadrature, dense and "
             "sparse linear solves."),
    "symbolic": ("Symbolic computation",
                 "Derivatives, series, integrals, tables and linear systems "
                 "the compiler works out, checked at run time."),
    "data": ("Data",
             "Text and binary files written, read back and compared, and "
             "computed data plotted."),
    "pde": ("Partial differential equations",
            "Finite-difference models the compiler differentiates, steady "
            "and evolving in time."),
}

# The error pages (DOCS/WEB-13) are reached through their index, the
# diagnostics page the Use group names, which `render_snippet_docs.py` renders
# from the diagnostic registry - so no group names them, and the index cannot
# miss one. In the bundle they follow that index.
ERRORS_PREFIX = "docs/languages/buchar/errors/"
ERRORS_INDEX_STEM = "diagnostics_and_pitfalls"

# The benchmark pages (DOCS/WEB-3) are reached the way the example pages are:
# the sidebar lists the sets, and a generated benchmarks index lists the pages.
BENCHMARKS_PREFIX = "docs/languages/buchar/benchmarks/"
BENCHMARKS_INDEX = shipped_docs.BENCHMARK_PAGES + "/index.html"

# Set titles and one-line summaries, in shipped_docs.BENCHMARK_SETS order.
BENCHMARK_SET_TITLES = {
    "cross_language": ("Cross-language",
                       "One program written in BUCHAR, C++ and Python and "
                       "timed on one machine: integers, stencils, hash "
                       "tables, records, calls, complex arithmetic, "
                       "dispatch, dense linear algebra, graph search and "
                       "derivatives taken while compiling."),
    "buchar": ("BUCHAR against itself",
               "BUCHAR's own routes to one answer timed side by side: "
               "iterative methods, its native direct solver and external "
               "solver libraries."),
}

# A page whose own H1 is written for a repository reader, or whose file name
# reads better than its title in a navigation list.
# DG-HELP-1-G3: the order buchar_ai_reference.md concatenates its pages in. The
# Python comparison leads deliberately - an agent already knows Python, and the
# delta is what transfers that knowledge - and current_limits.md follows the
# guide rather than trailing the file, because an agent fluent in Python will
# otherwise invent features confidently and the limits page is what stops it.
BUNDLE_ORDER = (
    "coming_from_python_matlab_fortran",
    "buchar_ai_guide",
    "current_limits",
    "diagnostics_and_pitfalls",
    "buchar_style_contract",
    "units_and_dimensions",
    "builtins",
    "linear_algebra",
    "finite_differences",
    "symbolic_workflows",
    "performance",
    "getting_started",
    "buchar",
)

# DG-WEB-6-B as amended: the technology pages describe the compiler, not the
# language, so the bundle an agent writes BUCHAR from leaves them out. The page
# on giving an agent BUCHAR (DOCS/WEB-9) is written for the person doing the
# giving, and the agent already holds the AGENTS.md it shows.
BUNDLE_EXCLUDED_PREFIXES = ("docs/technology/",
                            "docs/languages/buchar/user/using_an_ai_agent.md")

# DG-7-28-D, A: a reference page that joins the anthology, after the example
# and benchmark pages and before the error pages, rather than the language
# file, whose budget it would pass. The language file keeps the guide section
# on the same module, and the index names the page's sections in both files.
ANTHOLOGY_REFERENCE_PAGES = (
    "docs/languages/buchar/reference/finite_volume_elements.md",
)

TITLE_OVERRIDE = {
    "buchar": "buchar",
    "compile": "buchar compile",
    "run": "buchar run",
    "lex": "buchar lex",
    "parse": "buchar parse",
    "licence": "buchar licence",
    "compiler-output": "What your compiled program carries",
}


class RenderError(Exception):
    """A defect that must stop the render (DG-HELP-1-F1)."""


# --- Paths ------------------------------------------------------------------

BASE = "docs/"   # repository prefix stripped from a page's output path;
                 # main() swaps it when rendering the fixture corpus.


def out_path(key: str, base: str | None = None) -> str:
    """Output path for a page, as a POSIX path under the output root.

    Every shipped page lives under `docs/`, so dropping that one segment keeps
    every relative link between pages resolving exactly as it did in the
    repository - only the extension changes. `base` is what a fixture corpus
    substitutes for it.
    """
    base = BASE if base is None else base
    assert key.startswith(base), (key, base)
    return key[len(base):].removesuffix(".md") + ".html"


def prefix_to_root(rel: str) -> str:
    """The relative prefix from an output page back to the output root."""
    depth = rel.count("/")
    return "../" * depth


# --- Markdown ---------------------------------------------------------------

def make_parser() -> MarkdownIt:
    """CommonMark, plus the two things the corpus measurably needs.

    H1c counted the shipped set: pipe tables (315 rows) and raw HTML blocks
    (the `<picture>` mark contract) are both in it and neither is in the
    CommonMark preset, so both are enabled deliberately rather than by taking a
    looser preset that would also turn on constructs the corpus does not use.
    """
    return MarkdownIt("commonmark", {"html": True, "typographer": False}) \
        .enable("table")


def highlight_code(code: str, language: str) -> str:
    if language == "buchar":
        lexer = BucharLexer()
    elif language == "bg":
        lexer = BucleGrammarLexer()
    elif language:
        try:
            lexer = get_lexer_by_name(language)
        except ClassNotFound:
            raise RenderError(
                f"fenced block marked '{language}', which no lexer handles. "
                f"Add one or use a language Pygments knows.")
    else:
        return f'<pre><code>{html.escape(code)}</code></pre>\n'
    body = highlight(code, lexer, HtmlFormatter(nowrap=True))
    return (f'<pre><code class="language-{html.escape(language)}">'
            f'{body}</code></pre>\n')


def render_body(md: MarkdownIt, source: str, key: str,
                link_map: dict[str, str]) -> tuple[str, list[tuple[int, str, str]]]:
    """Render one page, returning its HTML and its heading outline."""
    tokens = md.parse(source)
    outline: list[tuple[int, str, str]] = []
    seen: dict[str, int] = {}

    for index, token in enumerate(tokens):
        if token.type == "fence":
            token.meta = token.meta or {}
            token.meta["rendered"] = highlight_code(
                token.content, (token.info or "").strip().split()[0]
                if (token.info or "").strip() else "")
        elif token.type == "heading_open":
            text = tokens[index + 1].content
            slug = heading_slug(text)
            count = seen.get(slug, 0)
            seen[slug] = count + 1
            anchor = slug if count == 0 else f"{slug}-{count}"
            token.attrSet("id", anchor)
            outline.append((int(token.tag[1]), anchor, text))
        elif token.type in ("link_open", "image"):
            attr = "href" if token.type == "link_open" else "src"
            target = token.attrGet(attr)
            if target:
                token.attrSet(attr, rewrite(target, key, link_map))

    renderer = md.renderer

    def fence_rule(toks, idx, _options, _env):
        return toks[idx].meta["rendered"]

    def table_open(_toks, _idx, _options, _env):
        return '<div class="table-wrap"><table>\n'

    def table_close(_toks, _idx, _options, _env):
        return '</table></div>\n'

    def heading_open(toks, idx, options, env):
        token = toks[idx]
        anchor = token.attrGet("id")
        opened = renderer.renderToken(toks, idx, options, env)
        if token.tag in ("h2", "h3", "h4") and anchor:
            return opened
        return opened

    rules = dict(renderer.rules)
    rules["fence"] = fence_rule
    rules["table_open"] = table_open
    rules["table_close"] = table_close
    rules["heading_open"] = heading_open
    renderer.rules = rules

    body = renderer.render(tokens, md.options, {})
    body = rewrite_raw_html(body, key, link_map)
    body = add_heading_anchors(body)
    return body, outline


ANCHORLESS = re.compile(r'<h([2-4]) id="([^"]+)">')


def add_heading_anchors(body: str) -> str:
    """A self-link beside each section heading, so a reader can cite one."""
    return ANCHORLESS.sub(
        lambda m: f'<h{m.group(1)} id="{m.group(2)}">'
                  f'<a class="anchor" href="#{m.group(2)}" '
                  f'aria-label="Link to this section">#</a>',
        body)


RAW_ATTR = re.compile(r'\b(src|srcset|href)\s*=\s*"([^"]+)"')


def rewrite_raw_html(body: str, key: str, link_map: dict[str, str]) -> str:
    """Rewrite targets inside raw HTML blocks the parser passed through.

    The `<picture>` mark blocks are raw HTML, so their `srcset` and `src` never
    reach a link token. Leaving them alone would ship a page whose mark points
    three directories above the output root.
    """
    return RAW_ATTR.sub(
        lambda m: f'{m.group(1)}="{rewrite(m.group(2), key, link_map)}"', body)


def rewrite(target: str, key: str, link_map: dict[str, str]) -> str:
    """Map one reference from repository space into output space."""
    target = target.strip()
    if not target or check_doc_closure.EXTERNAL.match(target) \
            or target.startswith("#"):
        return target

    path_part, hashmark, anchor = target.partition("#")
    source_dir = (ROOT / key).parent
    resolved = (source_dir / path_part).resolve()
    try:
        rel = resolved.relative_to(ROOT).as_posix()
    except ValueError:
        raise RenderError(f"{key}: '{target}' resolves outside the repository")

    if rel in link_map:                        # another shipped page
        destination = link_map[rel]
    elif rel in ASSET_MAP:                     # an image we copy
        destination = ASSET_MAP[rel]
    elif rel in shipped_example_keys():
        # A shipped example file - its source, or a result an example page
        # shows (DG-WEB-1-M) - left exactly as written. DG-INSTALL-1-B's
        # flat layout puts `docs/` and `examples/` side by side at the image
        # root, which is their relationship in the repository too, and the
        # render strips only the `docs/` segment - so the number of `../`
        # steps that reached an example from a Markdown page reaches it from
        # the rendered page as well. Rewriting it would break it.
        return target
    elif (figure := shipped_docs.benchmark_figure_destination(rel)) is not None:
        # A benchmark figure (DG-WEB-3-A). `benchmarks/` does not ship, so the
        # figure is copied into the rendered tree beside its page, and the
        # build collects what this render referenced.
        _BENCHMARK_FIGURES[figure] = rel
        destination = figure
    else:
        raise RenderError(
            f"{key}: '{target}' is not in the shipped set and is not an "
            f"asset, so it cannot be linked from a rendered page")

    return prefix_to_root(out_path(key)) + destination + hashmark + anchor


def shipped_example_keys() -> frozenset[str]:
    """Example files the image carries, cached for the whole render."""
    global _EXAMPLE_KEYS
    if _EXAMPLE_KEYS is None:
        # The current product's: a bglab starter page embeds its starter's
        # figure, which the BUCHAR image does not carry (DG-BGLAB-1-B).
        _EXAMPLE_KEYS = frozenset(
            p.relative_to(ROOT).as_posix()
            for p in shipped_docs.example_files(PRODUCT))
    return _EXAMPLE_KEYS


_EXAMPLE_KEYS: frozenset[str] | None = None

# Output path -> repository path of every benchmark figure the current build
# referenced; `build` empties it, and copies what it holds.
_BENCHMARK_FIGURES: dict[str, str] = {}


ASSET_MAP: dict[str, str] = {
    "graphics/web/buchar_mark_on_light_400.png": "assets/mark_on_light.png",
    "graphics/web/buchar_mark_on_dark_400.png": "assets/mark_on_dark.png",
}


# --- Page assembly ----------------------------------------------------------

def page_title(key: str, outline: list[tuple[int, str, str]]) -> str:
    stem = Path(key).stem
    if stem in TITLE_OVERRIDE:
        return TITLE_OVERRIDE[stem]
    for level, _anchor, text in outline:
        if level == 1:
            return re.sub(r"`([^`]*)`", r"\1", text)
    return stem.replace("_", " ").capitalize()


def render_toc(outline: list[tuple[int, str, str]]) -> str:
    sections = [(lvl, a, t) for lvl, a, t in outline if lvl == 2]
    if len(sections) < 3:
        return ""
    items = "\n".join(
        f'<li><a href="#{a}">{html.escape(strip_inline(t))}</a></li>'
        for _lvl, a, t in sections)
    return (f'<nav class="toc" aria-label="On this page">\n'
            f'<p>On this page</p>\n<ul>\n{items}\n</ul>\n</nav>\n')


def strip_inline(text: str) -> str:
    text = re.sub(r"`([^`]*)`", r"\1", text)
    text = re.sub(r"!?\[([^\]]*)\]\([^)]*\)", r"\1", text)
    return re.sub(r"[*_]{1,3}([^*_]+)[*_]{1,3}", r"\1", text).strip()


def is_indexed_page(key: str) -> bool:
    """A page a generated index lists, rather than a group by name."""
    return (is_example_page(key) or is_benchmark_page(key)
            or is_book_page(key) or is_error_page(key))


def group_pages(keys: list[str], stems: tuple[str, ...]) -> list[str]:
    """The pages a group names, in the group's order."""
    grouped = [k for k in keys if not is_indexed_page(k)]
    return [k for stem in stems for k in grouped if Path(k).stem == stem]


def nav_problems(keys: list[str]) -> list[str]:
    """Where the groups and the shipped set disagree (DG-WEB-10-A).

    A page no group names would have no card and no sidebar entry; a name no
    shipped page answers is a group listing a page the reader does not have,
    which is how the Commands group came to name four pages after they left
    the set. Both are refused rather than rendered.
    """
    problems: list[str] = []
    pages = [k for k in keys if not is_indexed_page(k)]
    for label, _anchor, stems in NAV_GROUPS:
        for stem in stems:
            hits = [k for k in pages if Path(k).stem == stem]
            if len(hits) != 1:
                problems.append(f"group '{label}' names '{stem}', which "
                                f"{len(hits)} shipped pages answer")
    named = [k for _l, _a, stems in NAV_GROUPS
             for k in group_pages(keys, stems)]
    for key in pages:
        if named.count(key) != 1:
            problems.append(f"{key} is in {named.count(key)} groups; a "
                            f"shipped page is in exactly one")
    return problems


def render_nav(titles: dict[str, str], current: str,
               here: str | None = None) -> str:
    # `here` is the output path of a generated page with no source key - the
    # examples index - so its links can climb back to the root.
    keys = list(titles)
    book = [k for k in keys if is_book_page(k)]
    examples = [k for k in keys if is_example_page(k)]
    benchmarks = [k for k in keys if is_benchmark_page(k)]
    blocks = []
    for label, anchor, stems in NAV_GROUPS:
        items = [nav_item(k, titles, current, here)
                 for k in group_pages(keys, stems)]
        if anchor == BOOK_GROUP and book:
            items.append(render_book_nav(book, current, here))
        if anchor == EXAMPLES_GROUP and examples:
            items.append(render_example_nav(examples, current, here))
        if anchor == BENCHMARKS_GROUP and benchmarks:
            items.append(render_benchmark_nav(benchmarks, current, here))
        if items:
            blocks.append(f"<h2>{label}</h2>\n<ul>\n"
                          + "\n".join(items) + "\n</ul>")
    return "\n".join(blocks)


def nav_prefix(current: str, here: str | None) -> str:
    # `index.html` and `all.html` sit at the output root and have no source
    # page, so they pass an empty `current` and need no upward prefix.
    if here is not None:
        return prefix_to_root(here)
    return prefix_to_root(out_path(current)) if current else ""


def nav_item(key: str, titles: dict[str, str], current: str,
             here: str | None = None) -> str:
    prefix = nav_prefix(current, here)
    mark = ' aria-current="page"' if key == current else ""
    return (f'<li><a href="{prefix}{out_path(key)}"{mark}>'
            f'{html.escape(titles[key])}</a></li>')


def is_book_page(key: str) -> bool:
    return key.startswith(BOOK_PREFIX)


def book_chapter(key: str) -> str:
    return key[len(BOOK_PREFIX):].split("/", 1)[0]


def book_chapters(keys: list[str]) -> list[tuple[str, list[str]]]:
    """The book's pages by chapter: chapters and pages both by number."""
    pages = [k for k in keys if is_book_page(k)]
    chapters = sorted({book_chapter(k) for k in pages})
    unknown = [c for c in chapters if c not in BOOK_CHAPTER_TITLES]
    if unknown:
        raise RenderError(f"book chapter(s) with no title in "
                          f"BOOK_CHAPTER_TITLES: {unknown}")
    return [(c, sorted(k for k in pages if book_chapter(k) == c))
            for c in chapters]


def render_book_nav(book: list[str], current: str, here: str | None) -> str:
    """The book's entry of the Learn group: its contents, chapters beneath."""
    prefix = nav_prefix(current, here)
    index_mark = ' aria-current="page"' if here == BOOK_INDEX else ""
    mine = book_chapter(current) if is_book_page(current) else None
    items = []
    for chapter, _pages in book_chapters(book):
        mark = ' aria-current="true"' if chapter == mine else ""
        items.append(f'<li><a href="{prefix}{BOOK_INDEX}#{chapter}"{mark}>'
                     f'{html.escape(BOOK_CHAPTER_TITLES[chapter])}</a></li>')
    return (f'<li><a href="{prefix}{BOOK_INDEX}"{index_mark}>{BOOK_TITLE}</a>'
            "\n<ul>\n" + "\n".join(items) + "\n</ul></li>")


def book_pager(key: str, keys: list[str], titles: dict[str, str]) -> str:
    """Previous, contents and next, at the foot of a book page."""
    order = [k for _c, pages in book_chapters(keys) for k in pages]
    at = order.index(key)
    root = prefix_to_root(out_path(key))
    links = []
    if at > 0:
        before = order[at - 1]
        links.append(f'<a rel="prev" href="{root}{out_path(before)}">'
                     f'&larr; {html.escape(titles[before])}</a>')
    links.append(f'<a href="{root}{BOOK_INDEX}">Contents</a>')
    if at + 1 < len(order):
        after = order[at + 1]
        links.append(f'<a rel="next" href="{root}{out_path(after)}">'
                     f'{html.escape(titles[after])} &rarr;</a>')
    return (f'<nav class="book-pager" aria-label="{BOOK_TITLE}">'
            + "".join(links) + "</nav>")


def is_error_page(key: str) -> bool:
    return key.startswith(ERRORS_PREFIX)


def is_example_page(key: str) -> bool:
    return key.startswith(EXAMPLES_PREFIX)


def example_bundle(key: str) -> str:
    return key[len(EXAMPLES_PREFIX):].split("/", 1)[0]


def render_example_nav(examples: list[str], current: str,
                       here: str | None) -> str:
    """The examples entry of the Learn group: the index, its bundles beneath.

    An example page marks its own bundle, so a reader can see where in the set
    they are without the sidebar listing every page.
    """
    prefix = nav_prefix(current, here)
    index_mark = ' aria-current="page"' if here == EXAMPLES_INDEX else ""
    head = (f'<li><a href="{prefix}{EXAMPLES_INDEX}"{index_mark}>'
            f'All examples</a>')
    items = []
    present = {example_bundle(k) for k in examples}
    mine = example_bundle(current) if is_example_page(current) else None
    for bundle in shipped_docs.EXAMPLE_BUNDLES:
        if bundle not in present:
            continue
        mark = ' aria-current="true"' if bundle == mine else ""
        items.append(f'<li><a href="{prefix}{EXAMPLES_INDEX}#{bundle}"{mark}>'
                     f'{html.escape(EXAMPLE_BUNDLE_TITLES[bundle][0])}'
                     f'</a></li>')
    return head + "\n<ul>\n" + "\n".join(items) + "\n</ul></li>"


def is_benchmark_page(key: str) -> bool:
    return key.startswith(BENCHMARKS_PREFIX)


def benchmark_set(key: str) -> str:
    return key[len(BENCHMARKS_PREFIX):].split("/", 1)[0]


def render_benchmark_nav(benchmarks: list[str], current: str,
                         here: str | None) -> str:
    """The benchmarks entry of the Go deeper group: the index, its sets beneath."""
    prefix = nav_prefix(current, here)
    index_mark = ' aria-current="page"' if here == BENCHMARKS_INDEX else ""
    head = (f'<li><a href="{prefix}{BENCHMARKS_INDEX}"{index_mark}>'
            f'All benchmarks</a>')
    items = []
    present = {benchmark_set(k) for k in benchmarks}
    mine = benchmark_set(current) if is_benchmark_page(current) else None
    for name in shipped_docs.BENCHMARK_SETS:
        if name not in present:
            continue
        mark = ' aria-current="true"' if name == mine else ""
        items.append(f'<li><a href="{prefix}{BENCHMARKS_INDEX}#{name}"{mark}>'
                     f'{html.escape(BENCHMARK_SET_TITLES[name][0])}'
                     f'</a></li>')
    return head + "\n<ul>\n" + "\n".join(items) + "\n</ul></li>"


def first_paragraph(source: str) -> str:
    lines = check_doc_closure.strip_code(source.splitlines())
    for line in lines:
        text = line.strip()
        if text and not text.startswith(("#", "<", "|", "-", "*", ">")):
            return strip_inline(text)[:180]
    return PRODUCTS[PRODUCT]["index_title"] + "."


def fill(template: str, **values: str) -> str:
    # The product's name, in the offline header and the footer of every page.
    values.setdefault("PRODUCT", html.escape(PRODUCTS[PRODUCT]["brand"]))
    # One pass over the template, so only its own placeholders are tokens. A
    # value is page text and is never searched again: a page may show {{C}}.
    token = re.compile(r"\{\{([A-Z_]+)\}\}")
    left = set(token.findall(template)) - values.keys()
    if left:
        raise RenderError(f"template placeholder(s) never filled: {left}")
    # A token a value shows has its opening braces written as entities, so the
    # reader sees {{NAME}} and the image audit sees no unfilled placeholder.
    # Only that shape is encoded: every other {{ is left byte-identical. This
    # shape must match PLACEHOLDER in check_rendered_image.py.
    shown = re.compile(r"\{\{(?=[A-Z_]+\}\})")
    return token.sub(
        lambda match: shown.sub("&#123;&#123;", values[match.group(1)]),
        template)


# --- Driver -----------------------------------------------------------------

FIXTURES = "tests/docs/fixtures/"


def fixture_keys() -> list[str]:
    """The feature-fixture corpus the phase's validation requires.

    It exists so H2 is verifiable against a corpus this phase controls. The
    shipped set cannot serve that purpose on its own: its 49 out-of-set links
    are BUCHAR/INSTALL-2 S1's to repair, and until they are, no full render of
    it can succeed - so a renderer defect and an unrepaired corpus would be
    indistinguishable.
    """
    root = ROOT / FIXTURES
    return sorted((p.relative_to(ROOT).as_posix()
                   for p in root.glob("*.md")),
                  key=lambda k: (Path(k).stem != "constructs", k))


def build(version: str, keys: list[str] | None = None) -> dict[str, str]:
    """Render every page. Returns output path -> file contents."""
    if keys is None:
        keys = shipped_docs.rendered_page_keys(PRODUCT)
        problems = nav_problems(keys)
        if problems:
            raise RenderError("the groups and the shipped set disagree:\n  "
                              + "\n  ".join(problems))
    link_map = {key: out_path(key) for key in keys}
    _BENCHMARK_FIGURES.clear()
    md = make_parser()
    template = (ASSETS / "page.html").read_text(encoding="utf-8")

    sources = {key: (ROOT / key).read_text(encoding="utf-8") for key in keys}
    bodies: dict[str, tuple[str, list]] = {}
    for key in keys:
        bodies[key] = render_body(make_parser(), sources[key], key, link_map)

    titles = {key: page_title(key, bodies[key][1]) for key in keys}
    files: dict[str, str] = {}

    for key in keys:
        body, outline = bodies[key]
        rel = out_path(key)
        files[rel] = fill(
            template,
            SOURCE=key,
            PAGE_ID=Path(key).stem,
            TITLE=html.escape(titles[key]),
            DESCRIPTION=html.escape(first_paragraph(sources[key])),
            ROOT=prefix_to_root(rel),
            NAV=render_nav(titles, key),
            TOC=render_toc(outline),
            CONTENT=(body + book_pager(key, keys, titles)
                     if is_book_page(key) else body),
            VERSION=html.escape(version),
        )

    files["index.html"] = build_index(template, titles, sources, version)
    if any(is_book_page(k) for k in keys):
        files[BOOK_INDEX] = build_book_index(template, titles, sources,
                                             version)
    if any(is_example_page(k) for k in keys):
        files[EXAMPLES_INDEX] = build_examples_index(template, titles,
                                                     sources, version)
    if any(is_benchmark_page(k) for k in keys):
        files[BENCHMARKS_INDEX] = build_benchmarks_index(template, titles,
                                                         sources, version)
    for figure, rel in sorted(_BENCHMARK_FIGURES.items()):
        files[figure] = (ROOT / rel).read_text(encoding="utf-8")
    files["all.html"] = build_all(template, titles, bodies, version)
    if BASE == "docs/":
        files.update(markdown_payload(version))
    return files


def build_index(template: str, titles: dict[str, str],
                sources: dict[str, str], version: str) -> str:
    # One card per page, saying what the page says: its own lead sentence,
    # as the examples index does, not why the page is in the set - that is
    # `shipped_docs.REASON`, written for whoever changes the set.
    def card(href: str, title: str, summary: str) -> str:
        return (f'<li class="card"><a href="{href}">{html.escape(title)}</a>'
                f'<p>{html.escape(summary)}</p></li>')

    keys = list(titles)
    cards = []
    for label, anchor, stems in NAV_GROUPS:
        group = [card(out_path(k), titles[k], lead_sentence(sources[k]))
                 for k in group_pages(keys, stems)]
        extra: list[str] = []
        if anchor == BOOK_GROUP and book_chapters(keys):
            extra.append(f'<h3 id="by-example">{BOOK_TITLE}</h3>')
            extra.append('<ul class="card-grid">')
            for chapter, pages in book_chapters(keys):
                extra.append(card(f"{BOOK_INDEX}#{chapter}",
                                  BOOK_CHAPTER_TITLES[chapter],
                                  lead_sentence(sources[pages[0]])))
            extra.append("</ul>")
        if anchor == EXAMPLES_GROUP and example_bundles(titles):
            extra.append('<h3 id="examples">Examples</h3>')
            extra.append('<ul class="card-grid">')
            for bundle, pages in example_bundles(titles):
                name, summary = EXAMPLE_BUNDLE_TITLES[bundle]
                extra.append(card(f"{EXAMPLES_INDEX}#{bundle}", name,
                                  f"{summary} {len(pages)} programs."))
            extra.append("</ul>")
        if anchor == BENCHMARKS_GROUP and benchmark_sets(titles):
            extra.append('<h3 id="benchmarks">Benchmarks</h3>')
            extra.append('<ul class="card-grid">')
            for name, _pages in benchmark_sets(titles):
                title, summary = BENCHMARK_SET_TITLES[name]
                extra.append(card(f"{BENCHMARKS_INDEX}#{name}", title,
                                  summary))
            extra.append("</ul>")
        if not group and not extra:
            continue
        cards.append(f'<h2 id="{anchor}">{html.escape(label)}</h2>')
        if group:
            cards += ['<ul class="card-grid">', *group, "</ul>"]
        cards += extra
    profile = PRODUCTS[PRODUCT]
    content = (f"<h1>{html.escape(profile['index_title'])}</h1>\n"
               f"<p>{html.escape(profile['index_lead'])}</p>\n"
               + "\n".join(cards))
    return fill(template, SOURCE="tests/docs/render_html_docs.py",
                PAGE_ID="index", TITLE=html.escape(profile["index_title"]),
                DESCRIPTION=html.escape(profile["index_description"]),
                ROOT="", NAV=render_nav(titles, ""), TOC="",
                CONTENT=content, VERSION=html.escape(version))


def example_bundles(titles: dict[str, str]) -> list[tuple[str, list[str]]]:
    """The example pages grouped by bundle, in the shipped set's order."""
    grouped = []
    for bundle in shipped_docs.EXAMPLE_BUNDLES:
        pages = [k for k in titles
                 if is_example_page(k) and example_bundle(k) == bundle]
        if pages:
            grouped.append((bundle, pages))
    return grouped


def lead_sentence(source: str) -> str:
    """The first sentence of a page's first paragraph, inline markup removed.

    `first_paragraph` stops at the end of a source line, which serves a meta
    description and cuts an index card off mid-clause. It also reads through
    `strip_code`, which blanks inline code; a card keeps it as plain text,
    because an example page's opening often names a construct in backticks.
    The opening paragraph precedes every fence, so none needs skipping.
    """
    paragraph: list[str] = []
    for line in source.splitlines():
        text = line.strip()
        if not text:
            if paragraph:
                break
            continue
        if text.startswith(("#", "<", "|", "-", "*", ">")):
            if paragraph:
                break
            continue
        paragraph.append(text)
    # Not `strip_inline`: its emphasis rule reads the underscores of `P_2 to
    # P_5` as one emphasised span, and a card is plain text anyway.
    joined = re.sub(r"`([^`]*)`", r"\1", " ".join(paragraph))
    joined = re.sub(r"!?\[([^\]]*)\]\([^)]*\)", r"\1", joined)
    joined = re.sub(r"\*{1,3}([^*]+)\*{1,3}", r"\1", joined).strip()
    match = re.match(r"(.+?[.?!])(\s|$)", joined)
    return match.group(1) if match else joined


def build_examples_index(template: str, titles: dict[str, str],
                         sources: dict[str, str], version: str) -> str:
    """One card per example page, grouped by bundle (DOCS/EXAMPLES-1)."""
    base = EXAMPLES_INDEX.rsplit("/", 1)[0] + "/"
    outline = []
    parts = ["<h1>BUCHAR examples</h1>",
             "<p>Every example program in this release has a page: what it "
             "computes and why, its source, and the console output and "
             "figures it produced. The programs themselves are in the "
             "<code>examples/buchar</code> folder beside this documentation."
             "</p>"]
    for bundle, pages in example_bundles(titles):
        name, summary = EXAMPLE_BUNDLE_TITLES[bundle]
        outline.append((2, bundle, name))
        parts.append(f'<h2 id="{bundle}">{html.escape(name)}</h2>')
        parts.append(f"<p>{html.escape(summary)}</p>")
        parts.append('<ul class="card-grid">')
        for key in pages:
            parts.append(
                f'<li class="card"><a href="{out_path(key)[len(base):]}">'
                f'{html.escape(titles[key])}</a>'
                f'<p>{html.escape(lead_sentence(sources[key]))}</p></li>')
        parts.append("</ul>")
    return fill(template, SOURCE="tests/docs/render_html_docs.py",
                PAGE_ID="examples", TITLE="BUCHAR examples",
                DESCRIPTION="Every BUCHAR example program, explained, with "
                            "its source, output and figures.",
                ROOT=prefix_to_root(EXAMPLES_INDEX),
                NAV=render_nav(titles, "", EXAMPLES_INDEX),
                TOC=render_toc(outline), CONTENT="\n".join(parts),
                VERSION=html.escape(version))


def build_book_index(template: str, titles: dict[str, str],
                     sources: dict[str, str], version: str) -> str:
    """The book's contents: its chapters in order, a card per page."""
    base = BOOK_INDEX.rsplit("/", 1)[0] + "/"
    outline = []
    parts = [f"<h1>{BOOK_TITLE}</h1>",
             "<p>One idea per page, each shown as a whole program you can "
             "copy and run, followed by the output it prints and an activity "
             "to try. Every program is compiled and run, and its output "
             "compared, each time the compiler is tested.</p>"]
    for chapter, pages in book_chapters(list(titles)):
        name = BOOK_CHAPTER_TITLES[chapter]
        outline.append((2, chapter, name))
        parts.append(f'<h2 id="{chapter}">{html.escape(name)}</h2>')
        parts.append('<ul class="card-grid">')
        for key in pages:
            parts.append(
                f'<li class="card"><a href="{out_path(key)[len(base):]}">'
                f'{html.escape(titles[key])}</a>'
                f'<p>{html.escape(lead_sentence(sources[key]))}</p></li>')
        parts.append("</ul>")
    return fill(template, SOURCE="tests/docs/render_html_docs.py",
                PAGE_ID="by-example", TITLE=BOOK_TITLE,
                DESCRIPTION="BUCHAR taught one idea at a time, each as a "
                            "whole program with its output.",
                ROOT=prefix_to_root(BOOK_INDEX),
                NAV=render_nav(titles, "", BOOK_INDEX),
                TOC=render_toc(outline), CONTENT="\n".join(parts),
                VERSION=html.escape(version))


def benchmark_sets(titles: dict[str, str]) -> list[tuple[str, list[str]]]:
    """The benchmark pages grouped by set, in the shipped set's order."""
    grouped = []
    for name in shipped_docs.BENCHMARK_SETS:
        pages = [k for k in titles
                 if is_benchmark_page(k) and benchmark_set(k) == name]
        if pages:
            grouped.append((name, pages))
    return grouped


def build_benchmarks_index(template: str, titles: dict[str, str],
                           sources: dict[str, str], version: str) -> str:
    """One card per benchmark page, grouped by set (DOCS/WEB-3)."""
    base = BENCHMARKS_INDEX.rsplit("/", 1)[0] + "/"
    outline = []
    parts = ["<h1>BUCHAR benchmarks</h1>",
             "<p>How fast BUCHAR runs a program that another language also "
             "runs. Every figure is one machine's, recorded for this release, "
             "and every page shows the record that produced it.</p>"]
    for name, pages in benchmark_sets(titles):
        title, summary = BENCHMARK_SET_TITLES[name]
        outline.append((2, name, title))
        parts.append(f'<h2 id="{name}">{html.escape(title)}</h2>')
        parts.append(f"<p>{html.escape(summary)}</p>")
        parts.append('<ul class="card-grid">')
        for key in pages:
            parts.append(
                f'<li class="card"><a href="{out_path(key)[len(base):]}">'
                f'{html.escape(titles[key])}</a>'
                f'<p>{html.escape(lead_sentence(sources[key]))}</p></li>')
        parts.append("</ul>")
    return fill(template, SOURCE="tests/docs/render_html_docs.py",
                PAGE_ID="benchmarks", TITLE="BUCHAR benchmarks",
                DESCRIPTION="BUCHAR's speed against C++ and Python on the "
                            "same programs, with the record behind every "
                            "figure.",
                ROOT=prefix_to_root(BENCHMARKS_INDEX),
                NAV=render_nav(titles, "", BENCHMARKS_INDEX),
                TOC=render_toc(outline), CONTENT="\n".join(parts),
                VERSION=html.escape(version))


def build_all(template: str, titles: dict[str, str],
              bodies: dict[str, tuple[str, list]], version: str) -> str:
    """One page carrying the whole corpus, for the browser's own find (D1)."""
    title = PRODUCTS[PRODUCT]["index_title"]
    parts = [f"<h1>{html.escape(title)}, complete</h1>",
             "<p>Every page in one document, so your browser's find command "
             "searches all of it. Each section links to its own page.</p>"]
    for key in titles:
        body, _outline = bodies[key]
        # Depth changes: `all.html` is at the root, its sources are not.
        body = body.replace(f'href="{prefix_to_root(out_path(key))}',
                            'href="')
        body = body.replace(f'src="{prefix_to_root(out_path(key))}', 'src="')

        # Ids are namespaced rather than stripped. Twenty-two pages share one
        # document here, so `#usage` would be ambiguous four times over - but
        # deleting the ids instead leaves every same-page link on the page
        # pointing at nothing, which is what an earlier version of this did
        # and what the image check caught. Prefixing keeps both the uniqueness
        # and the links, and a reader searching one document stays in it.
        prefix = Path(key).stem
        body = re.sub(r'(\s)id="([^"]*)"',
                      lambda m: f'{m.group(1)}id="{prefix}--{m.group(2)}"',
                      body)
        body = re.sub(r'href="#([^"]*)"',
                      lambda m: f'href="#{prefix}--{m.group(1)}"', body)

        parts.append(f'<hr><h2 id="{prefix}"><a href="{out_path(key)}">'
                     f'{html.escape(titles[key])}</a></h2>')
        parts.append(body)
    return fill(template, SOURCE="tests/docs/render_html_docs.py",
                PAGE_ID="all", TITLE=f"{html.escape(title)}, complete",
                DESCRIPTION=f"The whole {html.escape(title)} on one "
                            "page.",
                ROOT="", NAV=render_nav(titles, ""), TOC="",
                CONTENT="\n".join(parts), VERSION=html.escape(version))


def markdown_payload(version: str) -> dict[str, str]:
    """The canonical Markdown the image carries, and the bundle built from it.

    DG-HELP-1-G3. The pages are copied **verbatim** - this is the canonical
    text, not a rendering of it, which is what makes shipping it different from
    the second authored copy DG-INSTALL-1-I refused. `check_rendered_image.py`
    asserts byte-identity with the repository source, so the property is proven
    rather than asserted.

    They ship because an agent reads Markdown far better than HTML, and because
    the reader is expected to copy them into their own project and point their
    agent at them.
    """
    files: dict[str, str] = {}
    for key in shipped_docs.rendered_page_keys(PRODUCT):
        files["markdown/" + key[len(BASE):]] =             (ROOT / key).read_text(encoding="utf-8")

    if not PRODUCTS[PRODUCT]["agent_bundle"]:
        return files
    language, examples = bundle_pages(shipped_docs.rendered_page_keys())
    files["for-ai/" + REFERENCE_FILE] = build_bundle(
        version, "bundle_header.md", language, REFERENCE_FILE)
    files["for-ai/" + ANTHOLOGY_FILE] = build_bundle(
        version, "examples_bundle_header.md", examples, ANTHOLOGY_FILE)
    files["for-ai/" + INDEX_FILE] = agent_index(
        version, files["for-ai/" + REFERENCE_FILE],
        files["for-ai/" + ANTHOLOGY_FILE])
    files["for-ai/" + ESSENTIALS_FILE] = build_bundle(
        version, "essentials_header.md", list(ESSENTIALS_PAGES),
        ESSENTIALS_FILE)
    for name in ("AGENTS.md", "README.md"):
        files["for-ai/" + name] = (ASSETS / "for-ai" / name)             .read_text(encoding="utf-8").replace("{{VERSION}}", version)

    # CLAUDE.md is generated from AGENTS.md rather than authored beside it.
    # Two hand-kept copies of one text drift, and this pair did within the
    # hour: the sentence naming the *other* file was edited in one and not the
    # other, which is the whole failure mode in miniature. One author, one
    # derivation, and the image check proves they still agree. GEMINI.md is
    # the same derivation under the name Gemini CLI looks for.
    for name, tool in MIRRORS.items():
        files["for-ai/" + name] = (MIRROR_NOTE.format(tool=tool)
                                   + files["for-ai/AGENTS.md"])
    return files


# The mirrors of AGENTS.md, each under the name one tool looks for.
MIRRORS = {"CLAUDE.md": "Claude Code", "GEMINI.md": "Gemini CLI"}
MIRROR_NOTE = ("<!-- Generated from AGENTS.md. Identical but for this note,\n"
               "     under the name {tool} looks for. Edit AGENTS.md. -->\n")

# DG-AIEVAL-1B-B: the files a project copies, named for what each is.
REFERENCE_FILE = "buchar_ai_reference.md"
ANTHOLOGY_FILE = "buchar_ai_anthology.md"
INDEX_FILE = "buchar_ai_index.md"
INDEX_TARGET = re.compile(r"§ \*\*(.+?)\*\*")
# DG-AIEVAL-1B-C: the file an agent reads whole before writing. Its first page
# is rendered from a snippet master for this file alone and is not a page of
# the shipped set; the two after it are, and travel here whole.
ESSENTIALS_FILE = "buchar_ai_essentials.md"
ESSENTIALS_PAGES = (
    "docs/languages/buchar/overview/buchar_ai_essentials.md",
    "docs/languages/buchar/user/coming_from_python_matlab_fortran.md",
    "docs/languages/buchar/user/current_limits.md",
)


def agent_index(version: str, reference: str, anthology: str) -> str:
    """The authored synonym tables, given line ranges, then every section.

    DG-AIEVAL-1B-A. The pilot's agents grepped the reference for its headings
    to find a section's lines - a search that also returns every comment of
    every program - and then read at guessed offsets. Each `§ **heading**` the
    authored file names now carries the range of that heading in the
    reference, and the listing after the tables carries every section of both
    files, one line each, so one search gives a `Read` its offset and length.
    The first heading of each file is its title, not a section, and is left
    out.
    """
    text = ((ASSETS / "for-ai" / INDEX_FILE).read_text(encoding="utf-8")
            .replace("{{VERSION}}", version))
    listed = {name: check_doc_closure.heading_ranges(body)[1:]
              for name, body in ((REFERENCE_FILE, reference),
                                 (ANTHOLOGY_FILE, anthology))}

    def ranged(match: re.Match) -> str:
        scope, _, heading = match.group(1).rpartition(" › ")
        hits = [(first, last)
                for _level, titles, first, last in listed[REFERENCE_FILE]
                if titles[-1] == heading and (not scope or titles[0] == scope)]
        if len(hits) != 1:
            raise RenderError(
                f"{INDEX_FILE}: '§ {match.group(1)}' names {len(hits)} "
                f"headings of {REFERENCE_FILE}; it must name one, qualified "
                f"as '<section> › <heading>' when the heading repeats")
        first, last = hits[0]
        return f"{match.group(0)} `{REFERENCE_FILE}:{first}-{last}`"

    parts = [INDEX_TARGET.sub(ranged, text).rstrip("\n") + "\n"]
    for name, note in (
            (REFERENCE_FILE, "The language: the guide, the book, the limits, "
                             "the diagnostics and the references."),
            (ANTHOLOGY_FILE, "Whole programs, each with its output, and one "
                             "page per error code. Only when this optional "
                             "file is beside this one.")):
        parts.append(f"\n## Every section of `{name}`\n\n{note}\n\n")
        parts += [f"- {name}:{first}-{last} {' › '.join(titles)}\n"
                  for titles, first, last in check_doc_closure.index_entries(
                      listed[name], name == REFERENCE_FILE)]
    return "".join(parts)


def bundle_pages(keys: list[str]) -> tuple[list[str], list[str]]:
    """The pages of the two bundles: the language's, in order, and the rest.

    DG-WEB-9-B, B1. One file of 1.66 MB was three quarters example pages, so
    an agent read the language by search and never as a document. The language
    - guide, limits, diagnostics, references, the command - is one file an
    agent can mostly read; the example and benchmark pages are a second file
    beside it, one copy away, in the shipped set's own order.
    """
    keys = [k for k in keys if not k.startswith(BUNDLE_EXCLUDED_PREFIXES)]
    examples = [k for k in keys if is_example_page(k) or is_benchmark_page(k)]
    book = [k for _c, pages in book_chapters(keys) for k in pages]
    # DG-WEB-15-B, B1: an error page is a refused program and its repair, so
    # the pages follow the examples and benchmarks. The language file keeps
    # the index, whose table names every page and whose text names `buchar
    # explain`, which prints a page to an agent that has hit its code.
    errors = [k for k in keys if is_error_page(k)]
    references = [k for k in keys if k in ANTHOLOGY_REFERENCE_PAGES]
    language = [k for k in keys
                if k not in examples and k not in book and k not in errors
                and k not in references]
    by_stem = {Path(k).stem: k for k in language}
    ordered = [by_stem[s] for s in BUNDLE_ORDER if s in by_stem]
    ordered += [k for k in language if k not in ordered]
    # DG-WEB-11-C, C1: whole programs right after the guide that explains
    # them, because they are what an agent copies.
    guide = by_stem.get("buchar_ai_guide")
    at = ordered.index(guide) + 1 if guide in ordered else len(ordered)
    return ordered[:at] + book + ordered[at:], examples + references + errors


def build_bundle(version: str, header: str, keys: list[str],
                 name: str) -> str:
    """Pages as one Markdown file, for dropping into a project."""
    parts = [(ASSETS / "for-ai" / header)
             .read_text(encoding="utf-8").replace("{{VERSION}}", version)]
    sources, sections = [], []
    for key in keys:
        text = (ROOT / key).read_text(encoding="utf-8")
        sources.append(text)
        # Drop the SPDX/generated comment block: it says nothing to a reader
        # and the bundle states its licence once, in the header.
        text = re.sub(r"\A(?:<!--[^>]*-->\s*)+", "", text)
        sections.append(bundle_section(text,
                                       Path(key).stem.replace("_", " ")))
    # The contents list is the only clean table of contents: a search for
    # lines starting with `#` also finds every comment of every program.
    parts.append("\n\n**Contents.** One section per page, in this order:\n\n"
                 + "".join(f"- {heading}\n" for heading, _ in sections))
    parts += [section for _, section in sections]
    bundle = "".join(parts)
    altered = check_doc_closure.altered_code(bundle, sources)
    if altered:
        raise RenderError(
            f"{name} carries {len(altered)} code block(s) no source "
            f"page holds, the first:\n{altered[0][:400]}")
    return bundle


# A code span, which cannot cross a blank line. Its content is code.
INLINE_CODE = re.compile(r"(?<!`)(`+)(?!`)(?:(?!\n[ \t]*\n).)+?(?<!`)\1(?!`)",
                         re.DOTALL)


def bundle_section(text: str, fallback: str) -> tuple[str, str]:
    """One page as a section of a bundle: its title, and the section.

    Every page becomes a section of one document, so its headings drop one
    level and its relative links - which point at files the bundle does not
    carry - become plain text. The page's own H1 titles its section, so the
    bundle reads as a book rather than as a directory listing; it is taken
    before the demotion, and then removed, so the title is not repeated
    immediately beneath itself.

    **Only prose is rewritten** (DOCS/WEB-8). Code blocks and code spans are
    carried byte for byte: rewritten as text, `@d[x](f)` read as a link and
    lost its operand, and every `#` comment in a program became `##`.
    """
    runs = check_doc_closure.code_runs(text)
    heading = fallback
    for position, (code, run) in enumerate(runs):
        first = None if code else re.search(r"^# (.+)$", run, re.MULTILINE)
        if first:
            heading = strip_inline(first.group(1))
            runs[position] = (code, run[:first.start()] + run[first.end():])
            break

    def prose(run: str) -> str:
        run = re.sub(r"^(#+)( )", r"#\1\2", run, flags=re.MULTILINE)
        pieces, last = [], 0
        for span in INLINE_CODE.finditer(run):
            pieces.append(strip_relative_links(run[last:span.start()]))
            pieces.append(span.group(0))
            last = span.end()
        pieces.append(strip_relative_links(run[last:]))
        return "".join(pieces)

    body = "\n".join(run if code else prose(run) for code, run in runs)
    return heading, f"\n\n---\n\n# {heading}\n\n{body.strip()}\n"


def strip_relative_links(text: str) -> str:
    return re.sub(r"\[([^\]]+)\]\((?!https?:)[^)]+\)", r"\1", text)


def version_string() -> str:
    # DG-REPRO-B: `project(... VERSION)` is the one hand-set version. The call
    # spans several lines in CMakeLists.txt, so it is matched across them; read
    # a line at a time, it never matched, and every page said "development".
    text = (ROOT / "CMakeLists.txt").read_text(encoding="utf-8")
    match = re.search(r"^project\s*\([^)]*?\bVERSION\s+([0-9.]+)", text,
                      flags=re.MULTILINE)
    return match.group(1) if match else "development"


def show(path: Path) -> str:
    """A path for a message: repository-relative when it is inside the tree."""
    resolved = path.resolve()
    try:
        return resolved.relative_to(ROOT).as_posix()
    except ValueError:
        return str(resolved)


def write(files: dict[str, str], out: Path) -> int:
    """Write the corpus and prune what is no longer part of it.

    Deliberately not a delete-then-write. Removing the whole tree first fails
    on Windows whenever anything holds a handle inside it - an open editor, an
    indexer, a browser with a page loaded - and a render that cannot run
    because someone is *reading* its previous output is a poor tool. Writing
    over the files and then removing the ones that are no longer produced
    reaches the same state and only touches what it must.
    """
    written: set[Path] = set()

    for rel, text in files.items():
        target = out / rel
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_text(text, encoding="utf-8", newline="\n")
        written.add(target.resolve())

    for rel, src in STATIC_ASSETS.items():
        if not src.is_file():
            raise RenderError(f"asset missing: {src.relative_to(ROOT)}")
        target = out / rel
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(src, target)
        written.add(target.resolve())

    stale = [p for p in out.rglob("*")
             if p.is_file() and p.resolve() not in written]
    for path in stale:
        try:
            path.unlink()
        except OSError as error:
            raise RenderError(
                f"{path.relative_to(out).as_posix()} is no longer part of the "
                f"corpus but could not be removed ({error.strerror}). Close "
                f"whatever holds it and render again.")
    for directory in sorted((p for p in out.rglob("*") if p.is_dir()),
                            key=lambda p: -len(p.parts)):
        if not any(directory.iterdir()):
            directory.rmdir()

    return len(written)


SHELL_HEADER_BEGIN = "<!-- bucle:shell-header-begin "
SHELL_HEADER_END = "<!-- bucle:shell-header-end -->"


def shell_header_slot_holds_brand(page: str) -> bool:
    """True when `page` has exactly one header slot and the brand only in it."""
    if (page.count(SHELL_HEADER_BEGIN) != 1
            or page.count(SHELL_HEADER_END) != 1
            or "<!-- bucle:shell-header " in page):
        return False
    begin = page.index(SHELL_HEADER_BEGIN)
    end = page.index(SHELL_HEADER_END)
    return (begin < end and page.count('class="brand"') == 1
            and 'class="brand"' in page[begin:end])


BUNDLE_FIXTURE = ("# Page title\n\nProse [link](other.md) and `@d[x](f)` "
                  "inline.\n\n## Sub\n\n```buchar\n# comment\n"
                  "expr df(x) = @d[x](f);\n```\n")


def self_test() -> int:
    """Assert what the fixture corpus must produce (BUCLE/HELP-1 H2).

    These are properties rather than byte goldens. A golden would pin the exact
    span sequence Pygments emits, so a highlighter upgrade would fail the check
    for a reason that has nothing to do with the render being right; each
    assertion below names a construct the inventory found and states what must
    survive it.
    """
    global BASE
    BASE = FIXTURES
    try:
        files = build(version_string(), fixture_keys())
    except RenderError as error:
        print(f"SELF-TEST FAIL: render raised: {error}")
        return 1

    page = files["constructs.html"]
    second = files["second.html"]
    title, section = bundle_section(BUNDLE_FIXTURE, "fallback")
    # DG-WEB-10-A. The shipped set's own keys, and two defects made from them.
    shipped = shipped_docs.rendered_page_keys()
    limits = "docs/languages/buchar/user/current_limits.md"
    lone = {limits: "Current BUCHAR limits"}
    BASE = "docs/"   # these pages are shipped keys, not fixtures
    index = build_index((ASSETS / "page.html").read_text(encoding="utf-8"),
                        lone, {limits: "# T\n\nWhat does not exist. More."},
                        "0")
    nav = render_nav({limits: "Limits", EXAMPLES_PREFIX + "math/x.md": "X",
                      BENCHMARKS_PREFIX + "buchar/y.md": "Y"}, "")
    # DOCS/WEB-11: a two-chapter book, out of order, as keys.
    book = [BOOK_PREFIX + "11_units_and_dimensions/01_a.md",
            BOOK_PREFIX + "01_hello_world/02_b.md",
            BOOK_PREFIX + "01_hello_world/01_c.md"]
    book_titles = {k: Path(k).stem for k in book}
    pager = book_pager(book[1], book, book_titles)
    book_nav = render_nav(book_titles, book[0])
    try:
        book_chapters([BOOK_PREFIX + "99_unlisted/01_x.md"])
        unlisted_refused = False
    except RenderError:
        unlisted_refused = True
    # DOCS/AIEVAL-1B: an index target the reference does not hold.
    try:
        agent_index("0", "# Reference\n\n---\n\n# Elsewhere\n", "# A\n")
        unranged_refused = False
    except RenderError:
        unranged_refused = True
    # OTHER/HARN-16: a value that shows a placeholder, and one left unfilled.
    try:
        shown = fill("<p>{{CONTENT}}</p><b>{{PRODUCT}}</b>",
                     CONTENT="{{C}} {{PRODUCT}}")
    except RenderError:
        shown = ""
    # OTHER/PYTHON-TOOLING-1: a {{ that is not of the token's shape.
    braces = '<span class="p">{{</span>{{rhoc}}'
    try:
        kept = fill("<p>{{CONTENT}}</p>", CONTENT=braces)
    except RenderError:
        kept = ""
    try:
        fill("<p>{{CONTENT}}</p>")
        unfilled_refused = False
    except RenderError:
        unfilled_refused = True
    BASE = FIXTURES
    split = bundle_pages([
        EXAMPLES_PREFIX + "basic/01_hello.md",
        "docs/languages/buchar/user/current_limits.md",
        BENCHMARKS_PREFIX + "cross_language/nbody.md",
        "docs/technology/jit.md",
        "docs/languages/buchar/user/coming_from_python_matlab_fortran.md",
        "docs/languages/buchar/user/using_an_ai_agent.md",
    ])
    checks = [
        ("raw <picture> kept and its srcset rewritten",
         'srcset="assets/mark_on_dark.png"' in page),
        ("raw <img> src rewritten to the copied asset",
         'src="assets/mark_on_light.png"' in page),
        # The SPDX header survives as an HTML comment rather than being
        # dropped or escaped: invisible to a reader, and the licence marker
        # stays attached to the derived artefact as it is to the source.
        ("SPDX header preserved as a comment",
         "<!-- SPDX-FileCopyrightText" in page),
        ("SPDX header not escaped into visible text",
         "&lt;!-- SPDX" not in page),
        ("BUCHAR keyword highlighted",
         '<span class="k">let</span>' in page),
        ("BUCHAR type highlighted distinctly from keywords",
         '<span class="kt">quantity</span>' in page),
        ("BUCHAR symbolic operator highlighted",
         '<span class="nd">d</span>' in page),
        ("trailing-dot float lexed as a float",
         '<span class="mf">2.</span>' in page),
        # DOCS/WEB-18: operators come from the compiler's lexer spec.
        ("range dots left to the range operator, not to a float",
         '<span class="mi">0</span><span class="o">..</span>'
         '<span class="mi">4</span>' in page),
        ("BUCHAR shift, remainder and word operators highlighted",
         '<span class="o">&lt;&lt;</span>' in page
         and '<span class="o">%</span>' in page
         and '<span class="k">xor</span>' in page),
        ("multi-character operators lexed whole, foreign characters not",
         [(str(kind), value) for kind, value
          in BucharLexer().get_tokens("a << b >> c %= d >< e & f")
          if value.strip() and kind != Name]
         == [("Token.Operator", "<<"), ("Token.Operator", ">>"),
             ("Token.Operator", "%="), ("Token.Operator", "><"),
             ("Token.Text", "&")]),
        # DOCS/BGLAB-2: a grammar is coloured by bg_lexer.py.
        ("bglab grammar fence highlighted as a grammar",
         '<code class="language-bg">' in page),
        ("grammar nonterminal and terminal highlighted",
         '<span class="nf">&lt;sum&gt;</span>' in page
         and "<span class=\"s1\">'+'</span>" in page),
        ("grammar keyword and placeholder highlighted",
         '<span class="kc">empty</span>' in page
         and '<span class="kc">#</span>' in page),
        ("grammar directive taken whole, not as a placeholder",
         '<span class="kn">#lexer</span>' in page),
        ("grammar block comment nests",
         '<span class="cm">/* A sum /* nested */ of numbers. */</span>'
         in page),
        ("tree instructions highlighted inside the block",
         '<span class="k">CREATE</span>' in page
         and '<span class="nb">RA</span>' in page
         and '<span class="nc">Sum</span>' in page),
        ("unlabelled fence left unhighlighted",
         "<pre><code>" in page),
        ("indented code block preserved verbatim",
         "dR/du_j" in page and "<pre><code>" in page),
        ("pipe table rendered and wrapped for narrow screens",
         '<div class="table-wrap"><table>' in page),
        ("inline code inside a table cell stayed code",
         "<td><code>inline code</code>" in page),
        ("nested list rendered",
         page.count("<ul>") >= 2),
        ("ordered list rendered", "<ol>" in page),
        ("block quote rendered", "<blockquote>" in page),
        ("thematic break rendered", "<hr>" in page or "<hr />" in page),
        ("duplicate heading titles get numbered anchors",
         'id="a-section-whose-title-repeats"' in page
         and 'id="a-section-whose-title-repeats-1"' in page),
        ("heading carries a self-link anchor",
         'class="anchor" href="#tables"' in page),
        ("same-page anchor link preserved",
         'href="#tables"' in page),
        ("cross-page link rewritten to .html",
         'href="second.html"' in page),
        ("cross-page anchor link rewritten and kept",
         'href="second.html#a-section-in-the-second-fixture"' in page),
        ("the second fixture links back",
         'href="constructs.html"' in second),
        ("per-page contents emitted for a long page",
         'class="toc"' in page),
        ("shell injection points present for DOCS/WEB-1",
         "<!-- bucle:shell-head " in page
         and "<!-- bucle:shell-footer " in page),
        # DG-WEB-5-A, W3: the header is a slot whose default content is the
        # offline header, and a site replaces the whole slot. So on every page
        # the pair is there once and in order, the brand is inside it and
        # nowhere else - outside, the site would show it a second time - and
        # the single marker it replaced is gone, because a wrapper still
        # inserting at that one would keep the offline header beside its own.
        ("every page carries one header slot holding the only brand",
         all(shell_header_slot_holds_brand(text)
             for name, text in files.items() if name.endswith(".html"))),
        ("every template placeholder filled",
         "{{" not in page),
        ("a page may show a {{NAME}} token, its braces as entities",
         shown.startswith("<p>") and "</p><b>" in shown
         and not re.search(r"\{\{[A-Z_]+\}\}", shown)
         and html.unescape(shown[len("<p>"):shown.index("</p>")])
         == "{{C}} {{PRODUCT}}"
         and "{{" not in shown.split("</p>", 1)[1]
         and html.escape(PRODUCTS[PRODUCT]["brand"])
         in shown.split("</p>", 1)[1]),
        ("a {{ not of the token's shape passes through byte-identical",
         kept == f"<p>{braces}</p>"),
        ("a template placeholder with no value fails the render",
         unfilled_refused),
        ("all.html carries every page", "constructs.html" in files["all.html"]
         and "second.html" in files["all.html"]),
        ("all.html namespaces ids per page so none collides",
         files["all.html"].count('id="tables"') == 0
         and 'id="constructs--tables"' in files["all.html"]),
        ("all.html rewrites same-page links to the namespaced ids",
         'href="#constructs--tables"' in files["all.html"]),
        # The fixture corpus has no example pages, so the examples index is
        # checked through its two parts directly.
        ("an index card keeps inline code and underscores, ends at a sentence",
         lead_sentence("<!-- c -->\n# T\n\nThe `P_2` to `P_5` [run](a.md) "
                       "ends.\nThen more.\n") == "The P_2 to P_5 run ends."),
        ("the Examples group links each bundle into the examples index",
         'href="../../../languages/buchar/examples/index.html#math"'
         in render_example_nav([EXAMPLES_PREFIX + "math/x.md"], "",
                               EXAMPLES_INDEX)),
        ("the examples index marks itself current in its own sidebar",
         'index.html" aria-current="page">All examples'
         in render_example_nav([EXAMPLES_PREFIX + "math/x.md"], "",
                               EXAMPLES_INDEX)),
        # DOCS/WEB-3: the benchmark group and figures, checked the same way.
        ("the Benchmarks group links each set into the benchmarks index",
         'href="../../../languages/buchar/benchmarks/index.html'
         '#cross_language"'
         in render_benchmark_nav([BENCHMARKS_PREFIX + "cross_language/x.md"],
                                 "", BENCHMARKS_INDEX)),
        ("a benchmark figure renders beside its page",
         shipped_docs.benchmark_figure_destination(
             "benchmarks/cross_language/x/content/ratio.svg")
         == "languages/buchar/benchmarks/cross_language/x/ratio.svg"),
        # DOCS/WEB-8: the bundle rewrites prose and carries code untouched.
        ("a bundle section is titled by the page's H1, once",
         title == "Page title"
         and section.startswith("\n\n---\n\n# Page title\n\nProse")),
        ("a bundle section demotes a prose heading",
         "\n### Sub\n" in section),
        ("a bundle section turns a relative link into its text",
         "Prose link and" in section),
        ("a bundle section keeps a code span that looks like a link",
         "`@d[x](f)` inline" in section),
        ("a bundle section carries a fenced block byte for byte",
         "```buchar\n# comment\nexpr df(x) = @d[x](f);\n```" in section),
        ("a code block altered on its way into the bundle is reported",
         check_doc_closure.altered_code("```\n@dx\n```",
                                        ["```\n@d[x](f)\n```"])
         == ["```\n@dx\n```"]
         and not check_doc_closure.altered_code(section, [BUNDLE_FIXTURE])),
        # DG-WEB-10-A: one group per shipped page, ids the site links to,
        # and cards that describe the page rather than why it ships.
        ("every shipped page is in exactly one group, every name ships",
         not nav_problems(shipped)),
        ("a shipped page no group names is refused",
         nav_problems(shipped + ["docs/cli/compile.md"])),
        ("a group naming a page that does not ship is refused",
         nav_problems([k for k in shipped if Path(k).stem != "licence"])),
        ("an index group heading carries its stable id",
         '<h2 id="get-started">Get started</h2>' in index),
        ("an index card is the page's lead sentence, not its REASON",
         "<p>What does not exist.</p>" in index
         and shipped_docs.REASON[limits] not in index),
        ("the examples nest under Learn, the benchmarks under Go deeper",
         nav.index("<h2>Learn</h2>") < nav.index("All examples</a>\n<ul>")
         < nav.index("<h2>Go deeper</h2>")
         < nav.index("All benchmarks</a>\n<ul>")),
        ("no page falls into a catch-all group", "More" not in nav),
        # DOCS/WEB-11: the book's order is its chapter numbers, it sits in
        # Learn, and it follows the guide in the language bundle (C1).
        ("a book page links back and on, in chapter-number order",
         'rel="prev" href="../../../../languages/buchar/by_example/'
         '01_hello_world/01_c.html"' in pager
         and 'rel="next" href="../../../../languages/buchar/by_example/'
         '11_units_and_dimensions/01_a.html"' in pager),
        ("the book is an entry of Learn, its own chapter marked",
         book_nav.index("<h2>Learn</h2>") < book_nav.index(BOOK_TITLE)
         and 'index.html#11_units_and_dimensions" aria-current="true"'
         in book_nav),
        ("a chapter with no title is refused", unlisted_refused),
        ("the book follows the guide in the language bundle",
         bundle_pages(["docs/languages/buchar/overview/buchar_ai_guide.md",
                       "docs/languages/buchar/user/current_limits.md",
                       book[1], book[2]])[0]
         == ["docs/languages/buchar/overview/buchar_ai_guide.md",
             book[2], book[1],
             "docs/languages/buchar/user/current_limits.md"]),
        # DOCS/WEB-13: an error page has no group of its own. DG-WEB-15-B:
        # the language bundle keeps its index, and the page follows the
        # examples and benchmarks in the other bundle.
        ("an error page needs no group, as an indexed page",
         all(ERRORS_PREFIX not in problem for problem in nav_problems(
             ["docs/languages/buchar/user/current_limits.md",
              ERRORS_PREFIX + "B0001.md"]))),
        ("the error pages follow the examples, their index stays",
         bundle_pages(["docs/languages/buchar/user/current_limits.md",
                       "docs/languages/buchar/user/"
                       "diagnostics_and_pitfalls.md",
                       ERRORS_PREFIX + "B0001.md",
                       EXAMPLES_PREFIX + "basic/01_hello.md",
                       "docs/languages/buchar/reference/builtins.md"])
         == (["docs/languages/buchar/user/current_limits.md",
              "docs/languages/buchar/user/diagnostics_and_pitfalls.md",
              "docs/languages/buchar/reference/builtins.md"],
             [EXAMPLES_PREFIX + "basic/01_hello.md",
              ERRORS_PREFIX + "B0001.md"])),
        # DG-WEB-9-B: the language in one file, examples and benchmarks in
        # the other, neither carrying a page written for someone else.
        ("the language bundle holds the language pages, in bundle order",
         split[0] == ["docs/languages/buchar/user/"
                      "coming_from_python_matlab_fortran.md",
                      "docs/languages/buchar/user/current_limits.md"]),
        ("the examples bundle holds the example and benchmark pages",
         split[1] == [EXAMPLES_PREFIX + "basic/01_hello.md",
                      BENCHMARKS_PREFIX + "cross_language/nbody.md"]),
        ("an index target the reference does not hold fails the render",
         unranged_refused),
        ("only a content SVG of a shipped set is a benchmark figure",
         shipped_docs.benchmark_figure_destination(
             "benchmarks/cross_language/x/results/r.json") is None
         and shipped_docs.benchmark_figure_destination(
             "benchmarks/other_set/x/content/ratio.svg") is None),
    ]

    failures = [name for name, ok in checks if not ok]
    for name in failures:
        print(f"SELF-TEST FAIL: {name}")
    print(f"self-test: {len(checks)} assertions over "
          f"{len(files)} rendered pages, "
          f"{'all pass' if not failures else f'{len(failures)} FAILED'}")
    return 1 if failures else 0


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--out", type=Path,
                        help="output directory, with one --product (default: "
                             "out/docs/html-<product>)")
    parser.add_argument("--product", choices=sorted(PRODUCTS) + ["all"],
                        default="all",
                        help="which documentation set to render (default all: "
                             "every product, each to its own directory)")
    parser.add_argument("--check", action="store_true",
                        help="render to memory and write nothing")
    parser.add_argument("--self-test", action="store_true",
                        help="assert what the fixture corpus must produce")
    parser.add_argument("--fixtures", action="store_true",
                        help="render the feature-fixture corpus instead of "
                             "the shipped set")
    args = parser.parse_args()

    if args.self_test:
        return self_test()

    if args.product == "all":
        if args.out is not None or args.fixtures:
            print("ERROR: --out and --fixtures name one documentation set; "
                  "pass --product buchar or --product bglab with them")
            return 2
        for product in PRODUCTS:
            status = render_product(product, PRODUCTS[product]["out"],
                                    args.check, fixtures=False)
            if status:
                return status
        return 0
    return render_product(args.product,
                          args.out or PRODUCTS[args.product]["out"],
                          args.check, args.fixtures)


def render_product(product: str, out: Path, check: bool,
                   fixtures: bool) -> int:
    """Render one product's set to `out`, or to memory with `check`."""
    select_product(product)

    if fixtures:
        global BASE
        BASE = FIXTURES
        keys = fixture_keys()
        try:
            files = build(version_string(), keys)
        except RenderError as error:
            print(f"ERROR: {error}")
            return 1
        if check:
            print(f"OK: {len(files)} fixture pages render, nothing written")
            return 0
        written = write(files, out)
        print(f"OK: wrote {written} fixture files to "
              f"{show(out)}")
        return 0

    absent = shipped_docs.missing()
    if absent:
        for path in absent:
            print(f"ERROR: shipped set names '{path}', not in the tree")
        return 1

    # DG-HELP-1-F1: a reference that does not resolve fails the render, and
    # the closure check is the one implementation of that question. Every kind
    # blocks: an out-of-set link has no target in the image, so there is
    # nothing for the renderer to rewrite it to.
    findings = check_doc_closure.check(product=product)
    if findings:
        kinds: dict[str, int] = {}
        for finding in findings:
            kinds[finding.kind] = kinds.get(finding.kind, 0) + 1
        print("ERROR: the shipped set has references that do not resolve, so "
              "the render cannot rewrite them:")
        for kind in sorted(kinds):
            print(f"  {kind}: {kinds[kind]}")
        print("\nRun tests/docs/check_doc_closure.py for the list. Repairing "
              "them is BUCHAR/INSTALL-2 S1's: a link leaving the shipped set "
              "is repaired in the canonical page, or its target joins the set.")
        return 1

    try:
        files = build(version_string())
    except RenderError as error:
        print(f"ERROR: {error}")
        return 1

    if check:
        total = sum(len(t) for t in files.values())
        print(f"OK: {len(files)} {product} pages render, {total:,} bytes, "
              f"nothing written")
        return 0

    written = write(files, out)
    print(f"OK: wrote {written} files to "
          f"{show(out)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
