<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-42 - the knucleotide lookup against its counterfactual

**Commit:** `91baf244` (2026-11-09)

After `BUCLE/ARC-UPGRADE-1` knucleotide's per-k sums at 1 000 000 bases were
21% above the all-six counterfactual measured beside them, and its k = 1 to 6
tables, which allocate nothing, ran 30 to 45% slower than the hand-edited
lookup. The analysis diffed the `-O 2` IR of the inlined `count` against the
counterfactual's and priced each difference by an IR edit. The gap was nearly
all one cost: after `contains`, `m[k]` validated the memoised slot with a full
key comparison - a length test and a C runtime `memcmp` call - which the
counterfactual's hand edit had skipped. This phase skips it where lowering can
prove the key unchanged, and compares short keys inline everywhere else. The
per-k sums are now within 3% of the counterfactual at 1 000 000 bases.

- **The analysis.** The edits, relinked with the toolchain's clang and timed
  per k (minimum of 5 processes), summed at 1 000 000 bases: unedited 142.0 ms;
  the memo's comparison removed (e1) 118.6; the key word compared in its place
  (e5) 125.8; bytes compared inline instead of by `memcmp` (e4) 129.3; e4 and
  e5 together 119.8; the counterfactual 116.9. The key view's header stores and
  its scope-exit release (e3) were worth about 2%, and the probe itself is the
  counterfactual's. At 100 000 every edit sat within noise of the
  counterfactual. Only e1 or e5 met the target, and both changed DG-5-41-B's
  rule that the comparison decides, so the analysis named DG-5-42-A.
- **Pairing (DG-5-42-A, option D: A and C).** `contains` records the key word
  it probed with, for an 8-byte key: a string's payload pointer, an integer's
  value. A subscript in the then-branch of `if m.contains(k):` calls
  `buchar_assoc_value_addr_paired` when `k` is an immutable `let` or by-value
  parameter and every use of `m` in the branch is the table of a subscript or of
  a member access. That call takes the memo's slot when the words match and
  otherwise runs `buchar_assoc_value_addr`, which is out of line and cold, as
  `list_grow` is, so the word test inlines into the loop. While `k` lives
  unchanged, a key with its word is `k`. A `contains` of another key, a rehash
  or a `remove` in between leaves another word or no memo. The lexical proof is
  what excludes a payload address reused after its string died.
- **Inline comparison.** `buchar_string_eq`, which every string key witness
  and string `==` call, compares a word at a time instead of calling `memcmp`.

## Files changed

- `languages/buchar/runtime/buchar_collections_rt.c`: `memoKey`, its record
  in `buchar_assoc_contains`, and `buchar_assoc_value_addr_paired` with its cold
  fallback `value_addr_unpaired`.
- `languages/buchar/runtime/buchar_string_rt.c`: `bytes_equal`, used by
  `buchar_string_eq`.
- `languages/buchar/runtime/buchar_abi.json`: `assoc_value_addr_paired`.
- `languages/buchar/lowering/src/buchar_runtime.cpp`: the new symbol in the
  collections fragment's `provides`.
- `languages/buchar/lowering/include/bucle/langs/buchar/lowering/context.hpp`:
  `scopeParents`, the cached parent edges the pairing walks.
- `languages/buchar/lowering/src/lower_ops.cpp`:
  `assoc_subscript_paired_with_contains` and its helpers, and the choice of
  entry at the bare `m[k]` site.
- `tests/runtime/runtime_abi_baseline.json`: re-harvested; exactly the one new
  symbol added.
- `tests/buchar/cases/compile/t1399_assoc_subscript_paired_with_contains/`:
  the knucleotide loop; a parameter key read, assigned and compound-assigned; a
  `contains` of another key, a removal of another key, a removal and
  re-insertion of the key, a rehash and a loop between `contains` and the
  subscript, for `string` and `int` keys; and a mutable key, a rebound table, a
  compound condition and a field table, which stay unpaired. Heap-balanced.
- The `expected.ll` of 18 BUCHAR cases (see *Validated*).
- `benchmarks/cross_language/knucleotide/README.md`: *What the gap is made of*
  carried to this phase's result.
- `docs/languages/buchar/design_visions_and_plans.md`: DG-5-42-A with its
  options.
- `docs/languages/buchar/implementation_constraints.md`: what a paired
  subscript must prove, as a standing rule.
- `docs/todo.md`: the entry removed; the stale PASCALLI golden added to
  `PASCALLI/LOWER-FIX-7` as an additional goal.
- `docs/references/development/logs/buchar-5-42.md`: this record.

## Generated files regenerated

- `out/generated/` for BUCHAR, PASCALLI and BUBAS with `bucle gen`, twice: the
  first `bucle.exe` predated `PASCALLI/LOWER-FIX-6`'s generator change, so the
  second regeneration used the phase's own Dev build, and the Dev tree was
  rebuilt from it. No canonical grammar or language JSON changed, so there is
  nothing to submit; `test.py idempotence` is OK for all three languages.
- `tests/runtime/runtime_abi_baseline.json` with
  `harvest_runtime_abi.py --write-baseline`.
- The 18 moved goldens with `test.py update --deep --force`. Every other
  golden that update rewrote was restored to its committed bytes, and the moved
  ones keep the checkout's line endings.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- Dev and Stable builds: warning-free.
- Dev, complete `parity --deep`: BUCHAR compile 1830 passed and 1 failed,
  PASCALLI compile 361 passed and 1 failed, BUBAS compile 150, BUCHAR frontend
  203, PASCALLI frontend 87 and BUBAS frontend 32 passed. Stable, BUCHAR compile
  `parity --deep`: 1830 passed and 1 failed. The BUCHAR failure is
  `t1327_tuple_unpack_widens_literal`, the BIR drift `BUCHAR/5-41` recorded;
  its LL golden also predates `BUCLE/ARC-UPGRADE-1`'s allocator, so neither
  golden was rewritten. The PASCALLI failure is
  `var_argument_selector_balanced`, whose `expected.ll` was written on
  `PASCALLI/LOWER-FIX-6`'s branch before the allocator existed. It differs
  from the emitted IR by exactly the allocator binding and functions
  `ARC-UPGRADE-1` moved elsewhere. This phase changed no PASCALLI file, and the
  golden was not rewritten.
- The 19 failing BUCHAR cases before the golden update were exactly the 19
  whose `expected.ll` defines `buchar_string_eq`, as predicted. No BIR moved.
  Split into functions with value, metadata and attribute numbering ignored,
  the 18 rewritten goldens differ in `buchar_string_eq` (18), in
  `buchar_variant_eq` (16) and `buchar_list_remove_variant` (1), which inline it,
  and in t957 in `buchar_assoc_contains`, `__set_key_witness_string` and `main`,
  where the inlined `contains` records the key word, and in t951's `main`, which
  inlines the comparison.
- t1399 pairs exactly the 13 subscripts predicted (one in `kmers`, three in
  `bump`, seven in `between`, two in `int_keys`, none in `unpaired`), and its
  BIR is byte-identical in the hardcoded and dynamic modes. Compiled with
  `--heaptrc` at `-O 0` and `-O 2` and run from the shell, it exits 0 with its
  golden and balances 169 allocations; under `--lto thin` and `--lto full` it
  prints its golden.
- `harvest_runtime_abi.py --check-baseline` reported exactly the one new
  symbol before re-recording; `check_runtime_abi.py`,
  `check_runtime_fragments.py`, `check_runtime_ownership.py` and
  `check_vocabulary_agreement.py` pass. `check_program_target.py` audits every
  case but `var_argument_selector_balanced`, which built no program before the
  second regeneration; that case now builds in both modes.
- `test.py idempotence --build dev`: OK for BUCHAR, PASCALLI and BUBAS. The
  first PASCALLI run after the second regeneration reported FAIL, and every
  later run reported OK.
- Performance on the record machine (Ultra 5 238V), per-k probe, minimum of 5
  processes, the executable built at the phase's start beside the final one:
  154.8 → 126.5 ms at 1 000 000 bases against the counterfactual's 123.1 (+2.8%)
  and C++'s 289.0, and 31.9 → 30.8 ms at 100 000 against 28.9 and 33.2. That
  run was slower throughout than the one that measured 142.2 → 117.3 against
  115.3 (+1.7%) earlier in the phase. `run.py --build dev --trials 10`, not
  recorded: BUCHAR 0.43x C++ at 1 000 000 and 0.89x at 100 000; every report
  equals the reference's.
- `validate_agent_docs.py` and `git diff --check`: clean.

## Remaining risk

- **The pairing trusts its lexical proof.** A match on the key word stands in
  for the comparison only while the key is one immutable binding alive since
  its `contains` and the table is not rebound. A widening of
  `assoc_subscript_paired_with_contains` that loses either property would read
  another key's slot silently. The rule is in `implementation_constraints.md`.
- **Only 8-byte keys pair.** A record or tuple key keeps the comparison; the
  runtime refuses the word test for any other key size.
- **The published knucleotide record predates this phase** (0.53x and 1.0x).
  Re-recording needs the maintainer's consent and was not done.
- **Two goldens are stale from before this phase**: t1327's (BIR and LL) and
  PASCALLI's `var_argument_selector_balanced` LL. Both fail `--deep` and were
  left as found. Re-recording the PASCALLI one is now an additional goal of
  `PASCALLI/LOWER-FIX-7`.
- **`git status` lists t1327's `expected.bir` as modified.** The update
  rewrote it and its committed bytes were restored; `git diff` shows no change.
