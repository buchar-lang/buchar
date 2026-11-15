#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Audit the target of the program the compiler emits.

BUCLE/TOOLCHAIN T4. Two release gates, and both are properties of what
`--emit exe` produces rather than of the toolchain that produced it. That
distinction is the whole point of the phase: a program's ABI, C runtime and
CPU baseline must come from the target descriptor in pipeline.cpp, never from
whatever compiler or CPU happened to build bucle.exe. Until now both gates
were manual - the import table was read by hand for three cases, and the
instruction baseline was checked by one `ymm` grep during T2 - so neither
could fail a run.

1. A program imports the UCRT API sets and ordinary system DLLs, nothing else.

   Concept 16.2. The MinGW-UCRT target links against the packaged sysroot, so
   `VCRUNTIME140.dll`, `VCRUNTIME140_1.dll` and `MSVCP140.dll` must not appear
   in any import table; neither must `msvcrt.dll`, the legacy CRT that
   BUCLE/RUNTIME-11 found the JIT binding to, nor `libgcc_s_*`/`libstdc++-*`,
   which would make a program depend on a MinGW runtime that does not ship
   beside it.

   The rule is an allowlist rather than a list of those offenders, because an
   allowlist is complete: a DLL nobody thought to forbid fails too. The named
   offenders below only improve the diagnostic. Measured over the whole compile
   corpus before the rule was written: 869 programs produce exactly five
   distinct import sets, every one of them `api-ms-win-crt-*` plus
   `kernel32.dll`.

2. No emitted object contains an instruction outside `x86-64-v3`.

   DG-TC-B fixed the program baseline at `x86-64-v3`
   (`kProgramCpuBaseline`, opt_pipeline.cpp), which T2 introduced to close a real
   hazard: the target machine was built with `getHostCPUName()`, so the
   compiler emitted for whatever CPU it ran on and two machines produced
   different programs from one source. `check_runtime_fragments.py` verifies
   the *fragment's* declared target; nothing verified the *program's*.

   This check reads the objects the compiler emits, not the linked
   executable - the executable also carries CRT startup code out of the
   sysroot, which this repository does not generate and has no business
   auditing - and it asks two questions of them.

   **The EVEX prefix**, which is the sound half. An instruction whose encoding
   begins `0x62` is EVEX-encoded, and in 64-bit mode nothing else is: that byte
   is AVX-512 or APX, both above the baseline. Reading the prefix rather than
   the disassembly text matters more than it looks, because the text cannot
   answer the question at all. An unmasked AVX-512VL `vaddpd %ymm1, %ymm2,
   %ymm3` disassembles to characters identical to its VEX form, the two
   separated only by `0x62` against `0xc5`, and LLVM's disassembler prints no
   `{evex}` decoration to tell them apart. A `zmm`/`ymm` grep - the shape the
   original T2 hazard was found with - is therefore blind to exactly the
   256-bit AVX-512 forms a leaked host target would emit on a machine whose
   preferred vector width is 256.

   **A pinned mnemonic vocabulary**, which is the complete half. EVEX covers
   the AVX-512 family and nothing else, and post-`v3` space is much wider than
   that: SHA, VAES, GFNI, AVX-VNNI, AMX, AES-NI and PCLMUL (neither is in
   `v3`), WAITPKG, MOVDIR. Every one of them is VEX- or legacy-encoded, so no
   prefix distinguishes them. A denylist of those families would go stale
   against the next extension nobody foresaw, so the baseline is inverted: the
   mnemonics the corpus actually emits are recorded in
   `program_instruction_baseline.json`, and anything new fails as a reviewable
   diff. That is the same trade `harvest_runtime_abi.py` makes for the runtime
   ABI, for the same reason - it turns a consistency check into a regression
   detector - and it carries the same cost: a lowering or LLVM change that
   legitimately shifts codegen churns the file, and the diff has to be read
   rather than re-recorded reflexively.

3. Everything that states the baseline states the same one.

   `x86-64-v3` is written down three times: `kProgramCpuBaseline` in
   opt_pipeline.cpp, which selects it; `cpuBaseline` in the sysroot's
   `toolchain.json`, which ships beside the compiler and describes what the
   sysroot was built for; and the `baseline` field of the vocabulary pinned
   here. Check 2 measures what was emitted and cannot notice that one of the
   three was changed and the others were not - a sysroot built for a different
   floor than the compiler targets links cleanly and produces a program that
   is wrong on some machine nobody has. Reading all three is cheap and makes
   the disagreement the failure.

4. The link line carries the sysroot's libraries, plus exactly what a supplier
   asked for.

   BUCLE/NETWORKING, DG-NET-C. `linkObjects` composes a program's `-l` set from
   two sources: the sysroot manifest's `defaultLibs`, which every program gets,
   and `extraDefaultLibs`, which a caller supplies per program. The second is
   how a runtime fragment's `requiresLibraries` reaches lld, and it is how
   `--heaptrc-trace` has reached kernel32 since HEAPTRC's Tier B. Neither half
   had a test.

   A program that asked for nothing must carry nothing beyond the manifest -
   which is DG-NET-C's own property read from the program's end, the rejected
   option there having been to put `ws2_32` in `defaultLibs` and make "which
   host libraries does this program require" unanswerable from the program. The
   expectation is read out of `toolchain.json` rather than restated, so a
   deliberate change moves both sides and an accidental one moves neither.

   A program that asked for something must carry exactly that, measured as the
   difference `--heaptrc-trace` makes to the same program's recipe. That is the
   only positive exercise of the channel available today: its other supplier is
   the socket fragment, which no program can select until a language surface
   names its symbols.

   It proves the channel reaches lld, not that `finalize_program_runtime` feeds
   it - check 9 of `check_runtime_fragments.py` covers the query from the other
   end, and the call site between them is covered by the first program that
   needs a library.

5. Every emitted function that is not a frameless leaf has an unwind entry.

   BUCLE/UNWIND-1. Windows x64 requires a `.pdata` entry for every function
   that calls, saves a register, or reserves stack; only a leaf that does none
   of these may go without one, because the unwinder then finds the return
   address at `[rsp]`. LLVM emits an entry for a function only when it carries
   `uwtable` or may throw, so until `requireUnwindTables` (opt_pipeline.cpp)
   stamped every module, a function LLVM inferred `nounwind` had none - and a
   debugger, a profiler or WER lost every caller above it. The check reads the
   objects check 2 disassembles: a function that calls, pushes, or writes
   `%rsp` needs an entry, and `llvm-readobj --unwind` says whether it has one.
   It asks the object rather than the IR, because the `.ll` goldens show only
   that the attribute was stamped, not that every module reaching the code
   generator was stamped.

Checks 1 and 2 share one walk over the compile corpus, and they share it with
`harvest_runtime_abi.py` by importing its `SUITES` table rather than restating
it, so a language added there is audited here without a second edit. What they
cannot share is the emission. The harvest is pinned at `-O 0` because runtime
bodies are `internal` and the optimizer rewrites their signatures above it;
this audit must use the shipping default `-O 2`, because at `-O 0` nothing
vectorizes and an instruction-baseline check over unvectorized code is
vacuous.

BUCLE/RUNTIME-14 (DG-RT14-D). `--lto thin|full` audits the programs the
`--lto` build produces, against the same allowlist and the same pinned
vocabulary, so an instruction link-time optimization introduces fails as a
reviewable diff rather than entering a second baseline nobody reads. Under
`--lto` the emitted objects are bitcode and the machine code exists only inside
the link, and LLD's MinGW driver has no option that keeps the object it
generates. It does have `--lto-emit-asm`, so each program is linked a second
time with that option from the recipe the compiler prints, and the assembly -
one file per LTO partition - is assembled and scanned exactly as an object is.

Cases carrying `expect_error` or `harness.skip` are expected not to produce a
program and are counted, not audited. A case that fails to compile with
neither marker is reported: it is coverage this audit silently lost, which is
how a gate over a corpus quietly stops covering it.

Usage:
    python tests/runtime/check_program_target.py [--jobs N] [--language L]
    python tests/runtime/check_program_target.py --filter t253 --verbose
    python tests/runtime/check_program_target.py --write-baseline
    python tests/runtime/check_program_target.py --lto thin

Exit code 0 when every check passes. Programs are emitted under local/tmp/ per
repository artifact policy, one case at a time, and removed as soon as they
are scanned unless --keep is given.
"""

import argparse
import collections
import concurrent.futures
import json
import os
import pathlib
import re
import shutil
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]

sys.path.insert(0, str(ROOT / "tests" / "harness"))
import bucle_locator  # noqa: E402  (needs the path above)

sys.path.insert(0, str(ROOT / "tests" / "runtime"))
# The corpus walk itself, shared rather than restated. Importing is safe: the
# harvest does its work under a __main__ guard. So is the directory a case is
# compiled from (BUCLE/ABI-3): a `compile_cwd` case writes its `@save` output
# relative to it, and from ROOT that left `.buex` files in the repository root.
from harvest_runtime_abi import (SUITES, compile_cwd,  # noqa: E402
                                 languages_dir_args)

OUT_ROOT = ROOT / "local" / "tmp" / "program_target"
BASELINE = ROOT / "tests" / "runtime" / "program_instruction_baseline.json"

# Check 1. The UCRT ships as API sets, so the allowlist is one pattern plus the
# operating system's own libraries. Only kernel32.dll appears today - the
# BUCLE/DYNLOAD-1 loader reaches LoadLibrary/GetProcAddress there too - and a
# program that needs another system DLL is a reviewed addition here, not a
# silent pass.
ALLOWED_DLL_PATTERN = re.compile(r"^api-ms-win-crt-[a-z0-9-]+\.dll$")
ALLOWED_SYSTEM_DLLS = {"kernel32.dll"}

# Named purely so the diagnostic says what was found rather than only that the
# allowlist rejected it. Concept 16.2 names the first three.
NAMED_OFFENDERS = {
    "vcruntime140.dll": "the MSVC C++ runtime - the target is MinGW-UCRT",
    "vcruntime140_1.dll": "the MSVC C++ runtime - the target is MinGW-UCRT",
    "msvcp140.dll": "the MSVC C++ standard library - the target is MinGW-UCRT",
    "msvcrt.dll": "the legacy CRT, not the UCRT (see BUCLE/RUNTIME-11)",
}
_OFFENDER_PATTERN = re.compile(
    r"^(vcruntime\d*|msvcp\d*|msvcr\w*|libgcc_s_\w+|libstdc\+\+-\d+|"
    r"libwinpthread-\d+)\.dll$")

# Check 2. `llvm-objdump -d` prints "   <addr>: <hex bytes> \t<mnemonic>\t<ops>",
# and the byte column is padded to a fixed width - except when the encoding
# fills it, where the last byte is followed by the tab and no padding at all.
# So the line is split on its first tab before the bytes are matched, rather
# than matched in one pattern: a pattern that lets the byte group end on any
# whitespace eats that tab, fails, and cannot backtrack to a match, which
# silently drops every instruction whose encoding is ten bytes or longer - and
# a long encoding is exactly what an EVEX instruction with a displacement and
# an immediate has.
_INSN_HEAD = re.compile(r"^\s+[0-9a-f]+:\s+((?:[0-9a-f]{2}\s+)*[0-9a-f]{2})\s*$")

# Prefixes llvm-objdump prints as a separate leading token; the mnemonic is
# what follows. `lock` is the one a program can actually reach.
_ASM_PREFIXES = {
    "lock", "rep", "repe", "repz", "repne", "repnz", "data16", "data32",
    "addr32", "notrack", "xacquire", "xrelease", "rex64",
    "cs", "ds", "es", "fs", "gs", "ss",
}

# Legacy prefix bytes that may precede an EVEX prefix. Segment overrides only:
# EVEX admits no REX, and a lock prefix with it is invalid.
_SEGMENT_PREFIX_BYTES = {0x26, 0x2E, 0x36, 0x3E, 0x64, 0x65}
_EVEX_BYTE = 0x62

# Check 5. Disassembly is grouped under "Disassembly of section <name>:" and
# then "<address> <<symbol>>:", with addresses counted from each section's
# start - so a function is identified by its section and address together, a
# comdat function sitting at offset 0 of its own section like `main` does.
_SECTION_HEAD = re.compile(r"^Disassembly of section (.+):$")
_FUNCTION_HEAD = re.compile(r"^([0-9a-f]+) <(.+)>:$")
# `StartAddress: main (0x0)`, or `.text +0xD0 (0x18)` when the entry is written
# against the section symbol; the parenthesised value is the entry's own offset
# within .pdata, not the function's.
_UNWIND_START = re.compile(r"^\s*StartAddress:\s*(\S+)(?:\s+\+0x([0-9A-Fa-f]+))?\s")

# A case whose point is a diagnostic produces no program and is expected to
# produce none. The first two markers are exactly the pair the suites classify
# on - see behavior.py's `expect_compile_error` - and both spellings are live:
# 305 cases carry the marker file, six carry the golden alone. `harness.skip`
# is the third, for a case the suites exclude outright.
SKIP_MARKERS = ("expect_error", "expected.error.txt", "harness.skip")


# The baseline is stated in three places and they have to agree: the compiler
# that selects it, the sysroot manifest that ships beside the compiler, and the
# vocabulary pinned here. Reading all three rather than restating one is the
# same discipline check_runtime_fragments.py's check 6 applies to jit.cpp - the
# audit follows the policy instead of holding a fourth copy of it. BUCLE/OPT-2
# moved the constant out of pipeline.cpp so the JIT's middle end can tune for it
# without linking the LLD driver; reading the old file failed this check since.
PIPELINE_SOURCE = (ROOT / "src" / "compiler" / "backend" / "llvm"
                   / "opt_pipeline.cpp")
_PIPELINE_BASELINE = re.compile(
    r'kProgramCpuBaseline\s*=\s*"([^"]+)"')
SYSROOT_REL = pathlib.Path("lib/targets/x86_64-windows-ucrt")


def check_baseline_agreement(compiler: pathlib.Path) -> list:
    """Check 3: opt_pipeline.cpp, the sysroot manifest and this baseline agree."""
    stated = {}

    source = PIPELINE_SOURCE.read_text(encoding="utf-8")
    found = _PIPELINE_BASELINE.findall(source)
    if len(found) != 1:
        return [f"expected exactly one kProgramCpuBaseline in "
                f"{PIPELINE_SOURCE.relative_to(ROOT).as_posix()}, "
                f"found {found or 'none'}"]
    stated["opt_pipeline.cpp kProgramCpuBaseline"] = found[0]

    manifest = compiler.parent / SYSROOT_REL / "toolchain.json"
    if not manifest.is_file():
        return [f"no sysroot manifest at {manifest}; the install is incomplete"]
    stated["the sysroot toolchain.json"] = json.loads(
        manifest.read_text(encoding="utf-8")).get("cpuBaseline")

    if BASELINE.exists():
        stated[BASELINE.name] = json.loads(
            BASELINE.read_text(encoding="utf-8")).get("baseline")

    distinct = set(stated.values())
    if len(distinct) != 1:
        return ["the program CPU baseline is stated inconsistently: "
                + "; ".join(f"{where} says {what!r}"
                            for where, what in sorted(stated.items()))]
    print(f"[ok] CPU baseline: {distinct.pop()!r} in all "
          f"{len(stated)} places that state it")
    return []


def find_compiler() -> pathlib.Path:
    """The executable under test, chosen by bucle_locator.

    Refuses rather than guessing when both release trees are built, so an
    audit never silently reports on a compiler nobody just built.
    """
    return pathlib.Path(bucle_locator.resolve_or_exit(root=ROOT))


def find_tool(name: str, why: str) -> str:
    found = shutil.which(name) or shutil.which(name + ".exe")
    if found:
        return found
    raise SystemExit(f"{name} not found on PATH; {why}")


def cases(language: str | None, patterns: list) -> list:
    """Every compile case, or the selected subset, as (language, source)."""
    selected = []
    for lang, glob, _srcname in SUITES:
        if language and lang != language:
            continue
        for source in sorted(ROOT.glob(glob)):
            relative = source.relative_to(ROOT).as_posix()
            if patterns and not any(p in relative for p in patterns):
                continue
            selected.append((lang, source))
    return selected


def expected_not_to_compile(source: pathlib.Path) -> bool:
    return any((source.parent / marker).exists() for marker in SKIP_MARKERS)


def imported_dlls(readobj: str, exe: pathlib.Path) -> set:
    result = subprocess.run([readobj, "--coff-imports", str(exe)],
                            capture_output=True, text=True)
    if result.returncode != 0:
        raise SystemExit(f"llvm-readobj failed on {exe}: {result.stderr.strip()}")
    return {name.lower() for name in
            re.findall(r"Name:\s*(\S+\.dll)", result.stdout, re.IGNORECASE)}


def _mnemonic(rest: str) -> str:
    """The mnemonic from everything after the byte column's tab.

    `rep` and friends arrive as a field of their own ahead of the instruction
    ("rep\t\tmovsb\t..."), so a prefix is stepped over; `lock` arrives as a
    whole decoded line with nothing after it and stays as it is.
    """
    fields = [field.strip() for field in rest.split("\t")]
    fields = [field for field in fields if field]
    if not fields:
        return ""
    first = fields[0].split()[0]
    if first.lower() not in _ASM_PREFIXES:
        return first
    for field in fields[1:]:
        candidate = field.split()[0]
        if candidate.lower() not in _ASM_PREFIXES:
            return candidate
    return first


def _needs_unwind_entry(mnemonic: str, rest: str) -> bool:
    """Whether this instruction disqualifies its function as a frameless leaf.

    A call, a push, or any write to %rsp - AT&T syntax puts the destination
    last, and a trailing `# 0x...` is objdump's address comment.
    """
    if mnemonic.startswith(("call", "push")):
        return True
    return rest.split("#")[0].rstrip().endswith("%rsp")


def scan_object(objdump: str, obj: pathlib.Path):
    """(mnemonic counter, EVEX-encoded instruction samples, functions) for one
    object; `functions` maps (section, address) to [name, needs an entry]."""
    result = subprocess.run([objdump, "-d", str(obj)],
                            capture_output=True, text=True)
    if result.returncode != 0:
        raise SystemExit(f"llvm-objdump failed on {obj}: {result.stderr.strip()}")
    mnemonics = collections.Counter()
    evex = []
    functions = {}
    section, current = "", None
    for line in result.stdout.splitlines():
        heading = _SECTION_HEAD.match(line)
        if heading:
            section, current = heading.group(1), None
            continue
        function = _FUNCTION_HEAD.match(line)
        if function:
            current = (section, int(function.group(1), 16))
            functions[current] = [function.group(2), False]
            continue
        head, tab, rest = line.partition("\t")
        if not tab:
            continue
        match = _INSN_HEAD.match(head)
        if not match:
            continue
        mnemonic = _mnemonic(rest)
        if not mnemonic:
            continue
        mnemonics[mnemonic] += 1
        if current is not None and _needs_unwind_entry(mnemonic, rest):
            functions[current][1] = True
        for byte in match.group(1).split():
            value = int(byte, 16)
            if value in _SEGMENT_PREFIX_BYTES:
                continue
            if value == _EVEX_BYTE:
                evex.append(mnemonic)
            break
    return mnemonics, evex, functions


def unwind_gaps(readobj: str, obj: pathlib.Path, functions: dict):
    """(functions needing an unwind entry, the names of those without one)."""
    result = subprocess.run([readobj, "--unwind", str(obj)],
                            capture_output=True, text=True)
    if result.returncode != 0:
        raise SystemExit(f"llvm-readobj failed on {obj}: {result.stderr.strip()}")
    by_name = {name: key for key, (name, _needs) in functions.items()}
    covered = set()
    for line in result.stdout.splitlines():
        start = _UNWIND_START.match(line)
        if not start:
            continue
        symbol, offset = start.group(1), int(start.group(2) or "0", 16)
        if symbol in by_name:
            section, address = by_name[symbol]
            covered.add((section, address + offset))
        else:
            covered.add((symbol, offset))
    needing = [(key, name) for key, (name, needs) in functions.items() if needs]
    return len(needing), sorted(name for key, name in needing
                                if key not in covered)


def link_recipe(output: str) -> list:
    """The LLD argument list `--verbosity 1` prints, without argv[0]."""
    lines = output.splitlines()
    try:
        start = lines.index("bucle: link recipe:")
    except ValueError:
        return []
    recipe = []
    for line in lines[start + 1:]:
        if not line.startswith("  "):
            break
        recipe.append(line[2:])
    return recipe[1:]


def lto_machine_code(tools: dict, recipe: list, out_dir: pathlib.Path) -> list:
    """Assemble what an --lto link generates, as objects this audit can scan.

    The link is repeated with --lto-emit-asm, which writes the code generator's
    output instead of linking it; LLD names each partition's file after the
    output, so they are found by glob rather than predicted.
    """
    args = list(recipe)
    stem = out_dir / "lto_codegen"
    args[args.index("-o") + 1] = str(stem)
    emitted = subprocess.run([tools["ld.lld"], "--lto-emit-asm", *args],
                             capture_output=True, text=True)
    if emitted.returncode != 0:
        raise SystemExit(f"--lto-emit-asm link failed in {out_dir}: "
                         f"{emitted.stderr.strip()[-400:]}")
    objects = []
    for asm in sorted(out_dir.glob(stem.name + "*")):
        if asm.suffix == ".o":
            continue
        obj = asm.with_name(asm.name + ".o")
        assembled = subprocess.run(
            [tools["clang"], "--target=x86_64-w64-windows-gnu", "-c",
             "-x", "assembler", str(asm), "-o", str(obj)],
            capture_output=True, text=True)
        if assembled.returncode != 0:
            raise SystemExit(f"assembling {asm} failed: "
                             f"{assembled.stderr.strip()[-400:]}")
        objects.append(obj)
    if not objects:
        raise SystemExit(f"--lto-emit-asm wrote no assembly in {out_dir}")
    return objects


def audit_case(compiler: pathlib.Path, tools: dict, language: str,
               source: pathlib.Path, keep: bool, lto: str | None):
    """Build one program and read both its import table and its objects."""
    readobj, objdump = tools["llvm-readobj"], tools["llvm-objdump"]
    case = source.parent.name
    out_dir = OUT_ROOT / language / case
    if out_dir.exists():
        shutil.rmtree(out_dir, ignore_errors=True)
    out_dir.mkdir(parents=True, exist_ok=True)
    try:
        # `--verbosity 1` on every case rather than only under --lto since
        # BUCHAR/1-39. It costs a printed recipe and it is what lets check 1 ask
        # whether a program's own link line ASKED for a library it imports,
        # instead of comparing against one list for every program in the corpus.
        lto_args = [f"--lto={lto}"] if lto else []
        cwd = compile_cwd(source, OUT_ROOT / "cwd", language)
        built = subprocess.run(
            [str(compiler), "compile", "--language", language,
             "--mode", "hardcoded", "--emit", "exe", *lto_args,
             "--verbosity", "1", *languages_dir_args(cwd != ROOT),
             "--output-dir", str(out_dir), str(source)],
            capture_output=True, text=True, cwd=cwd)
        exe = out_dir / (source.stem + ".exe")
        if built.returncode != 0 or not exe.exists():
            return {"language": language, "case": case, "built": False,
                    "expected_skip": expected_not_to_compile(source),
                    "stderr": (built.stderr or built.stdout)[-400:]}

        dlls = imported_dlls(readobj, exe)
        recipe = link_recipe(built.stdout + built.stderr)
        mnemonics = collections.Counter()
        evex = []
        unwind_needed, unwound = 0, []
        scanned = (lto_machine_code(tools, recipe, out_dir)
                   if lto else sorted(out_dir.glob("*.obj")))
        for obj in scanned:
            found, wide, functions = scan_object(objdump, obj)
            mnemonics.update(found)
            evex += [f"{obj.name}:{m}" for m in wide]
            needed, missing = unwind_gaps(readobj, obj, functions)
            unwind_needed += needed
            unwound += [f"{obj.name}:{name}" for name in missing]
        return {"language": language, "case": case, "built": True,
                "dlls": dlls, "mnemonics": mnemonics, "evex": evex,
                "unwind_needed": unwind_needed, "unwind_gaps": unwound,
                "libraries": set(_recipe_libraries(recipe))}
    finally:
        if not keep:
            shutil.rmtree(out_dir, ignore_errors=True)


# BUCLE/NETWORKING, DG-NET-C. One case, compiled twice, to read the link
# recipe rather than the program. It is a fixed case rather than one of the
# selected corpus because this check is about the recipe's COMPOSITION, which is
# the same for every program, and because --language/--filter must not be able
# to select it away.
RECIPE_CASE = pathlib.Path("tests/buchar/cases/compile/t24_cast_builtins/main.bu")


def _recipe_libraries(recipe: list) -> list:
    """The `-l<name>` entries of a recipe, in order and with repeats kept.

    Repeats are the point rather than noise: the sysroot's own library group is
    emitted twice to close the circular mingwex/msvcrt dependency under
    single-pass GNU archive resolution, so a multiset is the only form in which
    "one more kernel32 than before" is a statement.
    """
    return [argument[2:] for argument in recipe if argument.startswith("-l")]


def check_link_recipe(compiler: pathlib.Path, keep: bool) -> list:
    """Check 4: the link line carries the sysroot's libraries, plus exactly what
    a supplier asked for.

    BUCLE/NETWORKING, DG-NET-C. `linkObjects` composes a program's `-l` set from
    two sources: the sysroot manifest's `defaultLibs`, which every program gets,
    and `extraDefaultLibs`, which a caller supplies per program. The second is
    how a fragment's `requiresLibraries` reaches lld, and it is how
    `--heaptrc-trace` has reached kernel32 since HEAPTRC's Tier B.

    Neither half had a test. Two assertions close both.

    **A program that asked for nothing carries nothing extra.** This is the
    DG-NET-C property itself, stated from the program's end: the gate's rejected
    option was to put `ws2_32` in `defaultLibs`, and the whole argument against
    it was that "which host libraries does this program require" must stay
    answerable from the program. If that answer ever silently widens - a library
    added to the manifest, a supplier that fires unconditionally - this fails.
    The expectation is read out of `toolchain.json` rather than restated, so a
    deliberate manifest change moves both sides together and an accidental one
    moves neither.

    **A program that asked for something carries exactly that.**
    `--heaptrc-trace` pushes one `kernel32` through `extraDefaultLibs`, so its
    recipe must carry exactly one more `-lkernel32` than the plain one. This is
    the only positive exercise of that channel available today: the other
    supplier is the socket fragment, and no program can select it until a
    language surface names its symbols. When one does, the same channel is
    already under test here.

    What this does not cover is stated rather than implied: it proves the channel
    reaches lld, not that `finalize_program_runtime` feeds it from
    `runtimeModuleRequiredLibraries`. Check 9 of `check_runtime_fragments.py`
    covers the query from the other end; the four-line call site between them is
    covered by the first program that needs a library.
    """
    source = ROOT / RECIPE_CASE
    if not source.is_file():
        return [f"the link-recipe case is missing: {RECIPE_CASE.as_posix()}"]

    manifest = compiler.parent / SYSROOT_REL / "toolchain.json"
    if not manifest.is_file():
        return [f"no sysroot manifest at {SYSROOT_REL.as_posix()}, so the "
                f"expected library set cannot be derived"]
    default_libs = [name for name in
                    json.loads(manifest.read_text(encoding="utf-8"))["defaultLibs"]
                    if not name.endswith(".a")]

    out_dir = OUT_ROOT / "link_recipe"
    failures = []

    def compile_with(extra: list, tag: str):
        target = out_dir / tag
        target.mkdir(parents=True, exist_ok=True)
        built = subprocess.run(
            [str(compiler), "compile", "--language", "buchar",
             "--mode", "hardcoded", "--emit", "exe", "--verbosity", "1",
             *extra, "--output-dir", str(target), str(source)],
            capture_output=True, text=True, cwd=ROOT)
        return built, link_recipe(built.stdout + built.stderr)

    try:
        plain_run, plain = compile_with([], "plain")
        if not plain:
            return ["the plain compile printed no link recipe, so neither half "
                    "of the link line could be read: "
                    + (plain_run.stderr or plain_run.stdout)[-300:]]

        found = _recipe_libraries(plain)
        if found != default_libs:
            failures.append(
                "a program that requires no host library does not carry the "
                "sysroot's library set exactly:\n"
                f"  toolchain.json: {default_libs}\n"
                f"  link recipe:    {found}\n"
                "  - an entry the manifest does not name reached the link line "
                "from somewhere else, which is the widening DG-NET-C's "
                "per-program answer exists to prevent")
        else:
            print(f"[ok] a program requiring nothing carries the sysroot's "
                  f"{len(found)} libraries and nothing else")

        traced_run, traced = compile_with(["--heaptrc-trace"], "heaptrc")
        if not traced:
            # The Tier B runtime ships beside the compiler; without it the flag
            # refuses by design, and the channel simply cannot be measured here.
            print("[skip] --heaptrc-trace produced no recipe, so the "
                  "extraDefaultLibs channel could not be measured: "
                  + (traced_run.stderr or traced_run.stdout).strip()[-200:])
            return failures

        extra = collections.Counter(_recipe_libraries(traced))
        extra.subtract(collections.Counter(found))
        added = sorted((name, count) for name, count in extra.items() if count)
        if added != [("kernel32", 1)]:
            failures.append(
                "--heaptrc-trace did not add exactly one kernel32 to the link "
                f"recipe; the difference was {added or '[]'} - the "
                "extraDefaultLibs channel is how a runtime fragment's "
                "requiresLibraries reaches lld (BUCLE/NETWORKING, DG-NET-C), "
                "and a supplier that no longer reaches it would leave the first "
                "socket program failing on an undefined platform symbol")
        else:
            print("[ok] a supplier's library reaches the link recipe through "
                  "extraDefaultLibs")
    finally:
        if not keep:
            shutil.rmtree(out_dir, ignore_errors=True)

    return failures


def check_imports(results: list) -> list:
    """Check 1: every imported DLL is a UCRT API set, an allowed system DLL, or
    one the program's own link recipe asked for.

    The third clause arrived with BUCHAR/1-39, the first phase to produce a
    program that requires a host library, and it is deliberately not a fourth
    entry in ALLOWED_SYSTEM_DLLS. That list is unconditional - every program in
    the corpus may import kernel32 - and putting ws2_32 beside it would say that
    any program may import Winsock, which is exactly the widening DG-NET-C
    refused when it declined to add ws2_32 to the sysroot's defaultLibs.

    Asking the recipe instead keeps the per-program answer per-program: a
    program imports ws2_32 only if fragment selection put -lws2_32 on its link
    line, and an import that arrives WITHOUT a recipe entry - from a stray
    default, a pragma, or a widened sysroot manifest - still fails here, which
    is the case this check exists for.
    """
    failures = []
    distinct = collections.Counter()
    for row in results:
        if not row["built"]:
            continue
        distinct[frozenset(row["dlls"])] += 1
        requested = row.get("libraries") or set()
        unexpected = sorted(
            dll for dll in row["dlls"]
            if not ALLOWED_DLL_PATTERN.match(dll)
            and dll not in ALLOWED_SYSTEM_DLLS
            and dll[:-4] not in requested)
        if unexpected:
            described = []
            for dll in unexpected:
                note = NAMED_OFFENDERS.get(dll)
                if note is None and _OFFENDER_PATTERN.match(dll):
                    note = "a C/C++ runtime that does not ship beside the program"
                described.append(f"{dll}" + (f" ({note})" if note else ""))
            failures.append(
                f"{row['language']}/{row['case']}: imports "
                f"{', '.join(described)} - a program may import the UCRT API "
                f"sets, {', '.join(sorted(ALLOWED_SYSTEM_DLLS))}, and a library "
                f"its own link recipe asked for; this one's asked for "
                f"{sorted(requested) or '[]'}")
    if not failures:
        print(f"[ok] import tables: {len(distinct)} distinct import sets, "
              f"all UCRT API sets plus "
              f"{', '.join(sorted(ALLOWED_SYSTEM_DLLS))}")
        for dll_set, count in distinct.most_common():
            extra = sorted(dll_set - ALLOWED_SYSTEM_DLLS)
            short = [dll.replace("api-ms-win-crt-", "").replace("-l1-1-0.dll", "")
                     for dll in extra]
            print(f"       {count:4d}x  {len(extra)} API sets: "
                  f"{', '.join(short)}")
    return failures


def load_baseline() -> set | None:
    if not BASELINE.exists():
        return None
    return set(json.loads(BASELINE.read_text(encoding="utf-8"))["mnemonics"])


def write_baseline(mnemonics: collections.Counter) -> None:
    # newline="\n": the repository is .gitattributes eol=lf, and write_text on
    # Windows would translate every line ending, turning a re-recorded baseline
    # into a whole-file diff nobody can review.
    BASELINE.write_text(json.dumps({
        "note": "Instruction mnemonics the compile corpus emits at the default "
                "-O 2 for the x86-64-v3 program baseline (DG-TC-B). Recorded by "
                "check_program_target.py --write-baseline; a mnemonic arriving "
                "here is a codegen change, and one outside x86-64-v3 is a "
                "defect. See opt_pipeline.cpp kProgramCpuBaseline.",
        "baseline": "x86-64-v3",
        "mnemonics": sorted(mnemonics),
    }, indent=1) + "\n", encoding="utf-8", newline="\n")
    print(f"wrote {BASELINE.relative_to(ROOT).as_posix()} "
          f"({len(mnemonics)} mnemonics)")


def check_cpu_baseline(results: list, mnemonics: collections.Counter) -> list:
    """Check 2: no EVEX encoding, and no mnemonic outside the pinned set."""
    failures = []

    wide = [(row, row["evex"]) for row in results
            if row["built"] and row["evex"]]
    if wide:
        for row, found in wide[:5]:
            failures.append(
                f"{row['language']}/{row['case']}: {len(found)} EVEX-encoded "
                f"instructions ({', '.join(sorted(set(found))[:6])}) - EVEX is "
                f"AVX-512/APX and the program baseline is x86-64-v3 "
                f"(opt_pipeline.cpp kProgramCpuBaseline); is --cpu native set, or "
                f"has the target machine gone back to getHostCPUName()?")
        if len(wide) > 5:
            failures.append(f"... and {len(wide) - 5} further cases with "
                            f"EVEX-encoded instructions")
    else:
        print(f"[ok] CPU baseline: no EVEX-encoded instruction in any emitted "
              f"object")

    allowed = load_baseline()
    if allowed is None:
        failures.append(
            f"no instruction baseline at "
            f"{BASELINE.relative_to(ROOT).as_posix()}; record one with "
            f"check_program_target.py --write-baseline")
        return failures

    added = sorted(set(mnemonics) - allowed)
    removed = sorted(allowed - set(mnemonics))
    if added:
        failures.append(
            "emitted instructions outside the pinned x86-64-v3 vocabulary: "
            + ", ".join(f"{m} (x{mnemonics[m]})" for m in added)
            + " - if every one of these is within x86-64-v3 and the codegen "
              "change is intended, re-record with "
              "check_program_target.py --write-baseline")
    elif removed:
        # Not a failure: a mnemonic can legitimately stop being emitted, and a
        # narrowed corpus must not fail a gate. Reported so the drift is
        # visible and the baseline can be tightened deliberately.
        print(f"[ok] CPU baseline: {len(mnemonics)} mnemonics, all pinned "
              f"({len(removed)} pinned mnemonics no longer emitted: "
              f"{', '.join(removed[:8])}{'...' if len(removed) > 8 else ''})")
    else:
        print(f"[ok] CPU baseline: {len(mnemonics)} mnemonics, exactly the "
              f"pinned x86-64-v3 vocabulary")
    return failures


def check_unwind_tables(results: list) -> list:
    """Check 5: every function that is not a frameless leaf has a .pdata entry."""
    failures = []
    built = [row for row in results if row["built"]]
    gapped = [row for row in built if row["unwind_gaps"]]
    for row in gapped[:5]:
        found = row["unwind_gaps"]
        failures.append(
            f"{row['language']}/{row['case']}: {len(found)} functions that "
            f"call, push or move %rsp have no .pdata entry "
            f"({', '.join(found[:4])}{', ...' if len(found) > 4 else ''}) - "
            f"Windows x64 cannot unwind through them; does every module still "
            f"pass through requireUnwindTables (opt_pipeline.cpp)?")
    if len(gapped) > 5:
        failures.append(f"... and {len(gapped) - 5} further cases with "
                        f"functions lacking an unwind entry")
    if not gapped:
        print(f"[ok] unwind tables: all "
              f"{sum(row['unwind_needed'] for row in built)} emitted functions "
              f"that call or reserve stack have a .pdata entry")
    return failures


def check_coverage(results: list) -> list:
    """Every case that produced no program was expected to produce none."""
    lost = [row for row in results
            if not row["built"] and not row["expected_skip"]]
    for row in lost[:10]:
        failures_note = row["stderr"].strip().splitlines()
        detail = failures_note[-1] if failures_note else "no diagnostic"
        print(f"       {row['language']}/{row['case']}: {detail}")
    if lost:
        return [f"{len(lost)} cases produced no program and carry neither "
                f"expect_error nor harness.skip, so this audit does not cover "
                f"them (listed above)"]
    return []


def audit_corpus(compiler: pathlib.Path, tools: dict, selected: list,
                 args: argparse.Namespace, lto: str | None) -> list:
    """Build and read every selected case once, in one build configuration."""
    results = []
    with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as pool:
        futures = [pool.submit(audit_case, compiler, tools,
                               language, source, args.keep, lto)
                   for language, source in selected]
        for future in concurrent.futures.as_completed(futures):
            row = future.result()
            results.append(row)
            if args.verbose:
                state = "built" if row["built"] else (
                    "skipped" if row["expected_skip"] else "FAILED TO BUILD")
                print(f"  {row['language']}/{row['case']}: {state}")

    # A case that produced no program and was not expected to is retried once,
    # serially. Some BUCHAR cases write their snapshot to a fixed shared path
    # (`@snapshot[file="local/tmp/buchar_save_sink/..."]`), so two of them
    # running at once race over one file and one loses. That is a property of
    # the corpus, not of the compiler, and without the retry this gate reports
    # an intermittent coverage loss that is not real. It hides nothing: a case
    # that genuinely cannot compile fails the retry too.
    retried = [row for row in results
               if not row["built"] and not row["expected_skip"]]
    if retried:
        print(f"retrying {len(retried)} unexplained build failures serially")
        by_case = {(row["language"], row["case"]): row for row in results}
        for row in retried:
            language, source = next(
                (lang, src) for lang, src in selected
                if lang == row["language"] and src.parent.name == row["case"])
            again = audit_case(compiler, tools, language, source,
                               args.keep, lto)
            by_case[(row["language"], row["case"])] = again
            print(f"  {language}/{row['case']}: "
                  f"{'built on retry' if again['built'] else 'still no program'}")
        results = list(by_case.values())
    return results


def _jobs(value: str) -> int:
    if value == "auto":
        # Twice the core count, because a job spends nearly all of its time
        # waiting on a child process - one compile, one readobj, one objdump
        # per object - rather than computing. The gain is small and worth
        # stating honestly: measured over the whole corpus, 8 jobs take 4m25s
        # and 16 take 4m01s. What dominates is emitting and then deleting 869
        # programs, and that cost is deliberate; keeping them would leave a
        # quarter of a gigabyte under local/tmp.
        return max(1, (os.cpu_count() or 4) * 2)
    count = int(value)
    if count < 1:
        raise argparse.ArgumentTypeError("--jobs must be positive or 'auto'")
    return count


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Audit the emitted program's import table and CPU baseline.")
    parser.add_argument("--jobs", type=_jobs, default="auto", metavar="N",
                        help="parallel case jobs: positive integer or 'auto' "
                             "(default: auto; the whole corpus takes ~4 min)")
    parser.add_argument("--language", choices=[s[0] for s in SUITES],
                        help="audit one language instead of all three")
    parser.add_argument("--filter", action="append", default=[],
                        help="case-path substring; repeatable")
    parser.add_argument("--verbose", action="store_true",
                        help="print every case as it is audited")
    parser.add_argument("--keep", action="store_true",
                        help="keep the emitted programs for inspection")
    parser.add_argument("--write-baseline", action="store_true",
                        help="record the emitted instruction vocabulary as the "
                             "committed baseline")
    parser.add_argument("--lto", choices=("thin", "full"), default=None,
                        help="audit the programs an --lto=<mode> build "
                             "produces, against the same baseline")
    args = parser.parse_args()

    # The pinned vocabulary is the default build's. An --lto audit is read
    # against it; letting it rewrite the file would make the default gate
    # accept whatever link-time optimization happened to emit.
    if args.write_baseline and args.lto:
        print("--write-baseline records the default build; drop --lto",
              file=sys.stderr)
        return 2

    # A baseline is a statement about the whole corpus. Recording one from a
    # subset would pin a vocabulary narrower than what ships and fail every
    # case outside the selection on the next run.
    if args.write_baseline and (args.language or args.filter):
        print("--write-baseline records the whole corpus; drop --language and "
              "--filter", file=sys.stderr)
        return 2

    compiler = find_compiler()
    tools = {
        "llvm-readobj": find_tool("llvm-readobj", "it reads the COFF import tables"),
        "llvm-objdump": find_tool("llvm-objdump", "it disassembles the emitted objects"),
    }
    if args.lto or args.write_baseline:
        tools["ld.lld"] = find_tool("ld.lld", "--lto relinks to emit the LTO code")
        tools["clang"] = find_tool("clang", "--lto assembles the LTO code")
    print(f"compiler: {compiler.relative_to(ROOT).as_posix()}")

    selected = cases(args.language, args.filter)
    if not selected:
        print("no cases selected", file=sys.stderr)
        return 2
    print(f"auditing {len(selected)} compile cases at the default -O 2"
          f"{f' with --lto={args.lto}' if args.lto else ''} ({args.jobs} jobs)")

    if OUT_ROOT.exists():
        shutil.rmtree(OUT_ROOT, ignore_errors=True)

    # DG-RT14-E. The pinned vocabulary describes every build the compiler
    # ships - the default one and both --lto modes - so recording it audits all
    # three and keeps the union. An ordinary audit reads one of them.
    configurations = [None, "thin", "full"] if args.write_baseline else [args.lto]
    results = []
    for lto in configurations:
        if len(configurations) > 1:
            print(f"recording pass: "
                  f"{f'--lto={lto}' if lto else 'default build'}")
        results += audit_corpus(compiler, tools, selected, args, lto)

    built = [row for row in results if row["built"]]
    skipped = len(results) - len(built)
    print(f"built {len(built)} programs; {skipped} produced none "
          f"(error-diagnostic and skipped cases)")
    if not built:
        print("no program was built, so neither gate was exercised",
              file=sys.stderr)
        return 2

    mnemonics = collections.Counter()
    for row in built:
        mnemonics.update(row["mnemonics"])

    if args.write_baseline:
        write_baseline(mnemonics)

    failures = check_baseline_agreement(compiler)
    failures += check_link_recipe(compiler, args.keep)
    failures += check_imports(results)
    failures += check_cpu_baseline(results, mnemonics)
    failures += check_unwind_tables(results)
    failures += check_coverage(results)

    if not args.keep and OUT_ROOT.exists():
        shutil.rmtree(OUT_ROOT, ignore_errors=True)

    if failures:
        print()
        for failure in failures:
            print("FAIL: " + failure)
        return 1
    print("\nthe emitted program's target holds: UCRT imports, x86-64-v3 "
          "instructions, unwind tables, and a link line carrying only what was "
          "asked for")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
