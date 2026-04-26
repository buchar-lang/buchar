# Pascalli Test Harness

Place this folder at the repository root next to `CMakeLists.txt`.
It provides a minimal, no-deps harness for Pascalli parser and semantic
validation flows.

## Quick start

1. Build your CLI (`bucle`) in `out/build/...` or set the `BUCLE` env var
   to its full path.
2. Bootstrap parser goldens from the dynamic mode:

   ```bash
   python tests/harness/python/update_golden.py --write-missing
   ```

3. Run the parser/token/AST harness:

   ```bash
   python tests/harness/python/run.py
   ```

## Parser cases

Parser-oriented cases live under:

- `languages/pascalli/tests/cases/smoke`
- `languages/pascalli/tests/cases/errors`

Add a case folder with `main.pas`, then:

```bash
python tests/harness/python/update_golden.py --write-missing path/to/your/case
python tests/harness/python/run.py path/to/your/case
```

If the case is supposed to fail, add an empty `expect.error` file and,
optionally, `expected.diagnostics.txt`, `expected.got.txt`, and
`expected.loc.txt`.

## Semantic harness

Semantic/compile consistency cases live under:

- `languages/pascalli/tests/sem`

Bootstrap semantic goldens from the dynamic compile path:

```bash
python tests/harness/python/update_golden_sem.py --write-missing
```

Run semantic consistency checks for both dynamic and hardcoded modes:

```bash
python tests/harness/python/run_sem.py
```

Filter by folder name:

```bash
python tests/harness/python/run_sem.py typed_writeln
```

The semantic harness verifies:

- semantic table dumps
- BIR
- LLVM IR
- final executable stdout

Dynamic output is the canonical golden snapshot, and the runner also
checks that hardcoded output stays identical.

## Notes

- Parser goldens are generated from the dynamic parser; the runner also
  checks hardcoded parity.
- Semantic goldens are generated from the dynamic compile path; the
  semantic runner also checks hardcoded parity.
- Outputs are normalized for stable diffs.
