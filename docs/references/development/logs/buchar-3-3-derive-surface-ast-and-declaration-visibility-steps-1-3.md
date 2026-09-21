<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-3 - derive surface, AST and declaration visibility (steps 1-3 of 9)

**Commit:** `63ed0a2d` (2026-08-09)

Surface and scope machinery only; the VM does not yet expand a derive. A program containing one compiles, runs and emits IR as if it were absent.

Grammar: derive Name(formals) -> (outputs): expr bindings ::, placed with as the second compile-time declaration family. expr gains the group form expr {t1(..), t2(..)} = <call>; and an optional formal list (which also legalises expr k = 3.;).

AST: DeriveDeclASTNode, ExpressionGroupDeclASTNode. Chains reuse SequenceItemASTNode, so no existing node gained a field.

Sem: BindingKind::Derive, DeriveDecl, lookupDerive, buildScopeTree arms for both nodes, DeriveDeclASTNode in introducesScope, and sweepDeriveDecls AFTER the rewrite walk - not during it, because the scope tree holds declNode pointers and a binding site may stand later in walk order.

Making the formal list optional regressed t517 to "Expected "; a cut after '(' restores "Expected ')'". t516/t517 goldens move on the rule name only, matching the let_decl_fork convention.

Terminal ids are assigned in grammar-text order, not hand-assigned as the spec claimed: derive is 2089 and let/var/own/record/enum/type shift +1. No golden quotes those (only id=1/2054/2059, all earlier punctuation), so rule placement follows the grammar's grouping and no id golden moved.
