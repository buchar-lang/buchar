# BUCLE / BUCHAR / PASCALLI — To-Do

Active tracking of planned and ongoing engineering work.
Completed items live in `done.md`. Long-term vision lives in `visions.md`.

---

## Ongoing

### Array type in Pascalli — infrastructure complete (F-4 done)

Purpose: validate the completed infrastructure. Adding `array[low..high] of T`
must require only `.bgsyn` + three JSON contract files — no handwritten C++.

---

## Planned

---

### Repository restructuring — align directory layout with compiler layers (R-series)

Purpose: make the directory structure reflect the logical pipeline (frontend →
sem → bir → dyn-lower → lowering → backend) and consolidate scattered
artifacts (examples, tests). Chosen decisions recorded here as authority:

- Framework pipeline lives under `src/compiler/` (Option C).
- Code-gen tooling moves to `src/gen/`.
- `src/lower/` (dynamic lowering interpreter) → `src/compiler/dyn-lower/`.
- Language-internal structure stays flat per component (Option L1).
- Test cases consolidate under `tests/<lang>/` (Option T2).
- Examples extract to top-level `examples/<lang>/` (Option E2).

#### Phase R-0 — Audit (no file moves) ✓ COMPLETE

**CMake target inventory** (source root → first affected phase):

| Target | Source root(s) | Phase |
|---|---|---|
| `ast_core`, `ast_engine` | `src/core/ast/` | R-9 |
| `lexer`, `bucle_lexer_ini` | `src/core/lexer/` | R-9 |
| `syntax` | `src/core/syntax/` | R-9 |
| `parser` | `src/core/parser/` | R-9 |
| `bucle_lang_registry` | `src/core/lang/` | R-9 |
| `bucle_cppgen` | `src/core/cppgen/` | R-3 |
| `bucle_lower` | `src/lower/` | R-7 |
| `bucle_sem` | `src/sem/` | R-8 |
| `bucle_passes` | `src/passes/` | R-8 |
| `bucle_bir` | `src/bir/` | R-5 |
| `bucle_lowering` | `src/lowering/` | R-6 |
| `bucle_llvmutil` | `src/llvm/` | R-4 |
| `bucle_runtime` | `src/runtime/` | R-4 |
| `bucle_cli_cmd_engines` | `src/cli/cmd/` | no move planned |
| `bucle_utils`, `bucle_ini_wrapper` | `src/util/` | no move planned |
| `cmd_lex/gen/parse/submit/compile`, `bucle` | `src/tools/bucle/` | no move planned |
| `bucle_lang_buchar`, `buchar` | `languages/buchar/` | no internal move (L1) |
| `bucle_lang_pascalli`, `pascalli` | `languages/pascalli/` | no internal move (L1) |
| framework examples | `src/examples/` | no move planned |

Note: `src/cli/` was not assigned to any restructuring phase. It holds shared
CLI engines (`lex_engine`, `parse_engine`, `compile_engine`) common to all
tools. It stays at `src/cli/` for the duration of the R-series.

**Per-phase `#include` change inventory:**

R-1 (examples): no `#include` changes. Language examples have no CMake targets
and no header dependencies. Zero-impact file move.

R-2 (tests): no `#include` changes. One Python path change required:
- `tests/harness/python/sem_common.py` line 40:
  `CASES_ROOT = ROOT / "languages" / LANG / "tests" / "sem"`
  → `ROOT / "tests" / LANG / "sem"`
- Buchar batch scripts in `languages/buchar/tests/scripts/windows/` use
  relative path `..\..\sources`; after move to `tests/buchar/scripts/windows/`
  this becomes `..\..\buchar\sources` or equivalent — verify at R-2 time.

R-3 (cppgen → gen): zero external `#include <bucle/cppgen/...>` consumers.
The cppgen implementation files include each other with relative paths; nothing
outside the target includes cppgen headers with angle-bracket notation.
CMakeLists.txt source list for `bucle_cppgen` and `include/bucle/cppgen/` →
`include/bucle/gen/` are the only changes.

R-4 (backend): 4 files total.
- `#include <bucle/llvm/...>`: `src/cli/cmd/compile_engine.cpp`,
  `src/llvm/pipeline.cpp`
- `#include <bucle/runtime/...>`: `src/runtime/llvm_runtime.cpp`,
  `src/cli/cmd/compile_engine.cpp`

R-5 (bir): 20 files.
- `#include <bucle/bir/...>` in: `src/bir/` (self), `src/lowering/`,
  `src/lower/interpreter.cpp`, `src/core/cppgen/emit_lower_package.cpp`,
  `src/cli/cmd/compile_engine.cpp`, `include/bucle/lower/context.hpp`,
  `include/bucle/lowering/ast_to_bir.hpp`,
  `languages/pascalli/lowering/` (3 files),
  `languages/buchar/interface/src/provider_adapter.cpp`

R-6 (lowering IR): 8 files.
- `#include <bucle/lowering/...>` in: `src/lowering/` (self),
  `src/lower/execution.cpp`, `src/cli/cmd/compile_engine.cpp`,
  `src/core/cppgen/emit_init_wiring.cpp`,
  `languages/pascalli/interface/` (2 files),
  `languages/buchar/interface/src/provider_adapter.cpp`

R-7 (dyn-lower): 17 files in source tree + generated output risk.
- `#include <bucle/lower/...>` in: `src/lower/` (self, 7 files),
  `src/core/cppgen/emit_lower_package.cpp`,
  `src/core/cppgen/emit_sem_passes.cpp` (via context.hpp),
  `src/cli/cmd/compile_engine.cpp`,
  `src/tools/bucle/commands/gen_command.cpp`,
  `include/bucle/lower/` (3 headers cross-include bucle/bir/ and bucle/sem/),
  `languages/pascalli/lowering/` (3 files)
- **Generator risk**: `out/generated/` holds 56 files with `#include <bucle/...>`
  including references to `<bucle/lower/...>`. When `lower/` moves to
  `compiler/dyn-lower/`, the generator (`src/core/cppgen/emit_lower_package.cpp`
  and `emit_sem_passes.cpp`) must be updated to emit the new path, then
  regenerated. Do not patch generated output directly.

R-8 (sem + passes): ~43 unique files.
- `#include <bucle/sem/...>`: 30 files spanning `src/sem/`, `src/lower/`,
  `src/passes/`, `src/core/cppgen/`, `src/cli/`, `include/bucle/`,
  `languages/pascalli/` (sem + lowering)
- `#include <bucle/passes/...>`: 13 files spanning `src/passes/`,
  `src/sem/execution.cpp`, `src/core/cppgen/`, `src/cli/`,
  `include/bucle/passes/`, `languages/pascalli/` and `languages/buchar/`
  interfaces
- Generator risk applies here too — generated `out/generated/` files reference
  `<bucle/sem/...>` and `<bucle/passes/...>`.

R-9 (frontend): ~150 files (largest phase).
- `#include <bucle/ast/...>`: 78 files — widest footprint; spans framework,
  both language trees, generated output
- `#include <bucle/lexer/...>`: 63 files
- `#include <bucle/syntax/...>`: 26 files
- `#include <bucle/lang/...>`: 15 files
- `#include <bucle/parser/...>`: 4 files
- Generator risk is highest here — generated parser/lexer/AST output references
  all of these.

R-10 (cleanup): no include changes. Remove empty `src/core/`, update
`CLAUDE.md` repository map.

**Risks surfaced during audit:**
1. Generated files in `out/generated/` reference `#include <bucle/...>` across
   56 files. For every phase that moves a framework header, the generator
   source must be updated and `bucle gen` must be re-run before the build
   is validated. This applies to R-7, R-8, and R-9.
2. `sem_common.py` `CASES_ROOT` is a hard-coded path — must be updated in R-2.
3. Buchar batch scripts use relative paths from their current location — verify
   at R-2 before moving.
4. `src/cli/` is not assigned to any phase — its eventual home (inside `tools/`
   or remaining as `src/cli/`) is an open question for after R-10.

Validation: ✓ audit checklist complete; build untouched.

#### Phase R-1 — Extract examples to top-level `examples/`

- Move `languages/pascalli/examples/` → `examples/pascalli/`.
- Move `languages/buchar/examples/` → `examples/buchar/`.
- Update CMakeLists.txt if either example tree has registered targets.

Validation: build unchanged; examples reachable at new paths.
Optional commit: `R-1: extract language examples to top-level examples/`

#### Phase R-2 — Consolidate tests under `tests/`

- Move `languages/pascalli/tests/` → `tests/pascalli/`.
- Move `languages/buchar/tests/` → `tests/buchar/`.
- Update `tests/harness/python/run_sem.py` path references.
- Update Windows batch scripts under `languages/*/tests/scripts/windows/` and
  `src/scripts/windows/tests/` that reference language-local test paths.

Validation: `python tests/harness/python/run_sem.py` passes clean.
Optional commit: `R-2: consolidate language test cases under tests/`

#### Phase R-3 — `src/gen/` (cppgen tooling)

- Move `src/core/cppgen/` → `src/gen/`.
- Move `include/bucle/cppgen/` → `include/bucle/gen/`.
- Update CMakeLists.txt target(s) and all `#include <bucle/cppgen/...>` paths.
- cppgen is consumed only by the `gen` command; blast radius is narrow.

Validation: `bucle gen` regenerates Pascalli output correctly.
Optional commit: `R-3: move cppgen tooling to src/gen/`

#### Phase R-4 — `src/compiler/backend/`

- Move `src/llvm/` + `src/runtime/` → `src/compiler/backend/`.
- Move `include/bucle/llvm/` + `include/bucle/runtime/` →
  `include/bucle/compiler/backend/`.
- Update CMakeLists.txt and `#include` paths (consumed primarily by
  `src/lowering/` and the CLI compile command).

Validation: end-to-end compile of a Pascalli program.
Optional commit: `R-4: move llvm + runtime to src/compiler/backend/`

#### Phase R-5 — `src/compiler/bir/`

- Move `src/bir/` → `src/compiler/bir/`.
- Move `include/bucle/bir/` → `include/bucle/compiler/bir/`.
- Update CMakeLists.txt and `#include <bucle/bir/...>` paths in `src/lowering/`
  and `src/sem/`.

Validation: end-to-end compile.
Optional commit: `R-5: move bir to src/compiler/bir/`

#### Phase R-6 — `src/compiler/lowering/` (IR translation)

- Move `src/lowering/` → `src/compiler/lowering/`.
- Move `include/bucle/lowering/` → `include/bucle/compiler/lowering/`.
- Update CMakeLists.txt and consumers (CLI compile command, language lowering
  packages).

Validation: end-to-end compile + `run_sem.py`.
Optional commit: `R-6: move IR-translation lowering to src/compiler/lowering/`

#### Phase R-7 — `src/compiler/dyn-lower/`

- Move `src/lower/` → `src/compiler/dyn-lower/`.
- Move `include/bucle/lower/` → `include/bucle/compiler/dyn-lower/`.
- Update CMakeLists.txt and consumers (CLI, language lowering packages,
  generated lowering output in `out/generated/`).

Validation: end-to-end compile + `run_sem.py`.
Optional commit: `R-7: move dyn-lower interpreter to src/compiler/dyn-lower/`

#### Phase R-8 — `src/compiler/sem/`

- Move `src/sem/` + `src/passes/` → `src/compiler/sem/` (passes flat alongside
  sem files, or as `src/compiler/sem/passes/` — decide at implementation time).
- Move `include/bucle/sem/` + `include/bucle/passes/` →
  `include/bucle/compiler/sem/`.
- Update CMakeLists.txt and `#include` paths; language trees
  (`languages/pascalli/sem/`) reference these headers — update them too.

Validation: full build + `run_sem.py`.
Optional commit: `R-8: move sem + passes to src/compiler/sem/`

#### Phase R-9 — `src/compiler/frontend/`

- Move `src/core/lexer/`, `src/core/syntax/`, `src/core/parser/`,
  `src/core/ast/`, `src/core/lang/` → `src/compiler/frontend/`.
- Move `include/bucle/lexer/`, `include/bucle/syntax/`, `include/bucle/parser/`,
  `include/bucle/ast/`, `include/bucle/lang/` →
  `include/bucle/compiler/frontend/`.
- Update CMakeLists.txt and `#include` paths across the framework and all
  language trees (highest coupling — use the R-0 audit checklist).

Validation: full build + `run_sem.py` + smoke test `lex` and `parse` commands.
Optional commit: `R-9: move frontend to src/compiler/frontend/`

#### Phase R-10 — Cleanup

- Remove now-empty `src/core/` directory.
- Verify no stale CMake target paths or `#include` paths remain.
- Update `CLAUDE.md` repository map section to reflect new layout.
- Move completed R-series phases from `to-do.md` to `done.md`.

Validation: clean configure + full build + `run_sem.py`.
Optional commit: `R-10: remove src/core/, update CLAUDE.md repository map`

---

### Semantic generation

* Thread identifier case-sensitivity policy from language manifests into shared semantic helpers so Pascalli can switch to case-insensitive handling without semantic-pass rewrites.
* Implement semantic dump / inspection tools for `bucle::sem`; expose in CLI commands.

### Pascalli language completeness

* `readln(s)` / var-parameter form — grammar gap: bare `P` (no parens) in
  statement position fails to parse (`<after_ident_statement_forking>` has no
  empty alternative). Requires a grammar addition and semantic disambiguation.
* Richer string semantics.
* Fuller boolean operator coverage (short-circuit `and`/`or`).
* Decide whether the runtime stays LLVM-materialized or is externalized as a separately built library.

### BUCHAR preparation

* Keep BUCLE architecture changes open for BUCHAR reuse.
* Identify which Pascalli semantic/lowering helpers are genuinely language-agnostic and can be promoted to shared BUCLE infrastructure.
* Design a clearer long-term runtime ABI naming and ownership strategy.

---

## Notes

* PASCALLI remains the active proving ground; work done here should prepare reusable infrastructure for BUCHAR.
* Final fixes must remain in canonical sources, not only in generated outputs.
* The `run_sem.py` harness (28 tests) is the gating validation path for any lowering change.
* Correct build command: `cmake --build out\build\clang-release-win -- -j 1`
* Correct sem harness: `python tests/harness/python/run_sem.py`
