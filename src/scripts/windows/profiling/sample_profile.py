# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Sample where a Windows x64 program spends its time (BUCHAR/BENCHMARK-1).

A sampling profiler for executables built by this repository, written because
the development machine has none and the question it answers - which function,
and which instruction, is a BUCHAR program slow in - came up the first time a
BUCHAR program was compared with the same program in C++.

HOW IT SAMPLES. It starts the program itself, and about every `--interval`
milliseconds suspends the program's main thread, reads its instruction pointer,
walks its stack with dbghelp's `StackWalk64`, and resumes it. Nothing is
injected and nothing is recompiled, so the program measured is the program
shipped. Exe frames are named from the executable's COFF symbol table through
`llvm-nm`; DLL frames are named from each DLL's export table, read from disk.

WHAT IT REPORTS.

  self       the function the instruction pointer was in - where time goes
  inclusive  every function on the stack - what time is spent under
  edges      caller -> leaf pairs, which say who asked for the expensive leaf
  annotate   with `--annotate NAME`, the disassembly of the first function
             whose name contains NAME, each instruction with its share

READING IT HONESTLY.

* Self time needs no stack walk and is the reliable figure.
* Callers above a function are lost when that function has no unwind entry.
  Since `BUCLE/UNWIND-1` every function BUCLE emits that calls or reserves
  stack has one, so a residual gap lies in code it did not emit - a program
  built by an older compiler, or the heap internals under `realloc`. Such a
  sample still counts in self time; the gap in its stack reads
  `<caller lost>`, and the frames the walk recovers above it still count.
* A DLL frame is named by the nearest exported symbol at or below it. Internal
  functions of ntdll's heap therefore borrow neighbouring names such as
  `RtlCreateTimer`. Read every `ntdll.dll!` line under an allocation as heap.
* A sample lands on the instruction AFTER a long-latency one, so in an
  annotation the cost of an `idiv` shows on the line that follows it.
* Only the main thread is sampled. Every program in this repository has one.
* The thread is stopped while its stack is walked, so the program runs about
  twice as long as it would alone. Read shares, not seconds: a stopped thread
  executes nothing, so the stop does not bias where the samples land.

THE TOOLS. `llvm-nm`, `llvm-cxxfilt` and `llvm-objdump` are taken from the
directory of the compiler that built the selected tree, read from its
`CMakeCache.txt`, so the symbols are read by the toolchain that wrote them.
`--llvm-bin` names a directory instead.

The program's standard output and error go to NUL, so a program that prints a
hundred thousand digits costs nothing to profile. Its standard input is the
profiler's own, so a program that reads its input is profiled by redirecting
the profiler's. PowerShell has no `<`; run that line from `cmd` or bash.

Usage:
    python src/scripts/windows/profiling/sample_profile.py --build dev -- \\
        local/tmp/benchmarks/chudnovsky/buchar/pi.exe 100000 1
    python src/scripts/windows/profiling/sample_profile.py --build dev \\
        --annotate schoolbook -- local/tmp/benchmarks/chudnovsky/buchar/pi.exe 100000 1
    python src/scripts/windows/profiling/sample_profile.py --build dev -- \\
        local/tmp/benchmarks/knucleotide/buchar/knucleotide.exe < input.txt
"""

from __future__ import annotations

import argparse
import bisect
import collections
import ctypes
import ctypes.wintypes as wt
import json
import pathlib
import re
import struct
import subprocess
import sys
import time

ROOT = pathlib.Path(__file__).resolve().parents[4]
sys.path.insert(0, str(ROOT / "tests" / "harness"))
import bucle_locator  # noqa: E402  (needs the path above)

CREATE_SUSPENDED = 0x4
STARTF_USESTDHANDLES = 0x100
STD_INPUT_HANDLE = -10 & 0xFFFFFFFF
DUPLICATE_SAME_ACCESS = 0x2
INVALID_HANDLE_VALUE = (1 << 64) - 1
LIST_MODULES_ALL = 0x3
CONTEXT_FULL = 0x100000 | 0x1 | 0x2 | 0x8
IMAGE_FILE_MACHINE_AMD64 = 0x8664
ADDR_MODE_FLAT = 3
STILL_RUNNING = 0x102

# The x64 CONTEXT record: 1232 bytes, 16-byte aligned, fields at these offsets.
CONTEXT_SIZE = 1232
OFFSET_FLAGS, OFFSET_RSP, OFFSET_RBP, OFFSET_RIP = 0x30, 0x98, 0xA0, 0xF8
MAX_FRAMES = 64
LOST = "<caller lost>"


class StartupInfo(ctypes.Structure):
    _fields_ = [("cb", wt.DWORD), ("lpReserved", wt.LPWSTR),
                ("lpDesktop", wt.LPWSTR), ("lpTitle", wt.LPWSTR),
                ("dwX", wt.DWORD), ("dwY", wt.DWORD), ("dwXSize", wt.DWORD),
                ("dwYSize", wt.DWORD), ("dwXCountChars", wt.DWORD),
                ("dwYCountChars", wt.DWORD), ("dwFillAttribute", wt.DWORD),
                ("dwFlags", wt.DWORD), ("wShowWindow", wt.WORD),
                ("cbReserved2", wt.WORD), ("lpReserved2", ctypes.c_void_p),
                ("hStdInput", wt.HANDLE), ("hStdOutput", wt.HANDLE),
                ("hStdError", wt.HANDLE)]


class ProcessInformation(ctypes.Structure):
    _fields_ = [("hProcess", wt.HANDLE), ("hThread", wt.HANDLE),
                ("dwProcessId", wt.DWORD), ("dwThreadId", wt.DWORD)]


class SecurityAttributes(ctypes.Structure):
    _fields_ = [("nLength", wt.DWORD), ("lpSecurityDescriptor", ctypes.c_void_p),
                ("bInheritHandle", wt.BOOL)]


class Address64(ctypes.Structure):
    _fields_ = [("Offset", ctypes.c_uint64), ("Segment", wt.WORD),
                ("Mode", ctypes.c_int)]


class StackFrame64(ctypes.Structure):
    _fields_ = [("AddrPC", Address64), ("AddrReturn", Address64),
                ("AddrFrame", Address64), ("AddrStack", Address64),
                ("AddrBStore", Address64), ("FuncTableEntry", ctypes.c_void_p),
                ("Params", ctypes.c_uint64 * 4), ("Far", wt.BOOL),
                ("Virtual", wt.BOOL), ("Reserved", ctypes.c_uint64 * 3),
                ("KdHelp", ctypes.c_uint64 * 20)]


class ModuleInfo(ctypes.Structure):
    _fields_ = [("lpBaseOfDll", ctypes.c_void_p), ("SizeOfImage", wt.DWORD),
                ("EntryPoint", ctypes.c_void_p)]


def bind_windows():
    """kernel32, psapi and dbghelp, with the signatures this file calls."""
    k32 = ctypes.WinDLL("kernel32", use_last_error=True)
    psapi = ctypes.WinDLL("psapi", use_last_error=True)
    dbghelp = ctypes.WinDLL("dbghelp", use_last_error=True)
    k32.CreateFileW.restype = wt.HANDLE
    k32.CreateFileW.argtypes = [wt.LPCWSTR, wt.DWORD, wt.DWORD,
                                ctypes.c_void_p, wt.DWORD, wt.DWORD, wt.HANDLE]
    k32.GetStdHandle.restype = wt.HANDLE
    k32.GetStdHandle.argtypes = [wt.DWORD]
    k32.GetCurrentProcess.restype = wt.HANDLE
    k32.DuplicateHandle.argtypes = [wt.HANDLE, wt.HANDLE, wt.HANDLE,
                                    ctypes.POINTER(wt.HANDLE), wt.DWORD,
                                    wt.BOOL, wt.DWORD]
    k32.CreateProcessW.argtypes = [wt.LPCWSTR, wt.LPWSTR, ctypes.c_void_p,
                                   ctypes.c_void_p, wt.BOOL, wt.DWORD,
                                   ctypes.c_void_p, wt.LPCWSTR,
                                   ctypes.c_void_p, ctypes.c_void_p]
    k32.GetThreadContext.argtypes = [wt.HANDLE, ctypes.c_void_p]
    k32.SuspendThread.argtypes = [wt.HANDLE]
    k32.SuspendThread.restype = wt.DWORD
    k32.ResumeThread.argtypes = [wt.HANDLE]
    k32.ResumeThread.restype = wt.DWORD
    k32.WaitForSingleObject.argtypes = [wt.HANDLE, wt.DWORD]
    k32.WaitForSingleObject.restype = wt.DWORD
    k32.CloseHandle.argtypes = [wt.HANDLE]
    psapi.EnumProcessModulesEx.argtypes = [
        wt.HANDLE, ctypes.POINTER(wt.HMODULE), wt.DWORD,
        ctypes.POINTER(wt.DWORD), wt.DWORD]
    psapi.GetModuleFileNameExW.argtypes = [wt.HANDLE, wt.HMODULE, wt.LPWSTR,
                                           wt.DWORD]
    psapi.GetModuleInformation.argtypes = [wt.HANDLE, wt.HMODULE,
                                           ctypes.POINTER(ModuleInfo), wt.DWORD]
    dbghelp.SymInitializeW.argtypes = [wt.HANDLE, wt.LPCWSTR, wt.BOOL]
    dbghelp.SymCleanup.argtypes = [wt.HANDLE]
    dbghelp.SymRefreshModuleList.argtypes = [wt.HANDLE]
    dbghelp.SymLoadModuleExW.restype = ctypes.c_uint64
    dbghelp.SymLoadModuleExW.argtypes = [wt.HANDLE, wt.HANDLE, wt.LPCWSTR,
                                         wt.LPCWSTR, ctypes.c_uint64, wt.DWORD,
                                         ctypes.c_void_p, wt.DWORD]
    dbghelp.StackWalk64.argtypes = [wt.DWORD, wt.HANDLE, wt.HANDLE,
                                    ctypes.POINTER(StackFrame64),
                                    ctypes.c_void_p, ctypes.c_void_p,
                                    ctypes.c_void_p, ctypes.c_void_p,
                                    ctypes.c_void_p]
    return k32, psapi, dbghelp


# -- symbols ------------------------------------------------------------------

def image_base(path: pathlib.Path) -> int:
    """The preferred image base from a PE32+ optional header."""
    data = path.read_bytes()[:4096]
    header = struct.unpack_from("<I", data, 0x3C)[0]
    return struct.unpack_from("<Q", data, header + 24 + 24)[0]


def exe_symbols(path: pathlib.Path, llvm_bin: pathlib.Path):
    """Sorted (virtual address, name) of the executable's code symbols."""
    listing = subprocess.run(
        [str(llvm_bin / "llvm-nm"), "--defined-only", "-n", str(path)],
        stdin=subprocess.DEVNULL, capture_output=True, text=True,
        check=True).stdout
    addresses, names = [], []
    for line in listing.splitlines():
        parts = line.split()
        if len(parts) == 3 and parts[1] in ("T", "t"):
            addresses.append(int(parts[0], 16))
            names.append(parts[2])
    try:
        readable = subprocess.run(
            [str(llvm_bin / "llvm-cxxfilt")], input="\n".join(names),
            capture_output=True, text=True, check=True).stdout.splitlines()
        if len(readable) == len(names):
            names = readable
    except (OSError, subprocess.CalledProcessError):
        pass
    return addresses, names


def dll_exports(path: str):
    """Sorted (rva, name) of a DLL's named exports, read from the file."""
    try:
        data = pathlib.Path(path).read_bytes()
    except OSError:
        return [], []
    header = struct.unpack_from("<I", data, 0x3C)[0]
    sections = struct.unpack_from("<H", data, header + 6)[0]
    optional = header + 24
    optional_size = struct.unpack_from("<H", data, header + 20)[0]
    export_rva = struct.unpack_from("<I", data, optional + 112)[0]
    table = []
    for index in range(sections):
        at = optional + optional_size + 40 * index
        virtual_size, virtual_address, raw_size, raw = struct.unpack_from(
            "<IIII", data, at + 8)
        table.append((virtual_address, max(virtual_size, raw_size), raw))

    def offset(rva):
        for virtual_address, size, raw in table:
            if virtual_address <= rva < virtual_address + size:
                return rva - virtual_address + raw
        return None

    directory = offset(export_rva) if export_rva else None
    if directory is None:
        return [], []
    _, count, functions, names, ordinals = struct.unpack_from(
        "<IIIII", data, directory + 20)
    entries = []
    for index in range(count):
        name_rva = struct.unpack_from("<I", data, offset(names) + 4 * index)[0]
        ordinal = struct.unpack_from("<H", data, offset(ordinals) + 2 * index)[0]
        rva = struct.unpack_from("<I", data, offset(functions) + 4 * ordinal)[0]
        start = offset(name_rva)
        entries.append((rva, data[start:data.index(bytes(1), start)].decode()))
    entries.sort()
    return [rva for rva, _ in entries], [name for _, name in entries]


# -- the sampler --------------------------------------------------------------

class Profiler:
    def __init__(self, command: list[str], llvm_bin: pathlib.Path):
        self.k32, self.psapi, self.dbghelp = bind_windows()
        self.exe = pathlib.Path(command[0]).resolve()
        self.command = [str(self.exe)] + command[1:]
        self.preferred = image_base(self.exe)
        self.addresses, self.names = exe_symbols(self.exe, llvm_bin)
        self.modules = []          # (base, size, short name, rvas, names)
        self.module_names = {}
        self.base = None
        self.names_by_pc = {}

    def start(self):
        attributes = SecurityAttributes(ctypes.sizeof(SecurityAttributes),
                                        None, True)
        null = self.k32.CreateFileW("NUL", 0x40000000, 3,
                                    ctypes.byref(attributes), 3, 0, None)
        startup = StartupInfo()
        startup.cb = ctypes.sizeof(startup)
        startup.dwFlags = STARTF_USESTDHANDLES
        startup.hStdOutput = null
        startup.hStdError = null
        # The program reads the profiler's own stdin, through an inheritable
        # duplicate; a profiler with no stdin leaves the program none either.
        stdin = wt.HANDLE()
        own = self.k32.GetStdHandle(STD_INPUT_HANDLE)
        if own not in (None, INVALID_HANDLE_VALUE) and self.k32.DuplicateHandle(
                self.k32.GetCurrentProcess(), own, self.k32.GetCurrentProcess(),
                ctypes.byref(stdin), 0, True, DUPLICATE_SAME_ACCESS):
            startup.hStdInput = stdin
        self.info = ProcessInformation()
        line = ctypes.create_unicode_buffer(subprocess.list2cmdline(self.command))
        if not self.k32.CreateProcessW(None, line, None, None, True,
                                       CREATE_SUSPENDED, None, None,
                                       ctypes.byref(startup),
                                       ctypes.byref(self.info)):
            sys.exit(f"error: cannot start {self.exe}: "
                     f"Windows error {ctypes.get_last_error()}")
        self.k32.CloseHandle(null)
        if stdin:
            self.k32.CloseHandle(stdin)
        self.k32.ResumeThread(self.info.hThread)
        # The loader must have mapped the executable before it can be named.
        while self.running() and not self.refresh_modules():
            time.sleep(0.001)
        self.dbghelp.SymInitializeW(self.info.hProcess, None, True)
        self.dbghelp.SymLoadModuleExW(self.info.hProcess, None, str(self.exe),
                                      None, self.base, 0, None, 0)

    def running(self) -> bool:
        return self.k32.WaitForSingleObject(self.info.hProcess, 0) == STILL_RUNNING

    def refresh_modules(self) -> bool:
        handles = (wt.HMODULE * 1024)()
        needed = wt.DWORD()
        if not self.psapi.EnumProcessModulesEx(
                self.info.hProcess, handles, ctypes.sizeof(handles),
                ctypes.byref(needed), LIST_MODULES_ALL):
            return False
        count = min(needed.value // ctypes.sizeof(wt.HMODULE), len(handles))
        if count == 0:
            return False
        modules = []
        for index in range(count):
            path = ctypes.create_unicode_buffer(1024)
            self.psapi.GetModuleFileNameExW(self.info.hProcess, handles[index],
                                            path, 1024)
            info = ModuleInfo()
            self.psapi.GetModuleInformation(self.info.hProcess, handles[index],
                                            ctypes.byref(info),
                                            ctypes.sizeof(info))
            base = info.lpBaseOfDll or 0
            if index == 0:
                self.base = base
                continue
            if path.value not in self.module_names:
                self.module_names[path.value] = dll_exports(path.value)
            rvas, names = self.module_names[path.value]
            modules.append((base, info.SizeOfImage,
                            path.value.rsplit("\\", 1)[-1], rvas, names))
        self.modules = modules
        if self.running():
            self.dbghelp.SymRefreshModuleList(self.info.hProcess)
        return self.base is not None

    def name_of(self, pc: int) -> str:
        known = self.names_by_pc.get(pc)
        if known is not None:
            return known
        name = None
        address = pc - self.base + self.preferred
        index = bisect.bisect_right(self.addresses, address) - 1
        if index >= 0 and self.base <= pc < self.base + 0x40000000 \
                and address - self.addresses[index] < 0x100000:
            name = self.names[index]
        else:
            for base, size, short, rvas, names in self.modules:
                if base <= pc < base + size:
                    at = bisect.bisect_right(rvas, pc - base) - 1
                    name = f"{short}!{names[at] if at >= 0 else '?'}"
                    break
        if name is None:
            return "<unmapped>"
        self.names_by_pc[pc] = name
        return name

    def frames(self, pcs: list[int]) -> tuple[str, ...]:
        """Name a walked stack, marking where the walk lost its way.

        Past a function with no unwind entry StackWalk64 reads a return
        address from the wrong slot, and yields addresses no module owns
        until it finds a real frame again. Each such run becomes one
        `<caller lost>`, so an edge never joins two frames that were not
        adjacent, and the frames it does recover still count. A trailing
        run is dropped, except when it is the whole stack: a leaf no
        module owns stays its own frame, so every sample has one."""
        names = []
        for pc in pcs:
            name = self.name_of(pc)
            if name == "<unmapped>":
                name = LOST
            if not (name == LOST and names and names[-1] == LOST):
                names.append(name)
        while len(names) > 1 and names[-1] == LOST:
            names.pop()
        return tuple(names)

    def sample(self, interval: float):
        """Sample until the program exits. Returns the raw counters."""
        storage = ctypes.create_string_buffer(CONTEXT_SIZE + 16)
        context = (ctypes.addressof(storage) + 15) & ~15
        table_access = ctypes.cast(self.dbghelp.SymFunctionTableAccess64,
                                   ctypes.c_void_p)
        module_base = ctypes.cast(self.dbghelp.SymGetModuleBase64,
                                  ctypes.c_void_p)
        stacks = collections.Counter()
        leaves = collections.Counter()
        taken = 0
        while self.running():
            if self.k32.SuspendThread(self.info.hThread) == 0xFFFFFFFF:
                break
            ctypes.memset(context, 0, CONTEXT_SIZE)
            ctypes.c_uint32.from_address(context + OFFSET_FLAGS).value = CONTEXT_FULL
            pcs = []
            if self.k32.GetThreadContext(self.info.hThread, context):
                frame = StackFrame64()
                frame.AddrPC.Offset = ctypes.c_uint64.from_address(context + OFFSET_RIP).value
                frame.AddrFrame.Offset = ctypes.c_uint64.from_address(context + OFFSET_RBP).value
                frame.AddrStack.Offset = ctypes.c_uint64.from_address(context + OFFSET_RSP).value
                frame.AddrPC.Mode = ADDR_MODE_FLAT
                frame.AddrFrame.Mode = ADDR_MODE_FLAT
                frame.AddrStack.Mode = ADDR_MODE_FLAT
                while len(pcs) < MAX_FRAMES and self.dbghelp.StackWalk64(
                        IMAGE_FILE_MACHINE_AMD64, self.info.hProcess,
                        self.info.hThread, ctypes.byref(frame), context, None,
                        table_access, module_base, None):
                    if frame.AddrPC.Offset == 0:
                        break
                    pcs.append(frame.AddrPC.Offset)
            self.k32.ResumeThread(self.info.hThread)
            if pcs:
                taken += 1
                stacks[self.frames(pcs)] += 1
                leaves[pcs[0] - self.base + self.preferred] += 1
                if taken % 500 == 0:
                    self.refresh_modules()
            time.sleep(interval)
        self.dbghelp.SymCleanup(self.info.hProcess)
        return taken, stacks, leaves


# -- reports ------------------------------------------------------------------

def summarise(taken, stacks):
    own = collections.Counter()
    under = collections.Counter()
    edges = collections.Counter()
    for stack, count in stacks.items():
        own[stack[0]] += count
        for name in set(stack):
            under[name] += count
        if len(stack) > 1:
            edges[f"{stack[1]} -> {stack[0]}"] += count
    return own, under, edges


def print_table(title, counter, taken, top):
    print(f"\n== {title} ==")
    for name, count in counter.most_common(top):
        print(f"{100.0 * count / taken:6.1f}%  {name}")


def annotate(profiler, leaves, needle, llvm_bin):
    """Disassemble the first function matching `needle`, with per-line shares."""
    index = next((i for i, name in enumerate(profiler.names) if needle in name),
                 None)
    if index is None:
        print(f"\nno function in {profiler.exe.name} matches {needle!r}")
        return None
    low = profiler.addresses[index]
    high = (profiler.addresses[index + 1]
            if index + 1 < len(profiler.addresses) else low + 0x10000)
    listing = subprocess.run(
        [str(llvm_bin / "llvm-objdump"), "-d", "--no-show-raw-insn",
         f"--start-address={low:#x}", f"--stop-address={high:#x}",
         str(profiler.exe)], stdin=subprocess.DEVNULL, capture_output=True,
        text=True, check=True).stdout
    inside = sum(count for pc, count in leaves.items() if low <= pc < high)
    print(f"\n== {profiler.names[index]} - {inside} samples ==")
    rows = []
    for line in listing.splitlines():
        match = re.match(r"\s*([0-9a-f]+):\s*(.*)", line)
        if not match:
            continue
        pc = int(match.group(1), 16)
        share = 100.0 * leaves.get(pc, 0) / inside if inside else 0.0
        rows.append({"address": pc, "share": share, "text": match.group(2)})
        print(f"{share:5.1f}%  {match.group(1)}:  {match.group(2)}")
    return {"function": profiler.names[index], "samples": inside, "lines": rows}


def llvm_directory(args) -> pathlib.Path:
    if args.llvm_bin:
        return args.llvm_bin
    bucle = pathlib.Path(bucle_locator.resolve_or_exit(args.build))
    cache = bucle.parents[2] / "CMakeCache.txt"
    if cache.exists():
        for line in cache.read_text(encoding="utf-8", errors="replace").splitlines():
            if line.startswith("CMAKE_CXX_COMPILER:"):
                return pathlib.Path(line.split("=", 1)[1].strip()).parent
    sys.exit("error: the tree's CMakeCache.txt names no compiler; pass --llvm-bin")


def main() -> int:
    parser = argparse.ArgumentParser(
        description=__doc__.split("\n")[0],
        usage="%(prog)s [options] -- <program.exe> [arguments...]")
    parser.add_argument("--build", choices=bucle_locator.PRESETS,
                        help="tree whose toolchain reads the symbols")
    parser.add_argument("--llvm-bin", type=pathlib.Path,
                        help="directory holding llvm-nm and llvm-objdump")
    parser.add_argument("--interval", type=float, default=0.5,
                        help="milliseconds between samples (default 0.5)")
    parser.add_argument("--top", type=int, default=25,
                        help="rows per table (default 25)")
    parser.add_argument("--annotate", metavar="NAME",
                        help="also show the disassembly of the first function "
                             "whose name contains NAME, per instruction")
    parser.add_argument("--json", type=pathlib.Path,
                        help="also write every count to this file")
    parser.add_argument("program", nargs=argparse.REMAINDER,
                        help="the executable and its arguments, after --")
    args = parser.parse_args()
    command = args.program[1:] if args.program[:1] == ["--"] else args.program
    if not command:
        parser.error("name the program to profile after --")
    if sys.platform != "win32":
        sys.exit("error: this profiler samples Windows x64 processes only")
    if not pathlib.Path(command[0]).is_file():
        sys.exit(f"error: no such program: {command[0]}")

    llvm_bin = llvm_directory(args)
    profiler = Profiler(command, llvm_bin)
    started = time.perf_counter()
    profiler.start()
    taken, stacks, leaves = profiler.sample(args.interval / 1000.0)
    wall = time.perf_counter() - started
    if taken == 0:
        sys.exit("error: no samples - the program exited before the first one")

    own, under, edges = summarise(taken, stacks)
    print(f"{taken} samples over {wall:.2f} s of {profiler.exe.name} "
          f"(slowed by sampling: read shares, not seconds)")
    print_table("self", own, taken, args.top)
    print_table("inclusive", under, taken, args.top)
    print_table("caller -> leaf", edges, taken, args.top)
    annotation = (annotate(profiler, leaves, args.annotate, llvm_bin)
                  if args.annotate else None)

    if args.json:
        args.json.write_text(json.dumps({
            "program": profiler.command, "samples": taken, "seconds": wall,
            "self": dict(own), "inclusive": dict(under), "edges": dict(edges),
            "annotation": annotation}, indent=2) + "\n", encoding="utf-8")
    return 0


if __name__ == "__main__":
    sys.exit(main())
