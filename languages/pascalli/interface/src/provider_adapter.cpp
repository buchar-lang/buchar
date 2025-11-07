// =============================================
// File: languages\pascalli\interface\src\provider_adapter.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/interface/provider_adapter.hpp>

// New registry hook
#include <bucle/lang/provider_registry.hpp>

// Language AST registry (your current function)
#include <bucle/langs/pascalli/ast/registry.hpp>

#include <bucle/langs/pascalli/lexer/pascalli_tokens.hpp>   // makePascalliLexerSpec()
#include <bucle/langs/pascalli/parser/pascalli_parser.hpp>  // PascalliParser

// ---- Centralized language control panel (lowerers, passes) ------------------
// Keep all language-specific registrations here so maintainers have one place
// to review how this language integrates with the shared BUCLE pipeline.
#include <bucle/ast/ast_kernel.hpp>            // BaseASTNode
#include <bucle/ast/ast_node_factory.hpp>      // tryGetTypeNameById

#include <bucle/lowering/ast_to_bir.hpp>       // registerAstToBirLowerer, ASTLoweringOptions

#include <bucle/passes/pass_plan.hpp>
#include <bucle/passes/basic_ast_passes.hpp>   // register_basic_ast_passes()

#include <bucle/bir/builder.hpp>               // BIR Builder helpers
#include <bucle/bir/module.hpp>
#include <bucle/bir/printer.hpp>

namespace {

// ---------- Tiny helpers to inspect node "kinds" ----------
static inline std::string nodeTypeName(const bucle::ast::BaseASTNode& n) {
  std::string out;
  if (bucle::ast::ASTNodeFactory::tryGetTypeNameById(n.nodeTypeId(), out)) return out;
  return {};
}

static inline bool isKind(const bucle::ast::BaseASTNode& n, std::string_view suffix) {
  // We registered names as "pascalli::<LocalName>ASTNode"
  auto s = nodeTypeName(n);
  if (s.size() < suffix.size()) return false;
  return std::equal(s.end()-suffix.size(), s.end(), suffix.begin(), suffix.end());
}

// ---------- Sequence walker: ITEM/NEXT chain ----------
static void forEachSeqItem(const bucle::ast::BaseASTNode* seqHead,
                           const std::function<void(const bucle::ast::BaseASTNode&)>& fn) {
  const bucle::ast::BaseASTNode* cur = seqHead;
  while (cur) {
    const bucle::ast::BaseASTNode* item = nullptr;
    (void)cur->getField(&"item"[0], item);  // keys are lowercased in the kernel
    if (item) fn(*item);
    const bucle::ast::BaseASTNode* next = nullptr;
    if (!cur->getField<const bucle::ast::BaseASTNode*>("next", next)) break;
    cur = next;
  }
}

// ---------- Minimal expression lowerer: Number | (+ lhs rhs) ----------
static bucle::bir::ValueId lowerExpr_I64(const bucle::ast::BaseASTNode& e, bucle::bir::Builder& B) {
  // Number(value)
  if (isKind(e, "NumberASTNode")) {
    std::string s;
    if (e.getFieldStr("value", s)) {
      const long long v = static_cast<long long>(std::stoll(s));
      return B.const_i64(v);
    }
  }
  // BinaryOperator(operator="+", lhs, rhs)
  if (isKind(e, "BinaryOperatorASTNode")) {
    std::string op;
    const bucle::ast::BaseASTNode *lhs=nullptr,*rhs=nullptr;
    e.getFieldStr("operator", op);
    e.getField   ("lhs", lhs);
    e.getField   ("rhs", rhs);
    if (op == "+" && lhs && rhs) {
      auto lv = lowerExpr_I64(*lhs, B);
      auto rv = lowerExpr_I64(*rhs, B);
      return B.add_i64(lv, rv);
    }
  }
  // fallback 0
  return B.const_i64(0);
}

static bool lowerStmt(const bucle::ast::BaseASTNode& s, bucle::bir::Builder& B) {
  // ProcedureCallStatement(callee=Identifier("writeln"), arguments=SequenceItem(<expr>))
  if (isKind(s, "ProcedureCallStatementASTNode")) {
    const bucle::ast::BaseASTNode* callee = nullptr;
    s.getField("callee", callee);
    if (callee && isKind(*callee, "IdentifierASTNode")) {
      std::string name, role;
      callee->getFieldStr("identifier", name);
      callee->getFieldStr("role", role);
      if (name == "writeln") {
        // ensure a declaration for writeln_i64(): void(i64)
        auto* i64    = B.typeI64();
        auto* voidTy = B.typeVoid();
        auto* writelnTy = B.typeFn(/*ret*/ voidTy, {i64});
        // Try to find existing function by name; create if missing
        bucle::bir::Function* W = nullptr;
        for (auto& f : B.M->funcs) if (f.name == "writeln_i64") { W = &f; break; }
        if (!W) W = B.function("writeln_i64", writelnTy);
        // argument head
        const bucle::ast::BaseASTNode* argsHead = nullptr;
        s.getField("arguments", argsHead); // SequenceItem
        bucle::bir::ValueId argV = bucle::bir::kNoValue;
        if (argsHead) {
          forEachSeqItem(argsHead, [&](const bucle::ast::BaseASTNode& oneArg){
            argV = lowerExpr_I64(oneArg, B); // first only, for Stage-2
          });
        }
        // Fallback only if there truly is no argument. Your minimal program *has* one,
        // so this branch won't run and no extra const will be emitted.
        if (argV == bucle::bir::kNoValue)
          argV = B.const_i64(0);
        (void)B.call(*W, {argV}, /*ret*/ voidTy);
        return true;
      }
    }
  }
  return false;
}

// ---------- Program lowerer ----------
static void lower_pascalli_ast_to_bir(const bucle::ast::BaseASTNode& root,
                                      bucle::bir::Module&            mod,
                                      const bucle::lowering::ASTLoweringOptions&)
{
  const bucle::ast::BaseASTNode* programDecl = nullptr;
  const bucle::ast::BaseASTNode* compound    = nullptr;

  if (isKind(root, "SequenceItemASTNode")) {
    forEachSeqItem(&root, [&](const bucle::ast::BaseASTNode& n){
      if (!programDecl && isKind(n, "ProgramDeclarationASTNode")) programDecl = &n;
      if (!compound    && isKind(n, "CompoundStatementASTNode"))  compound    = &n;
    });
  } else {
    if (isKind(root, "ProgramDeclarationASTNode")) programDecl = &root;
    if (isKind(root, "CompoundStatementASTNode"))  compound    = &root;
  }

  bucle::bir::Builder B(&mod);

  // int main()
  auto* i32  = B.typeI32();
  auto* i64  = B.typeI64(); (void)i64;
  auto* voidTy = B.typeVoid();
  auto* fnTy = B.typeFn(/*ret*/ i32, /*params*/ {}); // main(): i32 ()
  auto* mainFn = B.function("main", fnTy);
  auto* entry  = B.block(mainFn, "entry");
  B.positionAtEnd(entry);

  if (compound) {
    const bucle::ast::BaseASTNode* seq = nullptr;
    compound->getField<const bucle::ast::BaseASTNode*>("statements", seq);
    if (seq) {
      forEachSeqItem(seq, [&](const bucle::ast::BaseASTNode& stmt){
        (void)lowerStmt(stmt, B);
      });
    }
  }

  // return 0
  auto v0 = B.const_i64(0);            // we only have i64 const; ret_i32 will truncate in LLVM later
  B.ret_i32(v0);                        // (ok for now; or add const_i32 helper if you prefer)
}

// Static registrar: runs at load/link time when this object file is present.
struct PascalliControlPanelRegistrar {
    PascalliControlPanelRegistrar() {
        // Register generic AST pass constructors once.
        bucle::passes::register_basic_ast_passes();

        // 1) AST -> BIR lowerer
        bucle::lowering::registerAstToBirLowerer("pascalli", &lower_pascalli_ast_to_bir);

        // 2) AST pass aliases + default plan (tiny skeleton – no-ops for now)
        // Pass factories will live elsewhere (Stage 1); aliases & plans can be declared now.
        bucle::passes::registerAstPassAlias("pascalli", "collect-decls", "CollectDeclsAST");
        bucle::passes::registerAstPassAlias("pascalli", "wire-uses",     "WireUsesAST");
        bucle::passes::registerDefaultAstPassPlan("pascalli",
          { "collect-decls", "wire-uses" }
        );

        // (Optional) BIR aliases + defaults – empty for now, but API is symmetric.
        // bucle::passes::registerBirPassAlias("pascalli", "dce", "DeadCodeElim");
        // bucle::passes::registerDefaultBirPassPlan("pascalli", { "dce" });
    }
};

static PascalliControlPanelRegistrar _pascalliControlPanelRegistrar;

} // namespace

namespace bucle::langs::pascalli {

const ::bucle::lex::LexerSpec& PascalliHardcodedProvider::lexer_spec() const {
  if (!cached_) {
    cached_ = std::make_unique<::bucle::lex::LexerSpec>(
      ::bucle::langs::pascalli::lexer::makePascalliLexerSpec()
    );
  }
  return *cached_;
}

bool PascalliHardcodedProvider::parse_file(
  const std::string& path,
  std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot) const
{
  // Build a default spec and delegate
  auto spec = ::bucle::langs::pascalli::lexer::makePascalliLexerSpec();
  return parse_file_with_spec(path, outRoot, spec);
}

bool PascalliHardcodedProvider::parse_file_with_spec(
  const std::string& path,
  std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot,
  const ::bucle::lex::LexerSpec& spec) const
{
  // 1) Ensure this language’s AST nodes are registered (prefixed only)
  ::bucle::ast::LangRegistrar reg(language_key()); // "buchar"
  this->register_ast_nodes(reg);

  // 2) Create parser and inject the language key so CREATE uses "bucle::<name>"
  ::bucle::langs::pascalli::parser::PascalliParser P;
  P.setAstLanguageKey(language_key());
  P.resetSpec(spec);
  
  if (!P.parseFile(path)) { outRoot.reset(); return false; }
  outRoot = std::move(P.rootHandle());
  return static_cast<bool>(outRoot);
}

void PascalliHardcodedProvider::register_ast_nodes(::bucle::ast::LangRegistrar& reg) const {
  ::bucle::langs::pascalli::ast::register_pascalli_nodes(&reg);
}

// ---- static registration into the global ProviderRegistry ----
BUCLE_REGISTER_PROVIDER("pascalli", PascalliHardcodedProvider)

} // namespace bucle::langs::pascalli
