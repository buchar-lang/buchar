# Dynamic and Hardcoded Parser Architecture

This document describes how BUCLE parses source text into an AST, for both the
**dynamic** `CodeParser` and the **hardcoded** generated parser. It focuses on
three things the two parsers must agree on exactly:

1. the **entry points** where AST Assembler snippets (the `: { … }` blocks from a
   `.bgsyn` grammar) are executed;
2. where the **`cut`** (commit) and **`recover`** (panic-mode recovery) nodes take
   effect; and
3. how each parser **responds to a syntax error**.

The grammar meta-language itself (terminals, nonterminals, placeholders, groups,
`empty`, `cut`, `recover`) is documented in
`docs/references/frontend/bucle_grammar.md`. The AST Assembler opcodes are in
`docs/references/frontend/ast_assembler_instruction_set.md`.

## Source files

* `src/compiler/frontend/parser/code_parser.cpp` — dynamic `CodeParser`
* `include/bucle/compiler/frontend/parser/code_parser.hpp`
* `src/compiler/frontend/syntax/syntax_kernel.hpp` — `TNode` / `TRule` model
* `src/gen/parser_ir.cpp` / `include/bucle/gen/parser_ir.hpp` — `IRNode` flattening
* `src/gen/emit_parser_rules.cpp` — hardcoded parser emitter
* `src/gen/templates/parser/scaffold_class.tpl` — generated parser class members
* `src/gen/templates/parser/scaffold_methods.tpl` — generated parser shared methods

## The parity fixpoint

Both parsers consume the **same** grammar model. The dynamic parser walks the
`syntax::TNode` / `TRule` graph directly. The hardcoded parser walks an `IRNode`
flattening of that same graph, produced by `build_ir` and emitted as a compact
per-rule node table. `cut` and `recover` are properties on `TNode`
(`isCut()` / `isRecover()` / `recoverSet`), carried into `IRNode`
(`Kind::Cut` / `Kind::Recover`). Because both parsers honour the same node
properties, they inherit **identical accept/reject decisions and identical
diagnostics (including multi-error sequences)** by construction. A divergence is a
parity defect, not a cosmetic difference.

Every rule function returns a tri-state result:

```text
 1  success      — the rule matched; follow the success edge
 0  soft fail    — no match here; backtrack (try an alternative)
-1  hard fail    — committed failure past a cut; abort up to a recover boundary
```

---

## 1) Dynamic parser algorithm (`CodeParser::analyzeCode`)

The dynamic parser is a recursive-descent walk of the rule graph. `analyzeCode`
processes one rule invocation; `matchResult` is its tri-state out-parameter. The
pseudo-code below mirrors the real control flow; comments mark the AST Assembler
entry points, the `cut` / `recover` handling, and the error response.

```text
parseCode(path):
    prepareForParse()                 # reset AST machine, pendingErr_, syntaxErrorCount_
    open file, prime the lexer (peek = first token)
    analyzeCode(startRule, result)    # walk the grammar from <start>

    # ── ERROR RESPONSE (top level) ───────────────────────────────────────────
    if leftover tokens before EOF: result = 0    # "expected end of file"
    if result == 1 and syntaxErrorCount_ > 0:
        # The walk completed only via panic-mode recovery; ≥1 error was already
        # printed in source order during recovery -> the AST is unreliable -> fail.
        return false
    if result == 1:
        rootNode = machine.take(RA)   # the finished AST lives in register RA
        return true
    # result != 1: report the single farthest/pinned error captured in pendingErr_
    reportFailure(pendingErr_)        # one diagnostic; "Unexpected token. Expected X, got Y."
    return false


analyzeCode(rule, matchResult):
    s         = rule.inputNode        # current node in this rule's graph
    committed = false                 # set by a 'cut' node in THIS invocation (SYNERR-2)

    # ── recovery handler state, installed by a 'recover(...)' node (SYNERR-3) ──
    hasRecover = false
    recSet     = null                 # the stop set (TokenIds)
    recResume  = null                 # node to resume at after resync (= recover.nextNode)
    recDepth   = 0                    # AST stack depth at the recover node

    while s is not null:

        if s.isNonterminal():
            analyzeCode(s.symbol, matchResult)          # RECURSE into the sub-rule
            if matchResult == 1:
                runIR(s)              # ENTRY POINT: AST snippet runs AFTER a successful child parse
                                      #   (e.g. pop the child's node, wrap it, push the result)

        else if s.isCut():            # 'cut' — commit marker (SYNERR-2)
            committed = true          # consumes NO input; from here a mismatch is a hard fail
            matchResult = 1
            runIR(s)                  # ENTRY POINT: (rare) snippet attached to the cut node

        else if s.isRecover():        # 'recover(';','::')' — recovery boundary (SYNERR-3)
            hasRecover = true         # consumes NO input; installs the per-invocation handler
            recSet     = s.recoverSet # convention: set[0] = consumable separator (';'),
                                      #             set[1..] = stop-before tokens ('::'); EOF implicit
            recResume  = s.nextNode   # resume here after a resync
            recDepth   = machine.stackSize()   # AST stack snapshot for unwinding
            matchResult = 1
            runIR(s)

        else if s.isEpsilon():        # 'empty' — match without consuming
            matchResult = 1
            runIR(s)                  # ENTRY POINT: snippet runs iff the empty path is chosen

        else:                         # terminal / placeholder (#, $, &)
            t = peek()
            if idsEquivalent(s.terminalId, t.id):
                matchResult = 1
                runIR(s)              # ENTRY POINT: terminal snippet runs BEFORE consuming the token
                                      #   (so '$'/'#'/'&' resolvers see the current token)
                consume()             # advance the lexer
            else:
                # soft mismatch — record a best-effort hint, but do NOT error yet:
                # an alternative might still match. Keep the farthest such hint.
                if farther(t, pendingErr_): pendingErr_ = mismatch hint at t
                matchResult = 0

        # ── FOLLOW THE RESULT ────────────────────────────────────────────────
        if matchResult == 0:                            # soft fail
            if committed and s.altNode is null:
                # CUT RESPONSE: we are past a cut and have no local alternative.
                # Pin a STICKY, localized error at the current token and hard-fail.
                pendingErr_ = sticky pin at peek()      # never relocated by 'farther'
                matchResult = -1
                return
            s = s.altNode                               # try the alternative (null -> rule soft-fails)

        else if matchResult == 1:                       # success
            s = s.nextNode                              # continue the sequence

        else:                                           # matchResult == -1 (hard fail bubbling up)
            # RECOVER RESPONSE: a committed item hard-failed below us.
            if hasRecover and recoveryBudgetLeft():     # cap = kMaxSyntaxErrors (~20)
                emitPendingSyntaxError()                # print this error NOW; count it; clear pendingErr_
                unwindAstTo(recDepth)                   # drop the broken item's partial AST handles
                skipToSync(recSet)                      # skip tokens; consume set[0] (';'), stop before set[1..] ('::')
                s = recResume                           # resume parsing the next item (loop, no stack growth)
                if s is null: matchResult = 1; return   # nothing left -> list ends cleanly
                continue
            return                                      # no handler -> propagate the hard fail upward
```

`runIR(s)` is the single AST Assembler entry point: it executes `s.codeIR` on the
`ASTComputer` (`machine`) using the bound `$`/`#`/`&` resolvers. A failing snippet
turns into `matchResult = -1` (treated like any other hard fail, so it is also
recoverable).

### Error-response summary (dynamic)

* **Soft mismatch (no cut):** record a farthest-failure hint, backtrack via
  `altNode`. If the whole parse fails, `reportFailure` prints that one hint.
* **`cut` then mismatch:** pin a **sticky** localized error and hard-fail (`-1`);
  no backtracking past the cut. This fixes "wrong-line" diagnostics.
* **`-1` reaches a `recover` boundary:** emit the pinned error immediately, discard
  the partial AST, skip to the next sync token, and resume — **many errors per
  compile** instead of aborting at the first.

---

## 2) Hardcoded parser — how it is generated

The hardcoded parser is C++ emitted by `emit_parser_rules.cpp` from the same
grammar IR. It is **not** an interpreter walking pointers; each rule becomes one
function driving a compact, per-rule **node table**.

### Generation principles

* **One function per rule.** `parse_<rule>()` returns the same tri-state
  `1 / 0 / -1` as the dynamic walk.
* **Node table, not a pointer graph.** Each `IRNode` becomes a row
  `{ kind, termId, next, alt, code, codeLen, calleeTag, expected, syncSet, syncLen }`.
  `kind` is `0=Epsilon, 1=Terminal, 2=Nonterminal, 3=Cut, 4=Recover`. `next`/`alt`
  are **indices** into the same table (the success and alternative edges).
* **A state machine over `int s`.** The body is `for(;;) switch(N.kind)` with
  `s` the current row index; `s = N.next` follows success, `s = N.alt` follows the
  alternative, `s < 0` means "end of rule, return 1".
* **Cross-rule calls by tag.** A nonterminal row carries a `calleeTag`; the switch
  dispatches `mr = parse_<callee>()`. The set of callees is emitted per rule.
* **Shared scaffold.** Class members and the helpers below come from the
  `scaffold_class.tpl` / `scaffold_methods.tpl` templates, emitted once per
  language, so every generated parser shares identical error/recovery machinery.

### AST Assembler entry points (generated)

The grammar snippets are emitted as static `Instr[]` arrays (`g_code_<rule>_<i>`)
and executed through `this->executeProgram(N.code, N.codeLen)` — the hardcoded
equivalent of `runIR`. The **timing matches the dynamic parser exactly**:

```text
case Epsilon:     execute code, then s = next            # snippet on the empty path
case Cut:         committed = true; execute code; s = next
case Recover:     install handler; execute code; s = next
case Terminal:    if termMatches(N.termId):
                      execute code        # BEFORE consume() — resolvers see the token
                      consume(); s = next
case Nonterminal: mr = parse_<callee>()
                  if mr == 1: execute code  # AFTER the successful child parse
                              s = next
```

### Error response through `cut` and `recover` (generated)

The per-invocation state mirrors the dynamic locals: `bool committed`, and
`hasRecover / recSet / recLen / recResume / recDepth`.

```text
# CUT — Terminal / Nonterminal mismatch with no local alternative:
if no alt:
    if committed:
        pinMismatch(N.expected)   # sticky, localized; mirrors the dynamic sticky pin
        return -1                 # hard fail, no backtracking past the cut
    rememberMismatch(N.expected)  # farthest-failure hint (soft)
    return 0

# RECOVER — a called nonterminal returns -1 (committed item failed below):
else (mr == -1):
    if hasRecover and recoveryBudgetLeft():
        emitPendingSyntaxError()  # print now, count, clear pendingErr_
        unwindAstTo(recDepth)     # vm_.pop(...) down to the snapshot depth
        skipToSync(recSet, recLen)# consume syncSet[0] (';'); stop before syncSet[1..] ('::')
        s = recResume; continue   # resume the next item in the same node-table loop
    return -1                     # no handler -> propagate
```

`recResume` is the recover row's `next` index, so resuming is a plain `s = …;
continue` — even though the BUCHAR statement list is right-recursive, recovery
loops within one `parse_<rule>()` frame and does not grow the stack.

`parseFile` resets `syntaxErrorCount_`, and on an otherwise successful parse with
`syntaxErrorCount_ > 0` it returns failure (the recovered errors were already
printed). This is byte-for-byte the dynamic parser's behaviour.

---

## 3) Why the two responses stay identical

| Event | Dynamic (`analyzeCode`) | Hardcoded (`parse_<rule>`) |
|---|---|---|
| Terminal snippet | `runIR(s)` before `consume()` | `executeProgram` before `consume()` |
| Nonterminal snippet | `runIR(s)` after child success | `executeProgram` after `mr == 1` |
| `cut` then mismatch | sticky pin + `matchResult = -1` | `pinMismatch` + `return -1` |
| `-1` at `recover` | emit + unwind + `skipToSync` + resume | emit + unwind + `skipToSync` + resume |
| recovered ≥1 error | `parseCode` returns false | `parseFile` returns false |

The `recover` sync-set convention (`set[0]` = consumable separator, `set[1..]` =
stop-before) is encoded once in each parser's `skipToSync`, and the stop set comes
from the grammar (`recover(';', '::')` on `<stmt_seq>` for BUCHAR), so neither the
recovery decision nor the emitted error text depends on which parser ran.

See also: `docs/references/architecture/dynamic_vs_hardcoded_modes.md`,
`docs/references/architecture/parity_and_validation.md`.
