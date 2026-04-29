# BUCLE / BUCHAR / PASCALLI — To-Do

Active tracking of planned and ongoing engineering work.
Completed items live in `done.md`. Long-term vision lives in `visions.md`.

---

## Ongoing

### Architecture and vision

* Architecture discussion and refined strategy recorded in `docs/visions.md`:
  * Three-machine pipeline: AST Engine → Symbolic VM → Intermediate VM → LLVM Lowering.
  * Defer BIR ML; use JSON for lowering hooks in the near term.
  * Separate symbolic manipulation as a pre-semantic AST layer.
  * Split into compact fixed machines with narrow, inspectable contracts.
  * Phases A–H roadmap defined (see `visions.md`).
* No implementation begun; waiting for author direction on which phase to start.

---

## Planned



### Phase C — `bucle gen lower` emitter

Add `bucle gen lower --language <lang>`, mirroring `bucle gen sem`.

* Add `BUCLE_LANG_<LANG>_LOWER_SOURCE=Dev|Stable` CMake source selection.
* Add `"lowering"` artifact to `submit` in `manifest.json`.
* Validate generated lowering C++ in Dev mode via `run_sem.py`.

### Semantic generation

* Thread identifier case-sensitivity policy from language manifests into shared semantic helpers so Pascalli can switch to case-insensitive handling without semantic-pass rewrites.
* Implement semantic dump / inspection tools for `bucle::sem`; expose in CLI commands.

### Pascalli language completeness

* Console input (`read` / `readln`) — defer until output/runtime boundary is stable.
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
* The `run_sem.py` harness (23 tests) is the gating validation path for any lowering change.
* Correct build command: `cmake --build out\build\clang-release-win -- -j 1`
* Correct sem harness: `python tests/harness/python/run_sem.py`
