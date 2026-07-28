// =============================================
// File: languages\buchar\sem\src\symbolic_pass.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/symbolic/symbolic_pass.hpp>

#include <bucle/langs/buchar/symbolic/symbolic_ops.hpp>
#include <bucle/langs/buchar/symbolic/symbolic_term.hpp>
#include <bucle/langs/buchar/symbolic/symbolic_validate.hpp>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>
#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/sem/passes/registry.hpp>

#include <algorithm>
#include <charconv>
#include <cmath>
#include <map>
#include <memory>
#include <set>
#include <string>
#include <utility>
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

struct SymbolicDecl {
    const BaseASTNode* body = nullptr;
    std::vector<std::string> formals;
};

struct VM {
    ::bucle::sem::Context& sem;
    std::map<std::string, SymbolicDecl> decls;
    std::set<std::string> ambiguous;
    // Nodes whose shape has already been checked. A `@` node is evaluated once
    // where it stands and again for every declaration that inlines it, so
    // without this a malformed operator would be reported several times.
    std::set<const BaseASTNode*> shapeChecked;
    std::size_t errorsAtEntry = 0;

    explicit VM(::bucle::sem::Context& s) : sem(s), errorsAtEntry(s.errors.size()) {}

    void error(const BaseASTNode& at, std::string message) {
        sem.errors.push_back({ at.getToken().loc, 1, std::move(message) });
    }
    bool clean() const { return sem.errors.size() == errorsAtEntry; }
};

// `let f(x, v) = body;` — collect the name, the formal list and the body.
// Declarations are gathered program-wide rather than lexically: a symbolic
// declaration is a compile-time object with no runtime storage, and BUCHAR has
// no way to shadow one meaningfully. A name declared twice is recorded as
// ambiguous and diagnosed at the point of use rather than silently resolved.
void collectDeclarations(const BaseASTNode& node, VM& C) {
    if (isNodeType(node, "LetSymbolicDeclASTNode")) {
        const BaseASTNode* nameNode = childOf(node, "NAME");
        const BaseASTNode* body = childOf(node, "BODY");
        if (nameNode && body) {
            SymbolicDecl decl;
            decl.body = body;
            for (const BaseASTNode* f = childOf(node, "FORMALS"); f; f = childOf(*f, "NEXT"))
                decl.formals.push_back(scalarOf(*f, "name"));
            const std::string name = scalarOf(*nameNode, "name");
            if (!C.decls.emplace(name, std::move(decl)).second)
                C.ambiguous.insert(name);
        }
    }
    for (const auto& f : node.getFieldDescriptors()) {
        if (f.role != FieldRole::Child) continue;
        if (const BaseASTNode* c = childOf(node, f.name.c_str()))
            collectDeclarations(*c, C);
    }
}

// ── AST → Term ───────────────────────────────────────────────────────────────

struct Env {
    // Formal → argument term, for a symbolic call `f(a, b)` being inlined.
    std::map<std::string, TermPtr> subst;
    // Declaration names currently being inlined, so a self-referential symbolic
    // declaration is reported instead of recursing forever.
    std::vector<std::string> inlining;
};

TermPtr termFromAst(const BaseASTNode& n, VM& C, Env& env);
TermPtr evaluateToTerm(const BaseASTNode& symNode, VM& C, Env& env);

// Inline a symbolic declaration's body, binding its formals to `args`. With no
// arguments the formals stay free — that is what makes `@d[x](energy)` mean
// "differentiate energy's body with respect to its formal x".
TermPtr inlineDeclaration(const BaseASTNode& at, const std::string& name,
                          const std::vector<TermPtr>& args, VM& C, Env& env) {
    if (C.ambiguous.count(name)) {
        C.error(at, "symbolic expression '" + name +
                    "' is declared more than once; the Symbolic VM cannot tell "
                    "which declaration is meant");
        return nullptr;
    }
    const auto it = C.decls.find(name);
    if (it == C.decls.end()) return nullptr;   // not a symbolic declaration

    if (std::find(env.inlining.begin(), env.inlining.end(), name) != env.inlining.end()) {
        C.error(at, "symbolic expression '" + name +
                    "' is defined in terms of itself; the Symbolic VM cannot "
                    "expand it at compile time");
        return nullptr;
    }
    const SymbolicDecl& decl = it->second;
    if (!args.empty() && args.size() != decl.formals.size()) {
        C.error(at, "symbolic expression '" + name + "' expects " +
                    std::to_string(decl.formals.size()) + " argument(s), got " +
                    std::to_string(args.size()));
        return nullptr;
    }

    Env inner;
    inner.inlining = env.inlining;
    inner.inlining.push_back(name);
    for (std::size_t i = 0; i < args.size(); ++i)
        inner.subst.emplace(decl.formals[i], args[i]);

    return termFromAst(*decl.body, C, inner);
}

TermPtr termFromAst(const BaseASTNode& n, VM& C, Env& env) {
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
        if (C.decls.count(name) || C.ambiguous.count(name))
            return inlineDeclaration(n, name, {}, C, env);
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
        const TermPtr l = termFromAst(*lhs, C, env);
        const TermPtr r = termFromAst(*rhs, C, env);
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
        const TermPtr x = termFromAst(*operand, C, env);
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
            const TermPtr t = termFromAst(*value, C, env);
            if (!t) return nullptr;
            args.push_back(t);
        }
        const std::string name = scalarOf(*callee, "name");
        // A call to a symbolic expression is substitution, not a runtime call:
        // it is expanded here so it can never reach lowering as an ordinary
        // call to a function that has no code.
        if (C.decls.count(name) || C.ambiguous.count(name))
            return inlineDeclaration(n, name, args, C, env);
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

// Split a product's factors into numerator and denominator, so a negative
// exponent is rendered as division. `x^-1` would otherwise reach the dimension
// checker as a power with a negative exponent, and reads far worse than `1/x`.
void splitFactors(const TermPtr& t,
                  std::vector<TermPtr>& numerator,
                  std::vector<TermPtr>& denominator) {
    const std::vector<TermPtr> single{ t };
    const std::vector<TermPtr>& factors = (t->kind == TermKind::Mul) ? t->args : single;
    for (const auto& f : factors) {
        if (f->kind == TermKind::Pow && isNum(f->args[1]) && f->args[1]->number < 0.0) {
            const double e = -f->args[1]->number;
            denominator.push_back(e == 1.0 ? f->args[0]
                                           : makePow(f->args[0], makeNum(e)));
        } else {
            numerator.push_back(f);
        }
    }
}

std::unique_ptr<BaseASTNode> productToAst(const std::vector<TermPtr>& factors,
                                          const Synth& S) {
    if (factors.empty()) return makeNumberNode(1.0, S);
    auto acc = astFromTerm(factors.front(), S);
    for (std::size_t i = 1; i < factors.size(); ++i)
        acc = makeBinaryNode("*", std::move(acc), astFromTerm(factors[i], S), S);
    return acc;
}

std::unique_ptr<BaseASTNode> mulToAst(const TermPtr& t, const Synth& S) {
    std::vector<TermPtr> numerator;
    std::vector<TermPtr> denominator;
    splitFactors(t, numerator, denominator);
    auto acc = productToAst(numerator, S);
    if (denominator.empty()) return acc;
    return makeBinaryNode("/", std::move(acc), productToAst(denominator, S), S);
}

// A summand that carries a negative numeric coefficient is emitted as
// subtraction of its positive counterpart: `a + (-2)*b` reads as `a - 2*b`.
bool negativeSummand(const TermPtr& t, TermPtr& positive) {
    if (isNum(t) && t->number < 0.0) {
        positive = makeNum(-t->number);
        return true;
    }
    if (t->kind != TermKind::Mul) return false;
    if (t->args.empty() || !isNum(t->args[0]) || t->args[0]->number >= 0.0) return false;

    std::vector<TermPtr> rest(t->args.begin() + 1, t->args.end());
    const double coeff = -t->args[0]->number;
    if (coeff != 1.0) rest.insert(rest.begin(), makeNum(coeff));
    positive = (rest.size() == 1) ? rest.front() : makeMul(std::move(rest));
    return true;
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
            // A negative exponent renders as division; splitFactors already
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

// Evaluate one symbolic operator into a term. `env` carries the inlining stack
// and formal bindings of whatever context asked for it.
TermPtr evaluateToTerm(const BaseASTNode& symNode, VM& C, Env& env) {
    // Shape first: the signature table decides whether the parameters and
    // operand count make sense at all. Doing this here rather than in a
    // semantic rule keeps it on the only path that can still see the node.
    if (C.shapeChecked.insert(&symNode).second) {
        std::vector<Diagnostic> shape;
        validateSymbolic(&symNode, shape);
        if (!shape.empty()) {
            for (const auto& d : shape)
                C.error(d.node ? *d.node : symNode, d.message);
            return nullptr;
        }
    } else if (!C.clean()) {
        // Already checked and something was wrong; do not evaluate on top of it.
        return nullptr;
    }

    const std::string opName = scalarOf(symNode, "operation_name");
    const std::vector<const BaseASTNode*> operands = readOperands(symNode);
    if (operands.empty()) return nullptr;

    const TermPtr operand = termFromAst(*operands.front(), C, env);
    if (!operand) return nullptr;

    TermPtr result;
    if (opName == "simplify") {
        result = simplify(operand);
    } else if (opName == "d") {
        result = operand;
        for (const auto& p : readParams(symNode)) {
            int order = 1;
            if (!readOrder(p, symNode, C, order)) return nullptr;
            for (int i = 0; i < order; ++i) {
                std::string err;
                result = differentiate(result, p.key, err);
                if (!result) {
                    C.error(symNode, "'@d[" + p.key + "]' cannot be computed: " + err);
                    return nullptr;
                }
                // Simplifying between orders keeps the intermediate terms from
                // growing factorially through the product rule.
                result = simplify(result);
            }
        }
    } else {
        // Known to the signature table, but this phase does not evaluate it.
        // Deliberately distinct from the "unknown operator" diagnostic: the
        // spelling is right, the capability is not there yet.
        C.error(symNode, "symbolic operator '@" + opName +
                         "' is recognised but not implemented yet: BUCHAR-3-1 "
                         "evaluates '@d' and '@simplify'; the remaining operators "
                         "arrive with BUCHAR-3-2");
        return nullptr;
    }

    return result;
}

// The rewrite walk's entry point: evaluate in a fresh environment and render the
// result back as AST. Returns nullptr when the node must stay put, in which case
// a positioned error has already been recorded.
std::unique_ptr<BaseASTNode> evaluate(const BaseASTNode& symNode, VM& C) {
    Env env;
    const TermPtr result = evaluateToTerm(symNode, C, env);
    if (!result) return nullptr;
    const Synth S{ nodeTypePrefix(symNode), symNode.getToken() };
    return astFromTerm(result, S);
}

// ── The rewrite walk ─────────────────────────────────────────────────────────

// Depth-first, replacing a child in its parent's owning field. Children are
// rewritten before the node that holds them, so `@simplify(@d[x](f))` sees an
// operand that is already ordinary AST by the time the outer operator runs.
void rewrite(BaseASTNode& node, VM& C) {
    for (const auto& f : node.getFieldDescriptors()) {
        if (f.role != FieldRole::Child) continue;

        BaseASTNode* child = nullptr;
        if (!node.getField(f.name, child) || !child) continue;

        rewrite(*child, C);

        if (!isNodeType(*child, "SymbolicASTNode")) continue;
        if (auto replacement = evaluate(*child, C))
            node.setField(f.name, replacement);   // moves; frees the `@` subtree
    }
}

} // namespace

bool SymbolicEliminatePass::run(BaseASTNode& root, ::bucle::passes::ASTPassContext& ctx) {
    if (!ctx.sem) return true;
    VM C(*ctx.sem);
    collectDeclarations(root, C);
    rewrite(root, C);
    // Report only on diagnostics this pass produced: earlier bridge passes share
    // the same context, and their errors are not this pass's to act on.
    return C.clean();
}

void SymbolicEliminatePass::registerFactory() {
    ::bucle::passes::registerAstPassFactory(
        "BucharSymbolicEliminateAST",
        []() { return std::make_unique<SymbolicEliminatePass>(); });
}

} // namespace bucle::langs::buchar::symbolic
