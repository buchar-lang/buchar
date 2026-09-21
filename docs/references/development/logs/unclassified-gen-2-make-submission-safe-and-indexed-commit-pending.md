<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# GEN-2 — Make submission safe and indexed (commit pending)

**Scope:** Replaced the recursive directory-tree-copy approach in `bucle submit` with
file-by-file indexed promotion.  Added `bucle bootstrap` for one-time scaffold setup.

**What was built:**

- `src/tools/bucle/commands/gen_command.cpp` — appends a `generated_files.json` index
  to the gen output root after every run; scans all non-`bootstrapOnly` artifact output
  directories; stores `{ artifact, src, dst }` per file
- `src/tools/bucle/commands/submit_command.cpp` — full rewrite: reads
  `generated_files.json`; filters by `--what`; checks every dst against
  `manifest.integration.handwrittenSources` and aborts on collision; `--clean` deletes
  only indexed files; `--clean --what all` is a hard error
- `src/tools/bucle/commands/bootstrap_command.cpp/.hpp` — new `bucle bootstrap`
  subcommand: copies `bootstrapOnly` artifacts, skipping existing files unless `--force`
- `src/tools/bucle/cli/main.cpp` — registers `bootstrap` command
- `CMakeLists.txt` — adds bootstrap_command.cpp/.hpp to cmd_submit OBJECT library
- `languages/pascalli/manifest.json` — `"bootstrapOnly": true` on `init-scaffold`
- `languages/bubas/manifest.json` — `"bootstrapOnly": true` on `init-scaffold`
- `languages/buchar/manifest.json` — `"bootstrapOnly": true` on `init-scaffold`

**Validated:**

- Release build clean (CMake reconfigure + build)
- `bucle submit --language pascalli --what lowering` → 4 files promoted correctly
- `bucle submit --language pascalli --what init` → exits 4 with collision error
  (cmake/pascalli_init.cmake is handwritten)
- `bucle submit --language pascalli --what all --clean` → exits 2 hard error
- `run_sem.py` OK; BUBAS compile harness OK; BUCHAR compile harness OK

**Remaining risk / deferred to later GEN phases:**

- `bucle submit --what all` still triggers the `init` collision check and aborts when
  it sees the handwritten cmake.  This is the correct safety behavior until GEN-5
  generates the correct cmake from manifest data.
- The `backup` option was removed from the new submit (it relied on the old tree-copy
  model).  Can be restored in a later phase if needed.
- `init-scaffold` is excluded from the index; `bucle bootstrap` is the replacement,
  but `bucle gen init` must still be run first to produce the scaffold source.

---
