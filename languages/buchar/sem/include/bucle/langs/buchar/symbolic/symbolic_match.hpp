// =============================================
// File: languages\buchar\sem\include\bucle\langs\buchar\symbolic\symbolic_match.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_MATCH_HPP
#define LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_MATCH_HPP

#include <bucle/langs/buchar/symbolic/symbolic_term.hpp>

#include <map>
#include <set>
#include <string>
#include <vector>

namespace bucle::langs::buchar::symbolic {

// ─────────────────────────────────────────────────────────────────────────────
// The syntactic pattern matcher (BUCHAR/3-2I, decision gate DG-3-K).
//
// WHERE IT SITS. symbolic_poly *decides* whether two expressions are equal, and
// symbolic_rewrite *chooses a spelling* for an answer. This unit does neither:
// it recognises a shape the caller wrote down and swaps it for another shape the
// caller wrote down. That is why `@replace` composes OVER `@simplify` rather
// than inside it — a pattern written against the surface form must meet the
// surface form, and a matcher that silently canonicalised its subject first
// would answer a question nobody asked.
//
// This is the syntactic half of BUCHAR/3-2I. The other half — the built-in
// `sin(u)^2 + cos(u)^2 → 1` identity — is deliberately NOT a customer of this
// unit: recognising two summands among the summands of a larger sum is
// associative-commutative matching, which is out of scope here, while the same
// question over symbolic_poly's monomial map is a lookup. Two problems that look
// alike and are not.
//
// Policy-free by construction, exactly as substituteSymbols is: no diagnostics,
// no error channel, no operator rules. `@replace` enforces its own rules before
// calling, so this unit can be reasoned about — and tested — as an algorithm.
// ─────────────────────────────────────────────────────────────────────────────

// One rewrite rule, already read out of `pattern == replacement` by the caller.
struct Rule {
    TermPtr pattern;
    TermPtr replacement;
};

// Match `pattern` against `subject`, extending `bindings` for every pattern
// variable met. Returns false without promising anything about `bindings`, which
// is why applyRules matches into a scratch map and keeps it only on success.
//
// A Sym whose name is in `vars` is a pattern variable and matches any subterm;
// every other Sym must match itself. A repeat occurrence must agree with what
// the first one bound, compared by canonicalKey — so `A + A` matches
// `sin(x) + sin(x)` and refuses `sin(x) + cos(x)`.
//
// ADD AND MUL ARE THE HARD CASE, AND THE LIMIT IS DELIBERATE. Both are n-ary and
// unordered, so matching them in full generality is AC-matching, whose search
// space is exponential and whose failure mode is a compile that does not finish.
// What happens instead is a single first-fit pass: the pattern's arguments are
// tried most-constrained-first (those containing no pattern variable, then the
// rest, each group in canonical-key order), and each takes the first
// still-unclaimed subject argument it matches. There is no backtracking, so a
// pattern whose parts could be assigned in more than one way may fail to find
// the assignment that would have worked. Arity must agree exactly: `A + B` does
// not match a three-summand sum. Both limits are pinned by a test rather than
// only described here, because a silent near-miss is exactly the kind of thing
// that gets rediscovered as a defect.
bool matchTerm(const TermPtr& pattern, const TermPtr& subject,
               const std::set<std::string>& vars,
               std::map<std::string, TermPtr>& bindings);

// Apply `rules` to `t` once, top-down, and return the rewritten term.
//
// SINGLE-PASS AND NON-REPEATING, the discipline @substitute settled on
// (DG-3-E2): this is Wolfram's ReplaceAll, not ReplaceRepeated. At each node the
// rules are tried in written order and the first match wins; the instantiated
// replacement is installed and NOT descended into, so no rule ever sees its own
// output or another rule's. Termination is structural — the walk visits each
// input node at most once — rather than a fuel counter, and no pair of rules can
// oscillate however they are written.
//
// The replacement is instantiated with substituteSymbols, which is already
// simultaneous, rather than with a second substitution mechanism written here.
TermPtr applyRules(const TermPtr& t, const std::vector<Rule>& rules,
                   const std::set<std::string>& vars);

} // namespace bucle::langs::buchar::symbolic

#endif // LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_MATCH_HPP
