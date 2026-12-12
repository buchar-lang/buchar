<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME-6 - BUCHAR collections

**Commit:** `bc1a1cf8` (2026-08-20)

Eighth slice of the BUCLE/RUNTIME campaign, and the one that empties the file
the campaign was argued from. `buchar_runtime.cpp` fell from 3979 lines to 401;
the 3578 that left are 89 runtime symbols across five domains, now 1448 lines of
C in two translation units under `languages/buchar/runtime/`. What stays is the
element-ARC layer and the five fragment registrations - no runtime algorithm at
all.

**Two fragments, and the cut is not the one the domain table suggests.**
`buchar_collections_rt.c` holds dynarray, list and set together because they are
one ABI cluster rather than three (DG-RT-B). The tie is a genuine cycle in the
call graph, not a family resemblance: `buchar_dynarray_mark_list` installs the
witness that deep-clones a list element and therefore names `buchar_list_clone`,
`buchar_list_mark_dynarray` names `buchar_dynarray_clone` back, and
`buchar_set_mark_list` with `buchar_list_mark_set` closes the third side. A
`list[dynarray[T]]` and a `dynarray[list[T]]` are both ordinary BUCHAR types, so
no cut through that cycle leaves independently linkable pieces.

`buchar_sparse_rt.c` is the COO/CSR pair, and it is the cut that pays. A sparse
element is numeric by semantic rule, so neither payload carries an element
descriptor, neither needs a witness, and nothing in the file reaches the
collection cycle or is reached from it - its only outward calls are three error
reporters already in `buchar_rt.c`. Measured: `t622_sparsematrix_finalize` emits
43 defined functions at `-O 0` where `t244_dynarray_basic` emits 127, so a
program that assembles a stiffness matrix links neither a hash table nor the ARC
string chain to do it.

**The markers went with the layouts, not with the witnesses**, which is
RUNTIME-5's boundary applied a second time: a marker writes the container's
`elemDesc` field and must know the payload, while a witness only ever sees an
element slot. The fourteen `*_mark_*` entry points are therefore in the
collection fragment, and the four fixed witnesses, three guarded dispatchers and
two count loops stay IRBuilder - the boundary the concept's section 6 draws and
the slice statement repeats. That makes this the first time the mixed assembly
runs in the ordinary direction at size: the fragment *declares* nine
element-ARC symbols and calls them, and `materializeBucharRuntime` fills them
after the link.

**The fixpoint loop went with the bodies it governed.**
`materializeBucharRuntime` re-ran its whole collection batch up to eight times,
because the definers referenced each other on demand across layers - a
`list[dynarray[...]]` marker pulled in the dynarray clone, which pulled in the
whole dynarray sub-runtime, none of which the program constructed directly - so
one ordered pass could leave a late-declared body unfilled. What replaces it is
six calls in call order and no ordering rule to state: no dispatcher names a
witness by symbol (it calls through the pointer the container carries), and
every clone a witness does name is defined by the fragment linked ahead of it.
RUNTIME-5 deleted the declarer-before-definer prose; this deletes the loop that
prose had already been generalized into.

**The description generates the collection prototypes now.** This is the
refinement `buchar_abi.json`'s own note deferred to this slice, and it exposed
drift the C compiler catches and a comment would not: `dynarray_addr1/2/3` were
described as *returning* a `BucharDynArray` handle where they have always
returned an element address, `set_slot_key` likewise, `sparsematrix_adopt`'s
first parameter as a matrix handle where all three of its buffers are raw,
`sparsematrix_finalize`'s first parameter as a matrix handle where it is the COO
array being converted, and `list_extend`/`list_eq_with` as taking an opaque
pointer where they take a list. `buchar_dynarray_addr4` joins the inventory
outright - emitted since 5-3, and RUNTIME-0 harvested only the three arities the
corpus reached. Every parameter in all five domains is named and typed, and the
two `set` markers RUNTIME-0 filed under `elem-arc` moved to the domain that owns
them.

**One CRT door was added and the allowlist did not grow.**
`bucle_rt_alloc_zeroed` is `calloc`, which every collection runtime reaches for
a committed dynarray, a set's bucket table and a CSR row-offset vector;
`check_runtime_fragments.py` already permitted the name because the IRBuilder
definers emitted it, so the change is one name moving from the materializer
group to the platform-header group. The door matters beyond tidiness: the
emitted call still reads `calloc`, which is the name HEAPTRC's redirect pass is
keyed on, and an alloc-then-zero pair would have moved a large zero-filled block
off the allocator's freshly-mapped pages.

**What the conversion costs, measured against a compiler rebuilt from the
pre-change sources.**

| program | `-O 0` defined fns | `-O 2` runtime obj | `-O 2` exe bytes |
| --- | --- | --- | --- |
| `t01_hello_int` | 19 -> 19 | 3 -> 3 | 9728 -> 9728 |
| `t244_dynarray_basic` | 31 -> 127 | 16 -> 22 | 10752 -> 11264 |
| `t253_list_insert_remove` | 35 -> 127 | 18 -> 23 | 11776 -> 11776 |
| `t308_set_string_key` | 62 -> 128 | 29 -> 29 | 12288 -> 12288 |
| `t622_sparsematrix_finalize` | 34 -> 43 | 21 -> 27 | 12800 -> 12800 |

The emitted ABI baseline rose from **233 symbols to 242**. Eight of the nine
carried `provenance: source` because nothing emitted them and RUNTIME-0 could
not harvest them - `dynarray_append`, `dynarray_capacity`, `dynarray_resize`,
`dynarray_eq_with`, `dynarray_hash_with`, `sparsearray_clone`,
`set_mark_dynarray`, `set_mark_witness` - and the ninth is `dynarray_addr4`. All
nine are checked against emitted IR now and their descriptions say `ir`. No
signature changed and nothing left the baseline.

**The `-O 0` cost is the largest the campaign has paid, and it is the argument
against recovering it.** A collection program emits four times the runtime IR it
used to, because a fragment is linked whole and the collection cluster is 68
symbols; a dynarray program additionally links the entire `BucharString`
closure, because `buchar_list_remove_str` compares content through
`buchar_string_eq` and that one edge crosses to the string fragment.
`docs/todo.md` recorded that this slice owns the question RUNTIME-2 declined
"for no gain". The answer is to decline it again, for a reason the earlier
slices could only state in the abstract: the `-O 0` IR is the runtime ABI
audit's ground truth, so a targeted erase of link-introduced unreferenced
symbols would delete exactly the nine signatures the same link brought under
audit. The two goals are one mechanism read from opposite ends, and the `-O 2`
column is why the trade favours the audit - nothing ships. The linker drops the
cluster; the residue is a few string literals from the platform door's
text-and-numbers decomposition plus, in a POD dynarray program,
`buchar_string_eq` and `bucle_arc_retain` surviving as unreferenced external
definitions, which is the effect RUNTIME-3A already recorded and priced at a few
hundred bytes.

**A latent hazard in the mechanism surfaced, and the audit is where.** The
element-ARC definers give their bodies `InternalLinkage`, and local symbols do
not participate in linking: a fragment linked *after* them and carrying
declarations of the same names makes LLVM rename the body to `name.NN` and
leaves the module with a fresh undefined external. No compilation reaches that
ordering - a fragment is linked in the first pass whenever a program needs any
of it, and would fail loudly at link time otherwise - but
`--check-runtime-fragments` builds a probe that deliberately declares nothing a
program declares, so the collection fragment was selected by the second pass and
nine runtime-supplied symbols read as host-supplied. The fix is in the probe
rather than in the linker: it asks for every *provided* symbol as well, so every
registered fragment is required and linked in the first pass and the
classification is made with the whole mechanism present.

**Faithfulness, and the two places the shape changed without the bytes
changing.** `buchar_dynarray_commit` still frees the old buffer without
releasing the ARC elements in it, `buchar_dynarray_resize` still neither retains
what it keeps nor releases what it drops, both `list` pops still move ownership
to the out-parameter without balancing it, and `buchar_set_remove` still never
shrinks - each a BUCHAR language decision recorded against its own phase, none a
conversion's to make. The two `oob` reporters are five platform-door calls where
the IRBuilder body was one `printf` with an embedded format, the shape
`bubas_error` took in RUNTIME-3B, with the same bytes on stdout. And
`buchar_sparsematrix_finalize`'s insertion sort and merge step are
short-circuited where the emitted IR computed both operands before combining
them - which in the sort's case loaded one element *before* the start of the
column buffer on every row beginning at index zero. The value was discarded
either way, so no program could observe it; in C it would be undefined behaviour
rather than a harmless load, and a conversion does not get to leave that in.

**Files changed** - new `languages/buchar/runtime/buchar_collections_rt.c` (948
lines) and `buchar_sparse_rt.c` (500).
`languages/buchar/lowering/src/buchar_runtime.cpp` loses 3578 lines - the
dynarray, list, set and sparse definers, the payload struct types, the five
type-id caches and descriptors, the markers, `makeSharedTypeIdCache`, and the
fixpoint loop - and gains two registrations with their embedded-bitcode
includes. `src/compiler/backend/runtime/fragments/bucle_rt_platform.h` gains
`calloc` and `bucle_rt_alloc_zeroed`.
`src/compiler/backend/runtime/runtime_fragment.cpp` makes
`collectRuntimeFragmentSurface`'s probe ask for every provided symbol.
`languages/buchar/runtime/buchar_abi.json` re-types and re-names every parameter
in the five converted domains, adds `dynarray_addr4`, moves two markers between
domains, flips eight descriptions from `source` to `ir`, corrects five globals'
linkage, and rewrites the note and every domain doc. `CMakeLists.txt` declares
the two fragments and adds them to the BUCHAR provider adapter's dependencies.
`tests/runtime/check_runtime_ownership.py` adds the five collection type-id
caches to the converted-cache table (7 checked);
`check_runtime_fragments.py` adds a list and a sparse program and moves `calloc`
into the platform group; `runtime_abi_baseline.json` re-recorded at 242. No
golden file changed. Plus `docs/references/phases/bucle-runtime.md`,
`docs/todo.md`, `docs/references/development/phase_index.md`, and this record.

`AGENTS.md`/`CLAUDE.md` are unchanged. **LA4** already names the three headers a
fragment may include and requires its source and description to live in the
owner's tree, which is where these are; the fragment sources stay out of
`languages/buchar/manifest.json`, following the precedent `buchar_linalg_rt.c`
set.

**Generated files regenerated** - none through `bucle gen`. No lowering JSON,
grammar, manifest or emitter changed, so no submitted product moved;
`test.py idempotence --language buchar` is clean and Dev/Stable equivalence
holds at 66 indexed files. The build-time products regenerate from CMake:
`buchar_rt_abi.h` and `buchar_rt_decls.hpp` from the description, and the two
new fragment bitcode/embedding pairs.
`docs/references/development/phase_index.md` was regenerated with
`python tests/docs/generate_phase_index.py`.

**Validated** - `cmake --preset "clang-cl-release (buchar/dev)"` reconfigured
and built clean. BUCHAR compile 774/774 hardcoded and 774/774 parity; BUCHAR
frontend 2/2 parity; PASCALLI compile 99/99 deep parity and frontend 36/36;
BUBAS compile 15/15 and frontend 15/15 parity. `check_runtime_fragments.py`
passes with 21/21 host externals resolving under the JIT and thirteen programs'
CRT surfaces clean; `check_runtime_ownership.py` passes with seven type-id
caches checked; `check_runtime_abi.py` reports 244 described symbols agreeing
with the 242-symbol baseline; `harvest_runtime_abi.py --check-baseline` reported
exactly the nine additions above before the baseline was re-recorded.
`test.py idempotence --language buchar` clean. `git diff --check` clean.

Two measurements were taken against a compiler rebuilt from the pre-change
sources. `--heaptrc` allocation and free counts are byte-identical over sixteen
collection programs, including the one pre-existing leak
`t283_list_string_element` reports (`allocs=10, frees=8`) - which is the
evidence that matters most, because the ARC element balance is the highest-risk
part of this conversion. The `-O 0`/`-O 2` size table above is the second.

**Failures.** `--execution jit` fails intermittently on both compilers: 3, 5 and
6 BUCHAR cases in three runs before the change, 6, 6, 10, 11 and 13 in five
runs after, a different set every time. Every failure inspected is the documented
two-buffer stdout defect - all the right bytes in the wrong order, `']\n100
[joule\n'` for `'100 [joule]\n'` - and every case passes when run alone. The
defect predates RUNTIME-5 and is recorded in `docs/todo.md` as belonging to
whoever next touches `jit.cpp`; what this slice adds is that its incidence rises
with module size while the defect itself is unchanged.

**Remaining risk** - the `-O 0` IR of a collection program is four times its
former size, which is diagnostic-only but real, and the decision to leave it
that way is recorded above rather than gated. The JIT stdout defect now fires
roughly twice as often, which makes `--execution jit` a noisier gate than before
without making it a worse one. The two fragments' `provides` lists are still
hand-maintained, as every fragment's is. `buchar_list_remove_str` is the one
edge that pulls the string cluster into every collection program at `-O 0`;
breaking it would need a second C spelling of the list layout, which is the rule
this slice exists to uphold. `bucle_arc_registry`'s fixed 64-entry capacity is
untouched and still unowned.
