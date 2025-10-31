# Pascalli Test Harness (seed)

**Place this folder at the repository root** (next to `CMakeLists.txt`). It provides a minimal, no-deps test harness and a starter **smoke** + **errors** suite for _Pascalli_.

## Quick start

1. Build your CLI (`bucle`) in `./build` (or set `BUCLE` env var to its full path).
2. Bootstrap golden snapshots from the **dynamic** mode:
   
   ```bash
   python tests/harness/python/update_golden.py --write-missing
   ```
3. Run all tests (both dynamic & hardcoded):
   
   ```bash
   python tests/harness/python/run.py
   ```
   
   Filter by folder name:
   
   ```bash
   python tests/harness/python/run.py smoke
   python tests/harness/python/run.py errors
   ```

## Adding a test

Create a folder under `languages/pascalli/tests/cases/...` with a `main.pas` file. Then:

```bash
python tests/harness/python/update_golden.py --write-missing path/to/your/case
python tests/harness/python/run.py path/to/your/case
```

If the case is supposed to fail, add an empty file named `expect.error` (and optionally `expected.diagnostics.txt` if you want to snapshot stderr).

## Notes

- Goldens are generated from the **dynamic** parser; the runner also checks **hardcoded** parity.
- Outputs are normalized (CR/LF & ANSI escape codes stripped) for stable diffs.
- ###### No YAML/TOML/JSON manifests needed—**convention over configuration**.
