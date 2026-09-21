// =============================================
// File: src\core\ast\ast_node_print.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/frontend/ast/ast_node_print.hpp>
#include <bucle/compiler/frontend/ast/ast_node_factory.hpp> // for type name by nodeTypeId()
#include <bucle/compiler/frontend/lexer/token_print.hpp>    // token_kind_name, token_id_name
#include <stdexcept>
#include <typeinfo>
#include <unordered_map>
#include <unordered_set>
#include <string>
#include <vector>
#include <algorithm>
#include <cctype>

namespace bucle::ast {

// 1) Default node name: try ASTNodeFactory by id → fall back to typeid name.
static std::string defaultNodeName(const BaseASTNode& n) {
    std::string name;
    if (ASTNodeFactory::tryGetTypeNameById(n.nodeTypeId(), name))
        return name;

#if defined(_MSC_VER)
    std::string s = typeid(n).name();
    const char* prefixes[] = {"class ", "struct "};
    for (auto p : prefixes) {
        if (s.rfind(p, 0) == 0) { s.erase(0, std::char_traits<char>::length(p)); break; }
    }
    return s;
#else
    return typeid(n).name();
#endif
}

// 2) Make inline summary from *scalar* (non-child) fields only; no aliases, no quoting rules.
static std::string makeInlineSummary(const BaseASTNode& node, const ASTPrintOptions& opt)
{
    std::vector<std::string> parts;
    for (const auto& f : node.getFieldDescriptors()) {
        if (opt.fieldFilter && !opt.fieldFilter(node, f)) continue;

        // Skip children completely from summaries
        FieldRole role = f.role;
        if (role == FieldRole::Auto) {
            if (f.getterAny) role = FieldRole::Child;
            else if (f.getterStr) role = FieldRole::Scalar;
        }
        if (role != FieldRole::Scalar || !f.getterStr) continue;

        std::string val;
        if (!f.getterStr(const_cast<BaseASTNode*>(static_cast<const BaseASTNode*>(&node)), val))
            continue;

        parts.emplace_back(f.name + "=" + val);
    }

    if (parts.empty()) return {};
    std::string out = "(";
    for (size_t i = 0; i < parts.size(); ++i) {
        if (i) out += ", ";
        out += parts[i];
    }
    out += ")";
    return out;
}

// 3) Token name helpers -------------------------------------------------

// Built-in fallbacks when no TokenNameIndex is provided
static std::string builtinTokenIdName(bucle::lex::TokenId id) {
    using namespace bucle::lex;
    switch (id) {
        case TK_INVALID:    return "TK_INVALID";
        case TK_EOF:        return "TK_EOF";
        case TK_NEWLINE:    return "TK_NEWLINE";
        case TK_ERROR:      return "TK_ERROR";
        case TK_IDENTIFIER: return "TK_IDENTIFIER";
        case TK_NUMBER:     return "TK_NUMBER";
        case TK_STRING:     return "TK_STRING";
        case TK_CHARLIT:    return "TK_CHARLIT";
        case TK_BLOCKTEXT:  return "TK_BLOCKTEXT";
        case TK_DIRECTIVE:  return "TK_DIRECTIVE";
        default:            return {}; // unknown to built-ins
    }
}

static std::string tokenNameForNode(const BaseASTNode& node, const ASTPrintOptions& opt) {
    if (!node.hasToken()) return {};

    const auto id   = node.getToken().id;
    const auto kind = node.getToken().kind;

    // Prefer user-provided terminal name table (prints TK_PLUS, TK_ARROW, ...)
    if (opt.tokenNames) {
        auto sv = bucle::lex::token_id_name(*opt.tokenNames, id, kind);
        if (!sv.empty()) return std::string(sv);
    }

    // Fall back to built-ins
    if (auto s = builtinTokenIdName(id); !s.empty())
        return s;

    // Last resort: stable textual fallback
    return std::string("TK_") + std::to_string(id);
}

// Combine the token name as the *first* item with the existing scalar summary.
static std::string combineTokenAndSummary(const BaseASTNode& node, const ASTPrintOptions& opt) {
    const std::string tok = tokenNameForNode(node, opt);
    const std::string sum = makeInlineSummary(node, opt); // e.g. "(Field=Value, ...)" or ""

    if (tok.empty()) return sum;                // nothing new to add
    if (sum.empty()) return "(" + tok + ")";    // only token

    // Merge: "(TK_..., <existing inner>)"
    if (sum.size() >= 2 && sum.front()=='(' && sum.back()==')') {
        const std::string inner = sum.substr(1, sum.size()-2);
        if (inner.empty()) return "(" + tok + ")";
        return "(" + tok + ", " + inner + ")";
    }
    // Defensive fallback
    return "(" + tok + ")";
}

struct TreePrinter : BaseASTNode::IVisitor {
    const ASTPrintOptions& opt;
    NodeNameProvider nameOf;

    // Indentation tree state
    std::vector<bool> branchStack;

    // Per-parent edge indices
    std::unordered_map<const BaseASTNode*, size_t> edgeIndex;
    std::unordered_map<const BaseASTNode*, size_t> edgeTotal;

    // Nodes we already printed inline header for on the edge line.
    std::unordered_set<const BaseASTNode*> suppressHeader;
    std::unordered_set<const BaseASTNode*> pushedBranchFor;

    // Nodes whose entire subtree we already printed manually; skip default traversal.
    std::unordered_set<const BaseASTNode*> skipSubtree;

    explicit TreePrinter(const ASTPrintOptions& o)
        : opt(o), nameOf(o.nameOf ? o.nameOf : defaultNodeName) {}

    static bool equals_icase(std::string_view a, std::string_view b) {
        if (a.size() != b.size()) return false;
        for (size_t i = 0; i < a.size(); ++i) {
            if (std::tolower(static_cast<unsigned char>(a[i])) !=
                std::tolower(static_cast<unsigned char>(b[i]))) return false;
        }
        return true;
    }

    struct SeqFields {
        const FieldDescriptor* item = nullptr;
        const FieldDescriptor* next = nullptr;
    };

    bool detectSequenceNode(const BaseASTNode& n, SeqFields& out) const {
        if (!opt.flattenSequenceChains) return false;
        const auto& fds = n.getFieldDescriptors();
        const std::string& wantItem = opt.seqItemField;
        const std::string& wantNext = opt.seqNextField;
        const FieldDescriptor* item = nullptr;
        const FieldDescriptor* next = nullptr;
        for (const auto& f : fds) {
            FieldRole role = f.role;
            if (role == FieldRole::Auto && f.getterAny) role = FieldRole::Child;
            if (role != FieldRole::Child || !f.getterAny) continue;
            if (!item && equals_icase(f.name, wantItem)) item = &f;
           else if (!next && equals_icase(f.name, wantNext)) next = &f;
        }
        if (item && next) { out.item = item; out.next = next; return true; }
        return false;
    }

    static BaseASTNode* getChildPtr(const BaseASTNode& parent, const FieldDescriptor* fd) {
        if (!fd || !fd->getterAny) return nullptr;
        void* raw = nullptr;
        if (!fd->getterAny(const_cast<BaseASTNode*>(&parent), raw)) return nullptr;
        return static_cast<BaseASTNode*>(raw);
    }

    // Walk a SequenceItem chain and collect ITEM nodes in order.
    // Also returns the corresponding list of the sequence nodes to allow cycle guard if needed.
    void collectSequenceItems(const BaseASTNode& seqHead,
                              const SeqFields& sf,
                              std::vector<BaseASTNode*>& outItems,
                              std::vector<const BaseASTNode*>& outSeqs) const {
        const BaseASTNode* cur = &seqHead;
        std::unordered_set<const BaseASTNode*> seen;
        size_t guard = 0;
        while (cur && seen.insert(cur).second && guard++ < 1'000'000) {
            outSeqs.push_back(cur);
            BaseASTNode* item = getChildPtr(*cur, sf.item);
            if (item) outItems.push_back(item);
            const BaseASTNode* next = getChildPtr(*cur, sf.next);
            cur = next;
        }
   }

    void traverseSubtreeNow(BaseASTNode& n, BaseASTNode::TraversalOptions& to) {
        // Suppress the header for this node (we already printed one synthetic edge/header)
        suppressHeader.insert(&n);
        n.traverse(*this, to);
    }   

    // --- emit one line (adds newline via ostream; for callback we pass line only) ---
    void emit(std::string&& line) {
        if (opt.print) {
            opt.print(line); // user prints newline or not; spec says "just call printf", usually adds \n
        } else {
            throw std::runtime_error("TreePrinter::emit> Undefined opt.print callback");
        }
    }

    std::string indentString() {
        std::string s;
        s.reserve(branchStack.size() * 3);
        for (size_t i = 0; i < branchStack.size(); ++i) {
            s += (branchStack[i] ? "|  " : "   ");
        }
        return s;
    }

    BaseASTNode::VisitCtl::Action pre(const BaseASTNode& node, int depth) override {
        // If we consumed this subtree elsewhere, skip it entirely.
        if (skipSubtree.count(&node)) {
            return BaseASTNode::VisitCtl::SkipChildren;
        }

        // Root-level flattening: if the root itself is a SequenceItem, print only its items.
        if (opt.flattenSequenceChains && depth == 0) {
            SeqFields sf;
            if (detectSequenceNode(node, sf)) {
                // Do not print header for the sequence node itself
                suppressHeader.insert(&node);
                skipSubtree.insert(&node); // do not traverse this node later

                BaseASTNode::TraversalOptions to;
                to.fieldFilter = opt.fieldFilter;

                std::vector<BaseASTNode*> items;
                std::vector<const BaseASTNode*> seqs;
                collectSequenceItems(node, sf, items, seqs);

                for (BaseASTNode* itm : items) {
                    // print item header at top level
                    std::string line = nameOf(*itm);
                    auto meta = combineTokenAndSummary(*itm, opt);
                    if (!meta.empty()) line += meta;
                    emit(std::move(line));

                    // immediately traverse its subtree (no extra push/pop needed at top level)
                    traverseSubtreeNow(*itm, to);
                }
                return BaseASTNode::VisitCtl::SkipChildren;
            }
        }

        // Count children (respect filter)
        size_t cnt = 0;
        for (const auto& f : node.getFieldDescriptors()) {
            if (opt.fieldFilter && !opt.fieldFilter(node, f)) continue;
            FieldRole role = f.role;
            if (role == FieldRole::Auto && f.getterAny) role = FieldRole::Child;
            if (role != FieldRole::Child || !f.getterAny) continue;
            void* raw = nullptr;
            if (f.getterAny(const_cast<BaseASTNode*>(&node), raw) && raw) ++cnt;
        }
        edgeTotal[&node] = cnt;
        edgeIndex[&node] = 0;

        if (!suppressHeader.count(&node)) {
            std::string line = indentString();
            line += nameOf(node);
            // include token name first, then scalar fields (same as child lines)
            auto meta = combineTokenAndSummary(node, opt);
            if (!meta.empty()) line += meta;
            emit(std::move(line));
        }
        return BaseASTNode::VisitCtl::Continue;
    }

    void edge(const BaseASTNode& parent, std::string_view field,
              const BaseASTNode& child, int depth) override {
        size_t idx = edgeIndex[&parent]++;
        size_t total = edgeTotal[&parent];
        bool isLast = (idx + 1 == total);

        const bool flatten = opt.flattenSequenceChains;
        SeqFields sfParent{}, sfChild{};
        const bool parentIsSeq = flatten && detectSequenceNode(parent, sfParent);
        const bool childIsSeq  = flatten && detectSequenceNode(child,  sfChild);

        if (flatten && childIsSeq) {
            // Case A: parent is also a SequenceItem -> never show "next:"
            if (parentIsSeq) {
                // Skip NEXT entirely
                if (equals_icase(field, opt.seqNextField)) {
                    suppressHeader.insert(&child);
                    skipSubtree.insert(&child);
                    return;
                }
                // ITEM here is handled by the root-consume case or by the outer container;
                // do nothing special and let default flow below if we ever get here.
            } else {
                // Case B: non-sequence parent has a sequence child under 'field'
                // Render as a container with flattened items, then fully skip child's subtree.

                // 1) container line
                {
                    std::string line = indentString();
                    line += (isLast ? "+- " : "|- ");
                    line += std::string(field) + ":";
                    emit(std::move(line));
                }

                // 2) push container branch
                branchStack.push_back(!isLast);

                // 3) mark child to be skipped by the normal traversal
                suppressHeader.insert(&child);
                skipSubtree.insert(&child);

                // 4) unroll items
                std::vector<BaseASTNode*> items;
                std::vector<const BaseASTNode*> seqsDummy;
                collectSequenceItems(child, sfChild, items, seqsDummy);

                BaseASTNode::TraversalOptions to;
                to.fieldFilter = opt.fieldFilter;

                for (size_t i = 0; i < items.size(); ++i) {
                    BaseASTNode* itm = items[i];
                    const bool lastItem = (i + 1 == items.size());

                    // 4a) print item edge line under the container
                    {
                        std::string il = indentString();
                        il += (lastItem ? "+- " : "|- ");
                        il += nameOf(*itm);
                        auto meta = combineTokenAndSummary(*itm, opt);
                        if (!meta.empty()) il += meta;
                        emit(std::move(il));
                    }

                    // 4b) push item branch, traverse its subtree now, then pop
                    branchStack.push_back(!lastItem);
                    traverseSubtreeNow(*itm, to);
                    branchStack.pop_back();
                }

                // 5) pop container branch
                branchStack.pop_back();
                return;
            }
        }

        // --- DEFAULT (non-flatten) behavior ---
        {
            std::string line = indentString();
            line += (isLast ? "+- " : "|- ");
            line += std::string(field) + ": " + nameOf(child);
            auto meta = combineTokenAndSummary(child, opt);
            if (!meta.empty()) line += meta;
            emit(std::move(line));
            branchStack.push_back(!isLast);
            pushedBranchFor.insert(&child);
            suppressHeader.insert(&child);
        }    }

    void post(const BaseASTNode& node, int /*depth*/) override {
        // Pop container branch created for a flattened SequenceItem child.
        if (pushedBranchFor.count(&node)) {
            if (!branchStack.empty()) branchStack.pop_back();
            pushedBranchFor.erase(&node);
        }
        edgeIndex.erase(&node);
        edgeTotal.erase(&node);
        suppressHeader.erase(&node);
    }
};

void printAST(const BaseASTNode& root, const ASTPrintOptions& opt) {
    if (!opt.printChild) {
        // Single-line header only (no children)
        if (!opt.print) {
            throw std::runtime_error("TreePrinter::emit> Undefined opt.print callback");
        }
        NodeNameProvider nameOf = opt.nameOf ? opt.nameOf : defaultNodeName;
        std::string line = nameOf(root);
        auto meta = combineTokenAndSummary(root, opt);
        if (!meta.empty()) line += meta;
        opt.print(line);
        return;
    }

    // Full tree
    TreePrinter printer(opt);
    BaseASTNode::TraversalOptions to;
    to.fieldFilter = opt.fieldFilter;
    root.traverse(printer, to);
}

} // namespace
