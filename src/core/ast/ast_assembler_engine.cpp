// =============================================
// File: src\core\ast\ast_assembler_engine.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <algorithm>
#include <cctype>
#include <stdexcept>
#include <utility>
#include <buchar/ast/ast_assembler_engine.hpp>

namespace buchar::ast {

ASTAssemblerEngine::ASTAssemblerEngine(ASTComputer& computer)
  : comp_(computer)
{}

// -------------------------
// Public API
// -------------------------

void ASTAssemblerEngine::run(const std::string& script) {
    size_t start = 0;
    while (start < script.size()) {
        auto end = script.find(';', start);
        std::string instr = script.substr(start, end - start);
        trim(instr);
        if (!instr.empty()) {
            executeInstruction(instr);
        }
        if (end == std::string::npos) break;
        start = end + 1;
    }
}

// ------------------------- placeholders API  -----------------------
void ASTAssemblerEngine::bindHashResolver(Resolver r) { hashResolver_ = std::move(r); }
void ASTAssemblerEngine::bindDollarResolver(Resolver r) { dollarResolver_ = std::move(r); }
void ASTAssemblerEngine::clearResolvers() { hashResolver_ = {}; dollarResolver_ = {}; }
void ASTAssemblerEngine::setPlaceholderHash(std::optional<std::string> v) { hashStatic_ = std::move(v); }
void ASTAssemblerEngine::setPlaceholderDollar(std::optional<std::string> v) { dollarStatic_ = std::move(v); }

// -------------------------
// Private implementation
// -------------------------

void ASTAssemblerEngine::executeInstruction(const std::string& instr) {
    // Find opcode (first space) and arguments
    auto pos = instr.find(' ');
    std::string op = (pos == std::string::npos ? instr : instr.substr(0, pos));
    std::string args = (pos == std::string::npos ? "" : instr.substr(pos+1));
    trim(op); trim(args);

    auto parseReg = [&](char c) {
        switch (c) {
            case 'A': return Register::RA;
            case 'B': return Register::RB;
            case 'C': return Register::RC;
        }
        throw std::runtime_error("ASTAssemblerEngine::executeInstruction: Bad register in " + instr);
    };

    if (op == "CREATE") {
        // args = "RA, NodeType"
        auto comma = args.find(',');
        std::string regS = args.substr(0, comma);
        std::string type = args.substr(comma+1);
        trim(regS); trim(type);
        if (regS.size()!=2 || regS[0]!='R') throw std::runtime_error("ASTAssemblerEngine::executeInstruction: Bad CREATE reg");
        comp_.create(parseReg(regS[1]), type);
    }
    else if (op == "PUSH") {
        // args = "RB"
        trim(args);
        if (args.size()!=2 || args[0]!='R') throw std::runtime_error("ASTAssemblerEngine::executeInstruction: Bad PUSH");
        comp_.push(parseReg(args[1]));
    }
    else if (op == "POP") {
        trim(args);
        if (args.size()!=2 || args[0]!='R') throw std::runtime_error("ASTAssemblerEngine::executeInstruction: Bad POP");
        comp_.pop(parseReg(args[1]));
    }
    else if (op == "SETA" || op == "SETB" || op == "SETC") {
        // args = "Field, Value"
        auto comma = args.find(',');
        std::string field = args.substr(0, comma);
        std::string value = args.substr(comma+1);
        trim(field); trim(value);

        // Only change: resolve placeholders in Value (with quoted-as-literal honored)
        std::string resolved = resolveSetValue(value);

        Register r = (op=="SETA" ? Register::RA : op=="SETB" ? Register::RB : Register::RC);
        comp_.setField(r, field, resolved);
    }
    else if (op.rfind("SETNODE", 0) == 0 && op.size() == 8) {
        // SETNODEx, where x is A|B|C
        char destChar = op[7];
        if (destChar!='A' && destChar!='B' && destChar!='C')
            throw std::runtime_error("ASTAssemblerEngine::executeInstruction: Bad SETNODE dest in “" + instr + "”");

        // args == "FieldName, R?"
        auto comma = args.find(',');
        if (comma == std::string::npos)
            throw std::runtime_error("ASTAssemblerEngine::executeInstruction: Bad SETNODE syntax: " + instr);

        std::string field = args.substr(0, comma);
        std::string srcReg = args.substr(comma + 1);
        trim(field); trim(srcReg);

        if (srcReg.size() != 2 || srcReg[0] != 'R')
            throw std::runtime_error("ASTAssemblerEngine::executeInstruction: Bad SETNODE source: " + instr);

        Register dest = parseReg(destChar);
        Register src  = parseReg(srcReg[1]);

        comp_.setNode(dest, field, src);
    } 
    else if (op == "SEED") {
        // Optional arg: "COPY" or "ADOPT" (defaults to ADOPT).
        std::string mode = args; trim(mode);
        bool adopt = true;
        if (!mode.empty()) {
            auto low = mode; for (auto& c : low) c = (char)std::tolower((unsigned char)c);
            if (low == "copy")  adopt = false;
            if (low == "adopt") adopt = true;
        }
        comp_.seedFromSupplier(adopt);
        return;
    }    
    else if (op.rfind("ANCHOR", 0) == 0 && op.size() == 7) {
        char dest = op[6];
        Register r;
        switch (dest) {
            case 'A': r = Register::RA; break;
            case 'B': r = Register::RB; break;
            case 'C': r = Register::RC; break;
            default:
                throw std::runtime_error("ASTAssemblerEngine::executeInstruction: Bad ANCHOR reg in “" + instr + "”");
        }
        std::string mode = args; trim(mode); // optional "COPY" or "ADOPT"
        bool adopt = true;
        if (!mode.empty()) {
            auto m = mode; for (auto& c : m) c = (char)std::tolower((unsigned char)c);
            if (m == "copy")  adopt = false;
            if (m == "adopt") adopt = true;
        }
        comp_.attachSeed(r, adopt);
    } else {
        throw std::runtime_error("ASTAssemblerEngine::executeInstruction: Unknown opcode: " + op);
    }
}

// trim whitespace in-place
void ASTAssemblerEngine::trim(std::string& s) {
    auto notSpace = [](int ch){ return !std::isspace(ch); };
    // ltrim
    s.erase(s.begin(), std::find_if(s.begin(), s.end(), notSpace));
    // rtrim
    s.erase(std::find_if(s.rbegin(), s.rend(), notSpace).base(),
            s.end());
}

bool ASTAssemblerEngine::isQuoted(const std::string& s) {
    return s.size() >= 2 &&
           ((s.front()=='"' && s.back()=='"') ||
            (s.front()=='\'' && s.back()=='\''));
}

std::string ASTAssemblerEngine::stripQuotes(const std::string& s) {
    if (!isQuoted(s)) return s;
    return s.substr(1, s.size()-2);
}

std::string ASTAssemblerEngine::resolveSetValue(const std::string& rawValue) const {
    // Quoted values are taken literally (no placeholder resolution)
    if (isQuoted(rawValue)) {
        return stripQuotes(rawValue);
    }

    // Unquoted placeholders
    if (rawValue == "#") {
        if (hashResolver_) {
            if (auto v = hashResolver_(); v) return *v;
        }
        if (hashStatic_) return *hashStatic_;
        throw std::runtime_error("ASTAssemblerEngine::executeInstruction: Placeholder `#` is unset");
    }
    if (rawValue == "$") {
        if (dollarResolver_) {
            if (auto v = dollarResolver_(); v) return *v;
        }
        if (dollarStatic_) return *dollarStatic_;
        throw std::runtime_error("ASTAssemblerEngine::executeInstruction: Placeholder `$` is unset");
    }

    // Bare value as-is
    return rawValue;
}

} // namespace buchar::ast