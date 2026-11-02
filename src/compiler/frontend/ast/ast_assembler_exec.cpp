// =============================================
// File: src\core\ast\ast_assembler_exec.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/frontend/ast/ast_assembler_exec.hpp>
#include <utility>

namespace bucle::ast::assembler {

static inline bucle::ast::Register mapReg(Reg r) {
    switch (r) {
        case Reg::RA: return bucle::ast::Register::RA;
        case Reg::RB: return bucle::ast::Register::RB;
        case Reg::RC: return bucle::ast::Register::RC;
        case Reg::RD: return bucle::ast::Register::RD;
    }
    return bucle::ast::Register::RA;
}

static bool resolveValue(const Value& v,
                         const ExecOptions& opt,
                         std::string& out,
                         ExecError* err)
{
    switch (v.kind) {
        case ValueKind::Literal:
            out = v.text;
            return true;
        case ValueKind::PlaceholderDollar: {
            if (opt.dollarResolver) {
                if (auto r = opt.dollarResolver(); r) { out = *r; return true; }
            }
            if (opt.staticDollar) { out = *opt.staticDollar; return true; }
            if (err) *err = ExecError{ExecError::Kind::MissingPlaceholder, "Placeholder `$` is unset"};
            return false;
        }
        case ValueKind::PlaceholderHash: {
            if (opt.hashResolver) {
                if (auto r = opt.hashResolver(); r) { out = *r; return true; }
            }
            if (opt.staticHash) { out = *opt.staticHash; return true; }
            if (err) *err = ExecError{ExecError::Kind::MissingPlaceholder, "Placeholder `#` is unset"};
            return false;
        }
        case ValueKind::PlaceholderAt: {
            if (opt.atResolver) {
                if (auto r = opt.atResolver(); r) { out = *r; return true; }
            }
            if (opt.staticAt) { out = *opt.staticAt; return true; }
            if (err) *err = ExecError{ExecError::Kind::MissingPlaceholder, "Placeholder `@` is unset"};
            return false;
        }
        case ValueKind::PlaceholderAmp: {
            if (opt.ampResolver) {
                if (auto r = opt.ampResolver(); r) { out = *r; return true; }
            }
            if (opt.staticAmp) { out = *opt.staticAmp; return true; }
            if (err) *err = ExecError{ExecError::Kind::MissingPlaceholder, "Placeholder `&` is unset"};
            return false;
        }
    }
    if (err) *err = ExecError{ExecError::Kind::Internal, "Unknown ValueKind"};
    return false;
}

bool executeIR(const Instr* ops, std::size_t count,
               bucle::ast::ASTComputer& machine,
               const ExecOptions& opt,
               ExecError* err)
{
    if (!ops || count == 0) return true;

    for (std::size_t i = 0; i < count; ++i) {
        const Instr& ins = ops[i];
        std::string msg;
        if (!resolveValue(ins.value, opt, msg, err)) {msg = "ERROR in setting the LOG message"; } // ignore errors for non-SET/LOG;
        switch (ins.op) {
            case Op::Create: {
                if (ins.nodeType.empty()) {
                    if (err) *err = ExecError{ExecError::Kind::BadOperand, "CREATE: empty node type"};
                    return false;
                }
                machine.create(mapReg(ins.dst), ins.nodeType);
                break;
            }
            case Op::Push:
                machine.push(mapReg(ins.dst));
                break;

            case Op::Pop:
                machine.pop(mapReg(ins.dst));
                break;

            case Op::Set: {
                std::string val;
                if (!resolveValue(ins.value, opt, val, err)) return false;
                machine.setField(mapReg(ins.dst), ins.field, val);
                break;
            }

            case Op::SetNode:
                machine.setNode(mapReg(ins.dst), ins.field, mapReg(ins.src));
                break;

            case Op::PushToken:
                machine.pushToken(ins.value.adopt);
                break;

            case Op::PopToken:
                machine.popToken(mapReg(ins.dst), ins.value.adopt);
                break;

            case Op::EndToken:
                machine.endToken(mapReg(ins.dst));
                break;

            case Op::Dup:
                machine.dup();
                break;        

            case Op::Swap:
                machine.swap(); 
                break;
            
            case Op::Over:
                machine.over(); 
                break;

            case Op::Log:                
                machine.logMessage(msg);
                break;

            case Op::LogIndentUp:
                machine.logIndentUp(1);
                break;

            case Op::LogIndentDown:
                machine.logIndentDown(1);
                break;

            case Op::LogIndentSet:
                machine.setLogIndent(ins.ivalue);
                break;

            case Op::LogStack:
                machine.logStack();
                break;  
            
            case Op::LogReg: {
                int m = ins.ivalue;            // bitmask: RA=1, RB=2, RC=4, RD=8
                if (m & 1) machine.logReg(bucle::ast::Register::RA);
                if (m & 2) machine.logReg(bucle::ast::Register::RB);
                if (m & 4) machine.logReg(bucle::ast::Register::RC);
                if (m & 8) machine.logReg(bucle::ast::Register::RD);
                break;
            }
            case Op::LogRegAll: {
                machine.logRegAll();
                break;
            }

            default:
                if (err) *err = ExecError{ExecError::Kind::Internal, "Unknown IR op"};
                return false;
        }
    }
    return true;
}


} // namespace bucle::ast::assembler
