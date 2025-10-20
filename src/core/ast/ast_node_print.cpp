// =============================================
// File: src\core\ast\ast_node_print.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/ast/ast_node_print.hpp>
#include <buchar/ast/ast_node_factory.hpp> // for type name by nodeTypeId()
#include <buchar/lexer/token_print.hpp>    // token_kind_name, token_id_name
#include <stdexcept>
#include <typeinfo>
#include <unordered_map>
#include <unordered_set>
#include <string>
#include <vector>

namespace buchar::ast {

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
static std::string builtinTokenIdName(buchar::lex::TokenId id) {
    using namespace buchar::lex;
    switch (id) {
        case TK_INVALID:    return "TK_INVALID";
        case TK_EOF:        return "TK_EOF";
        case TK_NEWLINE:    return "TK_NEWLINE";
        case TK_ERROR:      return "TK_ERROR";
        case TK_IDENTIFIER: return "TK_IDENTIFIER";
        case TK_NUMBER:     return "TK_NUMBER";
        case TK_STRING:     return "TK_STRING";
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
        auto sv = buchar::lex::token_id_name(*opt.tokenNames, id, kind);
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

    explicit TreePrinter(const ASTPrintOptions& o)
        : opt(o), nameOf(o.nameOf ? o.nameOf : defaultNodeName) {}

    // --- emit one line (adds newline via ostream; for callback we pass line only) ---
    void emit(std::string&& line) {
        if (opt.print) {
            opt.print(line); // user prints newline or not; spec says "just call printf", usually adds \n
        } else {
            throw std::runtime_error("TreePrinter::emit> Undefined opt.print callback");
        }
    }

    std::string indentString(int depth) {
        std::string s;
        s.reserve(depth * 3);
        for (int i = 0; i < depth; ++i) {
            if (i < static_cast<int>(branchStack.size()) && branchStack[i]) s += "|  ";
            else s += "   ";
        }
        return s;
    }

    BaseASTNode::VisitCtl::Action pre(const BaseASTNode& node, int depth) override {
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
            std::string line = indentString(depth);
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

        std::string line = indentString(depth);
        line += (isLast ? "+- " : "|- ");
        line += std::string(field) + ": " + nameOf(child);

        // ---- child line gets (TK_..., fields...)
        auto meta = combineTokenAndSummary(child, opt);
        if (!meta.empty()) line += meta;

        emit(std::move(line));

        branchStack.push_back(!isLast);
        pushedBranchFor.insert(&child);
        suppressHeader.insert(&child);
    }

    void post(const BaseASTNode& node, int /*depth*/) override {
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
