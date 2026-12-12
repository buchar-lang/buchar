<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/TOOLCHAIN+ - the release gates, and the two defects they found (T4)

**Commit:** `36ba2737` (2026-09-13)

T4 was specified as three release gates: an import-table audit promoted from a
manual check to a harness-run test, a CPU-baseline scan confirming no emitted
object exceeds `x86-64-v3`, and clean-machine validation in Windows Sandbox.
All three are built. The third found two defects that no test on a developer
machine could have found, and both are fixed here, which is why this entry is
longer than a gates phase should need.

**The import audit reads every compile case, and is an allowlist.**
`tests/runtime/check_program_target.py` builds all 1184 cases at the shipping
default `-O 2` and reads the import table of each of the 869 programs that
result. The rule is that a program may import the `api-ms-win-crt-*` API sets
and `kernel32.dll`, stated positively rather than as the three MSVC runtimes
concept 16.2 names, because an allowlist is complete: a DLL nobody thought to
forbid fails it too. Negative-tested on `vcruntime140.dll`, `msvcrt.dll`,
`libgcc_s_seh-1.dll` and an invented `wibble.dll`. Measured before the rule was
written: the corpus produces exactly five distinct import sets and every one of
them already conformed, so this gate documents a property rather than
repairing one.

**The CPU-baseline audit reads instruction encodings, not disassembly text.**
No LLVM tool will answer whether an instruction is inside `x86-64-v3`:
`llvm-mc` assembles `vaddpd %zmm1, %zmm2, %zmm3` without complaint at
`-mcpu=x86-64-v3`, and the disassembler decodes the whole ISA regardless of
`--mcpu`. So the audit classifies instructions itself, in two halves.

The sound half is the EVEX prefix. An encoding beginning `0x62` is EVEX, and in
64-bit mode nothing else is, so that byte is AVX-512 or APX and above the
baseline either way. Reading the byte rather than the text is not
fastidiousness: the text cannot answer the question at all. An unmasked
AVX-512VL `vaddpd %ymm1, %ymm2, %ymm3`
disassembles to characters identical to its VEX form, the two
separated only by `0x62` against `0xc5`, and LLVM prints no `{evex}` marker to
distinguish them. The `ymm` grep that found T2's original `getHostCPUName()`
hazard is therefore blind to exactly the 256-bit AVX-512 forms a leaked host
target emits on a machine whose preferred vector width is 256.

The complete half is a pinned vocabulary. EVEX covers the AVX-512 family and
nothing else, while post-`v3` space also holds SHA, VAES, GFNI, AVX-VNNI, AMX,
AES-NI and PCLMUL - neither of the last two is in `v3` - all VEX- or
legacy-encoded. A denylist of those would go stale against the next extension,
so `tests/runtime/program_instruction_baseline.json` records the 205 mnemonics
the corpus emits and anything new fails as a reviewable diff. That is
`harvest_runtime_abi.py`'s trade for the runtime ABI, made again for the same
reason, and it carries the same cost: a codegen change churns the file and the
diff has to be read rather than re-recorded reflexively.

A third check was added that the specification did not ask for: `x86-64-v3` is
written down three times - `kProgramCpuBaseline` in pipeline.cpp, `cpuBaseline`
in the sysroot's `toolchain.json`, and the baseline file - and measuring what
was emitted cannot notice that one of the three was changed and the others were
not. A sysroot built for a different floor than the compiler targets links
cleanly and produces a program that is wrong on some machine nobody has.

**The two audits share the corpus walk with `harvest_runtime_abi.py` by
importing its `SUITES` table**, so a language added there is audited here with
no second edit. What they cannot share is the emission: the harvest is pinned at
`-O 0` because the optimizer rewrites `internal` runtime signatures above it,
and at `-O 0` nothing vectorizes, which would make an instruction-baseline
check vacuous.

**Defect one: the compiler was not self-contained.** `bucle.exe` linked the
LLVM-MinGW C++ runtime dynamically and neither `libc++.dll` nor
`libunwind.dll` is packaged beside it; both resolved only because the build
toolchain's directory is on a developer's PATH. With PATH cut to the system
directories a relocated install failed with STATUS_DLL_NOT_FOUND - before
reaching `main`, so with no diagnostic to read. On a machine without
LLVM-MinGW installed the compiler did not start at all, which contradicts both
DG-TC-C's packaging story and the intent already stated in `CMakeLists.txt`
beside the fragment-bitcode choice, "so nothing travels beside the executable".
Fixed by linking the executables statically, `libc++.a` and `libunwind.a` being
present in the toolchain. `CMAKE_EXE_LINKER_FLAGS` rather than
`add_link_options`, so it reaches the executables and not the MODULE provider
fixtures, which are loaded by name at run time and have no such requirement.
The UCRT is unaffected: an import library against the API sets either way.

**Defect two: a non-ASCII output path failed.** `--output-dir` holding one
non-ASCII character produced ERROR_NO_UNICODE_TRANSLATION from
`emitLL`/`emitBC`/`emitOBJ`, while a *source* path through the same argv read
correctly. That asymmetry is the whole diagnosis: a console program's narrow
argv is ANSI-encoded, the source side reaches the narrow CRT which expects
exactly that, and the output side reaches `llvm::sys::fs`, whose `widenPath`
requires UTF-8. Concept 16.1 asks for this case by name.

The first fix attempted was the obvious one, converting argv to UTF-8 at the
four CLI entry points, and it is recorded here because it was wrong in an
instructive way: it fixed the LLVM half and broke the CRT half, turning the
failing output path into a failing source path. The compiler opens files
through 37 narrow `std::fstream` sites, and UTF-8 argv makes every one of them
misread. Editing 37 call sites in a gates phase is not a smaller change than
the alternative, so the fix is an application manifest setting
`activeCodePage` to UTF-8: it changes what "narrow" means for the process, so
argv, the fstream sites and LLVM all agree and no call site changes. Measured
on a probe before adoption - argv arrives `c4 9b c5 a1 ...` with the manifest
and `ec 9a e8 f8` without, and the narrow `ifstream` opens in both cases
because both are self-consistent.

The manifest is built by a custom command rather than `enable_language(RC)`,
for the reason the provider fixtures are built by one rather than
`enable_language(C)`: a build-wide language set should not change for one
resource. It went on all four shipped CLIs, because the encoding a path
arrives in is a property of the process and a cut CLI without it would differ
from `bucle` on exactly these paths.

**Two things the gates caught that were mine.** The instruction parser first
dropped every instruction whose encoding is ten bytes or longer: the byte
column is padded to a fixed width except when the encoding fills it, where the
last byte is followed by the tab and no padding, and a pattern letting the byte
group end on any whitespace ate that tab and could not backtrack to a match.
`movabsq` is such an encoding and is how BUCHAR loads every float constant, so
the first recorded baseline was wrong and both it and the EVEX scan were blind
where it mattered most - an EVEX instruction with a displacement and an
immediate is exactly that long. Caught by an AVX-512 object reporting 12 EVEX
instructions where a grep found 13. And the clean-machine checker first put
spaces and non-ASCII in one path that every check then used, so one unwritable
directory failed all nine and reported one defect nine times; each property has
its own check and its own path now.

**Files changed.** `CMakeLists.txt`; new `src/platform/windows/bucle_utf8.rc`
and `src/platform/windows/bucle_utf8.manifest`; new
`tests/runtime/check_program_target.py`,
`tests/runtime/program_instruction_baseline.json` and
`tests/runtime/check_clean_machine.py`;
`docs/languages/buchar/deployment_and_runtime_ownership_concept.md`,
`docs/references/development/llvm_mingw_toolchain_setup.md`,
`docs/visions.md`, `docs/todo.md`, `docs/done.md`,
`docs/references/development/phase_index.md`. Deleted:
`docs/references/phases/bucle-toolchain.md` - the phase is closed and no
successor inherits it; DG-TC-A..D live in `docs/visions.md` and the T1-T3 and
T5 records in this file. No compiler source changed.

**Generated files regenerated.** `bucle gen` for all three languages, which
this phase needed only as bootstrap: the Dev tree predated the `BUCHAR/1-37`
merge, and a generator that old refuses the corpus, reporting `unhandled
lowering opcode 'buchar_lower_string_slice'`. Recovered by building Stable
first, which compiles from the submitted tree and needs no generated input.
Output is byte-identical to the submitted tree - 66, 76 and 47 indexed files -
so no `bucle submit` was required and none was run.

**Validated.** Dev: BUCHAR compile parity 1051/1051 and frontend parity 2/2;
PASCALLI compile parity 107/107 and frontend parity 36/36; BUBAS compile parity
18/18 and frontend parity 16/16; `tests/examples/check_examples.py` 43/43;
generation idempotence and Dev/Stable equivalence for all three languages.
Stable: reconfigured and rebuilt clean, BUCHAR hardcoded 1051/1051, PASCALLI
107/107, BUBAS 18/18. Both new gates pass on both trees and agree: 869
programs, five import sets, no EVEX, 205 mnemonics either way. Runtime audits:
fragments, ownership, vocabulary, dynamic loader and `check_runtime_abi` all
pass. `check_clean_machine.py` passes 15 checks with one SKIP, on both trees.
Each gate was negative-tested rather than only observed passing - the EVEX scan
against a real AVX-512 object and against a `v3` object built from the same
source, the import allowlist against four forbidden DLLs, and the
three-way baseline agreement by perturbing one of the three.

**Remaining risk.** The clean-machine gate's host-tool check is a SKIP here and
the Windows Sandbox run with `--clean-machine` is still owed; `docs/todo.md`
carries it. A scrubbed PATH proves the compiler reaches no host tool by name
and cannot prove it reaches none by absolute path while Visual Studio and LLVM
exist on the disk.

`activeCodePage` needs Windows 10 1903 or newer. Older versions ignore it and
keep the host ANSI code page, which is the previous behaviour - argv and the
CRT stay mutually consistent and a path outside that code page fails - so this
is a capability that degrades rather than a build that breaks. Generated
programs are unaffected either way: they carry no manifest, and what they do
with a non-ASCII path was not in scope.

The pinned mnemonic vocabulary will churn when lowering or LLVM codegen
legitimately changes shape. That is the cost the alternative denylist avoided
by being incomplete, and it is only worth paying if the diff is read.

This is the second `done.md` entry whose code is `BUCLE/TOOLCHAIN`, and
`sync_done_metadata.py` cannot resolve it. Until this phase is committed the
code answers to exactly one commit, T1-T3's `5d6f85ba` from August, so
`--check` plans to rewrite the `pending` above to that hash and date - do not
run it against this entry before the commit exists. Afterwards two commits
answer to the spelling, the tool refuses both as ambiguous by design, and this
`pending` will never be filled in automatically. DT8 fixes the code to the
branch, so the alternative was not available; the hash wants entering by hand
once the commit is made.

`harvest_runtime_abi.py --check-baseline` fails on a clean checkout, and not
because of anything here: `read_sparse`, `void(ptr)`, is emitted by
`t1051_ref_record_equality_and_sparse` alone on both trees, appears in no
`*_abi.json` and not in `runtime_abi_baseline.json`, arrived with `1-34` and
survived `1-37`'s re-record. Regeneration is excluded as a cause, the indexed
output being byte-identical to the submitted tree. Left unrecorded rather than
re-recorded, because re-recording would settle by fiat whether a fourth
`read_*` helper belongs in the global C namespace; `docs/todo.md` carries it
under the runtime follow-ups it is an instance of.
