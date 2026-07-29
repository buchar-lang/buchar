// =============================================
// File: languages\buchar\sem\src\symbolic_pass.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/symbolic/symbolic_pass.hpp>

#include <bucle/langs/buchar/symbolic/symbolic_ops.hpp>
#include <bucle/langs/buchar/symbolic/symbolic_term.hpp>
#include <bucle/langs/buchar/symbolic/symbolic_validate.hpp>

#include <bucle/langs/buchar/sem/json_hooks.hpp>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>
#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/sem/helpers.hpp>
#include <bucle/compiler/sem/passes/registry.hpp>

#include <algorithm>
#include <cctype>
#include <charconv>
#include <chrono>
#include <cmath>
#include <cstdio>
#include <ctime>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <map>
#include <memory>
#include <ostream>
#include <set>
#include <string>
#include <system_error>
#include <utility>
#include <variant>
#include <vector>

namespace bucle::langs::buchar::symbolic {

namespace {

using ::bucle::ast::ASTNodeFactory;
using ::bucle::ast::BaseASTNode;
using ::bucle::ast::FieldRole;
using ::bucle::ast::TokenSeedMode;

// ── Small AST helpers ────────────────────────────────────────────────────────

std::string nodeTypeName(const BaseASTNode& n) {
    std::string full;
    ASTNodeFactory::tryGetTypeNameById(n.nodeTypeId(), full);
    const auto pos = full.rfind("::");
    return (pos == std::string::npos) ? full : full.substr(pos + 2);
}

// AST node types are registered language-qualified ("buchar::CallASTNode"), so
// creating one needs the prefix. It is read back off a node we already hold
// rather than written as a literal — this file has no business knowing the
// language key, and a rename would otherwise fail at run time, not build time.
std::string nodeTypePrefix(const BaseASTNode& n) {
    std::string full;
    ASTNodeFactory::tryGetTypeNameById(n.nodeTypeId(), full);
    const auto pos = full.rfind("::");
    return (pos == std::string::npos) ? std::string{} : full.substr(0, pos + 2);
}

bool isNodeType(const BaseASTNode& n, const char* want) {
    return nodeTypeName(n) == want;
}

const BaseASTNode* childOf(const BaseASTNode& n, const char* field) {
    const BaseASTNode* c = nullptr;
    if (!n.getField(field, c)) return nullptr;
    return c;
}

std::string scalarOf(const BaseASTNode& n, const char* field) {
    std::string s;
    n.getFieldStr(field, s);
    return s;
}

// Shortest round-trip, matching the AST's own double rendering.
std::string numText(double v) {
    char buf[40];
    const auto res = std::to_chars(buf, buf + sizeof(buf), v);
    return std::string(buf, res.ptr);
}

// ── The symbolic declarations visible to the VM ──────────────────────────────

struct DeclScope;

struct SymbolicDecl {
    // The declaration node, not its body. The rewrite walk replaces a `@` node
    // by storing a new child into its parent's owning field, which frees the old
    // subtree — and for `let f(x) = @d[x](g);` that subtree *is* the body. A
    // cached body pointer would dangle the moment the walk reached it, and the
    // next declaration to inline `f` would read freed memory. The declaration
    // node itself is never replaced, so reading BODY through it is always current.
    const BaseASTNode* declNode = nullptr;
    std::vector<std::string> formals;
    // The scope the declaration was written in. Its body is resolved there and
    // not where a reference to it stands, which is what makes inlining lexical
    // rather than textual: `f`'s body means what it meant where `f` was written.
    const DeclScope* scope = nullptr;

    const BaseASTNode* body() const {
        const BaseASTNode* b = nullptr;
        if (declNode) declNode->getField("BODY", b);
        return b;
    }
};

// What a name binds to, as far as the Symbolic VM is concerned. Everything that
// is not a symbolic declaration is `Other` — a value, a parameter, a function, a
// type, a dim, a unit. The VM never needs to tell those apart; it only needs to
// know that the name is *not* a reference to a symbolic expression, so a bare
// occurrence of it is an ordinary captured symbol rather than a splice.
enum class BindingKind { Symbolic, Other };

// One lexical scope. This is deliberately a smaller, separate structure from
// `sem::Scope`: stage 1 runs before the semantic package, so no scope and no
// symbol exists yet, and the only question the VM asks of a name is "which
// declaration, if any, does it denote here". Its shape mirrors the
// scope-introducing node types of the `build_scopes` pass and the declaring node
// types of `collect_decls`, so the two agree about what is visible where.
struct DeclScope {
    const DeclScope* parent = nullptr;
    std::map<std::string, BindingKind> bindings;
    std::map<std::string, SymbolicDecl> symbolic;
    std::set<std::string> ambiguous;   // two symbolic declarations in one scope
};

// The innermost binding for `name`. Returns null when the name is free, and also
// when the innermost binding is an ordinary declaration — an ordinary `let a` in
// an inner scope hides an outer symbolic `let a(x, y)`, exactly as it would for
// name resolution. `ambiguous` reports the one case a lookup cannot answer.
const SymbolicDecl* lookupSymbolic(const DeclScope* scope, const std::string& name,
                                   bool& ambiguous) {
    ambiguous = false;
    for (const DeclScope* s = scope; s; s = s->parent) {
        const auto bit = s->bindings.find(name);
        if (bit == s->bindings.end()) continue;
        if (bit->second != BindingKind::Symbolic) return nullptr;
        ambiguous = s->ambiguous.count(name) != 0;
        const auto sit = s->symbolic.find(name);
        return (sit != s->symbolic.end()) ? &sit->second : nullptr;
    }
    return nullptr;
}

// Which of the two stages is running. The evaluator is shared; this is the only
// thing that differs, and it is exactly "may I look at resolved types?".
enum class Stage {
    Untyped,   // pre-package: structure only, no scopes/symbols/types
    Typed      // post-package: the semantic context is fully populated
};

// What one evaluation attempt concluded. `Deferred` is not a failure: it means
// the operator is legal but belongs to the other stage, and keeping it distinct
// from `Failed` is what lets the early stage leave a node standing without
// recording an error for it.
enum class Eval { Ok, Failed, Deferred };

struct VM {
    ::bucle::sem::Context& sem;
    Stage stage = Stage::Untyped;
    // The scope tree, owned here and referred to by raw pointer everywhere else;
    // it lives exactly as long as one run of one stage.
    std::vector<std::unique_ptr<DeclScope>> scopePool;
    // Scope-introducing node → the scope it opens, so the rewrite walk can pick
    // the scope back up without rebuilding it.
    std::map<const BaseASTNode*, const DeclScope*> scopeOf;
    // Nodes whose shape has already been checked. A `@` node is evaluated once
    // where it stands and again for every declaration that inlines it, so
    // without this a malformed operator would be reported several times.
    std::set<const BaseASTNode*> shapeChecked;
    std::size_t errorsAtEntry = 0;
    // `@log` file sinks, keyed by the path as written: one open handle per path
    // per compile, created on first use and closed with the VM, so a sink lives
    // exactly as long as one stage. Membership is also the record of which paths
    // are already being written, which is what `rewrite` is checked against.
    std::map<std::string, std::ofstream> logSinks;
    // What `@log[elapsed]` measures from: the moment this stage began, which is
    // the moment symbolic work starts. Steady rather than wall clock — the
    // number is a duration, and must not jump if the system clock is adjusted
    // during a long compile.
    std::chrono::steady_clock::time_point started =
        std::chrono::steady_clock::now();

    VM(::bucle::sem::Context& s, Stage st)
        : sem(s), stage(st), errorsAtEntry(s.errors.size()) {}

    DeclScope* newScope(const DeclScope* parent) {
        scopePool.push_back(std::make_unique<DeclScope>());
        scopePool.back()->parent = parent;
        return scopePool.back().get();
    }

    void error(const BaseASTNode& at, std::string message) {
        sem.errors.push_back({ at.getToken().loc, 1, std::move(message) });
    }
    bool clean() const { return sem.errors.size() == errorsAtEntry; }
};

// The name a declaration introduces: a `NAME` child holding an identifier, or a
// `name` scalar on the declaration node itself. Both spellings occur — the
// declaring rules of `collect_decls` read whichever its node carries.
std::string declaredName(const BaseASTNode& n) {
    if (const BaseASTNode* nameNode = childOf(n, "NAME"))
        return scalarOf(*nameNode, "name");
    return scalarOf(n, "name");
}

// A `NAMES`/`TARGETS`/`BASES` chain: each link holds its payload under `ITEM` or
// `VALUE`, and the payload spells its name as `name` or `identifier`.
std::vector<std::string> declaredNameList(const BaseASTNode& n, const char* field) {
    std::vector<std::string> out;
    for (const BaseASTNode* link = childOf(n, field); link; link = childOf(*link, "NEXT")) {
        const BaseASTNode* item = childOf(*link, "ITEM");
        if (!item) item = childOf(*link, "VALUE");
        if (!item) item = link;
        std::string name = scalarOf(*item, "name");
        if (name.empty()) name = scalarOf(*item, "identifier");
        if (!name.empty()) out.push_back(std::move(name));
    }
    return out;
}

void bindName(DeclScope& scope, const std::string& name, BindingKind kind) {
    if (name.empty()) return;
    const auto it = scope.bindings.find(name);
    if (it == scope.bindings.end()) {
        scope.bindings.emplace(name, kind);
        return;
    }
    // A second declaration of the same name in one scope. Two symbolic ones are
    // genuinely ambiguous and are reported where the name is used. A mix of a
    // symbolic and an ordinary declaration settles on the ordinary reading: the
    // VM then leaves the name alone as a captured symbol, and the duplicate
    // declaration itself is ordinary semantics' to report, not the VM's.
    if (kind == BindingKind::Symbolic && it->second == BindingKind::Symbolic)
        scope.ambiguous.insert(name);
    else
        it->second = BindingKind::Other;
}

// The scope-introducing node types of the `build_scopes` pass.
bool introducesScope(const BaseASTNode& n) {
    static const char* const kinds[] = {
        "ProgramASTNode", "DefFunctionDeclASTNode", "IfASTNode", "WhileASTNode",
        "UsingDeclASTNode", "RebaseDeclASTNode", "ShowDeclASTNode",
        "MatchASTNode", "CaseItemASTNode", "ForASTNode", "WithASTNode"
    };
    const std::string name = nodeTypeName(n);
    for (const char* k : kinds)
        if (name == k) return true;
    return false;
}

// Build the scope tree and record every declaration in the scope that owns it.
// One walk, before any rewriting, so declaration order stays irrelevant: a
// symbolic expression may reference one declared later in the same scope.
void buildScopeTree(const BaseASTNode& node, DeclScope& scope, VM& C) {
    DeclScope* inner = &scope;
    if (introducesScope(node)) {
        inner = C.newScope(&scope);
        C.scopeOf[&node] = inner;
    }

    // A declaration binds its name in the scope that *contains* it, except for a
    // `def` parameter and a `for` variable, which belong to the scope their own
    // construct opens — the same split `collect_decls` makes.
    const std::string kind = nodeTypeName(node);
    if (kind == "LetSymbolicDeclASTNode") {
        const std::string name = declaredName(node);
        if (!name.empty() && childOf(node, "BODY")) {
            SymbolicDecl decl;
            decl.declNode = &node;
            decl.scope = &scope;
            for (const BaseASTNode* f = childOf(node, "FORMALS"); f; f = childOf(*f, "NEXT"))
                decl.formals.push_back(scalarOf(*f, "name"));
            bindName(scope, name, BindingKind::Symbolic);
            scope.symbolic.emplace(name, std::move(decl));   // first wins; see bindName
        }
    } else if (kind == "LetValueDeclASTNode" || kind == "VarValueDeclASTNode" ||
               kind == "DefFunctionDeclASTNode" || kind == "TypeDeclASTNode") {
        bindName(scope, declaredName(node), BindingKind::Other);
    } else if (kind == "DefParamASTNode") {
        bindName(*inner, declaredName(node), BindingKind::Other);
    } else if (kind == "ForASTNode") {
        bindName(*inner, declaredName(node), BindingKind::Other);
    } else if (kind == "FormalParamASTNode" || kind == "DimDeclASTNode" ||
               kind == "UnitDeclASTNode" || kind == "PrefixDeclASTNode") {
        bindName(scope, scalarOf(node, "name"), BindingKind::Other);
    } else if (kind == "GroupedValueDeclASTNode" || kind == "TupleUnpackASTNode") {
        const char* field = (kind == "GroupedValueDeclASTNode") ? "NAMES" : "TARGETS";
        for (const auto& name : declaredNameList(node, field))
            bindName(scope, name, BindingKind::Other);
    } else if (kind == "BasedimDeclASTNode") {
        bindName(scope, scalarOf(node, "system_name"), BindingKind::Other);
        for (const auto& name : declaredNameList(node, "BASES"))
            bindName(scope, name, BindingKind::Other);
    }

    for (const auto& f : node.getFieldDescriptors()) {
        if (f.role != FieldRole::Child) continue;
        if (const BaseASTNode* c = childOf(node, f.name.c_str()))
            buildScopeTree(*c, *inner, C);
    }
}

// ── AST → Term ───────────────────────────────────────────────────────────────

struct Env {
    // Formal → argument term, for a symbolic call `f(a, b)` being inlined.
    std::map<std::string, TermPtr> subst;
    // Declaration names currently being inlined, so a self-referential symbolic
    // declaration is reported instead of recursing forever.
    std::vector<std::string> inlining;
    // Where the expression being read stands, for resolving its free names.
    const DeclScope* scope = nullptr;
};

// Where an identifier stands, which decides what a symbolic declaration's name
// means there. A bare name is a *reference* to the whole expression — formals
// left free — and that is only meaningful as the entire operand of a symbolic
// operator, where the operator is what binds them: `@d[x](energy)`. Read
// anywhere else, splicing the body into a surrounding expression would let its
// formals be captured by whatever carries those names at the use site, silently
// and with no diagnostic, so the reference form is confined to the one position
// where it says what it does.
enum class Position { Reference, Value };

TermPtr termFromAst(const BaseASTNode& n, VM& C, Env& env, Position pos);
TermPtr evaluateToTerm(const BaseASTNode& symNode, VM& C, Env& env);

// Inline a symbolic declaration's body. `applied` distinguishes the two forms
// that reach here: a call `f(a, b)`, whose arguments must match the formals
// exactly, and a bare reference, which supplies none and leaves them free.
TermPtr inlineDeclaration(const BaseASTNode& at, const std::string& name,
                          const SymbolicDecl& decl, const std::vector<TermPtr>& args,
                          bool applied, VM& C, Env& env) {
    if (std::find(env.inlining.begin(), env.inlining.end(), name) != env.inlining.end()) {
        C.error(at, "symbolic expression '" + name +
                    "' is defined in terms of itself; the Symbolic VM cannot "
                    "expand it at compile time");
        return nullptr;
    }
    if (applied && args.size() != decl.formals.size()) {
        C.error(at, "symbolic expression '" + name + "' expects " +
                    std::to_string(decl.formals.size()) + " argument(s), got " +
                    std::to_string(args.size()));
        return nullptr;
    }

    // Read the body now rather than from a cache: the rewrite walk may already
    // have replaced it with the ordinary AST its operator evaluated to.
    const BaseASTNode* body = decl.body();
    if (!body) return nullptr;

    Env inner;
    inner.inlining = env.inlining;
    inner.inlining.push_back(name);
    // The body is resolved where it was written, not where the reference stands.
    inner.scope = decl.scope;
    for (std::size_t i = 0; i < args.size(); ++i)
        inner.subst.emplace(decl.formals[i], args[i]);

    return termFromAst(*body, C, inner, Position::Value);
}

// The lookup both name forms share. Returns false when the name cannot be used,
// having recorded why; `decl` is left null when the name is not a symbolic
// declaration at all, which is not an error — it is an ordinary free symbol.
bool resolveDeclaration(const BaseASTNode& at, const std::string& name, VM& C,
                        const Env& env, const SymbolicDecl*& decl) {
    bool ambiguous = false;
    decl = lookupSymbolic(env.scope, name, ambiguous);
    if (!ambiguous) return true;
    C.error(at, "symbolic expression '" + name +
                "' is declared more than once in the same scope; the Symbolic VM "
                "cannot tell which declaration is meant");
    decl = nullptr;
    return false;
}

TermPtr termFromAst(const BaseASTNode& n, VM& C, Env& env, Position pos) {
    const std::string kind = nodeTypeName(n);

    if (kind == "SymbolicASTNode") {
        // A `@` node reached through inlining rather than through the rewrite
        // walk: the declaration being inlined has its own symbolic operator and
        // has not been rewritten yet, because it is declared later in the file.
        // Evaluating it here rather than deferring keeps declaration order from
        // mattering, and routes it through the same inlining stack, so a real
        // reference cycle is still caught.
        return evaluateToTerm(n, C, env);
    }

    if (kind == "NumberLiteralASTNode") {
        double v = 0.0;
        n.getField("value", v);
        return makeNum(v);
    }

    if (kind == "IdentifierASTNode") {
        const std::string name = scalarOf(n, "name");
        const auto sit = env.subst.find(name);
        if (sit != env.subst.end()) return sit->second;

        const SymbolicDecl* decl = nullptr;
        if (!resolveDeclaration(n, name, C, env, decl)) return nullptr;
        if (decl) {
            if (pos != Position::Reference) {
                const std::string arity = std::to_string(decl->formals.size());
                C.error(n, "'" + name + "' is a symbolic expression declared with " +
                           arity + " formal(s), so it cannot stand here as a plain "
                           "symbol: write '" + name + "(...)' with " + arity +
                           " argument(s), or reference it as the whole operand of a "
                           "symbolic operator");
                return nullptr;
            }
            return inlineDeclaration(n, name, *decl, {}, /*applied=*/false, C, env);
        }
        // Anything else is a free symbol: a formal of the enclosing symbolic
        // declaration, or a captured constant. The two are indistinguishable
        // here and need not be distinguished — differentiation treats every
        // symbol but the variable as constant either way.
        return makeSym(name);
    }

    if (kind == "BinaryOpASTNode") {
        const BaseASTNode* lhs = childOf(n, "LHS");
        const BaseASTNode* rhs = childOf(n, "RHS");
        if (!lhs || !rhs) return nullptr;
        const TermPtr l = termFromAst(*lhs, C, env, Position::Value);
        const TermPtr r = termFromAst(*rhs, C, env, Position::Value);
        if (!l || !r) return nullptr;
        const std::string op = scalarOf(n, "op");
        if (op == "+") return makeAdd({ l, r });
        if (op == "-") return makeSub(l, r);
        if (op == "*") return makeMul({ l, r });
        if (op == "/") return makeDiv(l, r);
        if (op == "^") return makePow(l, r);
        C.error(n, "operator '" + op + "' has no symbolic meaning; a symbolic "
                   "expression is built from + - * / ^ and the numeric builtins");
        return nullptr;
    }

    if (kind == "UnaryOpASTNode") {
        const BaseASTNode* operand = childOf(n, "OPERAND");
        if (!operand) return nullptr;
        const TermPtr x = termFromAst(*operand, C, env, Position::Value);
        if (!x) return nullptr;
        const std::string op = scalarOf(n, "op");
        if (op == "-") return makeNeg(x);
        if (op == "+") return x;
        C.error(n, "unary operator '" + op + "' has no symbolic meaning");
        return nullptr;
    }

    if (kind == "CallASTNode") {
        const BaseASTNode* callee = childOf(n, "CALLEE");
        if (!callee || !isNodeType(*callee, "IdentifierASTNode")) {
            C.error(n, "only a named function may be called inside a symbolic "
                       "expression");
            return nullptr;
        }
        std::vector<TermPtr> args;
        for (const BaseASTNode* a = childOf(n, "ARGS"); a; a = childOf(*a, "NEXT")) {
            const BaseASTNode* value = childOf(*a, "VALUE");
            if (!value) continue;
            if (childOf(*a, "NAME")) {
                C.error(n, "named arguments are not supported inside a symbolic "
                           "expression");
                return nullptr;
            }
            const TermPtr t = termFromAst(*value, C, env, Position::Value);
            if (!t) return nullptr;
            args.push_back(t);
        }
        const std::string name = scalarOf(*callee, "name");
        // A call to a symbolic expression is substitution, not a runtime call:
        // it is expanded here so it can never reach lowering as an ordinary
        // call to a function that has no code.
        const SymbolicDecl* decl = nullptr;
        if (!resolveDeclaration(n, name, C, env, decl)) return nullptr;
        if (decl) return inlineDeclaration(n, name, *decl, args, /*applied=*/true, C, env);
        return makeCall(name, std::move(args));
    }

    C.error(n, "'" + kind + "' cannot appear inside a symbolic expression");
    return nullptr;
}

// ── Term → AST ───────────────────────────────────────────────────────────────

// Everything needed to build a node: which language's types to instantiate, and
// the source position to blame if one of them is later found wanting.
struct Synth {
    std::string prefix;
    ::bucle::lex::Token seed;
};

std::unique_ptr<BaseASTNode> astFromTerm(const TermPtr& t, const Synth& S);

std::unique_ptr<BaseASTNode> makeNode(const char* type, const Synth& S) {
    // Location only: the synthesised node did not come from any lexeme, but a
    // diagnostic about it must still point at the `@` that produced it.
    return ASTNodeFactory::createAndSeed(S.prefix + type, S.seed,
                                         TokenSeedMode::CopyLocOnly);
}

std::unique_ptr<BaseASTNode> makeNumberNode(double v, const Synth& S) {
    auto node = makeNode("NumberLiteralASTNode", S);
    node->setField("value", v);
    // The literal's `text` decides int-versus-real typing downstream: a lexeme
    // containing '.' is a real literal even when the value is integral. Writing
    // the shortest round-trip form gives exactly what a programmer would have
    // written — "2" for an integral coefficient, "2.5" for a fractional one — so
    // a derivative that is exactly 0 stays assignable to an `int`.
    node->setFieldStr("text", numText(v));
    return node;
}

std::unique_ptr<BaseASTNode> makeIdentifierNode(const std::string& name,
                                                const std::string& role,
                                                const Synth& S) {
    auto node = makeNode("IdentifierASTNode", S);
    node->setFieldStr("name", name);
    node->setFieldStr("role", role);
    return node;
}

// `text` holds the decoded content, without the source quotes: lowering hands it
// straight to the string-literal runtime with text.size() as the length.
std::unique_ptr<BaseASTNode> makeStringNode(const std::string& text, const Synth& S) {
    auto node = makeNode("StringLiteralASTNode", S);
    node->setFieldStr("text", text);
    return node;
}

std::unique_ptr<BaseASTNode> makeBinaryNode(const std::string& op,
                                            std::unique_ptr<BaseASTNode> lhs,
                                            std::unique_ptr<BaseASTNode> rhs,
                                            const Synth& S) {
    auto node = makeNode("BinaryOpASTNode", S);
    node->setFieldStr("op", op);
    node->setField("LHS", lhs);
    node->setField("RHS", rhs);
    return node;
}

std::unique_ptr<BaseASTNode> productToAst(const std::vector<TermPtr>& factors,
                                          const Synth& S) {
    if (factors.empty()) return makeNumberNode(1.0, S);
    auto acc = astFromTerm(factors.front(), S);
    for (std::size_t i = 1; i < factors.size(); ++i)
        acc = makeBinaryNode("*", std::move(acc), astFromTerm(factors[i], S), S);
    return acc;
}

// A negative exponent becomes division rather than a literal `x^-1`, which would
// otherwise reach the dimension checker as a power with a negative exponent and
// reads far worse than `1/x`. splitQuotient is shared with the @text renderer so
// both surfaces recover division the same way.
std::unique_ptr<BaseASTNode> mulToAst(const TermPtr& t, const Synth& S) {
    std::vector<TermPtr> numerator;
    std::vector<TermPtr> denominator;
    splitQuotient(t, numerator, denominator);
    auto acc = productToAst(numerator, S);
    if (denominator.empty()) return acc;
    return makeBinaryNode("/", std::move(acc), productToAst(denominator, S), S);
}

std::unique_ptr<BaseASTNode> astFromTerm(const TermPtr& t, const Synth& S) {
    if (!t) return nullptr;

    switch (t->kind) {
        case TermKind::Num:
            return makeNumberNode(t->number, S);

        case TermKind::Sym:
            return makeIdentifierNode(t->name, "", S);

        case TermKind::Add: {
            auto acc = astFromTerm(t->args.front(), S);
            for (std::size_t i = 1; i < t->args.size(); ++i) {
                TermPtr positive;
                if (negativeSummand(t->args[i], positive))
                    acc = makeBinaryNode("-", std::move(acc), astFromTerm(positive, S), S);
                else
                    acc = makeBinaryNode("+", std::move(acc), astFromTerm(t->args[i], S), S);
            }
            return acc;
        }

        case TermKind::Mul:
            return mulToAst(t, S);

        case TermKind::Pow: {
            // A negative exponent renders as division; splitQuotient already
            // handles a bare (non-product) factor.
            if (isNum(t->args[1]) && t->args[1]->number < 0.0)
                return mulToAst(t, S);
            return makeBinaryNode("^", astFromTerm(t->args[0], S),
                                  astFromTerm(t->args[1], S), S);
        }

        case TermKind::Call: {
            auto node = makeNode("CallASTNode", S);
            node->setField("CALLEE", makeIdentifierNode(t->name, "func_callee", S));
            // ArgItem chain, positional (NAME stays null).
            std::unique_ptr<BaseASTNode> head;
            BaseASTNode* tail = nullptr;
            for (const auto& a : t->args) {
                auto item = makeNode("ArgItemASTNode", S);
                item->setField("VALUE", astFromTerm(a, S));
                BaseASTNode* raw = item.get();
                if (!head) head = std::move(item);
                else tail->setField("NEXT", item);
                tail = raw;
            }
            if (head) node->setField("ARGS", head);
            return node;
        }
    }
    return nullptr;
}

// ── The result contract ──────────────────────────────────────────────────────
//
// An operator's signature declares what kind of thing it produces, and the
// evaluator independently chooses a VMResult alternative. Three separate checks
// keep that honest, and conflating any two of them would hide a real defect:
//
//   1. the alternative the evaluator returned matches the declared rule;
//   2. the AST root materialised from it is legal for the declared domain/rule;
//   3. ordinary BUCHAR semantics accepts that node where it now stands.
//
// (1) and (2) are internal Symbolic VM invariants — a table and its evaluator
// disagreeing is a compiler defect, never a user error — so they are reported as
// internal errors. Only (3) is a program error, and it is not this file's job:
// the materialised subtree is ordinary AST and the existing passes check it.

const char* alternativeName(const VMResult& r) {
    if (std::holds_alternative<AlgebraicResult>(r)) return "an algebraic expression";
    if (std::holds_alternative<TextResult>(r))      return "a text string";
    if (std::holds_alternative<DimensionResult>(r))  return "a dimension type";
    if (std::holds_alternative<VoidResult>(r))      return "no value";
    return "an evaluated value";
}

const char* ruleName(ResultRule rule) {
    switch (rule) {
        case ResultRule::AlgebraicExpression:       return "an algebraic expression";
        case ResultRule::StringValue:               return "a text string";
        case ResultRule::DimensionType:             return "a dimension type";
        case ResultRule::EvaluatedValueOrExpression: return "an evaluated value";
        case ResultRule::VoidEffect:                return "no value";
    }
    return "an unknown result";
}

bool alternativeMatches(const VMResult& r, ResultRule rule) {
    switch (rule) {
        case ResultRule::AlgebraicExpression:
            return std::holds_alternative<AlgebraicResult>(r);
        case ResultRule::StringValue:
            return std::holds_alternative<TextResult>(r);
        case ResultRule::DimensionType:
            return std::holds_alternative<DimensionResult>(r);
        case ResultRule::EvaluatedValueOrExpression:
            return std::holds_alternative<EvaluatedResult>(r);
        case ResultRule::VoidEffect:
            return std::holds_alternative<VoidResult>(r);
    }
    return false;
}

// True for an operator that runs for its effect and leaves nothing behind.
bool isEffectOperator(const OperatorSig* sig) {
    return sig && sig->result.domain == ResultDomain::Effect;
}

// Which ordinary AST roots may stand for a given result rule. An algebraic
// result is deliberately a family rather than one class: differentiating can
// collapse to a bare number (`@d[x](x)` → `1`), to an identifier, to an
// operation, or to a call, and all four are legal expression roots.
bool rootIsLegal(const BaseASTNode& root, ResultRule rule) {
    switch (rule) {
        case ResultRule::AlgebraicExpression:
        case ResultRule::EvaluatedValueOrExpression:
            return isNodeType(root, "NumberLiteralASTNode")
                || isNodeType(root, "IdentifierASTNode")
                || isNodeType(root, "BinaryOpASTNode")
                || isNodeType(root, "UnaryOpASTNode")
                || isNodeType(root, "CallASTNode");
        case ResultRule::StringValue:
            // Exactly one class: ordinary semantics types a StringLiteralASTNode
            // as `string`, and nothing else would acquire that type by standing
            // where a string is expected.
            return isNodeType(root, "StringLiteralASTNode");
        case ResultRule::DimensionType:
            return isNodeType(root, "QuantityTypeASTNode");
        case ResultRule::VoidEffect:
            // Unreachable by construction: materialize() erases an effect node
            // and never builds a root to ask about. Answering `false` keeps the
            // switch exhaustive and makes any future path that *does* reach here
            // fail loudly as an internal error rather than admitting a node.
            return false;
    }
    return false;
}

// ── Operator evaluation ──────────────────────────────────────────────────────

struct ParamBinding {
    std::string key;
    std::string binder;
    const BaseASTNode* value = nullptr;
};

std::vector<ParamBinding> readParams(const BaseASTNode& symNode) {
    std::vector<ParamBinding> out;
    for (const BaseASTNode* p = childOf(symNode, "PARAMS"); p; p = childOf(*p, "NEXT")) {
        ParamBinding b;
        b.key = scalarOf(*p, "key_name");
        b.binder = scalarOf(*p, "binder");
        b.value = childOf(*p, "VALUE");
        out.push_back(b);
    }
    return out;
}

std::vector<const BaseASTNode*> readOperands(const BaseASTNode& symNode) {
    std::vector<const BaseASTNode*> out;
    for (const BaseASTNode* s = childOf(symNode, "OPERANDS"); s; s = childOf(*s, "NEXT"))
        if (const BaseASTNode* item = childOf(*s, "ITEM")) out.push_back(item);
    return out;
}

// `@d[x:2]` — the count must be a non-negative integer literal. Anything else
// would need constant folding, which is a typed-stage capability this stage
// does not have.
bool readOrder(const ParamBinding& p, const BaseASTNode& at, VM& C, int& out) {
    out = 1;
    if (p.binder != "colon") return true;
    if (!p.value || !isNodeType(*p.value, "NumberLiteralASTNode")) {
        C.error(at, "the differentiation order in '@d[" + p.key +
                    ": ...]' must be a non-negative integer literal");
        return false;
    }
    double v = 0.0;
    p.value->getField("value", v);
    if (v < 0.0 || std::floor(v) != v) {
        C.error(at, "the differentiation order in '@d[" + p.key +
                    ": ...]' must be a non-negative integer literal, got " + numText(v));
        return false;
    }
    out = static_cast<int>(v);
    return true;
}

// The spelling of an enum-valued parameter, accepted in either of the two forms
// it can be in: as written (an identifier), or normalised (an inert string, see
// normalizeEnumParams). Returns empty when the parameter is absent.
std::string enumParamSpelling(const BaseASTNode& symNode, const std::string& key) {
    for (const auto& p : readParams(symNode)) {
        if (p.key != key || !p.value) continue;
        if (isNodeType(*p.value, "IdentifierASTNode"))   return scalarOf(*p.value, "name");
        if (isNodeType(*p.value, "StringLiteralASTNode")) return scalarOf(*p.value, "text");
    }
    return {};
}

// `@text[mode=...]`. Validation has already restricted the spelling to the
// enum the signature table declares, so an unrecognised word cannot reach here;
// an absent parameter is the documented `plain` shorthand.
enum class TextMode { Plain, Units };

TextMode readTextMode(const BaseASTNode& symNode) {
    return enumParamSpelling(symNode, "mode") == "units" ? TextMode::Units
                                                         : TextMode::Plain;
}

// Consume every enum-valued parameter, turning its identifier into an inert
// string literal.
//
// This matters only for a node this stage leaves standing. `mode=units` is a
// compile-time enum, but it is *spelled* as a bare identifier, so once the node
// survives into ordinary semantics, name resolution reaches that identifier and
// reports "unknown identifier 'units'". Rewriting it to a string turns the word
// back into what it always was — metadata — without touching the grammar.
//
// Driven by the signature table rather than by the operator name, so a future
// enum parameter on any operator is normalised for free.
void normalizeEnumParams(BaseASTNode& symNode) {
    const OperatorSig* sig = findOperator(scalarOf(symNode, "operation_name"));
    if (!sig) return;

    const Synth S{ nodeTypePrefix(symNode), symNode.getToken() };
    BaseASTNode* p = nullptr;
    symNode.getField("PARAMS", p);
    for (; p; ) {
        std::string key;
        p->getFieldStr("key_name", key);

        const bool isEnumSlot =
            std::any_of(sig->slots.begin(), sig->slots.end(),
                        [&](const ParamSlot& s) {
                            return s.name == key && !s.identifierEnumValues.empty();
                        });

        BaseASTNode* value = nullptr;
        p->getField("VALUE", value);
        if (isEnumSlot && value && isNodeType(*value, "IdentifierASTNode"))
            p->setField("VALUE", makeStringNode(scalarOf(*value, "name"), S));

        BaseASTNode* next = nullptr;
        p->getField("NEXT", next);
        p = next;
    }
}

// The unit suffix for `@text[mode=units]`: the resolved quantity type of the
// operand, labelled by the same policy as `print(quantity)` and `.unit`.
//
// Only a *concrete* physical quantity gets a label. An operand that is still
// symbolic, or that is an ordinary int/float, is a positioned error rather than a
// guess: silently promoting `float` to a dimensionless quantity would invent a
// dimension the program never declared.
bool unitLabelFor(const BaseASTNode& symNode, const BaseASTNode& operandNode,
                  VM& C, std::string& out) {
    const ::bucle::sem::Type* ty = nullptr;

    // A call to a symbolic declaration is not typed by ordinary resolution the
    // way an ordinary call is, so ask the same inference the decl-site hook uses.
    if (isNodeType(operandNode, "CallASTNode"))
        ty = ::bucle::langs::buchar::sem::buchar_infer_symbolic_call_type(operandNode, C.sem);

    if (!ty) {
        const auto it = C.sem.resolvedType.find(&operandNode);
        if (it != C.sem.resolvedType.end()) ty = it->second;
    }

    if (!ty || ty->kind != ::bucle::sem::TypeKind::PhysicalQuantity) {
        // Diagnostics stay ASCII: they are compared byte-for-byte against
        // goldens and printed through a console whose encoding is not ours.
        std::string why = "this operand's type is undetermined";
        if (ty && ty->kind == ::bucle::sem::TypeKind::SymbolicExpr)
            why = "this operand is still symbolic, so it has no single "
                  "dimension yet; apply it to typed quantities first";
        else if (ty)
            why = "'" + ty->name + "' is not a physical quantity";
        C.error(symNode, "'@text[mode=units]' needs an operand whose physical "
                         "quantity type is known here; " + why);
        return false;
    }
    out = ::bucle::langs::buchar::sem::buchar_quantity_unit_label(*ty, C.sem);
    return true;
}

// ── `@log`: the compile-time effect operator ─────────────────────────────────

// The compile-time text of an operand.
//
// Deliberately *not* termFromAst: that reads algebra, and rejects a string
// literal by design. A log message is text, so this reads the small constant
// grammar that produces text — a literal, or literals joined with '+'. Nothing
// here reads a variable: a value that exists only at run time cannot be printed
// by an operator that runs before there is a run time, and saying so beats
// printing a placeholder.
//
// A nested `@text(...)` or `@simplify(...)` needs no case of its own. The
// rewrite walk rewrites a node's children before the node itself, so by the time
// `@log` is evaluated its operand is already the ordinary string literal `@text`
// produced. That is the whole mechanism behind `@log(@text(@simplify(e)))`.
bool readCompileTimeText(const BaseASTNode& n, VM& C, std::string& out) {
    const std::string kind = nodeTypeName(n);

    if (kind == "StringLiteralASTNode" || kind == "BoolLiteralASTNode") {
        out += scalarOf(n, "text");
        return true;
    }

    if (kind == "NumberLiteralASTNode") {
        double v = 0.0;
        n.getField("value", v);
        out += numText(v);
        return true;
    }

    if (kind == "BinaryOpASTNode" && scalarOf(n, "op") == "+") {
        const BaseASTNode* lhs = childOf(n, "LHS");
        const BaseASTNode* rhs = childOf(n, "RHS");
        return lhs && rhs && readCompileTimeText(*lhs, C, out)
                          && readCompileTimeText(*rhs, C, out);
    }

    if (kind == "SymbolicASTNode") {
        // The only operator that can still be standing here is one this stage
        // deferred, and there is exactly one of those. Naming the repair beats a
        // shapeless "not compile-time text" for a program that is one parameter
        // away from working.
        C.error(n, "'@log' cannot render '@" + scalarOf(n, "operation_name") +
                   "' here: that operator is evaluated after type resolution, "
                   "while '@log' runs before it; use '@text[mode=plain]', or "
                   "bind the quantity to a declaration and log that");
        return false;
    }

    C.error(n, "'@log' needs text it can read while compiling: a string, a "
               "number, or those joined with '+' (a nested '@text(...)' has "
               "already become a string by then). '" + kind + "' is not "
               "available at compile time");
    return false;
}

// One `@log` site's parameters. Every slot is optional; a bare `@log("m")` is a
// default-constructed spec, and prints exactly `m`.
struct LogSpec {
    bool date = false;
    bool time = false;
    bool elapsed = false;
    bool truncate = false;      // the `rewrite` switch
    std::string tag;
    std::string file;
};

bool readLogSpec(const BaseASTNode& symNode, VM& C, LogSpec& out) {
    for (const auto& p : readParams(symNode)) {
        if (p.key == "date")    { out.date    = true; continue; }
        if (p.key == "time")    { out.time    = true; continue; }
        if (p.key == "elapsed") { out.elapsed = true; continue; }
        if (p.key == "rewrite") { out.truncate = true; continue; }

        // `tag` and `file` carry text. Shape validation has already required the
        // '=' binder; what the value *is* is not something the signature table
        // describes, so it is checked here.
        if (!p.value) {
            C.error(symNode, "parameter '" + p.key + "' of '@log' needs a text value");
            return false;
        }
        std::string text;
        if (!readCompileTimeText(*p.value, C, text)) return false;
        if (p.key == "tag") out.tag = std::move(text);
        else                out.file = std::move(text);
    }

    if (out.truncate && out.file.empty()) {
        C.error(symNode, "'@log[rewrite]' also needs 'file = \"...\"': 'rewrite' "
                         "says how to open a log file, and the console has no "
                         "file to open");
        return false;
    }
    return true;
}

// Compile-time clock rendering. Fixed-width and ASCII by construction: a
// locale-dependent format would differ between two machines rather than between
// two compilation modes, which is the one difference these lines must not have.
std::string localFieldText(const char* format) {
    const std::time_t now = std::time(nullptr);
    std::tm tm{};
#if defined(_WIN32)
    localtime_s(&tm, &now);
#else
    localtime_r(&now, &tm);
#endif
    char buf[32];
    const std::size_t n = std::strftime(buf, sizeof(buf), format, &tm);
    return std::string(buf, n);
}

std::string elapsedText(const VM& C) {
    const auto ms = std::chrono::duration_cast<std::chrono::milliseconds>(
                        std::chrono::steady_clock::now() - C.started).count();
    char buf[32];
    const int written = std::snprintf(buf, sizeof(buf), "+%lld.%03llds",
                                      static_cast<long long>(ms / 1000),
                                      static_cast<long long>(ms % 1000));
    return (written > 0) ? std::string(buf, static_cast<std::size_t>(written))
                         : std::string("+0.000s");
}

// `[2026-07-29] [14:03:21] [+12.345s] [trace] message`, with every field
// optional. A bare `@log("m")` prints `m` and nothing else: the operator
// decorates only what it was asked to, so a message that is already formatted
// stays that way.
std::string renderLogLine(const LogSpec& spec, const std::string& message,
                          const VM& C) {
    std::string line;
    const auto field = [&line](const std::string& text) {
        line += "[";
        line += text;
        line += "] ";
    };
    if (spec.date)         field(localFieldText("%Y-%m-%d"));
    if (spec.time)         field(localFieldText("%H:%M:%S"));
    if (spec.elapsed)      field(elapsedText(C));
    if (!spec.tag.empty()) field(spec.tag);
    line += message;
    return line;
}

// The stream this site writes to, opening a file sink on first use.
//
// `rewrite` describes how a log *starts*, so it takes effect at the open and
// belongs on the first `@log` that writes to a given file — the intended shape
// being one `rewrite` at the top of a build and plain appends after it. Every
// later site appends to that same open handle, whichever way it was opened,
// because appending is always safe.
//
// Asking to `rewrite` a path that is already being written is the one case that
// cannot be honoured: the handle is open, and truncating it now would discard
// every line written before this site. That is refused rather than silently
// ignored — a `rewrite` that does nothing is a program saying one thing while
// the file shows another.
std::ostream* sinkFor(const BaseASTNode& at, const LogSpec& spec, VM& C) {
    if (spec.file.empty()) return &std::cout;

    const auto it = C.logSinks.find(spec.file);
    if (it != C.logSinks.end()) {
        if (spec.truncate) {
            C.error(at, "'" + spec.file + "' is already being written by an "
                        "earlier '@log' in this compile, so 'rewrite' here would "
                        "discard what it wrote; 'rewrite' belongs on the first "
                        "'@log' that writes to a file");
            return nullptr;
        }
        return &it->second;
    }

    const std::filesystem::path path(spec.file);
    if (path.has_parent_path()) {
        std::error_code ec;
        std::filesystem::create_directories(path.parent_path(), ec);
        // Deliberately unchecked: the open below is the real test, and its
        // message names the file the program asked for rather than a directory
        // the program never mentioned.
    }

    std::ofstream& out = C.logSinks[spec.file];
    // Binary, so the file holds LF on every platform. A log a test compares has
    // to say the same thing on Windows as it does anywhere else.
    out.open(path, std::ios::binary |
                   (spec.truncate ? std::ios::trunc : std::ios::app));
    if (!out.is_open()) {
        C.logSinks.erase(spec.file);
        C.error(at, std::string("'@log' cannot open '") + spec.file + "' for " +
                    (spec.truncate ? "writing" : "appending"));
        return nullptr;
    }
    return &out;
}

Eval evaluateLog(const BaseASTNode& symNode, const BaseASTNode& operandNode,
                 VM& C, VMResult& out) {
    LogSpec spec;
    if (!readLogSpec(symNode, C, spec)) return Eval::Failed;

    std::string message;
    if (!readCompileTimeText(operandNode, C, message)) return Eval::Failed;

    std::ostream* sink = sinkFor(symNode, spec, C);
    if (!sink) return Eval::Failed;

    // Flushed per line, not per compile. The point of `@log` is to watch a slow
    // symbolic compile make progress, and a line still sitting in a buffer is
    // not progress anyone can see.
    *sink << renderLogLine(spec, message, C) << "\n";
    sink->flush();

    out = VoidResult{};
    return Eval::Ok;
}

// Evaluate one symbolic operator into the VM result alternative its signature
// declares. `env` carries the inlining stack and formal bindings of whatever
// context asked for it. A `Failed` return has already recorded a positioned
// error; a `Deferred` return deliberately has not.
Eval evaluateResult(const BaseASTNode& symNode, VM& C, Env& env, VMResult& out) {
    // Shape first: the signature table decides whether the parameters and
    // operand count make sense at all. Doing this here rather than in a
    // semantic rule keeps it on the only path that can still see the node.
    if (C.shapeChecked.insert(&symNode).second) {
        std::vector<Diagnostic> shape;
        validateSymbolic(&symNode, shape);
        if (!shape.empty()) {
            for (const auto& d : shape)
                C.error(d.node ? *d.node : symNode, d.message);
            return Eval::Failed;
        }
    } else if (!C.clean()) {
        // Already checked and something was wrong; do not evaluate on top of it.
        return Eval::Failed;
    }

    const std::string opName = scalarOf(symNode, "operation_name");
    const std::vector<const BaseASTNode*> operands = readOperands(symNode);
    if (operands.empty()) return Eval::Failed;

    // Hand off before doing any work: unit-aware text is the one operator whose
    // answer depends on facts only the typed stage has. Nested `@` operators
    // inside the operand have already been eliminated by then, because the
    // rewrite walk rewrites children before their parent.
    const bool wantsUnits =
        (opName == "text") && (readTextMode(symNode) == TextMode::Units);
    if (wantsUnits && C.stage == Stage::Untyped) return Eval::Deferred;

    // `@log` reads text, not algebra, so it is answered before the operand is
    // read as a term — termFromAst rejects a string literal by design.
    //
    // Stage 1 only, and the guard is not decoration: a node still standing in
    // the typed stage is one stage 1 already rejected, and re-running it would
    // emit its line a second time on top of an error that has already failed the
    // compile. (Today a failing pre-package bridge returns before the typed stage
    // runs at all, so this is a second lock on the same door.)
    if (opName == "log") {
        if (C.stage != Stage::Untyped) return Eval::Failed;
        return evaluateLog(symNode, *operands.front(), C, out);
    }

    // The operand root is the one place a bare declaration name means the
    // expression itself: `@d[x](energy)` is the operator binding energy's formal.
    const TermPtr operand =
        termFromAst(*operands.front(), C, env, Position::Reference);
    if (!operand) return Eval::Failed;

    if (opName == "simplify") {
        out = AlgebraicResult{ simplify(operand) };
        return Eval::Ok;
    }

    if (opName == "d") {
        TermPtr result = operand;
        for (const auto& p : readParams(symNode)) {
            int order = 1;
            if (!readOrder(p, symNode, C, order)) return Eval::Failed;
            for (int i = 0; i < order; ++i) {
                std::string err;
                result = differentiate(result, p.key, err);
                if (!result) {
                    C.error(symNode, "'@d[" + p.key + "]' cannot be computed: " + err);
                    return Eval::Failed;
                }
                // Simplifying between orders keeps the intermediate terms from
                // growing factorially through the product rule.
                result = simplify(result);
            }
        }
        out = AlgebraicResult{ result };
        return Eval::Ok;
    }

    if (opName == "text") {
        // Rendered exactly as observed: @text performs no implicit simplify, so
        // `@text(e)` and `@text(@simplify(e))` can differ, which is what makes it
        // useful for inspecting what an operator actually produced.
        std::string text = renderText(operand);
        if (wantsUnits) {
            std::string label;
            if (!unitLabelFor(symNode, *operands.front(), C, label))
                return Eval::Failed;
            text += " [" + label + "]";
        }
        out = TextResult{ std::move(text) };
        return Eval::Ok;
    }

    // Known to the signature table, but this phase does not evaluate it.
    // Deliberately distinct from the "unknown operator" diagnostic: the
    // spelling is right, the capability is not there yet.
    C.error(symNode, "symbolic operator '@" + opName +
                     "' is recognised but not implemented yet: BUCHAR-3-1 "
                     "evaluates '@d' and '@simplify'; the remaining operators "
                     "arrive with BUCHAR-3-2");
    return Eval::Failed;
}

// Evaluate a nested operator that stands inside an algebraic expression. Only a
// term-valued result can participate in algebra: `@text(f(x)) + 1` is adding a
// string to a number, and saying so here — while the operand is still symbolic —
// beats letting an unusable node reach ordinary type checking.
TermPtr evaluateToTerm(const BaseASTNode& symNode, VM& C, Env& env) {
    // Refuse an effect operator *before* evaluating it, not after. Every other
    // rejection here is about a value that turned out to be the wrong shape,
    // which costs nothing to compute; an effect operator's result is the effect,
    // so evaluating one in a position that will be rejected anyway would print a
    // stray line next to the diagnostic saying it should not be there.
    if (isEffectOperator(findOperator(scalarOf(symNode, "operation_name")))) {
        C.error(symNode, "'@" + scalarOf(symNode, "operation_name") +
                         "' produces no value, so it cannot appear inside a "
                         "symbolic expression");
        return nullptr;
    }

    VMResult r;
    switch (evaluateResult(symNode, C, env, r)) {
        case Eval::Failed:
            return nullptr;
        case Eval::Deferred:
            // Deferring is only meaningful where the node can be left standing.
            // Inside algebra there is nothing to leave it in, and a text result
            // could not participate anyway — so this is the same error the
            // evaluated case gives below, just reached a stage earlier.
            C.error(symNode, "'@" + scalarOf(symNode, "operation_name") +
                             "' produces a text string, which cannot appear "
                             "inside a symbolic expression");
            return nullptr;
        case Eval::Ok:
            break;
    }
    if (const auto* alg = std::get_if<AlgebraicResult>(&r)) return alg->term;
    if (const auto* ev = std::get_if<EvaluatedResult>(&r)) return ev->term;

    C.error(symNode, "'@" + scalarOf(symNode, "operation_name") + "' produces "
                     + std::string(alternativeName(r)) +
                     ", which cannot appear inside a symbolic expression");
    return nullptr;
}

// What the rewrite walk should do with a node it has just evaluated. Three
// outcomes, because a null replacement used to mean two different things —
// "this failed" and "this deliberately produced nothing" — and an effect
// operator makes the difference observable: one leaves the node standing, the
// other must take it away.
enum class Rewrite {
    Replace,        // install the node in the parent's owning field
    Erase,          // the operator produced no value: clear the field
    LeaveStanding   // failed, or deferred to the other stage
};

struct RewriteOutcome {
    Rewrite action = Rewrite::LeaveStanding;
    std::unique_ptr<BaseASTNode> node;
};

// Turn a VM result into ordinary AST, enforcing the operator's declared result
// contract on the way. Both failures here are internal defects: the table and
// its evaluator are written together in this component.
RewriteOutcome materialize(const VMResult& r, const OperatorSig& sig,
                           const BaseASTNode& at, VM& C) {
    if (!alternativeMatches(r, sig.result.rule)) {
        C.error(at, "internal error: the Symbolic VM evaluated '@" + sig.name +
                    "' to " + alternativeName(r) + ", but its signature declares "
                    + ruleName(sig.result.rule));
        return {};
    }

    // An effect operator has already done its work by the time its result gets
    // here; there is nothing to build, and the node goes away. This is the one
    // contract under which producing no AST is success.
    if (sig.result.domain == ResultDomain::Effect)
        return { Rewrite::Erase, nullptr };

    if (sig.result.domain != ResultDomain::ValueExpression) {
        // A type-domain operator (the planned `@dimension`) must materialise a
        // type-syntax node, and `SymbolicASTNode` is currently admitted only in
        // value position. Faking it through a value node is what this check
        // exists to prevent.
        C.error(at, "internal error: '@" + sig.name + "' declares a type-expression "
                    "result, which the Symbolic VM cannot materialise in value "
                    "position");
        return {};
    }

    const Synth S{ nodeTypePrefix(at), at.getToken() };
    std::unique_ptr<BaseASTNode> root;
    if (const auto* alg = std::get_if<AlgebraicResult>(&r))      root = astFromTerm(alg->term, S);
    else if (const auto* tx = std::get_if<TextResult>(&r))       root = makeStringNode(tx->text, S);
    else if (const auto* ev = std::get_if<EvaluatedResult>(&r))  root = astFromTerm(ev->term, S);

    if (!root) {
        C.error(at, "internal error: the Symbolic VM produced no AST for '@" +
                    sig.name + "'");
        return {};
    }
    if (!rootIsLegal(*root, sig.result.rule)) {
        C.error(at, "internal error: the Symbolic VM materialised '@" + sig.name +
                    "' as a '" + nodeTypeName(*root) + "', which is not a legal "
                    "root for " + ruleName(sig.result.rule));
        return {};
    }
    return { Rewrite::Replace, std::move(root) };
}

// The rewrite walk's entry point: evaluate in a fresh environment and materialise
// whatever the operator produced. A `LeaveStanding` outcome means the node must
// stay put — either because a positioned error was recorded, or because this
// stage deliberately deferred.
RewriteOutcome evaluate(const BaseASTNode& symNode, VM& C,
                        const DeclScope* scope) {
    Env env;
    env.scope = scope;
    VMResult result;
    // Evaluation first: its shape validation is what reports an unknown operator
    // name, so looking the signature up before it would swallow that diagnostic.
    if (evaluateResult(symNode, C, env, result) != Eval::Ok) return {};

    const OperatorSig* sig = findOperator(scalarOf(symNode, "operation_name"));
    if (!sig) return {};   // unreachable: shape validation rejects unknown names
    return materialize(result, *sig, symNode, C);
}

// ── The rewrite walk ─────────────────────────────────────────────────────────

// Erase every semantic fact keyed on a node in `node`'s subtree.
//
// Only the typed stage needs this, and it needs it absolutely. By then the
// subtree has been visited by the whole semantic pipeline, so its nodes are keys
// in the pointer-keyed maps below; replacing the subtree frees them, and any
// surviving entry becomes a dangling key that later lowering may dereference.
// Erasing after the free would be too late — the pointers are the keys.
void eraseSubtreeFacts(const BaseASTNode& node, ::bucle::sem::Context& sem) {
    sem.sourceUnitScales.erase(&node);
    sem.dotSpecifierUnits.erase(&node);
    sem.owningScope.erase(&node);
    sem.resolvedSymbol.erase(&node);
    sem.resolvedType.erase(&node);
    sem.constValue.erase(&node);
    sem.resolvedCall.erase(&node);
    sem.valueCategory.erase(&node);
    sem.iterationInfo.erase(&node);

    for (const auto& f : node.getFieldDescriptors()) {
        if (f.role != FieldRole::Child) continue;
        if (const BaseASTNode* c = childOf(node, f.name.c_str()))
            eraseSubtreeFacts(*c, sem);
    }
}

// The facts ordinary semantics would have stamped on a string literal, restated
// for one the typed stage synthesised after that pass already ran. These must
// match the `string_literal` rule in buchar_sem.json; if that rule grows a fact,
// this needs the same one, or a late-replaced @text would lower differently from
// an identical literal written by hand.
void bindStringLiteralFacts(const BaseASTNode& node, ::bucle::sem::Context& sem) {
    sem.resolvedType[&node] = ::bucle::sem::helpers::ensureBuiltinType(sem, "string");
    ::bucle::sem::helpers::setValueCategory(sem, &node,
                                            ::bucle::sem::ValueCategory::RValue);
}

// A field-descriptor name, compared case-insensitively. Descriptors are
// normalised to lowercase at registration while the AST JSON spells them upper,
// and a position rule that silently inverted the day that changed would be a
// poor way to find out.
bool fieldNameIs(const std::string& fieldName, const char* want) {
    std::size_t i = 0;
    for (; i < fieldName.size() && want[i] != '\0'; ++i)
        if (std::tolower(static_cast<unsigned char>(fieldName[i])) !=
            static_cast<unsigned char>(want[i]))
            return false;
    return i == fieldName.size() && want[i] == '\0';
}

// Where an effect operator may stand.
//
// `@log` produces no value, so unlike every other operator it has nowhere to
// leave a result: the only position that makes sense is a statement of its own,
// where erasing it leaves a well-formed program behind. Anywhere else — a
// declaration's initialiser, a call argument, one side of an operator — the
// surrounding construct needs a value that will never exist. Refusing here, with
// the repair named, beats letting the empty hole surface later as whatever
// breaks first.
//
// `statementSlot` is computed by the walk rather than read off the parent,
// because the parent alone cannot answer it. A statement inside any body is a
// `StmtItemASTNode.STMT`, but a *top-level* one is a `SequenceItemASTNode.ITEM`
// — and that same node type also carries a symbolic operator's operands, so
// `@d[x](@log("m"))` would look identical to a top-level statement from here.
// Only the chain the item hangs from tells them apart.
bool effectPositionOk(bool statementSlot, const BaseASTNode& symNode, VM& C) {
    const OperatorSig* sig = findOperator(scalarOf(symNode, "operation_name"));
    if (!isEffectOperator(sig)) return true;
    if (statementSlot) return true;

    C.error(symNode, "'@" + sig->name + "' produces no value, so it cannot stand "
                     "here: write it as a statement of its own, '@" + sig->name +
                     "(...);', on its own line");
    return false;
}

// Depth-first, replacing a child in its parent's owning field. Children are
// rewritten before the node that holds them, so `@simplify(@d[x](f))` sees an
// operand that is already ordinary AST by the time the outer operator runs —
// and so `@log(@text(e))` sees a plain string literal. `scope` is the lexical
// scope in effect, picked back up from the scope tree at every node that opens
// one.
//
// `topLevelChain` marks `node` as a link in the program's own declaration list
// (`ProgramASTNode.DECLS` and the `NEXT` chain below it). It exists only to give
// the top-level statement position a name that a symbolic operand list cannot
// accidentally answer to; see effectPositionOk.
void rewrite(BaseASTNode& node, VM& C, const DeclScope* scope,
             bool topLevelChain) {
    const auto sit = C.scopeOf.find(&node);
    if (sit != C.scopeOf.end()) scope = sit->second;

    const bool isProgram  = isNodeType(node, "ProgramASTNode");
    const bool isSeqItem  = isNodeType(node, "SequenceItemASTNode");
    const bool isStmtItem = isNodeType(node, "StmtItemASTNode");

    for (const auto& f : node.getFieldDescriptors()) {
        if (f.role != FieldRole::Child) continue;

        BaseASTNode* child = nullptr;
        if (!node.getField(f.name, child) || !child) continue;

        const bool childInTopChain =
            (isProgram && fieldNameIs(f.name, "decls")) ||
            (topLevelChain && isSeqItem && fieldNameIs(f.name, "next"));

        rewrite(*child, C, scope, childInTopChain);

        if (!isNodeType(*child, "SymbolicASTNode")) continue;

        const bool statementSlot =
            (isStmtItem && fieldNameIs(f.name, "stmt")) ||
            (topLevelChain && isSeqItem && fieldNameIs(f.name, "item"));

        // Position before evaluation: an effect operator in the wrong place must
        // not run, because running it is the thing that would be observed.
        if (!effectPositionOk(statementSlot, *child, C)) continue;

        RewriteOutcome outcome = evaluate(*child, C, scope);

        switch (outcome.action) {
            case Rewrite::LeaveStanding:
                // Failed, or deferred to the typed stage. A node left standing
                // has to survive ordinary semantics intact, so consume its enum
                // parameters before name resolution mistakes one for a variable.
                if (C.stage == Stage::Untyped && C.clean())
                    normalizeEnumParams(*child);
                break;

            case Rewrite::Erase: {
                // The operator was a statement with no value. Clearing the field
                // frees the subtree, and a null `STMT` is already what an absent
                // statement means downstream — `lower_item` returns on a null
                // item — so nothing below here has to learn about this.
                if (C.stage == Stage::Typed) eraseSubtreeFacts(*child, C.sem);
                std::unique_ptr<BaseASTNode> nothing;
                node.setField(f.name, nothing);
                break;
            }

            case Rewrite::Replace:
                if (C.stage == Stage::Typed) {
                    // Order matters: compute the replacement while the old
                    // subtree is still alive (evaluate() above read its resolved
                    // types), then drop its facts, and only then let setField
                    // free it.
                    eraseSubtreeFacts(*child, C.sem);
                    const BaseASTNode* fresh = outcome.node.get();
                    node.setField(f.name, outcome.node);
                    bindStringLiteralFacts(*fresh, C.sem);
                } else {
                    node.setField(f.name, outcome.node);   // frees the `@` subtree
                }
                break;
        }
    }
}

} // namespace

bool SymbolicEliminatePass::run(BaseASTNode& root, ::bucle::passes::ASTPassContext& ctx) {
    if (!ctx.sem) return true;
    VM C(*ctx.sem, Stage::Untyped);
    DeclScope* outer = C.newScope(nullptr);
    buildScopeTree(root, *outer, C);
    rewrite(root, C, outer, /*topLevelChain=*/false);
    // Report only on diagnostics this pass produced: earlier bridge passes share
    // the same context, and their errors are not this pass's to act on.
    return C.clean();
}

void SymbolicEliminatePass::registerFactory() {
    ::bucle::passes::registerAstPassFactory(
        "BucharSymbolicEliminateAST",
        []() { return std::make_unique<SymbolicEliminatePass>(); });
}

bool SymbolicRenderPass::run(BaseASTNode& root, ::bucle::passes::ASTPassContext& ctx) {
    if (!ctx.sem) return true;
    VM C(*ctx.sem, Stage::Typed);
    // The scope tree is rebuilt rather than carried over from the first stage:
    // the two run against different Context objects in dynamic mode, and building
    // it is a single cheap walk. Bodies are read through their declaration nodes,
    // so the first stage's rewrites are already reflected.
    DeclScope* outer = C.newScope(nullptr);
    buildScopeTree(root, *outer, C);
    rewrite(root, C, outer, /*topLevelChain=*/false);
    return C.clean();
}

void SymbolicRenderPass::registerFactory() {
    ::bucle::passes::registerAstPassFactory(
        "BucharSymbolicRenderAST",
        []() { return std::make_unique<SymbolicRenderPass>(); });
}

} // namespace bucle::langs::buchar::symbolic
