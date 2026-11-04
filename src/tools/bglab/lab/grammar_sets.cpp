// =============================================
// File: src\tools\bglab\lab\grammar_sets.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include "grammar_sets.hpp"

#include <bucle/compiler/frontend/syntax/predict_dispatch.hpp>

#include <algorithm>
#include <deque>
#include <set>
#include <unordered_map>
#include <unordered_set>
#include <vector>

namespace bglab {
namespace {

using bucle::lex::TokenId;
using bucle::syntax::TNode;
using bucle::syntax::TRule;
using TokenSet = std::unordered_set<TokenId>;

// The rules in the order a walk from <start> first meets them, each with the
// elements of its body in the order the grammar writes them.
struct Walk {
  std::vector<const TRule*> rules;
  std::unordered_map<const TRule*, std::vector<const TNode*>> bodies;
};

Walk walk_rules(const TRule* start) {
  Walk w;
  std::unordered_set<const TRule*> queued{start};
  std::deque<const TRule*> queue{start};
  while (!queue.empty()) {
    const TRule* r = queue.front();
    queue.pop_front();
    w.rules.push_back(r);
    auto& body = w.bodies[r];
    std::unordered_set<const TNode*> seen;
    std::vector<const TNode*> stack{r->inputNode.get()};
    while (!stack.empty()) {
      const TNode* n = stack.back();
      stack.pop_back();
      if (!n || !seen.insert(n).second) continue;
      body.push_back(n);
      if (n->isNonterminal() && n->nonterminalSymbol) {
        const TRule* callee = n->nonterminalSymbol.get();
        if (queued.insert(callee).second) queue.push_back(callee);
      }
      for (const auto& b : n->forkBranches) stack.push_back(b.get()); // BUCLE/PARSER-2
      stack.push_back(n->altNode.get());
      stack.push_back(n->nextNode.get());
    }
  }
  return w;
}

class Speller {
public:
  explicit Speller(const TRule* start)
      : names_(bucle::syntax::build_terminal_spellings(start)) {}

  std::string one(TokenId id) const {
    id = bucle::syntax::map_placeholder_to_builtin(id);
    if (id == bucle::lex::TK_EOF) return "<end of input>";
    const auto it = names_.find(id);
    return it != names_.end() ? it->second : "#" + std::to_string(static_cast<int>(id));
  }

  // Sorted by spelling, so the order depends on the grammar's text alone.
  std::string list(const TokenSet& ids) const {
    std::set<std::string> names;
    for (TokenId id : ids) names.insert(one(id));
    if (names.empty()) return "nothing";
    std::string out;
    for (const auto& n : names) out += (out.empty() ? "" : ", ") + n;
    return out;
  }

private:
  std::unordered_map<TokenId, std::string> names_;
};

// Placeholders compare as the lexer builtins they match.
TokenSet mapped(const std::unordered_set<TokenId>& ids) {
  TokenSet out;
  for (TokenId id : ids)
    if (id != bucle::syntax::TK_EMPTY) out.insert(bucle::syntax::map_placeholder_to_builtin(id));
  return out;
}

std::string at(const TNode* n) {
  return std::to_string(n->origin.line) + ":" + std::to_string(n->origin.column);
}

std::string row(const std::string& key, const std::string& value) {
  std::string out = "  " + key;
  out.resize(12, ' ');
  return out + value + "\n";
}

} // namespace

std::string render_sets(const GrammarSession& grammar, std::size_t* conflicts) {
  const TRule* start = grammar.startRule().get();
  const auto first = bucle::syntax::compute_first_tables(start);
  const auto follow = bucle::syntax::compute_follow_sets(start, first);
  const Speller spell(start);
  const Walk walk = walk_rules(start);

  std::string out = "\nRules: what each can begin with (FIRST), what can come after it (FOLLOW)\n";
  for (const TRule* r : walk.rules) {
    const auto& f = first.ruleFirst.at(r);
    out += "<" + r->ruleName + ">\n";
    out += row("FIRST", spell.list(mapped(f.tokens)));
    out += row("FOLLOW", spell.list(mapped(follow.at(r))));
    out += row("empty", f.hasEpsilon ? "can be empty" : "never");
  }

  out += "\nForks: where the parser chooses, and what each branch begins with\n";
  std::string warnings;
  std::size_t forks = 0, bad = 0;
  for (const TRule* r : walk.rules) {
    const auto& body = walk.bodies.at(r);
    std::unordered_set<const TNode*> alternatives;
    for (const TNode* n : body)
      if (n->altNode) alternatives.insert(n->altNode.get());
    const TokenSet after = mapped(follow.at(r));

    for (const TNode* head : body) {
      // A fork is an alt chain, or (BUCLE/PARSER-2) a Fork node, whose
      // branches each carry their own alt chain.
      std::vector<const TNode*> branches;
      std::vector<bucle::syntax::FirstSet> firsts;
      if (head->isFork()) {
        for (const auto& b : head->forkBranches) {
          branches.push_back(b.get());
          firsts.push_back(first.nodeFirst.at(b.get()));
        }
      } else {
        if (!head->altNode || alternatives.count(head)) continue;
        for (const TNode* b = head; b; b = b->altNode.get()) {
          branches.push_back(b);
          firsts.push_back(bucle::syntax::first_of_sequence_head(first, b));
        }
      }
      ++forks;

      std::vector<TokenSet> lookahead;
      std::string lines;
      for (std::size_t i = 0; i < branches.size(); ++i) {
        const auto& f = firsts[i];
        TokenSet la = mapped(f.tokens);
        std::string text = la.empty() ? std::string() : spell.list(la);
        if (f.hasEpsilon) {
          text += (text.empty() ? "" : ", or ") + std::string("empty, then FOLLOW(<") +
                  r->ruleName + ">): " + spell.list(after);
          la.insert(after.begin(), after.end());
        }
        std::string label = "  " + std::to_string(i + 1);
        label.resize(5, ' ');
        std::string where = at(branches[i]);
        where.resize(8, ' ');
        lines += label + where + text + "\n";
        lookahead.push_back(std::move(la));
      }

      std::string clash;
      for (std::size_t i = 0; i < branches.size(); ++i)
        for (std::size_t j = i + 1; j < branches.size(); ++j) {
          TokenSet both;
          for (TokenId id : lookahead[i])
            if (lookahead[j].count(id)) both.insert(id);
          if (both.empty()) continue;
          const std::string what = "branches " + std::to_string(i + 1) + " and " +
                                   std::to_string(j + 1) + " can both begin with " +
                                   spell.list(both);
          clash += "  conflict: " + what + "\n";
          warnings += head->origin.fileName + ":" + at(head) + ": warning: rule <" +
                      r->ruleName + "> is not LL(1) here: " + what + "\n";
        }
      if (!clash.empty()) ++bad;

      out += "<" + r->ruleName + "> at " + head->origin.fileName + ":" + at(head) + ", " +
             std::to_string(branches.size()) + " branches - " +
             (clash.empty() ? "LL(1)" : "not LL(1)") + "\n" + lines + clash;
    }
  }
  if (forks == 0) out += "none - the grammar never chooses\n";

  out += "\nLL(1): " + (bad == 0 ? std::string("every fork") :
                       "not at " + std::to_string(bad) + " of " + std::to_string(forks) + " forks") + "\n";
  out += warnings;
  if (conflicts) *conflicts = bad;
  return out;
}

} // namespace bglab
