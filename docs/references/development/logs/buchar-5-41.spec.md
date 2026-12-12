<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-41 - `assoc[string, …]` lookups without allocation or repeated probing

Specification of a closed phase; its record is `buchar-5-41.md` beside it.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: closed 2026-11-08.** The first of two phases that remove every cost
the k-nucleotide analysis measured. Its successor, `BUCLE/ARC-UPGRADE-1`
(`docs/references/development/logs/bucle-arc-upgrade-1.spec.md`), owns the
string block and the allocator; this phase owned everything between a BUCHAR
`assoc` operation and the table. DG-5-41-A and -B were resolved for option (A)
each, and their
analysis is in `docs/languages/buchar/design_visions_and_plans.md`.

## Origin: what the analysis measured

`benchmarks/cross_language/knucleotide` ran 2.67x C++ at 100 000 bases and
2.14x at 1 000 000 on the record machine (Dev, `f549d577e`), against 2.6x and
2.4x in the published record. The analysis, run before any phase owned it,
took the program's own `-O 2` IR, removed one cost per edit, relinked it with
the toolchain's clang, and timed each k separately (minimum of 3 processes).
The unedited relink timed within 3% of `bucle`'s own executable. Sums over the
seven k, in milliseconds:

| Edit (the cost it removes) | 1M | 100k | Owner |
| --- | ---: | ---: | --- |
| none - baseline | 629 | 86 | |
| v3: lookup through a borrowed view of `seq`; a string only on insert | 207 | 62 | this phase |
| v4: no staging copies in `buchar_assoc_insert` | 606 | 76 | this phase |
| v1: increment through the slot `contains` found | 590 | 84 | this phase |
| v5: call the key witness directly, so the hash inlines | 604 | 86 | this phase |
| v2: the string's bytes inside its ARC block | 448 | 66 | `ARC-UPGRADE-1` |
| v6: a size-class free-list allocator in place of the CRT heap | 407 | 49 | `ARC-UPGRADE-1` |
| v3 + v4 | 187 | 51 | this phase |
| all six | 119 | 28 | both |
| C++ lane | 287-304 | 31.5 | |

What one k-mer costs today, read from the optimised IR: the slice
`string[i..i + k - 1](seq)` is two heap blocks (the ARC object and its data
buffer); `contains` hashes and probes through an indirect witness call;
`counts[key] += 1` hashes and probes again; the release then runs the
destructor and two frees. A new key adds `buchar_assoc_insert`'s own hash and
duplicate probe and two staging `calloc` copies with their frees. One 1M run
makes 14.6 million heap allocations; the C++ lane makes 282 528, one node per
distinct key, because libc++ keeps a k-mer of up to 22 bytes inside the
`std::string`. Removing the lookup allocation alone takes k = 1 from 53 ms to
3.8 ms, and with it removed BUCHAR's open-addressing table beats libc++'s
chained one by 1.5x on the same work. The hash function is not a cause: the
C++ lane with BUCHAR's FNV-1a is as fast or faster.

The fasta generator's LCG has period 139 968, so at 1M the k = 12 and 18 tables
hold about 138 000 keys and the run is lookup-bound; at 100k nearly every
long k-mer is new and the run is insert-bound. Both lengths must improve.

The reproduction - the per-k probe in BUCHAR and C++, the IR edit script, the
relink recipe and the counting shims - is in `BENCHMARK-10/` on machine 1,
which is why the phase runs there. The relink recipe is: `bucle compile
--emit ll -O 2`, edit the text, then `x86_64-w64-mingw32-clang -O2` the `.ll`
with a one-line `roundeven` stub, the only symbol the toolchain's CRT lacks.

## Scope

Four changes, one vertical feature: parser and semantics are untouched, and
lowering, runtime, ABI records and tests move together.

1. **No allocation for a lookup key** (v3, DG-5-41-A). A string key that is a
   slice of a live string is hashed and compared in place for `contains`,
   index read, compound assignment and `remove`; a string is materialised only
   where the key is retained, which is `insert`, `put` and the insertion half
   of an index assignment.
2. **One probe per key per statement sequence** (v1, DG-5-41-B). `contains`
   followed by `[key]` or `insert` of the same key must not hash and probe
   twice; neither may `insert`'s duplicate check after a `contains` miss.
3. **No staging copies in `buchar_assoc_insert` and `buchar_assoc_put`** (v4).
   The copies protect a key or value that aliases the table's own storage
   across a rehash. Stage only that case - a source address inside the
   `keys`/`values` arrays - and prove it with a regression case that inserts a
   table's own key or value into it while forcing a rehash.
4. **A direct key witness** (v5). The lowering already names the witness when
   it builds the table (`impl_ensure_set_key_witness`); pass it at the call
   sites that probe, so the inlined probe calls it directly and the hash
   inlines. The destructor's per-key element witness stays indirect - it is
   generic per table, and `ARC-UPGRADE-1` halves the frees under it.

## Open gates

- **DG-5-41-A - how a lookup avoids the string.**
  - **(A) A view in lowering, materialised on retention - recommended.** A
    `let` bound to a string slice whose uses are borrowed key positions lowers
    to a stack payload `{len, cap, data}` pointing into the source string, with
    no ARC header; the existing witness reads only `len` and `data`, so hash and
    equality are unchanged and need no new runtime entry. A retaining use
    copies it into a real string first. Source unchanged, so the benchmark
    keeps its program. Costs a use analysis over the binding in lowering, in
    both the dynamic dispatcher and the generated engine (LA5, LA6), and a
    rule that a view never reaches a retaining operation.
  - **(B) Only an inline slice argument.** `counts.contains(string[a..b](s))`
    lowers to a view, a `let`-bound slice still allocates. Smaller, but the
    benchmark's program would have to repeat the slice at every use.
  - **(C) Stack-allocate non-escaping ARC temporaries in general.** An escape
    analysis over every ARC value; the widest gain and far wider than this
    phase.
- **DG-5-41-B - how the second probe goes.**
  - **(A) A last-probe memo in the table - recommended.** `contains` records
    the hash and the slot it found or the insertion point it reached; the next
    `value_addr`, `insert` or `put` on that table validates the memo with one
    key comparison against the slot - never by key identity alone, since a
    view's source can change between the two calls - and every mutation clears
    it. Runtime-only (class R) and language-invisible; it also serves code
    shaped differently from the benchmark.
  - **(B) Fuse the idiom in lowering.** Recognise `if m.contains(k): m[k] op= v
    else: m.insert(k, v0)` and emit one find-or-insert. Exact, but it serves one
    spelling, and every other spelling keeps both probes.
  - **(C) A language-level insert-or-update** (a method such as
    `m.add(k, v)`). Changes the language surface, and the benchmark's rule that
    BUCHAR increments "the way its language ordinarily does" would make the
    lane use it - a different thing from what the record measured.

## Constraints

- Dynamic and hardcoded lowering produce identical BIR (P3, LA5, LA6); every new
  lowering op updates its registration, dispatcher, generator supplement and
  `buchar_lower.json`, then regenerates.
- A view never reaches `buchar_arc_elem_copyin`, a field or element store, a
  return, or a capture. The use analysis refuses to form one rather than
  falling back silently; a binding it cannot prove stays a string.
- Runtime ABI changes go through `buchar_abi.json`, and
  `runtime_abi_baseline.json` is re-harvested, never hand-merged.
- Heap balance holds at `-O 0` and `-O 2` under `--heaptrc` for every new case.

## Exit criteria

- On the record machine, the per-k probe's sums are within 10% of the v3 + v4
  + v1 + v5 counterfactual, about 187 ms at 1M and 51 ms at 100k; `run.py` shows
  BUCHAR below C++ at 1M.
- The optimised IR of the knucleotide loop contains no allocation on the hit
  path and no indirect call to the key witness.
- Complete BUCHAR compile and frontend `parity`; goldens that move are cases
  using `assoc[string, …]` lookups, and each moved golden is explained in the
  log.
- The knucleotide page and README stop saying that every k-mer is an
  allocation; the re-record itself is `ARC-UPGRADE-1`'s.

Classes: R, L. Wide: it moves goldens it did not add.
