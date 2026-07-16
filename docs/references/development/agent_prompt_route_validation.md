# Agent Prompt Route Validation

Validated 2026-07-16 against
`agent_session_bootstrap_router.md`. Each route loads the root policy, the
router row, and at most one narrow guide/reference before canonical evidence.

| Representative prompt | First query/source reached | Validation reached | Irrelevant layers avoided |
|---|---|---|---|
| Add a BUCHAR list operation | `rg` in BUCHAR lowering/tests; lowering JSON and Tier-C op | BUCHAR compile harness | history, PASCALLI docs |
| Fix PASCALLI unit import resolution | semantic query; module-resolution pass and unit cases | PASCALLI sem harness | grammar/generator docs |
| Change BUBAS string-slice grammar | grammar/test query; `.bgsyn` rule and skipped cases | BUBAS frontend then compile | semantic prose |
| Add a generic lowering opcode | core lowering/dynamic/emitter query | affected language parity harnesses | language syntax guides |
| Diagnose a BUCHAR semantic type error | semantic/error-case query; hook/pass and expected error | focused BUCHAR error case | runtime/history |
| Write a BUCHAR dynamic-array reproduction | BUCHAR AI guide then active dynarray case | BUCHAR compile harness | full grammar/status page |
| Update a generated parser scaffold | generator/template query | release build plus affected parser harness | language runtime docs |
| Validate a runtime change | runtime/test query | language-specific parity command | unrelated language docs |

The startup documents do not contain volatile feature counts. No route reads
`docs/done.md` wholesale or treats `implementation_status.md` as authority. A
narrow language task reaches canonical source within two documentation hops;
an experiment reaches an accepted snippet in one hop after the router.
