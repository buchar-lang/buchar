<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Documentation Toolchain Setup

How to put the Python packages `BUCLE/HELP-1` needs on a packaging machine, and
how to prove they work before relying on them. This is a **machine setup**
record, not a build step: nothing in `CMakeLists.txt` reads it, the compiler
builds and tests without it, and every other check under `tests/docs/` runs on
the standard library alone.

Related references:

* [Work Tracking Contract](work_tracking_contract.md)
* [LLVM-MinGW Toolchain Setup](llvm_mingw_toolchain_setup.md) — the same kind
  of record for the compiler's own toolchain
* `docs/references/development/logs/bucle-help-1.md` — the phase, and DG-HELP-1-A's
  resolution, which is why a dependency exists at all

## What this is for, and what it is not

`BUCLE/HELP-1` renders the shipped Markdown documentation to HTML once per
release. DG-HELP-1-A resolved that renderer to a pinned CommonMark package
rather than one written here, and DG-HELP-1-I resolved code highlighting to a
BUCHAR lexer for the highlighter beside it.

**Nothing installed here is shipped.** It runs on the maintainer's machine and
the image receives its output, so these packages enter no `NOTICE`, no licence
group, no signing set and no install component. That is the fact that made
DG-HELP-1-A cheap; it is also the reason this page exists rather than an entry
in `third_party/`.

**It is not needed to work on this repository.** The compiler, every language
harness, and the documentation checks that already exist need none of it. Only
the render step does, which means only a release does.

## Which parts need it

| Tool | Needs the environment | Why |
| --- | --- | --- |
| `tests/docs/shipped_docs.py` | no | stdlib only |
| `tests/docs/check_doc_closure.py` | no | stdlib only |
| `tests/docs/check_shipped_commands.py` | no | stdlib only |
| `tests/docs/scan_doc_constructs.py` | no | stdlib only |
| `tests/docs/check_rendered_image.py` | no | stdlib only |
| `tests/docs/validate_agent_docs.py` | no | stdlib only |
| `tests/docs/render_snippet_docs.py` | no | stdlib only |
| `tests/docs/generate_phase_index.py` | no | stdlib only |
| `tests/docs/render_html_docs.py` | **yes** | `BUCLE/HELP-1` H2, the renderer |

The split is deliberate and worth keeping. Every check is what a contributor
or an agent runs against a documentation change, so each must work on a bare
Python. Only the release-time render may assume more.

## The environment lives under `out/`

`out/` is untracked and is already where every derived artefact in this
repository goes. A virtual environment there is consistent with that, is
removed by deleting a directory, and cannot be committed by accident. Nothing
is installed into the machine's global Python.

| Field | Value |
| --- | --- |
| Location | `out/venv-docs/` |
| Python | 3.13 or newer (3.13.0 is what the tools were written against) |
| Requirement file | `tests/docs/requirements-docs.txt` |
| Tracked? | the requirement file yes, the environment no |

## Setting it up

From the repository root, in PowerShell:

```powershell
python -m venv out/venv-docs
out\venv-docs\Scripts\python.exe -m pip install --upgrade pip
out\venv-docs\Scripts\python.exe -m pip install -r tests/docs/requirements-docs.txt
```

There is no activation step in the commands this repository documents. Every
invocation names the interpreter explicitly, so a session cannot half-activate
an environment and then run a check against the wrong Python — the failure this
avoids is a check that passes for a reason nobody intended.

## Pinning

`tests/docs/requirements-docs.txt` pins both packages with `==`, and the pins
came from a resolve that actually happened rather than from memory:

```powershell
out\venv-docs\Scripts\python.exe -m pip freeze
```

is what produced them, and is what to re-run when upgrading.

**Pin rather than float.** `DG-HELP-1-A`'s stated risk is that a dependency can
change under you, and a release whose documentation renders differently from
the last one for reasons nobody chose is exactly that risk arriving. Upgrading
is a deliberate act: change the pin, re-run the verification below, and look at
the output.

## What is installed, and why each

| Package | Licence | Why |
| --- | --- | --- |
| `markdown-it-py` | MIT | The CommonMark parser DG-HELP-1-A chose. Pure Python, no compiled extension, so it installs on any machine with a Python |
| `Pygments` | BSD-2-Clause | The highlighter DG-HELP-1-I's BUCHAR lexer plugs into |

Both are permissive and neither reaches a user, so neither creates an
obligation in `NOTICE` or in
`tests/runtime/check_license_notices.py`. If that ever stops being true —
if something here starts being copied into the image — it stops being a
packaging-machine dependency and becomes a `third_party/` component with all
three costs `OTHER/LICENCE-5` measured.

**No anchor or slug plugin is installed, deliberately.**
`tests/docs/check_doc_closure.py` defines `heading_slug()`, and the closure
check validates every `#anchor` link in the corpus against it. The renderer
uses that same function rather than a plugin's own slugifier, because two
definitions of one slug is a link that passes the check and dangles in the
image — the precise failure the check exists to prevent. One definition, two
consumers.

## Proving it works

```powershell
out\venv-docs\Scripts\python.exe -c "import markdown_it, pygments; print(markdown_it.__version__, pygments.__version__)"
```

That prints two versions and is the whole smoke test for the install. The
meaningful verification is the render and its own assertions:

```powershell
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py --self-test
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py --check
```

The corpus checks verify themselves on any Python and never touch this
environment, which is what keeps a documentation change checkable by anyone:

```powershell
python tests/docs/check_doc_closure.py --self-test
python tests/docs/check_shipped_commands.py --self-test
python tests/docs/scan_doc_constructs.py --self-test
python tests/docs/check_rendered_image.py --stage
```

`shipped_documentation_pipeline.md` has the full order, and what each check is
blind to.

## Removing it

```powershell
Remove-Item -Recurse -Force out/venv-docs
```

Nothing else on the machine changes, because nothing else was touched. This is
the property the `out/` location was chosen for: an environment that can be
wrong is an environment that must be cheap to discard.

## If the machine has no network

The render is the only step that needs these packages, so a machine that cannot
reach an index can still do everything except cut a release: build the
compiler, run every language harness, run every documentation check, and edit
documentation. A release from such a machine needs the packages
brought over as wheels and installed with `--no-index --find-links`, which is
the ordinary pip offline route and needs nothing special from this repository.
