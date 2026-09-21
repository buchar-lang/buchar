// =============================================
// File: languages\buchar\sem\src\symbolic_match.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/symbolic/symbolic_match.hpp>

#include <algorithm>
#include <cstddef>
#include <map>
#include <set>
#include <string>
#include <utility>
#include <vector>

namespace bucle::langs::buchar::symbolic {

namespace {

bool isPatternVariable(const TermPtr& t, const std::set<std::string>& vars) {
    return t && t->kind == TermKind::Sym && vars.count(t->name) != 0;
}

// True when `t` contains a pattern variable anywhere. Used to order a sum's or
// product's arguments most-constrained-first: an argument with no variable in it
// can only match one thing, so letting it choose before a variable does is what
// keeps the single greedy pass from spending its one chance badly.
bool containsVariable(const TermPtr& t, const std::set<std::string>& vars) {
    if (!t) return false;
    if (isPatternVariable(t, vars)) return true;
    for (const auto& a : t->args)
        if (containsVariable(a, vars)) return true;
    return false;
}

// The argument order the greedy pass walks: ground patterns first, then those
// carrying variables, each group ordered by canonical key. Both halves are
// content-determined, so the two compilation modes cannot disagree about which
// assignment was found (rule P6).
std::vector<TermPtr> constrainedOrder(const std::vector<TermPtr>& args,
                                      const std::set<std::string>& vars) {
    std::vector<TermPtr> out = args;
    std::stable_sort(out.begin(), out.end(),
                     [&](const TermPtr& a, const TermPtr& b) {
                         const bool va = containsVariable(a, vars);
                         const bool vb = containsVariable(b, vars);
                         if (va != vb) return !va;
                         return canonicalKey(a) < canonicalKey(b);
                     });
    return out;
}

bool matchArgsInOrder(const std::vector<TermPtr>& pattern,
                      const std::vector<TermPtr>& subject,
                      const std::set<std::string>& vars,
                      std::map<std::string, TermPtr>& bindings) {
    if (pattern.size() != subject.size()) return false;
    for (std::size_t i = 0; i < pattern.size(); ++i)
        if (!matchTerm(pattern[i], subject[i], vars, bindings)) return false;
    return true;
}

// First-fit assignment for the two unordered kinds. Each pattern argument claims
// the first still-unclaimed subject argument it matches; a claim is never given
// back. See the header for why the search stops there.
bool matchUnordered(const TermPtr& pattern, const TermPtr& subject,
                    const std::set<std::string>& vars,
                    std::map<std::string, TermPtr>& bindings) {
    if (pattern->args.size() != subject->args.size()) return false;

    const std::vector<TermPtr> patternArgs = constrainedOrder(pattern->args, vars);
    const std::vector<TermPtr> subjectArgs = constrainedOrder(subject->args, vars);
    std::vector<bool> claimed(subjectArgs.size(), false);

    for (const auto& p : patternArgs) {
        bool matched = false;
        for (std::size_t i = 0; i < subjectArgs.size() && !matched; ++i) {
            if (claimed[i]) continue;
            // Match into a copy: a partial match must not leave a binding behind
            // for the next candidate to trip over.
            std::map<std::string, TermPtr> trial = bindings;
            if (!matchTerm(p, subjectArgs[i], vars, trial)) continue;
            bindings = std::move(trial);
            claimed[i] = true;
            matched = true;
        }
        if (!matched) return false;
    }
    return true;
}

} // namespace

bool matchTerm(const TermPtr& pattern, const TermPtr& subject,
               const std::set<std::string>& vars,
               std::map<std::string, TermPtr>& bindings) {
    if (!pattern || !subject) return false;

    // A pattern variable matches anything the first time and itself thereafter.
    // Consistency is decided by canonicalKey rather than by pointer, so two
    // structurally equal subterms built at different sites still agree.
    if (isPatternVariable(pattern, vars)) {
        const auto it = bindings.find(pattern->name);
        if (it == bindings.end()) {
            bindings.emplace(pattern->name, subject);
            return true;
        }
        return canonicalKey(it->second) == canonicalKey(subject);
    }

    if (pattern->kind != subject->kind) return false;

    struct V {
        const TermPtr& subject;
        const std::set<std::string>& vars;
        std::map<std::string, TermPtr>& bindings;

        bool inOrder(const TermPtr& pattern) const {
            return matchArgsInOrder(pattern->args, subject->args, vars, bindings);
        }
        // Exact comparison: these are compiler-synthesised constants written in
        // the source, not measurements, and a pattern that meant "near" would
        // have to say how near.
        bool onNum(const TermPtr& p) const { return p->number == subject->number; }
        // BOTH components, exactly, for the reason onNum compares exactly. The
        // real part alone would make `3 + 4*I` match the pattern `3 + 5*I`,
        // which is a wrong match rather than a loose one.
        bool onCpx(const TermPtr& p) const {
            return p->number == subject->number && p->imag == subject->imag;
        }
        bool onSym(const TermPtr& p) const { return p->name == subject->name; }
        bool onUndefined(const TermPtr&) const { return true; }
        bool onCall(const TermPtr& p) const {
            if (p->name != subject->name) return false;
            // A call's arguments are positional, so they match in order however
            // the surrounding sum or product behaves.
            return inOrder(p);
        }
        bool onPow(const TermPtr& p) const { return inOrder(p); }
        bool onAdd(const TermPtr& p) const {
            return matchUnordered(p, subject, vars, bindings);
        }
        bool onMul(const TermPtr& p) const {
            return matchUnordered(p, subject, vars, bindings);
        }
        // Positional, like a Call's arguments and unlike Add/Mul: a listing is
        // ordered, so `{A, B}` must match `{a, b}` and not `{b, a}`. Routing it
        // through matchUnordered would have made a pattern variable bind to
        // whichever element happened to sort first, which is a wrong match
        // rather than a missed one.
        bool onListing(const TermPtr& p) const { return inOrder(p); }
        // Exact text, for the same reason onNum compares exactly: a pattern that
        // meant "similar text" would have to say how similar. Reached only when
        // the subject is a Str too -- the kinds are compared before this runs --
        // so a string never matches a symbol of the same spelling, which is the
        // hygiene boundary showing up in the matcher.
        bool onStr(const TermPtr& p) const { return p->name == subject->name; }
    };
    return visitTerm(pattern, V{ subject, vars, bindings });
}

TermPtr applyRules(const TermPtr& t, const std::vector<Rule>& rules,
                   const std::set<std::string>& vars) {
    if (!t || rules.empty()) return t;
    if (isUndefined(t)) return t;

    // Rules are tried in the order they were written, and the first match wins.
    // Written order is a rule the caller controls, unlike any ordering this unit
    // could invent, and it is the one a reader of the call site expects.
    for (const auto& rule : rules) {
        std::map<std::string, TermPtr> bindings;
        if (!matchTerm(rule.pattern, t, vars, bindings)) continue;
        // The replacement is instantiated and handed back without being walked:
        // this is where "a rule never sees its own output" is enforced.
        return substituteSymbols(rule.replacement, bindings);
    }

    if (t->args.empty()) return t;

    // No rule applied here, so try the children. Terms are structurally shared,
    // so a subtree nothing matched is handed back by pointer rather than rebuilt
    // — a `@replace` that matches nothing returns its operand's identity, not an
    // equal copy.
    std::vector<TermPtr> args;
    args.reserve(t->args.size());
    bool changed = false;
    for (const auto& a : t->args) {
        TermPtr rewritten = applyRules(a, rules, vars);
        changed = changed || (rewritten != a);
        args.push_back(std::move(rewritten));
    }
    if (!changed) return t;

    // Rebuilt through the plain constructors, which do not normalise. `@replace`
    // changes the shapes its rules name and nothing else; `@simplify` remains
    // the only operator that decides what an expression should look like.
    struct V {
        std::vector<TermPtr>& args;
        // No arguments; handled above.
        TermPtr onNum(const TermPtr& t) const { return t; }
        TermPtr onCpx(const TermPtr& t) const { return t; }
        TermPtr onSym(const TermPtr& t) const { return t; }
        TermPtr onUndefined(const TermPtr& t) const { return t; }
        TermPtr onAdd(const TermPtr&) const { return makeAdd(std::move(args)); }
        TermPtr onMul(const TermPtr&) const { return makeMul(std::move(args)); }
        TermPtr onPow(const TermPtr&) const { return makePow(args[0], args[1]); }
        TermPtr onCall(const TermPtr& t) const {
            return makeCall(t->name, std::move(args));
        }
        // Same correctness point as rewriteBottomUp: the old fallthrough
        // returned the ORIGINAL term, so without this arm `@replace` would
        // rewrite a listing's elements and then throw the result away.
        TermPtr onListing(const TermPtr&) const {
            return makeListing(std::move(args));
        }
        // A leaf; no arguments to rebuild. `@replace` still rewrites a whole
        // string term when a rule names one, because that is decided by
        // matchTerm above rather than here.
        TermPtr onStr(const TermPtr& t) const { return t; }
    };
    return visitTerm(t, V{ args });
}

} // namespace bucle::langs::buchar::symbolic
