class {{CLASS}} {
public:
  {{CLASS}}();
  ~{{CLASS}}() = default;

  // Supply/reset a LexerSpec before parsing (call once per session or as needed)
  void resetSpec(const ::bucle::lex::LexerSpec& spec);

  // Parse from file; returns true on success; root() then holds the AST.
  bool parseFile(const std::string& path);

  const ::bucle::ast::BaseASTNode* root() const noexcept { return root_.get(); }
  std::unique_ptr<::bucle::ast::BaseASTNode>& rootHandle() noexcept { return root_; }
  void setAstLanguageKey(const std::string& langKey){ vm_.setLanguageKey(langKey); }
  // Called with each snippet's grammar site before the snippet runs, as the
  // dynamic CodeParser does (CLI/BUCLE-LAB-4). Empty by default.
  void setSnippetObserver(::bucle::syntax::SnippetObserver observer){ snippetObserver_ = std::move(observer); }

private:
  // --- Core state ---
  ::bucle::lex::LexerEngine L_;
  ::bucle::ast::ASTComputer  vm_;
  std::unique_ptr<::bucle::ast::BaseASTNode> root_;
  ::bucle::syntax::SnippetObserver snippetObserver_;

  // --- Token helpers ---
  ::bucle::lex::Token peek() const { return L_.current(); }
  ::bucle::lex::Token consume();
  bool match(::bucle::lex::TokenId id);
  std::optional<std::string> currentIdentifier() const;
  std::optional<std::string> currentLexeme() const;

  // --- Placeholder-aware terminal matcher (IDENT/NUMBER placeholders)
  bool termMatches(int grammarTermId) const;

  // --- IR execution helper (wraps assembler::executeIR)
  bool executeProgram(const ::bucle::ast::assembler::Instr* code, int count);
  // Announce a snippet's site, then run its code (null when logging only).
  bool runSnippet(const ::bucle::syntax::SnippetSite& site,
                  const ::bucle::ast::assembler::Instr* code, int count);

  // --- Error plumbing (mirrors dynamic CodeParser)
  struct PendingError {
    bool has = false;
    bool sticky = false;            // SYNERR-2: pinned by a committed-rule (cut) mismatch; never overwritten
    ::bucle::lex::SourceLocation loc{};
    int  width = 1;                 // NEW: caret width (>=1)
    int  ruleDepth = std::numeric_limits<int>::max(); // NEW: prefer OUTER rule on tie (smaller depth)
    ::bucle::lex::TokenId gotId = ::bucle::lex::TK_INVALID;
    std::string            gotLexeme;
    std::string            expected;
    std::string            atRule;
  } pendingErr_;

  // SYNERR-6: what the grammar wanted at the last keyword token it failed on.
  // Where that was a name and nothing else word-like, a failure reported at the
  // token says the word is a keyword instead of naming the rule being matched
  // (mirrors the dynamic CodeParser).
  bool kwNameHas_ = false;
  ::bucle::lex::SourceLocation kwNameLoc_{};
  bool kwWantName_ = false;                 // an identifier was wanted
  bool kwWantOther_ = false;                // a literal or a keyword was wanted
  void noteKeywordAsName(int termId, bool leadsName);
  void forgetKeywordWants();
  bool pendingIsKeywordAsName() const;

  // SYNERR-3: panic-mode recovery state. A `recover(...)` node installs a sync
  // set + resume target in the generated rule body; on a committed (-1) item
  // failure the parser emits the pinned diagnostic, unwinds the partial AST,
  // skips to a sync token, and resumes — collecting multiple errors per parse.
  int syntaxErrorCount_ = 0;
  static constexpr int kMaxSyntaxErrors = 20;
  bool recoveryBudgetLeft() const noexcept { return syntaxErrorCount_ < kMaxSyntaxErrors; }
  // Emit the current pendingErr_ as one diagnostic, count it, and clear it so the
  // next item collects a fresh error. No-op when there is no pending error.
  void emitPendingSyntaxError();
  // Pop AST operand-stack handles back down to `depth` (non-owning; arena owns).
  void unwindAstTo(std::size_t depth);
  // Skip input tokens until peek matches one of `syncSet` (or EOF).
  void skipToSync(const int* syncSet, int syncLen);

  // BUCLE/PARSER-2: set once the rule-depth limit is reached. The parse ends
  // there: every rule entered afterwards fails at once, and no recover(...)
  // handler resumes (mirrors the dynamic CodeParser's depthAborted_).
  bool depthAborted_ = false;
  // Report the limit at the current token, set depthAborted_, and return -1.
  int ruleDepthExceeded(const char* ruleName);

  std::vector<std::string> ruleStack_;
  struct RuleScope {
    {{CLASS}}* self; bool active{true};
    RuleScope({{CLASS}}* s, const char* name) : self(s) { if (self && name) self->ruleStack_.emplace_back(name); }
    ~RuleScope(){ if (active && self && !self->ruleStack_.empty()) self->ruleStack_.pop_back(); }
    RuleScope(const RuleScope&) = delete; RuleScope& operator=(const RuleScope&) = delete;
  };

  // farthest comparator (loc + tie-break by outer rule)
  bool fartherThanBest(const ::bucle::lex::SourceLocation& loc, int curDepth) const;
  void rememberMismatch(int termId, const char* expected, const char* ruleName, bool leadsName);
  // SYNERR-2: pin a localized, sticky error at the current token after a cut.
  void pinMismatch(int termId, const char* expected, const char* ruleName);
  // SYNERR-4: record a localized "expected one of { … }" at the current token when
  // a predictive fork matches no alternative. `sticky` (committed fork) pins it
  // unconditionally; otherwise it competes via the farthest-failure heuristic so a
  // sibling alternative that later succeeds is not shadowed.
  void recordExpectedOneOf(const char* oneOf, const char* ruleName, bool sticky);
  void reportFailure();

  // --- One function per grammar rule (generated in rule TUs) ---
