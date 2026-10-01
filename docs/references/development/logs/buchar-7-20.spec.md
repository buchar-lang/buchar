<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-20 - presentable examples outside `pde/`

Specification for BUCHAR/7-20, closed; its record is
[buchar-7-20.md](buchar-7-20.md). Authoring rules:
`docs/references/development/work_tracking_contract.md`.

**Status: open, gates resolved with the maintainer on 2026-09-30.** The
examples are shown in the *Examples* section of the BUCHAR web pages - coloured
source, the captured console and the graphical results. `BUCHAR/7-18` made
`examples/buchar/pde/01`-`09` presentable; this phase brings `basic/`, `data/`,
`math/`, `physics/` and `symbolic/` to the same standard. `DOCS/WEB-1` owns the
site; this phase owns only what the examples produce.

## What is asked

For every example in the five directories:

1. a console that is brief, aligned and readable, because the web page shows
   it verbatim: a title and rule, titled sections, tables through
   `io.text.format`, one line of explanation per result, and a closing `Files`
   section naming what the run wrote;
2. a description of the computation as it progresses - what is computed, what
   the compiler derived where it derived something, and the number that checks
   the answer;
3. figures wherever the example has an honest numeric angle: accuracy, error,
   speed of convergence, a parameter study, the shape of a result;
4. `configs/` parameter runs where a run-time parameter is what the example is
   about, following the `pde/` convention.

## Resolved gates

- **How an example without configs leaves its output: a checker present run.**
  `tests/examples/check_examples.py` runs such an example a second time, from
  its own directory, as `main.exe results/main`, and keeps its console as
  `results/main.console.txt`. The argument is a prefix, as the third argument
  of a config run is: figures are `<prefix>.<figure>.svg`, a demonstrated data
  file `<prefix>.<name>.<ext>`. Every run inside the example tree - present or
  config - fails the checker if it writes outside `results/`.
- **Scope of the textual `basic/` examples: figures wherever possible.** Each
  finds a numeric angle inside what it already teaches rather than a new topic.
- **Configs: added where natural.** A config is a run-time parameter set with
  its own `#` explanation; `config_001_baseline` reproduces the example's
  trailing `# Output:` block.

## Constraints

- The no-argument run is unchanged and draws nothing; the trailing `# Output:`
  comment is what it prints.
- Every run is deterministic: re-running leaves `results/` byte-identical. No
  timing, address or date reaches a console or a figure.
- Plotting code stays in each `main.bu`, as in `pde/`.
- ASCII console, no trailing spaces, at most 80 columns.
- No compiler, stdlib or harness change beyond the checker. A language limit
  met on the way is worked around in the example and recorded as a finding.
- Every run stays inside the checker's 60 s budget.

## Validation

- `python tests/examples/check_examples.py --build dev` twice, the second run
  leaving `git status` unchanged; the whole corpus on Stable.
- `tests/packaging/image_baseline.txt` extended with the new files;
  `python tests/packaging/install_set.py`.
- `python tests/docs/validate_agent_docs.py`, `git diff --check`.
