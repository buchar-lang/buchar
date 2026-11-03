// =============================================
// File: src/fmt/fmt_validator.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/fmt/fmt_validator.hpp>

#include <algorithm>
#include <sstream>
#include <bucle/fmt/fmt_opcode.hpp>

namespace bucle::fmt {

bool validateFmtPackage(const FmtPackage& pkg, std::string* err) {
    auto fail = [&](const std::string& msg) -> bool {
        if (err) *err = msg;
        return false;
    };

    if (pkg.language.empty())
        return fail("FmtPackage: language is empty");
    if (pkg.cppNamespace.empty())
        return fail("FmtPackage: cppNamespace is empty");
    if (pkg.generatedOutRoot.empty())
        return fail("FmtPackage: generatedOutRoot is empty");
    if (pkg.operatorField.empty())
        return fail("FmtPackage: operatorField is empty");
    if (pkg.stringDelimiter.empty())
        return fail("FmtPackage: stringDelimiter is empty");
    if (pkg.stringEscape != "none" && pkg.stringEscape != "backslash")
        return fail("FmtPackage: stringEscape must be \"none\" or \"backslash\"");
    if (pkg.hooks.empty())
        return fail("FmtPackage: no node hooks defined");

    for (const auto& [oper, assoc] : pkg.operatorAssociativity) {
        if (pkg.operatorPrecedence.find(oper) == pkg.operatorPrecedence.end())
            return fail("FmtPackage: operatorAssociativity names '" + oper
                        + "', which operatorPrecedence does not rank");
        if (assoc != "left" && assoc != "right" && assoc != "none")
            return fail("FmtPackage: associativity of '" + oper
                        + "' must be \"left\", \"right\", or \"none\"");
    }

    for (const auto& [nodeType, hook] : pkg.hooks) {
        if (hook.node_type.empty())
            return fail("FmtPackage: hook for '" + nodeType + "' has empty node_type");

        for (std::size_t i = 0; i < hook.instructions.size(); ++i) {
            const auto& instr = hook.instructions[i];
            const char* opname = fmt_opcode_name(instr.opcode);
            auto ctx = [&](const std::string& msg) -> bool {
                return fail("FmtPackage: node '" + nodeType
                            + "' instruction[" + std::to_string(i) + "] (" + opname + "): " + msg);
            };

            switch (instr.opcode) {
                case FmtOpcode::EmitKeyword:
                case FmtOpcode::EmitToken:
                    if (instr.arg0.empty())
                        return ctx("arg0 (value) must not be empty");
                    break;

                case FmtOpcode::VisitChildExpr:
                    if (instr.arg0.empty())
                        return ctx("arg0 (field) must not be empty");
                    if (!instr.arg1.empty() && instr.arg1 != "left" && instr.arg1 != "right")
                        return ctx("side must be \"left\" or \"right\"");
                    break;

                case FmtOpcode::VisitChild:
                case FmtOpcode::VisitNodeSequenceIndented:
                case FmtOpcode::EmitNewlineIfChild:
                case FmtOpcode::EmitIdentifier:
                case FmtOpcode::EmitScalar:
                case FmtOpcode::EmitString:
                    if (instr.arg0.empty())
                        return ctx("arg0 (field) must not be empty");
                    break;

                case FmtOpcode::EmitChar:
                    if (instr.arg0.empty())
                        return ctx("arg0 (field) must not be empty");
                    if (pkg.charDelimiter.empty())
                        return ctx("emit_char needs a package charDelimiter");
                    break;

                case FmtOpcode::VisitSequence:
                case FmtOpcode::VisitNodeSequence:
                    if (instr.arg0.empty())
                        return ctx("arg0 (field) must not be empty");
                    // arg1 (separator) may be empty — treated as no separator token, just newline
                    if (instr.arg2 != "separator" && instr.arg2 != "terminator" &&
                        instr.arg2 != "hook_terminator")
                        return ctx("arg2 (role) must be \"separator\", \"terminator\", or \"hook_terminator\"");
                    if (!instr.arg3.empty() && pkg.variants.find(instr.arg3) == pkg.variants.end())
                        return ctx("unknown variant '" + instr.arg3 + "'");
                    break;

                case FmtOpcode::VisitInlineSequence:
                case FmtOpcode::VisitInlineNodeSequence:
                    if (instr.arg0.empty())
                        return ctx("arg0 (field) must not be empty");
                    // arg1 (separator) may be empty — items then touch directly
                    break;

                case FmtOpcode::VisitInlineSequenceAs:
                case FmtOpcode::VisitChildAs:
                    if (instr.arg0.empty())
                        return ctx("arg0 (field) must not be empty");
                    if (instr.arg2.empty())
                        return ctx("arg2 (variant) must not be empty");
                    if (pkg.variants.find(instr.arg2) == pkg.variants.end())
                        return ctx("unknown variant '" + instr.arg2 + "'");
                    break;

                case FmtOpcode::VisitChildGuarded:
                case FmtOpcode::VisitNodeSequenceGuarded:
                    if (instr.arg0.empty())
                        return ctx("arg0 (field) must not be empty");
                    if (instr.arg1.empty())
                        return ctx("arg1 (keyword) must not be empty");
                    break;

                case FmtOpcode::EmitTokenIfChild:
                case FmtOpcode::EmitTokenIfNoChild:
                    if (instr.arg0.empty())
                        return ctx("arg0 (field) must not be empty");
                    if (instr.arg1.empty())
                        return ctx("arg1 (token) must not be empty");
                    break;

                case FmtOpcode::EmitKeywordIfChild:
                    if (instr.arg0.empty())
                        return ctx("arg0 (field) must not be empty");
                    if (instr.arg1.empty())
                        return ctx("arg1 (keyword) must not be empty");
                    break;

                case FmtOpcode::EmitTokenIfScalar:
                case FmtOpcode::EmitKeywordIfScalar:
                    if (instr.arg0.empty())
                        return ctx("arg0 (field) must not be empty");
                    if (instr.arg1.empty())
                        return ctx("arg1 (expected value) must not be empty");
                    if (instr.arg2.empty())
                        return ctx("arg2 (emitted value) must not be empty");
                    break;

                case FmtOpcode::EmitTokenIfNonemptyScalar:
                case FmtOpcode::EmitKeywordIfEmptyScalar:
                    if (instr.arg0.empty())
                        return ctx("arg0 (field) must not be empty");
                    if (instr.arg1.empty())
                        return ctx("arg1 (token) must not be empty");
                    break;

                case FmtOpcode::EmitChildTerminator:
                case FmtOpcode::EmitCommentsBeforeChild:
                    if (instr.arg0.empty())
                        return ctx("arg0 (field) must not be empty");
                    break;

                case FmtOpcode::EmitTokenIfNoChildAndScalar:
                    if (instr.arg0.empty())
                        return ctx("arg0 (child field) must not be empty");
                    if (instr.arg1.empty())
                        return ctx("arg1 (scalar field) must not be empty");
                    if (instr.arg2.empty())
                        return ctx("arg2 (expected value) must not be empty");
                    if (instr.arg3.empty())
                        return ctx("arg3 (token) must not be empty");
                    break;

                case FmtOpcode::EmitTokenIfChildren:
                    if (instr.arg0.empty())
                        return ctx("arg0 (first child field) must not be empty");
                    if (instr.arg1.empty())
                        return ctx("arg1 (second child field) must not be empty");
                    if (instr.arg2.empty())
                        return ctx("arg2 (token) must not be empty");
                    break;

                // no-arg opcodes
                case FmtOpcode::EmitSpace:
                case FmtOpcode::EmitNewline:
                case FmtOpcode::PushIndent:
                case FmtOpcode::PopIndent:
                case FmtOpcode::EmitCommentsBefore:
                // arg0 (field) is optional: absent means the node's own closer
                case FmtOpcode::EmitCommentsBeforeEnd:
                    break;
            }
        }
    }


    for (const auto& [variantName, hook] : pkg.variants) {
        if (hook.node_type.empty())
            return fail("FmtPackage: variant '" + variantName + "' has empty name");
        if (!hook.applies_to.empty() && pkg.hooks.find(hook.applies_to) == pkg.hooks.end())
            return fail("FmtPackage: variant '" + variantName + "' applies to '" + hook.applies_to
                        + "', which has no node hook");
        for (const auto& instr : hook.instructions) {
            if ((instr.opcode == FmtOpcode::VisitInlineSequenceAs ||
                 instr.opcode == FmtOpcode::VisitChildAs) &&
                pkg.variants.find(instr.arg2) == pkg.variants.end())
                return fail("FmtPackage: variant '" + variantName + "' references unknown variant '" + instr.arg2 + "'");
        }
    }

    return true;
}

bool validateFmtCoverage(const FmtPackage& pkg,
                         const std::vector<std::string>& astNodeTypes,
                         std::string* err) {
    std::vector<std::string> missing;
    for (const auto& nodeType : astNodeTypes) {
        if (pkg.hooks.find(nodeType) == pkg.hooks.end())
            missing.push_back(nodeType);
    }
    if (missing.empty())
        return true;

    std::sort(missing.begin(), missing.end());
    if (err) {
        std::string msg = "FmtPackage: no print hook for AST node";
        msg += missing.size() == 1 ? " " : "s ";
        for (std::size_t i = 0; i < missing.size(); ++i) {
            if (i > 0) msg += ", ";
            msg += "'" + missing[i] + "'";
        }
        msg += missing.size() == 1 ? "; formatting would delete it"
                                   : "; formatting would delete them";
        *err = msg;
    }
    return false;
}

} // namespace bucle::fmt
