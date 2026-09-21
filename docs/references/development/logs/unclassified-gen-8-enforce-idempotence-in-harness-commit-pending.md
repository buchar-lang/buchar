<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# GEN-8 — Enforce idempotence in harness (commit pending)

**Scope:** Replaced the GEN-4 lowering-only idempotence script with a full
two-cycle snapshot comparison and Dev/Stable equivalence check. Fixed lower-registry
output path to avoid double-indexing in the init artifact scan.

**What was built:**

- `tests/harness/python/check_regen_idempotence.py` — complete rewrite: two full
  gen + safe-artifact submit cycles per language; snapshot comparison across cycles
  (byte-identical = idempotent); Dev/Stable equivalence: every safe-artifact src in
  `out/generated/` compared to its submitted dst (git-state independent); filters
  out init/init-scaffold entries so handwritten interface files don't cause false
  positives
- `src/gen/emit_init_wiring.cpp` — moved lower-registry output from
  `outRoot/lowering-registry/src/` (nested inside init/) to
  `outRoot.parent_path()/"lower-registry"/"src"` (sibling of init/) so the init
  artifact scan does not double-index it with a wrong dst path
- `languages/bubas/manifest.json`, `languages/buchar/manifest.json` —
  `lower-registry` artifact `from` updated from `"init/lowering-registry/src"`
  to `"lower-registry/src"` to match new output path
- `docs/references/development/session_bootstrap_reference.md` — new "Full
  Regeneration Validation Sequence (GEN-8)" section documenting the script,
  its checks, and the per-language safe artifact lists

**Validated:**

- `check_regen_idempotence.py` exits 0: all three languages idempotent across
  two cycles; 89/61/71 indexed files match stable tree for pascalli/bubas/buchar
- All three parity harnesses OK after resubmission
- `run_sem.py` OK; BUBAS and BUCHAR compile harnesses OK

**Remaining risk:**

- GEN-8 uses targeted safe artifacts (not `--what all`) to avoid init interface
  collisions; `--what all` would require removing interface files from the init
  artifact or changing init to not index them
- Dev mode build (`BUCLE_LANG_<LANG>_SOURCE=Dev`) is not explicitly invoked by
  the script; it is approximated by the Dev/Stable file comparison (src == dst
  means Dev content equals Stable content)

---
