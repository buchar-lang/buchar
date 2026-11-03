<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/OUT-LAYOUT-1 - one name per product under `out/`

**Commit:** `db5b2f6c` (2026-11-03)

BUCHAR's outputs had the unqualified names under `out/`, and bglab's were
prefixed beside them. Now that there are two products, every product's output
carries its own name, and the web export gives each product a subtree of the
same shape.

## Outcome

| Output | Before | After |
| --- | --- | --- |
| BUCHAR install image | `out/install/<version>/` | `out/install/<version>-buchar/` |
| bglab install image | `out/install/bglab-<version>/` | `out/install/<version>-bglab/` |
| BUCHAR rendered docs | `out/docs/html/` | `out/docs/html-buchar/` |
| bglab rendered docs | `out/docs/bglab-html/` | `out/docs/html-bglab/` |
| preview layouts | `out/docs/preview/`, `bglab-preview/` | `out/docs/preview-buchar/`, `preview-bglab/` |
| kept image snapshot | `[bglab-]<version>-<date>-<label>` | `<version>-<product>-<date>-<label>` |

Each image's hash manifest follows its folder, as
`<version>-<product>.manifest.sha256`. The CMake default install prefix is
`out/install/<version>-buchar`. `release.py`'s `image_folder` builds every
image name from version, product and optional label.

The web export is now manifest format 2. `buchar/` holds `docs/`,
`examples/buchar/` and `release/`, and `bglab/` holds `docs/`,
`examples/bglab/` and `release/`. `identity/`, `tools/buchar_lexer.py` and
`manifest.json` stay shared at the root. The manifest drops the top-level
`product`, `trust` and `publishable`, and records `trust` and `publishable`
under `products.buchar` and `products.bglab`, each from its own release record.
`check_release_current.py` reads the new paths and refuses an export that is
not format 2. DG-BUCLE-LAB-5-A and DG-BUCLE-LAB-5-B in `docs/visions.md` carry
the amendments.

Verification found the export otherwise sound: no local path, no stale name,
and only about 200 KB of duplication (each docs set's own marks and favicon,
which keep it self-contained). The export still carries no installers or
archives, and `out/package/` is unchanged, both at the maintainer's choice.

### `--product` symmetry

A survey of the Python tooling found eight scripts with `--product`. `all` became
a choice, and the default, only where a tool produces or checks every product's
output at fixed per-product paths:

- `render_html_docs.py` with no flag renders both sets, each to
  `out/docs/html-<product>/`. `--out` and `--fixtures` require one product.
- `check_rendered_image.py --stage` and `--preview` check both products.
  `--root` and `--render` require one product.
- `release.py` already defaulted to `all`.

Tools that take or describe one object keep a single product with `buchar` as
the default: `check_install_image.py`, `check_license_notices.py --image`,
`check_sandbox_install.py`, `install_set.py` and `shipped_docs.py`. A wrong
product there fails loudly against the other product's baseline. The other tools
already cover both products, are product-neutral, or serve one product by
nature, so they gained no flag.

Three more asymmetries went with it:

- `web_export.py`'s `--bglab-release-record` became a second
  `--release-record`. Each record names its product, and a second record for
  the same product is refused.
- BUCHAR's unqualified files took its name: `sandbox_gate.ps1` became
  `buchar_sandbox_gate.ps1`, and `image_baseline.txt` became
  `image_baseline_buchar.txt`, beside their bglab counterparts.
- `check_reproducible_paths.py --image` names the image itself rather than a
  `buchar.exe` that the bglab image does not have.

### Windows Sandbox

Both Sandbox routes now write under `out/sandbox/`: `gate/` for the
clean-machine lane, `manual/` for a session to click through. The lane had
staged in `out/package/sandbox/`, where its `.wsb` names the worktree by
absolute path, so `check_reproducible_paths.py` failed after every Sandbox
run.

- **One boot for every product.** `check_sandbox_install.py --product` takes
  `all` and defaults to it. `sandbox_bootstrap.ps1` runs every installer it is
  given in turn. Each product's gate is `<product>_sandbox_gate.ps1`, its output
  goes to `<product>.gate.log`, and `result.txt`, still written last, carries
  one `<product> exit <code>` line per product. A product with no line never
  finished. The host lane loops the same way, with one probe folder per
  product, so one product's `--keep` install is never wiped by the next run.
  `--installer` requires one product.
- **`--manual [--offline]`** writes `out/sandbox/manual/manual.wsb`, which maps
  `out/package/` read-only and a writable outbox, runs nothing at logon, and
  opens it. It replaces the inline PowerShell recipe in
  `windows_sandbox_setup.md`, which wrote a BUCHAR-named `.wsb`. That page now
  gives the in-sandbox steps for each product.
- The checker's "no installer" hint names `release.py` rather than a bare
  `cpack -G INNOSETUP`.

## Validation

- Dev and Stable reconfigured with `-U CMAKE_INSTALL_PREFIX` and built with no
  warnings. Both report `out/install/0.1.0-buchar`.
- `render_html_docs.py` for both products wrote 529 and 10 files to the new
  folders. `check_rendered_image.py --preview` passed for both.
- `release.py --build dev --trust none` cut both products: BUCHAR staged to
  `0.1.0-buchar` (15 image checks, 1186-file baseline), bglab to `0.1.0-bglab`
  (10 checks, 58 files), with packages, editor downloads and records.
- `web_export.py` with both records wrote 1194 files in the format-2 layout.
  `check_rendered_image.py --root` resolved every reference in
  `buchar/docs` (247 pages) and `bglab/docs` (4 pages).
- `check_release_current.py --build dev`: every structural check passed,
  including manifest match, both records, examples, starters, editor downloads
  and benchmark figures. Four checks failed only because the worktree was
  uncommitted, which is correct.
- `render_html_docs.py` with no flag wrote both sets. Each is byte-identical to
  a single-product render, so the in-process loop leaks no state between
  products. `--check` and `--self-test` (57 assertions) passed. `--out` without
  a product is refused.
- `check_rendered_image.py --preview` and `--stage` checked both products, and
  `--root` without a product is refused.
- `release.py` passed against the renamed baselines (1186 and 58 files).
  `web_export.py` took two `--release-record` flags and refused a duplicate
  record and the removed flag. `check_reproducible_paths.py --image` on the
  bglab image: 58 files, none carrying a build path.
- `check_sandbox_install.py` with no flag ran both products in one Windows
  Sandbox session: BUCHAR 16 checks (oneMKL skipped, as on any clean machine)
  and bglab 12, both passing, each with its own log and `result.txt` line.
  `--manual` and `--manual --offline` wrote well-formed `.wsb` files that map
  the right folders and run nothing at logon. Writing them caught a `--` inside
  an XML comment, now removed. No manual window was opened. With the gate stage
  present, `check_reproducible_paths.py --build dev` flags only a file it
  already flagged before this phase (see Remaining risk).
- `validate_agent_docs.py`, `check_shipped_commands.py`,
  `check_doc_closure.py`: OK. `git diff --check`: clean.

## Remaining risk

- The site repository's import reads format 1 paths. It must move to format 2
  (`buchar/docs/`, `buchar/examples/`, `buchar/release/`,
  `products.<product>`) before it imports the next export.
- A build tree configured before this phase keeps `out/install/<version>` as its
  cached default. `release.py` passes `--prefix` and is unaffected. Run
  `cmake --preset <preset> -U CMAKE_INSTALL_PREFIX` once in each such tree
  before a plain `cmake --install`.
- An `out/package/sandbox/` or `out/sandbox/buchar_manual.wsb` left from
  before this phase is stale. Nothing reads either, and both are safe to
  delete.
- Not fixed here: `check_reproducible_paths.py --build` fails on CPack's own
  working file `out/package/_CPack_Packages/win64/INNOSETUP/ISScript.iss`
  (65 absolute paths). It is not a package and predates this phase. It owes a
  todo entry of its own, under a code the maintainer assigns.
- The host lane was not run, because it writes to this machine's registry.
