// =============================================
// File: languages\buchar\sem\src\symbolic_validate.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/symbolic/symbolic_validate.hpp>

#include <bucle/langs/buchar/symbolic/symbolic_ops.hpp>

#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>

#include <cstddef>
#include <set>
#include <string>
#include <vector>

namespace bucle::langs::buchar::symbolic {

namespace {

struct ParsedParam {
    const ::bucle::ast::BaseASTNode* node = nullptr;
    std::string key;
    Binder      binder = Binder::None;
    bool        isRange = false;
    const ::bucle::ast::BaseASTNode* value = nullptr;
};

Binder binderFromText(const std::string& text) {
    if (text == "eq")    return Binder::Eq;
    if (text == "colon") return Binder::Colon;
    return Binder::None;
}

const char* binderSpelling(Binder b) {
    switch (b) {
        case Binder::Eq:    return "=";
        case Binder::Colon: return ":";
        case Binder::None:  break;
    }
    return "";
}

// How a slot's accepted binders read in a diagnostic.
std::string binderRuleText(BinderRule rule) {
    switch (rule) {
        case BinderRule::RequireNone:  return "a bare name";
        case BinderRule::RequireEq:    return "'= value'";
        case BinderRule::RequireColon: return "': count'";
        case BinderRule::NoneOrColon:  return "a bare name or ': count'";
        case BinderRule::NoneOrEq:     return "a bare name or '= value'";
    }
    return "";
}

bool binderAccepted(BinderRule rule, Binder b) {
    switch (rule) {
        case BinderRule::RequireNone:  return b == Binder::None;
        case BinderRule::RequireEq:    return b == Binder::Eq;
        case BinderRule::RequireColon: return b == Binder::Colon;
        case BinderRule::NoneOrColon:  return b == Binder::None || b == Binder::Colon;
        case BinderRule::NoneOrEq:     return b == Binder::None || b == Binder::Eq;
    }
    return false;
}

// Describe a parameter the way the user wrote it, for diagnostics.
std::string describe(const ParsedParam& p) {
    std::string s = "'" + p.key;
    if (p.binder != Binder::None) {
        s += " ";
        s += binderSpelling(p.binder);
        s += " ...";
    }
    s += "'";
    return s;
}

std::vector<ParsedParam> collectParams(const ::bucle::ast::BaseASTNode* symNode) {
    std::vector<ParsedParam> params;
    const ::bucle::ast::BaseASTNode* p = nullptr;
    symNode->getField("PARAMS", p);
    for (; p; ) {
        ParsedParam pp;
        pp.node = p;

        std::string binderText;
        std::string rangeText;
        p->getField("key_name", pp.key);
        p->getField("binder", binderText);
        p->getField("is_range", rangeText);
        p->getField("VALUE", pp.value);
        pp.binder  = binderFromText(binderText);
        pp.isRange = (rangeText == "true");
        params.push_back(pp);

        const ::bucle::ast::BaseASTNode* next = nullptr;
        p->getField("NEXT", next);
        p = next;
    }
    return params;
}

bool isNodeType(const ::bucle::ast::BaseASTNode& node, const char* expected) {
    std::string full;
    ::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node.nodeTypeId(), full);
    const auto pos = full.rfind("::");
    const std::string shortName =
        (pos == std::string::npos) ? full : full.substr(pos + 2);
    return shortName == expected;
}

std::string enumValuesText(const std::vector<std::string>& values) {
    std::string out;
    for (std::size_t i = 0; i < values.size(); ++i) {
        if (i) out += (i + 1 == values.size()) ? " or " : ", ";
        out += "'" + values[i] + "'";
    }
    return out;
}

bool enumValueAccepted(const ParamSlot& slot, const ParsedParam& param) {
    if (slot.identifierEnumValues.empty()) return true;   // slot accepts any shape
    if (!param.value) return false;

    // Two accepted shapes for the same enum. As written it is a bare identifier.
    // Once the Symbolic VM's first stage defers a node, it normalises that
    // identifier into an inert string literal so name resolution cannot mistake
    // it for a variable use — and validation runs again in the typed stage, by
    // which time the value is in that normalised form.
    std::string value;
    if (isNodeType(*param.value, "IdentifierASTNode"))
        param.value->getField("name", value);
    else if (isNodeType(*param.value, "StringLiteralASTNode"))
        param.value->getField("text", value);
    else
        return false;   // not an enum spelling at all (a number, an expression, …)

    for (const auto& accepted : slot.identifierEnumValues)
        if (accepted == value) return true;
    return false;
}

std::size_t countOperands(const ::bucle::ast::BaseASTNode* symNode) {
    std::size_t n = 0;
    const ::bucle::ast::BaseASTNode* item = nullptr;
    symNode->getField("OPERANDS", item);
    for (; item; ++n) {
        const ::bucle::ast::BaseASTNode* next = nullptr;
        item->getField("NEXT", next);
        item = next;
    }
    return n;
}

} // namespace

void validateSymbolic(const ::bucle::ast::BaseASTNode* symNode,
                      const std::set<std::string>& reservedNames,
                      std::vector<Diagnostic>& out) {
    if (!symNode) return;

    std::string opName;
    symNode->getField("operation_name", opName);

    const OperatorSig* sig = findOperator(opName);
    if (!sig) {
        std::string msg = "unknown symbolic operator '@" + opName + "'";
        const std::string suggestion = closestOperatorName(opName);
        if (!suggestion.empty()) msg += "; did you mean '@" + suggestion + "'?";
        out.push_back({symNode, msg, "B0087"});
        return;
    }

    // ── parameters ──────────────────────────────────────────────────────────
    const std::vector<ParsedParam> params = collectParams(symNode);

    // Track how often each slot was filled so `required` and `repeatable` can
    // be enforced. Index matches sig->slots.
    std::vector<std::size_t> fills(sig->slots.size(), 0);

    // The single positional slot, if the operator declares one.
    std::size_t positionalIdx = sig->slots.size();
    for (std::size_t i = 0; i < sig->slots.size(); ++i) {
        if (sig->slots[i].name.empty()) { positionalIdx = i; break; }
    }

    for (const ParsedParam& p : params) {
        // Prefer an exact named slot; fall back to the positional slot.
        std::size_t slotIdx = sig->slots.size();
        for (std::size_t i = 0; i < sig->slots.size(); ++i) {
            if (!sig->slots[i].name.empty() && sig->slots[i].name == p.key) {
                slotIdx = i;
                break;
            }
        }
        if (slotIdx == sig->slots.size()) slotIdx = positionalIdx;

        if (slotIdx == sig->slots.size()) {
            out.push_back({p.node,
                "'@" + opName + "' does not accept parameter " + describe(p), "B0088"});
            continue;
        }

        const ParamSlot& slot = sig->slots[slotIdx];
        ++fills[slotIdx];

        if (!slot.repeatable && fills[slotIdx] > 1) {
            out.push_back({p.node,
                "'@" + opName + "' accepts '" + p.key + "' only once", "B0088"});
            continue;
        }

        if (!binderAccepted(slot.binder, p.binder)) {
            out.push_back({p.node,
                "parameter " + describe(p) + " of '@" + opName + "' must be "
                + binderRuleText(slot.binder), "B0088"});
            continue;
        }

        if (p.isRange && slot.range == RangeRule::Forbidden) {
            out.push_back({p.node,
                "parameter '" + p.key + "' of '@" + opName
                + "' does not take a range"});
            continue;
        }
        if (!p.isRange && slot.range == RangeRule::Required) {
            out.push_back({p.node,
                "parameter '" + p.key + "' of '@" + opName
                + "' requires a range 'a..b'"});
            continue;
        }

        if (p.isRange && reservedNames.count(p.key)) {
            out.push_back({p.node,
                "'" + p.key + "' is a reserved builtin constant and cannot be "
                "bound by '@" + opName + "'", "B0070"});
            continue;
        }

        if (!enumValueAccepted(slot, p)) {
            out.push_back({p.value ? p.value : p.node,
                "parameter '" + p.key + "' of '@" + opName
                + "' must be " + enumValuesText(slot.identifierEnumValues), "B0088"});
            continue;
        }
    }

    for (std::size_t i = 0; i < sig->slots.size(); ++i) {
        if (sig->slots[i].required && fills[i] == 0) {
            const std::string what = sig->slots[i].name.empty()
                ? std::string("at least one parameter")
                : ("parameter '" + sig->slots[i].name + "'");
            out.push_back({symNode,
                "'@" + opName + "' requires " + what + " (" + sig->summary + ")", "B0088"});
        }
    }

    // ── operands ────────────────────────────────────────────────────────────
    const std::size_t operands = countOperands(symNode);
    if (operands < sig->minOperands || operands > sig->maxOperands) {
        std::string expected;
        if (sig->minOperands == sig->maxOperands) {
            expected = std::to_string(sig->minOperands);
        } else {
            expected = std::to_string(sig->minOperands) + " to "
                     + std::to_string(sig->maxOperands);
        }
        out.push_back({symNode,
            "'@" + opName + "' takes " + expected + " operand(s), got "
            + std::to_string(operands), "B0056"});
    }
}

} // namespace bucle::langs::buchar::symbolic
