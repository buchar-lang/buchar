// =============================================
// File: src/fmt/fmt_validator.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/fmt/fmt_validator.hpp>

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
    if (pkg.hooks.empty())
        return fail("FmtPackage: no node hooks defined");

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

                case FmtOpcode::VisitChild:
                case FmtOpcode::VisitChildExpr:
                case FmtOpcode::EmitIdentifier:
                case FmtOpcode::EmitScalar:
                case FmtOpcode::EmitString:
                    if (instr.arg0.empty())
                        return ctx("arg0 (field) must not be empty");
                    break;

                case FmtOpcode::VisitSequence:
                    if (instr.arg0.empty())
                        return ctx("arg0 (field) must not be empty");
                    // arg1 (separator) may be empty — treated as no separator token, just newline
                    if (instr.arg2 != "separator" && instr.arg2 != "terminator")
                        return ctx("arg2 (role) must be \"separator\" or \"terminator\"");
                    break;

                case FmtOpcode::VisitInlineSequence:
                    if (instr.arg0.empty())
                        return ctx("arg0 (field) must not be empty");
                    // arg1 (separator) may be empty — items then touch directly
                    break;

                case FmtOpcode::VisitChildGuarded:
                    if (instr.arg0.empty())
                        return ctx("arg0 (field) must not be empty");
                    if (instr.arg1.empty())
                        return ctx("arg1 (keyword) must not be empty");
                    break;

                case FmtOpcode::EmitTokenIfChild:
                    if (instr.arg0.empty())
                        return ctx("arg0 (field) must not be empty");
                    if (instr.arg1.empty())
                        return ctx("arg1 (token) must not be empty");
                    break;

                // no-arg opcodes
                case FmtOpcode::EmitSpace:
                case FmtOpcode::EmitNewline:
                case FmtOpcode::PushIndent:
                case FmtOpcode::PopIndent:
                case FmtOpcode::EmitCommentsBefore:
                    break;
            }
        }
    }

    return true;
}

} // namespace bucle::fmt
