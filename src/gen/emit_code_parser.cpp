// =============================================
// File: src\core\cppgen\emit_code_parser.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/gen/emit_code_parser.hpp>

#include "embedded_templates.hpp"
#include <bucle/gen/gen_common.hpp>
#include <bucle/gen/tpl_render.hpp>

#include <filesystem>
#include <fstream>
#include <sstream>
#include <stdexcept>
#include <unordered_set>
#include <vector>
#include <cctype>

#include <bucle/compiler/frontend/lexer/lexer_engine.hpp>
#include <bucle/compiler/frontend/lexer/lexer_config.hpp>
#include <bucle/compiler/frontend/ast/ast_computer.hpp>
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/ast_assembler_ir.hpp>
#include <bucle/compiler/frontend/ast/ast_assembler_exec.hpp>

namespace fs = std::filesystem;

namespace bucle::cppgen {

static void ensure_parent_dir_or_throw(const std::string& file) {
    fs::path p(file);
    std::error_code ec;
    fs::create_directories(p.parent_path(), ec);
    if (ec) throw std::runtime_error("Failed to create directory: " + p.parent_path().string() + " (" + ec.message() + ")");
}

// ========== Core scaffold writer (driven by ruleNames) ==========
static void write_scaffold_from_names(const std::vector<std::string>& ruleNamesIn,
                                      const CodeParserGenOptions& opt)
{
    const std::string ns  = opt.targetNamespace.empty() ? "bucle::langs::bucle::parser" : opt.targetNamespace;
    const std::string cls = opt.className.empty() ? "GeneratedParser" : opt.className;

    // Deduplicate & preserve order
    std::vector<std::string> ruleNames;
    ruleNames.reserve(ruleNamesIn.size());
    std::unordered_set<std::string> seen;
    for (const auto& r : ruleNamesIn) {
        if (r.empty()) continue;
        if (seen.insert(r).second) ruleNames.push_back(r);
    }

    const std::string startRuleName = ruleNames.empty() ? "start" : ruleNames.front();
    const std::string startSan = ::bucle::gen::sanitize_ident(startRuleName);

    // Header --------------------------------------------------------------
    ensure_parent_dir_or_throw(opt.parserHeaderPath);

    std::ofstream h(opt.parserHeaderPath, std::ios::binary);
    if (!h) throw std::runtime_error("Cannot open for write: " + opt.parserHeaderPath);

    const std::string guard = [&]{
        std::string g = cls;
        for (auto& c : g) c = (char)std::toupper((unsigned char)c);
        return "BUCLE_GENERATED_" + g + "_HPP";
    }();

    h << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER_GENERATED,
          {{"FILE_PATH", opt.parserHeaderPath}, {"ACRONYM", opt.acronym}});

    h << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_OPEN, {{"GUARD", guard}});

    // Include generated tokens. If the caller didn't supply a path, use the
    // standard public include for Buchar tokens.
    if (!opt.tokensHeaderPath.empty()) {
        h << "#include <" << ::bucle::gen::to_public_include_path(opt.tokensHeaderPath) << ">\n";
    } else {
        h << "#include <bucle/langs/buchar/lexer/tokens.hpp>\n";
    }
    h << "#include <memory>\n"
        "#include <string>\n"
        "#include <optional>\n"
        "#include <vector>\n"
        "#include <limits>\n"
        "#include <bucle/compiler/frontend/lexer/lexer_engine.hpp>\n"
        "#include <bucle/compiler/frontend/ast/ast_kernel.hpp>\n"
        "#include <bucle/compiler/frontend/ast/ast_computer.hpp>\n"
        "#include <bucle/compiler/frontend/ast/ast_assembler_ir.hpp>\n"
        "#include <bucle/compiler/frontend/ast/ast_assembler_exec.hpp>\n\n";

    h << ::bucle::gen::ns_open(ns) << "\n\n";

    h << "class " << cls << " {\n"
        "public:\n"
        "  " << cls << "();\n"
        "  ~" << cls << "() = default;\n\n"
        "  // Supply/reset a LexerSpec before parsing (call once per session or as needed)\n"
        "  void resetSpec(const ::bucle::lex::LexerSpec& spec);\n\n"
        "  // Parse from file; returns true on success; root() then holds the AST.\n"
        "  bool parseFile(const std::string& path);\n\n"
        "  const ::bucle::ast::BaseASTNode* root() const noexcept { return root_.get(); }\n"
        "  std::unique_ptr<::bucle::ast::BaseASTNode>& rootHandle() noexcept { return root_; }\n"
        "  void setAstLanguageKey(const std::string& langKey){ vm_.setLanguageKey(langKey); }\n\n"
        "private:\n"
        "  // --- Core state ---\n"
        "  ::bucle::lex::LexerEngine L_;\n"
        "  ::bucle::ast::ASTComputer  vm_;\n"
        "  std::unique_ptr<::bucle::ast::BaseASTNode> root_;\n\n"
        "  // --- Token helpers ---\n"
        "  ::bucle::lex::Token peek() const { return L_.current(); }\n"
        "  ::bucle::lex::Token consume();\n"
        "  bool match(::bucle::lex::TokenId id);\n"
        "  std::optional<std::string> currentIdentifier() const;\n"
        "  std::optional<std::string> currentLexeme() const;\n\n"
        "  // --- Placeholder-aware terminal matcher (IDENT/NUMBER placeholders)\n"
        "  bool termMatches(int grammarTermId) const;\n\n"
        "  // --- IR execution helper (wraps assembler::executeIR)\n"
        "  bool executeProgram(const ::bucle::ast::assembler::Instr* code, int count);\n\n"
        "  // --- Error plumbing (mirrors dynamic CodeParser)\n"
        "  struct PendingError {\n"
        "    bool has = false;\n"
        "    ::bucle::lex::SourceLocation loc{};\n"
        "    int  width = 1;                 // NEW: caret width (>=1)\n"
        "    int  ruleDepth = std::numeric_limits<int>::max(); // NEW: prefer OUTER rule on tie (smaller depth)\n"
        "    ::bucle::lex::TokenId gotId = ::bucle::lex::TK_INVALID;\n"
        "    std::string            gotLexeme;\n"
        "    std::string            expected;\n"
        "    std::string            atRule;\n"
        "  } pendingErr_;\n\n"
        "  std::vector<std::string> ruleStack_;\n"
        "  struct RuleScope {\n"
        "    " << cls << "* self; bool active{true};\n"
        "    RuleScope(" << cls << "* s, const char* name) : self(s) { if (self && name) self->ruleStack_.emplace_back(name); }\n"
        "    ~RuleScope(){ if (active && self && !self->ruleStack_.empty()) self->ruleStack_.pop_back(); }\n"
        "    RuleScope(const RuleScope&) = delete; RuleScope& operator=(const RuleScope&) = delete;\n"
        "  };\n\n"
        "  // farthest comparator (loc + tie-break by outer rule)\n"
        "  bool fartherThanBest(const ::bucle::lex::SourceLocation& loc, int curDepth) const;\n"
        "  void rememberMismatch(int termId, const char* expected, const char* ruleName);\n"
        "  void reportFailure();\n\n"
        "  // --- One function per grammar rule (generated in rule TUs) ---\n";

    for (const auto& rn : ruleNames) {
        h << "  int parse_" << ::bucle::gen::sanitize_ident(rn) << "();\n";
    }

    h << "};\n\n" << ::bucle::gen::ns_close(ns) << "\n\n";
    h << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_CLOSE, {{"GUARD", guard}});

    h.close();

    // Source --------------------------------------------------------------
    ensure_parent_dir_or_throw(opt.parserSourcePath);
    std::ofstream c(opt.parserSourcePath, std::ios::binary);
    if (!c) throw std::runtime_error("Cannot open for write: " + opt.parserSourcePath);

    c << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER_GENERATED,
          {{"FILE_PATH", opt.parserSourcePath}, {"ACRONYM", opt.acronym}});

    c << "#include <" << ::bucle::gen::to_public_include_path(opt.parserHeaderPath) << ">\n"
        "#include <bucle/compiler/frontend/lexer/lexer_config.hpp>\n"
        "#include <bucle/compiler/frontend/syntax/syntax_kernel.hpp>   // for TK_IDENT_PLACEHOLDER, TK_NUM_PLACEHOLDER\n"
        "#include <iostream>\n\n";

    c << ::bucle::gen::ns_open(ns) << "\n\n";

    // Reuse dynamic parser's expectation pretty-printer\n"
    c << "static std::string describeExpected(::bucle::lex::TokenId id, const char* pretty) {\n"
        "  using namespace ::bucle;\n"
        "  if (pretty && *pretty) return std::string(pretty);\n"
        "  if (id == syntax::TK_IDENT_PLACEHOLDER || id == lex::TK_IDENTIFIER) return std::string(\"<identifier>\");\n"
        "  if (id == syntax::TK_NUM_PLACEHOLDER   || id == lex::TK_NUMBER)     return std::string(\"<number>\");\n"
        "  if (id == syntax::TK_STRING_PLACEHOLDER || id == lex::TK_STRING)    return std::string(\"<string>\");\n"
        "  return std::string(\"token#\") + std::to_string(id);\n"
        "}\n\n";

    c << cls << "::" << cls << "()\n"
        "  : L_(::bucle::lex::LexerSpec{})\n"
        "{\n"
        "  vm_.setDefaultCreateTokenMode(::bucle::ast::TokenSeedMode::CopyLocOnly);\n"
        "  vm_.bindTokenSupplier([this]() { return this->peek(); });\n"
        "}\n\n";

    c << "// Treat grammar placeholders as equivalent to lexer builtins (same as CodeParser).\n"
        "static inline bool idsEquivalent(::bucle::lex::TokenId grammarId,\n"
        "                                 ::bucle::lex::TokenId codeId) {\n"
        "  using namespace ::bucle;\n"
        "  if (grammarId == codeId) return true;\n"
        "  // Placeholder <-> builtin compatibility\n"
        "  if (grammarId == syntax::TK_IDENT_PLACEHOLDER && codeId == lex::TK_IDENTIFIER) return true;\n"
        "  if (grammarId == syntax::TK_NUM_PLACEHOLDER   && codeId == lex::TK_NUMBER)     return true;\n"
        "  if (grammarId == syntax::TK_STRING_PLACEHOLDER && codeId == lex::TK_STRING)    return true;\n"
        "  return false;\n"
        "}\n\n";

    c << "void " << cls << "::resetSpec(const ::bucle::lex::LexerSpec& spec) {\n"
        "  L_.resetSpec(spec);\n"
        "}\n\n";

    c << "bool " << cls << "::fartherThanBest(const ::bucle::lex::SourceLocation& loc, int curDepth) const {\n"
        "  if (!pendingErr_.has) return true;\n"
        "  const auto& a = pendingErr_.loc;\n"
        "  // Primary ordering: fileId, then unitId (include instance), then line, then column\n"
        "  if (loc.fileId != a.fileId)   return loc.fileId   > a.fileId;\n"
        "  if (loc.unitId != a.unitId)   return loc.unitId   > a.unitId;\n"
        "  if (loc.line   != a.line)     return loc.line     > a.line;\n"
        "  if (loc.column != a.column)   return loc.column   > a.column;\n"
        "  // Tie: prefer OUTER rule → smaller depth wins\n"
        "  return curDepth < pendingErr_.ruleDepth;\n"
        "}\n\n";

    c << "void " << cls << "::rememberMismatch(int termId, const char* expected, const char* ruleName) {\n"
        "  const auto t = this->peek();\n"
        "  const int depth = static_cast<int>(ruleStack_.size());\n"
        "  if (!fartherThanBest(t.loc, depth)) return;\n"
        "  pendingErr_.has       = true;\n"
        "  pendingErr_.loc       = t.loc;\n"
        "  pendingErr_.width     = std::max(1, (int)t.lexeme.size());\n"
        "  pendingErr_.ruleDepth = depth;\n"
        "  pendingErr_.gotId     = t.id;\n"
        "  pendingErr_.gotLexeme = t.lexeme;\n"
        "  pendingErr_.expected  = describeExpected(static_cast<::bucle::lex::TokenId>(termId), expected);\n"
        "  pendingErr_.atRule    = ruleName ? ruleName : std::string();\n"
        "}\n\n";

    c << "::bucle::lex::Token " << cls << "::consume() {\n"
        "  L_.nextSymbol();\n"
        "  return L_.current();\n"
        "}\n\n";

    c << "bool " << cls << "::match(::bucle::lex::TokenId id) {\n"
        "  // Use the same equivalence as the dynamic parser so placeholders work.\n"
        "  if (idsEquivalent(id, peek().id)) {\n"
        "    consume();\n"
        "    return true;\n"
        "  }\n"
        "  return false;\n"
        "}\n\n";

    c << "std::optional<std::string> " << cls << "::currentIdentifier() const {\n"
        "  const auto& t = L_.current();\n"
        "  using ::bucle::lex::TokenKind;\n"
        "  if (t.kind == TokenKind::Identifier || t.id == ::bucle::lex::TK_IDENTIFIER) return t.lexeme;\n"
        "  return std::nullopt;\n"
        "}\n\n";

    c << "std::optional<std::string> " << cls << "::currentLexeme() const {\n"
        "  const auto& t = L_.current();\n"
        "  return t.lexeme;\n"
        "}\n\n";

    c << "bool " << cls << "::termMatches(int grammarTermId) const {\n"
        "  using namespace ::bucle;\n"
        "  const auto t = this->peek();\n"
        "  // Exact id match\n"
        "  if (t.id == static_cast<lex::TokenId>(grammarTermId)) return true;\n"
        "  // Placeholder ↔ built-in compatibility (parity with CodeParser::idsEquivalent)\n"
        "  if (grammarTermId == syntax::TK_IDENT_PLACEHOLDER &&\n"
        "      (t.id == lex::TK_IDENTIFIER || t.kind == lex::TokenKind::Identifier)) return true;\n"
        "  if (grammarTermId == syntax::TK_NUM_PLACEHOLDER &&\n"
        "      t.id == lex::TK_NUMBER) return true;\n"
        "  if (grammarTermId == syntax::TK_STRING_PLACEHOLDER &&\n"
        "      (t.id == lex::TK_STRING || t.kind == lex::TokenKind::String)) return true;\n"
        "  // Treat generated EOF token (if any) as equivalent to lex::TK_EOF.\n"
        "  // If your generator emits an explicit EOF token id, add its value here:\n"
        "  //   if (grammarTermId == <your_generated_TOK_EOF> && t.id == lex::TK_EOF) return true;\n"
        "  // Also allow direct ask for built-in EOF:\n"
        "  if (grammarTermId == static_cast<int>(lex::TK_EOF) && t.id == lex::TK_EOF) return true;\n"
        "  return false;\n"
        "}\n\n";

    c << "bool " << cls << "::executeProgram(const ::bucle::ast::assembler::Instr* code, int count) {\n"
        "  if (!code || count <= 0) return true;\n"
        "  ::bucle::ast::assembler::Program P;\n"
        "  P.reserve(static_cast<std::size_t>(count));\n"
        "  for (int i=0;i<count;i++) P.push_back(code[i]);\n"
        "  ::bucle::ast::assembler::ExecOptions opt;\n"
        "  // $ should yield an identifier when present; otherwise fall back to the current token's lexeme\n"
        "  // so IR using $ for operators or number-like tokens still works.\n"
        "  opt.dollarResolver = [this]() -> std::optional<std::string> {\n"
        "    auto id = this->currentIdentifier();\n"
        "    if (id && !id->empty()) return id;\n"
        "    auto lx = this->currentLexeme();\n"
        "    if (lx && !lx->empty()) return lx;\n"
        "    return std::nullopt;\n"
        "  };\n"
        "  // # stays as the plain lexeme\n"
        "  opt.hashResolver   = [this]() { return this->currentLexeme(); };\n"
        "  opt.atResolver     = [this]() { return this->currentLexeme(); };\n"
        "  ::bucle::ast::assembler::ExecError er;\n"
        "  if (!::bucle::ast::assembler::executeIR(P, vm_, opt, &er)) {\n"
        "    const auto t = this->peek();\n"
        "    // Wire into pendingErr_ so reportFailure() has location info even for action failures.\n"
        "    if (fartherThanBest(t.loc, static_cast<int>(ruleStack_.size()))) {\n"
        "      pendingErr_.has       = true;\n"
        "      pendingErr_.loc       = t.loc;\n"
        "      pendingErr_.width     = std::max(1, static_cast<int>(t.lexeme.size()));\n"
        "      pendingErr_.gotId     = t.id;\n"
        "      pendingErr_.gotLexeme = t.lexeme;\n"
        "      pendingErr_.expected  = \"<grammar action>\";\n"
        "      pendingErr_.atRule    = ruleStack_.empty() ? std::string() : ruleStack_.back();\n"
        "      pendingErr_.ruleDepth = static_cast<int>(ruleStack_.size());\n"
        "    }\n"
        "    // Position-aware diagnostic via the lexer's caret reporter.\n"
        "    L_.reportErrorAt(pendingErr_.loc, pendingErr_.width,\n"
        "        std::string(\"Grammar action failed: \") + er.message, 4, false, std::cerr);\n"
        "    if (!ruleStack_.empty())\n"
        "      std::cerr << \"  while matching rule: \" << ruleStack_.back() << \"\\n\";\n"
        "    return false;\n"
        "  }\n"
        "  return true;\n"
        "}\n\n";

    c << "bool " << cls << "::parseFile(const std::string& path) {\n"
        "  root_.reset(); vm_.clear(); pendingErr_ = PendingError{};\n"
        "  if (!L_.setFileName(path)) { std::cerr << \"Cannot open: \" << path << \"\\n\"; return false; }\n"
        "  consume(); // prime\n"
        "  int r = 0;\n"
        "  try {\n"
        "    r = this->parse_" << startSan << "();\n"
        "  } catch (const std::exception& ex) {\n"
        "    // An ASTComputer or other internal exception during parsing.\n"
        "    // pendingErr_ holds the deepest terminal mismatch seen so far,\n"
        "    // which is typically the real syntax error that triggered the cascade.\n"
        "    const std::string msg = pendingErr_.has\n"
        "        ? (std::string(\"Syntax error (unexpected '\") + pendingErr_.gotLexeme +\n"
        "           \"' while matching \" + pendingErr_.atRule + \")\")\n"
        "        : (std::string(\"Parse error: \") + ex.what());\n"
        "    if (pendingErr_.has)\n"
        "      L_.reportErrorAt(pendingErr_.loc, pendingErr_.width, msg, 4, false, std::cerr);\n"
        "    else\n"
        "      L_.reportCurrentError(msg, 4, false, std::cerr);\n"
        "    return false;\n"
        "  }\n"
        "  if (r == 1 && L_.current().id != ::bucle::lex::TK_EOF) {\n"
        "    if (!pendingErr_.has) {\n"
        "      pendingErr_.has = true; pendingErr_.loc = L_.current().loc;\n"
        "      pendingErr_.width = std::max(1, (int)L_.current().lexeme.size());\n"
        "      pendingErr_.gotId = L_.current().id; pendingErr_.gotLexeme = L_.current().lexeme;\n"
        "      pendingErr_.expected = \"<end of file>\";\n"
        "      pendingErr_.atRule.clear(); pendingErr_.ruleDepth = 0;\n"
        "    }\n"
        "    r = 0;\n"
        "  }\n"
        "  if (r != 1) { reportFailure(); return false; }\n"
        "  vm_.pop(::bucle::ast::Register::RA);\n"
        "  auto taken = vm_.take(::bucle::ast::Register::RA);\n"
        "  if (!taken) return false;\n"
        "  root_ = std::move(taken);\n"
        "  return true;\n"
        "}\n\n";

    c << "void " << cls << "::reportFailure() {\n"
        "  if (!pendingErr_.has) {\n"
        "    L_.reportCurrentError(\"Program has a syntax error.\", 4, false, std::cerr);\n"
        "    return;\n"
        "  }\n"
        "  const bool gotEOF = (pendingErr_.gotId == ::bucle::lex::TK_EOF);\n"
        "  std::string got = gotEOF ? std::string(\"<end of file>\")\n"
        "                            : (pendingErr_.gotLexeme.empty()\n"
        "                               ? (std::string(\"token#\") + std::to_string(pendingErr_.gotId))\n"
        "                               : (std::string(\"'\") + pendingErr_.gotLexeme + \"'\"));\n"
        "  std::string msg = std::string(\"Unexpected token. Expected \") + pendingErr_.expected + \", got \" + got + \".\";\n"
        "  if (!pendingErr_.atRule.empty()) msg += std::string(\" While matching rule: \") + pendingErr_.atRule + \".\";\n"
        "  L_.reportErrorAt(pendingErr_.loc, std::max(1, pendingErr_.width), msg, 4, false, std::cerr);\n"
        "  std::cerr << \"  got token: id=\" << pendingErr_.gotId;\n"
        "  if (!pendingErr_.gotLexeme.empty()) std::cerr << \", lexeme='\" << pendingErr_.gotLexeme << \"'\";\n"
        "  std::cerr << \"\\n\";\n"
        "}\n\n";

    c << ::bucle::gen::ns_close(ns) << "\n";
    c.close();
}

// ========== Old API (best-effort from TRule chain) ==========

static std::vector<std::string> collect_rule_names_filtered(
    const std::shared_ptr<bucle::syntax::TRule>& startRule)
{
    using bucle::syntax::TRule;

    std::vector<std::string> names;
    std::unordered_set<std::string> seenNames;
    std::unordered_set<const TRule*> seenPtrs;

    for (auto r = startRule; r; r = r->nextRule) {
        if (!seenPtrs.insert(r.get()).second) break;  // pointer cycle guard
        if (!r->inputNode) continue;                  // skip forward/undefined rules
        const std::string& nm = r->ruleName;
        if (!nm.empty() && seenNames.insert(nm).second) {
            names.push_back(nm);
        }
    }
    return names;
}

void emit_code_parser_scaffold(const std::shared_ptr<bucle::syntax::TRule>& startRule,
                               const bucle::syntax::TerminalCatalog& /*catalog*/,
                               const CodeParserGenOptions& opt)
{
    if (!startRule) throw std::runtime_error("emit_code_parser_scaffold: startRule is null");
    auto ruleNames = collect_rule_names_filtered(startRule);
    write_scaffold_from_names(ruleNames, opt);
}

void emit_code_parser_scaffold(const std::vector<std::string>& ruleNames,
                               const CodeParserGenOptions&     opt)
{
    write_scaffold_from_names(ruleNames, opt);
}

} // namespace bucle::cppgen
