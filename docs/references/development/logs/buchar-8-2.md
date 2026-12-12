<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/8-2 - every semantic diagnostic a case reaches carries a code

**Commit:** `9ab9093f` (2026-10-16)

Every BUCHAR semantic diagnostic that an existing compile-error case reaches now
prints a stable code - `error[B0002]:` to `error[B0109]:`, beside `B0001`,
`DIAG-CODE-1`'s proof. 108 codes were issued, one per rule, and 432 goldens
moved, each by the inserted code alone. Specification:
[bucle-diag-code.md](../../phases/bucle-diag-code.md).

## Gate

**DG-DIAG-CODE-C: C1**, one code per rule the user broke, chosen by the
maintainer at the start of the phase. The record is in `docs/visions.md`,
*A diagnostic code names a rule, and the language owns it*. A rule splits only
where its repairs differ - an immutable parameter (`B0050`) from an immutable
binding (`B0049`), a private module name (`B0064`) from an unknown one
(`B0063`).

## How the call sites were found

The 476 compile-error goldens hold 1,153 located lines. A temporary
instrument, reverted before any code was assigned and never committed, gave
`SemDiagnostic` two members initialised with `__builtin_FILE()` and
`__builtin_LINE()` - which clang evaluates at the aggregate initialisation, or
at the call when used as a default argument - and the printer emitted them
under an environment variable. A second pass did the same for the helpers that
relay a caller's message: the `fail` lambdas, `buchar_reject_assignment_target`,
`buchar_io_error`, `reportDimNameOnce`, the module-structure `report` lambda,
and symbolic validation's `Diagnostic`.

Result: 1,102 lines are semantic, from 387 call sites; the other 51 are syntax
errors (48) and lowering errors (3), which stay uncoded. The catalogue groups
the 387 sites into 108 rules.

## Where a code is written

| Site shape | Form |
| --- | --- |
| `push_back({loc, 1, msg})` | a fourth member, as `B0001` - the caret width is untouched |
| `helpers::addDiagnostic(sem, node, msg)` | the existing four-argument overload |
| `buchar_io_error`, `reportDimNameOnce` | a new code-first overload; the three-argument form stays for uncoded calls |
| `buchar_reject_assignment_target` | a `code` parameter before the message; all eight callers are reached |
| the five `fail` lambdas, the module `report` lambda, block integrity's `emit` | a trailing `code`, empty by default, so unreached calls are untouched |
| the symbolic VM's `C.error` | a code-first overload |
| symbolic validation | `Diagnostic` gained `code`; `evaluateResult` relays it |
| `buchar_unresolved_name_message` | returns its cause's code: alias -> `B0063`, private -> `B0064`, an import that loaded no module -> uncoded (no case reaches it) |
| `buchar_report_unindexable_kind` | per branch: sparse array -> `B0038`, tuple -> `B0067` |

Core `sem_ops.cpp` now passes neutral keys for the five messages BUCHAR
reaches (`sem.call-argument-type-mismatch`, `sem.integer-literal-out-of-range`,
`sem.constant-division-by-zero`, `sem.negative-shift-count`,
`sem.zero-to-negative-power`). `registerBucharSemExtensions` maps them to
`B0002`, `B0010`, `B0019`, `B0020` and `B0021`. PASCALLI and BUBAS register no
key, so their messages print exactly as before and none of their goldens moved.
This is the first compiled use of `DIAG-CODE-1`'s key path.

Every registry entry is `documented: false`; `DOCS/WEB-13` writes the pages.

`tests/editors/check_buchar_syntax.py` protected the uncoded form with
`guide_diag_extent_bad`, which is now `B0016`. A syntax error,
`ai195_listings_listings_table_sum_product_part_length`, protects the uncoded
form instead, and `guide_diag_extent_bad` stays as a coded fixture.

## Validated

- Dev: regenerated all three languages; built warning-free.
- Every one of the 1,102 semantic lines, compiled by `bucle` in hardcoded mode,
  carries its catalogue code, and none of the 51 others carries one (a direct
  check over all 476 cases).
- `test.py update buchar compile --force` on the 433 cases with a code: all
  passed the parity gate. 432 goldens moved, `t80` was rewritten identical; a
  byte comparison with every `error[Bnnnn]:` folded back to `error:` reproduces
  `HEAD` exactly for all 432.
- `test.py run all all --strategy parity --jobs auto --build dev`: six suites,
  80, 272, 30, 147, 201 and 1,490 cases. The BUCHAR compile suite reported one
  failure, `t1112_socket_destructor_closes`, a `--heaptrc` execution timeout in
  one mode while the Stable tree was building beside it; alone it passes.
- Stable: built warning-free; `test.py run buchar compile --strategy parity
  --build stable`, 1,490 passed, 0 failed.
- `test.py idempotence --language buchar --build dev`: 66 indexed files match
  the stable tree, so no submit is owed.
- `check_diagnostic_codes.py` (1 registry, 109 codes) and `--self-test`;
  `check_buchar_syntax.py --build dev`; `render_snippet_docs.py` (no output
  changed), `--self-test` and `test_render_snippet_docs.py`;
  `check_license_headers.py`; `git diff --check`.
- `validate_agent_docs.py` stops at DT5 on two repairs that predate this phase -
  `bucle-type-spell-1.md` and `cli-banner-1.md` still read `pending`. Run with
  that one check stubbed, it passes.

## Remaining risk

- A rule's code reaches only the sites a case reaches. Sibling templates of a
  coded rule - other arity messages, other builtin argument checks - still
  print uncoded until a case reaches them.
- `B0057`, a builtin given an argument of a kind it does not accept, spans 46
  call sites across linear algebra, I/O, networking and the value builtins. It
  is one rule by C1, but its page will be a long one.
- The grouping is a judgment over 387 sites; the registry is where to review it.
- The Emacs ERT case is still unrun (no Emacs here).
