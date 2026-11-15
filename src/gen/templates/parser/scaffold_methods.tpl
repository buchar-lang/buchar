static std::string describeExpected(::bucle::lex::TokenId id, const char* pretty) {
  using namespace ::bucle;
  if (pretty && *pretty) return std::string(pretty);
  if (id == syntax::TK_IDENT_PLACEHOLDER || id == lex::TK_IDENTIFIER) return std::string("<identifier>");
  if (id == syntax::TK_NUM_PLACEHOLDER   || id == lex::TK_NUMBER)     return std::string("<number>");
  if (id == syntax::TK_STRING_PLACEHOLDER || id == lex::TK_STRING)    return std::string("<string>");
  if (id == syntax::TK_CHAR_PLACEHOLDER   || id == lex::TK_CHARLIT)   return std::string("<char>");
  return std::string("token#") + std::to_string(id);
}

{{CLASS}}::{{CLASS}}()
  : L_(::bucle::lex::LexerSpec{})
{
  vm_.setDefaultCreateTokenMode(::bucle::ast::TokenSeedMode::CopyLocOnly);
  vm_.bindTokenSupplier([this]() { return this->peek(); });
}

// Treat grammar placeholders as equivalent to lexer builtins (same as CodeParser).
static inline bool idsEquivalent(::bucle::lex::TokenId grammarId,
                                 ::bucle::lex::TokenId codeId) {
  using namespace ::bucle;
  if (grammarId == codeId) return true;
  // Placeholder <-> builtin compatibility
  if (grammarId == syntax::TK_IDENT_PLACEHOLDER && codeId == lex::TK_IDENTIFIER) return true;
  if (grammarId == syntax::TK_NUM_PLACEHOLDER   && codeId == lex::TK_NUMBER)     return true;
  if (grammarId == syntax::TK_STRING_PLACEHOLDER && codeId == lex::TK_STRING)    return true;
  if (grammarId == syntax::TK_CHAR_PLACEHOLDER   && codeId == lex::TK_CHARLIT)   return true;
  return false;
}

void {{CLASS}}::resetSpec(const ::bucle::lex::LexerSpec& spec) {
  L_.resetSpec(spec);
}

bool {{CLASS}}::fartherThanBest(const ::bucle::lex::SourceLocation& loc, int curDepth) const {
  // SYNERR-2: a sticky (committed-cut) error is the real, localized diagnostic —
  // never let a later farther-failure overwrite it.
  if (pendingErr_.sticky) return false;
  if (!pendingErr_.has) return true;
  const auto& a = pendingErr_.loc;
  // Primary ordering: fileId, then unitId (include instance), then line, then column
  if (loc.fileId != a.fileId)   return loc.fileId   > a.fileId;
  if (loc.unitId != a.unitId)   return loc.unitId   > a.unitId;
  if (loc.line   != a.line)     return loc.line     > a.line;
  if (loc.column != a.column)   return loc.column   > a.column;
  // Tie: prefer OUTER rule -> smaller depth wins
  return curDepth < pendingErr_.ruleDepth;
}

// SYNERR-6: the diagnostic for a keyword where the grammar wanted a name. The
// dynamic CodeParser renders the identical text.
static std::string keywordAsNameMessage(const std::string& lexeme) {
  return std::string("'") + lexeme + "' is a keyword and cannot be used as a name.";
}

static bool sameLocation(const ::bucle::lex::SourceLocation& a,
                         const ::bucle::lex::SourceLocation& b) {
  return a.fileId == b.fileId && a.unitId == b.unitId &&
         a.line == b.line && a.column == b.column;
}

// SYNERR-6: accumulate what the grammar wanted at a keyword token. Called on
// every terminal mismatch and for every FIRST token of a predict fork that
// matched no branch. The keyword sits where a name belongs when an identifier
// was wanted and nothing else word-like was: a wanted literal means a value
// could start here, a wanted keyword that a statement, expression or type could.
// SYNERR-8: a wanted keyword a name follows (`ref` in `'ref' <ident>`) says neither.
void {{CLASS}}::noteKeywordAsName(int termId, bool leadsName) {
  using namespace ::bucle;
  const auto t = this->peek();
  if (t.kind != lex::TokenKind::Keyword) return;
  if (!kwNameHas_ || !sameLocation(kwNameLoc_, t.loc)) {
    kwNameHas_   = true;
    kwNameLoc_   = t.loc;
    kwWantName_  = false;
    kwWantOther_ = false;
  }
  const auto id = static_cast<lex::TokenId>(termId);
  if (idsEquivalent(id, lex::TK_IDENTIFIER)) {
    kwWantName_ = true;
  } else if (idsEquivalent(id, lex::TK_NUMBER) ||
             idsEquivalent(id, lex::TK_STRING) ||
             idsEquivalent(id, lex::TK_CHARLIT) ||
             (L_.isKeywordId(id) && !leadsName)) {
    kwWantOther_ = true;
  }
}

// SYNERR-6: an optional element resolved to empty at this token: the
// alternatives it passed over no longer describe what may stand here. SYNERR-8:
// where they wanted a name and nothing else word-like, a name still could stand
// here (`def f(record: int)`, whose parameter list may be empty); where a value
// or construct could also start (`P( end`), the name went with it.
void {{CLASS}}::forgetKeywordWants() {
  if (!kwNameHas_ || !sameLocation(kwNameLoc_, this->peek().loc)) return;
  if (kwWantOther_) kwWantName_ = false;
  kwWantOther_ = false;
}

// SYNERR-6: the pending error sits on a keyword where only a name was wanted.
bool {{CLASS}}::pendingIsKeywordAsName() const {
  return pendingErr_.has && kwNameHas_ && kwWantName_ && !kwWantOther_ &&
         !pendingErr_.gotLexeme.empty() && sameLocation(pendingErr_.loc, kwNameLoc_);
}

void {{CLASS}}::rememberMismatch(int termId, const char* expected, const char* ruleName,
                                 bool leadsName) {
  this->noteKeywordAsName(termId, leadsName);
  const auto t = this->peek();
  const int depth = static_cast<int>(ruleStack_.size());
  if (!fartherThanBest(t.loc, depth)) return;
  pendingErr_.has       = true;
  pendingErr_.loc       = t.loc;
  pendingErr_.width     = std::max(1, (int)t.lexeme.size());
  pendingErr_.ruleDepth = depth;
  pendingErr_.gotId     = t.id;
  pendingErr_.gotLexeme = t.lexeme;
  pendingErr_.expected  = describeExpected(static_cast<::bucle::lex::TokenId>(termId), expected);
  pendingErr_.atRule    = ruleName ? ruleName : std::string();
}

// SYNERR-2: after a `cut`, the rule is committed — a subsequent mismatch is a
// real syntax error, not a reason to backtrack. Pin it at the current token and
// mark it sticky so the farthest-failure heuristic can never relocate it.
void {{CLASS}}::pinMismatch(int termId, const char* expected, const char* ruleName) {
  const auto t = this->peek();
  pendingErr_.has       = true;
  pendingErr_.sticky    = true;
  pendingErr_.loc       = t.loc;
  pendingErr_.width     = std::max(1, (int)t.lexeme.size());
  pendingErr_.ruleDepth = static_cast<int>(ruleStack_.size());
  pendingErr_.gotId     = t.id;
  pendingErr_.gotLexeme = t.lexeme;
  pendingErr_.expected  = describeExpected(static_cast<::bucle::lex::TokenId>(termId), expected);
  pendingErr_.atRule    = ruleName ? ruleName : std::string();
}

// SYNERR-4: a predictive fork found no alternative whose FIRST set contains the
// lookahead. Record a localized "expected one of { … }" at the current token (the
// spelling list is precomputed identically by the dynamic CodeParser). `sticky`
// (committed fork) pins it; otherwise it only wins if it is the farthest failure.
void {{CLASS}}::recordExpectedOneOf(const char* oneOf, const char* ruleName, bool sticky) {
  const auto t = this->peek();
  const int depth = static_cast<int>(ruleStack_.size());
  if (!sticky && !fartherThanBest(t.loc, depth)) return;
  pendingErr_.has       = true;
  pendingErr_.sticky    = sticky;
  pendingErr_.loc       = t.loc;
  pendingErr_.width     = std::max(1, (int)t.lexeme.size());
  pendingErr_.ruleDepth = depth;
  pendingErr_.gotId     = t.id;
  pendingErr_.gotLexeme = t.lexeme;
  pendingErr_.expected  = std::string("one of { ") + (oneOf ? oneOf : "") + " }";
  pendingErr_.atRule    = ruleName ? ruleName : std::string();
}

::bucle::lex::Token {{CLASS}}::consume() {
  L_.nextSymbol();
  return L_.current();
}

bool {{CLASS}}::match(::bucle::lex::TokenId id) {
  // Use the same equivalence as the dynamic parser so placeholders work.
  if (idsEquivalent(id, peek().id)) {
    consume();
    return true;
  }
  return false;
}

std::optional<std::string> {{CLASS}}::currentIdentifier() const {
  const auto& t = L_.current();
  using ::bucle::lex::TokenKind;
  if (t.kind == TokenKind::Identifier || t.id == ::bucle::lex::TK_IDENTIFIER) return t.lexeme;
  return std::nullopt;
}

std::optional<std::string> {{CLASS}}::currentLexeme() const {
  const auto& t = L_.current();
  return t.lexeme;
}

bool {{CLASS}}::termMatches(int grammarTermId) const {
  using namespace ::bucle;
  const auto t = this->peek();
  // Exact id match
  if (t.id == static_cast<lex::TokenId>(grammarTermId)) return true;
  // Placeholder <-> built-in compatibility (parity with CodeParser::idsEquivalent)
  if (grammarTermId == syntax::TK_IDENT_PLACEHOLDER &&
      (t.id == lex::TK_IDENTIFIER || t.kind == lex::TokenKind::Identifier)) return true;
  if (grammarTermId == syntax::TK_NUM_PLACEHOLDER &&
      t.id == lex::TK_NUMBER) return true;
  if (grammarTermId == syntax::TK_STRING_PLACEHOLDER &&
      (t.id == lex::TK_STRING || t.kind == lex::TokenKind::String)) return true;
  if (grammarTermId == syntax::TK_CHAR_PLACEHOLDER &&
      (t.id == lex::TK_CHARLIT || t.kind == lex::TokenKind::CharLiteral)) return true;
  // Treat generated EOF token (if any) as equivalent to lex::TK_EOF.
  // If your generator emits an explicit EOF token id, add its value here:
  //   if (grammarTermId == <your_generated_TOK_EOF> && t.id == lex::TK_EOF) return true;
  // Also allow direct ask for built-in EOF:
  if (grammarTermId == static_cast<int>(lex::TK_EOF) && t.id == lex::TK_EOF) return true;
  return false;
}

bool {{CLASS}}::runSnippet(const ::bucle::syntax::SnippetSite& site,
                           const ::bucle::ast::assembler::Instr* code, int count) {
  if (snippetObserver_) snippetObserver_(site);
  return !code || this->executeProgram(code, count);
}

bool {{CLASS}}::executeProgram(const ::bucle::ast::assembler::Instr* code, int count) {
  if (!code || count <= 0) return true;
  ::bucle::ast::assembler::Program P;
  P.reserve(static_cast<std::size_t>(count));
  for (int i=0;i<count;i++) P.push_back(code[i]);
  ::bucle::ast::assembler::ExecOptions opt;
  // $ should yield an identifier when present; otherwise fall back to the current token's lexeme
  // so IR using $ for operators or number-like tokens still works.
  opt.dollarResolver = [this]() -> std::optional<std::string> {
    auto id = this->currentIdentifier();
    if (id && !id->empty()) return id;
    auto lx = this->currentLexeme();
    if (lx && !lx->empty()) return lx;
    return std::nullopt;
  };
  // # stays as the plain lexeme
  opt.hashResolver   = [this]() { return this->currentLexeme(); };
  opt.atResolver     = [this]() { return this->currentLexeme(); };
  opt.ampResolver    = [this]() { return this->currentLexeme(); };
  ::bucle::ast::assembler::ExecError er;
  if (!::bucle::ast::assembler::executeIR(P, vm_, opt, &er)) {
    const auto t = this->peek();
    // Wire into pendingErr_ so reportFailure() has location info even for action failures.
    if (fartherThanBest(t.loc, static_cast<int>(ruleStack_.size()))) {
      pendingErr_.has       = true;
      pendingErr_.loc       = t.loc;
      pendingErr_.width     = std::max(1, static_cast<int>(t.lexeme.size()));
      pendingErr_.gotId     = t.id;
      pendingErr_.gotLexeme = t.lexeme;
      pendingErr_.expected  = "<grammar action>";
      pendingErr_.atRule    = ruleStack_.empty() ? std::string() : ruleStack_.back();
      pendingErr_.ruleDepth = static_cast<int>(ruleStack_.size());
    }
    // Position-aware diagnostic via the lexer's caret reporter.
    L_.reportErrorAt(pendingErr_.loc, pendingErr_.width,
        std::string("Grammar action failed: ") + er.message, 4, false, std::cerr);
    if (!ruleStack_.empty())
      std::cerr << "  while matching rule: " << ruleStack_.back() << "\n";
    return false;
  }
  return true;
}

bool {{CLASS}}::parseFile(const std::string& path) {
  root_.reset(); vm_.clear(); pendingErr_ = PendingError{}; syntaxErrorCount_ = 0;
  depthAborted_ = false; // BUCLE/PARSER-2
  kwNameHas_ = false; // SYNERR-6: forget the last keyword-as-name token
  if (!L_.setFileName(path)) { std::cerr << "Cannot open: " << path << "\n"; return false; }
  consume(); // prime
  int r = 0;
  try {
    r = this->parse_{{START_RULE}}();
  } catch (const std::exception& ex) {
    // An ASTComputer or other internal exception during parsing.
    // pendingErr_ holds the deepest terminal mismatch seen so far,
    // which is typically the real syntax error that triggered the cascade.
    // A lexer error token carries its message as its lexeme; it is reported as
    // that message at its own position, never as source.
    const bool lexError = pendingErr_.has && pendingErr_.gotId == ::bucle::lex::TK_ERROR;
    const std::string msg = lexError ? pendingErr_.gotLexeme
        : pendingErr_.has
        ? (std::string("Syntax error (unexpected '") + pendingErr_.gotLexeme +
           "' while matching " + pendingErr_.atRule + ")")
        : (std::string("Parse error: ") + ex.what());
    if (pendingErr_.has)
      L_.reportErrorAt(pendingErr_.loc, lexError ? 1 : pendingErr_.width, msg, 4, false, std::cerr);
    else
      L_.reportCurrentError(msg, 4, false, std::cerr);
    return false;
  }
  if (r == 1 && L_.current().id != ::bucle::lex::TK_EOF) {
    if (!pendingErr_.has) {
      pendingErr_.has = true; pendingErr_.loc = L_.current().loc;
      pendingErr_.width = std::max(1, (int)L_.current().lexeme.size());
      pendingErr_.gotId = L_.current().id; pendingErr_.gotLexeme = L_.current().lexeme;
      pendingErr_.expected = "<end of file>";
      pendingErr_.atRule.clear(); pendingErr_.ruleDepth = 0;
    }
    r = 0;
  }
  // BUCLE/PARSER-2: the depth limit already said why the parse stopped.
  if (r != 1) { if (!depthAborted_) reportFailure(); return false; }
  // SYNERR-3: the parse completed via panic-mode recovery but ≥1 syntax error
  // was emitted; the AST is partial/unreliable, so fail (errors already printed).
  if (syntaxErrorCount_ > 0) return false;
  vm_.pop(::bucle::ast::Register::RA);
  auto taken = vm_.take(::bucle::ast::Register::RA);
  if (!taken) return false;
  root_ = std::move(taken);
  return true;
}

// BUCLE/PARSER-2: the rule-depth limit, reported as the dynamic CodeParser
// reports it.
int {{CLASS}}::ruleDepthExceeded(const char* ruleName) {
  const auto& t = L_.current();
  L_.reportErrorAt(t.loc, std::max(1, (int)t.lexeme.size()),
                   ::bucle::syntax::rule_depth_message(), 4, false, std::cerr);
  std::cerr << "  while matching rule: " << (ruleName ? ruleName : "") << "\n";
  depthAborted_ = true;
  return -1;
}

void {{CLASS}}::reportFailure() {
  if (!pendingErr_.has) {
    L_.reportCurrentError("Program has a syntax error.", 4, false, std::cerr);
    return;
  }
  if (pendingIsKeywordAsName()) {
    L_.reportErrorAt(pendingErr_.loc, std::max(1, pendingErr_.width),
                     keywordAsNameMessage(pendingErr_.gotLexeme), 4, false, std::cerr);
    return;
  }
  if (pendingErr_.gotId == ::bucle::lex::TK_ERROR) {
    L_.reportErrorAt(pendingErr_.loc, 1, pendingErr_.gotLexeme, 4, false, std::cerr);
    return;
  }
  const bool gotEOF = (pendingErr_.gotId == ::bucle::lex::TK_EOF);
  std::string got = gotEOF ? std::string("<end of file>")
                            : (pendingErr_.gotLexeme.empty()
                               ? (std::string("token#") + std::to_string(pendingErr_.gotId))
                               : (std::string("'") + pendingErr_.gotLexeme + "'"));
  std::string msg = std::string("Unexpected token. Expected ") + pendingErr_.expected + ", got " + got + ".";
  if (!pendingErr_.atRule.empty()) msg += std::string(" While matching rule: ") + pendingErr_.atRule + ".";
  L_.reportErrorAt(pendingErr_.loc, std::max(1, pendingErr_.width), msg, 4, false, std::cerr);
  std::cerr << "  got token: id=" << pendingErr_.gotId;
  if (!pendingErr_.gotLexeme.empty()) std::cerr << ", lexeme='" << pendingErr_.gotLexeme << "'";
  std::cerr << "\n";
}

// SYNERR-3: emit the current pinned error as one diagnostic at a recovery point,
// count it against the cap, and clear pendingErr_ so the next statement collects
// a fresh error. The message format mirrors reportFailure()'s main line so the
// recovered errors and the (possible) final error read uniformly. The dynamic
// CodeParser mirrors this exactly for identical multi-error sequences.
void {{CLASS}}::emitPendingSyntaxError() {
  if (!pendingErr_.has) return;
  const bool gotEOF = (pendingErr_.gotId == ::bucle::lex::TK_EOF);
  std::string got = gotEOF ? std::string("<end of file>")
                            : (pendingErr_.gotLexeme.empty()
                               ? (std::string("token#") + std::to_string(pendingErr_.gotId))
                               : (std::string("'") + pendingErr_.gotLexeme + "'"));
  std::string msg = std::string("Unexpected token. Expected ") + pendingErr_.expected + ", got " + got + ".";
  if (!pendingErr_.atRule.empty()) msg += std::string(" While matching rule: ") + pendingErr_.atRule + ".";
  if (pendingIsKeywordAsName()) msg = keywordAsNameMessage(pendingErr_.gotLexeme);
  const bool lexError = pendingErr_.gotId == ::bucle::lex::TK_ERROR;
  if (lexError) msg = pendingErr_.gotLexeme;
  L_.reportErrorAt(pendingErr_.loc, lexError ? 1 : std::max(1, pendingErr_.width), msg, 4, false, std::cerr);
  ++syntaxErrorCount_;
  pendingErr_ = PendingError{}; // clear (incl. sticky) for the next item
}

void {{CLASS}}::unwindAstTo(std::size_t depth) {
  // Drop partial AST handles left by the broken statement. Handles are
  // non-owning (the arena owns the nodes), so discarding them is safe.
  while (vm_.stackSize() > depth) vm_.pop(::bucle::ast::Register::RD);
}

void {{CLASS}}::skipToSync(const int* syncSet, int syncLen) {
  // Convention: syncSet[0] is the consumable separator (e.g. ';') — consumed on
  // a match so parsing resumes at the next statement; syncSet[1..] are
  // stop-before tokens (e.g. the block closer '::') left for the enclosing rule.
  for (;;) {
    const auto t = this->peek();
    if (t.id == ::bucle::lex::TK_EOF) return;
    for (int i = 0; i < syncLen; ++i) {
      if (this->termMatches(syncSet[i])) {
        if (i == 0) this->consume();
        return;
      }
    }
    this->consume();
  }
}

