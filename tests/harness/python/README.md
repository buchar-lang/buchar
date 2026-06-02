# Language Test Harness

Place this folder at the repository root next to `CMakeLists.txt`.
It provides minimal, no-deps harnesses for Pascalli and BUBAS.

Pascalli tiers:

- frontend lexer/parser snapshots for fast grammar and AST-shape checks;
- full semantic/compile parity checks for implemented language behavior.

BUBAS tiers:

- frontend lexer/parser snapshots for fast grammar and AST-shape checks;
- full compile parity checks for implemented language behavior.

## Quick start

1. Build your CLI (`bucle`) in `out/build/...` or set the `BUCLE` env var
   to its full path.
2. Run all Pascalli harness tiers:

   ```powershell
   python tests/harness/python/test.py pascalli all
   ```

   Or run all BUBAS harness tiers:

   ```powershell
   python tests/harness/python/test.py bubas all
   ```

3. Or run a focused tier:

   ```powershell
   python tests/harness/python/test.py pascalli frontend
   python tests/harness/python/test.py pascalli sem
   python tests/harness/python/test.py bubas frontend
   python tests/harness/python/test.py bubas compile
   ```

## Frontend parser cases

Parser-oriented cases live under:

- `tests/pascalli/cases/smoke`
- `tests/pascalli/cases/errors`

These tests are intentionally narrow. They check token output, AST snapshots,
and parser error facts before semantic analysis or lowering are involved.

Add a case folder with `main.pas`, then:

```bash
python tests/harness/python/test.py pascalli frontend --update --write-missing --path path/to/your/case
python tests/harness/python/test.py pascalli frontend --filter your_case
```

If the case is supposed to fail, add an empty `expect.error` file and,
optionally, `expected.diagnostics.txt`, `expected.got.txt`, and
`expected.loc.txt`.

## Full pipeline semantic harness

Semantic/compile consistency cases live under:

- `tests/pascalli/sem`

This is the authoritative behavior harness for implemented Pascalli features.
It checks dynamic/hardcoded parity across semantic facts, BIR, LLVM IR, and
executable stdout.

Bootstrap semantic goldens from the dynamic compile path:

```bash
python tests/harness/python/test.py pascalli sem --update --write-missing
```

Run semantic consistency checks for both dynamic and hardcoded modes:

```bash
python tests/harness/python/test.py pascalli sem
```

Filter by folder name:

```bash
python tests/harness/python/test.py pascalli sem --filter typed_writeln
```

The semantic harness verifies:

- semantic table dumps
- BIR
- LLVM IR
- final executable stdout

Dynamic output is the canonical golden snapshot, and the runner also
checks that hardcoded output stays identical.

## BUBAS frontend cases

BUBAS frontend cases live under:

- `tests/bubas/cases/smoke`

Update and run:

```bash
python tests/harness/python/test.py bubas frontend --update --force
python tests/harness/python/test.py bubas frontend
```

## BUBAS compile harness

BUBAS compile parity cases live under:

- `tests/bubas/compile`

Run:

```bash
python tests/harness/python/test.py bubas compile
```

Update stdout goldens:

```bash
python tests/harness/python/test.py bubas compile --update
```

## Notes

- Parser goldens are generated from the dynamic parser; the runner also
  checks hardcoded parity.
- Semantic goldens are generated from the dynamic compile path; the
  semantic runner also checks hardcoded parity.
- Outputs are normalized for stable diffs.

## GR-0 generator-reset baseline

The GEN-RESET roadmap in `docs/to-do.md` uses two temporary baseline harnesses
while submit ownership and generated composition are being revised.

Run the indexed-submit safety characterization:

```powershell
python tests/harness/python/check_gr0_submit_baseline.py
```

This verifies that PASCALLI and BUBAS schema-v2 `submit --what all` succeed
without handwritten changes while the legacy BUCHAR call stops before
handwritten overwrite. Disposable fixtures also prove the GR-2 preflight contract:
duplicate destinations, missing indexed sources, source and destination path
escapes, and unsupported schemas are rejected before copy. The harness verifies
previous-lock-only obsolete cleanup as well.

Run manual Stable, Dev, and mixed-source CMake checks independently of the
preset build trees:

```powershell
python tests/harness/python/check_gr0_configure_baseline.py --build-stable
```

Stable configure/build, Dev configure, and mixed semantic/lowering root
selection must pass. Add `--build-dev` to compile fused and cut CLIs from the
manual Dev tree as well.

Run the GR-1 exact inventory regression:

```powershell
python tests/harness/python/check_gr1_inventory.py
```

This verifies deterministic lock files, unique records, existing indexed
sources, generated-root containment, bootstrap exclusion, and exclusion of a
deliberately stale file from the generated inventory.

Run the GR-3 dedicated bootstrap regression:

```powershell
python tests/harness/python/check_gr3_bootstrap.py
```

This verifies the separate twelve-file bootstrap inventory, real `--dry-run`,
manifest separation from ordinary submit, create-if-absent copying, and
`--force --dry-run` overwrite review.

## Harness implementation

- `test.py` is the unified CLI entry point.
- `harness_dispatch.py` maps unified CLI options to the existing harness flows.
- `harness_common.py` contains shared repository, executable, subprocess, file,
  and diff helpers.
- `pascalli_frontend.py` contains the Pascalli lexer/parser snapshot logic used
  by `run.py` and `update_golden.py`.
- `sem_common.py` contains the Pascalli semantic/full-pipeline helpers used by
  `run_sem.py` and `update_golden_sem.py`.
- `bubas_frontend.py` contains the BUBAS lexer/parser snapshot logic.
- `bubas_compile.py` contains the BUBAS compile parity logic.
