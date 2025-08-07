// ast_assembler_engine.cpp

#include "ast_assembler_engine.hpp"
#include <algorithm>
#include <cctype>
#include <stdexcept>

ASTAssemblerEngine::ASTAssemblerEngine(ASTComputer& computer)
  : comp_(computer)
{}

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
        Register r = (op=="SETA" ? Register::RA : op=="SETB" ? Register::RB : Register::RC);
        comp_.setField(r, field, value);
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
    else {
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
