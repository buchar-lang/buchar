<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Dynamic and Hardcoded Parser Architecture

This document describes how BUCLE parses source text into an AST, for both the
**dynamic** `CodeParser` and the **hardcoded** generated parser. It focuses on
three things the two parsers must agree on exactly:

1. the **entry points** where AST Assembler snippets (the `: { … }` blocks from a
   `.bg` grammar) are executed;
2. where the syntax-error-quality markers take effect — **`cut`** (commit),
   **`recover`** (panic-mode recovery), and **`predict`** / **`predict!`**
   (FIRST-set predictive dispatch); and
3. how each parser **responds to a syntax error**.

All four markers are behaviour-neutral for **correct** input: `cut` only changes a
post-commit mismatch, `recover` only fires on a hard fail, and `predict`/`predict!`
pick exactly the branch backtracking would (LL(1)). Their role is error-quality
(localized, multi-error, "expected one of {…}" diagnostics) — `predict` also makes
correct input parse faster by avoiding backtracking.

The grammar meta-language itself (terminals, nonterminals, placeholders, groups,
`empty`, `cut`, `recover`, `predict` / `predict!`) is documented in
`docs/references/frontend/bucle_grammar.md`. The AST Assembler opcodes are in
`docs/references/frontend/ast_assembler_instruction_set.md`.

## Source files

* `src/compiler/frontend/parser/code_parser.cpp` — dynamic `CodeParser`
* `include/bucle/compiler/frontend/parser/code_parser.hpp`
* `include/bucle/compiler/frontend/syntax/syntax_kernel.hpp` — `TNode` / `TRule` model
* `src/compiler/frontend/syntax/predict_dispatch.{hpp,cpp}` — shared FIRST/predict
  solver (`compute_first_tables`, `analyze_predict_fork`) used by both parsers
* `src/gen/parser_ir.cpp` / `include/bucle/gen/parser_ir.hpp` — `IRNode` flattening
* `src/gen/emit_parser_rules.cpp` — hardcoded parser emitter
* `src/gen/templates/parser/scaffold_class.tpl` — generated parser class members
* `src/gen/templates/parser/scaffold_methods.tpl` — generated parser shared methods

## The parity fixpoint

Both parsers consume the **same** grammar model. The dynamic parser walks the
`syntax::TNode` / `TRule` graph directly. The hardcoded parser walks an `IRNode`
flattening of that same graph, produced by `build_ir` and emitted as a compact
per-rule node table. `cut`, `recover` and `predict` are properties on `TNode`
(`isCut()` / `isRecover()` + `recoverSet` / `isPredict()` + `predictMandatory`),
carried into `IRNode` (`Kind::Cut` / `Kind::Recover` / `Kind::Predict`). The
predictive **dispatch plan** (per-branch FIRST sets, targets, ε-branch, and the
rendered "expected one of {…}" message) is computed from the **same shared solver**
in the `syntax` library (`predict_dispatch.{hpp,cpp}`, `analyze_predict_fork`) that
both the IR builder and the dynamic parser call — so neither the dispatch nor the
message text can diverge. Because both parsers honour the same node properties, they
inherit **identical accept/reject decisions and identical diagnostics (including
multi-error sequences)** by construction. A divergence is a parity defect, not a
cosmetic difference.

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
    s            = rule.inputNode     # current node in this rule's graph
    committed    = false              # set by a 'cut' node in THIS invocation (SYNERR-2)
    predictEntry = null               # node a 'predict' committed to (SYNERR-4b; suppress its sibling alt)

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

        else if s.isPredict():        # 'predict' / 'predict!' — FIRST-set dispatch (SYNERR-4/4b)
            runIR(s)
            plan = predictPlanFor(s)  # cached; from the shared syntax solver (LL(1) verified)
            chosen = branch whose FIRST set contains peek()   # else the ε branch, if any
            if chosen exists:
                if chosen is a token-matched branch:
                    committed = true; predictEntry = chosen.head   # commit-after-predict
                s = chosen.head; continue                          # jump straight to the branch
            else:                     # no branch matches the lookahead
                # PREDICT RESPONSE: mandatory fork ('predict!', or already committed)
                # hard-fails with a sticky "expected one of {…}"; an optional fork
                # ('predict') soft-fails so a list closer ('::') can end the list.
                hard = committed or s.predictMandatory
                recordExpectedOneOf(plan.message, sticky = hard)
                matchResult = (hard ? -1 : 0)
                return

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
        # PREDICT RESPONSE (SYNERR-4b): a predicted branch that soft-failed must NOT
        # backtrack to its siblings — promote to a hard fail so its deep error
        # localizes here (and is caught by an enclosing recover) instead of being
        # misattributed to the last sibling.
        if matchResult == 0 and s == predictEntry: matchResult = -1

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
* **`predict` selects a branch:** jump straight to it (no backtracking) and commit;
  an internal failure of that branch localizes there (sibling alts are suppressed).
* **`predict!` with no matching branch:** sticky `expected one of {…}` localized at
  the token (plain `predict` instead soft-fails so an optional list ends cleanly).

---

## 2) Hardcoded parser — how it is generated

The hardcoded parser is C++ emitted by `emit_parser_rules.cpp` from the same
grammar IR. It is **not** an interpreter walking pointers; each rule becomes one
function driving a compact, per-rule **node table**.

### Generation principles

* **One function per rule.** `parse_<rule>()` returns the same tri-state
  `1 / 0 / -1` as the dynamic walk.
* **Node table, not a pointer graph.** Each `IRNode` becomes a row
  `{ kind, termId, next, alt, code, codeLen, calleeTag, expected, syncSet, syncLen,
  predPairs, predPairCount, predEps, predMsg, predMand }`. `kind` is
  `0=Epsilon, 1=Terminal, 2=Nonterminal, 3=Cut, 4=Recover, 5=Predict`. `next`/`alt`
  are **indices** into the same table (the success and alternative edges); a Predict
  row carries a flattened `{token, target}` dispatch array (`predPairs`), an optional
  ε-branch target (`predEps`), the rendered "expected one of {…}" message (`predMsg`),
  and `predMand` (1 for `predict!`). A non-LL(1) `predict` fork is a build-time
  `#error` (the dynamic parser rejects the same fork at init — parity).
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
case Predict:     execute code; pick branch by peek(); on match commit + jump (s=target);
                  on no-match record "expected one of {…}" (see error response below)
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
# CUT / PREDICT — Terminal / Nonterminal mismatch:
# A predicted branch head suppresses its sibling alt (s == predictEntry), so the
# error localizes to that branch instead of walking the remaining alternatives.
if no alt OR s == predictEntry:
    if s == predictEntry and not committed-by-cut: return -1   # keep the branch's deep error
    if committed:
        pinMismatch(N.expected)   # sticky, localized; mirrors the dynamic sticky pin
        return -1                 # hard fail, no backtracking past the cut
    rememberMismatch(N.expected)  # farthest-failure hint (soft)
    return 0

# PREDICT no-match (case Predict, no branch's FIRST contains the lookahead):
hard = committed or N.predMand    # 'predict!' (or already committed) -> hard fail
recordExpectedOneOf(N.predMsg, sticky = hard)
return hard ? -1 : 0              # optional 'predict' soft-fails so a list closer ends it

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
| `predict` selects branch | commit + `predictEntry`; jump to branch | commit + `predictEntry`; `s = target` |
| predicted branch soft-fails | promote to `-1` (suppress siblings) | `s == predictEntry` → `return -1` |
| `predict!` no-match | `recordExpectedOneOf(sticky)` + `-1` | `recordExpectedOneOf(hard)` + `return -1` |
| recovered ≥1 error | `parseCode` returns false | `parseFile` returns false |

The `recover` sync-set convention (`set[0]` = consumable separator, `set[1..]` =
stop-before) is encoded once in each parser's `skipToSync`, and the stop set comes
from the grammar (`recover(';', '::')` on `<stmt_seq>` for BUCHAR), so neither the
recovery decision nor the emitted error text depends on which parser ran.

See also: `docs/references/architecture/dynamic_vs_hardcoded_modes.md`,
`docs/references/architecture/parity_and_validation.md`.
