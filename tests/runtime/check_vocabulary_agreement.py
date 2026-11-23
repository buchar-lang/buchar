#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Audit the runtime facts that two authorities agree by hand.

BUCLE/RUNTIME-13, extended by BUCHAR/1-36, BUCLE/NETWORKING and BUCHAR/3-28.
Eight agreements, none of them derived
and none of them checked before this file existed. A disagreement in any of them
is silent: the wrong ordinal opens a file in the wrong mode, or writes a column
with the wrong separator, or scans an element at the wrong width, or projects a
variant to the wrong alternative; an unclaimed symbol links cleanly and fails
only when a program calls it.

1. File modes.  BUCHAR's `kBucharFileModes` against the ordinals
   `bucle_rt_file_open` acts on, which is what `bucle_file_open` forwards.

2. Stream modes.  BUCHAR's `kBucharStreamModes` against the ordinals
   `bucle_bud_writer_open` acts on.

3. Delimiters.  BUCHAR's `kBucharTextDelimiters` against `bucle_text_rt.c`'s
   `TEXT_WS` / `TEXT_CSV` / `TEXT_TSV`.

   The first three are a LANGUAGE's words meeting a CORE fragment's numbers, and
   the duplication is LA1 working as intended rather than the defect. The words
   are BUCHAR's - validated at compile time and folded to an ordinal by
   DG-1-18-H1 and DG-1-18-K4 - and a generated header carrying them into
   `bucle_text_rt.c` would put a language's vocabulary in core, which is the
   thing LA1 exists to prevent. The ordinal is the interface, and an interface is
   meant to be agreed rather than shared.

   So the correspondence between a BUCHAR word and a BUCLE constant lives HERE,
   in the audit, and in neither tree. That is the whole design: this file is the
   only place the two vocabularies are allowed to meet, and it holds no
   authority of its own - it compares a table's declaration order against a
   constant's value and reports the position where they part.

4. Scalar element codes.  `bucle_text_rt.c` restates nine of `bucle_bud_rt.c`'s
   node codes as `TEXT_I8` ... `TEXT_F64`. Both fragments are core's, so a shared
   BUCLE-owned header is architecturally permitted - but it would widen LA4's
   allowlist of headers a fragment may include, which is the gate DG-LA4-A set
   the precedent for. The restatement is audited here instead; whoever wants the
   header opens that gate on its own merits.

5. Variant alternatives.  BUCHAR's closed `variant` states one tag order in
   three places - the semantic builder in `variant_type.hpp`, the ordinals in
   `buchar_variant_rt.c`, and the names that file's `variant_type_name` returns
   - plus one payload width stated in C++ and laid out in C. BUCHAR/1-36
   deleted the assoc's sibling numbering rather than auditing it, because the
   emitter already had the witness address the number stood in for; this one
   has no such replacement, since the runtime must name an alternative to
   answer `.typename`.

6. Provided symbols.  Every fragment's defined non-static functions against the
   `provides` vector its `*_runtime.cpp` registers it with, in both directions,
   and against the `*_abi.json` descriptions.

   `provides` is the selection key: a fragment is linked only into a module that
   already declares one of these names. The claimed-but-undefined direction is
   audited inside the compiler, against the bitcode, by
   `collectRuntimeFragmentSurface`. The defined-but-unclaimed direction was
   audited by nothing, and it is the one with a live failure mode - it builds and
   links cleanly and surfaces as a JIT `Symbols not found` the first time a
   program calls the builtin. It found eight on its first run: the `.bud`
   accessors and reshape thunks of the BUCHAR collections and sparse fragments,
   whose ADDRESSES lowering hands to the container runtime, so none of them ever
   selected its own fragment by being called.

7. Required host libraries.  Every host library a fragment's registration claims
   against the sysroot staging list in `CMakeLists.txt`.

   BUCLE/NETWORKING, DG-NET-C. A fragment may now name a library its selection
   puts on a program's link line - `ws2_32` for the socket fragment, nothing for
   every other one - and that claim meets the build in one hand-written place.
   The evidence is the staged import ARCHIVE rather than the manifest's
   `defaultLibs`, and the distinction is the design: DG-NET-C stages the archive
   deliberately without adding it to `defaultLibs`, so that a program which never
   opens a socket does not name Winsock. A check keyed on `defaultLibs` would
   report that working arrangement as broken; one keyed on the archive reports a
   phase that forgot to stage as broken, which is the real failure - the
   compiler would emit `-lws2_32` and lld would name the missing library rather
   than the fragment that asked for it.

8. Symbolic math-builtin names.  BUCHAR/3-28, DG-3-28-A. Two steps of
   `buchar_lower.json` carry the runtime names of the math builtins an `expr`
   body may call: `buchar_lower_call`, for the flat `f(x)`, and
   `buchar_lower_member_expr`, for `m.f(x)` through a module alias. The keys
   are the ones `buchar_symbolic_builtin_call` in `lower_ops.cpp` asks for.
   The member step's table must hold exactly those keys, each naming the
   function the call step names, and the same purity. A key missing there
   compiles and fails only at a qualified call; a different name makes the two
   spellings of one call reach two functions.

Everything is read from canonical source - never from `out/generated/`, never
from a build product - because the point is to compare the two authorities, not
what a build made of them.

WHAT THE SOURCE READER CANNOT SEE. Check 5 parses C rather than compiling it,
so a definition produced by a macro is invisible unless the macro is expanded
here. Function-like macros invoked at file scope ARE expanded, which is what
covers `buchar_linalg_rt.c`'s thirty-one wrapper definitions; a definition
produced any other way would be missed as a claim this audit could not confirm,
never mistaken for an unclaimed symbol. The compiler's own bitcode audit remains
the authority for that direction.

Usage:
    python tests/runtime/check_vocabulary_agreement.py [--build dev|stable]

Exit code 0 when every agreement holds.
"""

import argparse
import json
import os
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
SELF = pathlib.Path(__file__).name

BACKSLASH = chr(92)

JSON_HOOKS = "languages/buchar/sem/src/json_hooks.cpp"
# BUCHAR/1-43. The second language to state a vocabulary of its own, and the
# reason an agreement now names its source rather than assuming BUCHAR's hooks
# file: `proc_status` is restated in TWO languages, so one table name could not
# identify one table any more.
PASCALLI_JSON_HOOKS = "languages/pascalli/sem/src/json_hooks.cpp"
PLATFORM_H = "src/compiler/backend/runtime/fragments/bucle_rt_platform.h"
BUD_RT = "src/compiler/backend/runtime/fragments/bucle_bud_rt.c"
TEXT_RT = "src/compiler/backend/runtime/fragments/bucle_text_rt.c"
VARIANT_HPP = ("languages/buchar/sem/include/bucle/langs/buchar/sem/"
               "variant_type.hpp")
VARIANT_RT = "languages/buchar/runtime/buchar_variant_rt.c"

# The registration sites, one per owner. A fragment's `provides` vector is
# written in the `*_runtime.cpp` of whoever owns it; core's unowned clusters
# register in runtime_fragment.cpp itself.
REGISTRATION_SITES = [
    "src/compiler/backend/runtime/runtime_fragment.cpp",
    "languages/buchar/lowering/src/buchar_runtime.cpp",
    "languages/bubas/lowering/src/bubas_runtime.cpp",
    "languages/pascalli/lowering/src/pascalli_runtime.cpp",
]

# Every runtime ABI description. Taken as a union rather than per owner because a
# fragment legitimately defines another owner's symbols: PASCALLI's string
# fragment defines the five `bucle_string_arc_*` names BUCLE declares, which is
# the adapter protocol that lets a shared algorithm reach a language's string.
ABI_DESCRIPTIONS = [
    "src/compiler/backend/runtime/bucle_abi.json",
    "languages/buchar/runtime/buchar_abi.json",
    "languages/pascalli/runtime/pascalli_abi.json",
    "languages/bubas/runtime/bubas_abi.json",
]

# The three word-to-ordinal agreements, each stated as the language's table, the
# file that interprets the ordinal, and the pairing between the two spellings in
# ordinal order.
#
# The pairing is the only hand-written fact in this file, and it is deliberately
# here: a BUCHAR word may not enter a BUCLE fragment (LA1) and a BUCLE constant
# has no business in a semantic hook, so the two can only be compared by
# something that is neither. What it asserts is small and checkable - that the
# word at position i of the language's table and the constant named beside it
# describe the same thing - and everything else is derived from the two sources.
VOCABULARIES = [
    {
        "agreement": "file modes",
        "table": "kBucharFileModes",
        "fragment": PLATFORM_H,
        "consumer": "bucle_rt_file_open, forwarded by bucle_file_open",
        "pairs": [
            ("read", "BUCLE_RT_FILE_MODE_READ"),
            ("write", "BUCLE_RT_FILE_MODE_TRUNCATE"),
            ("append", "BUCLE_RT_FILE_MODE_APPEND"),
            ("readwrite", "BUCLE_RT_FILE_MODE_UPDATE"),
        ],
    },
    {
        "agreement": "stream modes",
        "table": "kBucharStreamModes",
        "fragment": BUD_RT,
        "consumer": "bucle_bud_writer_open",
        "pairs": [
            ("write", "BUD_STREAM_MODE_CREATE"),
            ("append", "BUD_STREAM_MODE_APPEND"),
        ],
    },
    {
        "agreement": "text delimiters",
        "table": "kBucharTextDelimiters",
        "fragment": TEXT_RT,
        "consumer": "bucle_text_rt.c's scanners and writers",
        "pairs": [
            ("whitespace", "TEXT_WS"),
            ("csv", "TEXT_CSV"),
            ("tsv", "TEXT_TSV"),
        ],
    },
    # BUCHAR/1-39. The fourth vocabulary, and the first that is a STATUS rather
    # than a mode: the three above choose what a call does, this one reports
    # what happened. That makes a drift worse rather than better - a misnumbered
    # mode opens the wrong file and is noticed, while a misnumbered status
    # reports a healthy connection as broken, or a dead one as fine, in a branch
    # the program takes thousands of times a second.
    #
    # `net_would_block` is the member that makes the vocabulary its own rather
    # than nine more io_status entries, and it is at position 2 in both lists
    # here because BUCHAR folds an enumerator to its ordinal by declaration
    # order. Appending to either side is safe; reordering silently remaps every
    # status a program can observe.
    {
        "agreement": "net statuses",
        "table": "kBucharNetStatusNames",
        "fragment": PLATFORM_H,
        "consumer": "every bucle_net_* entry point, through buchar_net_rt.c",
        "pairs": [
            ("net_ok", "BUCLE_NET_OK"),
            ("net_invalid", "BUCLE_NET_INVALID"),
            ("net_would_block", "BUCLE_NET_WOULD_BLOCK"),
            ("net_closed", "BUCLE_NET_CLOSED"),
            ("net_in_use", "BUCLE_NET_IN_USE"),
            ("net_refused", "BUCLE_NET_REFUSED"),
            ("net_unavailable", "BUCLE_NET_UNAVAILABLE"),
            ("net_platform", "BUCLE_NET_PLATFORM"),
        ],
    },
    # BUCHAR/1-43. The fifth and sixth agreements, and the first vocabulary TWO
    # languages restate: `BUCLE_PROC_*` reaches a BUCHAR program as `proc_status`
    # and a PASCALLI one as `TProcStatus`, so it is checked once per language
    # rather than once. Both are here for the reason the socket statuses are: a
    # status is reported rather than requested, so a misnumbered one tells a
    # program that a child it never started exited cleanly.
    #
    # `proc_capture` is the member that could not have been folded into
    # io_status or net_status. It reports a child that RAN and whose text alone
    # was lost, which only a capturing spawn has, and it is the one non-zero
    # category that still carries an exit code.
    {
        "agreement": "proc statuses (BUCHAR)",
        "table": "kBucharProcStatusNames",
        "fragment": PLATFORM_H,
        "consumer": "bucle_proc_run and bucle_proc_capture, through `run` and "
                    "`run_process`",
        "pairs": [
            ("proc_ok", "BUCLE_PROC_OK"),
            ("proc_invalid", "BUCLE_PROC_INVALID"),
            ("proc_not_found", "BUCLE_PROC_NOT_FOUND"),
            ("proc_not_executable", "BUCLE_PROC_NOT_EXECUTABLE"),
            ("proc_denied", "BUCLE_PROC_DENIED"),
            ("proc_unavailable", "BUCLE_PROC_UNAVAILABLE"),
            ("proc_capture", "BUCLE_PROC_CAPTURE"),
            ("proc_platform", "BUCLE_PROC_PLATFORM"),
        ],
    },
    {
        "agreement": "proc statuses (PASCALLI)",
        "table": "kPascalliProcStatusNames",
        "source": PASCALLI_JSON_HOOKS,
        "fragment": PLATFORM_H,
        "consumer": "bucle_proc_run and bucle_proc_capture, through "
                    "`ExecuteProcess` and `CaptureProcess`",
        "pairs": [
            ("ProcOk", "BUCLE_PROC_OK"),
            ("ProcInvalid", "BUCLE_PROC_INVALID"),
            ("ProcNotFound", "BUCLE_PROC_NOT_FOUND"),
            ("ProcNotExecutable", "BUCLE_PROC_NOT_EXECUTABLE"),
            ("ProcDenied", "BUCLE_PROC_DENIED"),
            ("ProcUnavailable", "BUCLE_PROC_UNAVAILABLE"),
            ("ProcCapture", "BUCLE_PROC_CAPTURE"),
            ("ProcPlatform", "BUCLE_PROC_PLATFORM"),
        ],
    },
]

# The nine scalar codes bucle_text_rt.c restates from bucle_bud_rt.c, by the
# suffix both spell them with. The other codes the `.bud` format defines are
# absent from the text fragment by DG-1-18-K1's refusal set, not by oversight.
ELEMENT_SUFFIXES = ["I8", "I16", "I32", "I64", "U8", "U16", "U32", "U64", "F64"]

# BUCHAR's closed `variant`, whose TAG IS AN INDEX into the alternative list -
# which is why core can walk a tagged union without learning one BUCHAR name
# (see TypeKind::TaggedUnion). Three sources state that one order and none
# derives it from another: the semantic builder chooses it, the runtime's enum
# numbers it, and the runtime's type-name switch spells it for `.typename` and
# for a projection diagnostic. A disagreement is silent in the worst way - a
# projection would accept the wrong alternative, or a value would print under
# another's name.
#
# The pairing below is this audit's own hand-written fact, as VOCABULARIES' is
# and for the same reason: the semantic side is C++ and the runtime side is C,
# and neither may name the other (LA1).
VARIANT_ALTERNATIVES = [
    ("int", "BUCHAR_VARIANT_INT", "int"),
    ("float", "BUCHAR_VARIANT_FLOAT", "float"),
    ("complex", "BUCHAR_VARIANT_COMPLEX", "complex"),
    ("string", "BUCHAR_VARIANT_STRING", "string"),
]


def read(relative):
    return (ROOT / relative).read_text(encoding="utf-8")


# ── reading C ────────────────────────────────────────────────────────────────
#
# Three passes, each removing one thing that would otherwise be mistaken for
# code: comments (and, where they would confuse the scan, literals), then
# preprocessor directives, then - for check 5 - the file-scope macro invocations
# that expand into definitions.

def _blank(text, literals):
    """Replace every comment - and optionally every literal - with spaces.

    Spaces rather than deletion so every offset still lines up with the original
    text, which is what lets a failure name a line number and lets a match found
    here be read back out of the untouched source.
    """
    out = []
    i = 0
    n = len(text)
    while i < n:
        c = text[i]
        if c == "/" and i + 1 < n and text[i + 1] == "*":
            end = text.find("*/", i + 2)
            end = n if end < 0 else end + 2
        elif c == "/" and i + 1 < n and text[i + 1] == "/":
            end = text.find("\n", i)
            end = n if end < 0 else end
        elif c in ('"', "'"):
            end = i + 1
            while end < n:
                if text[end] == BACKSLASH:
                    end += 2
                    continue
                if text[end] == c:
                    end += 1
                    break
                end += 1
            if not literals:
                out.append(text[i:end])
                i = end
                continue
        else:
            out.append(c)
            i += 1
            continue
        out.append("".join(" " if ch != "\n" else "\n" for ch in text[i:end]))
        i = end
    return "".join(out)


def without_comments(text):
    """Comments gone, literals kept - for reading a table of words."""
    return _blank(text, literals=False)


def without_comments_or_literals(text):
    """Comments and literals gone - for scanning structure."""
    return _blank(text, literals=True)


def blank_directives(text):
    """Blank every preprocessor line, continuations included.

    A function-like macro's body carries braces, and leaving them in would make
    the brace-depth scan below count a macro definition as a function.
    """
    out = []
    continued = False
    for line in text.split("\n"):
        if continued or line.lstrip().startswith("#"):
            continued = line.rstrip().endswith(BACKSLASH)
            out.append(" " * len(line))
        else:
            out.append(line)
    return "\n".join(out)


DECLARATOR = re.compile(r"([A-Za-z_]\w*)\s*\(([^()]*(?:\([^()]*\)[^()]*)*)\)\s*$")
SPECIFIERS = re.compile(r"([\w\s*]*)$")
# BUCLE_RT_INLINE is `static inline __attribute__((always_inline))`, so a
# definition carrying it defines no symbol another module can link against.
INTERNAL = re.compile(r"\s*(static|BUCLE_RT_INLINE)\b")


def brace_depths(text):
    """Depth before each character, so a match can be told to be at file scope."""
    depths = []
    depth = 0
    for c in text:
        if c == "}":
            depth -= 1
        depths.append(depth)
        if c == "{":
            depth += 1
    return depths


def defined_functions(text):
    """Every function DEFINED at file scope, as (name, internal, line).

    A definition is a declarator immediately followed by the `{` that opens
    brace depth 0. Prototypes end in `;` and never reach one; an aggregate
    initializer's `{` is preceded by `=` and fails the declarator match.

    BUCLE/RUNTIME-15-LIBM: a C++ fragment defines its entry points inside an
    `extern "C" { ... }` block, and that block opens no scope - its contents
    are at file scope to the language, so they are here too. With the string
    literal blanked the block reads `extern {`, which no C declaration does.
    A namespace stays opaque: nothing defined in one is a C symbol.
    """
    scanned = blank_directives(without_comments_or_literals(text))
    found = []
    depth = 0
    start = 0
    linkage_blocks = 0
    for i, c in enumerate(scanned):
        if c == "{" and depth == 0 and scanned[start:i].strip() == "extern":
            linkage_blocks += 1
            start = i + 1
            continue
        if c == "}" and depth == 0 and linkage_blocks:
            linkage_blocks -= 1
            start = i + 1
            continue
        if c == "{":
            if depth == 0:
                raw = scanned[start:i]
                lead = len(raw) - len(raw.lstrip())
                declarator = raw.strip()
                match = DECLARATOR.search(declarator)
                if match:
                    # Only the specifiers immediately before the name belong to
                    # this declaration. Anything past a `)` or a `}` is the
                    # previous construct - a file-scope macro invocation, say -
                    # and would otherwise hide the `static` that follows it.
                    specifiers = SPECIFIERS.search(
                        declarator[:match.start()]).group(1)
                    at = start + lead + match.start()
                    found.append((match.group(1),
                                  bool(INTERNAL.match(specifiers)),
                                  scanned.count("\n", 0, at) + 1))
                start = i
            depth += 1
        elif c == "}":
            depth -= 1
            if depth == 0:
                start = i + 1
        elif c == ";" and depth == 0:
            start = i + 1
    return found


MACRO = re.compile(r"^[ \t]*#[ \t]*define[ \t]+([A-Za-z_]\w*)\(([^)]*)\)(.*)$",
                   re.M)


def _macro_definitions(stripped):
    macros = {}
    for match in MACRO.finditer(stripped):
        parameters = [p.strip() for p in match.group(2).split(",") if p.strip()]
        body = match.group(3)
        end = match.end()
        while body.rstrip().endswith(BACKSLASH):
            line_end = stripped.find("\n", end + 1)
            if line_end < 0:
                break
            body = body.rstrip()[:-1] + stripped[end:line_end]
            end = line_end
        macros[match.group(1)] = (parameters, body)
    return macros


def _argument_list(text, open_paren):
    """Split one parenthesised argument list, respecting nesting."""
    depth = 0
    arguments = []
    current = []
    for i in range(open_paren, len(text)):
        c = text[i]
        if c == "(":
            depth += 1
            if depth == 1:
                continue
        elif c == ")":
            depth -= 1
            if depth == 0:
                arguments.append("".join(current).strip())
                return [a for a in arguments if a]
        elif c == "," and depth == 1:
            arguments.append("".join(current).strip())
            current = []
            continue
        current.append(c)
    return None


def macro_defined_functions(text):
    """Every function a FILE-SCOPE macro invocation defines.

    `buchar_linalg_rt.c` writes thirty-one of its symbols this way: sixteen
    elementwise kernels that differ in one token, eight triangular-solve
    wrappers, and seven sparse ones over two element types. Substituting an
    invocation's arguments into the macro body and rescanning is what keeps them
    visible to check 5 without compiling anything.
    """
    stripped = without_comments_or_literals(text)
    macros = _macro_definitions(stripped)
    if not macros:
        return []

    scanned = blank_directives(stripped)
    depths = brace_depths(scanned)
    invocation = re.compile(r"\b(" + "|".join(map(re.escape, macros)) + r")\s*\(")
    found = []
    for match in invocation.finditer(scanned):
        if depths[match.start()] != 0:
            continue
        arguments = _argument_list(scanned, match.end() - 1)
        parameters, body = macros[match.group(1)]
        if arguments is None or len(arguments) != len(parameters):
            continue
        expansion = body
        for parameter, argument in zip(parameters, arguments):
            expansion = re.sub(r"\b" + re.escape(parameter) + r"\b",
                               argument, expansion)
        expansion = re.sub(r"\s*##\s*", "", expansion)
        line = scanned.count("\n", 0, match.start()) + 1
        for name, internal, _ in defined_functions(expansion):
            found.append((name, internal, line))
    return found


DEFINE_VALUE = re.compile(
    r"^[ \t]*#[ \t]*define[ \t]+([A-Za-z_]\w*)[ \t]+(0[xX][0-9A-Fa-f]+|\d+)\b",
    re.M)


ENUM_VALUE = re.compile(r"\b([A-Za-z_]\w*)\s*=\s*(0[xX][0-9A-Fa-f]+|\d+)\s*[,}]")


def defined_constants(relative):
    """Every named integer constant a fragment states, by either spelling.

    BUCHAR/1-39 added the second spelling. The three vocabularies this audit
    started with are `#define`s; the BUCLE_NET_* one is an EXPLICITLY numbered
    enum, which is the better form for a closed vocabulary and is the form
    BUCLE/NETWORKING chose. Reading both here keeps the choice of spelling a
    fragment author's rather than a condition of being audited - a check that
    silently saw nothing would report an agreement it had not looked at.

    Only enumerators with an explicit initializer are read, because only those
    state an ordinal. An implicitly numbered one depends on its position, which
    is the thing this audit exists to stop anybody relying on across a boundary.
    """
    stripped = without_comments(read(relative))
    constants = {m.group(1): int(m.group(2), 0)
                 for m in DEFINE_VALUE.finditer(stripped)}
    for match in ENUM_VALUE.finditer(stripped):
        constants.setdefault(match.group(1), int(match.group(2), 0))
    return constants


STRING_TABLE = (r"static\s+const\s+char\*\s+const\s+{name}"
                r"\s*\[\s*\]\s*=\s*\{{(.*?)\}}\s*;")


def string_table(text, name):
    """One `static const char* const <name>[] = {...}` in declaration order.

    Declaration order IS ordinal order: the fold beside each table walks it with
    an index and hands that index to lowering as the folded constant.
    """
    match = re.search(STRING_TABLE.format(name=re.escape(name)), text, re.S)
    if not match:
        return None
    return re.findall(r'"([^"]*)"', match.group(1))


# ── the checks ───────────────────────────────────────────────────────────────

def check_vocabularies():
    sources = {}
    failures = []
    for entry in VOCABULARIES:
        label = entry["agreement"]
        mine = []
        # BUCHAR/1-43: each agreement names the file its table lives in, because
        # `proc_status` is stated by two languages and every earlier vocabulary
        # by one. The default keeps the four that predate it unchanged.
        source = entry.get("source", JSON_HOOKS)
        if source not in sources:
            sources[source] = without_comments(read(source))
        hooks = sources[source]
        words = string_table(hooks, entry["table"])
        expected = [word for word, _ in entry["pairs"]]
        if words is None:
            mine.append(
                f"{label}: {source} declares no table `{entry['table']}` - "
                f"the language side of this agreement was renamed or removed")
        elif words != expected:
            mine.append(
                f"{label}: `{entry['table']}` reads {words} where this audit "
                f"pairs {expected}. The language's vocabulary changed, so the "
                f"pairing in {SELF} has to change with it and "
                f"{entry['fragment']} has to be renumbered to match")
        else:
            constants = defined_constants(entry["fragment"])
            for ordinal, (word, name) in enumerate(entry["pairs"]):
                if name not in constants:
                    mine.append(
                        f"{label}: {entry['fragment']} defines no `{name}`, so "
                        f"nothing states which ordinal '{word}' folds to for "
                        f"{entry['consumer']}")
                elif constants[name] != ordinal:
                    mine.append(
                        f"{label}: position {ordinal} is '{word}' in "
                        f"`{entry['table']}` and `{name}` = {constants[name]} "
                        f"in {entry['fragment']} - {entry['consumer']} would "
                        f"act on the wrong one")
        if mine:
            failures += mine
        else:
            print(f"[ok] {label}: {len(words)} entries agree")
    return failures


def check_element_codes():
    bud = defined_constants(BUD_RT)
    text = defined_constants(TEXT_RT)
    failures = []
    for suffix in ELEMENT_SUFFIXES:
        left, right = "BUD_" + suffix, "TEXT_" + suffix
        if left not in bud:
            failures.append(f"element codes: {BUD_RT} defines no `{left}`")
        elif right not in text:
            failures.append(
                f"element codes: {TEXT_RT} defines no `{right}`, so the "
                f"restatement of `{left}` is gone rather than agreed")
        elif bud[left] != text[right]:
            failures.append(
                f"element codes: `{left}` = {bud[left]:#04x} in {BUD_RT} and "
                f"`{right}` = {text[right]:#04x} in {TEXT_RT} - a text load "
                f"would scan the element at the wrong width")
    if not failures:
        print(f"[ok] scalar element codes: {len(ELEMENT_SUFFIXES)} restated "
              f"values agree")
    return failures


def check_variant_alternatives():
    """BUCHAR/1-36, DG-1-36-E. The variant's tag order, and its payload width.

    Unlike the assoc's element-kind numbering, which 1-36 deleted by passing
    the witness address the emitter already had, this one cannot be deleted:
    the runtime must name the alternatives to answer `.typename` and to word a
    projection error, and the semantic side must order them to give a tag its
    meaning. So it is audited instead.

    The payload width rides along because it is the same kind of fact - one ABI
    stated in two languages - and DG-1-36-A made the semantic half explicit
    where it had been a constant buried in core lowering.
    """
    header = without_comments(read(VARIANT_HPP))
    runtime = without_comments(read(VARIANT_RT))
    failures = []

    # 1. The semantic order, read from the one builder that states it.
    body = re.search(r"variantAlternatives\s*\([^)]*\)\s*\{(.*?)\n\}",
                     header, re.S)
    if not body:
        failures.append(
            f"variant alternatives: {VARIANT_HPP} declares no "
            f"`variantAlternatives`, so nothing states the tag order")
    else:
        spelled = re.findall(
            r'ensureBuiltinType\s*\(\s*sem\s*,\s*"([^"]+)"\s*\)', body.group(1))
        expected = [word for word, _, _ in VARIANT_ALTERNATIVES]
        if spelled != expected:
            failures.append(
                f"variant alternatives: {VARIANT_HPP} builds {spelled} where "
                f"this audit pairs {expected}. The tag order changed, so the "
                f"pairing in {SELF} and the ordinals in {VARIANT_RT} have to "
                f"change with it")

    # 2. The runtime's ordinals. An enum rather than a #define, so
    #    defined_constants cannot see them.
    ordinals = {m.group(1): int(m.group(2), 0) for m in re.finditer(
        r"(BUCHAR_VARIANT_[A-Z]+)\s*=\s*(\d+)", runtime)}
    for index, (word, constant, _) in enumerate(VARIANT_ALTERNATIVES):
        if constant not in ordinals:
            failures.append(
                f"variant alternatives: {VARIANT_RT} defines no `{constant}`, "
                f"so nothing states which tag '{word}' carries")
        elif ordinals[constant] != index:
            failures.append(
                f"variant alternatives: '{word}' is alternative {index} in "
                f"{VARIANT_HPP} and `{constant}` = {ordinals[constant]} in "
                f"{VARIANT_RT} - a projection would accept the wrong "
                f"alternative and `.typename` would answer another's name")

    # 3. The names that reach a program, through `.typename` and through the
    #    projection diagnostic.
    named = dict(re.findall(
        r'case\s+(BUCHAR_VARIANT_[A-Z]+)\s*:\s*return\s+"([^"]*)"', runtime))
    for word, constant, spelling in VARIANT_ALTERNATIVES:
        if constant not in named:
            failures.append(
                f"variant alternatives: variant_type_name in {VARIANT_RT} "
                f"spells no name for `{constant}`")
        elif named[constant] != spelling:
            failures.append(
                f"variant alternatives: `{constant}` prints as "
                f"'{named[constant]}' where the source spells the type "
                f"'{spelling}'")

    # 4. The payload width, stated in C++ and laid out in C.
    stated = re.search(r"kVariantPayloadBytes\s*=\s*(\d+)", header)
    laid_out = re.search(r"uint64_t\s+payload\s*\[\s*(\d+)\s*\]", runtime)
    if not stated:
        failures.append(
            f"variant payload: {VARIANT_HPP} states no "
            f"`kVariantPayloadBytes`, so core lays out a width nothing "
            f"declares")
    elif not laid_out:
        failures.append(
            f"variant payload: {VARIANT_RT} declares no `uint64_t payload[N]`, "
            f"so the C half of the ABI cannot be read from it")
    elif int(stated.group(1)) != int(laid_out.group(1)) * 8:
        failures.append(
            f"variant payload: {VARIANT_HPP} states {stated.group(1)} bytes "
            f"and {VARIANT_RT} lays out {laid_out.group(1)} x 8 - the compiler "
            f"and the runtime would disagree on where a variant ends")

    if not failures:
        print(f"[ok] variant alternatives: {len(VARIANT_ALTERNATIVES)} tags, "
              f"their names, and the payload width agree")
    return failures


FRAGMENT_SOURCE = re.compile(
    r"bucle_add_runtime_fragment\((\w+)\s*\n\s*SOURCE\s+\"([^\"]+)\"")


def fragment_sources():
    """Fragment name -> its canonical `.c`, from the build's own declaration."""
    return {m.group(1): m.group(2).replace("${CMAKE_SOURCE_DIR}/", "")
            for m in FRAGMENT_SOURCE.finditer(read("CMakeLists.txt"))}


REGISTRATION = re.compile(
    r"registerRuntimeFragment\(RuntimeFragment\{(.*?)\}\s*\)\s*;", re.S)

# The brace-enclosed vectors inside one registration, in order: `provides`
# first, and since BUCLE/NETWORKING an optional `requiresLibraries` after it.
#
# Reading them positionally rather than taking every string literal in the
# registration is what this phase had to change. The old parser took the first
# literal as the fragment's name and ALL the rest as provided symbols, which was
# exact while a registration held exactly one vector - and silently wrong the
# moment one held two: `ws2_32` was read as an eleventh provided symbol, and
# both directions of check 6 then failed for a defect that was this parser's.
BRACE_VECTOR = re.compile(r"\{(.*?)\}", re.S)


def fragment_registrations():
    """Fragment name -> (provides, requiresLibraries), from the registration.

    Read with comments removed and literals kept: several of these vectors carry
    a paragraph of prose between two entries, and a quoted word inside one would
    otherwise be counted as a provided symbol.
    """
    found = {}
    for site in REGISTRATION_SITES:
        for match in REGISTRATION.finditer(without_comments(read(site))):
            body = match.group(1)
            name = re.search(r'"([^"]+)"', body).group(1)
            vectors = BRACE_VECTOR.findall(body)
            provides = re.findall(r'"([^"]+)"', vectors[0]) if vectors else []
            libraries = (re.findall(r'"([^"]+)"', vectors[1])
                         if len(vectors) > 1 else [])
            found[name] = (provides, libraries)
    return found


def fragment_provides():
    """Fragment name -> its `provides` vector alone."""
    return {name: provides
            for name, (provides, _) in fragment_registrations().items()}


def described_symbols():
    """Every symbol any `*_abi.json` describes, mapped to the description."""
    found = {}
    for relative in ABI_DESCRIPTIONS:
        document = json.loads(read(relative))
        for entry in document.get("functions", []) + document.get("globals", []):
            found[entry.get("legacyName", entry["name"])] = relative
    return found


def check_provided_symbols():
    sources = fragment_sources()
    provides = fragment_provides()
    described = described_symbols()
    failures = []

    for name in sorted(set(sources) - set(provides)):
        failures.append(
            f"provided symbols: fragment `{name}` is declared in CMakeLists.txt "
            f"and registered by no *_runtime.cpp, so nothing can ever select it")
    for name in sorted(set(provides) - set(sources)):
        failures.append(
            f"provided symbols: fragment `{name}` is registered and declared by "
            f"no bucle_add_runtime_fragment, so it has no source to audit")

    audited = 0
    for name in sorted(set(sources) & set(provides)):
        source = sources[name]
        text = read(source)
        defined = {symbol: line
                   for symbol, internal, line
                   in defined_functions(text) + macro_defined_functions(text)
                   if not internal}
        claimed = provides[name]
        audited += len(claimed)

        for symbol, line in sorted(defined.items()):
            if symbol not in claimed:
                failures.append(
                    f"provided symbols: {source}:{line} defines `{symbol}` and "
                    f"fragment `{name}` does not claim it - a fragment is "
                    f"selected only by a symbol in its `provides` vector, so a "
                    f"module needing this one alone links cleanly and fails at "
                    f"the JIT with `Symbols not found`")
        for symbol in claimed:
            if symbol not in defined:
                failures.append(
                    f"provided symbols: fragment `{name}` claims `{symbol}` and "
                    f"{source} defines no such function - the mechanism would "
                    f"select the fragment and leave the symbol undefined")
            if symbol not in described:
                failures.append(
                    f"provided symbols: `{symbol}` is provided by fragment "
                    f"`{name}` and described by no *_abi.json, so its signature "
                    f"is checked by nothing")

    if not failures:
        print(f"[ok] provided symbols: {audited} across "
              f"{len(set(sources) & set(provides))} fragments are defined, "
              f"claimed and described")
    return failures


def check_required_libraries():
    """Agreement 7: a fragment's claimed host library is one the build ships.

    BUCLE/NETWORKING, DG-NET-C. A fragment may now name a host library its
    selection puts on a program's link line, and that claim meets the build in
    exactly one place: the sysroot staging list in CMakeLists.txt, which is
    hand-written. Nothing else compares them, and the failure mode is the worst
    kind - the compiler emits `-lws2_32` and lld reports a missing library for a
    program whose source is correct, with nothing naming the fragment that asked
    for it.

    The import archive is the evidence rather than the manifest's `defaultLibs`,
    and that distinction is the point: DG-NET-C deliberately staged the archive
    WITHOUT adding it to defaultLibs, so a check keyed on defaultLibs would
    report a phase that worked as broken, and one keyed on the archive reports a
    phase that forgot to stage as broken. Only the second is a real failure.
    """
    cmake = read("CMakeLists.txt")
    failures = []
    claimed = 0
    for name, (_, libraries) in sorted(fragment_registrations().items()):
        for library in libraries:
            claimed += 1
            if f"lib{library}.a" not in cmake:
                failures.append(
                    f"required libraries: fragment `{name}` claims host library "
                    f"`{library}`, and CMakeLists.txt stages no lib{library}.a "
                    f"into the target sysroot - a program that selects this "
                    f"fragment would be linked with -l{library} against a "
                    f"sysroot that has no such archive, and lld would name the "
                    f"library rather than the fragment that asked for it")
    if not failures:
        print(f"[ok] required libraries: {claimed} claimed by fragments are "
              f"staged into the target sysroot")
    return failures


BUCHAR_LOWER_JSON = "languages/buchar/lowering/buchar_lower.json"
BUCHAR_LOWER_OPS = "languages/buchar/lowering/src/lower_ops.cpp"


def lowering_step_args(package, op):
    """The `args` of every step in `package` whose op is `op`."""
    found = []
    for hook in package.get("nodeHooks", {}).values():
        for step in hook.get("steps", []):
            if step.get("op") == op:
                found.append(step.get("args", {}))
    return found


def symbolic_builtin_keys():
    """The table keys `buchar_symbolic_builtin_call` reads, or None.

    They are the quoted names of its `const char* key = ... : nullptr;`
    selection, which is the whole of the function's vocabulary.
    """
    text = without_comments(read(BUCHAR_LOWER_OPS))
    start = text.find("static ValueId buchar_symbolic_builtin_call(")
    if start < 0:
        return None
    key = text.find("const char* key =", start)
    end = text.find(": nullptr;", key)
    if key < 0 or end < 0:
        return None
    return set(re.findall(r'"([A-Za-z0-9_]+)"', text[key:end]))


def check_symbolic_builtin_names():
    """Agreement 8: both steps that expand an `expr` name the same builtins.

    BUCHAR/3-28, DG-3-28-A. The flat call and the qualified call of one `expr`
    expand its body through the same code, each with the names its own step
    carries, so the two tables must agree with each other and with the keys
    that code asks for.
    """
    package = json.loads(read(BUCHAR_LOWER_JSON))
    failures = []
    calls = lowering_step_args(package, "buchar_lower_call")
    members = lowering_step_args(package, "buchar_lower_member_expr")
    if len(calls) != 1 or len(members) != 1:
        return [f"symbolic builtins: expected one `buchar_lower_call` and one "
                f"`buchar_lower_member_expr` step in {BUCHAR_LOWER_JSON}, found "
                f"{len(calls)} and {len(members)}"]
    keys = symbolic_builtin_keys()
    if not keys:
        return [f"symbolic builtins: could not read the key selection of "
                f"`buchar_symbolic_builtin_call` in {BUCHAR_LOWER_OPS}"]

    call_fns = calls[0].get("builtinFns", {})
    call_pure = set(calls[0].get("pureFns", []))
    member_fns = members[0].get("builtinFns", {})
    member_pure = set(members[0].get("pureFns", []))

    for k in sorted(keys - set(member_fns)):
        failures.append(
            f"symbolic builtins: the member step has no `{k}`, which "
            f"`buchar_symbolic_builtin_call` reads - a qualified `expr` call "
            f"whose body calls it would not expand")
    for k in sorted(set(member_fns) - keys):
        failures.append(
            f"symbolic builtins: the member step carries `{k}`, which "
            f"`buchar_symbolic_builtin_call` never reads")
    for k in sorted(keys - set(call_fns)):
        failures.append(
            f"symbolic builtins: the call step has no `{k}`, which "
            f"`buchar_symbolic_builtin_call` reads")
    for k in sorted(keys & set(member_fns) & set(call_fns)):
        if member_fns[k] != call_fns[k]:
            failures.append(
                f"symbolic builtins: `{k}` is `{call_fns[k]}` in the call step "
                f"and `{member_fns[k]}` in the member step - the flat and the "
                f"qualified spelling of one call would reach two functions")
        elif (member_fns[k] in member_pure) != (call_fns[k] in call_pure):
            failures.append(
                f"symbolic builtins: `{member_fns[k]}` is pure in one step's "
                f"`pureFns` and not in the other's")
    stray = member_pure - set(member_fns.values())
    for fn in sorted(stray):
        failures.append(
            f"symbolic builtins: the member step's `pureFns` names `{fn}`, "
            f"which none of its builtins maps to")
    if not failures:
        print(f"[ok] symbolic builtins: {len(keys)} names agree between the "
              f"call and member steps of {BUCHAR_LOWER_JSON}")
    return failures


def main():
    parser = argparse.ArgumentParser(
        description="Audit the runtime facts two authorities agree by hand.")
    parser.add_argument(
        "--build", choices=("dev", "stable"),
        default=os.environ.get("BUCLE_BUILD"),
        help="accepted for uniformity with the other runtime checkers and "
             "honoured only as a name: this audit compares two SOURCE "
             "authorities, so it reads no build tree and needs none built")
    parser.parse_args()

    failures = check_vocabularies()
    failures += check_element_codes()
    failures += check_variant_alternatives()
    failures += check_provided_symbols()
    failures += check_required_libraries()
    failures += check_symbolic_builtin_names()

    if failures:
        print()
        for failure in failures:
            print("FAIL: " + failure)
        return 1
    print("\nhand-agreed runtime facts agree")
    return 0


if __name__ == "__main__":
    sys.exit(main())
