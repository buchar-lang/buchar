# Harness patch (v2) for manifest resolution

This patch:
- Passes `--languages-dir <repo>/languages` **in both dynamic and hardcoded modes**.
- Injects `BUCHAR_LANG_PATH=<repo>/languages` into the environment for all subprocess calls.
- Still supports `bucle.exe` / `buchle.exe` discovery and legacy env vars.

## Replace your scripts
Extract at the **repo root** (next to `CMakeLists.txt`) to overwrite:
```
tests/harness/python/run.py
tests/harness/python/update_golden.py
```

## Run
```bash
python tests/harness/python/update_golden.py --write-missing
python tests/harness/python/run.py
```
