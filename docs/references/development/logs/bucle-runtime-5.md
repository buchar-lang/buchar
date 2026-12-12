<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME-5 - BUCHAR scalar, string, and ARC knot

**Commit:** `8b5513ff` (2026-08-20)

Seventh slice of the BUCLE/RUNTIME campaign, and the one the campaign was
argued from. `buchar_runtime.cpp` fell from 5172 lines to 3982; the 1190 lines
that left are 42 runtime symbols, now 686 lines of C in three translation units
under `languages/buchar/runtime/`. What stays in the file is the collections
runtime, the element-ARC witnesses, and fragment registration.

**The knot is gone rather than reordered, which is the whole point.**
`materializeBucharRuntime` opened with two paragraphs of ordering prose. One
explained that `from_literal` and `concat` declare `buchar_string_alloc`, that a
filled `alloc` declares `buchar_strings_init`, and that a filled `strings_init`
builds the descriptor naming `buchar_string_arc_destructor` - so the definers
had to be *called* in that order or a program was left with an undefined symbol
at link time. The other explained that `input()` had to be materialized before
every other string helper for the same reason. A third comment, further down,
recorded the near-miss the campaign's own specification quotes: power before
division, because the negative-exponent arm of `buchar_complex_pow_int`
*declares* `buchar_complex_div` and a declaration is what the div definer looks
for. All three are deleted. A translation unit has no declarer-before-definer
rule; the constraint is not solved here, it is absent.

**Three fragments, cut on two boundaries** (DG-RT-B).
`buchar_string_rt.c` is every symbol that reads or writes a `BucharString`
payload, so `{ i64 len, i64 cap, i8* data }` has exactly one C spelling - the
boundary BUBAS drew in RUNTIME-3B. That is the alloc/init/destructor closure,
`from_literal`, `concat`, `eq`, `length`, `hash`, `hash_bytes`, both `byte_at`
readers, `reserve`/`ref_insert`/`ref_delete`, both string prints, `int()` and
`float()`, both `str()` renderings, `format_quantity`, `input`, and the five
`bucle_string_arc_*` adapters BUCLE's shared string algorithms reach a BUCHAR
string through. `buchar_complex_rt.c` is `print_complex_noeol`, `complex_div`
and `complex_pow_int` - a closure of its own, and where DG-RT-B's finest
granularity pays visibly: a program that prints a complex used to carry the ARC
string runtime, the registry, `malloc` and `free`, and now carries none of them.
`buchar_rt.c` is the rest of the scalar surface, which knows no payload.

`buchar_hash_bytes` is in the string fragment rather than beside the other
layout-free helpers, and the reason is the rule rather than the shape: it has
exactly one caller, `buchar_string_hash`, and DG-RT-B cuts between closures
rather than inside one. Split across two fragments it becomes an inter-fragment
symbol neither can internalize, for no gain to any program - which the first
draft did, and `--check-runtime-fragments` reported it as runtime-supplied,
which is how it was caught.

**The description generates the fragment's prototypes now**, which is what
DG-RT-C asked for and what RUNTIME-2 could not deliver for the linear-algebra
kernels. The string and scalar entries carried RUNTIME-0's opaque-harvest
spellings, and four of them were wrong in a way only a C compiler catches:
`string_from_literal` was described as taking a `handle:BucharString` where it
has always taken a byte run, `string_eq`'s second parameter as a plain pointer
where it is a handle, `string_reserve` as returning a handle where it returns a
byte pointer, and `string_ref_insert`/`ref_delete` as taking a handle where the
lowering passes the `(data, length_address, capacity)` triple it has already
computed for the target - the same triple that serves an inline `string[N]`
through `bucle_fixed_string_insert`. Every parameter in both domains is now
named and typed, the fragments include `buchar_rt_abi.h`, and a fifth such drift
is a build error. This is the refinement `buchar_abi.json`'s own note deferred
to "the domain conversion slices"; the collection domains keep the coarse
spelling until RUNTIME-6 converts them.

**Seven doors joined the platform header, and the CRT surface came out even.**
`bucle_rt_print_u64` and `bucle_rt_print_f64_g_signed` are the formats BUCHAR
reports a length and an imaginary part in; `bucle_rt_format_i64` joins
`format_f64_g`; `bucle_rt_abs_f64` is `__builtin_fabs`, which is what the
optimizer already turned an emitted `fabs` call into, so the `-O 2` IR is
unchanged by preferring it; `BUCLE_RT_READ_LINE` is `input`'s scan set, a macro
for the reason `READ_WORD` is one - the field width lives inside the format
string; `bucle_rt_skip_char` consumes the newline the scan set leaves; and
`bucle_rt_parse_i64` is the integer half of the parse pair. `strtoll` behind it
is the one new CRT entry point. `strtod` left in exchange: `buchar_cast_to_f64`
reaches `atof`, which is `strtod` with the end pointer discarded - the same call
the body already made - so `check_runtime_fragments.py`'s allowlist is one name
shorter rather than one longer.

**What the conversion costs, measured.** The emitted baseline rose from **224
symbols to 233**, and the nine are exactly the ones RUNTIME-0 marked
`coverage: untested` in these two domains: the five print-with-newline variants,
`string_concat`, `fixed_string_byte_at`, `abs_i64` and `trunc_to_i64`. They are
emitted because a fragment is linked whole. No signature changed and nothing
left the baseline, so the diff is nine added lines - the same trade RUNTIME-3A
and 3B recorded, and the same gain: nine signatures checked against emitted IR
instead of read off a materializer. At `-O 2` the linker drops every one of
them, and the residue is tighter than before the slice - `t24_cast_builtins`
emits a `program_runtime.obj` with five runtime functions and the ARC chain,
`string_from_literal`, `strings_init` and `string_alloc` having inlined away
entirely, which is RUNTIME-3A's attribute strip working on a hot path.

Three symbols changed linkage, and the mechanism rather than a decision chose
it: the fragment link internalizes a provided symbol the module did not declare
and leaves the rest external, so `buchar_string_hash`,
`buchar_collection_convert_length_error` and `buchar_narrow_cast_range_error` -
each named by generated code - are external where their IRBuilder definers
forced `InternalLinkage`, while `buchar_string_alloc` and `buchar_hash_bytes`,
which no generated code names, stay internal. `kBucharStringTypeId` became a
file-scope `static` and therefore `internal`, the answer `kPascalStringTypeId`
reached in RUNTIME-3A and `kBubasStringTypeId` in RUNTIME-3B;
`check_runtime_ownership.py`'s BUBAS-specific linkage assertion generalized into
a table, which the five remaining collection caches join as RUNTIME-6 converts
them. BUCHAR has units, so its entry reads a multi-unit program.

**Faithfulness, and the two places the shape changed without the bytes
changing.** `input` still truncates a line at 4095 characters and reports
nothing - BUCHAR/1-18's successor phase owns that, and a silent fix here would
have moved a golden under another phase's feet, which the slice statement warned
about. Where an IRBuilder body used one `printf` with an embedded format, the
platform door offers text and numbers rather than a format string, so
`print_quantity` is four calls and `print_complex_noeol` is three; that is the
shape `bubas_error` took in RUNTIME-3B and the bytes reaching stdout are
identical. `format_quantity` spells its own bounded append to 127 bytes rather
than inheriting `snprintf`'s truncation, for the same reason and with the same
result. `abs_i64` computes on the unsigned reading of its argument, which is
what reproduces the emitted `sub i64 0, x` at INT64_MIN exactly rather than
merely usually - `-x` on a signed INT64_MIN is undefined behaviour in C.

**Files changed** - new `languages/buchar/runtime/buchar_rt.c`,
`buchar_complex_rt.c` and `buchar_string_rt.c`.
`languages/buchar/lowering/src/buchar_runtime.cpp` loses 1190 lines - the
scalar/string block, the three sparse error definers, `hash_bytes` and
`string_hash` - and gains the three registrations plus their embedded-bitcode
includes; the local `defineBucharStringEqBodyIfNeeded` call inside
`buchar_list_remove_str` goes with them, its declaration now answered by
`materializeBuiltinRuntime`'s second fragment-link pass.
`src/compiler/backend/runtime/fragments/bucle_rt_platform.h` gains seven doors
and `strtoll`. `languages/buchar/runtime/buchar_abi.json` re-types and re-names
every parameter in the two converted domains, corrects one global's linkage and
rewrites its note, domain, state and audit prose. `CMakeLists.txt` declares the
three fragments and adds them to the BUCHAR provider adapter's dependencies.
`tests/runtime/check_runtime_ownership.py` generalizes the type-id linkage
assertion; `tests/runtime/check_runtime_fragments.py` adds four BUCHAR programs
covering the new fragments and drops `strtod` from the allowlist;
`runtime_abi_baseline.json` re-recorded at 233. Thirteen golden files across six
BUCHAR cases. Plus `docs/references/phases/bucle-runtime.md`, `docs/todo.md`,
`docs/references/development/phase_index.md`, and this record.

`AGENTS.md`/`CLAUDE.md` are unchanged. **LA4** already names the three headers a
fragment may include and requires a fragment's source and description to live in
the owner's tree, which is where these are; the fragment sources are not in
`languages/buchar/manifest.json`, following the precedent
`buchar_linalg_rt.c` set - `handwrittenBuildFiles` is the provider adapter's C++
list, and a `.c` compiled to bitcode cannot go there without being compiled into
the compiler itself.

**Generated files regenerated** - none through `bucle gen`. No lowering JSON,
grammar, manifest or emitter changed, so no submitted product moved;
`test.py idempotence --language buchar` is clean and Dev/Stable equivalence
holds at 66 indexed files. The build-time products regenerate from CMake:
`buchar_rt_abi.h` and `buchar_rt_decls.hpp` from the edited description, and
`buchar_{rt,complex_rt,string_rt}.bc` with their embedded headers from the three
new sources. `tests/runtime/runtime_abi_baseline.json` re-recorded via
`harvest_runtime_abi.py --write-baseline` (233 symbols over 639 modules).
Thirteen goldens re-recorded via `test.py update buchar compile --deep --force`,
which is parity-gated. `docs/references/development/phase_index.md` via
`python tests/docs/generate_phase_index.py`.

**Validated** - dev preset reconfigured and rebuilt clean, no warnings.
`buchar compile --strategy parity` 774/774 and `--strategy campaign --deep`
774/774; `buchar frontend --strategy parity` 2/2. The other two languages,
because the platform header is shared: `pascalli compile --strategy parity
--deep` 99/99 - the run that carries the weight, PASCALLI comparing LLVM IR for
96 cases - `pascalli frontend` 36/36, `bubas compile --strategy parity` 15/15,
`bubas frontend` 15/15. Runtime audits: `check_runtime_abi.py` OK (243 described
symbols agree with the 233-symbol baseline), `harvest_runtime_abi.py
--check-baseline` shows the nine additions and nothing else,
`check_runtime_ownership.py` holds for all five programs plus both type-id
caches, `check_runtime_fragments.py` holds for eleven programs and
`bucle run --check-runtime-fragments` resolves 20/20 fragment externals under
the JIT. `--heaptrc` allocation and free counts are byte-identical over twelve
BUCHAR programs against a compiler rebuilt from the pre-change sources.
Import tables read with `llvm-readobj --coff-imports` on three programs: the
imported DLL set does not move, because `strtod` and its replacement `atof` are
both in `api-ms-win-crt-convert` and the CRT startup pulls
`api-ms-win-crt-heap` whether the program allocates or not. What moved is one
level down and visible in the regenerated `t746_complex_decl_annotated`
golden: a program that only prints a complex used to carry the ARC string
chain, the registry, `malloc`, `free` and `memcpy` into its `-O 2` module and
now carries none of them.

**Remaining risk.**

`bucle run` splits stdout across two buffers, intermittently, and it is not this
slice's defect. The JIT defines `printf` by hand as a `std::vprintf` inside the
compiler process, while the `putchar` and `puts` the optimizer synthesizes from
`printf("\n")` and `printf("%s", "]\n")` resolve through the process-symbol
generator; the two do not share a flush, so a run's output can arrive reordered.
Measured on a compiler rebuilt from the pre-change sources: 12 and 15 BUCHAR
cases failed under `--execution jit --jobs auto` in two runs, a different set
each time. After the slice the rate is the same order (4 to 15 across three
runs) and every case passes when run alone. Nothing under `--emit exe` is
affected, where one CRT serves the whole program. Recorded in `docs/todo.md` for
whoever next touches `jit.cpp`.

Four of the six deep goldens this slice re-recorded were already stale, and the
staleness is upstream of the runtime: `expected.sem.txt` predates BUCHAR/1-13's
integer `width=` annotation and 1-3's `complex` primitive, both of which shift
the type-id numbering, and one `expected.bir` predates a constant-folding
improvement that removed a duplicate `const.i64`. Those diffs were read before
the goldens were overwritten and are explained; nothing in them is a regression.
The two that this slice genuinely invalidated are the complex cases, whose
`expected.ll` carried the IRBuilder bodies.

The three fragment symbol lists in `buchar_runtime.cpp` are hand-maintained, as
every fragment's is. Adding a function to one of the three `.c` files without
adding its name to the matching `registerRuntimeFragment` list leaves the symbol
unreachable - the fragment is selected by what it *claims* to provide - and
nothing fails at build time. The ABI audit catches the reverse (a described
symbol no module defines) but not this direction.

`buchar_format_quantity`'s bounded append reproduces `snprintf`'s truncation
rather than sharing an implementation with it, so a future change to either
spelling has to be made in both. The 127-byte limit itself is inherited
behaviour, not a decision: a unit name long enough to reach it is BUCHAR/1-16's
question.

`--heaptrc` reports two pre-existing BUCHAR leaks unchanged by this slice -
`t24_cast_builtins` at 4 allocs and 0 frees, `t585_arc_static_array_return` at
31 and 21. Both predate the conversion and neither is this slice's to fix.
