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
#include <charconv>
#include <cmath>
#include <map>
#include <memory>
#include <set>
#include <string>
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

struct SymbolicDecl {
    // The declaration node, not its body. The rewrite walk replaces a `@` node
    // by storing a new child into its parent's owning field, which frees the old
    // subtree — and for `let f(x) = @d[x](g);` that subtree *is* the body. A
    // cached body pointer would dangle the moment the walk reached it, and the
    // next declaration to inline `f` would read freed memory. The declaration
    // node itself is never replaced, so reading BODY through it is always current.
    const BaseASTNode* declNode = nullptr;
    std::vector<std::string> formals;

    const BaseASTNode* body() const {
        const BaseASTNode* b = nullptr;
        if (declNode) declNode->getField("BODY", b);
        return b;
    }
};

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
    std::map<std::string, SymbolicDecl> decls;
    std::set<std::string> ambiguous;
    // Nodes whose shape has already been checked. A `@` node is evaluated once
    // where it stands and again for every declaration that inlines it, so
    // without this a malformed operator would be reported several times.
    std::set<const BaseASTNode*> shapeChecked;
    std::size_t errorsAtEntry = 0;

    VM(::bucle::sem::Context& s, Stage st)
        : sem(s), stage(st), errorsAtEntry(s.errors.size()) {}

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
            decl.declNode = &node;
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

    // Read the body now rather than from a cache: the rewrite walk may already
    // have replaced it with the ordinary AST its operator evaluated to.
    const BaseASTNode* body = decl.body();
    if (!body) return nullptr;

    Env inner;
    inner.inlining = env.inlining;
    inner.inlining.push_back(name);
    for (std::size_t i = 0; i < args.size(); ++i)
        inner.subst.emplace(decl.formals[i], args[i]);

    return termFromAst(*body, C, inner);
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
    return "an evaluated value";
}

const char* ruleName(ResultRule rule) {
    switch (rule) {
        case ResultRule::AlgebraicExpression:       return "an algebraic expression";
        case ResultRule::StringValue:               return "a text string";
        case ResultRule::DimensionType:             return "a dimension type";
        case ResultRule::EvaluatedValueOrExpression: return "an evaluated value";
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
    }
    return false;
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

    const TermPtr operand = termFromAst(*operands.front(), C, env);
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

// Turn a VM result into ordinary AST, enforcing the operator's declared result
// contract on the way. Both failures here are internal defects: the table and
// its evaluator are written together in this component.
std::unique_ptr<BaseASTNode> materialize(const VMResult& r, const OperatorSig& sig,
                                         const BaseASTNode& at, VM& C) {
    if (!alternativeMatches(r, sig.result.rule)) {
        C.error(at, "internal error: the Symbolic VM evaluated '@" + sig.name +
                    "' to " + alternativeName(r) + ", but its signature declares "
                    + ruleName(sig.result.rule));
        return nullptr;
    }
    if (sig.result.domain != ResultDomain::ValueExpression) {
        // A type-domain operator (the planned `@dimension`) must materialise a
        // type-syntax node, and `SymbolicASTNode` is currently admitted only in
        // value position. Faking it through a value node is what this check
        // exists to prevent.
        C.error(at, "internal error: '@" + sig.name + "' declares a type-expression "
                    "result, which the Symbolic VM cannot materialise in value "
                    "position");
        return nullptr;
    }

    const Synth S{ nodeTypePrefix(at), at.getToken() };
    std::unique_ptr<BaseASTNode> root;
    if (const auto* alg = std::get_if<AlgebraicResult>(&r))      root = astFromTerm(alg->term, S);
    else if (const auto* tx = std::get_if<TextResult>(&r))       root = makeStringNode(tx->text, S);
    else if (const auto* ev = std::get_if<EvaluatedResult>(&r))  root = astFromTerm(ev->term, S);

    if (!root) {
        C.error(at, "internal error: the Symbolic VM produced no AST for '@" +
                    sig.name + "'");
        return nullptr;
    }
    if (!rootIsLegal(*root, sig.result.rule)) {
        C.error(at, "internal error: the Symbolic VM materialised '@" + sig.name +
                    "' as a '" + nodeTypeName(*root) + "', which is not a legal "
                    "root for " + ruleName(sig.result.rule));
        return nullptr;
    }
    return root;
}

// The rewrite walk's entry point: evaluate in a fresh environment and materialise
// the result as AST. Returns nullptr when the node must stay put — either because
// a positioned error was recorded, or because this stage deliberately deferred.
std::unique_ptr<BaseASTNode> evaluate(const BaseASTNode& symNode, VM& C) {
    Env env;
    VMResult result;
    // Evaluation first: its shape validation is what reports an unknown operator
    // name, so looking the signature up before it would swallow that diagnostic.
    if (evaluateResult(symNode, C, env, result) != Eval::Ok) return nullptr;

    const OperatorSig* sig = findOperator(scalarOf(symNode, "operation_name"));
    if (!sig) return nullptr;   // unreachable: shape validation rejects unknown names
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
        auto replacement = evaluate(*child, C);
        if (!replacement) {
            // Failed, or deferred to the typed stage. A node left standing has to
            // survive ordinary semantics intact, so consume its enum parameters
            // before name resolution can mistake one for an identifier use.
            if (C.stage == Stage::Untyped && C.clean()) normalizeEnumParams(*child);
            continue;
        }

        if (C.stage == Stage::Typed) {
            // Order matters: compute the replacement while the old subtree is
            // still alive (evaluate() above read its resolved types), then drop
            // its facts, and only then let setField free it.
            eraseSubtreeFacts(*child, C.sem);
            const BaseASTNode* fresh = replacement.get();
            node.setField(f.name, replacement);
            bindStringLiteralFacts(*fresh, C.sem);
        } else {
            node.setField(f.name, replacement);   // moves; frees the `@` subtree
        }
    }
}

} // namespace

bool SymbolicEliminatePass::run(BaseASTNode& root, ::bucle::passes::ASTPassContext& ctx) {
    if (!ctx.sem) return true;
    VM C(*ctx.sem, Stage::Untyped);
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

bool SymbolicRenderPass::run(BaseASTNode& root, ::bucle::passes::ASTPassContext& ctx) {
    if (!ctx.sem) return true;
    VM C(*ctx.sem, Stage::Typed);
    // The declaration table is rebuilt rather than carried over from the first
    // stage: the two run against different Context objects in dynamic mode, and
    // collecting is a single cheap walk. Bodies are read through their
    // declaration nodes, so the first stage's rewrites are already reflected.
    collectDeclarations(root, C);
    rewrite(root, C);
    return C.clean();
}

void SymbolicRenderPass::registerFactory() {
    ::bucle::passes::registerAstPassFactory(
        "BucharSymbolicRenderAST",
        []() { return std::make_unique<SymbolicRenderPass>(); });
}

} // namespace bucle::langs::buchar::symbolic
